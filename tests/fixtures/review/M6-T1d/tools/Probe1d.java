package achates.cli;

import achates.conformance.Verdict;
import achates.diff.*;
import achates.ir.Ir;
import achates.jvmrun.*;
import achates.jvmrun.Wire1d;
import achates.value.*;
import achates.verify.*;
import java.nio.file.*;
import java.util.*;

/**
 * Reviewer driver of review/M6-T1d (no fixture), in the cli package for HarnessShapes and DiffUnits.shapes. One line per check, `ok` or
 * `FAIL`; exit 1 on any FAIL. The texts: docs/promise/assumptions.md 2 (nonnull's two parts and their M6 exceptions), 3 and 5;
 * same-behavior.md 2 (T?, unsigned) and 3.1 item 2; docs/value-format.md 12 to 14; docs/fixture-format.md 9.1.
 *
 *   java -cp <lib/*>:<probes>:<cls> achates.cli.Probe1d <scratch dir> <probe class dir> [<kt1d.ir.json>]
 *   java ... achates.cli.Probe1d gen <ir.json> <method id> <profile> <seed>      prints the harness's lines for the document's flags
 */
public final class Probe1d {
  static int fails = 0, oks = 0;
  static final ValueType.Obj BOX = new ValueType.Obj("review.Box"), PAIR = new ValueType.Obj("review.Pair"), BITS = new ValueType.Obj("review.Bits"),
      NODE = new ValueType.Obj("review.Node"), HOOKED = new ValueType.Obj("review.Hooked"), HOOKED2 = new ValueType.Obj("review.Hooked2");
  static final ValueType.Array ROWS = new ValueType.Array(new ValueType.Array(ValueType.INT));
  static final String V = "{\"v\":\"achates-value/0.1\",\"args\":";
  static final String O = "{\"v\":\"achates-value/0.1\",";

  public static void main(String[] args) throws Exception {
    if (args[0].equals("gen")) {
      gen(Path.of(args[1]), args[2], Profile.byName(args[3]), Long.parseLong(args[4]));
      return;
    }
    Path scratch = Path.of(args[0]);
    Path probes = Path.of(args[1]);
    sectionA();
    sectionB();
    sectionC();
    sectionD(args.length > 2 ? Path.of(args[2]) : null);
    sectionE(scratch, probes);
    System.out.println("Probe1d: " + oks + " ok, " + fails + " failed");
    System.exit(fails == 0 ? 0 : 1);
  }

  static void ok(String what) { oks++; System.out.println("ok   " + what); }
  static void fail(String what) { fails++; System.out.println("FAIL " + what); }
  static void check(boolean b, String what) { if (b) ok(what); else fail(what); }

  // ---------------------------------------------------------------------------------------------------------------------------- tables

  /** The class table of tools/probes/Flags1d.java with the flags set as the lifter will write them. */
  static List<ClassTable.Layout> flagged() {
    return List.of(
        new ClassTable.Layout("review.Box", ClassTable.Kind.FINAL, List.of(new ClassTable.FieldDecl("x", "I"), new ClassTable.FieldDecl("optional", "[I", true, false),
            new ClassTable.FieldDecl("rows", "[[I", true, false), new ClassTable.FieldDecl("required", "[I"))),
        new ClassTable.Layout("review.Pair", ClassTable.Kind.FINAL, List.of(new ClassTable.FieldDecl("a", "Lreview/Box;", true, false), new ClassTable.FieldDecl("b", "Lreview/Box;"),
            new ClassTable.FieldDecl("u", "J", false, true))),
        new ClassTable.Layout("review.Bits", ClassTable.Kind.FINAL, List.of(new ClassTable.FieldDecl("ub", "B", false, true), new ClassTable.FieldDecl("us", "S", false, true),
            new ClassTable.FieldDecl("ui", "I", false, true), new ClassTable.FieldDecl("ul", "J", false, true))),
        new ClassTable.Layout("review.Node", ClassTable.Kind.FINAL, List.of(new ClassTable.FieldDecl("next", "Lreview/Node;", true, false), new ClassTable.FieldDecl("v", "I"))),
        new ClassTable.Layout("review.Base", ClassTable.Kind.CLASS, List.of(new ClassTable.FieldDecl("q", "I"))),
        new ClassTable.Layout("review.SubBase", ClassTable.Kind.FINAL, List.of()),
        new ClassTable.Layout("review.Hooked", ClassTable.Kind.FINAL, List.of(new ClassTable.FieldDecl("inner", "Lreview/Base;", true, false), new ClassTable.FieldDecl("rows", "[[I", true, false),
            new ClassTable.FieldDecl("required", "[I"))),
        new ClassTable.Layout("review.Hooked2", ClassTable.Kind.FINAL, List.of(new ClassTable.FieldDecl("required", "[I"), new ClassTable.FieldDecl("inner", "Lreview/Base;", true, false))));
  }

  /** The same table without a flag (what main had). */
  static List<ClassTable.Layout> plain() {
    var out = new ArrayList<ClassTable.Layout>();
    for (var l : flagged()) out.add(new ClassTable.Layout(l.name(), l.kind(), l.fields().stream().map(f -> new ClassTable.FieldDecl(f.name(), f.descriptor())).toList()));
    return out;
  }

  static final Set<String> OWNED = Set.of("review.Box", "review.Pair", "review.Node", "review.Hooked", "review.Hooked2", "review.Base", "review.SubBase", "review.Bits");

  // ------------------------------------------------------------------------------------------------------------ A. the generator's domain

  record Recipe(String id, String desc, Set<Integer> nullable, Set<Integer> unsigned, List<DiffInputs.Range> ranges, DiffInputs.ArrayOptions arrays) {}

