package achates.own;

import java.util.Collections;
import java.util.Optional;
import java.util.SortedMap;
import java.util.TreeMap;

/**
 * What the checker found for a document: the manifest and, for each callable method, the resolution that the emitter reads
 * ({@code docs/ownership.md} sections 8 and 9), both from the same analysis.
 *
 * @param resolutions resolutions of the callable closure, including marker helpers with rejected entries
 */
public record Checked(Manifest manifest, SortedMap<String, MethodResolution> resolutions, SortedMap<String, ClassKind> classes,
                      SortedMap<String, Callable> callable, SortedMap<String, FixpointCheck.Block> fixpointBlocks) {
    /** The checker's type class, independent of the class-record kind (docs/ownership.md section 3). */
    public enum ClassKind { VALUE, OWNED, OPEN }

    public Checked(Manifest manifest, SortedMap<String, MethodResolution> resolutions) {
        this(manifest, resolutions, new TreeMap<>(), new TreeMap<>());
    }

    /** Internal callable information, including marker helpers; never a manifest entry or registry input. */
    public record Callable(String lean, java.util.List<String> writes, java.util.List<String> assumes) {
        public Callable {
            writes = java.util.List.copyOf(writes);
            assumes = java.util.List.copyOf(assumes);
        }
    }

    public Checked(Manifest manifest, SortedMap<String, MethodResolution> resolutions, SortedMap<String, ClassKind> classes) {
        this(manifest, resolutions, classes, new TreeMap<>());
    }

    public Checked(Manifest manifest, SortedMap<String, MethodResolution> resolutions, SortedMap<String, ClassKind> classes,
                   SortedMap<String, Callable> callable) {
        this(manifest, resolutions, classes, callable, new TreeMap<>());
    }

    public Checked {
        resolutions = Collections.unmodifiableSortedMap(new TreeMap<>(resolutions));
        classes = Collections.unmodifiableSortedMap(new TreeMap<>(classes));
        callable = Collections.unmodifiableSortedMap(new TreeMap<>(callable));
        fixpointBlocks = Collections.unmodifiableSortedMap(new TreeMap<>(fixpointBlocks));
    }

    /** The bytes of the manifest, in the form of section 8. */
    public byte[] manifestBytes() {
        return ManifestWriter.write(manifest);
    }

    /** The entry of {@code id} if the method is in the document and accepted. */
    public Optional<Manifest.Accepted> accepted(String id) {
        return manifest.methods().stream().filter(e -> e.id().equals(id) && e instanceof Manifest.Accepted).map(e -> (Manifest.Accepted) e).findFirst();
    }

    /** The entry of {@code id} if the method is in the document and rejected. */
    public Optional<Manifest.Rejected> rejected(String id) {
        return manifest.methods().stream().filter(e -> e.id().equals(id) && e instanceof Manifest.Rejected).map(e -> (Manifest.Rejected) e).findFirst();
    }
}
