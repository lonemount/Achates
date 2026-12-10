package achates.cli;

import achates.conformance.Hashes;
import achates.diff.DiffInputs;
import achates.jvmrun.ObjectInputs;
import achates.jvmrun.RunShape;
import achates.value.*;
import achates.verify.Profile;
import java.util.*;

/**
 * Reviewer tool of review/M6-T1d (no fixture): R11, "every input of a method with no flag stays byte for byte". Prints one line per
 * flag-free recipe: the hash of DiffInputs.lines (the 8-argument entry, which main 325f3d9a2 and the branch both have), the object
 * builder's objects by seed, and the worker shape's wire bytes. expected/r11.txt is this output with main's ArrayInputs, DiffInputs,
 * ObjectInputs and RunShape compiled first on the class path (tools/pin-r11.sh); run.sh runs it on the branch and compares.
 */
public final class Pin1d {
  static final Map<String, ValueType> T = new LinkedHashMap<>();
  static final StringBuilder OUT = new StringBuilder();

  public static void main(String[] args) throws Exception {
    var table = table();
    var loader = Pin1d.class.getClassLoader();
    var builder = new ObjectInputs(table, loader);
    // Objects of the unflagged tables, by seed: the builder's rules without a flag.
    for (String cls : List.of("review.Box", "review.Pair", "review.Bits", "review.Node", "review.Hooked")) {
      for (int seed = 0; seed < 12; seed++) {
        String got;
        try {
          var o = builder.build(new ValueType.Obj(cls), seed);
          got = o.isEmpty() ? "skip" : Dump.dump(o.get(), table);
        } catch (Exception e) {
          got = "error " + e.getMessage();
        }
        line("object " + cls + " seed " + seed, got);
      }
    }
    // Scalar recipes, every profile.
    for (var profile : List.of(Profile.SMOKE, Profile.QUICK, Profile.DEEP)) {
      for (String desc : List.of("I", "BSIJ", "ZC", "J", "IIII", "B", "ZB", "S", "CJ")) {
        for (long seed : new long[] {7, 71}) {
          lines("scalar " + desc + " " + profile.name() + " seed " + seed, "p.S#f(" + desc + ")I", ValueCodec.parseTypes(desc), profile, seed,
              List.of(), List.of(), DiffInputs.ArrayOptions.NONE, Map.of());
        }
      }
    }
    // Bounded scalars (docs/fixture-format.md 9.2).
    lines("bounded I 0..2 QUICK", "p.S#b(I)I", ValueCodec.parseTypes("I"), Profile.QUICK, 7, List.of(), List.of(new DiffInputs.Range(0, 2)),
        DiffInputs.ArrayOptions.NONE, Map.of());
    lines("bounded BB QUICK", "p.S#b(BB)I", ValueCodec.parseTypes("BB"), Profile.QUICK, 7, List.of(),
        Arrays.asList(new DiffInputs.Range(-3, 3), null), DiffInputs.ArrayOptions.NONE, Map.of());
    lines("bounded J DEEP", "p.S#b(J)J", ValueCodec.parseTypes("J"), Profile.DEEP, 71, List.of(), List.of(new DiffInputs.Range(-1000, 1000)),
        DiffInputs.ArrayOptions.NONE, Map.of());
    // Pins first.
    lines("pinned I SMOKE", "p.S#p(I)I", ValueCodec.parseTypes("I"), Profile.SMOKE, 7,
        List.of("{\"v\":\"achates-value/0.1\",\"args\":[12345]}", "{\"v\":\"achates-value/0.1\",\"args\":[0]}"), List.of(), DiffInputs.ArrayOptions.NONE, Map.of());
    // Array recipes.
    for (var profile : List.of(Profile.SMOKE, Profile.QUICK)) {
      for (String desc : List.of("[I", "[[I", "[J[B", "[[[SI", "[I[I", "I[ZJ", "[C")) {
        lines("array " + desc + " " + profile.name(), "p.A#f(" + desc + ")I", ValueCodec.parseTypes(desc), profile, 7, List.of(), List.of(),
            DiffInputs.ArrayOptions.NONE, Map.of());
      }
      lines("array [[I len 1..3 elem -5..5 " + profile.name(), "p.A#g([[I)I", ValueCodec.parseTypes("[[I"), profile, 7, List.of(),
          List.of(new DiffInputs.Range(-5, 5)), new DiffInputs.ArrayOptions(List.of(new DiffInputs.Range(1, 3)), Set.of()), Map.of());
      lines("array [I nullable-option " + profile.name(), "p.A#n([I)I", ValueCodec.parseTypes("[I"), profile, 7, List.of(), List.of(),
          new DiffInputs.ArrayOptions(List.of(), Set.of(0)), Map.of());
      lines("array [[I nullable-option " + profile.name(), "p.A#n([[I)I", ValueCodec.parseTypes("[[I"), profile, 7, List.of(), List.of(),
          new DiffInputs.ArrayOptions(List.of(), Set.of(0)), Map.of());
    }
    lines("array [[J DEEP", "p.A#f([[J)I", ValueCodec.parseTypes("[[J"), Profile.DEEP, 7, List.of(), List.of(), DiffInputs.ArrayOptions.NONE, Map.of());
    // Object recipes: the candidates are the builder's objects of seeds 0 to 9 (as Diff.inputs collects them), read back through the codec.
    var box = new ValueType.Obj("review.Box");
    var pair = new ValueType.Obj("review.Pair");
    var choices = new LinkedHashMap<Integer, List<Datum>>();
    var boxes = new ArrayList<Datum>();
    var pairs = new ArrayList<Datum>();
    for (int seed = 0; seed < 10; seed++) {
      builder.build(box, seed).ifPresent(o -> boxes.add(Dump.datum(o, box, table)));
      builder.build(pair, seed).ifPresent(o -> pairs.add(Dump.datum(o, pair, table)));
    }
    for (var profile : List.of(Profile.SMOKE, Profile.QUICK)) {
      choices.clear(); choices.put(0, boxes);
      lines("object (Lreview/Box;)I " + profile.name(), "review.Box#f(Lreview/Box;)I", ValueCodec.parseTypes("Lreview/Box;", table), profile, 7, List.of(), List.of(),
          DiffInputs.ArrayOptions.NONE, choices);
      choices.clear(); choices.put(0, boxes);
      lines("object (Lreview/Box;I)I " + profile.name(), "review.Box#g(Lreview/Box;I)I", ValueCodec.parseTypes("Lreview/Box;I", table), profile, 7, List.of(), List.of(),
          DiffInputs.ArrayOptions.NONE, choices);
      choices.clear(); choices.put(0, pairs); choices.put(3, boxes);
      lines("object (Lreview/Pair;J[ILreview/Box;)I " + profile.name(), "review.Pair#h(Lreview/Pair;J[ILreview/Box;)I", ValueCodec.parseTypes("Lreview/Pair;J[ILreview/Box;", table),
          profile, 7, List.of(), List.of(), DiffInputs.ArrayOptions.NONE, choices);
      choices.clear(); choices.put(0, boxes);
      lines("object instance (Lreview/Box;[I)I " + profile.name(), "review.Box#i(Lreview/Box;[I)I", ValueCodec.parseTypes("Lreview/Box;[I", table), profile, 7, List.of(), List.of(),
          DiffInputs.ArrayOptions.NONE, choices);
    }
    // Worker shapes: the wire bytes of flag-free shapes.
    line("wire STATIC", RunShape.STATIC.wire());
    for (boolean instance : List.of(false, true)) {
      line("wire all instance=" + instance, new RunShape(instance, layouts(), Set.of("review.Box", "review.Pair", "review.Node", "review.Hooked", "review.Base", "review.SubBase")).wire());
      line("wire box instance=" + instance, new RunShape(instance, List.of(layouts().get(0)), Set.of("review.Box")).wire());
      line("wire bits instance=" + instance, new RunShape(instance, List.of(layouts().get(2)), Set.of()).wire());
    }
    System.out.print(OUT);
  }