  static void sectionA() throws Exception {
    System.out.println("== A. DiffInputs.lines with flags: null root iff marked, never a null row, unsigned bits first, bounds kept");
    var table = new ClassTable(flagged());
    var objects = new ObjectInputs(table, Probe1d.class.getClassLoader());
    var boxes = new ArrayList<Datum>();
    var pairs = new ArrayList<Datum>();
    for (int seed = 0; seed < 12; seed++) {
      objects.build(BOX, seed).ifPresent(o -> boxes.add(Dump.datum(o, BOX, table)));
      objects.build(PAIR, seed).ifPresent(o -> pairs.add(Dump.datum(o, PAIR, table)));
    }
    var none = DiffInputs.ArrayOptions.NONE;
    var recipes = List.of(
        new Recipe("p.A#a([I)I", "[I", Set.of(0), Set.of(), List.of(), none),
        new Recipe("p.A#b([[I)I", "[[I", Set.of(0), Set.of(), List.of(), none),
        new Recipe("p.A#c([[[J)I", "[[[J", Set.of(0), Set.of(), List.of(), none),
        new Recipe("p.A#d([I[I)I", "[I[I", Set.of(1), Set.of(), List.of(), none),
        new Recipe("p.A#e([II)I", "[II", Set.of(0), Set.of(1), List.of(), none),
        new Recipe("p.A#f(I[[I)I", "I[[I", Set.of(1), Set.of(0), List.of(), none),
        new Recipe("p.A#g([[I)I", "[[I", Set.of(0), Set.of(), List.of(new DiffInputs.Range(-5, 5)), new DiffInputs.ArrayOptions(List.of(new DiffInputs.Range(1, 3)), Set.of())),
        new Recipe("p.A#h([[B[[S)I", "[[B[[S", Set.of(0, 1), Set.of(), List.of(), none),
        new Recipe("p.S#a(BSIJ)I", "BSIJ", Set.of(), Set.of(0, 1, 2, 3), List.of(), none),
        new Recipe("p.S#b(B)I", "B", Set.of(), Set.of(0), List.of(), none),
        new Recipe("p.S#c(S)I", "S", Set.of(), Set.of(0), List.of(), none),
        new Recipe("p.S#d(I)I", "I", Set.of(), Set.of(0), List.of(), none),
        new Recipe("p.S#e(J)J", "J", Set.of(), Set.of(0), List.of(), none),
        new Recipe("p.S#f(IB)I", "IB", Set.of(), Set.of(1), Arrays.asList(null, new DiffInputs.Range(0, 2)), none),
        new Recipe("p.S#g(JZ)I", "JZ", Set.of(), Set.of(0), List.of(), none),
        new Recipe("review.Box#o(Lreview/Box;)I", "Lreview/Box;", Set.of(0), Set.of(), List.of(), none),
        new Recipe("review.Box#p(Lreview/Box;I)I", "Lreview/Box;I", Set.of(0), Set.of(1), List.of(), none),
        new Recipe("review.Pair#q(Lreview/Pair;[I)I", "Lreview/Pair;[I", Set.of(0, 1), Set.of(), List.of(), none),
        new Recipe("review.Box#r(Lreview/Box;Lreview/Box;)I", "Lreview/Box;Lreview/Box;", Set.of(1), Set.of(), List.of(), none),
        new Recipe("review.Box#s(Lreview/Box;[I)I", "Lreview/Box;[I", Set.of(), Set.of(), List.of(), none));
    for (var profile : List.of(Profile.SMOKE, Profile.QUICK)) {
      for (var r : recipes) {
        var types = ValueCodec.parseTypes(r.desc(), table);
        var choices = new LinkedHashMap<Integer, List<Datum>>();
        for (int k = 0; k < types.size(); k++) {
          if (types.get(k) instanceof ValueType.Obj o) choices.put(k, o.equals(PAIR) ? pairs : boxes);
        }
        for (boolean pinned : List.of(false, true)) {
          var pins = pinned ? List.of(V + "[" + pinOf(types) + "]}") : List.<String>of();
          List<String> lines;
          try {
            lines = DiffInputs.lines(r.id(), types, profile, 7, pins, r.ranges(), r.arrays(), choices, r.nullable(), r.unsigned());
          } catch (RuntimeException e) {
            fail(r.id() + " " + profile.name() + (pinned ? " pinned" : "") + ": " + e);
            continue;
          }
          String label = r.id() + " " + profile.name() + (pinned ? " pinned" : "") + " (" + lines.size() + " lines)";
          boolean[] sawNull = new boolean[types.size()];
          boolean nullRow = false, outOfBounds = false, pinFirst = true;
          var values = new ArrayList<Set<Long>>();
          for (int k = 0; k < types.size(); k++) values.add(new LinkedHashSet<>());
          List<List<Long>> firstNine = new ArrayList<>();
          for (int k = 0; k < types.size(); k++) firstNine.add(new ArrayList<>());
          for (int n = 0; n < lines.size(); n++) {
            var row = ValueCodec.decodeInput(lines.get(n), types, table);
            if (pinned && n == 0 && !lines.get(0).equals(pins.get(0))) pinFirst = false;
            for (int k = 0; k < row.size(); k++) {
              var d = row.get(k);
              if (d instanceof Datum.Null) {
                sawNull[k] = true;
                if (n == (pinned ? 1 : 0) && !r.nullable().contains(k)) fail(label + ": line " + n + " has an unmarked null at " + k);
              } else if (d instanceof Datum.Arr a) {
                if (hasNullRow(a)) nullRow = true;
              } else if (d instanceof Value v) {
                long x = v instanceof Value.Long l ? l.value() : v instanceof Value.Int i ? i.value() : ((Value.Bool) v).value() ? 1 : 0;
                values.get(k).add(x);
                int offset = pinned ? 1 : 0;
                if (n >= offset && n < offset + 9) firstNine.get(k).add(x);
                var range = k < r.ranges().size() ? r.ranges().get(k) : null;
                if (range != null && n >= offset && (x < range.lo() || x > range.hi())) outOfBounds = true;   // a pinned line is not bounded
              }
            }
          }
          boolean domain = true;
          for (int k = 0; k < types.size(); k++) {
            boolean reference = !(types.get(k) instanceof ValueType.Prim);
            if (reference && sawNull[k] != r.nullable().contains(k)) { domain = false; fail(label + ": null at " + k + " seen=" + sawNull[k] + " marked=" + r.nullable().contains(k)); }
            if (!reference && sawNull[k]) { domain = false; fail(label + ": a null scalar at " + k); }
          }
          if (domain) ok(label + ": a null root exactly at the marked positions " + r.nullable());
          check(!nullRow, label + ": no null row in any nested array");
          check(pinFirst, label + ": the pinned line first");
          if (!r.nullable().isEmpty() && !pinned) {
            var first = ValueCodec.decodeInput(lines.get(0), types, table);
            boolean nullFirst = r.nullable().stream().allMatch(k -> first.get(k) instanceof Datum.Null);
            check(nullFirst, label + ": the first line has null at every marked position");
          }
          for (int k : r.unsigned()) {
            var t = ScalarType.ofDescriptor(types.get(k).descriptor().charAt(0));
            long min = t.min(), max = t.max();
            var bits = List.of(0L, 1L, max, min, -1L, 2L, max - 1, min + 1, -2L);
            var range = k < r.ranges().size() ? r.ranges().get(k) : null;
            if (range == null) {
              check(values.get(k).containsAll(bits), label + ": unsigned " + k + " covers the nine boundary bit patterns");
              if (types.size() == 1) check(firstNine.get(k).equals(bits), label + ": the nine patterns first, in order: " + firstNine.get(k));
            } else {
              check(!outOfBounds, label + ": unsigned " + k + " stays inside " + range);
            }
          }
          if (!r.unsigned().isEmpty() && r.ranges().isEmpty()) {
            // in_range: the codec read every line against the descriptor types (a value outside the range is a ValueFormatException above).
            ok(label + ": every line read against the descriptor ranges");
          }
        }
      }
    }
    // The 10-argument entry with no flag is the 8-argument entry, line for line.
    for (var r : recipes) {
      var types = ValueCodec.parseTypes(r.desc(), table);
      var choices = new LinkedHashMap<Integer, List<Datum>>();
      for (int k = 0; k < types.size(); k++) if (types.get(k) instanceof ValueType.Obj o) choices.put(k, o.equals(PAIR) ? pairs : boxes);
      var a = DiffInputs.lines(r.id(), types, Profile.QUICK, 71, List.of(), r.ranges(), r.arrays(), choices);
      var b = DiffInputs.lines(r.id(), types, Profile.QUICK, 71, List.of(), r.ranges(), r.arrays(), choices, Set.of(), Set.of());
      check(a.equals(b), r.id() + ": without a flag the new entry gives the old lines (" + a.size() + ")");
    }
    // A flag on a Z or C slot (which V-FLAG-1 refuses) is refused here too, not read as a wider domain.
    for (String desc : List.of("Z", "C")) {
      boolean refused;
      try { DiffInputs.lines("p.S#z(" + desc + ")I", ValueCodec.parseTypes(desc), Profile.SMOKE, 7, List.of(), List.of(), none, Map.of(), Set.of(), Set.of(0)); refused = false; }
      catch (IllegalArgumentException e) { refused = true; }
      check(refused, "unsigned on a " + desc + " slot is refused");
    }
  }

