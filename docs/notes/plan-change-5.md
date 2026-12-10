# Plan change 5: a timed call is judged by its own work, not by the host's load

**A proposal, not applied.** Architect, 2026-10-10, branch `M5-timedcalls`. The architect may not edit `PLAN.md`,
`CLAUDE.md`, `AGENTS.md` or `agents/*.md` (`agents/paths.toml`; `CLAUDE.md`, "Never"). A person makes the edits of
section 3, by the script of section 4 or by hand, and commits them (`Role: human`) where section 5 says. With this note
only `plan/`, `docs/decisions.md`, `docs/notes/` and `STATUS.md` change. (Plan change 4 is on branch `M5-T1-f1`; this is
the next number.)

**Source.** The person asked to reconsider the per-call wall-clock timeouts if their false reds on the busy shared host
stayed frequent (the operator's brief to this session, 2026-10-10). They did: nine records in two days, none shown to be a
hang (`docs/notes/m5-timedcalls.md`, section 0). Decision "M5-timedcalls" in `docs/decisions.md` decides the rule, and
`plan/M5-tasks.md`, M5-timedcalls-f1 to f5, are the tasks that build it.

**What is in it.**
1. What the rule means.
2. The promise package: no text changes meaning.
3. The edits: `PLAN.md` D13, §10.3 and §15; `CLAUDE.md` and `AGENTS.md`, "Never" and "Always"; two prompts.
4. A script that applies them.
5. What follows, and who does it.
6. Your answer.

Every old text of section 3 occurs exactly once in its file on `main` at `bf7b6392` (checked with Python's
`str.count`, and by the script of section 4 run on copies).

---

## 1. What the rule means

It is M5-cpubudget's form, for a call inside a tier instead of the tier.

- **A call's time is its own CPU time, never more than its wall time.** The CPU of the process that serves the call and of
  every process it starts; or, for a call on a thread of a process that does other work, of that thread and the
  processes it starts. Counted from the call's start.
- **The limit is the same number.** 2 s for a model's or the JVM's call (D13), 300 s for a test's Lake build, and so on.
  No limit is raised (`CLAUDE.md`, "Never").
- **A call that has stopped making progress ends after its limit's length.** Its own CPU time has not advanced for that
  much wall time: it is blocked or stopped. That is the wall-clock limit that catches what the CPU limit cannot, and it
  counts from the call's last progress, so the host's load never reaches it.
- **Either end is what the limit's end is today.** A timeout (D13), never a pass and never stored; or the failure of the
  test or check.
- **Two kinds keep another closed form.** A check of order or concurrency reads the order of its events or the threads'
  states, never a duration. A long command that reports each unit of work it finishes counts its limit from its last
  report (decision "M5-mutdeep", MC4).
- **Where a call's CPU time cannot be read,** its time is the wall clock, as today.
- **On a quiet host the verdicts are today's.** A call that keeps a core busy has CPU time at least its wall time, so its
  time is its wall time. Every call that judges Achates's own work is of that kind (a model, a JVM call, `lake` and
  `lean`, the structurer, the generator). What no limit ends any longer is a call that waits for a CPU that the host gives
  to other work.

The census of every timed call in the tiers, by kind, and why it is complete, is `docs/notes/m5-timedcalls.md`, section 1.

---

## 2. The promise package: no text changes meaning

- `same-behavior.md` section 5: "Every call has a timeout, 2 s by default (D13). A timeout on either side is never a
  pass, because it cannot tell a divergence from a slow run." Each call still has one, of 2 s by default; a timeout is
  still never a pass; and it still cannot tell a divergence from a slow run. The rule changes which clock measures the
  2 s, which the text does not name.
- `soundness.md` section 7: differential testing covers "only runs that end within the timeout", and the harness meets
  "no run cut short but by its own timeout". Both read the same: a run is still cut short only by its own timeout, of
  which the no-progress end is a part.
