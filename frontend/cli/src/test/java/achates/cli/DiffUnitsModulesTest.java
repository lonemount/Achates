package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertSame;
import static org.junit.jupiter.api.Assertions.assertThrows;

import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Arrays;
import java.util.concurrent.Callable;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** Prefix indexing must preserve the entire old module selection and its order. */
@Tag("fast")
class DiffUnitsModulesTest {
    @Test
    void metadataWorkRunsTogetherButRetainsSourceOrderAndSkippedUnits() {
        CountDownLatch secondStarted = new CountDownLatch(1);
        List<Callable<String>> builders = List.of(
                () -> {
                    if (!secondStarted.await(2, TimeUnit.SECONDS)) {
                        throw new IllegalStateException("metadata work remained serial");
                    }
                    return "first";
                },
                () -> { secondStarted.countDown(); return "second"; },
                () -> null);
        assertEquals(Arrays.asList("first", "second", null), DiffUnits.parallelValues(builders, 2));
        assertEquals(List.of(), DiffUnits.parallelValues(List.of(), 2));
    }

    @Test
    void metadataRejectionKeepsTheOriginalException() {
        IllegalArgumentException rejection = new IllegalArgumentException("invalid manifest");
        List<Callable<String>> builders = List.of(() -> { throw rejection; });
        assertSame(rejection, assertThrows(IllegalArgumentException.class, () -> DiffUnits.parallelValues(builders, 2)));
    }

    @Test
    void nestedStemsAndModulePathsKeepEveryPrefixDependencyInExtractionOrder() {
        Map<String, byte[]> lean = new LinkedHashMap<>();
        lean.put("javac/java/A/B/Funs.lean", "child".getBytes(StandardCharsets.UTF_8));
        lean.put("javac/java/AB/Funs.lean", "similar prefix".getBytes(StandardCharsets.UTF_8));
        lean.put("ecj/java/A/Funs.lean", "other compiler".getBytes(StandardCharsets.UTF_8));
        lean.put("javac/java/A/Funs.lean", "parent λ".getBytes(StandardCharsets.UTF_8));
        lean.put("javac/java/A/Nested/Helper.lean", new byte[] {(byte) 0xff});
        List<String> dirs = List.of("javac/java/A", "javac/java/A/B", "javac/java/AB", "ecj/java/A", "javac/java/Absent");
        var indexed = DiffUnits.fixtureModules(lean, dirs);
        assertEquals(List.of("B/Funs.lean", "Funs.lean", "Nested/Helper.lean"), new ArrayList<>(indexed.get(dirs.getFirst()).keySet()));
        for (String dir : dirs) {
            Map<String, String> scanned = new LinkedHashMap<>();
            for (var module : lean.entrySet()) {
                if (module.getKey().startsWith(dir + "/")) {
                    scanned.put(module.getKey().substring(dir.length() + 1), new String(module.getValue(), StandardCharsets.UTF_8));
                }
            }
            assertEquals(scanned, indexed.get(dir), dir);
            assertEquals(new ArrayList<>(scanned.keySet()), new ArrayList<>(indexed.get(dir).keySet()), dir);
        }
    }
}