  static String pinOf(List<ValueType> types) {
    var sb = new StringBuilder();
    for (int k = 0; k < types.size(); k++) {
      sb.append(k > 0 ? "," : "");
      var t = types.get(k);
      if (t instanceof ValueType.Obj o) sb.append(o.equals(PAIR) ? "{\"a\":null,\"b\":{\"x\":9,\"optional\":null,\"rows\":null,\"required\":[1]},\"u\":\"3\"}" : "{\"x\":9,\"optional\":[4],\"rows\":[[1],[]],\"required\":[1]}");
      else if (t instanceof ValueType.Array) sb.append("[]");
      else if (t == ValueType.LONG) sb.append("\"9\"");
      else if (t == ValueType.BOOLEAN) sb.append("true");
      else sb.append("9");
    }
    return sb.toString();
  }

  static boolean hasNullRow(Datum.Arr a) {
    for (var e : a.elements()) {
      if (e instanceof Datum.Null) return true;
      if (e instanceof Datum.Arr inner && hasNullRow(inner)) return true;
    }
    return false;
  }

  // ------------------------------------------------------------------------------------------------------- B. the object builder's fields

  static void sectionB() throws Exception {
    System.out.println("== B. ObjectInputs with field flags: a marked field alternates by its field seed, unmarked fields keep their rules, rows stay non-null");
    var table = new ClassTable(flagged());
    var loader = Probe1d.class.getClassLoader();
    var builder = new ObjectInputs(table, loader);
    var old = new ObjectInputs(new ClassTable(plain()), loader);
    long[] intEdges = ScalarType.INT.edges();
    boolean parity = true, unflaggedSame = true, populatedSame = true, requiredNonNull = true, rowsNonNull = true;
    for (int seed = 0; seed < 16; seed++) {
      var box = builder.build(BOX, seed);
      var was = old.build(BOX, seed);
      if (box.isEmpty() || was.isEmpty()) { fail("Box seed " + seed + " built on both tables"); continue; }
      Object b = box.get(), w = was.get();
      Object optional = field(b, "optional"), rows = field(b, "rows");
      // field seeds: x is seed + 0, optional seed + 1, rows seed + 2, required seed + 3 (docs/fixture-format.md 9.1: root seed plus declaration index)
      if ((optional == null) != (Math.floorMod(seed + 1, 2) == 0)) parity = false;
      if ((rows == null) != (Math.floorMod(seed + 2, 2) == 0)) parity = false;
      if (!(Dump.dump(field(b, "x"), table).equals(Dump.dump(field(w, "x"), table)) && Dump.dump(field(b, "required"), table).equals(Dump.dump(field(w, "required"), table)))) unflaggedSame = false;
      if (optional != null && !Dump.dump(optional, table).equals(Dump.dump(field(w, "optional"), table))) populatedSame = false;
      if (rows != null && !Dump.dump(rows, table).equals(Dump.dump(field(w, "rows"), table))) populatedSame = false;
      if (field(b, "required") == null) requiredNonNull = false;
      if (rows != null) for (Object row : (Object[]) rows) if (row == null) rowsNonNull = false;
      if ((int) field(b, "x") != (int) intEdges[Math.floorMod(seed, intEdges.length)]) unflaggedSame = false;
    }
    check(parity, "Box: a marked field is null exactly when its field seed (root seed + declaration index) is even");
    check(unflaggedSame, "Box: the unmarked fields x and required are what main's builder gives for the seed");
    check(populatedSame, "Box: a marked field, when populated, holds the value the unflagged builder gives");
    check(requiredNonNull, "Box: the unmarked array field is never null");
    check(rowsNonNull, "Box: the marked [[I field never holds a null row");
    boolean pairOk = true;
    long[] ulong = ScalarType.LONG.unsignedEdges();
    for (int seed = 0; seed < 16; seed++) {
      var p = builder.build(PAIR, seed).orElse(null);
      if (p == null) { pairOk = false; continue; }
      if ((field(p, "a") == null) != (Math.floorMod(seed, 2) == 0)) pairOk = false;
      if (field(p, "b") == null) pairOk = false;
      if ((long) field(p, "u") != ulong[Math.floorMod(seed + 2, ulong.length)]) pairOk = false;
      Object b = field(p, "b");
      // the nested Box is built with the field seed: its own marked fields alternate by (seed + 1) + index
      if ((field(b, "optional") == null) != (Math.floorMod(seed + 1 + 1, 2) == 0)) pairOk = false;
    }
    check(pairOk, "Pair: marked object field by parity, unmarked object field present, unsigned long field from the unsigned edges by its seed, nested marked fields by their seed");
    boolean bitsOk = true;
    for (int seed = 0; seed < 12; seed++) {
      var b = builder.build(BITS, seed).orElse(null);
      if (b == null) { bitsOk = false; continue; }
      if ((byte) field(b, "ub") != (byte) ScalarType.BYTE.unsignedEdges()[Math.floorMod(seed, ScalarType.BYTE.unsignedEdges().length)]) bitsOk = false;
      if ((short) field(b, "us") != (short) ScalarType.SHORT.unsignedEdges()[Math.floorMod(seed + 1, ScalarType.SHORT.unsignedEdges().length)]) bitsOk = false;
      if ((int) field(b, "ui") != (int) ScalarType.INT.unsignedEdges()[Math.floorMod(seed + 2, ScalarType.INT.unsignedEdges().length)]) bitsOk = false;
      if ((long) field(b, "ul") != ulong[Math.floorMod(seed + 3, ulong.length)]) bitsOk = false;
    }
    check(bitsOk, "Bits: every unsigned field draws the unsigned edge list at its field seed");
    for (var t : List.of(ScalarType.BYTE, ScalarType.SHORT, ScalarType.INT, ScalarType.LONG)) {
      long[] e = t.unsignedEdges();
      var head = List.of(0L, 1L, t.max(), t.min(), -1L, 2L, t.max() - 1, t.min() + 1, -2L);
      boolean ok = e.length >= 9 && new HashSet<>(Arrays.stream(e).boxed().toList()).size() == e.length && new HashSet<>(Arrays.stream(e).boxed().toList()).containsAll(Arrays.stream(t.edges()).boxed().toList());
      for (int k = 0; k < 9; k++) if (e[k] != head.get(k)) ok = false;
      check(ok, t + ".unsignedEdges: 0, 1, 2^(w-1)-1, 2^(w-1), 2^w-1 and neighbours first as carrier bits, then the ordinary edges, no repetition");
    }
    // Node: self-referential; the marked `next` lets the builder finish at the depth bound, alternating by seed.
    boolean nodeOk = true;
    for (int seed = 0; seed < 8; seed++) {
      var n = builder.build(NODE, seed).orElse(null);
      if (n == null) { nodeOk = false; continue; }
      int depth = 1;
      Object cur = n;
      while (field(cur, "next") != null) { cur = field(cur, "next"); depth++; }
      int expected = Math.floorMod(seed, 2) == 0 ? 1 : ObjectInputs.MAX_DEPTH;
      if (depth != expected) { nodeOk = false; System.out.println("   Node seed " + seed + " depth " + depth + " expected " + expected); }
    }
    check(nodeOk, "Node: an even seed stops at the first marked link, an odd seed reaches the depth bound and is null there");
    check(old.build(NODE, 1).isEmpty(), "Node unmarked: no object satisfies nonnull (the depth bound), as before");
    // Hooks: a marked field may be null; a null row, an unmarked null field and a subclass are judged as the text says.
    check(builder.build(HOOKED, 0).isPresent(), "Hooked seed 0: a null marked field is an input");
    check(builder.build(HOOKED, 1).isEmpty(), "Hooked seed 1: a null row in a marked [[I field leaves the input outside nonnull (skipped)");
    check(error(() -> builder.build(HOOKED, 2)) != null && error(() -> builder.build(HOOKED, 2)).contains("SubBase"), "Hooked seed 2: a subclass in a marked field is a fixture error");
    check(builder.build(HOOKED, 3).isEmpty(), "Hooked seed 3: a null unmarked field is skipped");
    check(builder.build(HOOKED, 4).isPresent(), "Hooked seed 4: all set");
    check(old.build(HOOKED, 0).isEmpty(), "Hooked seed 0 unmarked: skipped as before");
    String e2 = error(() -> builder.build(HOOKED2, 0));
    check(e2 != null && e2.contains("SubBase"), "Hooked2 seed 0: a null unmarked field earlier in the record does not hide a subclass in a marked field later (" + e2 + ")");
    check(builder.build(HOOKED2, 1).isPresent(), "Hooked2 seed 1: required set, marked inner null");
  }

