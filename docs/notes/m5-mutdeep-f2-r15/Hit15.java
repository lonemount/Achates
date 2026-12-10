package achates.cli;   // P40, P44 (architect, M5-mutdeep-f2 round 15); compiled with round 14's Hit14 and Rec14Store into a scratch directory, never installed

import achates.conformance.Harness;
import achates.conformance.OpResult;
import achates.diff.Diff;
import achates.diff.MethodResult;
import achates.diff.Sides;
import achates.diff.Unit;
import achates.evidence.MonitorRun;
import achates.verify.MemoCache;
import achates.verify.Profile;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.stream.Stream;

/**
 * Round 15's attacks on the hit rule's prototype (round 14's {@link Hit14} and {@link Rec14Store}, unchanged), on the suites' own hashed code.
 *
 * <p>Sections: {@code f31} (a call into result code that no bracket holds, through {@code Harness.run}: the hit rule's red, which the listing's
 * claim rests on); {@code n66} (two not-modeled methods, whose results are the same bytes, one read and one computed in one bracket: never
 * both shown read); {@code outcomes} (rows 33 and 44: each outcome that main's keep rules leave out, made by a plant in each suite, and the
 * failing ones they keep: what A keeps, and whether B, above a copy, shows it read); {@code row28} (a result with no key in B, kept by A:
 * the two fresh stores, for K4's walk in the shell); {@code row40} (a moved key computes to the same outcome; main's own nondeterminism is
 * in time lines only). Arguments: section, scratch, scratch root of the checkout, witness classes, target classes.
 */
public final class Hit15 {
  static int bad;

  static void expect(String what, Object wanted, Object got) {
    boolean ok = String.valueOf(wanted).equals(String.valueOf(got));
    System.out.println("   " + (ok ? "ok  " : "BAD ") + " " + what + ": " + (ok ? got : "wanted " + wanted + ", got " + got));
    if (!ok) bad++;
  }

  static long resultEntries(Path store, String sub, String head) throws Exception {
    Path d = store.resolve(sub);
    if (!Files.exists(d)) return 0;
    try (Stream<Path> s = Files.walk(d)) {
      long n = 0;
      for (Path p : s.filter(Files::isRegularFile).toList()) if (new String(Files.readAllBytes(p)).startsWith(head)) n++;
      return n;
    }
  }

  // ---- F31: Harness.run, outside every bracket -----------------------------------------------------------------------------

  static void f31(Path s, Path root) throws Exception {
    System.out.println("-- f31: Harness.run (result code that is not a target) called outside every bracket, over a store that holds its results");
    Path lower = s.resolve("f-lower");
    Harness fill = Hit14.harness(root, new MemoCache(lower));
    fill.runOperation("iadd");
    fill.runVectors();
    MemoCache read = Hit14.layered(s.resolve("f-up"), lower);
    Harness h = Hit14.harness(root, read);
    int before = Hit14.unattributed().size();
    List<OpResult> rs = h.run(List.of("iadd"), true);   // no bracket: the pool's threads are made by a thread with none
    expect("Harness.run outside every bracket: its results, flags", "[iadd true, value-vectors true]",
        rs.stream().map(r -> r.op() + " " + r.cached()).toList());
    expect("its reads of conformance/ served below with no open bracket (red under round 14's item 2 (e))", 2, Hit14.unattributed().size() - before);
    expect("its results shown read under the rule (no bracket holds a read)", "false false",
        rs.stream().map(r -> String.valueOf(Hit14.shown(r.cached(), r.serialize(), "conformance", 0))).reduce((a, b) -> a + " " + b).orElse(""));
  }

  // ---- N66: two results with the same bytes in one bracket ------------------------------------------------------------------

  static Unit twoMethods(Path classes, Set<String> modeled) {
    return new Unit("probe/P15", List.of(classes), "probe-lean", List.of("P15#add(II)I", "P15#sub(II)I"),
        () -> new Unit.Prepared(Path.of("/nonexistent/model"), modeled));
  }

  static List<MethodResult> diff2(MemoCache store, Path classes) throws Exception {
    Diff.Config c = new Diff.Config(Profile.SMOKE, 1, new MemoCache(store.root().resolve("diff")), null, "probe-runtime", "probe-lean-id",
        "probe-jdk-id", 10_000, 10_000, 1);
    try (Sides sides = new Hit14.Model14(new Sides.Real(store), false)) {
      return new Diff(c, sides).run(List.of(twoMethods(classes, Set.of())));
    }
  }

