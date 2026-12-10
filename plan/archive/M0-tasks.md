# M0 tasks — bootstrap, spikes and test infrastructure

Written by the architect on 2026-09-30 from `plan/M0.md`, PLAN §2, §4, §5, §9–§12, RUNBOOK §4 and the agent image as found (`docs/notes/env.md`). The tasks and acceptance lines of `plan/M0.md` still apply. This file splits the work, assigns roles, and orders it.

**Ids.** `M0-T<k>` is task k of `plan/M0.md`. `M0-T3b` is the trusted part of task 3. `M0-F<k>` are the test-writer tasks, in `plan/M0.md` order. `M0-S<k>` are the milestone-close steps.

**Every task:** claim it in `STATUS.md` when you start. Run `make t0` before each commit (the hook does), and run `make gate` before you say done or request review. Write what you learned to `docs/notes/<topic>.md`, and use a new file per topic rather than editing `env.md`, so that parallel branches do not conflict. Until M0-T7 lands, `make t0` and `make gate` are the stubs on main; `make gate` still runs the promise and role-path checks. Run each acceptance line from the repository root, in a fresh shell, inside the agent image.

## Summary

| Id | Tag | Role | Depends on (merged to main) | Can run at the same time as | State |
|---|---|---|---|---|---|
| M0-T1 | untrusted | architect | — | — | done in `M0-plan` |
| M0-T11 | untrusted | architect | — | — | done in `M0-plan`; follow-ups decided in `M0-decide` |
| M0-T2 | untrusted | builder | M0-plan | T3, F1 | open |
| M0-T3 | untrusted | builder | M0-plan | T2, F1 | open |
| M0-T3b | trusted | builder-trusted | T3 | T2, T4, T5, F1 | open |
| M0-T4 | trusted | builder-trusted | T3 | T3b, T5, T7, T8, F1 | open |
| M0-T5 | trusted | builder-trusted | T3 | T3b, T4, T7, T8, T9, T10 | open |
| M0-T6 | trusted | builder-trusted | T4, T5 | T9, T10, F2 | open |
| M0-T7 | untrusted | builder | T2, T3, T3b | T4, T5, F1 | open |
| M0-T8 | untrusted | builder | T7 | T4, T5, T9 | open |
| M0-T9 | untrusted | builder | T2, T3, T7 | T4, T5, T6, T8, T10, F2 | open |
| M0-T10 | untrusted | builder | T7, T8 | T5, T6, T9 | open |
| M0-F1 | untrusted | test-writer | M0-plan | T2, T3, T3b, T4, T5, T7 | open |
| M0-F2 | untrusted | test-writer | T10, F1 | T6, T9 | open |
| M0-S1 | untrusted | triage | every task above | — | open |
| M0-S2 | untrusted | architect | S1 | — | open (first step of `M1-plan`) |

"Can run at the same time as" means neither task depends on the other. How many sessions run at once is RUNBOOK §2's limit (see "Order, against RUNBOOK §4").

Why the dependencies look the way they do:
- **Trusted files the builder may not write.** `agents/paths.toml` denies the builder `frontend/{lift,structure,own,emit,kotlin}/**`, `lean/AchatesExec.lean` and `lean/AchatesExec/**`. It also gives the trusted builder neither `settings.gradle.kts` nor `lean/lakefile.toml`. So M0-T2 and M0-T3 leave slots that pick up trusted code automatically when it arrives. M0 needs no trusted Gradle module; the first one comes in M1. M0 does need the `AchatesExec` library root, because the acceptance runs `lake build AchatesExec` and Lake fails without the root file (`docs/notes/env.md`). That root is M0-T3b.
- **The Makefile is not union-merged.** M0-T7 owns its layout; M0-T8 then changes only the `approve-promise` recipe, and M0-T10 then changes only the help text. M0-T9 does not touch the Makefile.
- **M0-F2 checks `docs/fixture-format.md`,** which M0-T10 writes.

## M0-T1 · [untrusted] · architect — pinned versions (done)

`versions.toml` filled; D0 in `docs/decisions.md`; `docs/notes/env.md` records the tools, network (available), caches (already populated for Gradle 8.10 and Lean v4.34.1), and Lean, Lake, ECJ and Kotlin facts.

