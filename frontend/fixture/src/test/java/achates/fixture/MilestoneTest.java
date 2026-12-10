package achates.fixture;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
class MilestoneTest {
  @TempDir Path tmp;

  @Test
  void theRoadIsThePlanSection14Order() {
    assertEquals(List.of(0, 1, 2, 3, 4, 5, 6, 7, 8, 12, 10, 11, 14, 13, 9), Milestone.road());
    assertTrue(Milestone.isBefore(8, 12));
    assertTrue(Milestone.isBefore(12, 10));
    assertTrue(Milestone.isBefore(13, 9));
    assertTrue(Milestone.isAtMost(12, 12));
    assertTrue(Milestone.isAtLeast(10, 12));
    assertTrue(Milestone.isAfter(9, 13));
    assertFalse(Milestone.isAfter(12, 10));
    assertEquals(9, Milestone.last());
  }

  @Test
  void onlyRoadTokensParse() {
    for (int milestone : Milestone.road()) {
      assertEquals(milestone, Milestone.parse("M" + milestone));
    }
    for (String malformed : List.of("M01", "M15", "M999999", "M-1", "C2", "M")) {
      assertEquals(-1, Milestone.parse(malformed), malformed);
    }
    assertThrows(IllegalArgumentException.class, () -> Milestone.compare(12, 15));
  }

  @Test
  void currentReadsTheFirstTokenAndRefusesOneOffTheRoad() throws Exception {
    Files.writeString(tmp.resolve("STATUS.md"), "prose `**Milestone:** M12`\n**Milestone:** M10\n");
    assertEquals(12, Milestone.current(tmp));
    Files.writeString(tmp.resolve("STATUS.md"), "**Milestone:** M15\n");
    assertTrue(assertThrows(IllegalStateException.class, () -> Milestone.current(tmp)).getMessage().contains("malformed milestone 'M15'"));
    Files.writeString(tmp.resolve("STATUS.md"), "**Milestone:** M01\n");
    assertThrows(IllegalStateException.class, () -> Milestone.current(tmp));
  }
}
