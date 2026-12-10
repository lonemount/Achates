package achates.fixture;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** The section "Waiting fixtures" of STATUS.md and the one function that says a fixture is active (docs/fixture-format.md section 3.1). */
@Tag("fast")
class WaitingTest {
  @TempDir Path tmp;

  private Waiting read(String status) throws IOException {
    Files.writeString(tmp.resolve("STATUS.md"), status);
    return Waiting.read(tmp);
  }

  @Test
  void noFileOrNoSectionMeansNothingWaits() throws IOException {
    assertEquals(Waiting.none(), Waiting.read(tmp));
    Waiting w = read("**Milestone:** M2\n\n## Done this milestone\n- M2-T1 · x\n");
    assertEquals(List.of(), w.entries());
    assertEquals(List.of(), w.errors());
    assertEquals(java.util.Set.of("M2-T1"), w.done());
  }

  @Test
  void theSectionRunsToTheNextHeadingAndCommentsAreIgnored() throws IOException {
    Waiting w =
        read(
            """
            **Milestone:** M2
            ## Waiting fixtures
            <!-- one line each:
            - `tests/fixtures/java/a/` · M2-T1
            still a comment -->
            - `tests/fixtures/java/a/` · M2-T2c, M2-T3b · architect, 2026-10-01
            - `tests/fixtures/review/M2-T1a/Joins.java` · M2-T1 · free · text

            ## Blockers
            - `tests/fixtures/java/b/` · M2-T9
            """);
    assertEquals(List.of(), w.errors());
    assertEquals(2, w.entries().size());
    assertEquals(new Waiting.Entry("tests/fixtures/java/a/", List.of("M2-T2c", "M2-T3b"), 6), w.entries().get(0));
    assertEquals(List.of("M2-T2c", "M2-T3b"), w.named("java/a/X.java"));
    assertEquals(List.of("M2-T1"), w.named("review/M2-T1a/Joins.java"));
    assertEquals(List.of(), w.named("review/M2-T1a/Joins2.java"));
    assertEquals(List.of(), w.named("java/ab/X.java"));
  }

  @Test
  void doneLinesAreExact() throws IOException {
    Waiting w = read("**Milestone:** M2\n## M2 task list\n- M2-A · x\n## Done this milestone\n- M2-B · branch\n- M2-C review · x\n- M2-D· x\n- M2-E - x\n-M2-F · x\n- M2-G · \n## Blockers\n- M2-H · x\n");
    assertEquals(java.util.Set.of("M2-B", "M2-G"), w.done());
  }

  @Test
  void aTaskIdHasRunsOfLettersAndDigitsJoinedBySingleHyphens() {
    assertEquals(0, Waiting.milestoneOf("M0-T1"));
    assertEquals(2, Waiting.milestoneOf("M2-T2c"));
    assertEquals(12, Waiting.milestoneOf("M12-x"));
    for (String id : List.of("M5-T1-f1", "M5-T1-f2", "M5-T2-f1", "M5-T1d-d3", "M5-deeprow-f1")) {
      assertEquals(5, Waiting.milestoneOf(id));
    }
    assertThrows(IllegalArgumentException.class, () -> Waiting.milestoneOf("M2-T2c review"));
    assertThrows(IllegalArgumentException.class, () -> Waiting.milestoneOf("M2-"));
    assertThrows(IllegalArgumentException.class, () -> Waiting.milestoneOf("T2c"));
    assertThrows(IllegalArgumentException.class, () -> Waiting.milestoneOf("M15-T1"));
    for (String id : List.of("M5-T1-", "M5--f1", "M5-T1-f1-", "M5-T1--f1")) {
      assertThrows(IllegalArgumentException.class, () -> Waiting.milestoneOf(id));
    }
  }

  @Test
  void aFollowUpWaitsUntilItsExactDoneLine() throws IOException {
    String status = "## Waiting fixtures\n- `tests/fixtures/java/a/X.java` · M5-T1-f1\n## Done this milestone\n";
    Waiting held = read(status + "- M5-T1 · parent done\n- M5-T1-f1 review · reviewed\n");
    assertEquals(List.of(), held.errors());
    assertEquals(List.of("M5-T1-f1"), held.named("java/a/X.java"));
    assertEquals(List.of("M5-T1-f1"), held.awaited("java/a/X.java"));
    Waiting done = read(status + "- M5-T1-f1 · follow-up done\n");
    assertEquals(java.util.Set.of("M5-T1-f1"), done.done());
    assertEquals(List.of(), done.awaited("java/a/X.java"));
  }