Acceptance: `! grep -q FILL-IN versions.toml && grep -q '^## D0' docs/decisions.md && test -s docs/notes/env.md`

## M0-T11 · [untrusted] · architect — models and flags (done)

Every flag that `agents/README.md` and `ops/image/achates-run-agent` use exists in Claude Code 2.1.284 and Codex CLI 0.158.0. Checked with Claude Code subagents: `fable`, `opus`, `sonnet` and `haiku` resolve to Fable 5.1, Opus 5.5, Sonnet 5.5 and Haiku 4.5. The prescribed `claude -p --model <alias>` call fails with "Not logged in" from inside an agent session, so the person ran it with `ops/sh` on the host. `agents/models.toml` departs from PLAN §11 in three places. The person accepted all three and reported the host check (decision M0-decide in `docs/decisions.md`). Details: `docs/notes/env.md`.

Acceptance: `grep -q 'claude-haiku-4-5' docs/notes/env.md && grep -q 'models.toml' STATUS.md`

## M0-T2 · [untrusted] · builder — repository layout, Gradle, CLI skeleton

Read PLAN §1.3, §2, §5, §6.5, §10.1 and D0.

- Gradle wrapper 8.10 with `distributionSha256Sum` from `versions.toml`. There is no `gradle` on PATH; use the cached distribution under `/cache/gradle/wrapper/dists/gradle-8.10-bin/` to generate the wrapper. `gradle.properties` turns on the daemon, the build cache, the configuration cache and parallel execution.
- `gradle/libs.versions.toml` with the D0 versions: ASM 9.10.1, ECJ 3.46.100, kotlin-metadata-jvm 2.4.20, JUnit 5.14.4, picocli 4.7.7, Jackson 2.22.3, Objenesis 3.6. Put only libraries in the catalog; ECJ and kotlinc are wired in M2.
- Shared build logic as an included build (for example `build-logic/`) with a convention plugin `achates.java-module`:
  - Java 21 (`--release 21`), with no toolchain auto-download.
  - JUnit 5. `test` runs tests tagged `fast`; `deepTest` runs tests tagged `deep`. No test may be silently skipped: an untagged test either fails the build or runs in `test`. Say which in the task's notes.
- `settings.gradle.kts` includes every direct subdirectory of `frontend/` that has a `build.gradle.kts`, plus `generator/` and `mutation/` when they have one. A module therefore appears when its build file is added, and nobody edits settings for it. This is the slot for the trusted modules (`frontend/{lift,structure,own,emit,kotlin}`): their build file needs only `plugins { id("achates.java-module") }` and dependencies. Do not create those directories.
- Modules now: `frontend/ir` (empty package), `frontend/verify` (empty; M0-T7 fills it), `frontend/cli`.
- `frontend/cli` is a picocli skeleton. The application's name is `achates`. `achates --version` prints `achates <project version>` and exits 0, and `--help` works. Include one `fast` test of `--version`. The `bin/achates` launcher is M1-T7; do not add it.
- Layout: create only directories with content (git keeps no empty directories). `README`-style placeholders are not needed.

Acceptance:
```
./gradlew build && ./gradlew -q :frontend:cli:installDist && frontend/cli/build/install/achates/bin/achates --version
./gradlew build 2>&1 | grep -q 'Reusing configuration cache'
d=$(mktemp -d) && git archive HEAD | tar -x -C "$d" && mkdir -p "$d/frontend/lift" \
  && echo 'plugins { id("achates.java-module") }' > "$d/frontend/lift/build.gradle.kts" \
  && (cd "$d" && ./gradlew -q projects) | grep -q 'frontend:lift'
make gate
```

## M0-T3 · [untrusted] · builder — Lake package

Read PLAN §2, §4 (D6, D7), §5, and the Lake notes in `docs/notes/env.md`.

