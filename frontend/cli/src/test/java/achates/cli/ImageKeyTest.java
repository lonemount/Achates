package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import achates.diff.Diff;
import achates.diff.Sides;
import achates.diff.Unit;
import achates.verify.CacheKey;
import achates.verify.JdkImage;
import achates.verify.MemoCache;
import achates.verify.Profile;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.Set;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.io.TempDir;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

@Tag("fast")
class ImageKeyTest {
    private static Diff.Config config(String kind, Path root, MemoCache store, String image) {
        return kind.equals("diff-units") ? DiffUnits.config(root, store, Profile.SMOKE, 1, 2000, 1, image)
                : DiffCommand.config(root, store, Profile.SMOKE, 1, 2000, 1, image);
    }
    private static CacheKey key(String kind, MemoCache store, String image) {
        if (kind.equals("evidence")) return EvidenceJudge.witnessKey("fixed-code", image, "classes", "p.K#param", "options", "targets");
        var memo = new ExtractionMemo(store, "fixed-code", image);
        return kind.equals("unit") ? memo.unitKey("fixture", "javac", "classes", List.of("p.K#param(I)I"))
                : memo.packKey(List.of("document"));
    }
    @ParameterizedTest @ValueSource(strings = {"diff-units", "diff-command", "evidence", "unit", "pack"})
    void fixedCodeKeysCarryTheMeasuredImage(String kind, @TempDir Path tmp) {
        String image = JdkImage.checkedTool();
        MemoCache store = new MemoCache(tmp.resolve("store"));
        if (kind.startsWith("diff-")) {
            Path root = Path.of(System.getProperty("achates.lean.dir")).getParent();
            var first = config(kind, root, store, image);
            assertEquals(image, first.jdkId());
            assertNotEquals(first.jdkId(), config(kind, root, store, "b".repeat(64)).jdkId());
        } else {
            var first = key(kind, store, image);
            assertNotEquals(first.hex(), key(kind, store, "b".repeat(64)).hex());
            assertTrue(new String(first.canonical(), StandardCharsets.UTF_8).contains(image));
        }
    }
    @ParameterizedTest @ValueSource(strings = {"diff-units", "diff-command", "evidence", "unit", "pack"})
    void sameBuildCannotReplayAnotherImage(String kind, @TempDir Path tmp) throws Exception {
        MemoCache store = new MemoCache(tmp.resolve("store"));
        String npe = "{\"v\":\"achates-value/0.1\",\"throw\":\"java.lang.NullPointerException\"}";
        if (!kind.startsWith("diff-")) {
            var wrong = key(kind, store, "b".repeat(64));
            store.put(wrong, npe.replace("NullPointerException", "ArrayIndexOutOfBoundsException").getBytes(StandardCharsets.UTF_8));
            assertTrue(store.get(wrong).isPresent());
            assertTrue(store.get(key(kind, store, JdkImage.checkedTool())).isEmpty());
            return;
        }
        Path root = Path.of(System.getProperty("achates.lean.dir")).getParent();
        Path classes = Files.createDirectory(tmp.resolve("classes"));
        Files.writeString(classes.resolve("K.class"), "fixed-class-bytes");
        String method = "p.K#param(I)I";
        Unit unit = new Unit("javac/p/K", List.of(classes), "fixed-lean", List.of(method), () -> new Unit.Prepared(tmp.resolve("main"), Set.of(method)));
        var wrong = new Diff(config(kind, root, store, "b".repeat(64)), sides(npe.replace("NullPointerException", "ArrayIndexOutOfBoundsException")))
                .run(List.of(unit)).getFirst();
        assertFalse(wrong.cached());
        var actual = new Diff(config(kind, root, store, JdkImage.checkedTool()), sides(npe)).run(List.of(unit)).getFirst();
        assertFalse(actual.cached());
        assertEquals(0, actual.mismatchCount());
        assertTrue(new Diff(config(kind, root, store, JdkImage.checkedTool()), sides(npe)).run(List.of(unit)).getFirst().cached());
    }
    private static Sides sides(String outcome) {
        return new Sides() {
            private Answers answer(List<String> inputs) { return new Answers(java.util.Collections.nCopies(inputs.size(), outcome), 0, 0, ""); }
            public Answers jvm(List<Path> cp, String id, List<Integer> writes, List<String> inputs, long timeout) { return answer(inputs); }
            public Answers model(Path exe, String id, List<String> inputs, long timeout, long startup) { return answer(inputs); }
            public void close() {}
        };
    }
}
