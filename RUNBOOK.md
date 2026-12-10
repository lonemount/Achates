# RUNBOOK — running the Achates plan, day by day

This is the operator's command list for PLAN.md, from setting up the machine to tagging v0.1: about 18 weeks, 91 working days.

Every agent runs on Claude Code, in its own container with permission prompts switched off (`--dangerously-skip-permissions`). The container is the sandbox: it sees the repository, its role's home volume, the shared cache volume and your API credentials, nothing else. You never type those flags; `ops/agent` adds them.

All commands run on the host, from the repository root (`~/projects/codetrans/achates`), unless a line says otherwise. The ops tools were tested against Docker with stand-in agents; the CLI flags were checked against Claude Code 2.1.284 and Codex CLI 0.158.0 on 2026-09-28.

## 1. The tools

| Command | What it does |
|---|---|
| `ops/agent [-d] [-i] [-b <base>] <role> <task> <keyword or text> [more text]` | Starts one session of a role on a task, in `wt/<task>` on branch `<task>` (created from main, or from `<base>`). `-d` runs it in the background; `-i` lets you talk to it. |
| `ops/finish [-d] [-r] [-y] [-f <role>] <task>` | Takes a finished task to main. It refuses a task that is not finished (see the states in §2). If the branch needs review, it runs up to three review rounds (reviewer, then the fixer, then the reviewer again), then `ops/merge`. `-r` stops after the review; `-y` takes a task its agent has not reported done, when you have checked the work yourself. |
| `ops/merge <task>` | Merges main into the branch, checks role paths with main's rules, checks the review and promise-package rules, runs the gate, merges into main and removes the worktree. |
| `ops/gate <task or main>` | Runs `make gate` in that checkout, inside the container. |
| `ops/status` | Running agents; each worktree's state (§2), commits, review status and the agent's last words; and what STATUS.md on main asks of you. |
| `ops/logs <task> [-f or -a]` | The task's latest log; `-f` follows it, `-a` lists all its logs. |
| `ops/stop <task>` | Stops whatever runs on a task. Its commits stay. |
| `ops/sh [-t <task>] [--as claude or codex] [-d <name>] [command]` | A command, or a shell, in the container. Runs in the main checkout by default, or in `wt/<task>` with `-t`. |
| `ops/build-image` | Builds the agent image. |
| `ops/wait [-t <seconds>] <task> ...` | Waits until nothing runs on those tasks (at most 9 minutes by default), then prints their states. |

**Keywords** for `ops/agent`. Each expands into a standard instruction; the full text is in `ops/agent`.

| Keyword | Used with | Asks the agent to |
|---|---|---|
| `plan` | architect | write `plan/<M>-tasks.md` |
| `start` | any role | do the task, run the gate, record it in STATUS.md, and request review if it touched reviewed paths |
| `continue` | any role | pick up where the last session stopped |
| `review` | reviewer | try to break the change and write approved or rejected |
| `fix` | builder-trusted or prover | answer a rejected review |
| `repair` | builder or builder-trusted | turn a red gate green without touching fixtures or rules |
| `triage` | triage | classify the gate's failures and pin them |
| `runs` | triage | run the milestone's acceptance commands and write `docs/runs/<M>.md` |

Any other text is used as the instruction itself. Text after the keyword is added to it.

**Task ids**, which `plan/<M>-tasks.md` also uses:

| Id | Meaning |
|---|---|
| `M3-plan` | The architect's planning branch for M3 |
| `M3-T4` | Task 4 of `plan/M3.md` (`M3-T4a`, `M3-T4b` if split) |
| `M3-F2` | Test-writer item 2 |
| `C1-S2` | Checkpoint step 2 |
| `M3-runs` | The acceptance record |

**Where things are.** Logs are in `~/.achates-logs/<task>/`, on the host only. Each role has its own home volume, `achates-home-<role>` (for example `achates-home-reviewer`), so no role can read another role's sessions; Docker creates each one the first time the role runs, and the first `-i` session of a role may ask Claude Code's one-time setup questions. `achates-home-claude` and `achates-home-ops` serve `ops/sh`, `achates-home-codex` holds a Codex login if you ever use one, and `achates-cache` (Gradle, elan and Achates results) is shared. Credentials are in `~/.achates-agent.env`.

## 2. The daily loop

**Morning, about 15 minutes.**

```
cd ~/projects/codetrans/achates
ops/status
```

Then, for each worktree `ops/status` lists, act on its state. A task is done when its agent says so: agents started with `start` move the task to "Done this milestone" in the STATUS.md on their branch once its acceptance command and `make gate` pass. Every session's log ends with an `== exit` line.

| State | Meaning | Command |
|---|---|---|
| `RUNNING` | an agent, a review round, or an `ops/sh -t` command is running on it | wait; `ops/logs <task> -f` to watch |
| `done` | its STATUS.md lists it under "Done this milestone" | `ops/finish -d <task>` |
| `part way` | still under "Tasks in progress", usually with a note of where it stopped | `ops/agent -d <role> <task> continue` |
| `not done` | started with `start`, ended without saying done (often with no commits) | read `ops/logs <task>`; `continue`, or `start` again if it has +0 commits |
| `failed (…)` | the last session exited with an error, or Claude reported one (turns, budget) | read `ops/logs <task>`, fix the cause (quota, login), then `continue` (or `start` if +0 commits) |
| `stopped`, `timed out` | ended by `ops/stop`, or by the 8-hour limit | `ops/agent -d <role> <task> continue` |
| `ended` | a one-off session (an instruction, `triage`, `runs`) exited normally | read the end of its log; if it did what you asked, `ops/finish -d <task>` |
| `idle` | no record of how its last session ended (started before this version of ops/, or the machine restarted) | check its STATUS.md and log by hand |

`ops/finish` refuses `part way`, `not done`, `failed`, `stopped` and `timed out`, printing the command to run instead. When it stops later, it says why:

| `ops/finish` stopped with | Command |
|---|---|
| "review was rejected three times" | read `docs/reviews/<task>.md`, then §6 |
| "gate is red" | `ops/agent triage <task> triage`, then `ops/agent <role> <task> repair`, then `ops/finish -d <task>` |

And for an item under "Needs a human" or "Blockers" on main: decide it, then §6.

Then start the day's new work, listed under each day below in numbered steps (§4 explains the step labels). Don't paste a whole day at once: a launch whose input is not merged yet starts from an old main.

**Evening, about 5 minutes.** Run `ops/status`, finish what is done, and start anything that can run overnight.

**Rules of thumb**