  static void n66(Path s, Path classes) throws Exception {
    System.out.println("-- n66: one Diff.run bracket over two not-modeled methods (results of the same bytes), one read and one computed");
    Path lower = s.resolve("n-lower");
    List<MethodResult> a = diff2(new MemoCache(lower), classes);
    expect("A: the two statuses; their serializations the same bytes", "NOT_MODELED NOT_MODELED true",
        a.get(0).status() + " " + a.get(1).status() + " " + java.util.Arrays.equals(a.get(0).serialize(), a.get(1).serialize()));
    Path lower2 = s.resolve("n-lower-one");
    Hit14.copy(lower, lower2);
    Path one;
    try (Stream<Path> st = Files.walk(lower2.resolve("diff"))) { one = st.filter(Files::isRegularFile).sorted().findFirst().orElseThrow(); }
    Files.delete(one);   // one method's result removed, the other's kept
    Hit14.Called<List<MethodResult>> b = Hit14.bracket(() -> diff2(Hit14.layered(s.resolve("n-up"), lower2), classes));
    List<MethodResult> rs = b.value();
    System.out.println("   B's bracket " + Hit14.records(b.bracket()) + "; flags " + rs.get(0).cached() + " " + rs.get(1).cached());
    MethodResult read = rs.get(0).cached() ? rs.get(0) : rs.get(1), computed = rs.get(0).cached() ? rs.get(1) : rs.get(0);
    expect("B: one read, one computed", "true false", read.cached() + " " + computed.cached());
    MethodResult forged = computed.asCached();   // the attack: the computed one's flag forced
    for (List<MethodResult> order : List.of(List.of(forged, read), List.of(read, forged))) {
      Hit14.CONSUMED.clear();
      int shown = 0;
      for (MethodResult r : order) if (Hit14.shown(r.cached(), r.serialize(), "diff", b.bracket())) shown++;
      expect("judged " + (order.get(0) == forged ? "the forged one first" : "the read one first") + ": results shown read, of 2 (every one must be: red)", 1, shown);
    }
    Hit14.CONSUMED.clear();
  }

  // ---- rows 33 and 44: the outcomes main's keep rules leave out, and the failing ones they keep ---------------------------------

  static Harness stubHarness(Path root, MemoCache store, Path stub) {
    return new Harness(new Harness.Config(root, root.resolve("conformance/cases"), Path.of(System.getProperty("java.home")), Profile.SMOKE,
        achates.conformance.Rows.DEFAULT_SEED, new MemoCache(store.root().resolve("conformance")), 500, 500, 1, stub, List.of()));
  }

  static Path stub(Path dir, String name, String body) throws Exception {
    Path p = dir.resolve(name);
    Files.createDirectories(dir);
    Files.writeString(p, "#!/bin/sh\n" + body + "\n");
    p.toFile().setExecutable(true);
    return p;
  }

  /** A plant's outcome: what A keeps into a fresh store, and whether B, above a copy, shows it read. */
  static void conformancePlant(Path s, Path root, String name, Path stub, String keptHead) throws Exception {
    Path sa = s.resolve("o-" + name);
    OpResult a = stubHarness(root, new MemoCache(sa), stub).runOperation("iadd");
    long kept = resultEntries(sa, "conformance", keptHead);
    Path copy = s.resolve("o-" + name + "-copy");
    Hit14.copy(sa, copy);
    Hit14.Called<OpResult> b = Hit14.bracket(() -> stubHarness(root, Hit14.layered(s.resolve("o-" + name + "-up"), copy), stub).runOperation("iadd"));
    boolean shown = Hit14.shown(b.value().cached(), b.value().serialize(), "conformance", b.bracket());
    System.out.println("   conformance, " + name + ": A's status " + a.status() + " (timeouts " + a.modelTimeouts() + ", crashes " + a.crashes() + ", not run "
        + a.modelNotRun() + "); results A kept: " + kept + "; B shown read: " + shown + " (" + b.value().status() + ")");
    expect("conformance, " + name + ": kept by A; shown read by B", name.equals("failing") ? "1 true" : "0 false", kept + " " + shown);
  }

