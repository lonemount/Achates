# Plan change 7: Android Dex as M14 on the road to v1, after M11

**A proposal, not applied.** Architect, 2026-10-29, at M8-S1 (decision "M8-S1", item 6). The architect may not edit `PLAN.md` (`agents/paths.toml`; `CLAUDE.md`, "Never"). The operator shows this note to the person; after their OK the person makes the edits of section 2, by the script of section 4 or by hand, and commits them on `main` (`Role: human`). With this note only `plan/M12.md`, `docs/decisions.md`, `docs/notes/` and `STATUS.md` change.

**Source.** The person to the operator, 2026-10-26 about 09:50 -0700: "I also need to support Android Dex"; of the operator's options, the person chose "In v1, after M11 (Recommended)". That fixes the place: in v1, after M11. The design below (section 1) is the operator's recommendation, written out so that the plan can carry it; it is **not yet a decision**. M14's own planning session decides it (PLAN §14: each milestone's plan is written at its own planning session). What M12 must keep for it is stated in section 3 and carried in `plan/M12.md`, "Carried from M8", item 1.

Every old text of section 2 occurs exactly once in `PLAN.md` on `main` at `e4f1215e9` (checked with `str.count`, and by section 4's script run on a copy under `build/`).

**What is in it.**
1. The milestone, as recommended.
2. The edits to `PLAN.md`, E1 to E6.
3. What M12 keeps for it.
4. The script.
5. What follows, and who does it.

---

## 1. The milestone, as recommended

**M14 — Android Dex.** A second lifter, from Dex into Achates' IR, sharing everything after the lifter: the IR, the structurer, the ownership checker, the emitter, `AchatesExec`, `AchatesProof`, the Kotlin metadata reader (Kotlin on Android compiles to Dex through the same `kotlin.Metadata`) and the testing (fixtures, conformance, the generator, the differential harness, the mutation harness). What is new in the lifter: Dex is register code without stack maps, so the lifter infers types (the JVM lifter reads the verifier's frames); D8 and R8 output join javac, ECJ and kotlinc as compilers (R8's optimizations are a further source of shapes); the oracle for Dex runs on ART (the JVM oracle cannot run Dex); the Android library's differences from the JDK go into the JDK models (same name, different behavior, or absent). No unchecked converter such as dex2jar in the trusted base: a converter would put a second translation under the claim with no proof and no oracle of its own.

**The road to v1:** M12, M9, C2, M10, M11, M14, M13, C3. C3's v1 promise package covers Dex: the trusted base gains the Dex lifter (or, if M12's lifter verification reaches it, does not), the compilers list gains D8 and R8, the evidence table gains ART as an oracle.

**Estimate:** set at M14's planning, as PLAN §12 does for M10, M11 and M13. This note does not guess one.

## 2. The edits

**E1, §12, the table:** a row for M14 after M11's.
- Old: `| M11 | Closed hierarchies in Java; object arrays with definite element initialization (§14) | set at M11's planning | — |`
- New: the old row, then a new line `| M14 | Android Dex (§14): a second lifter, from Dex into the IR, sharing the IR, the structurer, the checker, the emitter, `AchatesExec`, `AchatesProof`, the Kotlin reader and the testing | set at M14's planning | — |`

**E2, §12, the total.**
- Old: `Then M10, M11, M13 and C3 for v1; their plans set their estimates.`
- New: `Then M10, M11, M14, M13 and C3 for v1; their plans set their estimates.`

**E3, §14, the first sentences.**
- Old: `v1 is v0.1 plus M10, M11 and M13, checked at C3. They run after C2 in that order (M12 stays before v0.1 by §13's rule).`
- New: `v1 is v0.1 plus M10, M11, M14 and M13, checked at C3. The road is M12, M9, C2, M10, M11, M14, M13, C3 (M12 stays before v0.1 by §13's rule; M14 after M11 by the person, 2026-10-26, decision "M8-S1", item 6).`

**E4, §14, C3's sentence.**
- Old: `The person approves the v1 promise package at C3.`
- New: `The person approves the v1 promise package at C3; it covers Dex (M14): the Dex lifter in the trusted base, D8 and R8 as compilers, ART as an oracle.`

**E5, §14, M14's entry:** after M11's bullet.
- Old: the line beginning `- **M11 — Closed hierarchies in Java.**` (the whole line, as the script quotes it).
- New: the old line, then a new line `- **M14 — Android Dex.** A second lifter, from Dex into Achates' IR, sharing the IR, the structurer, the checker, the emitter, `AchatesExec`, `AchatesProof`, the Kotlin reader and the testing; register code with type inference, as Dex has no stack maps; D8 and R8 output as further compilers; an oracle on ART; the Android library's differences in the JDK models; no unchecked converter such as dex2jar in the trusted base. The IR's semantics (M12) is independent of the source format. Placed after M11 by the person (2026-10-26); its plan is written at its own planning session.`

**E6, §17, the record of changes** (optional; the form of plan change 6's E9).
- Old: `- At C1 (2026-10-18, decision "C1-S7") that rule placed M12 directly after M8.`
- New: the old line, then a new line `- Android Dex (M14) joined the road to v1, after M11 (the person, 2026-10-26; decision "M8-S1", item 6; plan change 7).`

Nothing else of `PLAN.md` changes. §13's claim, its trusted list and its evidence table describe the product as it is; M14's promise round (C3's) changes them. §14's heading, "After v0.1: the road to v1", stands.

## 3. What M12 keeps for it

M12 writes the IR's executable semantics and the per-method proofs that a model equals it. For a second lifter to share everything after the lifter, that semantics must be **independent of the source format**: written over the IR alone (`docs/ir-spec.md`'s nodes and section 4's meaning sentences), with no JVM stack, no class-file notion and no bytecode offset in it; what the lifter guarantees enters as the IR's well-formedness (the validator's rules), not as facts about `.class` files. A Dex lifter's output is then judged by the same semantics and the same proofs, and the Dex-specific part of the trusted base is the lifter alone. M12-plan records this as a constraint on the semantics' design (`plan/M12.md`, "Carried from M8", item 1), and weighs, under item 2 there, whether the lifter verification it considers would extend to a Dex lifter (a Dex semantics beside the bytecode one).

## 4. The script

It applies E1 to E6. Each old text must occur exactly once, or it stops and changes nothing. From the checkout's root:

```
python3 docs/notes/plan-change-7.py PLAN.md
```

The script is `docs/notes/plan-change-7.py`. It was tried on a copy of `main`'s `PLAN.md` (`e4f1215e9`, under `build/`): exit 0, and `git diff --no-index` shows the six edits as 5 lines added and 2 removed (E1, E5 and E6 add a line each; E2 changes one line; E3 and E4 change the same line, §14's first paragraph); run again on its own output it exits 1 at E2 and writes nothing (E1's old row is still in the output, as plan change 6's was; the script writes only when all six apply).

## 5. What follows, and who does it

1. **The operator:** shows this note to the person with the one question: OK as written, or with changes (the row's words, the bullet's words, E6 kept or dropped).
2. **The person:** E1 to E6 (or E1 to E5), committed on `main` with `Role: human`, at any time; nothing waits on it.
3. **The architect:**
   - *at M12-plan:* the semantics' independence of the source format (section 3), and the weighing of item 2 of "Carried from M8" with Dex in view;
   - *at C2's planning:* the release notes name v1's road with M14;
   - *at M14's planning (after M11):* the plan, from this note and what M10 to M13 changed; the design is decided there.
4. **RUNBOOK** (the person's): a day entry for M14's planning after M11's, when the day numbers of M10 to M13 are set.