- Run at most three builder or test-writer sessions at once (two during M0 and M1). Reviews and triage run alongside them.
- Every session counts against your one Claude account. With a subscription token, the Opus and Fable sessions use its limits fastest; a session that hits a limit fails, and `ops/status` shows `failed`. Wait for the limit to reset, then `continue` it. If that happens often, run fewer sessions at once, or use an API key with `ACHATES_MAX_USD` set.
- A milestone's fixture branches (`<M>-F*`) merge after the implementation they test. If one's gate is red after that, triage it: the fixture found a bug, or the fixture is wrong.
- A task tagged [trusted] always goes through `ops/finish`, never straight to `ops/merge`.
- When a day's work finishes early, start the next day's; when it slips, the schedule slips. Agents usually beat the estimates on plumbing and miss them on trusted code.
- Read `plan/<M>-tasks.md` when the architect writes it: ten minutes that prevent a week of drift.

### Driving from a Claude Code or Codex session

You can run this runbook from a Claude Code or Codex session instead of typing the commands, and still control every step. The session acts as the operator (`agents/operator.md`). For each step it shows the exact commands, runs them only when you say go, reports what happened, and stops. In between you can ask it anything: a task's diff, a log, why something failed, what the next step depends on.

**Claude Code.** Once, from the repository root, let read-only commands run without asking:

```
cp ops/claude-operator-settings.json .claude/settings.local.json
```

`ops/status`, `ops/logs`, `ops/wait` and read-only git then run without a prompt. Everything that changes something (`ops/agent`, `ops/finish`, `ops/stop`, `ops/sh`, commits) still asks you, and pushing, `--no-verify`, `rm -rf`, the promise approval and edits under `wt/` are refused. Open Claude Code on the repository root, on this machine (terminal, IDE or desktop app), and use `/runbook`:

```
/runbook                                  # where things stand, and the next step
/runbook day 1                            # propose Day 1, step 1
/runbook preview day 2                    # what Day 2 will run and ask of you; runs nothing
/runbook show M0-T2                       # a task's state, commits, diff summary and log
/runbook keep going until the end of Day 2
```

Then talk to it: "go", "wait for M0-T2 and M0-T3", "why did M0-T4 fail?", "show me the test-writer tasks in the plan".

**Codex.** Open it on the repository root with `codex -s workspace-write -a on-request`, and start with: "Read agents/operator.md and act as the operator, step by step. Where are we?" Codex asks you before any command that needs Docker or writes outside the repository, which covers every `ops/` command that changes something.

A session kills any command that outlives its time limit, so the operator starts every agent and every finish in the background (`-d`) and waits with `ops/wait`, even where §4 runs them in the foreground. The order stays the same. For a conversation with an agent (`ops/agent -i`), use your own terminal.

**Either way,** the session stops for the promise approvals, "Needs a human" items, changes to governance files, anything that throws work away, and repeated failures. To pick up later, continue the session (`claude --continue`, `/resume`, or `codex resume`) or open a new one and ask where things stand; it works it out from main and `ops/status`.

## 3. Day 0 — set up the machine (once, about an hour)

**1. Docker, with BuildKit, runnable without sudo.**

```
docker run --rm hello-world && docker buildx version     # already installed? then skip to step 2
```

If Docker is missing, install it from Ubuntu's packages:

```
sudo apt-get update && sudo apt-get install -y docker.io docker-buildx
sudo usermod -aG docker "$USER"      # then log out and in again
```

If Docker came from Docker's own repository (`download.docker.com`), `docker.io` conflicts with it. Keep what you have and, if `docker buildx version` fails, run `sudo apt-get install -y docker-buildx-plugin`.

**2. The repository.**

```
mkdir -p ~/projects/codetrans && cd ~/projects/codetrans
unzip ~/Downloads/achates-v2.zip && mv achates-v2 achates && cd achates
chmod +x ops/* scripts/*.sh scripts/hooks/*
git init -b main
git add -A && git commit -m "M0: plan: revision 2" --trailer "Role: human"
git config core.hooksPath "$PWD/scripts/hooks"
```

The hooks start working from the next commit: an agent's commit gets its `Role:` trailer, out-of-role files are refused, and `make t0` runs.

**3. The agent image.** It has JDK 21, Node 22, Claude Code, the Codex CLI, git, make and jq.

```
ops/build-image
```

**4. Log in to Claude, once.** Use a subscription token or an API key:

```
ops/sh --as claude claude setup-token        # open the URL, paste the code; it prints a token
printf 'CLAUDE_CODE_OAUTH_TOKEN=%s\n' '<the token>' >> ~/.achates-agent.env
#   or instead: printf 'ANTHROPIC_API_KEY=%s\n' '<key>' >> ~/.achates-agent.env
chmod 600 ~/.achates-agent.env
```

Every role uses this login. Codex needs none unless you move a role to it (§6).

**5. The models.** `agents/models.toml` puts every role on Claude Code: `fable` for the reviewer; `opus` for the architect, the prover and the promise second opinion; `sonnet` for the trusted builder, the builder, the test writer and triage (decision M0-decide). Each alias runs the newest model of its family, and the smoke test in step 7 tries each one. If your account lacks a model, move that role up a tier (never down, for trusted work), keep every checking role off the model of the work it checks, and commit: `git commit -am "M0: agents: models" --trailer "Role: human"`.

**6. Lean's installer, into the shared cache.** The toolchain itself arrives with the first `lake build`.

```
ops/sh bash -c 'curl -sSf https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh | sh -s -- -y --no-modify-path --default-toolchain none'
```

**7. Smoke test, one session per model.** This changes nothing; the worktrees are removed after.

```
ops/agent architect Z-smoke1 "Reply with your role's name, your model, and the first line of CLAUDE.md. Change nothing."
ops/agent builder-trusted Z-smoke2 "Reply with your role's name, your model, and the first line of CLAUDE.md. Change nothing."
ops/agent builder Z-smoke3 "Reply with your role's name, your model, and the first line of CLAUDE.md. Change nothing."
ops/agent triage Z-smoke4 "Reply with your role's name, your model, and the first line of CLAUDE.md. Change nothing."
ops/status
for t in Z-smoke1 Z-smoke2 Z-smoke3 Z-smoke4; do git worktree remove --force wt/$t; git branch -D $t; done
```

Each session should answer; its log ends with `== result: success` and `== exit 0`, and `ops/status` shows all four as `ended`. If one fails, its log says why (authentication, model name, usage limit, network).

**Optional settings**, as environment variables on the host:

- `ACHATES_DOCKER_ARGS="--memory=8g --cpus=4"` limits each container.
- `ACHATES_TIMEOUT=4h` caps a session (the default is 8h).
- `ACHATES_MAX_USD=20` caps a Claude session's spend when you use an API key.

## 4. The schedule

Day numbers are working days. Every day starts with the morning loop in §2; each day below lists what is new that day, in numbered steps. Each step says how to run its lines:

| Step says | How to run it |
|---|---|
| **wait** | Foreground commands. Paste them together or one at a time; each waits for the one before, and the step is done when your prompt returns. |
| **read** | Stop and look before you go on. |
| **background** | Launches with `-d`. Paste them together; they return at once and the agents keep working. |
| **later** | When `ops/status` shows those tasks `done`. Paste together; `ops/finish` refuses any that are not, and prints what to run instead. |