  static Object field(Object o, String name) throws ReflectiveOperationException {
    var f = o.getClass().getDeclaredField(name);
    f.setAccessible(true);
    return f.get(o);
  }

  interface Thunk { Object run() throws Exception; }

  static String error(Thunk t) {
    try { t.run(); return null; } catch (Exception e) { return String.valueOf(e.getMessage()); }
  }

  // -------------------------------------------------------------------------------------------------------- C. the worker shape's wire

  static void sectionC() {
    System.out.println("== C. RunShape: flags survive the wire, change the identity, and a flag-free shape has its old bytes");
    var rng = new Random(1007);
    var wires = new HashSet<String>();
    int cases = 0, roundTrips = 0;
    var shapes = new ArrayList<RunShape>();
    for (int c = 0; c < 120; c++) {
      var layouts = new ArrayList<ClassTable.Layout>();
      int classes = 1 + rng.nextInt(3);
      for (int i = 0; i < classes; i++) {
        var fields = new ArrayList<ClassTable.FieldDecl>();
        int n = rng.nextInt(4);
        for (int j = 0; j < n; j++) {
          String[] descs = {"I", "J", "B", "S", "[I", "[[J", "Lp/C" + rng.nextInt(classes) + ";"};
          String d = descs[rng.nextInt(descs.length)];
          boolean reference = d.startsWith("[") || d.startsWith("L");
          fields.add(new ClassTable.FieldDecl("f" + j, d, reference && rng.nextBoolean(), !reference && rng.nextBoolean()));
        }
        layouts.add(new ClassTable.Layout("p.C" + i, rng.nextBoolean() ? ClassTable.Kind.FINAL : ClassTable.Kind.CLASS, fields));
      }
      var nullable = new HashSet<Integer>();
      var unsigned = new HashSet<Integer>();
      for (int k = 0; k < 5; k++) { if (rng.nextInt(3) == 0) nullable.add(k); if (rng.nextInt(3) == 0) unsigned.add(k); }
      var owned = new HashSet<String>();
      for (var l : layouts) if (rng.nextBoolean()) owned.add(l.name());
      RunShape shape;
      try { shape = new RunShape(rng.nextBoolean(), layouts, owned, nullable, unsigned); } catch (IllegalArgumentException e) { continue; }   // a non-codable table
      cases++;
      shapes.add(shape);
      var read = Wire1d.read(shape.wire());
      boolean same = read.equals(shape) && read.wire().equals(shape.wire()) && read.nullable().equals(nullable) && read.unsigned().equals(unsigned)
          && read.hashCode() == shape.hashCode();
      for (var l : layouts) {
        var fields = read.classes().fields(new ValueType.Obj(l.name()));
        if (fields == null) continue;
        for (int j = 0; j < l.fields().size(); j++) {
          if (fields.get(j).nullable() != l.fields().get(j).nullable() || fields.get(j).unsigned() != l.fields().get(j).unsigned()) same = false;
        }
      }
      if (same) roundTrips++;
      wires.add(shape.wire());
    }
    check(roundTrips == cases, "every random shape reads back equal with its flags (" + roundTrips + "/" + cases + ")");
    int distinct = new HashSet<>(shapes).size();
    check(wires.size() == distinct, "distinct shapes have distinct wires (" + wires.size() + " wires, " + distinct + " shapes)");
    var base = new RunShape(false, flagged(), OWNED);
    var p = new RunShape(false, plain(), OWNED);
    check(!base.equals(p) && !base.wire().equals(p.wire()), "a field flag alone changes equality and the wire");
    check(p.wire().equals(new RunShape(false, plain(), OWNED, Set.of(), Set.of()).wire()) && Wire1d.read(p.wire()).nullable().isEmpty(), "a flag-free shape has the old wire (no extension) and reads back without flags");
    var n0 = new RunShape(false, plain(), OWNED, Set.of(0), Set.of());
    var n1 = new RunShape(false, plain(), OWNED, Set.of(1), Set.of());
    var u0 = new RunShape(false, plain(), OWNED, Set.of(), Set.of(0));
    check(!n0.equals(n1) && !n0.wire().equals(n1.wire()) && !n0.equals(u0) && !n0.wire().equals(u0.wire()), "nullable {0}, nullable {1} and unsigned {0} are three shapes");
    check(error(() -> new RunShape(false, plain(), OWNED, Set.of(-1), Set.of())) != null, "a negative position is refused");
    // Tampered wires: a later version, a duplicate position, a truncated extension.
    byte[] bytes = Base64.getDecoder().decode(n0.wire());
    byte[] plainBytes = Base64.getDecoder().decode(p.wire());
    int ext = plainBytes.length;
    byte[] v2 = bytes.clone(); v2[ext + 3] = 2;
    check(error(() -> Wire1d.read(Base64.getEncoder().encodeToString(v2))) != null, "an unknown extension version is refused");
    byte[] cut = Arrays.copyOf(bytes, bytes.length - 2);
    check(error(() -> Wire1d.read(Base64.getEncoder().encodeToString(cut))) != null, "a truncated extension is refused");
    var dup = Arrays.copyOf(bytes, bytes.length + 4);
    // positions block: count then positions; make the count 2 with the same position twice
    int fieldFlags = plain().stream().mapToInt(l -> l.fields().size()).sum() * 2;
    int countAt = ext + 4 + fieldFlags;
    dup[countAt + 3] = 2;
    System.arraycopy(bytes, countAt + 4, dup, countAt + 8, 4);
    System.arraycopy(bytes, countAt + 8, dup, countAt + 12, bytes.length - countAt - 8);
    check(error(() -> Wire1d.read(Base64.getEncoder().encodeToString(dup))) != null, "a repeated position is refused");
  }

