package achates.conformance;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class OpResultTest {
  @Test
  void aResultRoundTripsThroughTheMemoStore() {
    OpResult r = new OpResult("ishl", OpResult.Status.FAIL, new Rows.Counts(60, 20000, 200), 2,
        List.of(new OpResult.Mismatch(1, Verdict.MISMATCH, "in1", "jvm1", "model1"),
            new OpResult.Mismatch(7, Verdict.BOTH_DIVERGE, "in7", "jvm7", "model7")),
        0, 0, 0, 1234, 56, false, "");
    OpResult back = OpResult.deserialize(r.serialize());
    assertEquals(r, back);
    assertFalse(back.cached());
    assertTrue(back.asCached().cached());
    assertFalse(r.passed());
  }

  @Test
  void aPassKeepsItsTimes() {
    OpResult r = new OpResult("iadd", OpResult.Status.PASS, new Rows.Counts(60, 0, 0), 0, List.of(), 0, 0, 0, 900, 40, false, "");
    OpResult back = OpResult.deserialize(r.serialize());
    assertEquals(r, back);
    assertTrue(back.passed());
    assertEquals(40, back.modelMillis());
  }

  @Test
  void anErrorKeepsItsNote() {
    OpResult r = OpResult.error("idiv", "line one\nline two\twith a tab");
    assertEquals("line one line two with a tab", OpResult.deserialize(r.serialize()).note());
  }

  @Test
  void aStoredFileOfAnotherKindIsRefused() {
    org.junit.jupiter.api.Assertions.assertThrows(IllegalArgumentException.class,
        () -> OpResult.deserialize("something else\n".getBytes(java.nio.charset.StandardCharsets.UTF_8)));
  }
}