A **wait** step that merges something (`ops/finish <task>`) is there because the next launch needs it on main. If `ops/status` no longer lists that task, it is already merged: skip the line. When you are ahead, start the next day's steps; when a task runs long, its dependents wait and the schedule slips.

---

### M0 — bootstrap, spikes, tooling (Days 1–4)

**Day 1**

```
# 1. wait: the architect writes the plan (a few minutes)
ops/agent architect M0-plan plan "Also do M0-T1 (versions) and M0-T11 (models and flags) in this session."

# 2. read: the plan; to change it: ops/agent -i architect M0-plan "<what to change>"
less wt/M0-plan/plan/archive/M0-tasks.md

# 3. wait: merge it
ops/finish M0-plan

# 4. background: paste together
ops/agent -d builder M0-T2 start             # repository layout, Gradle, picocli skeleton
ops/agent -d builder M0-T3 start             # Lake package, AchatesExec and AchatesProof
ops/agent -d test-writer M0-F1 start         # tests/fixtures/CATALOG.md

# 5. later, when done: paste together
ops/finish -d M0-T2 ; ops/finish -d M0-T3 ; ops/finish -d M0-F1
```

**Day 2**

```
# 1. wait: M0-T4 needs the Lake package on main
ops/finish M0-T3

# 2. background: paste together
ops/agent -d builder-trusted M0-T4 start     # D1 spike: Java ints on BitVec
ops/agent -d builder M0-T7 start             # verification skeleton: t0, gate, deep, cache in $ACHATES_CACHE
ops/agent -d builder M0-T8 start             # promise-package make targets (the files already exist)

# 3. later, when done: paste together (M0-T4 gets a review first)
ops/finish -d M0-T4 ; ops/finish -d M0-T7 ; ops/finish -d M0-T8
```

**Day 3**

```
# 1. background: paste together
ops/agent -d builder-trusted M0-T5 start     # D2 spike: partial_fixpoint, or the fuel fallback
ops/agent -d builder M0-T9 start             # make bootstrap
ops/agent -d builder M0-T10 start            # docs skeletons
ops/agent -d test-writer M0-F2 start         # fixture-format check

# 2. later, when done: paste together
ops/finish -d M0-T5 ; ops/finish -d M0-T9 ; ops/finish -d M0-T10 ; ops/finish -d M0-F2
```

**Day 4**

```
# 1. wait: in order (M0-T6 needs M0-T5 on main; each line waits for the previous)
ops/finish M0-T5
ops/agent builder-trusted M0-T6 start        # D3 spike: jstep
ops/finish M0-T6
ops/agent triage M0-runs runs                # acceptance record: docs/runs/M0.md
ops/finish M0-runs

# 2. read: the gate twice (the second run must take under 30 s), then the record
ops/gate main && ops/gate main
less docs/runs/M0.md docs/decisions.md       # D0–D3 decided? loops: partial_fixpoint or fuel?
```

---

### M1 — walking skeleton: straight-line int/long end to end (Days 5–12)

**Day 5**

```
# 1. wait
ops/agent architect M1-plan plan

# 2. read, then merge
less wt/M1-plan/plan/archive/M1-tasks.md
ops/finish M1-plan

# 3. background: paste together
ops/agent -d builder M1-T1 start             # IR schema and validator
ops/agent -d builder-trusted M1-T3 start     # Java operations in AchatesExec
ops/agent -d test-writer M1-F1 start         # conformance cases
```

**Day 6**

```
# 1. wait: M1-T2 needs M1-T1 on main
ops/finish M1-T1

# 2. background
ops/agent -d builder-trusted M1-T2 start     # ASM lifter

# 3. later, when done
ops/finish -d M1-T3
```

**Day 7**

```
# 1. wait: M1-T4 needs M1-T3 on main
ops/finish M1-T3

# 2. background: paste together
ops/agent -d builder M1-T4 start             # value format, Bridge/Json.lean
ops/agent -d builder M1-T8 start             # generator v0
ops/agent -d test-writer M1-F2 start         # JVMS fixtures
```

**Day 8**

```
# 1. wait: M1-T5 and M1-T6 need these on main
ops/finish M1-T2
ops/finish M1-T4

# 2. background: paste together
ops/agent -d builder M1-T5 start             # conformance harness
ops/agent -d builder-trusted M1-T6 start     # emitter
ops/agent -d test-writer M1-F3 start         # Java-to-Rust pitfall fixtures

# 3. later, when done
ops/finish -d M1-T8
```

**Day 9**

```
# 1. wait: M1-T7 needs the emitter on main
ops/finish M1-T6

# 2. background
ops/agent -d builder M1-T7 start             # jvm-run server, run, diff, affected, determinism, bin/achates

# 3. later, when done: M1-T5 first, then the conformance cases that need it
ops/finish M1-T5
ops/finish -d M1-F1
```

**Day 10**

```
# 1. background
ops/agent -d test-writer M1-F4 start         # first planted-bug entries

# 2. later, when M1-T7 is done: merge it, then the fixtures that need it
ops/finish M1-T7
ops/finish -d M1-F2 ; ops/finish -d M1-F3
```

**Day 11**

```
# 1. background
ops/agent -d builder M1-T9 start             # docs/testing.md

# 2. wait: a full gate on a fresh branch from main, then fixes if it found any
ops/agent triage M1-check triage
ops/agent builder-trusted M1-check repair    # only if triage listed failures (builder, if only untrusted code is at fault)
ops/finish M1-check

# 3. later, when done: paste together
ops/finish -d M1-F4 ; ops/finish -d M1-T9
```

**Day 12**

```
# 1. wait
ops/agent triage M1-runs runs
ops/finish M1-runs

# 2. read: every "Done when" item met?
less docs/runs/M1.md
```

---

### M2 — control flow, loops, recursion; ECJ and kotlinc (Days 13–22)

**Day 13**

```
# 1. wait
ops/agent architect M2-plan plan

# 2. read, then merge
less wt/M2-plan/plan/archive/M2-tasks.md
ops/finish M2-plan

# 3. background: paste together
ops/agent -d builder M2-T4 start             # ECJ and kotlinc in the fixture build
ops/agent -d builder-trusted M2-T1 start     # lifter: branches and switches
ops/agent -d test-writer M2-F1 start         # Java tricky-source fixtures
```

**Day 14**

```
# 1. wait: the structurer needs the lifter on main
ops/finish M2-T1

# 2. background: paste together
ops/agent -d builder-trusted M2-T2 start     # structuring
ops/agent -d test-writer M2-F2 start         # Kotlin tricky source

# 3. later, when done
ops/finish -d M2-T4
```

**Day 15**

```
# 1. background: paste together (M2-T2 keeps working)
ops/agent -d builder M2-T5 start             # generator: loops, recursion, Kotlin output
ops/agent -d test-writer M2-F3 start         # recursion fixtures
```

**Day 16**

