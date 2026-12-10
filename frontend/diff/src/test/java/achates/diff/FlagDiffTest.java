package achates.diff;

import static org.junit.jupiter.api.Assertions.*;
import achates.jvmrun.RunShape;
import achates.value.*;
import achates.verify.*;
import java.nio.file.*;
import java.util.*;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** Full diff/worker input path and the T? post comparison used by evidence's differential results. */
@Tag("fast")
class FlagDiffTest {
  @TempDir Path tmp;
  static final String CLASS = "ex.FlagBox", METHOD = CLASS + "#touch(Lex/FlagBox;)V";
  static final ValueType.Obj TYPE = new ValueType.Obj(CLASS);
  static RunShape shape(boolean nullable) {
    return new RunShape(false, List.of(new ClassTable.Layout(CLASS, ClassTable.Kind.FINAL, List.of(
        new ClassTable.FieldDecl("x", "I", false, true), new ClassTable.FieldDecl("optional", "[I", true, false)))),
        Set.of(CLASS), nullable ? Set.of(0) : Set.of(), Set.of());
  }
  Unit unit(boolean nullable) throws Exception {
    return new Unit("flags", List.of(Path.of(ex.FlagBox.class.getProtectionDomain().getCodeSource().getLocation().toURI())),
        "model-flags", List.of(METHOD), () -> new Unit.Prepared(tmp.resolve("model"), Set.of(METHOD)), Map.of(), null, null,
        Map.of(), Map.of(), Map.of(METHOD, new Unit.Shape(List.of(0), DiffInputs.ArrayOptions.NONE, shape(nullable))));
  }
  Diff.Config config() {
    return new Diff.Config(Profile.SMOKE, 7, new MemoCache(tmp.resolve("cache")), tmp.resolve("pins"), "runtime", "lean", "jdk", 5000, 5000, 1);
  }
  static class Oracle implements Sides {
    final Sides.Real real = new Sides.Real(null);
    final boolean corruptNone;
    List<String> inputs;
    Oracle(boolean corruptNone) { this.corruptNone = corruptNone; }
    @Override public Answers jvm(List<Path> cp, String id, List<Integer> writes, List<String> inputs, long timeout) {
      throw new AssertionError("missing flag metadata");
    }
    @Override public Answers jvm(List<Path> cp, String hash, String id, List<Integer> writes, List<String> inputs, long timeout, RunShape shape) throws Exception {
      this.inputs = inputs;
      return real.jvm(cp, hash, id, writes, inputs, timeout, shape);
    }
    @Override public Optional<Datum> objectInput(List<Path> cp, String hash, RunShape shape, ValueType.Obj type, int seed) throws Exception {
      return real.objectInput(cp, hash, shape, type, seed);
    }
    @Override public Answers model(Path exe, String id, List<String> lines, long timeout, long startup) throws Exception {
      var out = new ArrayList<String>();
      var table = shape(true).classes();
      for (String line : lines) {
        var value = ValueCodec.decodeInput(line, List.of(TYPE), table).getFirst();
        Datum post;
        if (value instanceof Datum.Null) post = corruptNone ? table.object(TYPE, List.of(new Value.Int(0), Datum.NULL)) : Datum.NULL;
        else {
          var object = (Datum.Obj) value;
          post = table.object(TYPE, List.of(new Value.Int(((Value.Int) object.get("x")).value() + 1), object.get("optional")));
        }
        out.add(ValueCodec.encodeOutcome(new Outcome.Ok(null, List.of(post))));
      }
      return new Answers(out, 0, 0, "");
    }
    @Override public void endUnit() { real.endUnit(); }
    @Override public void close() { real.close(); }
  }

  @Test void nullableRootAndFieldsReachBothSidesAndMemoizeUnderTheirFlags() throws Exception {
    try (var sides = new Oracle(false)) {
      var result = new Diff(config(), sides).run(List.of(unit(true))).getFirst();
      assertEquals(MethodResult.Status.PASS, result.status(), result.toString());
      assertEquals(0, result.mismatchCount());
      assertTrue(sides.inputs.contains(ValueCodec.encodeInput(List.of(Datum.NULL))));
      assertTrue(sides.inputs.stream().anyMatch(s -> s.contains("\"optional\":null")));
      assertTrue(new Diff(config(), sides).run(List.of(unit(true))).getFirst().cached());
      var changed = new Diff(config(), sides).run(List.of(unit(false))).getFirst();
      assertFalse(changed.cached());
      assertEquals(MethodResult.Status.PASS, changed.status());
      assertFalse(sides.inputs.contains(ValueCodec.encodeInput(List.of(Datum.NULL))));
    }
  }

  @Test void aModelThatWritesSomeForAnEntryNullFailsTheDifferential() throws Exception {
    try (var sides = new Oracle(true)) {
      var result = new Diff(config(), sides).run(List.of(unit(true))).getFirst();
      assertEquals(MethodResult.Status.FAIL, result.status(), result.toString());
      assertEquals(1, result.mismatchCount());
    }
  }
}
