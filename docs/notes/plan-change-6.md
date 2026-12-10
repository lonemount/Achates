# Plan change 6: M12 directly after M8, by PLAN §13's rule at C1

**Applied by the person** on `main`, `cac9d60a` (2026-10-18, `Role: human`), with P1 answered (a): `PLAN.md` there equals this note's script's output on `f49cbd5c`'s `PLAN.md`, byte for byte (checked at M6-S1's continuation). What follows is the proposal as written.

**A proposal, not applied.** Architect, 2026-10-18, branch `C1-S7`. The architect may not edit `PLAN.md` (`agents/paths.toml`; `CLAUDE.md`, "Never"). A person makes the edits of section 2, by the script of section 4 or by hand, and commits them on `main` (`Role: human`). With this note only `plan/`, `docs/decisions.md`, `docs/notes/` and `STATUS.md` change.

**Source.** Decision "C1-S7" applies PLAN §13's rule at C1, with the count in `docs/notes/c1-s7-m12.md`. The first condition holds under every reading: at least 31 structural real bugs since M1 against 1 Lean-definition bug (6 with every Lean-side candidate counted), and 16 uncaught planted bugs on the structural side against none on the Lean side. So the rule schedules M12 "directly after M8 instead of after v0.1". The second condition does not hold on the record, and the decision does not rest on it.

That is the rule's outcome, not a choice: §13 says "Record the decision either way". The plan files already follow it (RUNBOOK §6, "A milestone's scope"): `plan/M7.md`, `plan/M8.md`, `plan/M9.md`, `plan/C2.md`, and a stub `plan/M12.md`. What `PLAN.md` says of the schedule is the person's to edit. Until it is edited, the plan files and the decision are the record.

**What is in it.**
1. The order, and what changes.
2. The edits to `PLAN.md`, E1 to E9.
3. One choice for the person: the promise round of M12 (P1).
4. A script that applies E1 to E9.
5. What follows, and who does it.

Every old text of section 2 occurs exactly once in `PLAN.md` on `main` at `85f42f99` (last changed at `110b650e`). This was checked with `grep -cF`, and by section 4's script run on a copy.

---

## 1. The order, and what changes

- **The order:** M6, M7, M8, **M12**, M9 (optional), C2 (v0.1). Before: M12 after v0.1, and the next milestone after C2 "M12 if scheduled, else M10".
- **M7 applies the rule again** (§13, "applied at C1 and again at M7"; `plan/M7.md`, task 6). It reads the whole record since M1: C1's count, M6-T7's table of M6's bugs by component, and M7's own. If both conditions fail on that record, M12 goes back after v0.1, and M7's record says so. On C1's numbers, the first condition fails only if Lean-definition bugs come to outnumber the structural ones.
- **M12's plan** is written at M12-plan, after M8's hand-off. RUNBOOK's M8 entry already says so: "If C1 or M7 moved M12 up, plan it next (`ops/agent architect M12-plan plan`); M9 follows it." Its estimate is set there. PLAN gives none, and this note does not guess one.
- **The promise package.** M12 changes the trusted base: `docs/promise/soundness.md`, section 6, and its paragraph on option G ("Doing so changes this file"). That change comes after M8's final approval, and §11.7 names only two approvals, at M3 and at M8. So M12 needs a promise round of its own before v0.1 (P1, section 3). Until it is approved, §11.8's default holds: the change waits on its branch.
- **No promise text changes with this note.** `soundness.md`'s sentences on M12 stay true as written: "M12 (PLAN §14) would prove a part of it", and "PLAN §13 gives the rule that schedules it, applied at C1 and at M7".
- **M6:** M6-S1 applies the decision by `plan/M6-tasks.md`, "C1's outcomes", item 1. That covers M6-D1 with M12's place in view, the texts' meaning sentences as M12's input, and M6-T7's table as M7's input. No other M6 task changes.

## 2. The edits

**E1, §12, the table:** a row for M12 after M8's.
- Old: `| [M8](plan/M8.md) | Proof support, proof regression suite, proof templates | 1.5 weeks | Approve final promise package (diff) |`
- New: the old row, then a new line `| [M12](plan/M12.md) | Deep IR semantics and translation validation (option G): per-method proofs that each model equals an IR semantics under the manifest's assumptions; the emitter and the checker leave the trusted base. Placed here by §13's rule at C1 | set at M12's planning | Approve the promise package's change of the trusted base (diff since M8) |`

**E2, §12, the total.**
- Old: `Total: about 18 weeks, or 17 without M9.`
- New: `Total: about 18 weeks, or 17 without M9, before M12, which §13's rule placed after M8 at C1; its planning sets its estimate.`