  // --------------------------------------------------------------------------------------- D. HarnessShapes and DiffUnits: the positions

  static Ir.Param param(String name, String type, boolean nullable, boolean unsigned) {
    return new Ir.Param(name, Ir.Type.of(type).orElseThrow(), nullable, unsigned);
  }

  static Ir.Lifted method(String id, Ir.Param... params) {
    return new Ir.Lifted(id, Ir.Compiler.kotlinc, List.of(params), new Ir.Ret(Ir.Type.V, false, false), List.of(), List.of(new Ir.ReturnVoid(Optional.empty())), List.of());
  }

  static void sectionD(Path kt) throws Exception {
    System.out.println("== D. HarnessShapes positions (receiver counted, constructor's receiver omitted) and DiffUnits.shapes");
    var box = new Ir.ClassRecord("p.Box", Ir.ClassKind.FINAL, "java.lang.Object", List.of(
        new Ir.FieldRecord("rows", "[[I", false, true, false), new Ir.FieldRecord("bits", "J", false, false, true), new Ir.FieldRecord("k", "I", false, false, false)));
    var s = method("p.Box#s(I[I)V", param("u", "I", false, true), param("a", "[I", true, false));
    var i = method("p.Box#i(I[ILp/Box;)V", param("this", "Lp/Box;", false, false), param("u", "I", false, true), param("a", "[I", true, false), param("b", "Lp/Box;", true, false));
    var c = method("p.Box#<init>(I[I)V", param("this", "Lp/Box;", false, false), param("u", "I", false, true), param("a", "[I", true, false));
    var plainM = method("p.Box#plain(I)V", param("u", "I", false, false));
    var unsignedM = method("p.Box#unsigned(I)V", param("u", "I", false, true));
    var refM = method("p.Box#ref([I)V", param("a", "[I", false, false));
    var doc = new Ir.Document(List.of(s, i, c, plainM, unsignedM, refM), List.of(box));
    var sh = HarnessShapes.of(doc, s);
    check(sh.nullable().equals(Set.of(1)) && sh.unsigned().equals(Set.of(0)) && !sh.instance(), "static: positions are the parameter indices");
    sh = HarnessShapes.of(doc, i);
    check(sh.nullable().equals(Set.of(2, 3)) && sh.unsigned().equals(Set.of(1)) && sh.instance(), "instance: the receiver is position 0, the flags follow it");
    sh = HarnessShapes.of(doc, c);
    check(sh.nullable().equals(Set.of(1)) && sh.unsigned().equals(Set.of(0)) && sh.instance(), "constructor: the allocated receiver is omitted, declared parameters from 0");
    var fields = sh.classes().fields(new ValueType.Obj("p.Box"));
    check(fields.get(0).nullable() && !fields.get(0).unsigned() && fields.get(1).unsigned() && !fields.get(2).nullable() && !fields.get(2).unsigned(), "the class table carries the record's field flags");
    var ids = doc.methods().stream().map(Ir.Method::id).toList();
    var shapes = DiffUnits.shapes("{\"methods\":[]}", doc, ids);
    check(!shapes.containsKey(plainM.id()), "DiffUnits: a scalar-only method without a flag has no shape (as before)");
    check(shapes.containsKey(unsignedM.id()) && shapes.get(unsignedM.id()).run().unsigned().equals(Set.of(0)), "DiffUnits: a scalar-only unsigned method gets a shape with the flag");
    check(shapes.containsKey(refM.id()) && shapes.get(refM.id()).run().nullable().isEmpty() && shapes.get(refM.id()).run().classes().fields(new ValueType.Obj("p.Box")).get(0).nullable(),
        "DiffUnits: an unflagged reference method keeps a shape; its table has the field flags");
    check(!shapes.get(s.id()).run().equals(shapes.get(refM.id()).run()) && !shapes.get(s.id()).run().wire().equals(shapes.get(refM.id()).run().wire()),
        "DiffUnits: shapes that differ in a parameter flag are not shared");
    var manifest = "{\"methods\":[{\"id\":\"p.Box#<init>(I[I)V\",\"status\":\"ACCEPTED\",\"writes\":[\"a\"]},{\"id\":\"p.Box#i(I[ILp/Box;)V\",\"status\":\"ACCEPTED\",\"writes\":[\"this\",\"b\"]}]}";
    shapes = DiffUnits.shapes(manifest, doc, ids);
    check(shapes.get(c.id()).writes().equals(List.of(1)) && shapes.get(i.id()).writes().equals(List.of(0, 3)), "DiffUnits: writes use the same positions as the flags");
    if (kt != null) {
      var touch = HarnessShapes.read(kt, "review.Kt1dKt#touch(Lreview/Cell;I)I");
      var fill = HarnessShapes.read(kt, "review.Kt1dKt#fill([II)V");
      var init = HarnessShapes.read(kt, "review.Cell#<init>([II)V");
      var ub = HarnessShapes.read(kt, "review.Kt1dKt#ub-g_SBl1M(BI)I");
      var ul = HarnessShapes.read(kt, "review.Kt1dKt#ul-E2t620U(JS)J");
      check(touch.nullable().equals(Set.of(0)) && touch.unsigned().isEmpty() && !touch.instance(), "kt1d touch: nullable {0}");
      check(fill.nullable().equals(Set.of(0)), "kt1d fill: nullable {0}");
      check(init.nullable().equals(Set.of(0)) && init.instance(), "kt1d Cell#<init>: w is input position 0");
      check(ub.unsigned().equals(Set.of(0, 1)) && ul.unsigned().equals(Set.of(0, 1)), "kt1d ub, ul: unsigned {0, 1}");
      var cell = touch.classes().fields(new ValueType.Obj("review.Cell"));
      var v = cell.stream().filter(f -> f.name().equals("v")).findFirst().orElseThrow();
      var n = cell.stream().filter(f -> f.name().equals("n")).findFirst().orElseThrow();
      check(v.nullable() && !v.unsigned() && !n.nullable() && !n.unsigned(), "kt1d Cell.v is marked, Cell.n is not");
    }
  }

