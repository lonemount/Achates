package achates.evidence;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.evidence.ReasonMatch.Found;
import achates.fixture.Part.Reason;
import java.util.List;
import org.junit.jupiter.api.Test;

class ReasonMatchTest {
  private static Reason r(String code) {
    return new Reason(code, null);
  }

  private static Reason r(String code, String detail) {
    return new Reason(code, detail);
  }

  private static Found f(String code) {
    return new Found(code, null);
  }

  private static Found f(String code, String detail) {
    return new Found(code, detail);
  }

  @Test
  void equalSetsMatchWhateverTheOrder() {
    assertEquals(List.of(), ReasonMatch.compare(List.of(r("FLOAT"), r("UNKNOWN_EXTERNAL")), List.of(f("UNKNOWN_EXTERNAL", "p.A#f()V"), f("FLOAT", "D"))));
  }

  @Test
  void aBareCodeMatchesAnyNumberOfReasonsWithAnyDetails() {
    assertEquals(List.of(), ReasonMatch.compare(List.of(r("FLOAT")), List.of(f("FLOAT", "F"), f("FLOAT", "D"), f("FLOAT"))));
  }

  @Test
  void aMissingAndAnUnlistedCodeAreBothReported() {
    List<String> p = ReasonMatch.compare(List.of(r("FLOAT")), List.of(f("INVOKEDYNAMIC")));
    assertEquals(2, p.size());
    assertTrue(p.get(0).contains("lists FLOAT"), p.toString());
    assertTrue(p.get(1).contains("manifest has INVOKEDYNAMIC"), p.toString());
  }

  @Test
  void listedDetailsMustAllOccurAndNoOtherMayBeThere() {
    List<Reason> want = List.of(r("UNSUPPORTED_INSN", "jsr"), r("UNSUPPORTED_INSN", "ret"));
    assertEquals(List.of(), ReasonMatch.compare(want, List.of(f("UNSUPPORTED_INSN", "ret"), f("UNSUPPORTED_INSN", "jsr"), f("UNSUPPORTED_INSN", "jsr"))));
    List<String> missing = ReasonMatch.compare(want, List.of(f("UNSUPPORTED_INSN", "jsr")));
    assertEquals(1, missing.size());
    assertTrue(missing.get(0).contains("UNSUPPORTED_INSN:ret"), missing.toString());
    List<String> extra = ReasonMatch.compare(want, List.of(f("UNSUPPORTED_INSN", "jsr"), f("UNSUPPORTED_INSN", "ret"), f("UNSUPPORTED_INSN", "astore")));
    assertEquals(1, extra.size());
    assertTrue(extra.get(0).contains("astore"), extra.toString());
  }

  @Test
  void aManifestReasonWithNoDetailIsAnotherDetailWhenTheHeaderListsDetails() {
    List<String> p = ReasonMatch.compare(List.of(r("UNSUPPORTED_INSN", "jsr")), List.of(f("UNSUPPORTED_INSN", "jsr"), f("UNSUPPORTED_INSN")));
    assertEquals(1, p.size());
    assertTrue(p.get(0).contains("no detail"), p.toString());
  }

  @Test
  void anEmptyManifestAgainstAReject() {
    List<String> p = ReasonMatch.compare(List.of(r("FLOAT")), List.of());
    assertEquals(1, p.size());
    assertTrue(p.get(0).contains("no reason"), p.toString());
  }
}
