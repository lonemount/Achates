package achates.conformance;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.value.ValueType;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class VerdictTest {
  private static final String V = "{\"v\":\"achates-value/0.1\",";
  private static String ok(String v) {
    return V + "\"ok\":" + v + ",\"post\":[]}";
  }

  private static String threw(String c) {
    return V + "\"throw\":\"" + c + "\"}";
  }

  private static final String TIMEOUT = V + "\"timeout\":true}";
  private static final String DIV = V + "\"div\":true}";
  private static final String FAIL = V + "\"fail\":\"crash\"}";
  private static final String AE = "java.lang.ArithmeticException";

  private static Verdict of(String jvm, String model) {
    return Verdict.of(jvm, model, ValueType.INT);
  }

  @Test
  void equalValuesAndEqualClassesPass() {
    assertEquals(Verdict.EQUAL, of(ok("5"), ok("5")));
    assertEquals(Verdict.EQUAL, of(threw(AE), threw(AE)));
    assertTrue(Verdict.EQUAL.isPass());
  }

  @Test
  void aDifferentValueOrClassIsAMismatch() {
    assertEquals(Verdict.MISMATCH, of(ok("5"), ok("6")));
    assertEquals(Verdict.MISMATCH, of(threw(AE), threw("java.lang.Error")));
  }

  @Test
  void threwIsAFieldOfItsOwn() {
    // a returned value never equals a thrown exception, whatever the value
    assertEquals(Verdict.MISMATCH, of(ok("0"), threw(AE)));
    assertEquals(Verdict.MISMATCH, of(threw(AE), ok("0")));
    assertEquals(Verdict.MISMATCH, of(ok("-2147483648"), threw(AE)));
  }

  @Test
  void aTimeoutIsNeverAPass() {
    assertEquals(Verdict.BOTH_DIVERGE, of(TIMEOUT, DIV));
    assertEquals(Verdict.BOTH_TIMEOUT, of(TIMEOUT, TIMEOUT));
    assertEquals(Verdict.MISMATCH, of(TIMEOUT, ok("1")));
    assertEquals(Verdict.MISMATCH, of(ok("1"), TIMEOUT));
    assertEquals(Verdict.MISMATCH, of(ok("1"), DIV));
    for (Verdict v : new Verdict[] {Verdict.BOTH_DIVERGE, Verdict.BOTH_TIMEOUT, Verdict.MISMATCH, Verdict.UNREADABLE}) {
      assertFalse(v.isPass());
    }
  }

  @Test
  void aFailIsNeverEqualToAnything() {
    assertEquals(Verdict.MISMATCH, of(FAIL, FAIL));
    assertEquals(Verdict.MISMATCH, of(FAIL, ok("1")));
    assertEquals(Verdict.MISMATCH, of(DIV, DIV));
  }

  @Test
  void aLineThatIsNotOfTheFormatIsUnreadable() {
    assertEquals(Verdict.UNREADABLE, of(ok("5"), "garbage"));
    assertEquals(Verdict.UNREADABLE, of("", ok("5")));
    assertEquals(Verdict.UNREADABLE, of(ok("5"), ok("\"5\"")));   // a long spelling for an int
    assertEquals(Verdict.UNREADABLE, of(ok("5"), ok("true")));
  }

  @Test
  void longsAreCompared() {
    assertEquals(Verdict.EQUAL, Verdict.of(ok("\"9007199254740993\""), ok("\"9007199254740993\""), ValueType.LONG));
    assertEquals(Verdict.MISMATCH, Verdict.of(ok("\"9007199254740993\""), ok("\"9007199254740992\""), ValueType.LONG));
  }

  @Test
  void idsRoundTrip() {
    for (Verdict v : Verdict.values()) {
      assertEquals(v, Verdict.byId(v.id()));
    }
  }
}
