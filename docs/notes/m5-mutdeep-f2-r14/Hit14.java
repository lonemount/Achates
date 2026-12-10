package achates.cli;   // P34 and P35 (architect, M5-mutdeep-f2 round 14); compiled into a scratch directory, never installed

import achates.conformance.Harness;
import achates.conformance.OpResult;
import achates.diff.Diff;
import achates.diff.MethodResult;
import achates.diff.Sides;
import achates.diff.Unit;
import achates.evidence.MonitorRun;
import achates.verify.MemoCache;
import achates.verify.Profile;
import java.lang.reflect.Method;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Collections;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.concurrent.Callable;
import java.util.concurrent.CountDownLatch;
import java.util.stream.Stream;

/**
 * The hit rule of round 14, prototyped over the three suites' own hashed code, with the recording store {@link Rec14Store}.
 *
 * <p>A bracket is one call into code that returns results: {@code Harness.runOperation}, {@code Harness.runVectors}, {@code Diff.run} of one
 * unit, {@code EvidenceJudge.run}. A result is <em>shown read</em> only when (1) its own hit flag says read (for a witness run, which has none,
 * this condition is the bracket's: an evidence/ read served from below), and (2) among its bracket's records, made while the bracket was open,
 * there is a read served from below, in the result's own sub-store, whose bytes' SHA-256 equals the SHA-256 of the result's own serialization
 * by its own type ({@code OpResult.serialize}, {@code MethodResult.serialize}, {@code EvidenceJudge.write}), each record matching one result
 * at most. A read served from below in a result sub-store outside any open bracket is red. Nothing here asks what kinds of entry a sub-store
 * holds: a record of another kind can never carry the result's own bytes.
 *
 * <p>Sections: {@code hit} (P34: read, computed, no key, and the attacks, per suite) and {@code k5d} (P35: K5d's read-back on a failing and a
 * limit-ended plant). Arguments: section, scratch directory, scratch root of the checkout (its lean/AchatesExec a real directory), witness
 * classes directory, the target class directory.
 */
public final class Hit14 {
  static int bad;
  static final Set<Rec14Store.Rec> CONSUMED = Collections.newSetFromMap(new IdentityHashMap<>());

  static void expect(String what, Object wanted, Object got) {
    boolean ok = String.valueOf(wanted).equals(String.valueOf(got));
    System.out.println("   " + (ok ? "ok  " : "BAD ") + " " + what + ": " + (ok ? got : "wanted " + wanted + ", got " + got));
    if (!ok) bad++;
  }

  record Called<T>(T value, long bracket) {}

  /** Runs {@code c} in a new bracket on this thread; threads it creates inherit the bracket, which closes when {@code c} returns. */
  static <T> Called<T> bracket(Callable<T> c) throws Exception {
    Rec14Store.Bracket b = new Rec14Store.Bracket();
    Rec14Store.CURRENT.set(b);
    try {
      return new Called<>(c.call(), b.id);
    } finally {
      b.open = false;
      Rec14Store.CURRENT.remove();
    }
  }

  /** The rule: the flag, and a read served from below in the bracket, in the sub-store, with the result's own bytes, matched once. */
  static boolean shown(boolean flag, byte[] own, String sub, long bracket) {
    if (!flag) return false;
    String sha = Rec14Store.sha(own);
    synchronized (Rec14Store.LOG) {
      for (Rec14Store.Rec r : Rec14Store.LOG) {
        if (r.bracket() == bracket && r.open() && r.layer().equals("below") && r.sub().equals(sub) && r.sha().equals(sha) && CONSUMED.add(r)) {
          return true;
        }
      }
    }
    return false;
  }

  /** Round 13's cross-check, for comparison: reads served from below in the sub-store, over the whole line, against records saying read. */
  static long served(String sub, long fromIndex) {
    synchronized (Rec14Store.LOG) {
      return Rec14Store.LOG.subList((int) fromIndex, Rec14Store.LOG.size()).stream().filter(r -> r.layer().equals("below") && r.sub().equals(sub)).count();
    }
  }

  /** Reads served from below in a result sub-store with no open bracket: red under the rule. */
  static List<Rec14Store.Rec> unattributed() {
    synchronized (Rec14Store.LOG) {
      return Rec14Store.LOG.stream().filter(r -> r.layer().equals("below") && Set.of("conformance", "diff", "evidence").contains(r.sub())
          && (r.bracket() == 0 || !r.open())).toList();
    }
  }