```
# 1. later, when M2-T2 is done (review rounds follow)
ops/finish -d M2-T2
```

**Day 17**

```
# 1. wait: the loop emitter needs the structurer on main
ops/finish M2-T2

# 2. background: paste together
ops/agent -d builder-trusted M2-T3 start     # emitter: loops
ops/agent -d test-writer M2-F4 start         # planted bugs: structurer, emitter
```

**Day 18**

```
# 1. later, when done (M2-T3 keeps working)
ops/finish -d M2-T5
```

**Day 19**

```
# 1. later, when done
ops/finish -d M2-T3
```

**Day 20**

```
# 1. wait: the fixtures need the whole control-flow work on main
ops/finish M2-T3

# 2. background: paste together
ops/finish -d M2-F1 ; ops/finish -d M2-F2 ; ops/finish -d M2-F3
# a red gate on one of them: ops/agent triage <task> triage, then ops/agent builder-trusted <task> repair, then ops/finish -d <task>
```

**Day 21**

```
# 1. wait
ops/agent architect M2-D1 "Record in docs/decisions.md whether loops use partial_fixpoint or fuel, with the evidence from M0 and this milestone's gate runs. Commit."
ops/finish M2-D1

# 2. later, when done
ops/finish -d M2-F4
```

**Day 22**

```
# 1. wait
ops/agent triage M2-T6 runs
ops/finish M2-T6

# 2. read
less docs/runs/M2.md
```

---

### M3 — arrays, ownership v1, heap-shape monitor, promise package v1 (Days 23–32)

**Day 23**

```
# 1. wait
ops/agent architect M3-plan plan "Split task 3 into M3-T3a (write this milestone's rules into docs/ownership.md, no code) and M3-T3b (the checker), so the test writer can start from the rules."

# 2. read, then merge
less wt/M3-plan/plan/archive/M3-tasks.md
ops/finish M3-plan

# 3. background: paste together
ops/agent -d builder-trusted M3-T3a start    # ownership rules for arrays, as text
ops/agent -d builder-trusted M3-T2 start     # JArray and narrow types in AchatesExec
ops/agent -d builder M3-T5 start             # heap-shape monitor
```

**Day 24**

```
# 1. wait: the test writer needs the rules on main (the reviewer reads them first)
ops/finish M3-T3a

# 2. background: paste together
ops/agent -d test-writer M3-F1 start         # ownership fixtures, from the rules
ops/agent -d builder-trusted M3-T1 start     # lifter: arrays

# 3. later, when done
ops/finish -d M3-T2
```

**Day 25**

```
# 1. wait: the checker needs the lifter, the evidence runner needs the monitor
ops/finish M3-T1
ops/finish M3-T5

# 2. background: paste together
ops/agent -d builder-trusted M3-T3b start    # checker v1
ops/agent -d builder M3-T6 start             # evidence runner
```

**Day 26**

```
# 1. background: paste together
ops/agent -d builder M3-T7 start             # exhaustive small-type conformance
ops/agent -d test-writer M3-F2 start         # byte, char and bounds
```

**Day 27**

```
# 1. background: paste together
ops/agent -d builder-trusted M3-T4 start     # emitter: updated arrays
ops/agent -d builder M3-T8 start             # generator: arrays
ops/agent -d test-writer M3-F3 start         # Kotlin arrays

# 2. later, when done
ops/finish -d M3-T6
```

**Day 28**

```
# 1. background: paste together
ops/agent -d architect M3-T9 start           # promise package v1 draft
ops/agent -d test-writer M3-F4 start         # planted bugs

# 2. later, when done: paste together (M3-T3b gets review rounds)
ops/finish -d M3-T3b ; ops/finish -d M3-T7
```

**Day 29**

```
# 1. wait: the fixtures need the checker and the emitter on main
ops/finish M3-T3b
ops/finish M3-T4

# 2. background: paste together
ops/finish -d M3-T8 ; ops/finish -d M3-F1 ; ops/finish -d M3-F2 ; ops/finish -d M3-F3 ; ops/finish -d M3-F4
# a red gate on a fixture branch: ops/agent triage <task> triage, then ops/agent builder-trusted <task> repair, then ops/finish -d <task>
```

**Day 30 — the two reviews of the promise package** (M3-T10 runs on the M3-T9 branch)

```
# 1. wait: when M3-T9 is done; in order
ops/agent reviewer M3-T9 "Promise-package review v1: follow the promise-package section of your role prompt and write docs/reviews/promise-v1.md."
ops/agent promise-second-opinion M3-T9 "Promise-package review v1, second opinion: follow the promise-package section of your role prompt and write docs/reviews/promise-v1-second.md. Do not read docs/reviews/promise-v1.md."
ops/finish M3-T9
```

**Day 31 — you approve promise package v1** (one to two hours)

```
# 1. read: the package and both reviews
less docs/promise/soundness.md docs/promise/assumptions.md docs/promise/same-behavior.md docs/promise/licenses.md
less docs/reviews/promise-v1.md docs/reviews/promise-v1-second.md
# want changes? ops/agent architect M3-T9b "Revise the promise package: <what>." Then repeat Day 30 on M3-T9b.

# 2. wait: approve (proof-templates.md stays DRAFT until M8: answer y), then commit
scripts/approve-promise.sh
git add docs/promise/APPROVED.lock
git commit -m "M3: promise: approve v1" --trailer "Role: human"
ops/gate main                                # the gate now enforces the lock
```

**Day 32**

```
# 1. wait
ops/agent triage M3-runs runs
ops/finish M3-runs

# 2. read
less docs/runs/M3.md
```

---

### M4 — objects, calls, full ownership checker, near-miss, `achates scan` (Days 33–47)

**Day 33**

```
# 1. wait
ops/agent architect M4-plan plan "Split task 3 into M4-T3a (the rules for objects and calls in docs/ownership.md, no code, first) and M4-T3b (the fixture names and evidence kinds for every rule, last)."

# 2. read, then merge
less wt/M4-plan/plan/archive/M4-tasks.md
ops/finish M4-plan

# 3. background: paste together
ops/agent -d builder-trusted M4-T3a start    # rules for objects and calls
ops/agent -d builder M4-T6 start             # evidence: shared-vs-copied, static-write
ops/agent -d builder M4-T8 start             # public-program adapter
```

**Day 34**

```
# 1. wait: the test writer needs the rules on main
ops/finish M4-T3a

# 2. background: paste together
ops/agent -d test-writer M4-F1 start         # 50+ ownership fixtures; continue it each day until done
ops/agent -d builder-trusted M4-T1 start     # objects
```

**Day 35**

```
# 1. later, when done: paste together (M4-T1 and M4-F1 keep working)
ops/finish -d M4-T6 ; ops/finish -d M4-T8
```

**Day 36**

```
# 1. background
ops/agent -d builder M4-T5 start             # generator: classes, near-miss mode

# 2. later, when done
ops/finish -d M4-T1
```

**Day 37**