- `lean/lean-toolchain`: `leanprover/lean4:v4.34.1` (D0).
- `lean/lakefile.toml`:
  - package `Achates` with no `require` (Lean core only) and `autoImplicit = false`;
  - `lean_lib` `AchatesExec` with `globs = ["AchatesExec.*"]`;
  - `lean_lib` `AchatesProof` with `globs = ["AchatesProof.*"]`;
  - default target `AchatesExec` only. Proofs stay off the executable path (D7); `make proofs` builds `AchatesProof`.

  The globs build every module under `AchatesExec/` and `AchatesProof/` without the root importing it, so the trusted builder adds modules without editing the lakefile.
- `lean/AchatesProof.lean`: the library root, with a module docstring and no imports yet. The root is on the builder's paths; the trusted builder's modules go under `lean/AchatesProof/`.
- `lean/Spikes/README.md`: spikes are self-contained files and do not import each other or `AchatesExec`. Run one with `cd lean && lake env lean Spikes/<file>.lean`.
- Do not create `lean/AchatesExec.lean` or anything under `lean/AchatesExec/` (M0-T3b, trusted).

Acceptance:
```
cd lean && grep -qx 'leanprover/lean4:v4.34.1' lean-toolchain && lake build AchatesProof
cd lean && d=$(mktemp -d) && cp lakefile.toml lean-toolchain AchatesProof.lean "$d"/ && cd "$d" && mkdir AchatesExec \
  && echo '/-! probe -/' > AchatesExec.lean && echo 'def probe : Nat := 1' > AchatesExec/Probe.lean \
  && lake build AchatesExec && test -f .lake/build/lib/lean/AchatesExec/Probe.olean
make gate
```

## M0-T3b · [trusted] · builder-trusted — `AchatesExec` library root

Read PLAN §1.4, §4 (D1, D7), §8.

- Create `lean/AchatesExec.lean`. It holds a module docstring saying what the library is: Java semantics over Lean-core `BitVec`, definitions only, trusted, with the rules in `CLAUDE.md`. It has no definitions and no imports yet; M1-T3 adds modules under `lean/AchatesExec/` and imports them here.
- Do not write the four forbidden keywords (see `CLAUDE.md`), even in comments: M0-T7's gate greps the trusted Lean files for them.
- Request review in `docs/reviews/M0-T3b.md`. This is a small review so that M0-T7 is not held up.

Acceptance:
```
cd lean && lake build AchatesExec
make gate
```

## M0-T4 · [trusted] · builder-trusted — D1 spike: Java integers on `BitVec`

Read PLAN §4 (D1), §8, JVMS §6.5 for each instruction, and D0 (the `bv_decide` notes in `docs/notes/env.md`).

- `lean/Spikes/D1.lean`: `iadd`, `ladd`, `ishl`, `lshr`, `lushr`, `i2b`, `l2i`, `idiv` over `BitVec 32`/`BitVec 64`. `idiv` needs an error outcome; use a minimal local result type, because `JResult` is D2's subject.
- Check each operation on edge values with `#guard` (or `example … := by decide`), so that a wrong value fails the file rather than just printing. Use at least: 0, ±1, `MIN`, `MAX` and their neighbours; shift counts 0, 1, 31, 32, 33, 63, 64 and −1; `MIN / -1`; division by zero; negative dividends.
- Compare those same values with the JDK: run a scratch Java program on the pinned JDK, outside the repository, and paste its output into the D1 entry. That entry is the evidence that the Lean side matches the JVM.
- One `bv_decide` proof of a JVMS property of these operations. Record its `#print axioms` output in D1. Do not choose a multiplication identity (see env.md).
- Record in D1 which core `BitVec` functions match the JVMS as they are and which need a wrapper. Examples to check: signed division rounding, `sshiftRight`, `signExtend`, and truncation.
- Write `docs/decisions.md` → `## D1`, and `docs/notes/lean-bitvec.md`.
- Request review in `docs/reviews/M0-T4.md`, citing D0 and D1.

Acceptance:
```
cd lean && lake env lean Spikes/D1.lean && ! grep -n 'sorry' Spikes/D1.lean
grep -q '^## D1' docs/decisions.md
make gate
```

## M0-T5 · [trusted] · builder-trusted — D2 spike: `JResult` and loops

Read PLAN §4 (D2, D11), §6.3 (loop signatures), §15 (the `partial_fixpoint` risk), and the Lean reference on `partial_fixpoint`.

