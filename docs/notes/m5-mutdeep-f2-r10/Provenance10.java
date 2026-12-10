// P25 (decision "M5-mutdeep-f2, round 10's form", item 3): what the CLI can know, by type and by identity, of a differential method's error.
// Runs the install's own, unchanged Diff (no stub of it) with a stand-in Sides and a prepare that the probe supplies, as DiffUnits does.
// Usage, from the worktree's root:  java --class-path 'frontend/cli/build/install/achates/lib/*' docs/notes/m5-mutdeep-f2-r10/Provenance10.java
// Exit 0 when every check holds. Writes nothing but a temporary empty directory (the units' class path), removed at the end.
import achates.diff.Diff;
import achates.diff.MethodResult;
import achates.diff.Sides;
import achates.diff.Unit;
import achates.verify.Profile;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.Callable;
import java.util.concurrent.atomic.AtomicInteger;

public class Provenance10 {
  static int bad;

  static void check(String what, boolean ok) {
    System.out.println((ok ? "ok   " : "BAD  ") + what);
    if (!ok) bad++;
  }

  /** As DiffUnits' Once: the first outcome, and the same exception object for every later call. */
  static final class Once implements Callable<Unit.Prepared> {
    final Callable<Unit.Prepared> body;
    final AtomicInteger calls = new AtomicInteger();
    Unit.Prepared value;
    Exception failure;
    boolean done;
    Once(Callable<Unit.Prepared> body) { this.body = body; }
    public synchronized Unit.Prepared call() throws Exception {
      calls.incrementAndGet();
      if (!done) { try { value = body.call(); } catch (Exception e) { failure = e; } done = true; }
      if (failure != null) throw failure;
      return value;
    }
  }

  /** A side that must not be reached: the pack's failure comes before any row. */
  static final class NoSides implements Sides {
    final AtomicInteger calls = new AtomicInteger();
    public Answers jvm(List<Path> cp, String id, List<Integer> w, List<String> in, long t) { calls.incrementAndGet(); throw new IllegalStateException("jvm called"); }
    public Answers model(Path exe, String id, List<String> in, long t, long s) { calls.incrementAndGet(); throw new IllegalStateException("model called"); }
    public void close() {}
  }

  public static void main(String[] args) throws Exception {
    Path empty = Files.createTempDirectory("p25-");
    try {
      // The pack's failure: a message made at run time, as LeanBuild.Failure's is (never a literal, so never an interned string).
      IOException packFailure = new IOException("L1: build failed in " + empty + ":\nerror: P.lean:1:1: type mismatch");
      // Another failure whose text is equal, character for character, and is another object.
      IOException lookalike = new IOException(new String(packFailure.getMessage()));
      Once pack = new Once(() -> { throw packFailure; });
      Once other = new Once(() -> { throw lookalike; });
      List<Path> cp = List.of(empty);
      Unit a = new Unit("u/a", cp, "h-a", List.of("p.A#f(I)I", "p.A#not a method", "p.A#g([I)V", "p.A#h(I)I"), pack);
      Unit b = new Unit("u/b", cp, "h-b", List.of("p.B#k(I)I"), pack);   // a second unit of the same pack
      Unit c = new Unit("u/c", cp, "h-c", List.of("p.C#m(I)I"), other);
      NoSides sides = new NoSides();
      Diff.Config config = new Diff.Config(Profile.byName("smoke"), 1, null, null, "runtime", "lean", "jdk", 2000, 10_000, 2);
      List<MethodResult> rs = new Diff(config, sides).run(List.of(a, b, c));
      for (MethodResult r : rs) {
        System.out.println("     " + r.unit() + " " + r.method() + ": " + r.status() + ", note is the pack failure's message object: "
            + (r.note() == packFailure.getMessage()) + ", equal text: " + r.note().equals(packFailure.getMessage()));
      }
      check("six results, in the order of the units and their methods", rs.size() == 6 && rs.get(0).method().equals("p.A#f(I)I") && rs.get(5).unit().equals("u/c"));
      check("every result is ERROR", rs.stream().allMatch(r -> r.status() == MethodResult.Status.ERROR));
      check("no side was called", sides.calls.get() == 0);
      check("the pack's prepare ran once, and was asked once per unit that reached it", pack.calls.get() == 2);
      check("u/a f: the note IS the pack failure's message (same object)", rs.get(0).note() == packFailure.getMessage());
      check("u/a 'not a method': an error made before the model, a note that is another object", rs.get(1).note() != packFailure.getMessage());
      check("u/a g([I)V: an error made before the model (no shape), a note that is another object", rs.get(2).note() != packFailure.getMessage());
      check("u/a h: the second method of the unit gets the same object (Unit keeps the first failure)", rs.get(3).note() == packFailure.getMessage());
      check("u/b k: a second unit of the same pack gets the same object (Once keeps it)", rs.get(4).note() == packFailure.getMessage());
      check("u/c m: equal text from another failure is equal and NOT the same object", rs.get(5).note().equals(packFailure.getMessage()) && rs.get(5).note() != packFailure.getMessage());
      // The real failure class of the CLI's packs: its message is Throwable's own field, which no class between it and Throwable replaces.
      Class<?> failure = Class.forName("achates.cli.LeanBuild$Failure");
      boolean own = false;
      for (Class<?> k = failure; k != Throwable.class; k = k.getSuperclass()) {
        for (var m : k.getDeclaredMethods()) own |= m.getName().equals("getMessage") || m.getName().equals("getLocalizedMessage");
      }
      check("LeanBuild.Failure (" + failure.getSuperclass().getName() + ") overrides no getMessage: Diff's String.valueOf(e.getMessage()) is the object it was made with", !own);
    } finally {
      Files.deleteIfExists(empty);
    }
    System.out.println(bad == 0 ? "P25: ok" : "P25: " + bad + " BAD");
    System.exit(bad == 0 ? 0 : 1);
  }
}
