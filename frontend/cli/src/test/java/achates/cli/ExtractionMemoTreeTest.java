package achates.cli;

import static org.junit.jupiter.api.Assertions.assertArrayEquals;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.fixture.FixtureSet;
import achates.fixture.Milestone;
import achates.verify.MemoCache;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/**
 * The kept extraction of every fixture of the tree ({@link ExtractionMemo}) is what a fresh run makes: the documents, the manifests, the Lean modules in their
 * order, the documents read back, and the packs (needs {@code achates fixtures build}, as the gate has done).
 */
@Tag("deep")
class ExtractionMemoTreeTest {
    @TempDir Path tmp;

    private static void assertSameExtraction(GoldenIr.Extraction want, GoldenIr.Extraction got) {
        assertEquals(List.copyOf(want.documents().keySet()), List.copyOf(got.documents().keySet()));
        want.documents().forEach((k, v) -> assertArrayEquals(v, got.documents().get(k), k));
        assertEquals(List.copyOf(want.manifests().keySet()), List.copyOf(got.manifests().keySet()));
        want.manifests().forEach((k, v) -> assertArrayEquals(v, got.manifests().get(k), k));
        assertEquals(List.copyOf(want.lean().keySet()), List.copyOf(got.lean().keySet()));
        want.lean().forEach((k, v) -> assertArrayEquals(v, got.lean().get(k), k));
        assertEquals(want.parsed(), got.parsed());
        assertEquals(want.errors(), got.errors());
    }

    private static void assertSamePacks(GoldenIr.Extraction fresh, GoldenIr.Extraction got, boolean checkSeveral) {
        List<PackagePlan.Pack> want = PackagePlan.plan(fresh);
        List<PackagePlan.Pack> found = PackagePlan.plan(got);
        assertEquals(want.size(), found.size());
        for (int i = 0; i < want.size(); i++) {
            assertEquals(want.get(i).dir(), found.get(i).dir());
            assertEquals(List.copyOf(want.get(i).modules().keySet()), List.copyOf(found.get(i).modules().keySet()));
            assertEquals(want.get(i).modules(), found.get(i).modules(), want.get(i).dir());
        }
        if (checkSeveral) {
            assertTrue(want.stream().anyMatch(p -> p.members().size() > 1), "the tree has packs of several fixtures");
        }
    }

    private static int makeAndCheck(FixtureSet set, int milestone, Path built, GoldenIr.Extraction fresh, ExtractionMemo memo) {
        GoldenIr.Extraction made = GoldenIr.extract(set, milestone, built, Rewrites.NONE, memo);
        assertEquals(0, memo.hits());
        int unitMisses = memo.misses();
        assertSameExtraction(fresh, made);
        assertSamePacks(fresh, made, true);
        return unitMisses;
    }

    private static void readAndCheck(FixtureSet set, int milestone, Path built, GoldenIr.Extraction fresh, ExtractionMemo memo, int unitMisses) {
        GoldenIr.Extraction kept = GoldenIr.extract(set, milestone, built, Rewrites.NONE, memo);
        assertEquals(unitMisses, memo.hits(), "every unit of the second run was kept by the first");
        assertSameExtraction(fresh, kept);
        assertSamePacks(fresh, kept, false);
    }

    @Test
    void theWholeTreeKeptAndReadBackIsTheWholeTreeMade() {
        Path repo = FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        int ms = Milestone.current(repo);
        Path built = repo.resolve("build/fixtures");
        assertTrue(Files.isDirectory(built), "run `achates fixtures build` first");
        FixtureSet set = FixtureSet.load(repo, List.of());
        GoldenIr.Extraction fresh = GoldenIr.extract(set, ms, built);
        assertTrue(fresh.errors().isEmpty(), fresh.errors().toString());
        ExtractionMemo memo = ExtractionMemo.of(new MemoCache(tmp.resolve("store")), Rewrites.NONE);
        int unitMisses = makeAndCheck(set, ms, built, fresh, memo);
        readAndCheck(set, ms, built, fresh, memo, unitMisses);
    }
}