- `lean/Spikes/D2.lean`:
  - a minimal `JExn` (class name and superclass chain) and `inductive JResult (α) | ok | throw | div`, with `Monad`;
  - the `Lean.Order` instances with `div` as bottom (`PartialOrder`, `CCPO`, `MonoBind`; names as in v4.34.1, see env.md);
  - one loop in the shape of PLAN §6.3, written with `partial_fixpoint`, that can end with `ok` and with `throw`;
  - `#guard` checks of the loop on inputs that reach both outcomes;
  - one property of the loop proved by induction, through the definition's generated unfolding or induction principle. Unfolding by `rfl` on concrete values is not enough, because the reviewer asks whether the definition can be reasoned about. Record `#print axioms` for it.
- **Fallback (named in the plan).** If a step still fails after a day, write `lean/Spikes/D2fuel.lean`: every loop takes `fuel : Nat` and returns `div` when the fuel runs out. It gets the same checks and the same proof. Keep `D2.lean` compiling, with what worked and a comment at the failing step.
- Write `docs/decisions.md` → `## D2`: `partial_fixpoint` or fuel, with the evidence. Also write `docs/notes/partial-fixpoint.md`.
- Request review in `docs/reviews/M0-T5.md`.

Acceptance:
```
cd lean && lake env lean Spikes/D2.lean && { [ ! -f Spikes/D2fuel.lean ] || lake env lean Spikes/D2fuel.lean; }
grep -q '^## D2' docs/decisions.md
make gate
```

## M0-T6 · [trusted] · builder-trusted — D3 spike: `jstep`

Read PLAN §4 (D3, D7), D1 and D2 as recorded, and the design of Aeneas's `step` tactic (for ideas only; copy no code).

- `lean/Spikes/D3.lean` is self-contained: copy the D1 operations and the D2 `JResult`, in whichever form D2 chose, that it needs.
- The file holds:
  - a spec-lemma attribute;
  - `jstep`, which steps one monadic bind using a registered spec lemma, and `jstep*`;
  - two hand-written models: one straight-line method with a step that can throw (for example a division), and one loop in D2's form;
  - for each model, a spec proved with `jstep` (plus `bv_decide` or `simp` for the arithmetic).
- Write `docs/decisions.md` → `## D3`: the tactic's shape, what it proved, what was awkward. This entry feeds PLAN §16 questions 1 and 2. Also write `docs/notes/jstep.md`.
- Request review in `docs/reviews/M0-T6.md`.

Acceptance:
```
cd lean && lake env lean Spikes/D3.lean && ! grep -n 'sorry' Spikes/D3.lean
grep -q '^## D3' docs/decisions.md
make gate
```

## M0-T7 · [untrusted] · builder — verification skeleton

Read PLAN §4 (D8), §10 and §11.4.

- `scripts/gate.sh <tier>` for `t0`, `gate` and `deep`:
  - runs its steps in order and stops at the first failure;
  - prints a table of step, seconds and budget;
  - fails when a tier exceeds its budget (t0 60 s, gate 600 s; PLAN §10.1). The budgets are constants in the script and cannot be raised from the environment;
  - `scripts/gate.sh --self-test` shows that a step over budget fails the tier.
- Makefile (this task owns its layout):
  - `t0`, `gate` and `deep` call `scripts/gate.sh`;
  - `bootstrap` calls `scripts/bootstrap.sh`, a stub that M0-T9 fills;
  - `help` prints each target with a one-line description taken from a comment on the target;
  - leave the `check-promise`, `check-roles` and `approve-promise` recipes as they are (M0-T8 changes `approve-promise`).
- Tier contents at M0. Name each later step and print `skipped (M<n>)` for it, so that the table shows what is still missing.
  - `t0`: `./gradlew test` (tag `fast`) and `lake build AchatesExec`. Later: goldens of affected fixtures (M1) and `achates diff --affected --profile smoke` (M1).
  - `gate`: `./gradlew build` and `lake build AchatesExec`; a check that `lean/AchatesExec.lean` and `lean/AchatesExec/**` contain none of `sorry`, `axiom`, `implemented_by` or `unsafe`; `make check-promise`; `make check-roles`. Later: determinism, conformance quick, diff quick, evidence and coverage (M1–M3).
  - `deep`: the gate plus `./gradlew deepTest`. `AFFECTED=1` limits it to changed components once `achates affected` exists (M1); until then, say so.