- No promise text names a wall clock, a load, or a test's limit.

So `make approve-promise` is not needed, and nothing goes to the person for the promise.

---

## 3. The edits

### Edit 1 — `PLAN.md`, §4, D13

**Old:**

```markdown
- **D13 — Timeouts.** Every runner applies a per-call timeout (2 s by default). A timeout on either side is a mismatch to investigate, never a pass. A JVM timeout paired with a model `div` is recorded as "both diverge", also to investigate.
```

**New:**

```markdown
- **D13 — Timeouts.** Every runner applies a per-call timeout (2 s by default). A call's time is its own CPU time, never more than its wall time, and a call whose CPU time has not advanced for the timeout's length has stopped and times out then (§10.3 item 9). A timeout on either side is a mismatch to investigate, never a pass. A JVM timeout paired with a model `div` is recorded as "both diverge", also to investigate.
```

**Reason.** D13 is where every runner's timeout is defined. It keeps its number, its "never a pass" and "both diverge",
and says which clock measures it.

### Edit 2 — `PLAN.md`, §10.3, a new item 9 after item 8

**Old:**

```markdown
Over budget means less work (trimming, memoizing, moving checks to T2), never raising a budget, its share or its limit.
```

**New:**

```markdown
Over budget means less work (trimming, memoizing, moving checks to T2), never raising a budget, its share or its limit.
9. **Timed calls, judged by their own work and not by the host's load.** Every call that a tier times has a limit: a run of a model or of the JVM on one input (D13), a build, a run or a wait that a test or a check makes, and a duration that a check measures. The limits are constants of the code that applies them, and none is raised. A call's time is its own CPU time from the call's start, never more than its wall time: the CPU of the process that serves the call and of every process that process starts, or, for a call on a thread of a process that does other work, of that thread and the processes it starts. A call reaches its limit when that time does. A call whose own CPU time has not advanced for its limit's length of wall time has stopped making progress, and ends then. Either end has the consequence the limit has: a timeout (D13), never a pass and never stored, or the failure of the test or check. A check of order or concurrency reads the order of the events it records, or the states of the threads, never a duration; a long command that reports each unit of work it finishes counts its limit from its last report. Where a call's CPU time cannot be read, its time is the wall clock. On a host with nothing else to run, a call that keeps a core busy is judged as the wall clock would judge it; what no limit ends any longer is a call that waits for a CPU the host gives to other work. A tier's own budget and wall-clock limit are item 8's.
```

**Reason.** Item 8 judges a tier by its work; item 9 judges what runs inside it the same way. The text is the decision's
item 3, in PLAN's words. The last item 8 sentence is the anchor and is kept as it is.

### Edit 3 — `PLAN.md`, §15, a row before "Bugs that only large runs find…"

**Old:**

```markdown
| Bugs that only large runs find slip through between checkpoints |
```

**New:**

```markdown
| A timed call ends work that is still making progress when the shared host is busy, and a tier goes red with nothing wrong (M5: a test's Lake build at 300 s, the JVM's 2 s calls, a test's 15 s wait) | Each call is judged by its own CPU time, never more than its wall time, against a limit that is never raised, and a call that stops making progress ends after its limit's length (§10.3 item 9); a timeout stays a failure, never a pass (D13) |
| Bugs that only large runs find slip through between checkpoints |
```

**Reason.** The risk is on record nine times in M5; the table should name it beside the budgets' row.

### Edit 4 — `CLAUDE.md` and `AGENTS.md`, "Never"

**Old:**

```markdown
- Raise a time budget, its CPU share or its wall-clock limit, change the probe's quiet CPU except by measuring it as `docs/notes/probe.md` says, or raise an input count to "gain confidence".
```

**New:**

```markdown
- Raise a time budget, its CPU share or its wall-clock limit, or a timed call's limit (PLAN §10.3 item 9), change the probe's quiet CPU except by measuring it as `docs/notes/probe.md` says, or raise an input count to "gain confidence".
```

