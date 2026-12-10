# Review set: M6-T1e (KN4, KN5, E1 to E3), rounds 1 and 2

The reviewer's set for M6-T1e's round 1 (`docs/reviews/M6-T1e.md`, "Round 1"), extended at round 2 ("Round 2": F1's repair
`e42c2a41`, the accumulated loop head). The diff is `main...M6-T1e`; the text is `docs/ownership.md` sections 1, 4, 5, 5.0, 5.1 and 9
as the branch writes them, `docs/ir-spec.md` V-FLAG-1 and KN5.

**The property.** The analysis of every valid document settles: section 5's head ascends, `h(n+1) = h(n) ⊔ h0 ⊔` the end of the body
and its continues, until `h(n+1) = h(n)`, even where a statement's transfer is not monotone (sections 1 and 4 since F1's repair; at
round 1 the text read `h(n+1) = h0 ⊔ body(h(n))` and said that only the store of a fresh array into an unusable base is not monotone),
and only the pass judged in that head reports. And its
verdicts are the text's: an `M(p)` is admitted at its two tests and at 5.0's flagged boundaries only; a test refines the local's whole
copy group and the group that holds `p`; every store, every callee write and every new run of an allocation ends what it may change.

`run.sh [--deep] [<repo root>]` (about 25 CPU s once the heads settle, 31 on the branch at round 1 before `Heads.java`; `--deep` about
100 more).

| File | What |
|---|---|
| `tools/probes/Spin.java` | F1: four loops that continue only through the null arm of a test of their local and dereference it there (`whileNullSwapped` is mutant ir-swap-arms's rewrite of `review/M3-T1a`'s `Guards.whileNull`), and that method itself (`settles`), compiled by javac and ECJ |
| `tools/probes/Heads.java` | round 2: F1's kind of loop nested, by a `continue` alone, with two locals, by a `continue` of an outer loop, in a method that calls itself; and `keepsArm`, what the accumulated head keeps of a first pass; javac and ECJ, one document each, and the javac document whole for `--deep` |
| `tools/probes/Kn4a.java` | KN4 on flagless javac documents: copy groups, the held slot, event 1, 2 and 3, a group left by an assignment, a re-read |
| `tools/probes/Kn4k.kt`, `Kn4m.kt` | 5.0 with its flags set (`tools/flags.txt`, each `T?` slot, as KN1 to KN3 have the lifter write them) |
| `tools/entries.txt` | the methods lifted, by compiler and group |
| `tools/docs1e.py` | cuts the Spin and Heads documents one method each (a method the checker cannot judge refuses its whole document) and sets the flags |
| `tools/Check1e.java` | the product's checker (the install's `OwnChecker`) over every document, in one JVM: one line per document and per entry |
| `tools/inputs.tsv` | `--deep`: inputs of every accepted probe, run as the model (`achates lean`, `lake build`, `achates run`) and on the JVM (`achates jvm-run --heap-check`) |
| `expected/f1.txt` | F1: the line of each Spin method once its head settles |
| `expected/heads.txt` | round 2: the line of each Heads method under the accumulated head, derived from the text first |
| `expected/verdicts.txt` | the other probes' lines, each derived from the text before it was read off (below) |
| `reads` | `cli`, `path lean/` |

## Findings