  @Test
  void aFollowUpDoneLineDoesNotEndItsParentsEntry() throws IOException {
    Waiting w = read("## Waiting fixtures\n- `tests/fixtures/java/a/` · M5-T1, M5-T1-f1, M5-T1-f2\n## Done this milestone\n- M5-T1-f1 · follow-up done\n");
    assertEquals(List.of(), w.errors());
    assertEquals(List.of("M5-T1", "M5-T1-f1", "M5-T1-f2"), w.named("java/a/X.java"));
    assertEquals(List.of("M5-T1", "M5-T1-f2"), w.awaited("java/a/X.java"));
  }

  @Test
  void emptyNameRunsAreWaitingSyntaxErrorsAndNotDoneIds() throws IOException {
    List<String> ids = List.of("M5-T1-", "M5--f1", "M5-T1-f1-", "M5-T1--f1");
    StringBuilder status = new StringBuilder("## Waiting fixtures\n");
    for (String id : ids) {
      status.append("- `tests/fixtures/java/a/X.java` · ").append(id).append('\n');
    }
    status.append("## Done this milestone\n");
    for (String id : ids) {
      status.append("- ").append(id).append(" · invalid\n");
    }
    Waiting w = read(status.toString());
    assertEquals(List.of(), w.entries());
    assertEquals(java.util.Set.of(), w.done());
    assertEquals(List.of(2, 3, 4, 5), w.errors().stream().map(FixtureError::line).toList());
    assertTrue(w.errors().stream().allMatch(e -> e.file().equals("STATUS.md") && e.rule().equals("waiting-syntax")), w.errors().toString());
  }

  @Test
  void aFollowUpOfAnEarlierMilestoneCountsAsDone() throws IOException {
    TreeSupport.copyTree(tmp);
    TreeSupport.edit(tmp, "java/spec/Arith.java", "milestone: M1", "milestone: M5");
    read("## Waiting fixtures\n- `tests/fixtures/java/spec/Arith.java` · M5-T1-f1\n");
    FixtureSet set = FixtureSet.load(tmp, List.of());
    assertEquals(List.of(), set.errors());
    Fixture fixture = set.fixtures().stream().filter(f -> f.key().equals("java/spec/Arith.java")).findFirst().orElseThrow();
    assertEquals(List.of("M5-T1-f1"), fixture.waitingFor(5));
    assertFalse(fixture.active(5));
    assertEquals(List.of(), fixture.waitingFor(6));
    assertTrue(fixture.active(6));
  }

  @Test
  void aBadEntryIsAnErrorAtItsLine() throws IOException {
    Waiting w = read("## Waiting fixtures\n- `tests/fixtures/x` · M2-T_1\n- `tests/fixtures/` · M2-T1\n- `tests/fixtures/../x` · M2-T1\n- `tests/fixtures/x` · M15-T1\n- `tests/fixtures/ok` · M2-T1\n");
    assertEquals(List.of(2, 3, 4, 5), w.errors().stream().map(FixtureError::line).toList());
    assertEquals(List.of("waiting-syntax", "waiting-syntax", "waiting-syntax", "waiting-syntax"), TreeSupport.rules(w.errors()));
    assertEquals("STATUS.md", w.errors().get(0).file());
    assertEquals(1, w.entries().size());
  }

  // ---- the guard that a part of an earlier milestone never waits (not reachable from a file: waiting-later comes first) ----

  @Test
  void aPartOfAnEarlierMilestoneThatWaitsIsAnError() throws IOException {
    TreeSupport.copyTree(tmp);
    FixtureSet set = FixtureSet.load(tmp, List.of());
    assertEquals(List.of(), set.errors());
    Fixture arith = set.fixtures().stream().filter(f -> f.key().equals("java/spec/Arith.java")).findFirst().orElseThrow();
    Fixture waiting = new Fixture(arith.key(), arith.file(), arith.ext(), arith.pkg(), arith.primary(), arith.header(), List.of("M2-T2c"));
    FixtureSet held = new FixtureSet(tmp, List.of(waiting), List.of(), 1, List.of());
    assertFalse(waiting.active(2));
    assertTrue(waiting.active(3), "a task of an earlier milestone is done");
    List<FixtureError> g = held.guards(2);
    assertEquals(arith.header().parts().size(), g.size(), "one error for each part");
    assertTrue(TreeSupport.rules(g).stream().allMatch("waiting-active"::equals), g.toString());
    assertTrue(g.get(0).message().contains("is of M1, earlier than M2"), g.toString());
    assertEquals(List.of(), held.guards(1), "at M1 its parts are of the current milestone: a golden is the only guard");
    assertEquals(List.of(), new ArrayList<>(held.guards(3)));
  }
}