  static String records(long bracket) {
    synchronized (Rec14Store.LOG) {
      return Rec14Store.LOG.stream().filter(r -> r.bracket() == bracket)
          .map(r -> r.layer() + ":" + (r.sub().isEmpty() ? "<root>" : r.sub()) + (r.head().isEmpty() ? "" : ":" + r.head())).toList().toString();
    }
  }

  static MemoCache layered(Path upper, Path lower) throws Exception {
    Files.createDirectories(upper);
    return new MemoCache(Rec14Store.root(upper, lower));
  }

  static long entries(Path dir) throws Exception {
    if (!Files.exists(dir)) return 0;
    try (Stream<Path> s = Files.walk(dir)) {
      return s.filter(p -> !p.equals(dir)).count();
    }
  }

  static long files(Path dir) throws Exception {
    if (!Files.exists(dir)) return 0;
    try (Stream<Path> s = Files.walk(dir)) {
      return s.filter(Files::isRegularFile).count();
    }
  }

  /** Every regular file of a store, by sub-store and the form of its first line (the kinds, for the table). */
  static Map<String, Integer> kinds(Path store) throws Exception {
    Map<String, Integer> out = new TreeMap<>();
    try (Stream<Path> s = Files.walk(store)) {
      for (Path p : s.filter(Files::isRegularFile).toList()) {
        Path rel = store.relativize(p);
        String sub = rel.getNameCount() <= 2 ? "<root>" : rel.subpath(0, rel.getNameCount() - 2).toString();
        out.merge(sub + ": " + Rec14Store.head(Files.readAllBytes(p)), 1, Integer::sum);
      }
    }
    return out;
  }

  static void copy(Path from, Path to) throws Exception {
    try (Stream<Path> s = Files.walk(from)) {
      for (Path p : s.sorted().toList()) {
        Path q = to.resolve(from.relativize(p).toString());
        if (Files.isDirectory(p)) Files.createDirectories(q);
        else Files.copy(p, q);
      }
    }
  }

  /** Deletes the entries of a store copy whose bytes satisfy {@code which}; returns how many. */
  static int remove(Path store, java.util.function.Predicate<String> which) throws Exception {
    int n = 0;
    try (Stream<Path> s = Files.walk(store)) {
      for (Path p : s.filter(Files::isRegularFile).toList()) {
        if (which.test(Files.readString(p))) { Files.delete(p); n++; }
      }
    }
    return n;
  }

  // ---- conformance ------------------------------------------------------------------------------------------------

  static Harness harness(Path root, MemoCache store) {
    return new Harness(new Harness.Config(root, root.resolve("conformance/cases"), Path.of(System.getProperty("java.home")), Profile.SMOKE,
        achates.conformance.Rows.DEFAULT_SEED, new MemoCache(store.root().resolve("conformance")), 2000, 10_000, 1, null, List.of()));
  }