| # | Fixture | Against the branch at round 1 | The text |
|---|---|---|---|
| F1 | `Spin.java` (`expected/f1.txt`), javac and ECJ | `spin`, `whileNullSwapped`, `spinElem`, `spinCopy`: no manifest, "needs more than 1000000 statement judgements" (section 1's limit); `settles` ACCEPTED | section 5's null arm keeps the state of a `Ref` while KN4 binds a tested `M(p)` `Null` there: the transfer is not monotone, the head alternates `Ref((P(0)))`, `M((P(0)))`, ... and never settles; sections 1 and 4 say it settles. Every monotone reading gives ACCEPTED (the lines of `expected/f1.txt`) |

## Tried, no finding (the lines of `expected/verdicts.txt`)

Each line was derived from the text first, then read off the branch. `--deep` runs every accepted one against the JVM under the
heap-shape monitor: all equal.

- `Kn4a.copyTest` ACCEPTED (a test of a copy refines the group: `x[0]` after `y != null`); `heldSlot` ACCEPTED (the slot's group
  holds `m[0]`); `writeOther` ACCEPTED (a write through `a` covers no path of `x`'s `(P(0))`); `sameNull` ACCEPTED (together on both
  arms, one group); `leaveGroup` ACCEPTED (`x = b` leaves the group the test refined); `reread` ACCEPTED (a re-read joins the slot's
  group across the passes); `otherField` ACCEPTED (`t.b` covers no path through `t.a`); `loopAlloc` ACCEPTED (the test sees the latest
  run). Refused, each by its rule: `twoRuns` (event 3 stales the copy of the earlier run: `AMBIGUOUS_PATH` at the test, then
  `AMBIGUOUS_PATH` and `NULL_ELEMENTS` at the use), `fieldStale` (the store into `b.w` stales the tested `x`), `indexStale` (event 1),
  `swapRef` (the row stored is `ALIAS_STORE`, and its universal write stales `t`).
- `Kn4k` (flags): `staleAfterClear` and `staleByCall` REJECT `AMBIGUOUS_PATH` (the null store, or the callee's `W`, stales the tested
  field read); `moveCond` ACCEPTED (the conditional move, then the test refines the group that holds the field); `nullParam`,
  `passMaybe`, `fill`, `useRet`, `retMaybe`, `loopField`, `lazyLoop`, `keepAcrossOther`, `clearInCallee` ACCEPTED.
- `Kn4m` (flags): `prevAfterCall` REJECT (event 3 for the nullable call result stales `prev`); `prevBeforeCall` ACCEPTED; `makeQ` and
  `Q#<init>` ACCEPTED (a maybe-null value copied into a nullable value-class field); `Bag#<init>` ACCEPTED (a maybe-null fresh array
  conditionally moved in a constructor; only the unflagged field is in `DA`); `twoFields`, `aliasMaybe`, `clearThenTest` ACCEPTED;
  `swapFields` REJECT `AMBIGUOUS_PATH` (a test of a stale binding is refused, section 4, though the local's snapshot decides it on
  the JVM: the text's choice, not a finding).

Both monotone repairs that the record names (the null arm of a `Ref` test unreachable; a head joined with the last one) give
`expected/f1.txt` and leave `expected/verdicts.txt` as it is (checked with scratch copies of the checker, not committed).

## Round 2 (F1's repair, `e42c2a41`): tried, no finding (the lines of `expected/heads.txt`)

Each line was derived from the text as the repair writes it (section 5, "The iteration"; sections 1, 4 and 5.1) before it was read
off, under javac and ECJ; check 3b. `expected/f1.txt` and `expected/verdicts.txt` are unchanged and hold on the repaired branch.

- `nestedSpin` (F1's loop in F1's loop), `spinCont` (the only back edge a `continue`), `spin2` (two locals), `recSpin` (F1's loop in a
  method that calls itself: section 5.1's rounds) ACCEPTED, nothing read: each head settles at `M`, and in the judged pass the null arm
  ends at the check of a `Null`. Under round 1's head (`h0 ⊔ body(h(n))`, a scratch copy of the checker) all four alternate to the limit.
  `contSpin` (a `continue` of the outer loop from an inner one) settles under both heads: ACCEPTED, nothing read. `--deep`: the five,
  model = JVM, monitor quiet.
- `keepsArm` REJECTED `AMBIGUOUS_PATH` at line 16: the null arm of a test of a `Ref` keeps the state (section 5's table), so the first
  pass, from `Ref((P(0)))`, runs `b = d` there, and the accumulated head keeps that pass (`b` is `{P(1), P(2)}`) although in the settled
  head `M((P(0)))` the arm ends at the check of a `Null`. The text's reading; round 1's head reads ACCEPTED, `reads=c` (on the JVM the
  arm never runs). Not a finding: a precision the text does not promise, and the form of repair the record chose (the other form, a
  `⊥` null arm for a `Ref`, would accept it and moves 17 golden manifests).