  static void lines(String label, String id, List<ValueType> types, Profile profile, long seed, List<String> pins, List<DiffInputs.Range> ranges,
      DiffInputs.ArrayOptions arrays, Map<Integer, List<Datum>> objects) {
    try {
      var lines = DiffInputs.lines(id, types, profile, seed, pins, ranges, arrays, objects);
      line(label, lines.size() + " lines " + Hashes.lines(lines));
    } catch (RuntimeException e) {
      line(label, "error " + e.getMessage());
    }
  }

  static void line(String label, String value) {
    OUT.append(label).append('\t').append(value).append('\n');
  }

  /** The unflagged class table of tools/probes/Flags1d.java (the two-argument FieldDecl: both flags false). */
  static List<ClassTable.Layout> layouts() {
    return List.of(
        new ClassTable.Layout("review.Box", ClassTable.Kind.FINAL, List.of(new ClassTable.FieldDecl("x", "I"), new ClassTable.FieldDecl("optional", "[I"),
            new ClassTable.FieldDecl("rows", "[[I"), new ClassTable.FieldDecl("required", "[I"))),
        new ClassTable.Layout("review.Pair", ClassTable.Kind.FINAL, List.of(new ClassTable.FieldDecl("a", "Lreview/Box;"), new ClassTable.FieldDecl("b", "Lreview/Box;"),
            new ClassTable.FieldDecl("u", "J"))),
        new ClassTable.Layout("review.Bits", ClassTable.Kind.FINAL, List.of(new ClassTable.FieldDecl("ub", "B"), new ClassTable.FieldDecl("us", "S"),
            new ClassTable.FieldDecl("ui", "I"), new ClassTable.FieldDecl("ul", "J"))),
        new ClassTable.Layout("review.Node", ClassTable.Kind.FINAL, List.of(new ClassTable.FieldDecl("next", "Lreview/Node;"), new ClassTable.FieldDecl("v", "I"))),
        new ClassTable.Layout("review.Base", ClassTable.Kind.CLASS, List.of(new ClassTable.FieldDecl("q", "I"))),
        new ClassTable.Layout("review.SubBase", ClassTable.Kind.FINAL, List.of()),
        new ClassTable.Layout("review.Hooked", ClassTable.Kind.FINAL, List.of(new ClassTable.FieldDecl("inner", "Lreview/Base;"), new ClassTable.FieldDecl("rows", "[[I"),
            new ClassTable.FieldDecl("required", "[I"))));
  }

  static ClassTable table() {
    return new ClassTable(layouts());
  }
}
