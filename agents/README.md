# Roles, models and how sessions start

Every session runs in exactly one role. The role's prompt is in this folder, its model and effort in `models.toml`, and the paths it may commit in `paths.toml`. PLAN.md §11 explains the roles. `RUNBOOK.md` has the day-by-day commands.

## Which role, which model

Every role runs on Claude Code.

| Role | Model (effort) | Prompt |
|---|---|---|
| Architect | `opus` (xhigh) | `architect.md` |
| Reviewer | `fable` (high) | `reviewer.md` |
| Builder (trusted) | `sonnet` (xhigh) | `builder-trusted.md` |
| Prover | `opus` (xhigh) | `prover.md` |
| Promise second opinion (M3, M8) | `opus` (xhigh) | `reviewer.md` |
| Test writer | `sonnet` (high) | `test-writer.md` |
| Builder | `sonnet` (high) | `builder.md` |
| Triage | `sonnet` (high) | `triage.md` |

With one vendor, independence comes from separate sessions and, for trusted code, a different model. Each role runs in its own session, with its own home volume, so no role can read another's session. The reviewer (`fable`) checks the trusted builder (`sonnet`) on a model no builder uses. The test writer shares `sonnet` with the builders, and the promise second opinion shares `opus` with the architect; the person accepted both (decision M0-decide). So the test writer's independence rests on what it reads (the docs and the JVMS, never the code), and the second opinion's on its separate session, which does not read the first review. The architect writes neither code nor tests; its test-writer tasks name features to cover, never expected verdicts.

The reviewer, the trusted builder, the prover and the second opinion have no fallback model, because falling back could put a checker on the model of the work it checks. When one of their models is busy, the session fails; `ops/status` shows it and you continue it later.

To change a model, edit `models.toml` (one role per line) and commit it with `Role: human`; `ops/agent` reads it from main. Keep the checking roles off the models of the roles they check. Codex is still in the image: `vendor = "codex"` with a slug from `[tiers]` moves a role back, after `ops/sh --as codex codex login --device-auth`.

## How a session starts

`ops/agent <role> <task> <keyword or instruction>` does the following:

1. Creates `wt/<task>` on branch `<task>` from main, unless it already exists.
2. Reads the role's prompt and model from main.
3. Starts the agent image with the repository mounted at the same path, and the role's own home volume (`achates-home-<role>`; roles moved to Codex share `achates-home-codex`).
4. Sets the git author to `agent-<role>`, so the hooks can add the role trailer and refuse out-of-role commits.
5. Runs one of the commands below. The container is the sandbox, so permission prompts are off.

Claude Code roles (checked against Claude Code 2.1.284):

```
claude -p "<instruction>" --model <model> --fallback-model <fallback> --effort <effort> \
  --append-system-prompt "<agents/<role>.md from main>" --dangerously-skip-permissions \
  --output-format stream-json --verbose            # rendered into a readable log by jq
```

A role moved to Codex (checked against Codex CLI 0.158.0):

```
codex exec -m <model> -c model_reasoning_effort="<effort>" --dangerously-bypass-approvals-and-sandbox \
  -C <worktree> "<agents/<role>.md from main>  ---  # Your task  <instruction>"
```

With `-i`, both start their interactive UI instead, with the instruction as the first message.

## Subagents

`.claude/agents/<role>.md` defines every role with its `model`, so an interactive Claude Code session can delegate to a role by name. An example is an architect session handing a milestone's fixture tasks to the `test-writer` subagent. A subagent gets a fresh context. It cannot be stopped from reading a path, but the hooks and `ops/merge` stop it from committing outside its role.

## The loop, per milestone

1. The architect writes `plan/Mn-tasks.md`: `ops/agent architect Mn-plan plan`, then `ops/finish Mn-plan`.
2. Builders take tasks in their worktrees. The test writer starts from the docs at the same time.
3. `ops/finish <task>` takes a task in once `ops/status` shows it `done`. Trusted work goes through up to three review rounds with the reviewer, then `ops/merge` runs the gate and merges.
4. Triage shrinks and pins failures, and writes `docs/runs/Mn.md` (`ops/agent triage Mn-runs runs`).
5. A person approves the promise package at M3 and at M8, after both reviews. Nothing else needs a person routinely.

You can drive this loop from a Claude Code or Codex session on the host, with the session as the operator (`operator.md`): it proposes each step of `RUNBOOK.md`, runs it when you say go, and reports (RUNBOOK §2, "Driving from a Claude Code or Codex session").
