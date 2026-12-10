package achates.diff;

import static org.junit.jupiter.api.Assertions.*;

import achates.conformance.Hashes;
import achates.conformance.Verdict;
import achates.value.*;
import achates.verify.Profile;
import java.util.*;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** KN4/KU4 input boundaries, with content pins measured on main 73f28f544 before this change. */
@Tag("fast")
class FlagInputsTest {
  private static final ValueType.Array ROWS = new ValueType.Array(new ValueType.Array(ValueType.INT));
  private static final ValueType.Obj BOX = new ValueType.Obj("p.Box");
  private static final Datum.Obj OBJECT = new Datum.Obj(List.of(new Datum.Obj.Member("x", new Value.Int(7))));

  @Test void flagFreeNamedMethodsKeepEveryInputByte() {
    List<String> ids = List.of("p.Stable#scalar(BSIJ)I", "p.Stable#array([[II)I", "p.Stable#object(Lp/Box;J)I");
    List<List<ValueType>> types = List.of(List.of(ValueType.BYTE, ValueType.SHORT, ValueType.INT, ValueType.LONG),
        List.of(ROWS, ValueType.INT), List.of(BOX, ValueType.LONG));
    var choices = Map.<Integer,List<Datum>>of(0, List.of(OBJECT, new Datum.Obj(List.of(new Datum.Obj.Member("x", new Value.Int(-1))))));
    String[][] pins = {
        {"15d690dbb392504696c8e7a298bd55530225a20ba5d106480ae401ea5595a746", "96574f084b7bb64fab18958cdae87d43851dfd4a91b3842fc4120e7a7722287d", "34530ad4d8fb2bee18ea8b43898aaf52ffc8e6f51a8a484a0603babb7b1d89ff"},
        {"67aeaa273ab501182978f63cf2bf20d05e4212ee3fada9c311fd94a7a95e80dd", "c4de2ff361d52e07815f7e20d18e02ee85c01f9660705cef5b52b31d5f9ca6fa", "60fca6e6bfe0c0e9199216356920343dea0dc6e30c6976200047ef98358e66e5"}};
    for (int p = 0; p < 2; p++) for (int k = 0; k < ids.size(); k++) {
      var lines = DiffInputs.lines(ids.get(k), types.get(k), p == 0 ? Profile.SMOKE : Profile.QUICK,
          71, List.of(), List.of(), DiffInputs.ArrayOptions.NONE, k == 2 ? choices : Map.of(), Set.of(), Set.of());
      assertEquals(pins[p][k], Hashes.lines(lines), ids.get(k));
    }
  }

  @Test void nullableRootIsAnInputButEveryNestedRowRemainsNonNull() throws Exception {
    for (var profile : List.of(Profile.SMOKE, Profile.QUICK)) {
      for (boolean nullable : List.of(false, true)) {
        var lines = DiffInputs.lines("p.F#rows([[I)I", List.of(ROWS), profile, 7, List.of(), List.of(),
            DiffInputs.ArrayOptions.NONE, Map.of(), nullable ? Set.of(0) : Set.of(), Set.of());
        boolean sawNull = false;
        for (var line : lines) {
          var root = ValueCodec.decodeInput(line, List.of(ROWS)).getFirst();
          if (root instanceof Datum.Null) sawNull = true;
          else for (var row : ((Datum.Arr) root).elements()) assertInstanceOf(Datum.Arr.class, row, line);
        }
        assertEquals(nullable, sawNull);
        if (nullable) assertEquals(ValueCodec.encodeInput(List.of(Datum.NULL)), lines.getFirst());
      }
    }
  }

  @Test void objectNullPrecedesTheCuratedCapAndUnmarkedObjectIsAlwaysPresent() throws Exception {
    var choices = new ArrayList<Datum>();
    for (int k = 0; k < 80; k++) choices.add(new Datum.Obj(List.of(new Datum.Obj.Member("x", new Value.Int(k)))));
    for (boolean nullable : List.of(false, true)) {
      var lines = DiffInputs.lines("p.F#object(Lp/Box;)I", List.of(BOX), Profile.SMOKE, 7, List.of(), List.of(),
          DiffInputs.ArrayOptions.NONE, Map.of(0, choices), nullable ? Set.of(0) : Set.of(), Set.of());
      assertEquals(60, lines.size());
      assertEquals(nullable, lines.contains(ValueCodec.encodeInput(List.of(Datum.NULL))));
      if (nullable) assertEquals(ValueCodec.encodeInput(List.of(Datum.NULL)), lines.getFirst());
    }
  }

  @Test void unsignedEdgesUseTheSameCarrierBitsAlsoBesideAReferenceAndWithinBounds() throws Exception {
    for (ValueType type : List.of(ValueType.BYTE, ValueType.SHORT, ValueType.INT, ValueType.LONG)) {
      long min = switch ((ValueType.Prim) type) { case BYTE -> -128; case SHORT -> -32768; case INT -> Integer.MIN_VALUE; default -> Long.MIN_VALUE; };
      long max = ~min;
      var expected = List.of(0L, 1L, max, min, -1L, 2L, max - 1, min + 1, -2L);
      for (boolean mixed : List.of(false, true)) {
        var types = mixed ? List.of(type, ROWS) : List.of(type);
        var lines = DiffInputs.lines("p.F#unsigned(" + type.descriptor() + (mixed ? "[[I" : "") + ")I", types,
            Profile.SMOKE, 7, List.of(), List.of(), DiffInputs.ArrayOptions.NONE, Map.of(), Set.of(), Set.of(0));
        var actual = new ArrayList<Long>();
        for (int k = 0; k < expected.size(); k++) {
          var value = ValueCodec.decodeInput(lines.get(k), types).getFirst();
          actual.add(value instanceof Value.Long v ? v.value() : (long) ((Value.Int) value).value());
        }
        assertEquals(expected, actual, type.descriptor());
      }
      var bounded = DiffInputs.lines("p.F#bounded(" + type.descriptor() + ")I", List.of(type), Profile.QUICK, 7,
          List.of(), List.of(new DiffInputs.Range(0, 2)), DiffInputs.ArrayOptions.NONE, Map.of(), Set.of(), Set.of(0));
      for (String line : bounded) {
        var v = ValueCodec.decodeInput(line, List.of(type)).getFirst();
        long n = v instanceof Value.Long x ? x.value() : ((Value.Int) v).value();
        assertTrue(n >= 0 && n <= 2, line);
      }
    }
  }

  @Test void writtenNullRootComparesWithNoneAndNotWithSome() {
    String none = ValueCodec.encodeOutcome(new Outcome.Ok(null, List.of(Datum.NULL)));
    String some = ValueCodec.encodeOutcome(new Outcome.Ok(null, List.of(new Datum.Arr(List.of()))));
    assertEquals(Verdict.EQUAL, Verdict.of(none, none, null, List.of(ROWS)));
    assertEquals(Verdict.MISMATCH, Verdict.of(none, some, null, List.of(ROWS)));
    assertEquals(Verdict.MISMATCH, Verdict.of(some, none, null, List.of(ROWS)));
  }
}
