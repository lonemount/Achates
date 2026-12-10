package achates.cli;   // P46 (architect, M5-mutdeep-f2 round 16); compiled with round 14's Hit14 and Rec14Store into a scratch directory, never installed

import achates.conformance.Harness;
import achates.conformance.OpResult;
import achates.verify.MemoCache;
import java.nio.file.Files;
import java.nio.file.Path;

/**
 * F35's question against the hit rule alone: a line of B that reads its result from a store that is not the measured layered store (one in
 * {@code /tmp}, left by an earlier line or made by B itself) is never shown read, because the measured store holds no record of a read served
 * from below in the call's bracket: the result's flag is set by the hashed hit branch, and the rule demands the record too (round 14, item 2
 * (d)). Arguments: {@code elsewhere}, scratch, scratch root of the checkout, witness classes, target classes, the store elsewhere.
 */
public final class Hit16 {
  static int bad;

  static void expect(String what, Object wanted, Object got) {
    boolean ok = String.valueOf(wanted).equals(String.valueOf(got));
    System.out.println("   " + (ok ? "ok  " : "BAD ") + " " + what + ": " + (ok ? got : "wanted " + wanted + ", got " + got));
    if (!ok) bad++;
  }

  public static void main(String[] args) throws Exception {
    Path s = Path.of(args[1]), root = Path.of(args[2]), elsewhere = Path.of(args[5]);
    Files.createDirectories(s);
    System.out.println("-- elsewhere: B's Harness.runOperation(iadd) over a store in /tmp, not the measured layered store");
    Harness earlier = Hit14.harness(root, new MemoCache(elsewhere));   // an earlier line (or a leftover) filled the store elsewhere
    OpResult r0 = earlier.runOperation("iadd");
    expect("the store elsewhere filled by an earlier line: computed (its flag), kept there (entries)", "false true", r0.cached() + " " + (Hit14.files(elsewhere) > 0));
    Path up = s.resolve("up"), lower = s.resolve("lower");
    Files.createDirectories(lower);
    MemoCache measured = Hit14.layered(up, lower);   // the measured store: S_A's copy below (without the result), the upper empty
    Harness b = Hit14.harness(root, new MemoCache(elsewhere));   // B's line, given the store elsewhere
    Hit14.Called<OpResult> c = Hit14.bracket(() -> b.runOperation("iadd"));
    expect("B's call in its bracket: its result's flag (the hashed hit branch set it: the store elsewhere served it)", true, c.value().cached());
    expect("the measured store's records in that bracket", "[]", Hit14.records(c.bracket()));
    expect("shown read under the hit rule (a read served from below in its bracket, of its own bytes, matched once)", false,
        Hit14.shown(c.value().cached(), c.value().serialize(), "conformance", c.bracket()));
    expect("the upper's entries (the empty upper says nothing of it); reads of a result sub-store with no open bracket", "0 0",
        Hit14.entries(up) + " " + Hit14.unattributed().size());
    expect("the same result read through the measured store, the entry copied below: shown read", true, shownBelow(root, elsewhere, s));
    System.out.println("Hit16 elsewhere: " + bad + " BAD");
    System.exit(bad == 0 ? 0 : 1);
  }

  /** The control: the same entry below the measured store, read through it in a bracket: shown read. */
  static boolean shownBelow(Path root, Path elsewhere, Path s) throws Exception {
    Path lower = s.resolve("lower2"), up = s.resolve("up2");
    Hit14.copy(elsewhere, lower);
    Harness h = Hit14.harness(root, Hit14.layered(up, lower));
    Hit14.Called<OpResult> c = Hit14.bracket(() -> h.runOperation("iadd"));
    return Hit14.shown(c.value().cached(), c.value().serialize(), "conformance", c.bracket());
  }
}
