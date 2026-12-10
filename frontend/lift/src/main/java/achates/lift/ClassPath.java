package achates.lift;

import java.io.IOException;
import java.nio.file.Path;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.TreeSet;

/**
 * Where the lifter finds class files: directories and jars, searched in order, the first hit wins (as a JVM class path).
 * Every element is checked by CP1–CP4 and P2k before any lookup (docs/ir-spec.md 2.6).
 *
 * <p>Where a class was read from decides whether it is a <em>platform class</em> ({@code docs/ir-spec.md} 2.6): a class of the
 * JDK (the JDK that runs the tool, never read from here) or a class read from the pinned Kotlin standard library, which is
 * the jar that the tool itself runs with. {@link #platform} says so for the element that {@link #find} reads from.
 */
public interface ClassPath {
    /**
     * The class file of the class with this binary name ({@code p.A}, {@code p.Outer$Inner}), or empty when no element
     * has it.
     */
    Optional<byte[]> find(String binaryName) throws IOException;

    /** Every non-platform class on this path, including names the IR cannot write. CF3 requires this in every lift mode. */
    default Set<String> classes() throws IOException {
        throw new IOException("the class path cannot enumerate its classes (CF3)");
    }

    /**
     * Whether the class that {@link #find} returns for {@code binaryName} was read from the pinned Kotlin standard library
     * (2.6: a platform class, which no document describes). False when no element has the class. A class path that is not
     * made by {@link #of} or {@link #ofClasses(Map, Set)} has no platform element.
     */
    default boolean platform(String binaryName) throws IOException {
        return false;
    }

    /** The packages of the pinned jar when this path holds it (P2k), so that a {@link #chain} checks its other members against them. */
    default Set<String> libraryPackages() { return Set.of(); }

    /**
     * P2k over this path's class files against the packages of the pinned jar in a {@link #chain} that holds it. Its stop, or a class
     * file that cannot be read, is raised in L18's carriers; an {@link IOException} of another kind is I/O that failed.
     */
    default void checkPackages(Set<String> packages) throws IOException {
        if (packages.isEmpty()) {
            return;
        }
        Map<String, byte[]> bytes = new java.util.HashMap<>();
        for (String name : classes()) {
            bytes.put(name, find(name).orElseThrow(() -> new IOException("an enumerated class file cannot be read: " + name)));
        }
        PathIndex.checkMemory(bytes, packages);
    }

    /**
     * Directories and {@code .jar}/{@code .zip} files. An element that does not exist is an error, as is an unreadable one.
     * The element whose bytes are the jar of the pinned Kotlin standard library ({@link #pinnedKotlinStdlib}) is a platform element.
     * Every element is checked here (2.6: CP1 to CP4, P2k, and the shared reader on every class file). The first stop ends the check,
     * and every lookup raises it, a tool failure in CF3's form: a class file that cannot be read names the class, a CP or P2k stop
     * names the element and the entry.
     */
    static ClassPath of(List<Path> elements) throws IOException {
        return PathIndex.create(elements, null);
    }

    /** As {@link #of(List)}, checking that the supplied platform flags agree with the byte pin. */
    static ClassPath of(List<Path> elements, boolean[] platform) throws IOException {
        return PathIndex.create(elements, platform);
    }

    /**
     * The jar of the pinned Kotlin standard library: the one the tool runs with, found where its class loader got
     * {@code kotlin.Unit} ({@code Compilers.kotlinStdlib} of {@code frontend/fixture} finds it so too). Failure to name it as
     * an existing regular file is an error of the tool. The Optional signature is kept for its existing readers; it is never empty.
     */
    static Optional<Path> pinnedKotlinStdlib() {
        return KotlinPin.pinnedKotlinStdlib(ClassPath.class.getClassLoader());
    }

    /** Classes held in memory, by binary name (for tests and for callers that have compiled in process). None is a platform class. */
    static ClassPath ofClasses(Map<String, byte[]> classes) {
        return ofClasses(classes, Set.of());
    }

    /** As {@link #ofClasses(Map)}, with the classes named in {@code platform} read from the pinned Kotlin standard library. */
    static ClassPath ofClasses(Map<String, byte[]> classes, Set<String> platform) {
        Map<String, byte[]> copy = Map.copyOf(classes);
        Set<String> platformCopy = Set.copyOf(platform);
        return new ClassPath() {
            @Override
            public Set<String> classes() {
                Set<String> names = new TreeSet<>(MethodIds::compareUtf8);
                names.addAll(copy.keySet());
                names.removeAll(platformCopy);
                return java.util.Collections.unmodifiableSet(names);
            }

            @Override
            public void checkPackages(Set<String> packages) throws IOException {
                PathIndex.checkMemory(copy, packages);
            }

            @Override
            public Optional<byte[]> find(String binaryName) {
                return Optional.ofNullable(copy.get(binaryName));
            }

            @Override
            public boolean platform(String binaryName) {
                return copy.containsKey(binaryName) && platformCopy.contains(binaryName);
            }
        };
    }

    /**
     * {@code first} then {@code second}: the first element that has the class wins, and says whether it is a platform class. When
     * either holds the pinned jar, P2k checks the other's class files here; its stop, or a class file that cannot be read, stops the
     * chain, and every lookup raises it, as a stopped index does.
     */
    static ClassPath chain(ClassPath first, ClassPath second) throws IOException {
        Set<String> combined = new java.util.HashSet<>(first.libraryPackages());
        combined.addAll(second.libraryPackages());
        Set<String> packages = Set.copyOf(combined);
        LiftFailure read = null;
        try {
            first.checkPackages(packages);
            second.checkPackages(packages);
        } catch (World.IndexFailure e) {
            read = e.failure;
        } catch (World.IndexStop e) {
            read = e.failure;
        }
        LiftFailure stopped = read;
        return new ClassPath() {
            @Override
            public Set<String> libraryPackages() { return packages; }

            @Override
            public void checkPackages(Set<String> trusted) throws IOException {
                if (stopped == null) {
                    first.checkPackages(trusted);
                    second.checkPackages(trusted);
                }
            }

            @Override
            public Set<String> classes() throws IOException {
                raise();
                Set<String> names = new TreeSet<>(MethodIds::compareUtf8);
                names.addAll(first.classes());
                for (String name : second.classes()) {
                    if (first.find(name).isEmpty() || !first.platform(name)) {
                        names.add(name);
                    }
                }
                return java.util.Collections.unmodifiableSet(names);
            }

            @Override
            public Optional<byte[]> find(String binaryName) throws IOException {
                raise();
                Optional<byte[]> found = first.find(binaryName);
                return found.isPresent() ? found : second.find(binaryName);
            }

            @Override
            public boolean platform(String binaryName) throws IOException {
                if (stopped != null) {
                    return false;
                }
                return first.find(binaryName).isPresent() ? first.platform(binaryName) : second.platform(binaryName);
            }

            private void raise() throws IOException {
                if (stopped != null) {
                    throw World.carry(stopped);
                }
            }
        };
    }

}
