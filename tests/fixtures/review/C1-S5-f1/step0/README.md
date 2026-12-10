# C1-S5-f1, step 0 — the manifest as an oracle (reviewer, 2026-10-18; rounds 1 and 2)

Probes of the form of C1-S5-f1's item 9 (decision "C1-S5, second pass", item 1 (a); round 2's sentence in decision "C1-S5, step 0's
round 1", item 1), run before any builder on branch `C1-S5`. Not a gate set: there is no `run.sh` here, and nothing in this directory
carries the `// achates-fixture` marker. The verdicts are in `docs/reviews/C1-S5-f1.md`: **round 1 rejected, F1** (the dumps hold 15
generated-program parts, `gen/<compiler>/s1/c000N`, outside the premise, and the form did not say whether it reads them); **round 2
approved, no finding** (a part is read only when the run's snapshot holds its IR and manifest goldens and the control's two files
equal them byte for byte).

**The property (round 2).** For a `java-patch` entry whose suites all pass with `changed` above 0, a part is read only when the
snapshot holds `tests/fixtures/expected/ir/<part>.ir.json` and `tests/fixtures/expected/manifest/<part>.manifest.json` and the
control's two files equal them byte for byte; a read part whose IR document is byte-equal in the control's and the mutant's dumps
and whose manifest is in both and differs makes the entry `caught`, detection `manifest`; no other row moves.

| File | What |
|---|---|
| `dump.sh <repo> <built> <out> <cache> [--plant <class dir>] [--generated N] <fixtures...>` | `fixtures dump` as `RunCatalog.dump` runs it, with the install or with a planted checker class ahead of the install's jars |
| `oracle.py <control dump> <mutant dump> [<manifest goldens>]` | round 1: reads two dumps as the first form would (`partOf`), classifies every part, prints the catches and the first part named |
| `oracle.py <control dump> <mutant dump> --snapshot <tree>` | round 2: the same, then the sentence's reading with the goldens from `<tree>/tests/fixtures/expected/{ir,manifest}` alone; every part not read with its reason; the verdict, the first part and the count |
| `patch3.sh <scratch>` | round 2, question 3: six shapes of patch text under `git apply -p1 --whitespace=nowarn` in a tree shaped like the plant's (a header on the source with `---`/`+++` on another file; no header; `..`; a headerless second section; `--- /dev/null`; a read-only target) |
| `records/dumps.txt` | round 1: the parts of a default dump (15 `gen/` parts); two dumps on other paths byte-equal; the control equal to the goldens |
| `records/oracle-{ec,ex}-fixtures.txt`, `records/oracle-{ec,ex}-generated.txt`, `records/manifest-diffs.txt` | round 1: the two survivors' plants on 18 fixtures (12 and 9 catches) and with the harness's defaults on one fixture (all 15 `gen/` manifests move); what each plant changed |
| `records/oracle2-fixtures.txt` | round 2 on round 1's dumps: 27 of 27 parts read, none under `gen/`; caught 12 (first `ecj/java/ownership/OwnStaticArrayRead`) and 9 (first `ecj/java/ownership/OwnExternalArraycopyAlias`); the control against itself `not applicable` |
| `records/oracle2-generated.txt` | round 2 with the harness's defaults on one fixture: the 15 `gen/` parts not read (no goldens); the first plant caught by `ecj/java/spec/StaticTableRead`, the second `survived` on that dump |
| `records/oracle2-planted.txt` | a copy of the golden trees with six plants (a golden removed; a newline appended; CRLF; the same JSON in other bytes; a golden pair with no part; a directory at a golden's path): each part unread with its reason, 12 catches fall to 7, the first part unchanged |
| `records/oracle2-swapped.txt` | each survivor's dump as the other's control: the parts whose control manifest is not the golden's are not read; the other plant's parts are read and caught |
| `records/oracle2-subset2.txt` | a second subset (two assembler listings, a nested five-component name, a stem that is a prefix of another under three compilers): 14 parts dumped under the goldens' names, all read; each plant moves its two parts and no other |
| `records/patch3.txt` | git's answer to each shape: the `---`/`+++` names decide the target, `..` is an invalid path, a target outside the tree fails the whole apply; nothing changes a byte outside the tree |
| `records/trees2.txt` | the golden trees' shape (1,884 and 1,884; depth 4 and 5; no dotted name; no part that is a directory of another; 52 prefix pairs); round 1's control dumped again with a fresh cache, byte-equal; the snapshot's and the plant's code points |

**To run again** (the installed CLI; a few seconds a dump): build the fixtures once with `bin/achates fixtures build --out <built>
<fixtures...>`; make a plant by applying `mutation/patches/<id>.patch` to a copy of `frontend/own/.../OwnChecker.java` (`git apply -p6
--directory=<copy>/src`) and compiling it with `javac -cp 'frontend/cli/build/install/achates/lib/*' -d <classes>`; then `dump.sh`
once with the install and once with `--plant <classes>`, and `oracle.py` on the two, with `--snapshot <repo root>` for round 2's
reading (or a copy of the goldens with plants, as `records/oracle2-planted.txt` lists them). `--generated 0` writes the fixture parts
and exits 1 (the generator refuses a count of 0); the harness never passes it. `patch3.sh` needs only git and an absolute or relative
scratch path under `build/`.