  static void conformance(Path s, Path root, Path unreadable) throws Exception {
    System.out.println("-- conformance: Harness.runOperation(iadd) and Harness.runVectors() at smoke, each one bracket");
    Path lower = s.resolve("c-lower");
    Harness fill = harness(root, new MemoCache(lower));
    OpResult a = fill.runOperation("iadd"), v = fill.runVectors();
    expect("A fills an empty store: iadd and the vectors, computed (flags), statuses", "false false PASS PASS",
        a.cached() + " " + v.cached() + " " + a.status() + " " + v.status());
    System.out.println("   the kinds kept, by sub-store and first line: " + kinds(lower));

    MemoCache read = layered(s.resolve("c-up-read"), lower);
    Harness h = harness(root, read);
    Called<OpResult> r1 = bracket(() -> h.runOperation("iadd"));
    Called<OpResult> r2 = bracket(h::runVectors);
    System.out.println("   read: iadd's bracket " + records(r1.bracket()) + "; the vectors' " + records(r2.bracket()));
    expect("read: iadd shown read; the vectors shown read", "true true",
        shown(r1.value().cached(), r1.value().serialize(), "conformance", r1.bracket()) + " " + shown(r2.value().cached(), r2.value().serialize(), "conformance", r2.bracket()));
    expect("read: the upper's entries", 0, entries(s.resolve("c-up-read")));

    Path lower2 = s.resolve("c-lower-noresult");
    copy(lower, lower2);
    expect("the copy less iadd's result (its JVM side kept): entries removed", 1, remove(lower2, t -> t.startsWith("achates-conformance-result/") && t.contains("\nop\tiadd\n")));
    Harness h2 = harness(root, layered(s.resolve("c-up-computed"), lower2));
    Called<OpResult> c1 = bracket(() -> h2.runOperation("iadd"));
    System.out.println("   computed (no result below): iadd's bracket " + records(c1.bracket()));
    expect("computed: flag, shown read", "false false", c1.value().cached() + " " + shown(c1.value().cached(), c1.value().serialize(), "conformance", c1.bracket()));
    OpResult forged = c1.value().asCached();   // the attack: a record of f2's that copies the flag wrongly
    expect("attack, a planted wrong read on the computed result: shown read", false, shown(forged.cached(), forged.serialize(), "conformance", c1.bracket()));

    Files.createDirectories(unreadable);
    unreadable.toFile().setReadable(false, false);
    unreadable.toFile().setExecutable(false, false);
    long before = Rec14Store.LOG.size();
    Harness h3 = harness(root, layered(s.resolve("c-up-nokey"), lower));
    Called<OpResult> n1 = bracket(() -> h3.runOperation("iadd"));
    unreadable.toFile().setReadable(true, false);
    unreadable.toFile().setExecutable(true, false);
    Files.delete(unreadable);
    System.out.println("   no key (F26's case, the runtime's key not computable): iadd's bracket " + records(n1.bracket()));
    expect("no key: flag; the upper's entries", "false 0", n1.value().cached() + " " + entries(s.resolve("c-up-nokey")));
    OpResult forgedNoKey = n1.value().asCached();
    expect("attack (F26): round 13's count, conformance/ reads served below against records saying read", "1 = 1",
        served("conformance", before) + " = 1");
    expect("attack (F26): the planted wrong read under round 14's rule: shown read", false,
        shown(forgedNoKey.cached(), forgedNoKey.serialize(), "conformance", n1.bracket()));

    System.out.println("-- conformance: two brackets at once, on two threads (attribution)");
    MemoCache both = layered(s.resolve("c-up-two"), lower2);   // iadd's result missing, isub never kept
    Harness h4 = harness(root, both);
    List<Called<OpResult>> two = Collections.synchronizedList(new ArrayList<>());
    CountDownLatch go = new CountDownLatch(1);
    List<Thread> ts = new ArrayList<>();
    for (String op : List.of("iadd", "isub")) {
      ts.add(Thread.ofPlatform().start(() -> {
        try { go.await(); two.add(bracket(() -> h4.runOperation(op))); } catch (Exception e) { throw new IllegalStateException(e); }
      }));
    }
    go.countDown();
    for (Thread t : ts) t.join();
    for (Called<OpResult> c : two) {
      System.out.println("   " + c.value().op() + "'s bracket " + records(c.bracket()));
      long other = two.stream().filter(x -> x != c).findFirst().orElseThrow().bracket();
      expect(c.value().op() + ": its record, flag forced, judged against the other call's bracket: shown read", false,
          shown(true, c.value().asCached().serialize(), "conformance", other));
    }

    System.out.println("-- conformance: reads with no open bracket");
    Path anEntry;
    try (Stream<Path> st = Files.walk(lower.resolve("conformance"))) { anEntry = st.filter(Files::isRegularFile).findFirst().orElseThrow(); }
    Path layeredEntry = read.root().resolve(lower.relativize(anEntry).toString());
    int unattributedBefore = unattributed().size();
    Files.readAllBytes(layeredEntry);   // a reader outside every bracket
    expect("attack, a conformance/ entry read outside any bracket: unattributed reads added", 1, unattributed().size() - unattributedBefore);
    CountDownLatch closed = new CountDownLatch(1);
    Thread[] late = new Thread[1];
    bracket(() -> {
      late[0] = Thread.ofPlatform().start(() -> {
        try { closed.await(); Files.readAllBytes(layeredEntry); } catch (Exception e) { throw new IllegalStateException(e); }
      });
      return null;
    });
    closed.countDown();
    late[0].join();
    expect("attack, a thread made in a bracket reading after it closed: unattributed reads added", 2, unattributed().size() - unattributedBefore);
  }