```
# 1. wait: calls build on objects; public programs need the adapter
ops/finish M4-T1

# 2. background: paste together
ops/agent -d builder-trusted M4-T2 start     # calls, summaries, dispatch; the largest task
ops/agent -d test-writer M4-F2 start         # public programs
```

**Day 38**

```
# 1. background (M4-T2 keeps working)
ops/agent -d builder M4-T7 start             # achates scan
```

**Day 39**

```
# 1. later, when done (M4-T2 keeps working)
ops/finish -d M4-F2
```

**Day 40**

```
# 1. later, when done: paste together (M4-T2 gets review rounds)
ops/finish -d M4-T2 ; ops/finish -d M4-T5
```

**Day 41**

```
# 1. background
ops/agent -d builder-trusted M4-T4 start     # emitter and bridge: structures

# 2. later, when done
ops/finish -d M4-T7
```

**Day 42**

```
# 1. wait: the ownership fixtures need the full checker and the emitter on main
ops/finish M4-T2
ops/finish M4-T4

# 2. background
ops/finish -d M4-F1
# a red gate: ops/agent triage M4-F1 triage. A tool bug: ops/agent builder-trusted M4-F1 repair, then ops/finish -d M4-F1.
# A fixture the tool disagrees with goes to the reviewer (§6, "A fixture and the tool disagree").
```

**Day 43**

```
# 1. background (and any repairs from Day 42)
ops/agent -d test-writer M4-F3 start         # pitfalls with objects
```

**Day 44 — the whole-checker review**

```
# 1. wait: the reviewer tries to break the checker
ops/agent reviewer M4-checker "Review the whole checker (frontend/own) against docs/ownership.md and PLAN.md §7, as your role prompt describes. File every find under tests/fixtures/review/M4-checker/. Write docs/reviews/M4-checker.md whose first line is status: rejected (round 1) if any of your fixtures fails, else status: approved. Commit."

# 2. background: paste together
ops/finish -d M4-checker                     # fixes, re-review, merge
ops/agent -d test-writer M4-F4 start         # planted bugs: checker, emitter
```

**Day 45**

```
# 1. background
ops/agent -d builder-trusted M4-T3b start    # fixture names and evidence per rule

# 2. later, when done
ops/finish -d M4-F3
```

**Day 46**

```
# 1. later, when done: paste together
ops/finish -d M4-T3b ; ops/finish -d M4-F4
```

**Day 47**

```
# 1. wait
ops/agent triage M4-T9 runs
ops/finish M4-T9

# 2. read: the record and a scan report (use the classpath M4 set up)
less docs/runs/M4.md
ops/sh bash -c 'achates scan --classpath build/fixtures --all --report /tmp/scan.md && cat /tmp/scan.md' | less
```

---

### M5 — constants, JDK models, externals, mutation harness (Days 48–55)

**Day 48**

```
# 1. wait
ops/agent architect M5-plan plan

# 2. read, then merge
less wt/M5-plan/plan/M5-tasks.md
ops/finish M5-plan

# 3. background: paste together
ops/agent -d builder-trusted M5-T2 start     # JDK models
ops/agent -d builder M5-T5 start             # mutation harness
ops/agent -d test-writer M5-F1 start         # JDK model cases
```

**Day 49**

```
# 1. background: paste together
ops/agent -d builder-trusted M5-T1 start     # clinit constants
ops/agent -d builder M5-T3 start             # conformance for JDK models
```

**Day 50**

```
# 1. background: paste together
ops/agent -d builder M5-T4 start             # generator: constants, JDK calls
ops/agent -d test-writer M5-F2 start         # constant tables

# 2. later, when done
ops/finish -d M5-T2
```

**Day 51**

```
# 1. background
ops/agent -d test-writer M5-F3 start         # complete the planted-bug catalog

# 2. later, when done
ops/finish -d M5-T1
```

**Day 52**

```
# 1. later, when done: paste together
ops/finish -d M5-T3 ; ops/finish -d M5-T4 ; ops/finish -d M5-T5 ; ops/finish -d M5-F1 ; ops/finish -d M5-F2
```

**Day 53**

```
# 1. wait: needs the mutation harness on main; in order
ops/sh -t M5-smoke bash -c 'achates mutate --targets runtime --tier quick --report docs/runs/M5-mutate-smoke.md'
ops/agent triage M5-smoke "Commit docs/runs/M5-mutate-smoke.md and note in STATUS.md whether the harness report has what C1 needs. Commit."
ops/finish M5-smoke

# 2. later, when done
ops/finish -d M5-F3
```

**Day 54**

```
# slack: finish, continue and repair whatever ops/status shows
```

**Day 55**

```
# 1. wait
ops/agent triage M5-T6 runs
ops/finish M5-T6

# 2. read
less docs/runs/M5.md
```

---

### C1 — first deep run and planted-bug analysis (Days 56–58)

**Day 56**

```
# 1. wait: in order
ops/agent architect C1-plan plan
ops/finish C1-plan
ops/agent triage C1-S1 "C1 step 1: record the trusted components (lift, structure, own, emit, AchatesExec, JDK models) and their current hashes in verified/. Commit."
ops/finish C1-S1

# 2. background, in the evening: the deep run, unattended overnight
ops/sh -t C1-S2 -d C1-S2 bash -c 'make deep 2>&1 | tee docs/runs/C1-deep.log'
```

**Day 57**

```
# 1. read: has the deep run finished?
ops/logs C1-S2

# 2. wait: in order
ops/agent triage C1-S2 "C1 step 2 ran overnight; its output is docs/runs/C1-deep.log. Commit it. For every mismatch or violation in it: shrink it, classify it (PLAN §9.6), pin the shrunk case, and list it under 'Failures under triage' in STATUS.md with the role that should fix it. Commit."
ops/agent builder-trusted C1-S2 repair       # only if triage listed failures in trusted code

# 3. background
ops/finish -d C1-S2

# 4. background, in the evening: planted bugs, both tiers, overnight
ops/sh -t C1-S3 -d C1-S3 bash -c 'achates mutate --targets all --tier quick --report docs/runs/C1-mutate-quick.md && achates mutate --targets all --tier deep --report docs/runs/C1-mutate-deep.md'
```

**Day 58**