  // ------------------------------------------------------------------------------- E. the real worker and the differential with an oracle

  static void sectionE(Path scratch, Path probes) throws Exception {
    System.out.println("== E. JvmRunner and Diff on the javac probes: null roots and fields through the worker, T? post, memo identity");
    Files.createDirectories(scratch);
    var cp = List.of(probes);
    var table = new ClassTable(flagged());
    var shapeF = new RunShape(false, flagged(), OWNED, Set.of(0), Set.of());
    var shapeP = new RunShape(false, plain(), OWNED, Set.of(), Set.of());
    var cache = new MemoCache(scratch.resolve("jvm-cache"));
    try (var runner = new JvmRunner(cache)) {
      // objectInput through the worker: the marked fields by parity.
      boolean gen = true;
      for (int seed = 0; seed < 6; seed++) {
        var d = runner.objectInput(cp, null, shapeF, BOX, seed);
        if (d.isEmpty()) { gen = false; continue; }
        var o = (Datum.Obj) d.get();
        if ((o.get("optional") instanceof Datum.Null) != (Math.floorMod(seed + 1, 2) == 0)) gen = false;
        if ((o.get("rows") instanceof Datum.Null) != (Math.floorMod(seed + 2, 2) == 0)) gen = false;
        if (o.get("required") instanceof Datum.Null) gen = false;
      }
      check(gen, "worker objectInput: Box's marked fields alternate by field seed, required never null");
      // touch: a nullable, written parameter; null at entry gives post null.
      String touch = "review.Box#touch(Lreview/Box;)V";
      var lines = List.of(V + "[null]}", V + "[{\"x\":1,\"optional\":null,\"rows\":null,\"required\":[0]}]}", V + "[{\"x\":-1,\"optional\":[1],\"rows\":[[],[2]],\"required\":[0]}]}");
      var r = runner.run(cp, null, touch, List.of(0), lines, 5000, true, shapeF);
      check(r.lines().get(0).equals(O + "\"ok\":null,\"post\":[null]}"), "touch(null): post is null (" + r.lines().get(0) + ")");
      check(r.lines().get(1).equals(O + "\"ok\":null,\"post\":[{\"x\":2,\"optional\":null,\"rows\":null,\"required\":[0]}]}"), "touch(box with null marked fields): written back whole (" + r.lines().get(1) + ")");
      check(r.lines().get(2).equals(O + "\"ok\":null,\"post\":[{\"x\":0,\"optional\":[1],\"rows\":[[],[2]],\"required\":[0]}]}"), "touch(box): as before (" + r.lines().get(2) + ")");
      check(r.violations().stream().allMatch(String::isEmpty), "touch: the monitor is quiet on a null argument");
      check(!r.cached(), "touch: first run, not memoized");
      check(runner.run(cp, null, touch, List.of(0), lines, 5000, true, shapeF).cached(), "touch: the same shape is memoized");
      check(!runner.run(cp, null, touch, List.of(0), lines, 5000, true, shapeP).cached(), "touch: the shape without flags is another memo identity");
      // The T? row: the JVM's null post against the model's none (null) is equal; against some (a value) a mismatch.
      var post = List.<ValueType>of(BOX);
      check(Verdict.of(r.lines().get(0), O + "\"ok\":null,\"post\":[null]}", null, post, table) == Verdict.EQUAL, "T?: null post equals none");
      check(Verdict.of(r.lines().get(0), O + "\"ok\":null,\"post\":[{\"x\":0,\"optional\":null,\"rows\":null,\"required\":[]}]}", null, post, table) == Verdict.MISMATCH, "T?: null post against some is a mismatch");
      check(Verdict.of(r.lines().get(1), O + "\"ok\":null,\"post\":[{\"x\":2,\"optional\":[],\"rows\":null,\"required\":[0]}]}", null, post, table) == Verdict.MISMATCH, "T?: a null field against some [] is a mismatch");
      // len: reading a null marked field throws on the JVM.
      String len = "review.Box#len(Lreview/Box;)I";
      r = runner.run(cp, null, len, List.of(), List.of(lines.get(1), lines.get(2)), 5000, true, shapeF);
      check(r.lines().get(0).equals(O + "\"throw\":\"java.lang.NullPointerException\"}") && r.lines().get(1).equals(O + "\"ok\":1,\"post\":[]}"), "len: NPE on a null marked field, the length otherwise (" + r.lines() + ")");
      // drop: writes a null into a marked field; post carries it.
      String drop = "review.Box#drop(Lreview/Box;)I";
      r = runner.run(cp, null, drop, List.of(0), List.of(lines.get(1), lines.get(2)), 5000, true, shapeF);
      check(r.lines().get(0).equals(O + "\"ok\":-1,\"post\":[{\"x\":1,\"optional\":null,\"rows\":null,\"required\":[0]}]}")
          && r.lines().get(1).equals(O + "\"ok\":1,\"post\":[{\"x\":-1,\"optional\":null,\"rows\":[[],[2]],\"required\":[0]}]}"), "drop: the cleared marked field is null in post (" + r.lines() + ")");
      // count: an instance method whose receiver has null marked fields; the receiver is unwritten (rule 4 holds).
      var shapeI = new RunShape(true, flagged(), OWNED, Set.of(), Set.of());
      r = runner.run(cp, null, "review.Box#count()I", List.of(), List.of(lines.get(1), lines.get(2)), 5000, true, shapeI);
      check(r.lines().get(0).equals(O + "\"ok\":2,\"post\":[]}") && r.lines().get(1).equals(O + "\"ok\":3,\"post\":[]}") && r.violations().stream().allMatch(String::isEmpty),
          "count: a receiver with null marked fields runs, unwritten, monitor quiet (" + r.lines() + ")");
      // the constructor: declared parameter 0 is marked; the result object has a null marked field.
      var shapeC = new RunShape(true, flagged(), OWNED, Set.of(0), Set.of());
      r = runner.run(cp, null, "review.Box#<init>([II)V", List.of(), List.of(V + "[null,5]}", V + "[[1,2],5]}"), 5000, true, shapeC);
      check(r.lines().get(0).equals(O + "\"ok\":{\"x\":5,\"optional\":null,\"rows\":null,\"required\":[0]},\"post\":[]}")
          && r.lines().get(1).equals(O + "\"ok\":{\"x\":5,\"optional\":[0,0],\"rows\":null,\"required\":[0]},\"post\":[]}"), "constructor: a null marked argument, the built object with null marked fields (" + r.lines() + ")");
      // unsigned carriers through the worker: the edge bits reach the method as their signed carriers.
      var ubLines = DiffInputs.lines("review.Bits#ubyte(B)I", ValueCodec.parseTypes("B"), Profile.SMOKE, 7, List.of(), List.of(), DiffInputs.ArrayOptions.NONE, Map.of(), Set.of(), Set.of(0));
      r = runner.run(cp, null, "review.Bits#ubyte(B)I", List.of(), ubLines, 5000, false, new RunShape(false, flagged(), OWNED, Set.of(), Set.of(0)));
      boolean bitsOk = true;
      for (int n = 0; n < ubLines.size(); n++) {
        int b = ((Value.Int) ValueCodec.decodeInput(ubLines.get(n), List.of(ValueType.BYTE)).getFirst()).value();
        if (!r.lines().get(n).equals(O + "\"ok\":" + (b & 0xff) + ",\"post\":[]}")) bitsOk = false;
      }
      check(bitsOk && ubLines.get(0).equals(V + "[0]}") && ubLines.get(2).equals(V + "[127]}") && ubLines.get(3).equals(V + "[-128]}") && ubLines.get(4).equals(V + "[-1]}"),
          "ubyte: the unsigned edges are signed carriers (127, -128, -1) and the JVM reads their bits (" + ubLines.size() + " lines)");
    }
    // Diff with an oracle model: the real JVM side, a hand model of touch/drop/count/<init>; flags flip the memo; a model that writes some for none fails.
    var config = new Diff.Config(Profile.SMOKE, 7, new MemoCache(scratch.resolve("diff-cache")), scratch.resolve("pins"), "runtime", "lean", "jdk", 5000, 5000, 1);
    var corruptConfig = new Diff.Config(Profile.SMOKE, 7, new MemoCache(scratch.resolve("diff-cache-corrupt")), scratch.resolve("pins"), "runtime", "lean", "jdk", 5000, 5000, 1);
    var touchId = "review.Box#touch(Lreview/Box;)V";
    var dropId = "review.Box#drop(Lreview/Box;)I";
    var countId = "review.Box#count()I";
    var initId = "review.Box#<init>([II)V";
    var shapeI = new RunShape(true, flagged(), OWNED, Set.of(), Set.of());
    var shapeC = new RunShape(true, flagged(), OWNED, Set.of(0), Set.of());
    for (boolean corrupt : List.of(false, true)) {
      for (boolean flags : List.of(true, false)) {
        try (var sides = new Oracle(table, corrupt)) {
          var shapes = Map.of(touchId, new Unit.Shape(List.of(0), DiffInputs.ArrayOptions.NONE, flags ? shapeF : shapeP),
              dropId, new Unit.Shape(List.of(0), DiffInputs.ArrayOptions.NONE, flags ? shapeF : shapeP),
              countId, new Unit.Shape(List.of(), DiffInputs.ArrayOptions.NONE, flags ? shapeI : new RunShape(true, plain(), OWNED)),
              initId, new Unit.Shape(List.of(), DiffInputs.ArrayOptions.NONE, flags ? shapeC : new RunShape(true, plain(), OWNED)));
          var unit = new Unit("flags1d", cp, "model-1d", List.of(touchId, dropId, countId, initId), () -> new Unit.Prepared(scratch.resolve("model"), shapes.keySet()),
              Map.of(), null, null, Map.of(), Map.of(), shapes);
          var results = new Diff(corrupt ? corruptConfig : config, sides).run(List.of(unit));
          for (var res : results) {
            String label = "diff " + res.method() + (flags ? " flagged" : " plain") + (corrupt ? " corrupt model" : "");
            if (corrupt) {
              boolean nullableRoot = res.method().equals(touchId) || res.method().equals(dropId) || res.method().equals(initId);
              if (nullableRoot && flags) check(res.status() == MethodResult.Status.FAIL && res.mismatchCount() >= 1, label + ": a model that writes some for an entry null fails (" + res.status() + ", " + res.mismatchCount() + " mismatches)");
              else check(res.status() == MethodResult.Status.PASS, label + ": the corruption is never reached without a null root (" + res.status() + ")");
            } else {
              check(res.status() == MethodResult.Status.PASS && res.mismatchCount() == 0, label + ": PASS (" + res.rows() + " rows)" + (res.status() == MethodResult.Status.PASS ? "" : " " + res));
            }
          }
          if (!corrupt) {
            boolean nullSeen = sides.inputs.getOrDefault(touchId, List.of()).contains(V + "[null]}");
            boolean fieldNull = sides.inputs.getOrDefault(touchId, List.of()).stream().anyMatch(l -> l.contains("\"optional\":null"));
            check(nullSeen == flags, "diff touch" + (flags ? " flagged" : " plain") + ": the null root is an input exactly with the flag");
            check(fieldNull == flags, "diff touch" + (flags ? " flagged" : " plain") + ": a null marked field is an input exactly with the flag");
            boolean initNull = sides.inputs.getOrDefault(initId, List.of()).stream().anyMatch(l -> l.startsWith(V + "[null,"));
            check(initNull == flags, "diff <init>" + (flags ? " flagged" : " plain") + ": the constructor's marked declared parameter is null among its inputs exactly with the flag");
          }
        }
      }
    }
    // The memo: the second flagged run is cached, the plain run after it is not (the shape is in the key).
    try (var sides = new Oracle(table, false)) {
      var shapes = Map.of(touchId, new Unit.Shape(List.of(0), DiffInputs.ArrayOptions.NONE, shapeF));
      var unit = new Unit("flags1d", cp, "model-1d", List.of(touchId), () -> new Unit.Prepared(scratch.resolve("model"), shapes.keySet()), Map.of(), null, null, Map.of(), Map.of(), shapes);
      check(new Diff(config, sides).run(List.of(unit)).getFirst().cached(), "diff touch flagged: memoized on the third run");
      var shapes2 = Map.of(touchId, new Unit.Shape(List.of(0), DiffInputs.ArrayOptions.NONE, new RunShape(false, flagged(), OWNED, Set.of(), Set.of())));
      var unit2 = new Unit("flags1d", cp, "model-1d", List.of(touchId), () -> new Unit.Prepared(scratch.resolve("model"), shapes2.keySet()), Map.of(), null, null, Map.of(), Map.of(), shapes2);
      var res = new Diff(config, sides).run(List.of(unit2)).getFirst();
      check(!res.cached() && res.status() == MethodResult.Status.PASS, "diff touch with the field flags but no parameter flag: another key, PASS, and no null root (" + !sides.inputs.get(touchId).contains(V + "[null]}") + ")");
      check(!sides.inputs.get(touchId).contains(V + "[null]}"), "diff touch field flags only: no null root");
    }
  }