**Reason.** The rule changes a call's clock and keeps its number; a session must not read it as leave to raise one.

### Edit 5 — `CLAUDE.md` and `AGENTS.md`, "Always", what ends a tier early

**Old:**

```markdown
The budget ends nothing; a tier, or anything in it, ends early only at the wall-clock limit, three times the budget from the tier's first line.
```

**New:**

```markdown
The budget ends nothing; a tier ends early only at the wall-clock limit, three times the budget from the tier's first line, and a timed call inside it only at its own limit, judged by its own CPU time and never faster than the wall clock, or after that limit's length without progress (PLAN §10.3 item 9).
```

**Reason.** Read literally, today's sentence says that nothing in a tier ends before the tier's limit, which the per-call
timeouts already contradict. The new sentence says what ends each.

### Edit 6 — `CLAUDE.md` and `AGENTS.md`, "Always", a call at its limit is a failure

**Old:**

```markdown
A step that had stopped making progress is a failure.
```

**New:**

```markdown
A step that had stopped making progress is a failure, and so is a timed call that reached its own limit: a timeout is never a pass (D13), and that limit already leaves out the time the host gave to other work.
```

**Reason.** The busy-host case of the gate's rule is about the tier's limit. A call's limit no longer reads the load, so a
call at its limit gets no such case.

### Edit 7 — `agents/reviewer.md`, the sentence on timed sets

**Old:**

```markdown
A set whose checks have wall-clock limits runs first and alone in the gate only if its directory is named in `TIMED_REVIEW_SETS` in `scripts/gate.sh`: ask a builder to add it there, or it fails on a loaded gate.
```

**New:**

```markdown
A limit in a set's checks, or a duration one of them measures, is judged by its own CPU time, never faster than the wall clock, and a wait ends after its limit's length without progress (PLAN §10.3 item 9; the forms are in `docs/notes/m5-timedcalls.md`, section 2), so a loaded gate does not fail it. A set that still judges wall-clock time runs first and alone in the gate only if its directory is named in `TIMED_REVIEW_SETS` in `scripts/gate.sh`: ask a builder to add it there, or it fails on a loaded gate.
```

**Reason.** The reviewer writes timed checks into its sets (M1-T4b, M3-T2, M4-T2a, M5-T2a, M5-cpubudget); M5-timedcalls-f4
brings them to the rule, and new ones should start there.

### Edit 8 — `agents/builder.md`, the budgets line

**Old:**

```markdown
Over budget means less work, never raising a budget, its share or its wall-clock limit.
```

**New:**

```markdown
Over budget means less work, never raising a budget, its share or its wall-clock limit. A timed call (a per-call timeout, a build or a wait in a test, a measured duration) is judged by its own CPU time, never faster than the wall clock (PLAN §10.3 item 9), and its limit is never raised.
```

**Reason.** The builder writes most timed calls; the prompt names the rule beside the budgets.