  // ---- the differential --------------------------------------------------------------------------------------------

  /** The real JVM side (Sides.Real, JvmRunner's own store at the store's root) and a model side that answers with the JVM's lines, or a wrong value. */
  static final class Model14 implements Sides {
    final Sides real;
    final boolean wrong;
    final ThreadLocal<List<String>> last = new ThreadLocal<>();
    Model14(Sides real, boolean wrong) { this.real = real; this.wrong = wrong; }
    Answers keep(Answers a) { last.set(a.lines()); return a; }
    @Override public Answers jvm(List<Path> cp, String m, List<Integer> w, List<String> in, long t) throws Exception { return keep(real.jvm(cp, m, w, in, t)); }
    @Override public Answers jvm(List<Path> cp, String h, String m, List<Integer> w, List<String> in, long t) throws Exception { return keep(real.jvm(cp, h, m, w, in, t)); }
    @Override public Answers jvm(List<Path> cp, String h, String m, List<Integer> w, List<String> in, long t, achates.jvmrun.RunShape sh) throws Exception {
      return keep(real.jvm(cp, h, m, w, in, t, sh));
    }
    @Override public Answers model(Path exe, String m, List<String> in, long t, long st) {
      String other = achates.value.ValueCodec.encodeOutcome(new achates.value.Outcome.Ok(new achates.value.Value.Int(-424242), List.of()));
      return new Answers(wrong ? Collections.nCopies(in.size(), other) : last.get(), 1, 0, "");
    }
    @Override public void endUnit() { real.endUnit(); }
    @Override public void close() { real.close(); }
  }

  static final String METHOD = "P14#add(II)I";

  static Unit unit(Path classes) {
    return new Unit("probe/P14", List.of(classes), "probe-lean", List.of(METHOD), () -> new Unit.Prepared(Path.of("/nonexistent/model"), Set.of(METHOD)));
  }

  static List<MethodResult> diff(MemoCache store, String exec, Path classes, boolean wrong) throws Exception {
    Diff.Config c = new Diff.Config(Profile.SMOKE, 1, new MemoCache(store.root().resolve("diff")), null, exec, "probe-lean-id", "probe-jdk-id", 10_000, 10_000, 1);
    try (Sides sides = new Model14(new Sides.Real(store), wrong)) {
      return new Diff(c, sides).run(List.of(unit(classes)));
    }
  }

  static void differential(Path s, Path classes) throws Exception {
    System.out.println("-- diff: Diff.run of one unit (one method), one bracket; the JVM side real, the model side a stand-in");
    Path lower = s.resolve("d-lower");
    MethodResult a = diff(new MemoCache(lower), "probe-runtime", classes, false).get(0);
    expect("A fills an empty store: flag, status", "false PASS", a.cached() + " " + a.status());
    System.out.println("   the kinds kept, by sub-store and first line: " + kinds(lower));

    String caller = Thread.currentThread().getName();
    Called<List<MethodResult>> r = bracket(() -> diff(layered(s.resolve("d-up-read"), lower), "probe-runtime", classes, false));
    System.out.println("   read: the bracket " + records(r.bracket()));
    expect("read: shown read", true, shown(r.value().get(0).cached(), r.value().get(0).serialize(), "diff", r.bracket()));
    expect("read: the diff/ hit was made on Diff's own pool thread, inside the bracket (inherited)", true,
        Rec14Store.LOG.stream().anyMatch(x -> x.bracket() == r.bracket() && x.sub().equals("diff") && x.open() && !x.thread().equals(caller)));
    expect("read: the upper's entries", 0, entries(s.resolve("d-up-read")));

    Path lower2 = s.resolve("d-lower-noresult");
    copy(lower, lower2);
    expect("the copy less the method's result (its JVM runs kept): entries removed", 1, remove(lower2, t -> t.startsWith("achates-diff-result/")));
    Called<List<MethodResult>> c = bracket(() -> diff(layered(s.resolve("d-up-computed"), lower2), "probe-runtime", classes, false));
    System.out.println("   computed: the bracket " + records(c.bracket()));
    MethodResult cr = c.value().get(0);
    expect("computed: flag, shown read; the planted wrong read", "false false false", cr.cached() + " " + shown(cr.cached(), cr.serialize(), "diff", c.bracket())
        + " " + shown(true, cr.asCached().serialize(), "diff", c.bracket()));

    Called<List<MethodResult>> n = bracket(() -> diff(layered(s.resolve("d-up-nokey"), lower), null, classes, false));
    System.out.println("   no key (the runtime's key null): the bracket " + records(n.bracket()));
    MethodResult nr = n.value().get(0);
    expect("no key: flag; the upper's entries; the planted wrong read", "false 0 false", nr.cached() + " " + entries(s.resolve("d-up-nokey")) + " "
        + shown(true, nr.asCached().serialize(), "diff", n.bracket()));
  }