  /** The model side by hand, from tools/probes/Flags1d.java; the JVM side is the real worker. */
  static final class Oracle implements Sides {
    final Sides.Real real = new Sides.Real(null);
    final ClassTable table;
    final boolean corrupt;
    final Map<String, List<String>> inputs = new HashMap<>();
    Oracle(ClassTable table, boolean corrupt) { this.table = table; this.corrupt = corrupt; }
    @Override public Answers jvm(List<Path> cp, String id, List<Integer> writes, List<String> in, long timeout) { throw new AssertionError("no shape"); }
    @Override public Answers jvm(List<Path> cp, String hash, String id, List<Integer> writes, List<String> in, long timeout, RunShape shape) throws Exception {
      inputs.computeIfAbsent(id, k -> new ArrayList<>()).addAll(in);
      return real.jvm(cp, hash, id, writes, in, timeout, shape);
    }
    @Override public Optional<Datum> objectInput(List<Path> cp, String hash, RunShape shape, ValueType.Obj type, int seed) throws Exception {
      return real.objectInput(cp, hash, shape, type, seed);
    }
    @Override public Answers model(Path exe, String id, List<String> lines, long timeout, long startup) throws Exception {
      var out = new ArrayList<String>();
      for (String line : lines) {
        Outcome outcome;
        if (id.equals("review.Box#touch(Lreview/Box;)V")) {
          var v = ValueCodec.decodeInput(line, List.of(BOX), table).getFirst();
          Datum post = v instanceof Datum.Null ? (corrupt ? box(0, Datum.NULL, Datum.NULL, new Datum.Arr(List.of())) : Datum.NULL)
              : box(((Value.Int) ((Datum.Obj) v).get("x")).value() + 1, ((Datum.Obj) v).get("optional"), ((Datum.Obj) v).get("rows"), ((Datum.Obj) v).get("required"));
          outcome = new Outcome.Ok(null, List.of(post));
        } else if (id.equals("review.Box#drop(Lreview/Box;)I") && ValueCodec.decodeInput(line, List.of(BOX), table).getFirst() instanceof Datum.Null) {
          outcome = new Outcome.Threw("java.lang.NullPointerException");
        } else if (id.equals("review.Box#drop(Lreview/Box;)I")) {
          var o = (Datum.Obj) ValueCodec.decodeInput(line, List.of(BOX), table).getFirst();
          int n = o.get("optional") instanceof Datum.Arr a ? a.elements().size() : -1;
          Datum post = box(((Value.Int) o.get("x")).value(), corrupt && n == -1 ? new Datum.Arr(List.of()) : Datum.NULL, o.get("rows"), o.get("required"));
          outcome = new Outcome.Ok(new Value.Int(n), List.of(post));
        } else if (id.equals("review.Box#count()I")) {
          var o = (Datum.Obj) ValueCodec.decodeInput(line, List.of(BOX), table).getFirst();
          int n = ((Value.Int) o.get("x")).value();
          if (o.get("optional") instanceof Datum.Arr a) n += a.elements().size();
          if (o.get("rows") instanceof Datum.Arr a) n += a.elements().size();
          n += ((Datum.Arr) o.get("required")).elements().size();
          outcome = new Outcome.Ok(new Value.Int(n), List.of());
        } else {
          var args = ValueCodec.decodeInput(line, List.of(new ValueType.Array(ValueType.INT), ValueType.INT), table);
          Datum optional = args.get(0) instanceof Datum.Arr a ? new Datum.Arr(Collections.nCopies(a.elements().size(), new Value.Int(0))) : (corrupt ? new Datum.Arr(List.of()) : Datum.NULL);
          outcome = new Outcome.Ok(box(((Value.Int) args.get(1)).value(), optional, Datum.NULL, new Datum.Arr(List.of(new Value.Int(0)))), List.of());
        }
        out.add(ValueCodec.encodeOutcome(outcome));
      }
      return new Answers(out, 0, 0, "");
    }
    Datum box(int x, Datum optional, Datum rows, Datum required) { return table.object(BOX, List.of(new Value.Int(x), optional, rows, required)); }
    @Override public void endUnit() { real.endUnit(); }
    @Override public void close() { real.close(); }
  }

  // --------------------------------------------------------------------------------------------------------- gen: lines for --deep

  static void gen(Path ir, String method, Profile profile, long seed) throws Exception {
    var shape = HarnessShapes.read(ir, method);
    var id = MethodId.parse(method, shape);
    for (var t : id.params()) if (t instanceof ValueType.Obj) throw new IllegalArgumentException("gen: object parameters need the worker's hook; not used here");
    for (String line : DiffInputs.lines(method, id.params(), profile, seed, List.of(), List.of(), DiffInputs.ArrayOptions.NONE, Map.of(), shape.nullable(), shape.unsigned())) {
      System.out.println(line);
    }
  }
}