**Not edited.** `RUNBOOK.md` (its only timeout is a session's), `agents/operator.md` (it reads gate tables by `CLAUDE.md`'s
rule), `docs/testing.md` (the builder's: M5-timedcalls-f3 and f5 edit it with the code).

---

## 4. A script that applies them

From the root of a checkout of the branch named in section 5, with this note at `docs/notes/plan-change-5.md` (for
example `git show M5-timedcalls:docs/notes/plan-change-5.md > /tmp/plan-change-5.md`, and the path below changed to it):

```sh
python3 - docs/notes/plan-change-5.md <<'EOF'
import re, sys
text = open(sys.argv[1], encoding="utf-8").read()
section = text.split("\n## 3. The edits\n", 1)[1].split("\n## 4. ", 1)[0]
edits = re.findall(r"### Edit (\d+) — (.*?)\n.*?\*\*Old:\*\*\n\n```markdown\n(.*?)\n```\n\n\*\*New:\*\*\n\n```markdown\n(.*?)\n```", section, re.S)
assert len(edits) == 8, f"expected 8 edits, found {len(edits)}"
bodies = {}
for number, where, old, new in edits:
    for path in re.findall(r"`([^`]+\.md)`", where.split(",")[0]):
        body = bodies.setdefault(path, open(path, encoding="utf-8").read())
        n = body.count(old)
        assert n == 1, f"edit {number}: the old text occurs {n} times in {path}"
        bodies[path] = body.replace(old, new)
for path, body in bodies.items():
    open(path, "w", encoding="utf-8").write(body)
print(", ".join(f"{p}" for p in sorted(bodies)), "edited")
EOF
git diff --stat   # 5 files changed: PLAN.md, CLAUDE.md, AGENTS.md, agents/reviewer.md, agents/builder.md
git commit -m "M5: PLAN: plan change 5: a timed call is judged by its own work, not by the host's load" PLAN.md CLAUDE.md AGENTS.md agents/reviewer.md agents/builder.md
```

The script reads the files that each heading names (`PLAN.md`; `CLAUDE.md` and `AGENTS.md`; `agents/reviewer.md`;
`agents/builder.md`) and changes nothing unless each old text occurs exactly once in each. On copies of the five files
at `bf7b6392` it applied all eight edits, and the diff was the blocks above and nothing else.

---

## 5. What follows, and who does it

The order and the steps are in `plan/M5-tasks.md` ("Order" item 15; "Follow-ups", M5-timedcalls-f1 to f5; "Commands").

| What | Who | When |
|---|---|---|
| Your answer, section 6 | the person | first; only f1's step 0 may run before it |
| Step 0 on the rule and the clock (and on the census check of f5) | reviewer, on branch `M5-timedcalls-f1` | now, whenever a reviewer slot is free |
| The clock (`frontend/calltime`), then the untrusted tests' timed calls | builder, f1 | after a round of step 0 that finds nothing, and your answer |
| The trusted modules' tests (`frontend/{emit,lift,ir,structure}`) | builder-trusted, f2 | from f1's clock commit; merges after f1 |
| Edits 1 to 8 of section 3 | the person, on branch `M5-timedcalls-f1` (`Role: human`) | after f1's reviewer step approves, before `ops/finish M5-timedcalls-f1`, as plan change 3's edits went on M5-cpubudget's branch |
| The verdict calls (D13's): `BatchProcess`, the JVM's `Worker`, the vectors, the witnesses; the keys move once | builder, f3 | after f1 merges; before C1's step 2 |
| The review sets' timed calls | reviewer, f4 | after a round of step 0 that finds nothing, and your answer |
| The gate self-test's order checks; the census as a gate step; `TIMED_REVIEW_SETS` emptied | builder, f5 | after f1 to f4 |
| MC4's commands with no progress line follow item 9 | builder of M5-mutdeep-f2 | in its design, which its step 0 attacks |

---

## 6. Your answer

**Q1. The rule.** (a) As proposed: edits 1 to 8, applied where section 5 says. (b) As proposed, with changes you name.
(c) Not now: the tasks are not started, and the decision records the reds as they come.

The architect's recommendation is (a). Nothing else in it is a choice for you: the decision derives the rest from the
records (the no-progress end instead of a multiple of the limit, no load factor for a call, the census's kinds, the order
of the tasks), and says why in its item 3.

**Answered** (the person, 2026-10-10, about 11:50): **Q1 (a)**, the rule as proposed. Edits 1 to 8 of section 3 are
applied where section 5 says: by the person, on branch `M5-timedcalls-f1`, in a commit with `Role: human`, after f1's
reviewer step approves and before `ops/finish M5-timedcalls-f1`. The text of the question is kept above as it was put to
the person. Recorded in decision "M5-timedcalls" ("The person's answer"); `STATUS.md`, "Needs a human", keeps one entry
for the person: apply and commit the edits on f1's branch when its reviewer step has approved.
