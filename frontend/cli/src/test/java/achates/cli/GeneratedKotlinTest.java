package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.fixture.Compilers;
import achates.fixture.SourceSet;
import achates.gen.GenRun;
import achates.gen.Generator;
import achates.verify.Rng;
import java.io.IOException;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Stream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/**
 * The Kotlin twin of a generated program (M2-T5b, docs/generator.md section 8) is the same program: both are compiled, every static method
 * of the Java class and of the Kotlin class is called on the same inputs, and the results (or the exception) must be equal. A writer that
 * changes the meaning of a form, drops a {@code break} or runs a {@code for}'s step twice fails here, before any model is built.
 */
class GeneratedKotlinTest {
    @TempDir Path tmp;

    private static final long[] INT_EDGES = {0, 1, -1, 2, 3, 5, 7, 31, 32, 33, 63, 64, 100, 127, -128, 255, 1000, 65535, Integer.MAX_VALUE, Integer.MIN_VALUE, Integer.MAX_VALUE - 1, Integer.MIN_VALUE + 1};
    private static final long[] LONG_EDGES = {0, 1, -1, 2, 3, 7, 63, 64, 1000, 4294967296L, Long.MAX_VALUE, Long.MIN_VALUE, Long.MAX_VALUE - 1, Long.MIN_VALUE + 1, Integer.MAX_VALUE, Integer.MIN_VALUE};

    /** Generates {@code count} programs of {@code features} in both languages, builds them and compares the twins: the number of methods compared. */
    private int compare(long seed, int count, String features, int rowsPerMethod) throws Exception {
        Path dir = tmp.resolve("g" + seed + features);
        GenRun.run(new Generator.Options(seed, count, "both", features, false), dir, null);
        Path javaClasses = Files.createDirectories(tmp.resolve("j" + seed + features));
        Path kotlinClasses = Files.createDirectories(tmp.resolve("k" + seed + features));
        build("javac", dir, ".java", javaClasses);
        build("kotlinc", dir, ".kt", kotlinClasses);
        int methods = 0;
        try (URLClassLoader java = new URLClassLoader(new URL[] {javaClasses.toUri().toURL()}, null);
                URLClassLoader kotlin = new URLClassLoader(new URL[] {kotlinClasses.toUri().toURL(), Compilers.kotlinStdlib().toUri().toURL()}, null)) {
            for (int i = 0; i < count; i++) {
                String name = String.format("gen.G%04d", i);
                Class<?> a = java.loadClass(name);
                Class<?> b = kotlin.loadClass(name);
                for (Method m : a.getDeclaredMethods()) {
                    if (!Modifier.isStatic(m.getModifiers())) {
                        continue;
                    }
                    Method twin = b.getDeclaredMethod(m.getName(), m.getParameterTypes());
                    assertEquals(m.getReturnType(), twin.getReturnType(), name + "#" + m.getName());
                    m.setAccessible(true);
                    twin.setAccessible(true);
                    Rng rng = Rng.forStream(seed, name + m.getName());
                    for (Object[] row : rows(m.getParameterTypes(), rng, rowsPerMethod)) {
                        assertEquals(outcome(m, row), outcome(twin, row), name + "#" + m.getName() + Arrays.toString(row));
                    }
                    methods++;
                }
            }
        }
        return methods;
    }

    private static void build(String compiler, Path dir, String extension, Path classes) throws IOException {
        List<Path> sources;
        try (Stream<Path> s = Files.list(dir.resolve("src/gen"))) {
            sources = s.filter(p -> p.toString().endsWith(extension)).sorted().toList();
        }
        SourceSet.Outcome built = SourceSet.compile(compiler, sources, classes, null);
        assertEquals(List.of(), built.errors(), compiler);
    }

    private static List<Object[]> rows(Class<?>[] types, Rng rng, int n) {
        List<Object[]> rows = new ArrayList<>();
        for (int r = 0; r < n; r++) {
            Object[] row = new Object[types.length];
            for (int i = 0; i < types.length; i++) {
                boolean edge = rng.chance(60);
                if (types[i].isArray() || types[i] == byte.class || types[i] == short.class || types[i] == char.class) {
                    row[i] = narrowOrArray(types[i], rng);
                } else if (types[i] == boolean.class) {
                    row[i] = rng.chance(50);
                } else if (types[i] == int.class) {
                    row[i] = edge ? (int) INT_EDGES[rng.nextInt(INT_EDGES.length)] : rng.nextInt();
                } else {
                    row[i] = edge ? LONG_EDGES[rng.nextInt(LONG_EDGES.length)] : rng.nextLong();
                }
            }
            rows.add(row);
        }
        return rows;
    }