  // ---- evidence ----------------------------------------------------------------------------------------------------

  static final Method RUN, WRITE;
  static {
    try {
      RUN = EvidenceJudge.class.getDeclaredMethod("run", List.class, String.class, String.class, List.class, MonitorRun.Options.class);
      RUN.setAccessible(true);
      WRITE = EvidenceJudge.class.getDeclaredMethod("write", MonitorRun.Result.class);
      WRITE.setAccessible(true);
    } catch (NoSuchMethodException e) {
      throw new ExceptionInInitializerError(e);
    }
  }

  static MonitorRun.Result witness(MemoCache store, Path witnesses, String cls) throws Exception {
    EvidenceJudge j = new EvidenceJudge(store, Map.of());
    List<MonitorRun.Target> targets = List.of(new MonitorRun.Target("T14", "t", "()V", List.of()));
    return (MonitorRun.Result) RUN.invoke(j, List.of(witnesses), cls, "w", targets,
        new MonitorRun.Options(MonitorRun.Mode.MONITOR, cls, List.of(cls, "T14"), Set.of(), Set.of()));
  }

  static byte[] written(MonitorRun.Result r) throws Exception {
    return (byte[]) WRITE.invoke(null, r);
  }

  /** A witness run has no flag: (1) of the rule is its bracket's evidence/ read served from below. */
  static boolean shownWitness(MonitorRun.Result r, long bracket) throws Exception {
    boolean servedBelow = Rec14Store.LOG.stream().anyMatch(x -> x.bracket() == bracket && x.sub().equals("evidence") && x.layer().equals("below"));
    return shown(servedBelow, written(r), "evidence", bracket);
  }

  static void evidence(Path s, Path witnesses) throws Exception {
    System.out.println("-- evidence: EvidenceJudge.run, one witness call, one bracket");
    Path lower = s.resolve("e-lower");
    MonitorRun.Result a = witness(new MemoCache(lower), witnesses, "W14");
    expect("A fills an empty store: the witness's failure (none)", "null", a.failure());
    System.out.println("   the kinds kept, by sub-store and first line: " + kinds(lower));
    Called<MonitorRun.Result> r = bracket(() -> witness(layered(s.resolve("e-up-read"), lower), witnesses, "W14"));
    System.out.println("   read: the bracket " + records(r.bracket()));
    expect("read: shown read; the upper's entries", "true 0", shownWitness(r.value(), r.bracket()) + " " + entries(s.resolve("e-up-read")));
    Path lower2 = s.resolve("e-lower-noresult");
    copy(lower, lower2);
    expect("the copy less the witness run: entries removed", 1, remove(lower2, t -> t.startsWith("achates-evidence-witness/")));
    Called<MonitorRun.Result> c = bracket(() -> witness(layered(s.resolve("e-up-computed"), lower2), witnesses, "W14"));
    System.out.println("   computed: the bracket " + records(c.bracket()));
    expect("computed: shown read; the planted wrong read (the bracket's flag forced)", "false false",
        shownWitness(c.value(), c.bracket()) + " " + shown(true, written(c.value()), "evidence", c.bracket()));
    Called<MonitorRun.Result> n = bracket(() -> witness(layered(s.resolve("e-up-nokey"), lower), s.resolve("no-such-classes"), "W14"));
    System.out.println("   no key (a class path entry missing): the bracket " + records(n.bracket()) + "; its failure: "
        + String.valueOf(n.value().failure()).replaceAll(":.*", ": ..."));
    expect("no key: shown read; the planted wrong read; the upper's entries", "false false 0",
        shownWitness(n.value(), n.bracket()) + " " + shown(true, written(n.value()), "evidence", n.bracket()) + " " + entries(s.resolve("e-up-nokey")));
  }