- Memo cache in `frontend/verify` (D8):
  - The key is the SHA-256 of a canonical encoding of every named input: file contents, tool versions, profile and input set.
  - Entries go under `$ACHATES_CACHE`, or `.achates-cache/` at the repository root when it is unset. In the image, `/cache/achates` is shared by every worktree, so entries are immutable and written atomically (temporary file, then rename).
  - Profiles `smoke`, `quick` and `deep` with the counts in PLAN §10.2.
  - `fast` unit tests: equal inputs give equal keys; any changed input changes the key; two concurrent writes of one key are safe; `ACHATES_CACHE` is honoured.
- `docs/runs/README.md`: what `docs/runs/<milestone>.md` records (PLAN §11.2, triage). Triage writes the run files.
- Keep `make t0` under 60 s also from a fresh container (cold Gradle daemon). The pre-commit hook runs it on every commit, in every role.

Acceptance:
```
make t0 && make gate && make gate           # the second run's total ≤ 30 s, as printed by gate.sh
scripts/gate.sh --self-test
ACHATES_CACHE=$(mktemp -d) ./gradlew :frontend:verify:test
```

## M0-T8 · [untrusted] · builder — promise-package targets

Read PLAN §11.7. `docs/promise/`, `scripts/check-promise.sh` and `scripts/approve-promise.sh` are human-only; do not edit them.

- Confirm that `make gate` runs `make check-promise` (M0-T7 wires it). While the lock is absent it prints the warning and the gate passes.
- `make approve-promise` refuses inside the agent image (`ACHATES_IN_CONTAINER` set), saying it is for people on the host. Make decides this itself (for example with `ifdef`), so inside the image the script is never called; on the host the recipe runs `scripts/approve-promise.sh` unchanged. The script says agents must never run it, so check the recipe with `make -n` only. Change only that recipe and its help comment.
- Test the lock check only in a scratch copy, never in the worktree: a lock with a wrong hash must make `make check-promise` fail. Never create `docs/promise/APPROVED.lock` in the repository.

Acceptance:
```
make gate 2>&1 | grep -q 'APPROVED.lock absent'
make -n approve-promise | grep -q 'host' && ! make -n approve-promise | grep -q 'approve-promise.sh'
d=$(mktemp -d) && git archive HEAD | tar -x -C "$d" && ( cd "$d" \
  && for f in docs/promise/*.md; do echo "$(printf '0%.0s' {1..64})  $f"; done > docs/promise/APPROVED.lock \
  && echo 'Approved-By: scratch test' >> docs/promise/APPROVED.lock && ! make check-promise )
make gate
```

## M0-T9 · [untrusted] · builder — `make bootstrap`

Read PLAN §2, D0, `docs/notes/env.md`, and `scripts/hooks/*` (read only).

- Fill `scripts/bootstrap.sh`; the Makefile already calls it. It checks:
  - the JDK build equals `versions.toml` `[java]`;
  - the wrapper's version and `distributionSha256Sum` equal `[gradle]`;
  - `lean/lean-toolchain` equals `[lean]`;
  - the version catalog's ASM, ECJ and Kotlin metadata versions equal `versions.toml`;
  - no `FILL-IN` is left;
  - `[aeneas]` is skipped while `bridges/aeneas/` does not exist;
  - `lake --version` works inside `lean/`.
- Hooks: `git config core.hooksPath` must point at a `scripts/hooks` directory containing executable `pre-commit` and `commit-msg`. In a worktree that is the main checkout's copy. If the setting is unset, set it (`CLAUDE.md`: bootstrap installs the hooks); if it points elsewhere, fail. Do not edit the hooks.
- Each failure names the pin and both values.
- If the role tooling (`agents/`, `.claude/`, `ops/`, `scripts/check-*.sh`, `scripts/hooks/`) needs a change, list it under "Needs a human" in `STATUS.md`. Do not edit those files.