    /** A byte, short or char, or an array of at most 17 elements (at most 4 rows, of at most 4 elements, for an int[][]). */
    private static Object narrowOrArray(Class<?> t, Rng rng) {
        int n = rng.chance(20) ? rng.nextInt(2) : rng.nextInt(18);
        if (t == byte.class) {
            return (byte) rng.nextInt();
        } else if (t == short.class) {
            return (short) rng.nextInt();
        } else if (t == char.class) {
            return (char) rng.nextInt();
        } else if (t == int[].class) {
            int[] a = new int[n];
            for (int j = 0; j < n; j++) {
                a[j] = rng.chance(50) ? rng.nextInt(9) - 4 : rng.nextInt();
            }
            return a;
        } else if (t == long[].class) {
            long[] a = new long[n];
            for (int j = 0; j < n; j++) {
                a[j] = rng.chance(50) ? rng.nextInt(9) - 4 : rng.nextLong();
            }
            return a;
        } else if (t == byte[].class) {
            byte[] a = new byte[n];
            for (int j = 0; j < n; j++) {
                a[j] = (byte) rng.nextInt();
            }
            return a;
        } else if (t == short[].class) {
            short[] a = new short[n];
            for (int j = 0; j < n; j++) {
                a[j] = (short) rng.nextInt();
            }
            return a;
        } else if (t == char[].class) {
            char[] a = new char[n];
            for (int j = 0; j < n; j++) {
                a[j] = (char) rng.nextInt();
            }
            return a;
        } else if (t == boolean[].class) {
            boolean[] a = new boolean[n];
            for (int j = 0; j < n; j++) {
                a[j] = rng.chance(50);
            }
            return a;
        } else if (t == int[][].class) {
            int[][] a = new int[Math.min(n, 4)][];
            for (int j = 0; j < a.length; j++) {
                a[j] = new int[rng.nextInt(5)];
                for (int k = 0; k < a[j].length; k++) {
                    a[j][k] = rng.nextInt(9) - 4;
                }
            }
            return a;
        }
        throw new IllegalArgumentException(t.toString());
    }

    /** A copy of an argument that a method may write: a call gets its own arrays. */
    private static Object copy(Object o) {
        if (o instanceof int[] a) {
            return a.clone();
        } else if (o instanceof long[] a) {
            return a.clone();
        } else if (o instanceof byte[] a) {
            return a.clone();
        } else if (o instanceof short[] a) {
            return a.clone();
        } else if (o instanceof char[] a) {
            return a.clone();
        } else if (o instanceof boolean[] a) {
            return a.clone();
        } else if (o instanceof int[][] a) {
            int[][] c = new int[a.length][];
            for (int j = 0; j < a.length; j++) {
                c[j] = a[j].clone();
            }
            return c;
        }
        return o;
    }

    /** The result of a call, with the arrays it was given as the call left them, or the name of the exception it threw. */
    private static String outcome(Method m, Object[] row) throws IllegalAccessException {
        Object[] args = Arrays.stream(row).map(GeneratedKotlinTest::copy).toArray();
        try {
            Object result = m.invoke(null, args);
            return String.valueOf(result instanceof int[] r ? Arrays.toString(r) : result) + " " + Arrays.deepToString(args);
        } catch (InvocationTargetException e) {
            return e.getCause().getClass().getName();
        }
    }

    /**
     * Deep, with all the others: the first Kotlin compile of a process takes 6 to 10 s of CPU (the compiler warms up), which t0's 60 s cannot
     * carry. The gate still compiles the Kotlin files and compares the model with the JVM on the class files, and {@code KotlinWriterTest} (fast)
     * checks each form of the writer on a tree made by hand; what is deep is the proof that the Kotlin class is the same program as the Java one.
     */
    @Test
    @Tag("deep")
    void theKotlinTwinOfFeaturesM2ComputesWhatTheJavaClassDoes() throws Exception {
        assertTrue(compare(1, 8, Generator.FEATURES_M2, 100) >= 8 * 5);
    }

    @Test
    @Tag("deep")
    void theKotlinTwinOfFeaturesM3ComputesWhatTheJavaClassDoes() throws Exception {
        assertTrue(compare(1, 8, Generator.FEATURES_M3, 100) >= 8 * 8);
    }

    @Test
    @Tag("deep")
    void theKotlinTwinOfFeaturesM1ComputesWhatTheJavaClassDoes() throws Exception {
        assertEquals(150, compare(2, 50, Generator.FEATURES_M1, 150));
    }

    @Test
    @Tag("deep")
    void theKotlinTwinsOfFiftyProgramsOfSeveralSeedsComputeWhatTheJavaClassesDo() throws Exception {
        for (long seed : new long[] {1, 2, 3, 4, 5, 6, 7, 8}) {
            compare(seed, 50, Generator.FEATURES_M3, 400);
        }
    }
}