  static final class Plant15 implements Sides {
    final Sides real;
    final String mode;
    Plant15(Sides real, String mode) { this.real = real; this.mode = mode; }
    @Override public Answers jvm(List<Path> cp, String m, List<Integer> w, List<String> in, long t) throws Exception { return real.jvm(cp, m, w, in, t); }
    @Override public Answers jvm(List<Path> cp, String h, String m, List<Integer> w, List<String> in, long t) throws Exception { return real.jvm(cp, h, m, w, in, t); }
    @Override public Answers jvm(List<Path> cp, String h, String m, List<Integer> w, List<String> in, long t, achates.jvmrun.RunShape sh) throws Exception {
      return real.jvm(cp, h, m, w, in, t, sh);
    }
    @Override public Answers model(Path exe, String m, List<String> in, long t, long st) {
      return switch (mode) {
        case "error" -> throw new IllegalStateException("planted: the model side failed");
        case "crash" -> new Answers(Collections.nCopies(in.size(), "{\"fail\":\"crash\"}"), 1, in.size(), "planted crash");
        case "limit" -> new Answers(Collections.nCopies(in.size(), Sides.TIMEOUT_LINE), 1, 0, "");   // what the side gives a row at its limit
        default -> throw new IllegalArgumentException(mode);
      };
    }
    @Override public void endUnit() { real.endUnit(); }
    @Override public void close() { real.close(); }
  }

  static List<MethodResult> diffPlant(MemoCache store, Path classes, String mode) throws Exception {
    Diff.Config c = new Diff.Config(Profile.SMOKE, 1, new MemoCache(store.root().resolve("diff")), null, "probe-runtime", "probe-lean-id",
        "probe-jdk-id", 10_000, 10_000, 1);
    try (Sides sides = new Plant15(new Sides.Real(store), mode)) {
      return new Diff(c, sides).run(List.of(Hit14.unit(classes)));
    }
  }

  static void diffPlant(Path s, Path classes, String mode) throws Exception {
    Path sa = s.resolve("o-diff-" + mode);
    MethodResult a = diffPlant(new MemoCache(sa), classes, mode).get(0);
    long kept = resultEntries(sa, "diff", "achates-diff-result/");
    Path copy = s.resolve("o-diff-" + mode + "-copy");
    Hit14.copy(sa, copy);
    Hit14.Called<List<MethodResult>> b = Hit14.bracket(() -> diffPlant(Hit14.layered(s.resolve("o-diff-" + mode + "-up"), copy), classes, mode));
    MethodResult r = b.value().get(0);
    boolean shown = Hit14.shown(r.cached(), r.serialize(), "diff", b.bracket());
    System.out.println("   diff, " + mode + ": A's status " + a.status() + " (model timeouts " + a.modelTimeouts() + ", crashes " + a.crashes() + "); results A kept: "
        + kept + "; B shown read: " + shown);
    expect("diff, " + mode + ": kept by A; shown read by B", "0 false", kept + " " + shown);
  }

  static void witnessPlant(Path s, Path witnesses, String name, String cls) throws Exception {
    Path sa = s.resolve("o-ev-" + name);
    MonitorRun.Result a = Hit14.witness(new MemoCache(sa), witnesses, cls);
    long kept = resultEntries(sa, "evidence", "achates-evidence-witness/");
    Path copy = s.resolve("o-ev-" + name + "-copy");
    Hit14.copy(sa, copy);
    Hit14.Called<MonitorRun.Result> b = Hit14.bracket(() -> Hit14.witness(Hit14.layered(s.resolve("o-ev-" + name + "-up"), copy), witnesses, cls));
    boolean shown = Hit14.shownWitness(b.value(), b.bracket());
    String failure = String.valueOf(a.failure()).replaceAll("[:(].*", "");
    System.out.println("   evidence, " + name + ": A's failure \"" + failure + "\"; runs A kept: " + kept + "; B shown read: " + shown);
    expect("evidence, " + name + ": kept by A; shown read by B (main's rule keeps all but \"did not finish\" and \"interrupted\")", "1 true", kept + " " + shown);
  }

  static void outcomes(Path s, Path root, Path classes, Path witnesses) throws Exception {
    System.out.println("-- outcomes: each made by a plant in a fresh store by A (main's hashed keep rules), then read back by B above a copy");
    Path stubs = s.resolve("stubs");
    String wrong = achates.value.ValueCodec.encodeOutcome(new achates.value.Outcome.Ok(new achates.value.Value.Int(-424242), List.of()));
    conformancePlant(s, root, "failing", stub(stubs, "wrong", "while IFS= read -r l; do printf '%s\\n' '" + wrong + "'; done"), "achates-conformance-result/");
    conformancePlant(s, root, "limit-ended", stub(stubs, "sleep", "exec sleep 30"), "achates-conformance-result/");
    conformancePlant(s, root, "crashed", stub(stubs, "crash", "exit 3"), "achates-conformance-result/");
    diffPlant(s, classes, "error");
    diffPlant(s, classes, "crash");
    diffPlant(s, classes, "limit");
    witnessPlant(s, witnesses, "a witness that throws", "X15");
    witnessPlant(s, witnesses, "a witness class that is not there", "NoSuch15");
  }

