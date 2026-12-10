#!/usr/bin/env python3
"""P40's stand-in of the built caller side (architect, M5-mutdeep-f2 round 15): the CLI's sources as they are, with each call into
result code routed through a bracketing method, as the builder's brackets will route it. Not the builder's code: a bracketing method
here only calls its target (the builder's opens the bracket before the call and closes it after); what P40 checks is the listing's shape.

  python3 stand15.py SRC OUT      copies the Java sources under SRC to OUT, edits four of them, adds Bracket15.java

Each edit replaces text that must occur exactly once (else exit 2, naming it):
  - ConformanceCommand: the two method references harness::runOperation and harness::runVectors become lambdas that call
    Bracket15.operation and Bracket15.vectors (a lambda's body references Bracket15, not result code);
  - DiffCommand and EvidenceCommand: each Diff.run becomes Bracket15.diff;
  - EvidenceJudge: its three calls of its private run go through one new method of its own, bracketed (round 13: "every call of run goes
    through one f2 method of EvidenceJudge").
The bracketing methods are then Bracket15.operation, Bracket15.vectors, Bracket15.diff and EvidenceJudge.bracketed.
"""
import os, shutil, sys

EDITS = {
    "achates/cli/ConformanceCommand.java": [
        ("harness::runOperation, harness::runVectors,",
         "name -> Bracket15.operation(harness, name), () -> Bracket15.vectors(harness),")],
    "achates/cli/DiffCommand.java": [
        ("results = (stopAtFirstMismatch ? diff.stopAtFirstMismatch() : diff).run(units);",
         "results = Bracket15.diff(stopAtFirstMismatch ? diff.stopAtFirstMismatch() : diff, units);")],
    "achates/cli/EvidenceCommand.java": [
        ("new Diff(config, sides).run(units)", "Bracket15.diff(new Diff(config, sides), units)")],
    "achates/cli/EvidenceJudge.java": [
        ("MonitorRun.Result result = run(classPath, w.cls(),", "MonitorRun.Result result = bracketed(classPath, w.cls(),"),
        ("var first = run(classPath, witness.cls(),", "var first = bracketed(classPath, witness.cls(),"),
        ("second = run(classPath, witness.cls(),", "second = bracketed(classPath, witness.cls(),"),
        ("    private MonitorRun.Result run(List<Path> classPath, String cls, String method, List<MonitorRun.Target> targets, MonitorRun.Options options) throws IOException {",
         "    private MonitorRun.Result bracketed(List<Path> classPath, String cls, String method, List<MonitorRun.Target> targets, MonitorRun.Options options) throws IOException {\n"
         "        return run(classPath, cls, method, targets, options);   // the builder's bracket opens before and closes after this call\n"
         "    }\n\n"
         "    private MonitorRun.Result run(List<Path> classPath, String cls, String method, List<MonitorRun.Target> targets, MonitorRun.Options options) throws IOException {")],
}

BRACKET = """package achates.cli;   // P40's stand-in (architect, M5-mutdeep-f2 round 15): compiled into a scratch directory, never installed

import achates.conformance.Harness;
import achates.conformance.OpResult;
import achates.diff.Diff;
import achates.diff.MethodResult;
import achates.diff.Unit;
import java.util.List;

/** The bracketing methods of the stand-in: each holds one invoke of its target (the builder's also open and close the bracket). */
final class Bracket15 {
    private Bracket15() {}
    static OpResult operation(Harness harness, String name) { return harness.runOperation(name); }
    static OpResult vectors(Harness harness) { return harness.runVectors(); }
    static List<MethodResult> diff(Diff diff, List<Unit> units) throws InterruptedException { return diff.run(units); }
}
"""


def main(src, out):
    shutil.copytree(src, out)
    for rel, edits in EDITS.items():
        path = os.path.join(out, rel)
        text = open(path, encoding="utf-8").read()
        for old, new in edits:
            n = text.count(old)
            if n != 1:
                print("stand15: %s: %d occurrence(s) of: %s" % (rel, n, old), file=sys.stderr)
                return 2
            text = text.replace(old, new)
        open(path, "w", encoding="utf-8").write(text)
    open(os.path.join(out, "achates/cli/Bracket15.java"), "w", encoding="utf-8").write(BRACKET)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1], sys.argv[2]))