**E3, §13, option G's label:** it is no longer a stretch.
- Old: `**Reducing the trusted base (option G, stretch M12):**`
- New: `**Reducing the trusted base (option G, M12):**`

**E4, §14, the heading.**
- Old: `## 14. Stretch milestones (after v0.1)`
- New: `## 14. Stretch milestones (after v0.1; M12 earlier when §13's rule places it after M8)`

**E5, §14, M12's entry.**
- Old: `Removes the emitter and checker from the trusted base. Scheduled by the rule in §13.`
- New: `Removes the emitter and checker from the trusted base. Scheduled by the rule in §13: at C1 (decision "C1-S7", 2026-10-18), directly after M8, before M9 and v0.1; M7 applies the rule again.`

**E6, §16, question 6:** C1's answer. M7 answers again.
- Old: `6. Where do real bugs cluster, Lean definitions or structural rules? This decides when M12 runs. (C1, M7)`
- New: `6. Where do real bugs cluster, Lean definitions or structural rules? This decides when M12 runs. (C1, M7) At C1: in the structural rules, the lifter above all; at least 31 structural against 1 Lean-definition (decision "C1-S7").`

**E7, §11.7, the approvals** (P1 (a), section 3).
- Old: `At M8 the human approves the final version by reading the diff since v1 (about an hour). Any other change waits.`
- New: `At M8 the human approves the final version by reading the diff since v1 (about an hour). When §13's rule places M12 before v0.1, its change of the trusted base is one more approval, at M12's end, of the diff since M8. Any other change waits.`

**E8, §11.7, the reviews' names** (P1 (a)).
- Old: `` `<v>` is `v1` at M3 and `final` at M8. ``
- New: `` `<v>` is `v1` at M3, `final` at M8 and `m12` at M12. ``

**E9, §17, the record of changes.**
- Old: `- Option G (M12) now has a decision rule at C1/M7 instead of a fixed place in the schedule.`
- New: the old line, then a new line `- At C1 (2026-10-18, decision "C1-S7") that rule placed M12 directly after M8.`

Nothing else of `PLAN.md` changes. §13's claim, its trusted list and its evidence table describe the product as it is. M12 changes them in its own round, as `soundness.md` does.

## 3. The person's choice: M12's promise round (P1)

- **(a) A round of its own at M12's end** (recommended). M8's final approval stays at M8, as planned. M12's change of the trusted base is a third approval, of the diff since M8, with the reviewer's and the second opinion's reviews (`docs/reviews/promise-m12.md`, `promise-m12-second.md`), before C2. E7 and E8 say so.
  - *Why:* each approval reads one change. M8's proof templates, which its regression statements must match, are not held for M12.
- **(b) M8's final round moves to M12's end:** one approval of the diff since v1, which covers M8's templates and M12's trusted base. E7 and E8 are then not made. M8's "Done when" loses its approval line, and `plan/M8.md` and `plan/M12.md` are planned again.
  - *The cost:* under §11.8, M8's promise files (`proof-templates.md` among them) would wait on their branch until M12 ends, and M8's statement check reads that file.

Without an answer, (a) is how `plan/M8.md`, `plan/M12.md` and `plan/C2.md` read now ("Amended at C1-S7"). Nothing waits on the answer before M8.

## 4. The script

It applies E1 to E9. Each old text must occur exactly once, or it stops and changes nothing. Run it from the checkout's root:

```
python3 docs/notes/plan-change-6.py PLAN.md
```

The script is `docs/notes/plan-change-6.py`. It was tried on a copy of `main`'s `PLAN.md` (`85f42f99`, under `build/`):
- it exits 0, and `git diff --no-index` shows exactly the nine edits: 9 lines added and 7 removed (E1 and E9 add a line each, and the other seven change one line each);
- run again on its own output, it exits 1 at E2 and writes nothing. E1's old row is still in the output, but the script writes only when all nine apply.

Under P1 (b), delete E7 and E8 from its list first.

## 5. What follows, and who does it

1. **The person:** P1, then E1 to E9 (or without E7 and E8 under (b)), committed on `main` with `Role: human`. Any time before M8's planning.
2. **The architect:**
   - *at M6-S1:* applies the decision by "C1's outcomes", item 1;
   - *at M7's task 6:* applies the rule again;
   - *at M8-plan:* plans M8's promise round under P1;
   - *at M12-plan:* writes `plan/M12.md` from its stub;
   - *at C2's planning:* plans C2 after M12.
   
   No replan follows the edit unless the answer is (b).
3. **RUNBOOK** (the person's too): no line needs to change for the order. Its M8 entry already plans M12 next and M9 after it. The day numbers of M9 and C2 move by M12's length.