```
# 1. wait: the mutation reports go on main first
ops/agent triage C1-S3 "C1 step 3 ran overnight: docs/runs/C1-mutate-quick.md and docs/runs/C1-mutate-deep.md. Commit both, and write into docs/runs/C1.md the kill rate per tier and component and the list of survivors. Commit."
ops/finish C1-S3

# 2. background: paste together
ops/agent -d test-writer C1-S4 "C1 step 4: for every surviving planted bug in docs/runs/C1.md outside the Lean definitions, add a targeted case that catches it (tests/fixtures or conformance/cases). Commit."
ops/agent -d prover C1-S3p "C1 step 3: for each surviving planted bug in the Lean definitions listed in docs/runs/C1.md, prove the changed definition equal to the original in mutation/equivalent/<name>.lean, or list it under 'Findings' in STATUS.md as a test gap. Commit."

# 3. later, when both are done: wait, in order
ops/finish C1-S4
ops/finish C1-S3p
ops/sh -t C1-S6 bash -c 'make deep AFFECTED=1 2>&1 | tee docs/runs/C1-deep-affected.log'
ops/agent triage C1-S6 "C1 steps 5 and 6: docs/runs/C1-deep-affected.log re-verified what changed. Commit it; complete docs/runs/C1.md (mismatches by component, what the heap monitor caught that the differential run missed, the quick-set size needed for 90 percent). Commit."
ops/finish C1-S6
ops/agent architect C1-S7 "C1 step 7: apply the decision rule in PLAN.md §13 to the bugs and survivors in docs/runs/C1.md and record whether M12 moves up, in docs/decisions.md and STATUS.md. Commit."
ops/finish C1-S7

# 4. read: the report and the M12 decision
less docs/runs/C1.md docs/decisions.md
```

---

### M6 — Kotlin (Days 59–68)

M6's tasks are split finer than these days once were (decision "M6-plan"): each trusted feature is a design step (`M6-T<k>a`: reviewer step 0, the architect's redesigns, the text) followed by its build tasks (`M6-T<k>b`, `c`, ...), and the project's machine has lanes (decision "C1-host": `T` the four fast cores for timed tiers, `L1`/`L2` light sessions, `S1`/`S2` the slow cores). The commands, the lanes and the order are in `plan/archive/M6-tasks.md`, "Commands", in three phases; run them from there, not from a copy here.

**Day 59**

```
# 1. wait
ops/agent architect M6-plan plan

# 2. read, then merge
less wt/M6-plan/plan/archive/M6-tasks.md
ops/finish M6-plan

# 3. phase A of plan/archive/M6-tasks.md "Commands": may start beside C1 (step 0s, the texts on their branches,
#    the intrinsics catalog M6-T5, the test writer's M6-F1, F2, F4, F5, the promise draft M6-P1);
#    nothing of it merges before C1 closes but plans
```

**After C1's step 3:** phase B (the first build tasks on their branches, M6-T8's budgets on the new machine).

**At C1's close:** phase C, beginning with `M6-S1` (the switch: the milestone token, the waiting lines, C1's gaps), then the first merge window, one `ops/finish` at a time, nothing beside it; then the build tasks in the order of `plan/archive/M6-tasks.md`, "Order".

**Day 67**

```
# 1. wait, only if task 4 (sealed hierarchies) is still open
ops/agent architect M6-D1 "Decide whether sealed-hierarchy support finishes now or moves to M11 (plan/archive/M6-tasks.md, M6-D1); record it in docs/decisions.md and STATUS.md. Commit."
ops/finish M6-D1
```

**Day 68**

```
# 1. wait
ops/agent triage M6-T7 runs
ops/finish M6-T7

# 2. read
less docs/runs/M6.md
```

---

### M7 — real-world libraries (Days 69–76)

**Day 69**

```
# 1. wait
ops/agent architect M7-plan plan "Also do M7-T1 in this session: choose the libraries and pin them in realworld/libs.toml. Split task 5 into M7-T5a (the relaxed rule in docs/ownership.md and a decision entry, no code) and M7-T5b (the implementation)."

# 2. read: the plan and the chosen libraries, then merge
less wt/M7-plan/plan/archive/M7-tasks.md wt/M7-plan/realworld/libs.toml
ops/finish M7-plan

# 3. background
ops/agent -d builder M7-T2 start             # eval-corpus and scan reports
```

**Day 70**

```
# 1. wait: the corpus run needs eval-corpus on main
ops/finish M7-T2

# 2. background: the quick corpus run
ops/sh -t M7-quick -d M7-quick bash -c 'achates eval-corpus --libs realworld/libs.toml --profile quick --report docs/runs/M7-quick.md 2>&1 | tee docs/runs/M7-quick.log'
```

**Day 71**

```
# 1. wait: when the quick run is done (ops/logs M7-quick); in order
ops/agent triage M7-quick "The quick corpus run finished: docs/runs/M7-quick.md and docs/runs/M7-quick.log. Commit both. Classify every mismatch or monitor violation (PLAN §9.6), pin the shrunk cases, and list them in STATUS.md with the role that should fix each. Commit."
ops/agent builder-trusted M7-quick repair    # only if triage found trusted code at fault

# 2. background: paste together
ops/finish -d M7-quick
ops/agent -d test-writer M7-F1 start         # promote the shrunk cases to fixtures
```

**Day 72**

```
# 1. background, in the evening: the deep corpus pass overnight
ops/sh -t M7-T3 -d M7-T3 bash -c 'achates eval-corpus --libs realworld/libs.toml --profile deep --report docs/runs/M7-deep.md 2>&1 | tee docs/runs/M7-deep.log'
```

**Day 73**

```
# 1. wait: in order
ops/agent triage M7-T3 "The deep corpus pass finished: docs/runs/M7-deep.md and docs/runs/M7-deep.log. Commit both. Classify every mismatch or monitor violation, pin the shrunk cases, list them in STATUS.md. Commit."
ops/agent builder-trusted M7-T3 repair       # only if triage listed failures

# 2. later, when done: paste together
ops/finish -d M7-T3 ; ops/finish -d M7-F1
```

**Day 74**

```
# 1. wait: the relaxed rule as text (PLAN §11.6), reviewed and merged first
ops/agent builder-trusted M7-T5a start
ops/finish M7-T5a

# 2. background: paste together
ops/agent -d test-writer M7-F2 start         # fixtures for the new rule, from its text
ops/agent -d builder-trusted M7-T5b start    # the implementation
```

**Day 75**

```
# 1. wait: when M7-T5b is done (review rounds follow)
ops/finish M7-T5b

# 2. background: paste together
ops/finish -d M7-F2
ops/sh -t M7-S5 -d M7-S5 bash -c 'make deep AFFECTED=1 2>&1 | tee docs/runs/M7-deep-affected.log'

# 3. later, when the focused deep run is done (ops/logs M7-S5)
ops/agent triage M7-S5 "Commit docs/runs/M7-deep-affected.log and list any failure in STATUS.md. Commit."
ops/finish M7-S5
```

**Day 76**

```
# 1. wait: in order
ops/agent architect M7-T4 start "Also do M7-T6 in this session: apply the M12 decision rule in PLAN.md §13 again with the corpus data."
ops/finish M7-T4
ops/agent triage M7-runs runs
ops/finish M7-runs

# 2. read
less docs/m7_corpus.md docs/runs/M7.md
```

---

### M8 — proof support, proof regression suite, final promise package (Days 77–84)

**Day 77**