  // ---- K5d ---------------------------------------------------------------------------------------------------------

  static void k5d(Path s, Path classes, Path witnesses) throws Exception {
    System.out.println("-- K5d: A keeps into S_A+; B reads back above a copy, each planted result asked whether the store served it");
    Path sa = s.resolve("k-SA");
    MethodResult fa = diff(new MemoCache(sa), "probe-runtime", classes, true).get(0);
    long t0 = System.nanoTime();
    MonitorRun.Result la = witness(new MemoCache(sa), witnesses, "S14");
    System.out.println("   A: the failing plant " + fa.status() + " (rows " + fa.rows() + ", mismatches " + fa.mismatchCount() + "); the limit-ended plant: "
        + la.failure() + " (" + (System.nanoTime() - t0) / 1_000_000_000 + " s); S_A+ kinds " + kinds(sa));
    Path copy = s.resolve("k-SA-copy");
    copy(sa, copy);
    Path up = s.resolve("k-up");
    Called<List<MethodResult>> fb = bracket(() -> diff(layered(up, copy), "probe-runtime", classes, true));
    Called<MonitorRun.Result> lb = bracket(() -> witness(layered(up, copy), witnesses, "S14"));
    expect("B: the failing plant shown read (A kept it under the key B computes)", "true FAIL",
        shown(fb.value().get(0).cached(), fb.value().get(0).serialize(), "diff", fb.bracket()) + " " + fb.value().get(0).status());
    expect("B: the limit-ended plant shown read; its outcome", "false did not finish in 20 s", shownWitness(lb.value(), lb.bracket()) + " " + lb.value().failure());
    expect("B: the upper's entries", 0, entries(up));

    System.out.println("-- K5d's attacks: a plant that no longer does its job must make K5d red");
    Path copy2 = s.resolve("k-SA-copy-nofail");
    copy(sa, copy2);
    remove(copy2, t -> t.startsWith("achates-diff-result/"));   // as if A had not kept the failing result
    Path up2 = s.resolve("k-up-2");
    Called<List<MethodResult>> fb2 = bracket(() -> diff(layered(up2, copy2), "probe-runtime", classes, true));
    expect("A did not keep the failing result: B shows it read; the upper's entries", "false 1",
        shown(fb2.value().get(0).cached(), fb2.value().get(0).serialize(), "diff", fb2.bracket()) + " " + files(up2));
    String missPath;
    synchronized (Rec14Store.LOG) {
      missPath = Rec14Store.LOG.stream().filter(x -> x.bracket() == lb.bracket() && x.sub().equals("evidence") && x.layer().equals("none"))
          .map(Rec14Store.Rec::path).findFirst().orElseThrow();
    }
    Path copy3 = s.resolve("k-SA-copy-keptlimit");
    copy(sa, copy3);
    Path planted = copy3.resolve(missPath);
    Files.createDirectories(planted.getParent());
    Files.write(planted, written(lb.value()));   // as if A had kept the limit-ended witness run under its key
    Path up3 = s.resolve("k-up-3");
    long t1 = System.nanoTime();
    Called<MonitorRun.Result> lb3 = bracket(() -> witness(layered(up3, copy3), witnesses, "S14"));
    expect("A kept the limit-ended witness run: B shows it read (in under a second)", "true true",
        shownWitness(lb3.value(), lb3.bracket()) + " " + ((System.nanoTime() - t1) < 1_000_000_000L));
  }

  public static void main(String[] args) throws Exception {
    String section = args[0];
    Path s = Path.of(args[1]), root = Path.of(args[2]), witnesses = Path.of(args[3]), classes = Path.of(args[4]);
    if (section.equals("hit")) {
      conformance(s, root, root.resolve("lean/AchatesExec/zz-unreadable"));
      differential(s, classes);
      evidence(s, witnesses);
      long unexplained = unattributed().size();
      expect("reads served below in a result sub-store with no open bracket, over the section (the two attacks above)", 2, unexplained);
    } else if (section.equals("k5d")) {
      k5d(s, classes, witnesses);
    } else {
      throw new IllegalArgumentException(section);
    }
    System.out.println("Hit14 " + section + ": " + bad + " BAD");
    System.exit(bad == 0 ? 0 : 1);
  }
}
