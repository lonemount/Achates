# M8-T5t: review round 2

Starting revision: `6576ef9a8` (round 1 rejected); claim `c58eda3ec`.
The work stays in `wt/M8-T5t`. This session has cores 8,10 and a
two-core cgroup quota (`cpu.max = 200000 100000`), rather than lane T's
four cores. No resource setting, fixture or configuration pin changes.

## F1 and the repair

The unchanged review set reproduced all six F1 failures: a configured
`lean.planted`, or a `lean` link to it, let Lake start after the route
checked a clean sibling `lean/`. Taking the real directory's parent
alone does not establish that the checked directory is the one Lake
reads.

`LeanScratch.lake` now resolves the configured path once and requires
the result to end in the path component `lean`, before obtaining its
parent or constructing the route. Otherwise it throws an `AssertionError`
containing both paths. Thus the selected root's `lean/` is the resolved
directory Lake reads. A normal checkout, links to a directory named
`lean`, ancestor links and `lean/.` keep their command vectors. The
missing-regular-script refusal and the four callers are unchanged.

## Inspected API

Java 21's [`Path.toRealPath`](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/nio/file/Path.html#toRealPath(java.nio.file.LinkOption...))
resolves links by default and removes redundant path components.
[`Path.endsWith(String)`](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/nio/file/Path.html#endsWith(java.lang.String))
compares path components, so the relative single component `lean` matches
the final component, not a text suffix such as `otherlean`. Checking
after resolution also covers a configured `lean` link to a target with
another name, and avoids using a lexical parent containing `.` or a link.
The resolved absolute path ending in `lean` has a parent. The script's
existing preflight still checks that root's `lean/` and its pinned files.

## Verification

- Required root warm-up before the claim commit:
  `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, exit 0.
  Claim's explicit `make t0` and commit hook both pass.
- `bash tests/fixtures/review/M8-T5t/run.sh`: exit 0, every source pin
  and all 49 cases match `expected/probe.txt`. Before the repair, only
  the six F1 lines differed. No fixture was edited.
- `bash tests/fixtures/review/M8-T5t/tools/real-lake.sh`: all four F1
  query/build runs say `the planted lakefile.lean did not run` and show
  the helper's refusal naming both paths. The checkout control is
  `exit 0, out [], err []`. This finding reproducer exits 1 precisely
  when none of the planted configurations ran, as its header specifies.
- `bash scripts/gate.sh --prove-reads M8-T5t`: exit 0, all 49 cases and
  source pins also pass with only the review set's declared paths.
- `./gradlew :frontend:emit:test`: exit 0, `BUILD SUCCESSFUL in 1m 23s`,
  138 ordinary and 6 gate tests, zero failures/errors/skips.
- `git grep -n '"lake"' -- frontend/emit`: no matches (exit 1).
- Gate with `LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8`: all 178 rows ok,
  85 ran and 93 memoized, 152 review sets; 44 Gradle Test tasks,
  42 executed and 2 no-source. No cap or wall-limit stop, no stall
  diagnostic. Exit 2 from make solely over budget (wall 1034.3 s,
  judged CPU 1970.4 s of the two-core share 1200 s). Counted under
  CLAUDE.md, not rerun.

The first gate inherited `LC_ALL=C.UTF-8` and failed 11 CLI gate tests
and one emitter gate test. Their verifier refusals named the bare JVM
argument `-Duser.country` (for example,
`LiftedClosedTreesRunTest.theLiftedChainBuildsAndAgreesWithTheJvm`:
`achates extract: p.A$S: the JVM's verifier refuses this JVM input argument: -Duser.country`).
`ConstantExtraction.EXACT` admits `-Duser.country=US`, not the bare
argument. The review already documents the installed `en_US.UTF-8`
locale; `locale -a` confirmed it, and Java's property listing under
that locale gave `user.country = US` and `user.language = en`. The
corrected gate's running test JVMs carried `-Duser.country=US`; every
test then passed. The initial focused emitter run had reused Gradle's
configuration cache; the gate explicitly disables that cache. No
product change or comparison relaxation was made for this environment
failure. Both foreground gates, with their final tables, are recorded
in `docs/notes/m8-t5t-r2-gate.md`.

The review's O1 belongs to the architect/M8-T5s: its separate
`LakeRoute.rootOf` needs the same resolved-name condition. O2 to O4 are
observations, not F1 requirements; this repair changes only the helper.
The gate record is `docs/notes/m8-t5t-r2-gate.md`; its table can be copied
to `docs/runs/M8.md` by the operator/triage (outside this role's allowlist).
Raw logs remain under `build/m8-t5t-r2-*.log`.

## Raw evidence

Not committed; commands are above.

| Log under `build/` | Bytes | SHA-256 |
|---|---:|---|
| `m8-t5t-r2-baseline.log` | 1691 | `06735b303b1d637c2e1da7e67aaafcf5292d0fb477508ad2632c57e3f7773e1c` |
| `m8-t5t-r2-review.log` | 457 | `2afa4d7de6777fceeb8cd175328cb5c6c71372e74306f143a8d3faa73a16b05b` |
| `m8-t5t-r2-real-lake.log` | 868 | `31305257de20e2a7053de1a0196468bc5b1e78f9f598a4b31bc50dba7375c130` |
| `m8-t5t-r2-reads.log` | 523 | `d9c67a96ca7a109e0183d108baf9524f72996b70978afde89347341584c673d4` |
| `m8-t5t-r2-emit.log` | 6277 | `ae95e21cb7d3a8075d2a8372c6ab8a9b4aa18849c45e275c94abdf026e27e70b` |
