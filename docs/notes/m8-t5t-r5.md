# M8-T5t: round 5, ASCII-only real Lean paths

Starting revision `2c4deae7a` (round 4 rejected). The person authorized
round 5 on 2026-10-27 about 17:58 -0700, choosing "ASCII-only rule
(Recommended)". Scope: F5 and the class of path spelling/encoding failures
in F4/F5. Lane T, cores 0,2,4,6. Decision "M8-T5b", round 9, item 96
read from `git show M8-T5:docs/decisions.md > build/decisions.md`, item 96
only: the route must check the checkout whose `lean/` Lake actually reads.

## Rule and reason

`LeanScratch.checkedLeanDir()` follows the configured path with
`toRealPath()` and refuses any character outside U+0020..U+007E or either
`"` or `\`. `lake()` keeps the requirement that the last component is `lean`.
The `AssertionError` names both the configured path and the real path.
Both scratch builds validate the characters before writing their package, and `lake()`
validates before returning any command, including installed-Lean queries.
The package's toolchain is read from that checked real directory, and its
require path is the checked real path written unchanged inside TOML quotes.

This replaces the encoder, newline special case and path round-trip check.
No charset lookup, encoding comparison, escaping or charset round-trip
tests remain beside it. The obsolete encoder probe source in the round-4
note is removed; its observed results remain historical evidence. There
are no fixture edits, promise changes, production-emitter changes or
changes to the route's checks, time budgets or input counts.

Inspected the pinned Lean v4.34.1 sources in
`/cache/elan/toolchains/leanprover--lean4---v4.34.1/src/lean/`:

- `lake/Lake/Toml/Grammar.lean:30` and `:139`: a TOML basic string ends at
  a double quote, decodes a backslash escape and refuses control characters.
  The permitted ASCII characters need no escaping and are read unchanged.
- `lake/Lake/Load/Materialize.lean:180`: a path dependency is
  `relParentDir / dir`; `Init/System/FilePath.lean:126` makes an absolute
  right operand replace the left. A real absolute path therefore avoids
  resolving a process-relative spelling in the scratch package.

F5 showed why path round-tripping through the JVM was insufficient: Latin-1
can preserve a path there while UTF-8 TOML names another tree in Lake.
The authorized rule excludes all non-ASCII characters, including decoding
replacement characters, rather than depending on a locale or charset.
Excluding controls also covers shell command substitution's trailing-newline
loss. Excluding quotes and backslashes prevents TOML from interpreting path
text. Spaces and the other printable ASCII punctuation remain permitted.

## Validation

- Foreground root warm-up:
  `LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8 ./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`
  exit 0, before the STATUS claim; no M6-flake3 stop.
- Baseline `bash tests/fixtures/review/M8-T5t/run.sh`: exit 1, exactly
  `F5.byte.build`, `F5.byte.attempt`, `F5.utf8.build`, `F5.utf8.attempt`
  differ; all earlier lines pass.
- After repair, the same full set: exit 0, all 84 cases and source pins.
  `bash scripts/gate.sh --prove-reads M8-T5t`: exit 0 with only declared inputs.
  Every earlier line passes unchanged. No line requires admitting a
  non-ASCII or escaped real path, so there is no fixture-policy conflict
  for the reviewer to judge.
- `bash tests/fixtures/review/M8-T5t/tools/real-lake.sh`: exit 1, its
  success convention for no plant running; none of seventeen plants runs.
  F4 quote/backslash and both F5 builds refuse with the real path named;
  F4 process-relative build reads the checked tree. Checkout query control
  is `exit 0, out [], err []`. Lean plants only log an error; no file or
  process IO was introduced in a probe.

The single foreground gate exposed an early-name-check regression in this
repair: `M3-T11` deliberately supplies a directory named `nolean` to test
`ScaleFlowTest`'s failure reporting. Moving the existing name check out of
`attempt()`'s caught route call made it throw before reporting a failed row.
The final code keeps that check in `lake()`, as before; only the ASCII check
runs before writing the package. `M3-T11` then passes unchanged (72 rows,
none built, every package retained and the expected row assertion).
The final full M8-T5t set and declared-input check also pass unchanged.

The gate exited 2 (`make`: child exit 1), wall 417.0 s, judged CPU 1626.0 s
of 2400 s. Its only failed row was M3-T11; it cancelled `gradle build` and
M4-F4. This is a failed gate, not a budget-only result or M6-flake3. Per the
person's one-gate instruction it was not rerun. M4-F4 passes when completed
separately; the cancelled Gradle step was attempted separately and stopped in the
known M6-flake3 test, as recorded with the table. No budget, comparison, count or fixture was changed to repair it.

Explicit `make t0` passes on the required low-load retry: wall 5.8 s,
judged CPU 7.0 of 240 s. The first run finished every step ok but exceeded
its CPU budget (wall 177.3 s, judged 280.8/240 s); no t0 M6-flake3 stop.
The hook enforces t0 again.

Logs stay under `build/m8-t5t-r5-*.log`. Gate table, timings and final
`make t0` results are recorded in `m8-t5t-r5-gate.md` and the task's Done
entry in `STATUS.md`; the
operator/triage can copy them to `docs/runs/M8.md` (outside this role's
allowlist).
