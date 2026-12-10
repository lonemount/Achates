status: approved (round 1)

# C2-T4a — an empty class-path element: review

Request (the operator, 2026-11-17): the change is `git diff cbf4ba7c2 C2-T4a` (branch head `e9df5e066`, merged with `main` at `6e17a9c1a`, `Merge C2-T1c`; the change's own part is `git diff main C2-T4a`, ten files: `frontend/cli/src/main/java/achates/cli/{ClassPathOption,ExtractCommand,ScanCommand,JvmRunCommand,CounterexampleCommand}.java`, `ClassPathOptionTest.java`, `docs/scan.md`, `docs/testing.md`, `docs/notes/c2-t4a.md`, `STATUS.md`). Task: `plan/C2-tasks.md`, "C2-T4a". Its merge gate (ops/merge, 2026-11-16 19:48) failed in one step, `review fixtures: M6-T2a`, at the round-3 pin `cli empty element: exit 0, a document written`. Untrusted paths, so the narrow review: one question decides.

## Round 1 (reviewer, 2026-11-17)

**The property.** An empty element of a class-path option (`extract --classpath`, `scan --classpath`, `jvm-run --classpath`, `counterexample --class-path`; first, middle, last, `::`, an empty value) is a usage refusal: exit 2, one line naming the element's 1-based position, no product; never a silent drop and never the working directory (the tool's class set would then differ from the JVM's). A class path without an empty element is parsed as before, in order.

**The question.** Can the change make a real failure pass, vanish or read as something else, or make a result be recorded or stored wrong (a step of the gate or of `make deep` that it makes fail on a real host counts)? **No.** The one step it made fail is my set's pin of the old reading, and the new refusal is the right thing for that set to record (below). No finding blocks.

### The red step: `review/M6-T2a`, repaired in this commit

The pin recorded round 3's observation N22 (`docs/reviews/M6-T2a.md`): the JVM's application loader reads the working directory for an empty element, the CLI's parse dropped the one after the unit, and "the text should say that the CLI drops (or, cleaner, stops on) an empty element". `expected/reading.md`'s row said the same: "or the parse should stop". C2-T4a builds that second route, so the refusal is what the set should record: the tool's class set can no longer differ from the JVM's by an element the user wrote, in either direction.

What changed in the set (nothing it judged is loosened; the probe judges more):
- `tools/Forms3a.java`: the `cli` probe now prints, for each run, the exit, the number of lines printed on both streams, the last line, and whether the document exists afterwards. It keeps the old run (`extract --classpath '<unit>::'`) and adds three: `extract` with the element in the middle (`'<unit>::<std>'`, the JVM's `form empty-element`) and before the unit (`':<unit>'`), and `jvm-run` with it in the middle (the harness's reader). A parse that drops or reads the element again prints `exit 0` and differs from the pin.
- `expected/forms.txt`: the one old line is replaced by the four refusals (`exit 2, 1 line: achates extract: --classpath has an empty class-path element at position 2 (positions are 1-based); a document written: false`, positions 2, 2, 1, 2).
- `run.sh`: a named check beside the pin (four refusal lines of that form, or `FAIL an empty class-path element is no longer refused ...`), and the cost sentence.
- `README.md`, `expected/reading.md`, `tools/Who3a.java`: the sentences that stated the old reading ("the CLI drops it") now state both: what round 3 saw and what holds since C2-T4a.

Proof on the branch, in the foreground: `bash tests/fixtures/review/M6-T2a/run.sh .` exit 0, `M6-T2a review probes: ok (... 49 forms)` (wall 22.9 s, user 34.8 s, the host's 1-minute load 11); `run.sh --deep .` exit 0 with the same line (`--deep` adds nothing in this set). Before the pin was rewritten the run's only difference from the pins was the `cli` lines.

### The search (step 2): every set under `tests/fixtures/review`

By behaviour, over every text file of the 199 sets (`run.sh`, `tools/`, `expected/`, `README.md`, step directories): 622 lines that name a class path, 253 arguments of a `--classpath`/`--class-path` option, plus the Python and Java call sites where the argument is built in code (`'--classpath=' + ':'.join(...)`, `joined(cp)`, `unit + File.pathSeparator + ...`), plus every sentence about an empty element, a dropped element, `Path.of("")` or a leading or trailing separator.

- **An empty element is built or pinned in one set only: `M6-T2a`** (`tools/Forms3a.java`, `expected/forms.txt`, `README.md`, `expected/reading.md`, `tools/Who3a.java`); repaired above. No other owner's set is affected, so there is nothing to hand on.
- Arguments made from variables, each read at its definition: `M6-T1e`, `M6-G5`, `M6-T4c`, `M6-F6`, `M6-F6b`, `M6-T1c`, `M6-T1d`, `M6-T2c`, `M6-T2f`, `M6-T3a`, `M6-T3b`, `M6-T5`, `M6-T6`, `M6-P1-f1`, `M5-T2a`, `M12-T7l`, `M6-T4e` (`<dir>` or `<dir>:<the install's kotlin-stdlib jar>`, a jar every built install has; these sets' steps were ok in the merge gate on this tree); `M6-T2g` (`':'.join` of one to three planted paths), `M6-T2h` (`joined` of nonempty `Path` lists), `M6-T2a`'s other calls (`<unit>:<jar>`), `M5-F4`, `M5-T1d`, `M12-T2d`, `M12-T3`, `M12-T10b`, `M6-T1a`, `M6-G3` (fixed directories). None can pass an empty element.
- `M5-mutdeep-f2`'s `--class-path <private>:` lines, and the "empty class path `D/cp`" of `M5-F3b-f2` and `M3-T18`, are the JDK launcher's option and an empty directory, not one of the four options.
- No set pins the four commands' option or command descriptions, and no mutation patch or set names the five changed sources (`M3-T1c` names `ExtractCommand` in a comment). `M6-T6-act`'s reader of `docs/testing.md` reads the differential's sentences only.

Sets run on the branch (each `run.sh .`, foreground, lane L):

| Set | Why | Result line |
|---|---|---|
| `M6-T2a` | the red step; the only empty-element probe | exit 0, `M6-T2a review probes: ok (...; 49 forms)`; `--deep` the same |
| `M6-G3` | cancelled by the merge gate's stop; runs `extract` and `scan` as processes | exit 0, `M6-G3 review: 0 failure(s)` (wall 24.1 s) |
| `M6-S1-f4` | cancelled by the merge gate's stop | exit 0, `M6-S1-f4 review fixtures: all ok` (wall 37.5 s) |

Every other set's step ran and was ok in the merge gate of 2026-11-16 19:48 on this tree's product code. `proofs`, the third cancelled step, reads nothing the change touches (no Lean, no emitter).

### What I tried that did not break it

Through `bin/achates` of the branch's install, on a real class directory (`p.A#f(I)I`), each with exit, bytes of standard output, lines of standard error and the product:
- `extract`: `--classpath ''` and `--classpath=` (position 1), `<dir>::` in a working directory that holds `p/A.class` (position 2; the working directory is not read), a repeated option whose second value is `:<dir>` (position 2: positions count across the repeated values). Each exit 2, one line, nothing on standard output, no document.
- `scan`: `<dir>::<dir>` with `--json` and `--report` naming existing files (exit 2, position 2; neither file is written or changed) and `:<dir>` (position 1, no file made).
- `counterexample`: `<dir>:` (position 2) and `::` (position 1): exit 2, one line `achates counterexample: --class-path has ...`.
- `jvm-run`: `''` (position 1) and `<dir>:` (position 2): exit 2, one line, nothing on standard output.
- Valid class paths are as before: `extract` over `<empty dir>:<dir>` and over the same two as a repeated option write byte-identical documents; `scan` and `jvm-run` on `<dir>` exit 0.
- The census is complete: `frontend/*/src/main` has no other `@Option` named for a class path and no other split of a user's class-path string (the two remaining `split = ","` options are `--ops` and `--writes`; `WorkerMain` and `deepverdict`'s `Select` split strings the tool built from `Path` lists). No script, demo or Make target passes one of the four options a string that can hold an empty element.
- Exit 2 reads as nothing else to a caller: no script or command starts one of the four as a process and branches on exit 2; `scan`'s exit 2 already included "the report cannot be written", so it never promised a report.
- Read, not run (an argument cannot carry a NUL): `InvalidPathException` is an `IllegalArgumentException`, so a nonempty element that `Path.of` refuses is also a one-line exit 2, not a stack trace.

### Observations (non-blocking)

- **O1. `docs/ir-spec.md` 2.6 still states the old reading** (line 151, "The class-path index"): "The CLI drops an empty element of `--classpath`; every JVM run of the tool's own receives that parsed list. A program run by hand with the raw string can search the working directory for an empty element and therefore has a different class path." The tool is now stricter than the sentence, so nothing unsound follows; the sentence is false as a description. The file is outside this task's paths (a trusted builder's or the architect's). **Repair**, word for word, for those two sentences: "The CLI refuses an empty element of a class-path option (exit 2, naming its 1-based position; `docs/testing.md` section 3), so the parsed list holds none; every JVM run of the tool's own receives that parsed list. A program run by hand on a class path with an empty element can search the working directory for it; that class path was never given to Achates." Checked: 2.6 (b)'s "a class path of the program's JVM that was not given to Achates, including a raw empty element" stays true beside it; `M6-T2a`'s `tools/text4a.py` passes on the spec with the two sentences replaced (four `ok` lines, exit 0); no set, script or promise file quotes the old sentences. `expected/reading.md`'s row points here.
- **O2. The note's impact sentence is wrong.** `docs/notes/c2-t4a.md`, "Tests and impact": "It printed no line: no set constructs an empty element." The grep is by shell spelling over `run.sh` and `tools/**`; `M6-T2a/tools/Forms3a.java` built the element in Java (`unit + File.pathSeparator + File.pathSeparator`) and pinned the old result, which is what the merge gate found. **Repair:** replace the sentence with "It printed no line, but the grep is by shell spelling: `review/M6-T2a` built an empty element in Java (`tools/Forms3a.java`) and pinned the dropped element; the merge gate of 2026-11-16 found it, and the reviewer re-pinned it (`docs/reviews/C2-T4a.md`)."
- **O3. The separator.** `extract`, `scan` and `counterexample` split at `:` before and at `File.pathSeparator` now, while their descriptions still say `:`. The same on Linux, the only platform the tool runs on.
- **O4. Order of refusals.** `scan` answers a wrong `--all`/`--entry` (exit 1) and `extract` `--unstructured` before the class path; `jvm-run` `--timeout` first. One refusal per run either way.
- **O5. The JUnit dispatch test** (`everyClassPathOptionExitsTwoWithoutAStackTrace`) checks exit, position, standard output and no trace, not the absence of the product file; `review/M6-T2a` now pins `a document written: false` for `extract` through `bin/achates`, and the `scan` products were probed by hand above.
