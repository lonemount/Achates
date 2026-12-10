# Reviewer set: M6-T2h (`achates scan`'s units take the index's classes)

Request: `docs/reviews/M6-T2h.md`. Text: `plan/M6-tasks.md`, M6-T2h and KU3's "One reading" (and CP4's "a module descriptor (which
declares no class, at whatever path: 2.6)"; the held row "a link that loops stops the run", for a scan the unit); `docs/ir-spec.md`
2.6 ("`module-info.class` declares a module and no class"); `docs/promise/assumptions.md` section 1, "Analysed classes";
`docs/scan.md` section 2 as the branch has it.

## The property

Each unit of a scan is cut from the class path as `docs/scan.md` section 2 says. A plain directory and the jars make one unit, and a
build directory is cut at the roots of its classes. The root of a class is its file's path minus the path of the name the class
declares, so a module descriptor, which declares no class, roots nothing. A unit's classes are the index's over its search path
(`ClassPath.of(<search path>).classes()`). Its entry gets the outcome that `achates extract --closure` and `achates check` give over that
search path: the same verdict, reasons and `closed_world` leaf constraints, or no verdict where extract stops. When the index stops on a
unit's search path, that unit alone stops: the other units are scanned, and the command exits 2 with its report.

## Files

| File | What it is |
|---|---|
| `run.sh` | Compiles `tools/Units2h.java` against the install's jars and runs it (one JVM). It requires 48 `ok` lines: 24 scenarios, two modes each. `--against <Scanner.java>` compiles that file ahead of the install and reports its lines. About 3 CPU s alone. |
| `tools/Units2h.java` | The judge, in package `achates.cli`. It builds each scenario's class path with ASM and asks a `URLClassLoader` over the class path as given whether the subclass of `p.Base` loads (the oracle). It then runs the CLI's `extract --closure` + `check` over each expected unit's search path and `scan --entry`/`scan --all` over the class path, all in process. The expected units are written by hand per scenario from the text. |
| `reads` | `cli`: the set reads only the install and its own directory. |

There is no marked fixture. Every class path is written at run time under a scratch directory. U1-U3 set a directory to mode 000
for the scenario's run and restore it after; a user who still reads such a directory (root) cannot build them, and their lines say
so ("not built") and pass. A report's unit name must name the expected unit: the same text, or the same directory by its real path
(S1).

## Scenarios

The entry is `p.Use#get(Lp/Base;)I` (`return b.n;` on a non-final `p.Base` with an instance field). It is rejected (`UNSUPPORTED_TYPE`)
when an analysed class extends `p.Base`. Otherwise it is accepted with `p.Base` as a leaf constraint.

| Id | Class path | The text's units |
|---|---|---|
| C0 | `a` (Base, Use), `b` (Sub) | one plain unit `a:b` (control) |
| D1 | `a` (Base, Use, `META-INF/versions/9/module-info.class`, a genuine descriptor), `b` (Sub) | one plain unit `a:b` |
| D2 | `a` (Base, Use, `m/module-info.class`, genuine), `lib.jar` (Sub) | one plain unit `a:lib.jar` |
| D3 | `lib.jar` (Sub), `a` (Base, Use, `META-INF/versions/11/module-info.class`, genuine) | one plain unit `lib.jar:a` |
| D4 | `a` (Base, Use, `module-info.class` at the top, genuine), `b` (Sub) | one plain unit (control) |
| P1-P3 | the request's three plants: `p/module-info` in a directory and in a jar, `META-INF/x/Sub` in a jar | one unit |
| P4 | a jar with no `Multi-Release` manifest holding `META-INF/versions/21/p/Sub` (that name) | one unit |
| P5 | `p/module-info` with `ACC_MODULE` at 52.0 (a class: JVMS 4.1) | one unit |
| P6 | `a` (Base, Use), `b.jar` (`META-INF/x/Sub`) | one plain unit |
| P7 | `p/module-info` with `ACC_MODULE` at 53.0 (no class; HotSpot refuses it; accepted) | one unit |
| P8 | a directory class `p\Sub` | one unit |
| L1 | `a` (Base, Use) with `a/q` a link to a directory holding `q/Sub` | one unit; the link is followed |
| L2 | build directory: `good` (Base, Use), `bad` (Base, Use, `p/loop` → `p`) | `good` scanned; `bad` stopped by the index |
| L3 | `a` (Base, Use), `b` (Sub, `loop` → `b`) | the plain unit `a:b`, stopped by the index |
| N1 | build directory with nested roots `x` (Base, Use) and `x/y` (`q/Sub`) | `x` no verdict (extract over `x` stops on `y.q.Sub`), `x/y` |
| R1 | `a` (Base, Use under `a/classes`), `b` (Sub) | build unit `a/classes` and plain unit `b` (by design) |
| R2 | `a` (Base, Use, `x/Bad.class` an unreadable header), `b` (Sub) | plain unit `a:b`, no verdict (CF3) |
| K1 | `--compiler kotlinc`: `a` (Base, Use, `META-INF/x/Sub`) | unit `a`, which searches the pinned library too |
| U1 | build directory: `good` (Base, Use), `bad` (Base, Use, `p/locked` a directory of mode 000) | `good` scanned; `bad` stopped by the index (round 2) |
| U2 | `a` (Base, Use), `b` (Sub, `q` a directory of mode 000) | the plain unit `a:b`, stopped by the index, with its report (round 2) |
| U3 | build directory: `good`, `bad` (Base, Use, `p/ext` a link to a directory of mode 000 outside the class path) | `good` scanned; `bad` stopped by the index (round 2) |
| S1 | `s/link/..`, where `s/link` → `real/build/r1` (Base, Use, Sub), and a directory `s/r1` (Base, Use) beside the link | build unit `s/link/../r1`, the directory `real/build/r1`: rejected (round 2) |

