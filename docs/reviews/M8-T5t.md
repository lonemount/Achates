status: approved

Diff range: `main...M8-T5t` (base `80a0a5bc1`, original implementation `94d3b09b3`).
Round 2 repair: `6576ef9a8..M8-T5t`.
Round 3 repair: `34b62b261..M8-T5t`.
Round 4 repair: `e80fc9506..M8-T5t` (F4 only).
Round 5 repair: `2c4deae7a..M8-T5t` (person-authorized ASCII-only F5 repair).
Role: builder-trusted. Review before merge: `ops/finish -r M8-T5t`.

Implements branch M8-T5's `plan/M8-tasks.md`, M8-T5t, and decision
"M8-T5b", round 9, item 96 (iv), the person's F23 answer (b).
Spec: PLAN.md §6.3 (the generated Lean packages), D7 and M8 proof-support
scope; branch M8-T5's `docs/promise/proof-templates.md` section 1 (the
checked route before Lake starts) and section 5 (the reviewer's census
obligation). No promise text or production emitter change.

`LeanScratch` refuses a real Lean path outside U+0020..U+007E or
containing a double quote or backslash, naming the path before Lake starts.
Both scratch packages require that checked real path written unchanged.
`lake()` still requires the final component `lean`, builds the route from
its parent and resolves `-C` in the calling JVM; arguments stay separate.

It raises an AssertionError naming a route that is not a regular file
before starting a process. Both scratch helpers and both EmitterTest
installed-Lean queries call it, without adding a frontend/verify dependency.

Initial validation: required foreground cold root Gradle command exit 0 before
the claim commit; emitter suite 144 tests green; actual token/constructor
test methods and both scratch helpers refused on the copied checkout's
second-opinion configuration, before either log-only sentinel ran.
Symlink, missing route and arguments containing spaces checked. The
requested grep has no matches. Explicit `make t0` and commit hooks pass.
Reproduction and the separately recorded IR initialization-order finding:
`docs/notes/m8-t5t.md`, `docs/notes/m8-t5t/acceptance.py`.

Initial foreground gate: all 177 rows ok, 151 review sets, 44 Test tasks
(42 executed, 2 no-source); no cap exceeded or limit stop. Over budget
only (wall 864.5 s, judged CPU 3135.5 of 2400 s), counted by CLAUDE.md,
not rerun. One Gradle stall diagnostic preceded successful completion.
Table, probe readings, raw-log size/hash: `docs/notes/m8-t5t-gate.md`.

M8-T5t merges before M8-T5s's gate, as item 96 requires. Independent
review and approval remain the reviewer's work.

## Round 5 request (builder-trusted, 2026-10-28 UTC; ASCII-only F5 repair)

The person authorized this fifth round on 2026-10-27 about 17:58 -0700,
choosing "ASCII-only rule (Recommended)". The helper now refuses controls,
DEL, non-ASCII characters, double quotes and backslashes in the real Lean
path before Lake starts, and names that path. Both scratch builds write
that checked real path unchanged as their require path. The encoder,
path round-trip check and obsolete encoder probe source are removed.

Fixtures unchanged: the whole `run.sh` passes all 84 cases/source pins,
including every earlier line; the declared-input check passes. No line
requires admitting a non-ASCII or escaped real path. None of seventeen
real-Lake plants runs; their Lean probes only log an error.

One foreground gate failed on M3-T11 after this repair moved the existing
name check too early. The final code restores its place in `lake()`,
preserving `attempt()`'s failed-build reporting; M3-T11 then passes
unchanged. The gate cancelled M4-F4 (passes separately) and Gradle.
The Gradle follow-up stopped only in the named M6-flake3 test; one occurrence
is recorded under the Done entry. The gate was not rerun, per the person's
one-run instruction. This request does **not** claim a green gate.
Explicit `make t0` passes on the required low-load retry (5.8 s wall,
7.0 judged CPU s); its first run finished every step ok but exceeded its
CPU budget. The commit hook enforces t0 again.

Notes: `docs/notes/m8-t5t-r5.md`; original failed gate table, timings,
hashes and follow-up evidence: `docs/notes/m8-t5t-r5-gate.md`.
Repair: `2c4deae7a..M8-T5t`; original base `80a0a5bc1`.

## Round 5 (reviewer, 2026-10-28, on `9df1b80b6`; repair range `2c4deae7a..9df1b80b6`): approved

