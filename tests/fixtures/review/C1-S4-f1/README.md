# C1-S4-f1 — reviewer fixtures (check (5) opened at a JDK call)

`run.sh [--deep] [<repo root>]` runs the set; the gate runs it (`scripts/gate.sh`, `review_runs`), keyed on `reads`. It is the
reviewer's step 4 (`plan/C1-tasks.md`, C1-S4-f1, step 4; `docs/notes/c1-s4-f1-design.md`, section 11), on `git diff
main...C1-S4-f1`, against `docs/notes/c1-s4-f1-design.md` sections 2 and 5, `docs/fixture-format.md` 6.2 as the branch has it and
`docs/ownership.md` 5.2. The verdict is `docs/reviews/C1-S4-f1.md`, "Step 4".

`step0/` holds the probes of the step 0's three rounds (records, run by hand: no `run.sh` there, no marker).

**The property.** The weave opens check (5), the token of a fixture call, at an `invokestatic`, `invokevirtual` or
`invokeinterface` exactly when its named owner N is an image owner: L (N's element type if N is an array, else N) is a primitive,
or a class whose package is a package of a boot-layer module M defined to the boot or the platform loader, M not open, the package
not opened to every module, and M's content holds L's class file. It decides this from the boot layer and the image and asks no
loader (P1: nothing a run does moves it; P1′: a token name resolves to the image's own class). The wrapper keeps the call as it was
and closes its token at return, or by `unwind` at the handler a throw reaches; its findings are credited to the activation, so an
equal-path copy of 5.2 supplies them too (O1), which the fixture `OwnArraycopyRowsMayOverlap` must not hold (section 11).

## Files

| Path | What |
|---|---|
| `run.sh`, `reads` | the set; steps 1 to 4 in the gate, 5 to 7 with `--deep` (the header of `run.sh` says each) |
| `step4/tools/Owners4.java` | the product's owner test (`Weave`, one call site woven, `Probe.open` counted) against my own reading of section 2: every image class file, an array of each, 672 edges, 18 malformed names; P1 after run-time definitions; P1′ through a platform-parented loader |
| `step4/tools/Shapes4.java` | 18 woven shapes through `MonitorRun`; `main` as a second argument prints the same table for another weave on the class path (records) |
| `step4/tools/KtShapes4.java`, `step4/tools/kt/KPre.kt` | kotlinc's pre-super handler (a try in a delegation call's argument) through `MonitorRun` (`--deep`) |
| `step4/tools/Sweep4.java` | every class of a built-fixtures tree woven with and without JDK tokens: per method the added tokens are the oracle's sites; nothing that verifies without them stops verifying (`--deep`, and by hand against `main`'s `Weave`) |
| `step4/tools/probes/Rows4.java`, `step4/tools/rows4.txt` | the fixture's rejected copy under seven witnesses through `achates evidence` (no marker here; `run.sh` adds it in a scratch root) |
| `step4/tools/construct4.py` | the fixture's construct read from its IR and evidence goldens (javac, ECJ, kotlinc) |
| `step4/records/` | the runs the verdict cites (`README` there) |

## By hand

From the repository root, `lib=frontend/cli/build/install/achates/lib`, the tools compiled with
`javac -d <dir> -cp "$lib/*" tests/fixtures/review/C1-S4-f1/step4/tools/*.java`:

```
java -XX:ActiveProcessorCount=1 -cp "<dir>:$lib/*" Owners4 diff 1
java -XX:ActiveProcessorCount=1 -cp "<dir>:$lib/*" Shapes4 build/<fresh dir>
java -XX:ActiveProcessorCount=1 -cp "<main Weave classes>:<dir>:$lib/*" Shapes4 build/<fresh dir> main
java -XX:ActiveProcessorCount=1 -cp "<dir>:$lib/*" Sweep4 build/fixtures <main Weave classes> "$lib/kotlin-stdlib-2.4.20.jar"
python3 tests/fixtures/review/C1-S4-f1/step4/tools/construct4.py .
```

`<main Weave classes>`: `git show main:frontend/evidence/src/main/java/achates/evidence/Weave.java` compiled against `$lib` (the
classes of `achates.evidence.Weave` only), put ahead of the install. Each run is seconds.

**M12-S4 (reviewer, 2026-11-12; the operator's word of 2026-11-11 for the reviewer's comparisons, pins, judges and power checks).** `--deep` check 6 failed on `main` with three `SITES DIFFER` lines: `step4/tools/Sweep4.java` counted the `System.arraycopy` of `spec.UnsupArraycopyDead`'s three methods (M6-F5 part 3, `934da4d05`: `return` followed by the call) as token sites, and no weave can probe them: `Weave` writes with COMPUTE_FRAMES, and ASM replaces code no path reaches by `nop ... athrow`. `Sweep4.dead` now finds, per method of the unwoven class, the token sites at instructions that ASM's `Analyzer` gives no frame; the branch must add one `Probe.open` for each *reached* site, and a dead site is left out of that count only where both outputs lack it: each weave's output must hold exactly the reached token calls (`DEAD SITES DIFFER` otherwise). A method the analyzer cannot read has no dead site (every site counted as before). The summary line names the dead sites (3).
