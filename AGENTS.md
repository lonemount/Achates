# Achates — rules for every agent session

Achates turns a supported subset of JVM bytecode into Lean models, with an ownership checker and an assumption manifest. Full plan: `PLAN.md`. Tasks: `plan/<milestone>.md` and `plan/<milestone>-tasks.md`. Where we are: `STATUS.md`.

## Start and end of every session
1. Read `STATUS.md`, then the current `plan/Mn.md` and `plan/Mn-tasks.md`, then `git log --oneline -20`. Read large files by search, not whole: find the lines you need with `grep -n` (a section by its heading, a task by its id, a decision by its name) and read only those ranges; send long command output to a file under `build/` and read its summary and failing lines.
2. You are in one role: its prompt (`agents/<role>.md`) is part of your instructions. Every role runs on Claude Code by default (it reads `CLAUDE.md`); Codex reads this file only for a role that `agents/models.toml` moves to Codex. If no role was given, act as `builder` (untrusted paths only).
3. `ops/agent` starts you inside `wt/<task-id>` on branch `<task-id>`, in a container with permission prompts off. Stay in that worktree; never touch the main checkout or another worktree. Claim your task in `STATUS.md`. (The one exception is the operator, `agents/operator.md`: a session the person opens on the host, in the main checkout, to run `RUNBOOK.md` with them; its prompt says what it may do.)
4. Before leaving: update `STATUS.md`, write `docs/notes/` for anything you learned by inspecting an API or spec, and commit everything. Never push: the operator merges with `ops/finish`.

## Never
- Call an LLM from inside the tool. Achates is deterministic.
- Put `sorry`, `axiom`, `@[implemented_by]` or `unsafe` in `lean/AchatesExec.lean` or `lean/AchatesExec/**`.
- Relax a rule or loosen a comparison to make a test pass (PLAN §11.6 is the only route).
- Edit `docs/promise/APPROVED.lock`, or merge a meaning change to `docs/promise/*.md` without a human running `make approve-promise`.
- Edit a fixture's verdict to match the tool (test writer), or a fixture at all (builders).
- Edit paths outside your role's allowlist in `agents/paths.toml`.
- Raise a time budget, its CPU share or its wall-clock limit, change the probe's quiet CPU except by measuring it as `docs/notes/probe.md` says, or raise an input count to "gain confidence".
- Push, create or remove worktrees, merge into `main`, or commit with `--no-verify`.
- Get a commit past the pre-commit hook any way but by making `make t0` pass: no moving, hiding or editing files for the hook's run. If it fails for a reason outside your task, record it in `STATUS.md` and stop.
- Change governance files: `agents/`, `.claude/`, `ops/`, `scripts/check-*.sh`, `scripts/approve-promise.sh`, `scripts/hooks/`, `CLAUDE.md`, `AGENTS.md`. Ask in `STATUS.md` under "Needs a human".

## Always
- Reject with a reason code when unsure (soundness over coverage).
- Move fast without lowering soundness or quality (PLAN §1, item 14): among sound choices take the one that finishes sooner; run what your change affects; measure real code before building a bound; choose the smartest fix: sound and of full quality, and done soonest once later rework counts; defer what your task's goal does not need to a named later task. Speed comes from not repeating or overbuilding work: never skip a required check or review, relax a rule, or give up coverage.
- Run `make t0` before committing (the hook enforces it); `make gate` once before a merge or a review request. A tier is over its time budget only when its CPU seconds, divided by the probe's load factor read while it ran, exceed its share, the budget times its container's cores (PLAN §10.3 item 8). The budget ends nothing; a tier, or anything in it, ends early only at the wall-clock limit, three times the budget from the tier's first line. A gate that fails only over its budget (every step finished and ok, no set over its cap, nothing ended by the limit) counts: record its table and do not rerun it. So does a gate whose limit ended a step that was still making progress on a busy host: record the table, the host's load and the steps the limit ended. A step that had stopped making progress is a failure. The merge gate (`ops/merge`) runs every step and is judged the same way, except that a step the wall-clock limit stopped before it finished fails it: a gate that fails only over its budget, every step finished and ok, is recorded and merges. This is `make gate`'s rule, not the commit hook's: a `make t0` that fails only over its budget, or at its limit while the host is busy, is not a failure outside your task; wait until the 1-minute load in `/proc/loadavg` is low, then run it again. It must pass; never `--no-verify`.
- Run long commands (`make gate`, test suites) in the foreground, and commit before you finish: a session ends when it stops to wait for a background command, and its work is left uncommitted.
- Commit as `M<n>: <component>: <change>`; the commit-msg hook adds the `Role: <role>` trailer.
- Take the fallback the plan names when blocked (D2 fuel, D4 `Array`), record it in `docs/decisions.md`, continue. No fallback named: write the blocker in `STATUS.md`, take the next task.
- Write T1/T2 output and timings to `docs/runs/<milestone>.md`.
- Keep raw evidence out of git: a log, trace or dump over 1 MB is not committed. Commit what it shows (the lines that decide), the command that made it, and its size and checksum; a reviewer who needs all of it runs the command again.
- Keep generated test inputs at real sizes (the person, 2026-11-21): a probe, a bound's family or end, a fixture, a review set's input or a generator's setting stays within the sizes real code reaches, with a margin: at most about 1,000 statements, 175 locals and 80 divisions in a method (measured on 241,111 methods of four real libraries: 99.99% have at most about 730 statements; the most locals is 138, the most divisions 64). A milestone plan's binding rules may set it tighter and give the other quantities. A bound that admits more comes down to that envelope; it is never proved with a larger probe. A rule's boundary is tested at its cheapest shape.

## Commands
```
make bootstrap     # installs hooks, checks versions.toml
make t0            # ≤ 60 s inner loop
make gate          # ≤ 10 min milestone/merge gate; second run ≤ 30 s plus the tests (always run)
make deep          # hours; C1/C2 or --affected
make proofs        # AchatesProof + ProofRegression
make check-promise # promise package hashes vs APPROVED.lock
achates scan ...   # readiness report for a classpath
```

## Where things are
Trusted code (strong model + review): `frontend/{ir,lift,structure,own,emit,kotlin}`, `lean/AchatesExec.lean`, `lean/AchatesExec`, `lean/AchatesProof.lean`, `lean/AchatesProof`. Build configuration of the proof suite (pinned under `lean/AchatesProof/BuildConfig/`): `lean/lakefile.toml`, `lean/lake-manifest.json`, `lean/lean-toolchain`, and `lean/lakefile.lean`, which must not exist. Fixtures (test writer only): `tests/fixtures/{java,kotlin,public}`, `conformance/cases`. Reviewer's fixtures: `tests/fixtures/review`. Triage's pins: `corpora`, `tests/fixtures/regression`. Promise package: `docs/promise`.