## Findings (round 1)

- **F1 (D1, D2, D3).** A genuine module descriptor below a directory's top makes discovery root a unit there. The directory then counts
  as a build directory and leaves the plain unit. The scan accepts `p.Use#get(Lp/Base;)I` in unit `a` with `p.Base` as a leaf (exit 0,
  no failure, an empty cross-check). Over the class path given, extract and check reject it with `UNSUPPORTED_TYPE`, and the JVM loads
  `p.Sub extends p.Base` from `b`. On `main` the scan rejects it, as extract does: `main` skipped `module-info.class` by name in
  discovery. This is the false acceptance that M6-T2h exists to close, now reached through the unit cut. Repair direction:
  discovery takes no root from a module descriptor, by the index's own test (major ≥ 53, `ACC_MODULE`).
- **F2 (L2, L3).** Discovery now walks with `FOLLOW_LINKS`, so a link loop throws `UncheckedIOException(FileSystemLoopException)` out of
  `Scanner.units`. The whole command then fails with a stack trace and exit 1 (the usage-error code), and writes no report. The text
  says the index's stop ends that unit only (L2: `good` must be scanned). The index itself does stop there: extract over `bad` or `a:b`
  fails. On `main` there was no crash, because discovery did not follow links.

Power: with `main`'s `Scanner.java` (`--against`), 18 lines fail: P1, P3, P4, P5, P6 and L1 (the false leaves the branch repairs), L2
and L3 (no stop), and N1 (a verdict where extract stops), each in both modes. A scratch repair of F1 and F2 (descriptors root nothing;
the discovery walk skips a loop and leaves the stop to the index) passes all 40.

## Findings (round 2)

Round 1's F1 and F2 are repaired: D1-D3, L2 and L3 pass on the branch.

- **F3 (U1, U2, U3).** A directory that discovery cannot read ends the whole scan. The repair of F2 continues past a link loop
  only; `visitFileFailed` rethrows every other `IOException`, so `achates scan` prints `achates scan:
  java.nio.file.AccessDeniedException: <dir>`, exits 2 and writes no report. In U1 and U3 the healthy root `good` gets no verdict.
  The index stops on that directory (extract over `bad` fails, exit 1), and the text stops only that unit: scan.md 2, "a class path
  that the index stops on stops the unit", "Other units continue"; scan.md 6, exit 2 when "the report is written". U3 reaches
  the stop through a link that `main` did not follow. Repair: discovery continues past a directory it cannot read, as it does past a
  loop, and keeps it in its unit, as it keeps an unreadable class-file header (the deepest discovered root that holds it, or the
  element). That unit's index then stops on it, the other units are scanned, and the command exits 2 with its report.
- **F4 (S1).** A build root is folded lexically across a link. Discovery takes `f.toAbsolutePath().normalize()`, and
  `normalize()` turns `s/link/../r1` into `s/r1`. That is another directory when `s/link` is a symbolic link. The unit then
  searches `s/r1`, which is not on the class path, and the branch takes that directory's classes from the index. `achates scan
  --classpath s/link/..` exits 0, with one unit `s/r1` of 2 classes, `ACCEPTED`, and leaf classes `[p.Base]`. Extract + check over the
  root, `s/link/../r1` (the directory `real/build/r1`, where `p.Sub extends p.Base`), give `REJECTED` (`UNSUPPORTED_TYPE`). On
  `main` the unit had discovery's inventory, which named `p.Sub`. Its search of `s/r1` failed, so the scan gave no verdict (exit 2).
  Repair: a root is the class file's path as walked minus the path of the declared name, with no lexical folding of `..`. Compare
  the plain-directory test and name the unit in the same form, so that the unit searches, and its name names, the directory that
  holds the class files.

Power (round 2): with `main`'s `Scanner.java` (`--against`), 26 lines fail: round 1's 18, U1 and U2 (a stack trace, exit 1), U3 (a
verdict where extract over `bad` stops) and S1 (no verdict), each in both modes. On the branch, 40 of 48 pass: U1, U2, U3 and S1 fail
in both modes. A scratch repair of F3 and F4 passes all 48.