Acceptance:
```
make bootstrap
d=$(mktemp -d) && git archive HEAD | tar -x -C "$d" && sed -i 's/v4.34.1/v4.34.0/' "$d/lean/lean-toolchain" \
  && make -C "$d" bootstrap 2>&1 | grep -q 'lean-toolchain'
make gate
```

## M0-T10 · [untrusted] · builder — docs skeletons and help text

Read PLAN §4 (D9), §6.4, §9, §10.

- `docs/fixture-format.md`: the header of PLAN §6.4, field by field:
  - the allowed values;
  - which fields each verdict and each evidence kind requires (PLAN §9.4);
  - how the harness finds and parses the header in `.java` and `.kt` files;
  - what the witness names and what signature it must have;
  - how `compilers` is read.

  It is the test writer's reference, so be exact and leave nothing implied.
- `docs/value-format.md`: the D9 skeleton, with sections for primitives, arrays, objects, post-states and exception classes, and a version string. M1-T4 fills ints, longs, booleans and exceptions.
- `docs/testing.md`: the skeleton of PLAN §9 and §10: the seven checks, oracles, program sources, evidence, planted bugs and triage. Add what each make target runs today (from M0-T7) and the `fast`/`deep` tags. M1-T9 fills checks 1, 2 and 5.
- `make help`: a one-line description for every target, plus the variables (`AFFECTED=1`, `ACHATES_CACHE`) and where to run the targets (the agent image, `ops/sh make <target>`).

Acceptance:
```
for t in bootstrap t0 gate deep proofs mutate corpus check-promise check-roles approve-promise; do make help | grep -qE "^ *$t[ :]+.*[a-z]" || echo "no help for $t"; done   # prints nothing
test -s docs/fixture-format.md && test -s docs/value-format.md && test -s docs/testing.md
make gate
```

## M0-F1 · [untrusted] · test-writer — `tests/fixtures/CATALOG.md`

Read `CLAUDE.md`, PLAN §3, §6.4, §7, §8, §9, and the "Test-writer tasks" of `plan/M1.md` … `plan/M6.md`. Do not read `frontend/{lift,structure,own,emit,kotlin}` or `lean/AchatesExec*`.

Plan the fixtures by name, per source in PLAN §9.3 and per milestone, so that builders, reviewers and the coverage rule can refer to them. Cover:
- **JVMS:**
  - every instruction group of PLAN §3.1 for each operand type, under each compiler that can produce it (javac and ECJ for Java, kotlinc where Kotlin has the construct);
  - the corner cases named in §9.3;
  - the operation semantics listed in §8 (arithmetic, shifts, conversions, comparisons, booleans, arrays, fields, exceptions).
- **Ownership rules:** an accept and a reject entry for every rule and every rejected construct in PLAN §7, including nullness, dispatch, summaries and constants. `docs/ownership.md` is written in M3–M4; revise these entries against it then.
- **Unsupported features:** one entry per feature in PLAN §3.2, and per unsupported construct named in §7.
- **Tricky source:** every Java and Kotlin construct in the §9.3 list.
- **Pitfalls:** every item in the §9.3 list, for each width it applies to.
- **Public programs:** the SV-COMP sets named in §9.3, as planned entries per set. The license is to be checked against `docs/promise/licenses.md` before copying.
- **Promoted failures:** an empty section with its naming rule.

For each entry give:
- the file path under `tests/fixtures/{java,kotlin}/{spec,ownership,tricky,pitfall}/`, with a naming rule that yields method ids of the form `pkg.Class#method(desc)`;
- the `source` value;
- the feature, rule or construct;
- the milestone;
- the compilers;
- a status (`planned`).

Verdict, reason and evidence are decided when you write each fixture, from the rule text and the JVMS; they are not part of this plan. End the file with a per-milestone coverage view: what the coverage rule will require at each milestone's gate.

Acceptance: `test -s tests/fixtures/CATALOG.md && make gate`, and a checklist at the end of `CATALOG.md` confirms that every item in the lists above has at least one named entry.

## M0-F2 · [untrusted] · test-writer — does the fixture header cover every evidence kind?

Read `docs/fixture-format.md` (M0-T10), PLAN §6.4, §9.4 and your `CATALOG.md`.