  // ---- row 28: a result with no key in B, kept by A ------------------------------------------------------------------------------

  static void row28(Path s, Path root, Path unreadable) throws Exception {
    System.out.println("-- row28: A keeps iadd's result under its key into a fresh S_A; B computes it with no key into a fresh S_B");
    Hit14.harness(root, new MemoCache(s.resolve("r28-SA"))).runOperation("iadd");
    Files.createDirectories(unreadable);
    unreadable.toFile().setReadable(false, false);
    unreadable.toFile().setExecutable(false, false);
    try {
      OpResult b = Hit14.harness(root, new MemoCache(s.resolve("r28-SB"))).runOperation("iadd");
      System.out.println("   B: status " + b.status() + "; entries kept: S_A " + Hit14.files(s.resolve("r28-SA")) + ", S_B " + Hit14.files(s.resolve("r28-SB")));
    } finally {
      unreadable.toFile().setReadable(true, false);
      unreadable.toFile().setExecutable(true, false);
      Files.delete(unreadable);
    }
  }

  // ---- row 40: a moved key; main's own nondeterminism; a wrong entry already in the store ----------------------------------------

  static List<MethodResult> diffTimeout(MemoCache store, Path classes, long timeout) throws Exception {
    Diff.Config c = new Diff.Config(Profile.SMOKE, 1, new MemoCache(store.root().resolve("diff")), null, "probe-runtime", "probe-lean-id",
        "probe-jdk-id", timeout, 10_000, 1);
    try (Sides sides = new Hit14.Model14(new Sides.Real(store), false)) {
      return new Diff(c, sides).run(List.of(Hit14.unit(classes)));
    }
  }

  static void row40(Path s, Path root, Path classes) throws Exception {
    System.out.println("-- row40: a moved key (the differential's timeout-ms, 10000 then 10001), and main's own nondeterminism");
    Path lower = s.resolve("m-lower");
    MethodResult a = diffTimeout(new MemoCache(lower), classes, 10_000).get(0);
    Hit14.Called<List<MethodResult>> b = Hit14.bracket(() -> diffTimeout(Hit14.layered(s.resolve("m-up"), lower), classes, 10_001));
    MethodResult r = b.value().get(0);
    expect("moved key: A's status; B's flag, status, shown read; B's entries above", "PASS false PASS false 1",
        a.status() + " " + r.cached() + " " + r.status() + " " + Hit14.shown(r.cached(), r.serialize(), "diff", b.bracket()) + " "
            + resultEntries(s.resolve("m-up"), "diff", "achates-diff-result/"));
    OpResult x = Hit14.harness(root, new MemoCache(s.resolve("m-A1"))).runOperation("iadd");
    OpResult y = Hit14.harness(root, new MemoCache(s.resolve("m-A2"))).runOperation("iadd");
    List<String> lx = new String(x.serialize()).lines().toList(), ly = new String(y.serialize()).lines().toList();
    List<String> differ = new ArrayList<>();
    for (int i = 0; i < Math.max(lx.size(), ly.size()); i++) {
      String p = i < lx.size() ? lx.get(i) : "", q = i < ly.size() ? ly.get(i) : "";
      if (!p.equals(q)) differ.add(p.split("\t", 2)[0]);
    }
    expect("two fresh runs of A (iadd): the lines of the result that differ, by their first field (K4's named time lines)", "[]",
        differ.stream().filter(f -> !f.equals("millis")).toList());
    System.out.println("   (lines that differ: " + differ + ")");
  }

  // ---- the pass, against a lower layer that existed before it (a stand-in of S2, which is what the pass measures) -----------------

  static void fill(Path lower, Path root, Path classes, Path witnesses) throws Exception {
    Harness h = Hit14.harness(root, new MemoCache(lower));
    h.runOperation("iadd");
    h.runVectors();
    Hit14.diff(new MemoCache(lower), "probe-runtime", classes, false);
    Hit14.witness(new MemoCache(lower), witnesses, "W14");
    System.out.println("   the stand-in of S2, filled: " + Hit14.kinds(lower));
  }