```
# 1. wait
ops/agent architect M8-plan plan "Task 2a (the templates) and task 5 (the final promise package) share one branch, M8-T5. Task 2b (scripts/check-proof-statements.sh) is a builder task. Split task 3 into M8-T3a to M8-T3e, two theorems each."

# 2. read, then merge
less wt/M8-plan/plan/M8-tasks.md
ops/finish M8-plan

# 3. background: paste together
ops/agent -d architect M8-T5 "Do M8 task 2a on this branch: write docs/promise/proof-templates.md as plan/M8.md describes. Commit. Task 5 follows later on this same branch."
ops/agent -d builder M8-T4 start             # make proofs, axiom audit
ops/agent -d test-writer M8-F1 start         # theorem targets in tests/fixtures/proof-targets.md
```

**Day 78**

```
# 1. background: paste together
ops/agent -d builder-trusted M8-T1 start     # AchatesProof: lemmas, jstep
ops/agent -d builder M8-T6 start             # counterexample helper
ops/agent -d builder M8-T2b start            # statement check script
```

**Day 79**

```
# 1. later, when done: paste together (M8-T1 keeps working)
ops/finish -d M8-T4 ; ops/finish -d M8-T6 ; ops/finish -d M8-T2b ; ops/finish -d M8-F1
```

**Day 80 — provers start from the template branch**

```
# 1. wait: the lemmas on main, then into the template branch (nothing may be running on M8-T5)
ops/finish M8-T1
git -C wt/M8-T5 merge --no-edit main

# 2. background: paste together
ops/agent -d -b M8-T5 prover M8-T3a start
ops/agent -d -b M8-T5 prover M8-T3b start
ops/agent -d -b M8-T5 prover M8-T3c start
```

**Day 81**

```
# 1. background: paste together
ops/agent -d -b M8-T5 prover M8-T3d start
ops/agent -d -b M8-T5 prover M8-T3e start

# 2. later, as each prover is done: review its statements without merging (they merge after Day 83)
ops/finish -r M8-T3a
ops/finish -r M8-T3b
ops/finish -r M8-T3c
ops/finish -r M8-T3d
ops/finish -r M8-T3e
```

**Day 82 — the final package and its two reviews**

```
# 1. wait: in order
ops/agent architect M8-T5 "Do M8 task 5 on this branch: reconcile docs/promise/soundness.md and assumptions.md with what M4 to M7 actually emit, and write the summary of changes since v1 for the person approving. Commit."
v1=$(git log -1 --format=%h main -- docs/promise/APPROVED.lock)
ops/agent reviewer M8-T5 "Promise-package review final: follow the promise-package section of your role prompt, starting from git diff $v1 -- docs/promise/, and write docs/reviews/promise-final.md."
ops/agent promise-second-opinion M8-T5 "Promise-package review final, second opinion: follow the promise-package section of your role prompt, starting from git diff $v1 -- docs/promise/, and write docs/reviews/promise-final-second.md. Do not read docs/reviews/promise-final.md."
```

**Day 83 — you approve the final package, on its branch** (about an hour)

```
# 1. read: everything that changed since v1, and both reviews
cd wt/M8-T5
git diff "$(git log -1 --format=%H main -- docs/promise/APPROVED.lock)" -- docs/promise/
less docs/reviews/promise-final.md docs/reviews/promise-final-second.md

# 2. wait: approve on the branch, then merge it and the proofs
scripts/approve-promise.sh
git add docs/promise/APPROVED.lock
git commit -m "M8: promise: approve final" --trailer "Role: human"
cd ~/projects/codetrans/achates
ops/finish M8-T5
for t in M8-T3a M8-T3b M8-T3c M8-T3d M8-T3e; do ops/finish $t; done
```

**Day 84**

```
# 1. wait: in order
ops/agent triage M8-runs runs
ops/finish M8-runs
ops/agent architect M8-D1 "Answer open questions 1 and 2 of PLAN.md §16 in docs/decisions.md, using the proof regression suite. Commit."
ops/finish M8-D1
```

If C1 or M7 moved M12 up, plan it next (`ops/agent architect M12-plan plan`); C2 follows it (M9 is after v1: the person, 2026-10-31).

---

### M9 — Aeneas bridge (after C3: the person, 2026-10-31; skip it here)

**Day 85**

```
# 1. wait
ops/agent architect M9-plan plan

# 2. read, then merge
less wt/M9-plan/plan/M9-tasks.md
ops/finish M9-plan

# 3. background
ops/agent -d builder-trusted M9-T1 start "Fetch the Mathlib cache first (lake exe cache get in bridges/aeneas) so nothing compiles Mathlib."
```

**Day 86**

```
# 1. background (M9-T1 keeps working)
ops/agent -d builder M9-T3 start             # CI at both Lean versions
```

**Day 87**

```
# 1. wait: the demo needs the bridge on main (-f: the trusted builder answers its review)
ops/finish -f builder-trusted M9-T1

# 2. background
ops/agent -d prover M9-T2 start              # demo theorem
```

**Day 88**

```
# 1. later, when done (M9-T2 keeps working)
ops/finish -d M9-T3
```

**Day 89**

```
# 1. wait: when M9-T2 is done; in order
ops/finish -f prover M9-T2
ops/agent architect M9-T4 start
ops/finish M9-T4
ops/agent triage M9-runs runs
ops/finish M9-runs
```

The `-f` flags matter on this milestone: both branches touch `bridges/aeneas/`, and without them `ops/finish` would pick the prover to answer M9-T1's review.

---

### C2 — release candidate v0.1 (Days 90–91)

**Day 90**

```
# 1. wait
ops/agent architect C2-plan plan
ops/finish C2-plan

# 2. background, in the evening: deep run and planted bugs overnight
ops/sh -t C2-S1 -d C2-S1 bash -c 'make deep 2>&1 | tee docs/runs/C2-deep.log; achates mutate --targets all --tier quick --report docs/runs/C2-mutate-quick.md; achates mutate --targets all --tier deep --report docs/runs/C2-mutate-deep.md'
```

The mutation run should cover only the trusted components changed since C1; ask the triage agent to list them first if the harness can't select them itself.

**Day 91**

```
# 1. wait: in order
ops/agent triage C2-S1 "C2 steps 1 and 2 ran overnight: docs/runs/C2-deep.log and docs/runs/C2-mutate-*.md. Commit them; classify any failure and list it in STATUS.md. Commit."
ops/finish C2-S1
ops/sh -t C2-S3 bash -c 'make proofs && (cd lean && lake env lean ../scripts/print_axioms.lean) && bash scripts/check-proof-statements.sh && make check-promise' 2>&1 | tail -20
ops/finish C2-S3                             # nothing to merge; removes the worktree
ops/agent triage C2-runs runs
ops/finish C2-runs
ops/agent architect C2-S6 "C2 step 6: write docs/release-0.1.md as plan/C2.md describes. Commit."
ops/finish C2-S6

# 2. read, then tag
less docs/release-0.1.md docs/runs/C2.md
git tag -a v0.1 -m "Achates v0.1"
```