For each evidence kind in PLAN §9.4, and each header field in `docs/fixture-format.md`, try to write the header for a few representative catalog entries. Include multi-class fixtures, Kotlin files, fixtures that need several witnesses, and fixtures that involve `<clinit>`. Do not commit these trial headers as fixtures. Wherever the format cannot express something the evidence runner will need, or where it is ambiguous, file a gap in `STATUS.md` under "Findings" as `M0-F2: <field or kind>: <what is missing>`. If there are no gaps, file one line saying so. `docs/fixture-format.md` belongs to the builder; do not edit it.

Acceptance: `grep -q 'M0-F2' STATUS.md && make gate`

## M0-S1 · [untrusted] · triage — M0 acceptance record

RUNBOOK Day 4 starts this as `ops/agent triage M0-runs runs`.

Run `plan/M0.md`'s acceptance block in the agent image, on main after every task above has merged. Write `docs/runs/M0.md`: the commit; each command with its exit status, the tail of its output and its time; both gate timings against their budgets (≤ 5 min; second run ≤ 30 s). Then check the "Done when" items one by one, each with its evidence:
- D0–D3 are present in `docs/decisions.md`;
- the files are present;
- `core.hooksPath` is set;
- the role-path check rejects a forbidden path. In a scratch clone (`git clone -q . "$(mktemp -d)"`), stage a change to `frontend/lift/X.java` and run `scripts/check-role-paths.sh --staged builder`; it must fail;
- `make gate` prints the lock-absent warning.

File any failure in `STATUS.md` under "Failures under triage" (PLAN §9.6).

Acceptance: `docs/runs/M0.md` lists every acceptance command and every "Done when" item with a result.

## M0-S2 · architect — hand-off

At the start of `M1-plan`, read `docs/runs/M0.md` and `STATUS.md`. If every "Done when" item is met, set the milestone to M1 with no claimed tasks; otherwise list what is missing under "Blockers".

Acceptance: `STATUS.md` says `**Milestone:** M1`, with M0's leftovers listed or none.

## Order, against RUNBOOK §4

The RUNBOOK's M0 days hold, with three changes. The operator runs these; RUNBOOK.md is not changed (RUNBOOK §6; decision M0-decide):
1. **Day 2, after `ops/finish M0-T3`:** run `ops/agent builder-trusted M0-T3b start`, then `ops/finish M0-T3b`, before M0-T7 needs a green gate. M0-T4 does not need it and may start at once.
2. **M0-T8 starts after `ops/finish M0-T7`,** not alongside it, because both edit the Makefile. M0-T10 starts after M0-T8 has merged, for the same reason.
3. **M0-F2 starts after `ops/finish M0-T10`,** for example on Day 4 alongside M0-T6.

**Session limit.** RUNBOOK §2 allows at most two builder or test-writer sessions at once in M0, and `builder-trusted` sessions count toward the two; reviews and triage do not (decision M0-decide). Day 1 step 4, Day 2 step 2 and Day 3 step 1 each launch more than two, so start two and launch the next unblocked task of the day as each one ends. M0-T5 has no dependency on M0-T4, so it may take a Day 2 slot.

## Reviewer scope

`ops/finish` sends M0-T3b, M0-T4, M0-T5 and M0-T6 to the reviewer. The question for each spike is `plan/M0.md`'s: does it hide a problem that would surface in M1 or M2? One example is a `partial_fixpoint` definition that evaluates but cannot be reasoned about. Another is a `BitVec` wrapper that agrees only on the edge values tested. The M0-T4 review also covers D0 (the Lean pin and the `bv_decide` axiom note). The M0-T3b review checks that the root file adds nothing to the trusted base.

## Notes for M1 planning

- PLAN §5 places `Bridge/Json.lean` under `lean/AchatesExec/`, which is a trusted path, but `plan/M1.md` gives M1-T4 (the JSON bridge) to the builder. Either M1-T4 goes to the trusted builder, or the bridge moves to an untrusted library, which is a PLAN §5 change for a human. Decide this at `M1-plan`.
- The first trusted Gradle module (M1-T2, `frontend/lift`) needs only its `build.gradle.kts` (M0-T2's slot); the first `AchatesExec` modules need only files under `lean/AchatesExec/` plus imports in the root (M0-T3's globs).