  static void pass(Path s, Path root, Path classes, Path witnesses, Path lower) throws Exception {
    Path up = s.resolve("pass-up");
    Hit14.Called<OpResult> c = Hit14.bracket(() -> Hit14.harness(root, Hit14.layered(up, lower)).runOperation("iadd"));
    Hit14.Called<OpResult> v = Hit14.bracket(() -> Hit14.harness(root, Hit14.layered(up, lower)).runVectors());
    Hit14.Called<List<MethodResult>> d = Hit14.bracket(() -> Hit14.diff(Hit14.layered(up, lower), "probe-runtime", classes, false));
    Hit14.Called<MonitorRun.Result> w = Hit14.bracket(() -> Hit14.witness(Hit14.layered(up, lower), witnesses, "W14"));
    System.out.println("   the pass: iadd, the vectors, the method, the witness run shown read: "
        + Hit14.shown(c.value().cached(), c.value().serialize(), "conformance", c.bracket()) + " "
        + Hit14.shown(v.value().cached(), v.value().serialize(), "conformance", v.bracket()) + " "
        + Hit14.shown(d.value().get(0).cached(), d.value().get(0).serialize(), "diff", d.bracket()) + " "
        + Hit14.shownWitness(w.value(), w.bracket()));
    System.out.println("   the pass: the upper's entries " + Hit14.entries(up) + "; reads of a result sub-store with no open bracket " + Hit14.unattributed().size());
  }

  // ---- row 57: a result entry made unreadable, read by each suite's own lookup ---------------------------------------------------

  static String outcome(java.util.concurrent.Callable<Object> c) {
    try {
      return "returns " + c.call();
    } catch (Throwable e) {
      Throwable t = e;
      while ((t instanceof java.lang.reflect.InvocationTargetException || t instanceof IllegalStateException) && t.getCause() != null) t = t.getCause();
      return "throws " + t.getClass().getSimpleName();
    }
  }

  static Path entryOf(Path store, String sub, String head) throws Exception {
    try (Stream<Path> st = Files.walk(store.resolve(sub))) {
      for (Path p : st.filter(Files::isRegularFile).toList()) if (new String(Files.readAllBytes(p)).startsWith(head)) return p;
    }
    throw new IllegalStateException("no " + head + " in " + store);
  }

  static void row57(Path s, Path root, Path classes, Path witnesses) throws Exception {
    System.out.println("-- row57: each suite's own lookup of a result entry made mode 000 (what a process of the domain may do at ABI 6)");
    var none = java.nio.file.attribute.PosixFilePermissions.fromString("---------");
    var back = java.nio.file.attribute.PosixFilePermissions.fromString("rw-------");
    Path c = s.resolve("r57-c");
    Hit14.harness(root, new MemoCache(c)).runOperation("iadd");
    Path ce = entryOf(c, "conformance", "achates-conformance-result/");
    Files.setPosixFilePermissions(ce, none);
    System.out.println("   conformance (Harness.runOperation): " + outcome(() -> Hit14.harness(root, new MemoCache(c)).runOperation("iadd").status()));
    Files.setPosixFilePermissions(ce, back);
    Path d = s.resolve("r57-d");
    Hit14.diff(new MemoCache(d), "probe-runtime", classes, false);
    Path de = entryOf(d, "diff", "achates-diff-result/");
    Files.setPosixFilePermissions(de, none);
    System.out.println("   the differential (Diff.run): " + outcome(() -> Hit14.diff(new MemoCache(d), "probe-runtime", classes, false).get(0).status()));
    Files.setPosixFilePermissions(de, back);
    Path e = s.resolve("r57-e");
    Hit14.witness(new MemoCache(e), witnesses, "W14");
    Path ee = entryOf(e, "evidence", "achates-evidence-witness/");
    Files.setPosixFilePermissions(ee, none);
    System.out.println("   evidence (EvidenceJudge.run): " + outcome(() -> String.valueOf(Hit14.witness(new MemoCache(e), witnesses, "W14").failure())));
    Files.setPosixFilePermissions(ee, back);
  }

  public static void main(String[] args) throws Exception {
    String section = args[0];
    Path s = Path.of(args[1]), root = Path.of(args[2]), witnesses = Path.of(args[3]), classes = Path.of(args[4]);
    switch (section) {
      case "f31" -> f31(s, root);
      case "n66" -> n66(s, classes);
      case "outcomes" -> outcomes(s, root, classes, witnesses);
      case "row28" -> row28(s, root, root.resolve("lean/AchatesExec/zz-unreadable"));
      case "row40" -> row40(s, root, classes);
      case "fill" -> fill(s, root, classes, witnesses);
      case "row57" -> row57(s, root, classes, witnesses);
      case "pass" -> pass(s, root, classes, witnesses, Path.of(args[5]));
      default -> throw new IllegalArgumentException(section);
    }
    System.out.println("Hit15 " + section + ": " + bad + " BAD");
    System.exit(bad == 0 ? 0 : 1);
  }
}