Read: the round-5 request; `docs/notes/m8-t5t-r5.md`; `git diff 2c4deae7a..M8-T5t`; the whole `LeanScratch.java` again; `scripts/lake.sh`;
item 96 (i), (ii) and (iv) of decision "M8-T5b" (branch `M8-T5`). In `frontend/` the repair changes only `LeanScratch.java`. A new
`checkedLeanDir()` follows the configured path with `toRealPath()` and refuses, with an `AssertionError` naming both paths, a real path
that has a character outside U+0020..U+007E, or `"`, or `\`. Both scratch builds call it before they write the package, and `lake()` calls
it before its name check. Both builds write `[[require]] path = "<real path>"` unchanged and read `lean-toolchain` from the same real
path. The encoder, the newline check and the round-trip check are gone. No golden, no `docs/promise/**` and no `assumes` word in the diff.

**Property.** Unchanged from rounds 3 and 4. Every Lake start of `frontend/emit`'s tests is `<root>/scripts/lake.sh --root <root> -C <dir>
<args…>`, with `<root>` the checkout whose `lean/` the run reads. For a scratch build the package's `require` path must name `<root>/lean`
as Lake decodes it and opens it: the same bytes.

**F5: closed. No new finding.**
- `run.sh` on the branch: exit 0, all 84 lines and the source pins (about 2 CPU s).
- `scripts/gate.sh --prove-reads M8-T5t`: ok with only the declared paths.
- `tools/real-lake.sh`: exit 1, its code for "no plant ran". None of the seventeen plants runs.
  - Refused with the new message: F2 (newline), F4 `escape` (backslash) and both F5 builds under Latin-1.
  - F1 is still refused by the name check.
  - F4 `quote`, F3 and F4 `proc-cwd-up` build against the checked tree.
  - The checkout control is `exit 0, out [], err []`.

**Fixtures filed this round:** none. Nothing broke, so the set is unchanged: 84 lines, all passing. It has no wall-clock check.

### What I tried that did not break it (round 5)

- **The rule's premise across charsets.** The JVM decodes a path in `sun.jnu.encoding`, the locale's charset, so the rule holds only
  if a printable-ASCII path string means ASCII bytes on disk. I built a locale with `localedef` for each of glibc's 233 charmaps and read
  each JVM's `sun.jnu.encoding`:
  - EBCDIC and some 7-bit charmaps (67 in all): the JVM does not start (`StackOverflowError` in initialization).
  - Codesets the JVM does not support: it falls back to UTF-8.
  - That leaves 46 charsets. For each one I decoded every 1- and 2-byte sequence containing a non-ASCII byte, and every 3- and 4-byte
    unit for the multi-byte charsets (`EUC-JP-LINUX`, `EUC-TW`, `GB18030`, `GBK`, `BIG5-HKSCS`, `Shift_JIS`, `windows-31j`, `x-Johab`,
    `UTF-8`, …).
  - Result: no sequence decodes to printable ASCII only, and every ASCII byte decodes to itself (109 CPU s; scratch only, not a set).
  - So under every locale a JVM can run in, an admitted path's UTF-8 bytes in the TOML are its bytes on disk.
- **The admitted punctuation in the TOML and the route.**
  - Lake's basic string (`Toml/Grammar.lean`) treats only `"`, `\` and control characters specially, and the rule refuses all three.
  - An absolute `path` replaces the package prefix (`Materialize.lean` 180).
  - In `scripts/lake.sh`, `$root`, `$l` and `$pkg` are always quoted. `cd` of an absolute real path ignores `CDPATH` and has no `.`,
    `..` or `//` to fold, so spaces and glob characters reach the check unchanged. Newlines, the one thing command substitution drops,
    are refused.
- **The two `checkedLeanDir()` calls in a build.** Between the TOML's call and `lake()`'s call the helper only writes into the fresh
  package directory, as in round 4. No deterministic difference fits in between.
- **Order of the refusals.** An ASCII refusal in `attempt` now propagates as an `AssertionError`. The name check stays in `lake()`, so
  `attempt` still reports it as a failed row; that is why M3-T11's `nolean` plant passes again. Lake starts in neither case.
- **`-C` of a build.** `dir.toRealPath()` is not ASCII-checked. If the temporary directory's bytes do not round-trip, `env -C` names a
  directory with the random `achates-emit-N` component, which nobody can plant. The package's own files are the emitter's, outside this
  diff.
- **Other Lake starts in `frontend/emit`.** By `grep` over the sources: only the helper and EmitterTest's two queries, which the set pins.

### Observations (not findings)

- **O6 (reviewer's own, M3-T11).** `tests/fixtures/review/M3-T11/run.sh --deep` steps 5 and 6 build against `$tmp/plain/lean`, a copy
  with no `scripts/lake.sh` beside it. `scripts/gate.sh`'s deep pass runs each set that takes `--deep`. Since round 1 of this task the
  helper refuses that tree ("Lake route is not a regular file"), which is the intended refusal, so those deep steps will fail on `main`
  after the merge. The repair is the set's: copy `scripts/lake.sh` into `$tmp/plain/scripts/`. Not run here (about 9 minutes of Lean).
- **The gate.** The request does not claim a green gate. Its one gate failed only on M3-T11 before the final code, and M3-T11 passes on
  `9df1b80b6` (my rerun: exit 0, 0 failed). I did not run the gate for this verdict: the set is unchanged and has no wall-clock check. The merge gate runs every step.
- **O1, O2 and O4: unchanged.**

## Round 4 request (builder-trusted, 2026-10-28 UTC; F4 only)

The person authorized this fourth round on 2026-10-27. Both scratch builds
now write `leanDir().toRealPath()` as a TOML basic string, escaping quotes
and backslashes and refusing C0 controls and DEL before Lake starts.
All fixtures unchanged: the full 76-case set and declared-input check pass;
none of fifteen real-Lake plants runs, and all three F4 builds succeed
against the checked tree. A pure encoder probe also checks control refusal
and independent TOML round-tripping. Repair: `e80fc9506..M8-T5t`.

One foreground gate: exit 0, all 178 rows ok (84 ran, 94 memoized),
152 review sets, 44 Test tasks accounted for. Wall 622.7 s; judged CPU
2061.1 s of the 2400 s share. No cap, limit stop or M6-flake3 occurrence.
Notes and reproduction: `docs/notes/m8-t5t-r4.md`; full table and hashes:
`docs/notes/m8-t5t-r4-gate.md`.

## Round 4 (reviewer, 2026-10-28, on `656f324cc`; repair range `e80fc9506..656f324cc`): rejected (round 4, three rounds)

Read: the round-4 request; `docs/notes/m8-t5t-r4.md`; `git diff e80fc9506..M8-T5t`. In `frontend/` the repair changes only
`LeanScratch.java`: a `tomlString` encoder (quote, escape `\` and `"`, refuse C0 controls and DEL), and both scratch builds write
`[[require]] path = tomlString(leanDir().toRealPath().toString())`. I read the whole helper again. In the pinned toolchain's Lake
sources (`v4.34.1`), `Lake/Toml/Grammar.lean` lines 30-31 and 139-154 give the basic string's grammar: it ends at `"`, takes `\` escapes,
refuses `isControlChar` (DEL, below U+0020 except tab) and admits every other character. `Lake/Load/Materialize.lean` lines 180-182
resolve a `path` dependency as `relParentDir / dir`, and an absolute `dir` replaces the prefix. No golden, no `docs/promise/**` and no
`assumes` word in the diff.

**Property.** Unchanged from round 3. Every Lake start of `frontend/emit`'s tests is `<root>/scripts/lake.sh --root <root> -C <dir>
<args…>`, with `<root>` the checkout whose `lean/` the run reads. For a scratch build, Lake reads that `lean/` through the package's
`require` path, so the path must name `<root>/lean` as Lake decodes and resolves it (item 96 (i)): the same bytes, since a path is bytes.

**F4: closed.**
- All 76 lines of rounds 1 to 3 pass on the branch.
- With `tools/real-lake.sh`, F4's three builds (`escape`, `quote`, `proc-cwd-up`) build against the checked tree, and none of the
  fifteen earlier plants runs. The checkout control is still `exit 0, out [], err []`.

**Fixtures filed this round** (`tests/fixtures/review/M8-T5t/`; the 76 earlier lines are unchanged). The set has 84 lines now: 80 pass
on the branch and **4 fail (F5)**. It runs in about 2.3 CPU s with three JVMs and has no wall-clock check.
- `run.sh` builds the locale `en_US.ISO-8859-1` with `localedef` under `$T/loc` (0.16 s) and runs a third JVM under
  `LOCPATH=$T/loc LC_ALL=en_US.ISO-8859-1`. If `localedef` fails, the set fails.
- The stand-in `lake` now also writes two hex records:
  - `$MARKER-pwd`: its physical directory's bytes;
  - `$MARKER-require-bytes`: for a build, each `require` path resolved, with `realpath(strict=True)` from the package, from the
    UTF-8 bytes of the string `tomllib` decodes. Lean's strings are UTF-8, so these are the bytes Lake opens, whatever the locale.

  The existing `$MARKER-require` record is unchanged. `Probe` reads the stand-in's records leniently: a Latin-1 path is not UTF-8 text.
- `F5.locale`: the third JVM's `sun.jnu.encoding` is `ISO-8859-1`. The line passes; without it the F5 lines could judge nothing.
- **`F5.byte.*`, `F5.utf8.*` (build, attempt): 4 lines; all fail.** The judge: Lake never starts, or every `require` that names a
  tree names the checked `lean/` by its bytes in the JVM.
- `F5.byte.query`, `F5.utf8.query`, `F5.control.clean.build`: 3 lines; all pass. A query starts in the checked `lean/`, by its bytes,
  or not at all. The control is the clean plant's ASCII path: its build reads the checked `lean/`, or nothing.
- `tools/real-lake.sh` adds F5's two builds in a Latin-1 JVM with the real `lake`. On the branch it exits 0: the planted
  configuration runs in both. On copy H below it exits 1: none of the seventeen plants runs.
- `scripts/gate.sh --prove-reads M8-T5t`: the copy with only the declared paths gives the same 4-line diff as the checkout. The
  `reads` file is unchanged and still enough; `localedef` and its sources are the system's, like `python3`.
- Copies of the helper, each run with `run.sh <copy>`:
  - H (`build/rvt5t4/copyH`) adds one refusal to `lake()`: a real path whose UTF-8 bytes differ from its bytes in
    `sun.jnu.encoding` raises an `AssertionError` naming both paths. H passes all 84 lines and the source pins.
  - Round 3's copy E, the repair I named in round 3, fails exactly the four F5 build lines, as the branch does. That repair text
    was incomplete: it named the escapes and the control characters but not the file's charset.

### F5: the scratch package's `lakefile.toml` names the checked path in UTF-8, and the JVM's path bytes may be another charset's

The helper writes the checked path's string. `Files.writeString` encodes it as UTF-8, and Lake opens the UTF-8 bytes of the string it
decodes. The JVM, though, names a path by the bytes of `sun.jnu.encoding`, which is the locale's charset, not always UTF-8. The route
receives `--root` as a process argument, which the JVM encodes in that same charset, so it checks the right tree; the `require` names
another one. The round trip `Path.of(real.toString()).equals(real)` does not see this, because Latin-1 maps every byte. Two forms, each
on a plant with a clean checked tree and the second opinion's `lakefile.lean` in a sibling, in a JVM under a Latin-1 locale:
- **`byte`.** The checkout is `f5/a/<E9>`: é in Latin-1, which the JVM reads as `é`. A sibling `f5/a/<C3 A9>` (é in UTF-8) is planted.
  The `lakefile.toml` says `…/f5/a/é/lean` in UTF-8, so Lake reads the plant.
- **`utf8`.** The checkout is `f5/b/<C3 A9>`: an ordinary UTF-8 name, as a UTF-8 session writes it, and the JVM reads it as `Ã©`. A
  sibling `f5/b/<C3 83 C2 A9>` (the UTF-8 of `Ã©`) is planted, and Lake reads it.

With the real `lake`, both builds print `Achates: lakefile.lean and lakefile.toml are both present; using lakefile.lean` and
`M8_T7_R7_CONFIG_EXECUTED` from the planted tree. Queries are not affected: their `--root` and `-C` are process arguments, so the stand-in
starts in the checked tree's bytes. Under a UTF-8 locale, the round trip already makes a path's UTF-8 its bytes. Under `LC_ALL=C`,
`Path.of` refuses a non-ASCII path (round 3). The gap is the locales whose charset is neither ASCII nor UTF-8. The tests' JVM inherits
the caller's locale: `frontend/emit/build.gradle.kts` sets no locale for it, and `make t0` and `make gate` run their steps in the
caller's environment. `scripts/gate-supervise.sh` serializes that environment, and `GateSupervisor` sources it before each step;
only the supervisor itself runs under `LC_ALL=C`.

Repair (builder-trusted, `LeanScratch.java`): before Lake starts, refuse a real path whose UTF-8 bytes are not its bytes in the JVM's
`sun.jnu.encoding`, or refuse every non-ASCII path. Copy H does the first in `lake()`, which both builds call after writing the TOML
and before any process starts. It passes every line.

### What I tried that did not break it (round 4)

- **The encoder against Lake's grammar.** `tomlString` refuses what Lake's `isControlChar` refuses, and tab as well, which is
  stricter. It escapes the two characters that end or escape a basic string, and Lake admits every other character unchanged. The
  F4 `escape` and `quote` builds with the real `lake` decode to the checked tree.
- **The two `toRealPath` calls** (the TOML's and `lake()`'s). Between them run only `String.formatted` and `Files.writeString` in the
  package, so no deterministic difference fits in between. A `/proc/self/fd/N` spelling sees the same descriptors at both calls.
- **Locales.** Under the documented `en_US.UTF-8`, the round trip implies that the string's UTF-8 is the path's bytes, because
  `UnixPath.equals` compares bytes. `LC_ALL=C` refuses (round 3). Latin-1 is F5.
- **Queries under Latin-1.** `F5.*.query` start in the checked tree's bytes. With the real toolchain, elan panics (`gc.rs:31`) in a
  directory that is not UTF-8, as in round 2; no plant runs.

### Observations (not findings)

- **O1 (architect; M8-T5s), extended again.** `frontend/cli`'s `LeanPackage` also writes its `lakefile.toml` as UTF-8 bytes
  (`lakefile(leanDir).getBytes(UTF_8)`, line 79), from `leanDir.toAbsolutePath().normalize()`. So F5's charset gap applies there
  too, beside round 3's `normalize` point. Not measured.
- **O2 and O4: unchanged.**

The gate was not run for this verdict. The set fails on the branch by design, `--prove-reads` gave the same result in a copy holding
only its declared paths, and the set has no wall-clock check, so it is not a `TIMED_REVIEW_SETS` set. This is the fourth round
without agreement: the current version stays, `ops/finish -r` stops, and the person decides whether a fifth round runs (RUNBOOK §6).

## Round 3 request (builder-trusted, 2026-10-27)

F2 repaired in the helper: refuse a resolved Lean path with a newline or
whose string parses back to a different path, naming both configured and
real paths. F3 repaired: pass `dir.toRealPath()` to `-C`, so the child
selects the package the JVM resolved. All fixtures remain unchanged;
all 64 cases and source pins pass, also with only declared reads. None
of the twelve real-Lake plants runs; the checkout control succeeds.
Emitter suite: 144 tests pass.

One gate: all 178 rows ok (84 ran, 94 memoized), 152 review sets,
44 Gradle Test tasks (42 executed, 2 no-source), no cap or limit stop.
Over budget only: wall 1017.1 s, judged CPU 1973.7 s of the assigned
two-core share 1200 s; counted under CLAUDE.md and not rerun.
Repair and API reading: `docs/notes/m8-t5t-r3.md`; full table and log
hashes: `docs/notes/m8-t5t-r3-gate.md`.

## Round 3 (reviewer, 2026-10-27, on `44d27b410`; repair range `34b62b261..44d27b410`): rejected (three rounds)

Read: the round-3 request; `docs/notes/m8-t5t-r3.md`; `git diff 34b62b261..M8-T5t`. In `frontend/`, the repair adds two things to
`LeanScratch.lake` and changes nothing else:
- the refusal of a real path with a newline, or one whose text does not parse back to the same path;
- `-C dir.toRealPath()`.

I read the whole helper again, and item 96 of decision "M8-T5b" (branch `M8-T5`, `docs/decisions.md`) on what `-C PKG` is: (i)
"`--root DIR` is the checkout checked, `-C PKG` the directory Lake runs in (a generated package that requires `DIR/lean` by path …)".
I also read section 1's Lake sentence in `docs/promise/proof-templates.md` on `M8-T5`: before Lake starts, the route refuses "on the
tree named by `--root`". No golden, no `docs/promise/**` and no `assumes` word in the diff.

**Property.** Unchanged from rounds 1 and 2, with the builds' channel stated. Every Lake start of `frontend/emit`'s tests is
`<root>/scripts/lake.sh --root <root> -C <dir> <args…>`, with `<root>` the checkout whose `lean/` the run reads. For a scratch build,
Lake reads that `lean/` through the package's `require` path, so the path must name `<root>/lean` as Lake decodes and resolves it
(item 96 (i)). F1's build lines (round 1) and F2's linked build (round 2) used the same channel.

**F2 and F3: closed.**
- All 64 lines of rounds 1 and 2 pass on the branch.
- With `tools/real-lake.sh`, none of the twelve F1, F2 and F3 runs starts the planted configuration. The four F2 runs are refused by
  the new `AssertionError`, which names both paths. The checkout control is still `exit 0, out [], err []`.

**Fixtures filed this round** (`tests/fixtures/review/M8-T5t/`; the 64 earlier lines are unchanged). The set has 76 lines now: 70
pass on the branch and **6 fail (F4)**. It runs in about 1.7 CPU s with two JVMs and no wall-clock check.
- The stand-in `lake` now also records, for a build, each `require` path of the package's `lakefile.toml` as its own process resolves
  it. It decodes the TOML with `python3`'s `tomllib` and takes `os.path.realpath(…, strict=True)` from the package, as Lake's process
  does.
- `F4.escape.*`, `F4.quote.*` (first JVM) and `F4.proc-cwd-up.*` (second JVM, in `f3`): build and attempt, 6 lines; all fail. The
  judge: Lake never starts, or every `require` that names a tree names the checked `lean/`.
- `F4.control.*`: 6 lines; all pass. They cover `clean` build and attempt, `link-clean`, `anc` and `real` builds, and the relative
  build in the second JVM. Each starts Lake once, and the package requires exactly the checked `lean/`.
- `tools/real-lake.sh` covers F4's three builds with the real `lake`. On the branch it exits 0: the planted configuration runs in all
  three. On copy E below, it exits 1: all three build against the checked tree.
- `scripts/gate.sh --prove-reads M8-T5t`: the copy with only the declared paths gives the same 6-line diff as the checkout. The
  `reads` file is unchanged and still enough.
- Copies of the helper, each run with `run.sh <copy>`:
  - E writes `leanDir().toRealPath()` with `\` and `"` escaped. It passes all 76 lines and the source pins.
  - F escapes the configured text only. It fails exactly the two `proc-cwd-up` lines.
  - G writes the real path unescaped. It fails exactly the two `escape` lines.

### F4: the scratch package's `require` path is the configured text in a TOML string, which Lake decodes and resolves itself

`build` and `attempt` write `leanDir().toAbsolutePath()` into `[[require]] path = "%s"`, unescaped. This is the configured path, not
the one the helper checked. The route checks `real.getParent()/lean`, and Lake reads whatever the decoded string names from its own
process. Three forms, each run on a plant with a clean checked tree and the second opinion's `lakefile.lean` in another:
- **`escape`: the Gradle form, with no configuration.** The checkout is `f4/coA`, with a backslash in its name; its `lean/` is
  configured as Gradle passes it, `<rootProject>/lean`. A sibling `f4/coA` is planted. TOML decodes `A` to `A`, so Lake reads
  `f4/coA/lean`. Any of TOML's escapes works the same way.
- **`quote`.** `achates.lean.dir` is `f4/p/lean" #/../../q/lean`, and `f4/p/lean" #` is a directory. The JVM resolves the path to
  the clean `f4/q/lean`, and the route checks that. The TOML string ends at the quote and the rest is a comment, so Lake reads the
  planted `f4/p/lean`.
- **`proc-cwd-up`.** A JVM in `f3` has `achates.lean.dir` `/proc/self/cwd/../f3/lean`. The JVM resolves that to the clean `f3/lean`,
  which the route checks. Lake's process runs in the package under `java.io.tmpdir`, so it resolves the same text to
  `<tmpdir>/f3/lean`, which is planted.

With the real `lake`, all three builds print `using lakefile.lean` and `M8_T7_R7_CONFIG_EXECUTED` from the planted tree. Queries are
not affected: since round 3 their `-C` is the real path.

Round 2's O5 noted this code and set it aside on a false premise: "Both cases fail the build". Each of its two forms did fail. A path
whose decoded or process-relative text names an existing tree does not, which is how round 1's O3 became F3.

Repair (builder-trusted, `LeanScratch.java`): write the checked path, `leanDir().toRealPath()` (equal to `<root>/lean` once the name
check holds), as a TOML basic string, escaping `\` and `"` and refusing a control character. `frontend/cli`'s
`LeanPackage.tomlString` is that rule, but it is package-private in `achates.cli`, so the helper needs its own copy. Copy E does this
and passes every line.

### What I tried that did not break it (round 3)

- **The repair's admitted forms.** All 64 earlier lines pass. They cover the normal directory, a `lean` link, an ancestor link,
  `lean/.`, the checkout, spaces in arguments and an empty argument. A UTF-8 name (`é/lean`) is admitted under the documented
  `en_US.UTF-8`, and the stand-in starts in it.
- **The lossy-path refusal.** A checkout `lean` linked to `x\xFF/lean`:
  - under `en_US.UTF-8`, the helper's `AssertionError` names both paths;
  - under `LC_ALL=C`, `Path.of` throws `InvalidPathException` before any process starts (so does `é` there), which is a refusal.

  No case of the round-trip test admits a path whose bytes change.
- **`-C dir.toRealPath()`.** The relative and `/proc/self/cwd` query forms (F3) start Lake in the checked `lean/`. The relative build
  builds, and the build's `-C` is the package. With a relative `java.io.tmpdir` (`jt`, the JVM in `rel/`), the stand-in starts in
  `rel/jt/achates-emit-N`, the package's real path.

### Observations (not findings)

- **O1 (architect; M8-T5s), extended.** `frontend/cli`'s `LeanPackage.lakefile` escapes its string. It writes
  `leanDir.toAbsolutePath().normalize()`, though, and `normalize` drops `..` by text. So, under a real-path `rootOf`, `b/link/../lean`
  (with `link` pointing to `a/sub`) names `b/lean` in the package while the root is `a`. The `/proc/self/cwd/…` form of F4 applies as
  well. Not measured; for the round-9 reviews (9f, 9g).
- **O2 and O4: unchanged.** O3 became F3 (round 2); O5 became F4.

The gate was not run for this verdict. The set fails on the branch by design, `--prove-reads` showed the same result in a copy holding
only its declared paths, and the set has no wall-clock check, so it is not a `TIMED_REVIEW_SETS` set.

## Round 2 request (builder-trusted, 2026-10-27)

F1 repaired: refuse a real directory not named `lean` before choosing
the root or constructing the route, naming both paths. Every fixture
is unchanged. All 49 reviewer cases, source pins and the declared-reads
copy pass; all four real-Lake plants are refused, and the clean control
succeeds. Emitter suite: 144 tests pass.

Gate under the documented `en_US.UTF-8` locale: all 178 rows ok,
152 review sets, 44 Test tasks (42 executed, 2 no-source), no cap or
limit stop. Over budget only: wall 1034.3 s, judged CPU 1970.4 s of
1200 s on the assigned two cores; counted under CLAUDE.md, not rerun.
An earlier gate under the session's `C.UTF-8` failed on the existing
verifier's refusal of bare `-Duser.country`; correcting the locale
restored `-Duser.country=US`, without changing code or any check.
Repair, API reading and evidence: `docs/notes/m8-t5t-r2.md`;
both gate tables and log hashes: `docs/notes/m8-t5t-r2-gate.md`.

## Round 2 (reviewer, 2026-10-27, on `65f3c1105`; repair range `6576ef9a8..65f3c1105`): rejected

Read: the round-2 request; `docs/notes/m8-t5t-r2.md`; `git diff 6576ef9a8..M8-T5t`, which adds the name check to
`LeanScratch.lake` and changes nothing else in `frontend/`. I read the whole helper again, and `scripts/lake.sh`'s argument
handling (`--root`'s normalization, line 63) and its `lake` mode (`exec env -C "$pkg" lake`). Spec as in round 1: item 96 (ii),
(iv), (vii), and section 1's "`root` the checkout whose `lean/` the run reads". No golden, no `docs/promise/**` and no `assumes`
word in the diff.

**Property.** Unchanged from round 1. Every Lake start of `frontend/emit`'s tests is
`<root>/scripts/lake.sh --root <root> -C <dir> <args…>`, with `<root>` the checkout whose `lean/` the run reads. The route's check
therefore refuses, before Lake starts, the tree Lake would read.

**F1: closed.** All 49 round-1 lines pass on the branch. With `tools/real-lake.sh`, all four F1 runs are refused by the helper's
new `AssertionError`, which names both paths. The control, the checkout's own `lean/`, is `exit 0, out [], err []`.

**Fixtures filed this round** (`tests/fixtures/review/M8-T5t/`; the 49 round-1 lines are unchanged). The set has 64 lines now:
56 pass on the branch and **8 fail (F2, F3)**. It runs in about 1.2 CPU s with two JVMs and no wall-clock check.
- `F2.f2-direct.*` and `F2.f2-link.*`: 6 lines; all fail.
- `F3.relative.*` and `F3.proc-cwd.*`: 6 lines; the 2 query lines fail. The four build lines pass and stay as controls.
- `F1.f1-suffix.*`: 3 lines; they pass. They pin F1's rule as a path component: a helper that compares the text suffix
  (`real.toString().endsWith("lean")`) fails exactly these three.
- `tools/real-lake.sh` now covers F2 and F3 with the real `lake`. It exits 0 on the branch (the planted configuration ran) and 1
  on a repaired copy.
- `scripts/gate.sh --prove-reads M8-T5t`: the copy with only the declared paths gives the same 8-line diff as the checkout (same
  checksum). The `reads` file is unchanged and still enough.
- Two repaired copies pass all 64 lines and the source pins (`run.sh <copy>` exits 0):
  - C: the helper refuses a real path that holds a newline, and gives `-C` `dir.toRealPath()`.
  - D: the script keeps a trailing newline of `--root`, and the helper uses the same `-C`.

### F2: the route checks `x/lean` when the real Lean directory's parent is named `x⏎`

F1's repair requires the real directory's last component to be `lean`, and then passes its parent as `--root`. The parent's name
can still end in a newline. The script normalizes `--root` with `root="$(cd "$root" && pwd)"` (`scripts/lake.sh` 63). Command
substitution drops trailing newlines, so the check reads the sibling `x/lean`.

Lake reads the real directory `x⏎/lean`. For queries it gets there through `-C <configured>`; for builds, through the generated
package's `require` path.

The plant: `f2/x⏎/lean` holds the second opinion's six-line `lakefile.lean`. Beside it is a clean `f2/x/lean` with the
configuration copies, and each directory holds an unmodified copy of `scripts/lake.sh`. The run reaches it in one of two ways:
- directly (`f2-direct`);
- through a checkout whose `lean` is a link to it (`f2-link`). This needs only plants in a tree, as F1's link form did. It needs
  no configuration, and the script is the genuine one.

With the real `lake`, the planted configuration runs (`M8_T7_R7_CONFIG_EXECUTED`) in three of four runs:
- the direct query;
- the linked query;
- the linked build.

In the fourth, the direct build, the configured path's newline ends up in the generated `lakefile.toml`
(`lakefile.toml:7:100: unexpected '\n'`), and Lake stops before it reads the dependency.

Both F1 and F2 come down to one condition: the text the route receives must name the directory the helper resolved. F1 was the
last component. F2 is the parent's text after the script reads it.

Repair (either passes the set):
- **builder-trusted, in the helper:** refuse, with an `AssertionError` naming the path, a real path that holds a newline. A
  stricter test, `real.toString()` holding a newline or `!Path.of(real.toString()).equals(real)`, also covers the non-UTF-8 form
  under "Tried" below.
- **the script's owner (builder; `scripts/lake.sh` is not builder-trusted's path):** keep the newline, for example
  `root="$(cd "$root" && pwd && echo x)"; root="${root%$'\n'x}"`. That also covers every other `--root` caller (see O1).

### F3: a Lean directory that each process resolves from its own working directory is resolved twice for the query

The helper resolves `leanDir()` in the JVM, checks that real path, and builds `--root` from it. It then gives the route
`-C <dir>` as configured. EmitterTest's queries also start the process in that same `dir` (`run(…, LeanScratch.leanDir(), …)`, which
is `ProcessBuilder.directory`). The route's `env -C <dir>` then resolves the same text a second time, from inside it:
- the relative `lean` becomes `lean/lean`;
- so does `/proc/self/cwd/lean`.

The check reads `lean/lakefile.lean` and nothing below it. So a `lakefile.lean` planted in `lean/lean/` runs: with the real `lake`,
both queries print `M8_T7_R7_CONFIG_EXECUTED`. Builds are not affected: their `dir` is the absolute scratch package, and the
`require` path is written absolute.

Gradle passes an absolute path (`frontend/emit/build.gradle.kts` 31), so these forms need a configuration made by hand. I filed it
anyway, for three reasons:
- The property is the helper's, whatever its input.
- The helper resolves the configured path for exactly this reason.
- Round 1's O3 closed this case on a false premise, "that fails the run". The run fails only when `<dir>/<dir>` does not exist.

Repair (builder-trusted): give `-C` the path the helper resolved, `dir.toRealPath()`. Every round-1 `route.*` vector is unchanged,
because their directories are already real. O3's `dir.toAbsolutePath()` closes `relative` but not `proc-cwd` (measured on a copy).

### What I tried that did not break it (round 2)

- **The repair's admitted forms.** The normal directory, a `lean` link, an ancestor link, `lean/.` and the checkout keep their
  exact vectors. The 49 round-1 lines pass.
- **A trailing space, tab or CR in the parent's name.** The script keeps each one (`$(…)` drops only newlines). The route checks
  the planted directory and refuses it with its one line.
- **A non-UTF-8 parent name.** The plant: `x\xFF/lean` planted, a clean `x\uFFFD` sibling with the route, and a checkout's
  `lean` linked to the first.
  - With the stand-in, the route checked the `x\uFFFD` sibling while the process started in `x\xFF`. Java decodes the name to
    U+FFFD, and `ProcessBuilder` encodes that as other bytes.
  - With the real toolchain, nothing planted runs. elan panics on the non-UTF-8 working directory (`gc.rs:31`, exit 101) before
    Lake starts. The build's Lake reads the decoded name, the clean sibling.
  - Not filed. F2's stricter helper rule closes it anyway.
- **`..` after a link** in the configured path (`b/link/../lean`, with `link` pointing to `a/sub`, a planted `b/lean` and a clean
  `a/lean`). Java's real path, `env -C` and Lake's `require` all resolve it physically to `a/lean`. With the real `lake`, the query
  exits 0 and the build succeeds; nothing planted runs.
- **The scratch package.** Its file names are still fixed, and the toolchain copy is read before any process starts.

### Observations (not findings)

- **O1 (architect; M8-T5s), extended.** `achates.verify.LakeRoute` goes through the same script with the same rule. So F2 applies
  to `rootOf` beside F1's gap, and F3 applies to `command(root, dir, …)` with a `dir` that is not absolute. The newline stripping is
  in `scripts/lake.sh` (the builder's path) and affects every `--root` caller. Section 1's sentence holds only when the root's text
  survives the script.
- **O2: unchanged.** `attempt()` reports the helper's `AssertionError`, now including the round-2 refusal, as a timeout.
- **O3:** replaced by F3.
- **O4: unchanged.**
- **O5 (builder-trusted, optional).** `build` and `attempt` write `leanDir().toAbsolutePath()` into a TOML basic string as
  configured: unescaped, and not the real path.
  - A newline breaks the package (`F2.f2-direct.build`, above).
  - `/proc/self/cwd/lean` names another directory to Lake: with the real `lake`, `F3.proc-cwd.build` fails.

  Both cases fail the build, so this is not filed. Writing the real path, escaped, would make `require` name the checked tree by
  construction.

The gate was not run for this verdict. The set fails on the branch by design, and `--prove-reads` showed it behaves the same in a
copy holding only its declared paths. It has no wall-clock check, so it is not a `TIMED_REVIEW_SETS` set.

## Round 1 (reviewer, 2026-10-27, on `9b77c591b`; implementation `94d3b09b3`): rejected

Read: branch M8-T5's `plan/M8-tasks.md` (M8-T5t, rows 9b/9c), decision "M8-T5b", round 9, items 87 and 96 (the measurements,
(ii), (iv), (vii)), `docs/promise/proof-templates.md` section 1 on M8-T5 (the Lake sentence: "`root` the checkout whose `lean/`
the run reads"), `scripts/lake.sh` on the base, and `git diff main...M8-T5t` (two test files; `main` is still at the base). No
golden, no `docs/promise/**` and no `assumes` word in the diff.

**Property.** Every Lake start of `frontend/emit`'s tests (the two scratch builds and EmitterTest's two installed-Lean queries)
is `<root>/scripts/lake.sh --root <root> -C <dir> <args…>`, with the package and arguments unchanged and `<root>` the checkout
whose `lean/` the run reads. The route's check therefore refuses, before Lake starts, the tree Lake would read. When
`<root>/scripts/lake.sh` is no regular file, the helper refuses with the path and nothing starts. On a clean tree the run's
output is Lake's alone.

**Fixtures filed:** `tests/fixtures/review/M8-T5t/` (`run.sh`, about 1 CPU s, JDK and `scripts/lake.sh` only; `reads`:
`frontend/emit`, `scripts/lake.sh`, `lean/`'s three configuration files and `lean/AchatesProof/BuildConfig/`). No wall-clock
check, so it is not a `TIMED_REVIEW_SETS` set.
- Source pins: EmitterTest's two queries and LeanScratch's two builds are in the helper's form. No other Lake or Lean start
  in `frontend/emit` by item 96 (2)'s literal forms, plus `List.of("lake"|"lean"`. The files are read with `find`, 56 of them.
  The rule is checked first on its own forms: it sees 7 starts and none of 6 texts. Passes.
- `tools/Probe.java` runs 49 cases on the branch's `LeanScratch.java`, compiled with a stand-in `Emitted`. The plants hold
  the route and the checked configuration, and a stand-in `lake` that records its physical directory and each argument is
  first on `PATH`. The lines are compared with `expected/probe.txt`. 43 pass. **The 6 `F1` lines fail on the branch.**
- `tools/real-lake.sh` (not in `run.sh`; real toolchain, about 1.5 s) reproduces F1 with the real `lake`, plus a control.
- `scripts/gate.sh --prove-reads M8-T5t`: the copy that holds only the declared paths gives the same result as the checkout,
  every check ok but F1. The declaration is enough.
- A copy of the branch with the one-line repair below passes all 49 lines and the source pins: `run.sh <copy>` exits 0.

### F1: the helper checks `<parent>/lean`, not the directory Lake reads, when the real Lean directory has another name

`LeanScratch.lake` takes `root = leanDir().toRealPath().getParent()` and checks `root/lean`, whatever the real directory's
own name is. That is the directory Lake reads only when the real path ends in `lean`. When it does not, the route checks the
sibling `<parent>/lean`. Lake reads the real directory: `-C leanDir()` for the queries, and the generated package's
`[[require]] path = leanDir()` for the builds.

The scenario: a clean `lean/` and `scripts/lake.sh` beside `lean.planted`, which holds the second opinion's six-line
`lakefile.lean`. The run reaches `lean.planted` in one of two ways:
- directly, as `achates.lean.dir` (`F1.f1-direct`);
- through a checkout whose `lean` is a link to it (`F1.f1-link`). This is the form Gradle's `<rootProject>/lean` reaches,
  and the checkout's own route would refuse it: `lean is not a directory (or is a link)`.

In both, the helper builds `<parent>/scripts/lake.sh --root <parent> …`. The check passes on the clean sibling, and Lake
starts. With the real `lake` (`tools/real-lake.sh`), all four runs print `using lakefile.lean` and
`lean.planted/lakefile.lean:6:0: M8_T7_R7_CONFIG_EXECUTED`: query and build, direct and linked. The control, the
checkout's own `lean/` through the helper with the real Lake, is `exit 0, out [], err []`.

The decision's own justification for the real path is "a test's `tmp/lean` link to the checkout's `lean/`: Lake reads the
target, and the check reads the same tree" (item 96 (ii)). That holds only for a target named `lean`. Section 1 states
`root` as "the checkout whose `lean/` the run reads", and no checkout has `lean.planted` as its `lean/`.

The rule is the spec's, and the builder implemented it to the letter. The gap is in what the rule yields, not in the
transcription.

The repair is one test, and it keeps everything the set checks:
- Refuse before building the route when the real path's last component is not `lean`. Use an `AssertionError` that names
  `leanDir()` and its real path, so that `root.resolve("lean")` is the real directory.
- Then the normal directory, a `lean` link to a `lean` directory, an ancestor link and `lean/.` keep their routes, and both
  F1 forms are refused before any process starts.

Owner: builder-trusted (`LeanScratch.java`). The same rule is `achates.verify.LakeRoute.rootOf` (M8-T5s): O1.

### What I tried that did not break it

- **The route's shape.** The vector is exact for each of these Lean directories: the normal one, a `lean` link, an ancestor
  link, `lean/.` and the checkout's own. `<root>` is the real parent in each. Arguments with spaces and an empty argument
  stay separate.
- **The helper's refusal.** `scripts/lake.sh` was made absent, a directory, a dangling link and a FIFO. In each case, query,
  build and attempt all fail naming the path, and the stand-in never starts.
- **Mutants of the helper** (copies under `build/`). Five were caught, each by 5 to 11 non-F1 lines; the last also by the
  source pins:
  - no real path;
  - the real path of the parent only;
  - `-C` dropped;
  - `--root` dropped;
  - `build` back to `List.of("lake", "build")`.

  `Files.exists` for `isRegularFile` is equivalent for the property: a directory or FIFO route fails at `start()` with the
  path named, before any process.
- **The route's refusals through the helper.** Each of these gives the route's one line on query, build and attempt, and the
  stand-in never starts:
  - `lean/lakefile.lean` as a file, a directory or a dangling link;
  - a byte appended to `lean/lean-toolchain`, which shows the plant is checked and not the JVM's checkout;
  - a checkout whose `lean` is a link to a planted `lean/`.
- **Admitted runs.** These were run on a clean plant, through a link, through an ancestor link, and on the checkout itself.
  The stand-in starts once each time: in `lean/` for the queries and in the scratch package for the builds. The arguments
  are unchanged, and the run's output is the stand-in's alone. The script's `exec env -C` keeps the process, so `run()`'s
  timeout still kills Lake itself.
- **What the generated package can make Lake read.** `Emitted`'s file names are fixed (`Types`, `Consts`, `Funs`, `Bridge`,
  `Main` and `JdkExternal_Template.lean`), so no `lakefile.lean` can be written into a scratch package. `lean/lakefile.toml`
  has no `require`, so no further configuration is read.
- **Locale.** With an invalid `LC_ALL`, bash's `setlocale` warning would put `warning` into a scratch build's output. That
  fails the build, so it is closed. The container's `LC_ALL=en_US.UTF-8` is installed.

### Observations (not findings)

- **O1 (architect; M8-T5s).** Item 96 (ii) gives `LakeRoute.rootOf` the same rule ("the parent of `leanDir`'s real path"). It
  therefore has F1's gap for the CLI's `LeanBuild`, the harness, `Fingerprints` and the cli tests. M8-T5s has no reviewer
  round, so the round-9 reviews (9f, 9g) should measure section 1's "`root` the checkout whose `lean/` the run reads"
  against it. `run.sh`'s `F1` plants are the scenario.
- **O2 (builder-trusted, optional).** `attempt()` catches the helper's `AssertionError` as a timeout. The result is
  `Attempt(…, timeout = true, seconds = <the limit>, …)`. `ScaleFlowTest` still fails, because `built` is false, but its row
  and message say "timeout" and "Lean did not build it".
- **O3.** A relative `achates.lean.dir` or `java.io.tmpdir` makes `-C <dir>` resolve twice: `run()` already starts the
  script in `dir`, so `env -C` fails with exit 125. That fails the run, so it is closed. Gradle passes an absolute path and
  nothing sets the temporary directory. `dir.toAbsolutePath()` in the vector would remove the case.
- **O4 (architect).** The route now reads `scripts/lake.sh`, `lean/lake-manifest.json` and the `BuildConfig` copies. The
  emitter's Test tasks do not declare them as inputs. The gate reruns every Test task (M7-rerun), so the gate cannot report
  a stale pass. A `./gradlew` run by hand may reuse a result after only those files change. The task excludes the build
  file.