Step 4 of plan/C2.md, re-running real-world methods whose callee closure changed since M7, is part of `make deep` if M7 wired the corpus into it. If not, run Day 72's command again first.

## 5. Every week

```
git gc --quiet
docker system df                             # disk used by images, volumes and build cache
# back up to a remote you control (agents never push):
git remote add backup <url>   # once
git push backup main --tags
```

## 6. When something goes wrong

| Situation | What to do |
|---|---|
| An agent runs far longer than it should | `ops/logs <task> -f` to see what it is doing. To end it: `ops/stop <task>`, then `ops/agent -d <role> <task> continue`. |
| `ops/finish`: "review was rejected three times" | Read `docs/reviews/<task>.md`. Either split the task (`ops/agent architect <M>-replan "Split <task> …"`), or drop the branch: `git worktree remove --force wt/<task>; git branch -D <task>`. The current main stays as it is. |
| `ops/merge`: "main does not merge cleanly" | Run the command it prints. The role resolves the conflict within its own paths. |
| `ops/merge`: "commits outside their role's paths" | Someone committed with `--no-verify`. Tell the role to revert those files: `ops/agent <role> <task> "Revert your changes to <paths>; they belong to <owner> (agents/paths.toml). Commit."` |
| The gate is red on main | `ops/agent triage <M>-main triage`, then `ops/agent <role> <M>-main repair`, then `ops/finish <M>-main`. |
| The gate is over its budget (its CPU over the load factor above its share, PLAN §10.3 item 8) | `ops/agent -d builder <M>-budget "make gate uses <N> CPU s over its load factor against a share of <S>. Bring it under by less work (PLAN §10.3), never by raising a budget, its share or its limit."` |
| A fixture and the tool disagree | `ops/agent reviewer <M>-finding "Decide finding <x> in STATUS.md: is the fixture or the tool wrong? If the tool, file a failing fixture under tests/fixtures/review/<M>-finding/ and write docs/reviews/<M>-finding.md with first line status: rejected (round 1); if the fixture, write status: approved and say which fixture the test writer must fix. Commit."`, then `ops/finish <M>-finding`. A wrong fixture goes back to the test writer: `ops/agent -d test-writer <M>-F<k> "Fix fixture <x> as docs/reviews/<M>-finding.md explains. Commit."` |
| "Needs a human" in STATUS.md | Decide, then record it: `ops/agent architect <M>-decide "Record this decision in docs/decisions.md and update STATUS.md: <decision>. Commit."`, then `ops/finish <M>-decide`. |
| A model is unavailable | Edit `agents/models.toml`: move the role up a tier (never down, for trusted work) and keep every checking role off the model of the work it checks. Then `git commit -am "<M>: agents: models" --trailer "Role: human"`. |
| Sessions fail on a usage limit | Nothing to change: wait for the limit to reset, then `ops/agent -d <role> <task> continue` each failed task. Run fewer at once if it keeps happening. |
| You want a second vendor (for example, if C1 shows blind spots the models share) | Log in once with `ops/sh --as codex codex login --device-auth`. In `agents/models.toml`, give the builders `vendor = "codex"` and a model from `[tiers]`, then commit with `--trailer "Role: human"`. Codex roles share the `achates-home-codex` volume, where that login lives. |
| The CLIs changed | `CLAUDE_CODE_VERSION=latest CODEX_VERSION=latest ops/build-image`, then run Day 0 step 7 again. |
| Governance files need a change (`agents/`, `ops/`, hooks, check scripts) | Edit them yourself on main and commit with `--trailer "Role: human"`. Agents may not. |
| Disk fills up | `docker builder prune`, remove finished worktrees, and clear old logs in `~/.achates-logs`. |

### Changing the plan part way through

The architect owns `plan/**`, `docs/decisions.md` and `STATUS.md`; you own `PLAN.md` and this runbook. Once a milestone's plan changes, its `plan/<M>-tasks.md` is what you follow, not the Day entries in §4: merge what a task depends on, launch the independent tasks together with `-d`, and finish them when they are done.

**Tasks within a milestone** (split, add, reorder, drop):

```
ops/agent architect M4-replan "<the change>. Update plan/archive/M4-tasks.md with dependencies, record why in docs/decisions.md, update STATUS.md. Commit."
less wt/M4-replan/plan/archive/M4-tasks.md
ops/finish M4-replan
```

**A milestone's scope** (move work to a later milestone, bring M12 forward): the same, but the architect also edits every `plan/M<n>.md` the change touches. Use `-i` to talk it through before anything is committed.

**PLAN.md itself** (goals, architecture, what is trusted, tiers): no agent may commit it. Have the architect draft the change, then make it yourself:

```
ops/agent architect plan-change-1 "Write docs/notes/plan-change-1.md: proposed edits to PLAN.md for <change>, with reasons and the milestones and tasks each edit affects. Commit."
less wt/plan-change-1/docs/notes/plan-change-1.md
ops/finish plan-change-1
$EDITOR PLAN.md
git commit -am "PLAN: <change>" --trailer "Role: human"
ops/agent architect M5-replan "PLAN.md changed (last commit; docs/notes/plan-change-1.md). Update the plan/ files it affects and STATUS.md. Commit."
ops/finish M5-replan
```

**The promise package**: the architect drafts on a branch, then the two reviews and your approval, as on Days 30 and 31. `ops/merge` refuses it otherwise.

**Work already running when the plan changes:**

| The task is | Do |
|---|---|
| still wanted, with a new scope | `ops/stop <task>`, then `ops/agent -d <role> <task> continue "Scope changed: <what>. See plan/<M>-tasks.md."` |
| no longer wanted | `ops/stop <task>`, then `git worktree remove --force wt/<task> && git branch -D <task>` |
| already merged, and no longer wanted | a builder removes it on a new branch, like any change; never rewrite main |

## 7. What the sandbox does and does not protect

Each session runs as your user ID inside a container. What it can reach:

| It can reach | It cannot reach |
|---|---|
| The repository, read and write | Your home directory, SSH keys and other credentials |
| Its role's home volume and the shared cache | Other roles' sessions: each role has its own home volume, and logs stay on the host |
| The API credentials in `~/.achates-agent.env` | Git push: it has no credentials for your remote |
| The network, which it needs for the model APIs and package registries | |

Because the network is open, a session could send repository content elsewhere. Keep other secrets out of the repository and the env file.

Two other limits:

- **Role paths are enforced at commit and at merge, not while a session runs.** The pre-commit hook blocks out-of-role commits, and `ops/merge` re-checks with main's rules. During a session, an agent could still read files its role should not (the test writer, for example, could read the checker). Its prompt forbids that, and the separate branches keep its commits honest.
- **The network is not restricted.** For a stricter setup, run the containers behind an egress allowlist: the model APIs, Maven Central and the Gradle plugin portal, GitHub, and the Lean release hosts. Claude Code's reference devcontainer includes a firewall script you can adapt.
