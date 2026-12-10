# Reviewer set: M6-T4c (the closed-tree lifter)

`run.sh [--update] [--plant <classes>] [<repo root>]`. Request and verdicts: `docs/reviews/M6-T4c.md`. The directory waited with
M6-T4b and M6-T4c in `STATUS.md` ("Waiting fixtures") until group S's activation (`89dbacf30`) removed its line: since then the five
fixtures are active, with goldens and stored evidence results under `tests/fixtures/expected/*/*/review/M6-T4c/` (56 files), which
the gate's golden and evidence steps judge. `run.sh` still passes `--with-waiting`, which changes nothing for an active part.

## The property

A lifted closed-tree method means what its bytecode does (`docs/ir-spec.md` 4.1, 6.1 and 7.3; `docs/ownership.md` 3.1). L30's join
makes a node of two variants of one tree, and every flow into the node-typed place is an ordinary flow with the injection; a `test`
reads the tag of the value that the place holds on the JVM; a narrowing is marked only where 6.1's must-analysis proves it on those
values; and the run stops only where 7.3 says (CF and Nest), never for a program of this form.

## F1 (round 1): a local slot joined to a node reads a local that no store on the path wrote

The translator's `astore` writes the IR local of the stored value's own class (L1: one local per pair (slot, type)), and its `aload`
reads the local of the slot's type at the load, which after L30's join is the node. No store writes the node's local on a path that
stored a variant, so:

| Fixture | Compilers | Methods | On the branch (round 1) | What the texts give |
|---|---|---|---|---|
| `SlotJoin.java` | javac, ecj | `ifElse`, `varThenIf`, `loopBack`, `loopFirst` | the run stops: "a load of slot 1 as N, which no parameter or store gave that type"; `loopFirst` (the node's local exists, from the back edge's joined store): the lifter's validator stops it, V-USE-2 | ACCEPT, the model equal to the JVM |
| `SlotJoinK.kt` | kotlinc | `varThenIf`, `loopBack`, `loopFirst` | the same three stops (kotlinc's `checkcast N` after each `new` cannot throw, so the value keeps its variant, L36) | ACCEPT |
| `SlotStale.java` | javac, ecj | `stale` | ACCEPTED; the differential: k = 6, 7, 8 give 1 in the model and 0 on the JVM (the test reads the value stored before the arm) | ACCEPT, the model equal to the JVM |
| | | `staleCast` | ACCEPTED, the cast marked `narrow` (proved on the stale local); on the JVM it throws `ClassCastException` for k > 5 | REJECT `UNSUPPORTED_INSN:checkcast` (KS3.3: the arm's assignment kills the fact) |
| | | `staleCastMixed` | REJECTED without the cast's row (the type-row projection uses the same translator) | REJECT `UNSUPPORTED_INSN:astore, :aload, :checkcast` (section 7's independent rows) |
| `SlotStaleK.kt` | kotlinc | `stale`, `staleCast` | as `SlotStale.java` | as `SlotStale.java` |

Repaired at `633f2297d` (the injection at each `astore`, and `firstStore` names those pairs there); green since, without `--plant`.

## F2 (round 2): a parameter's slot joined to a node reads a local that the entry did not write

The same join with the argument on the entry path: a parameter's slot (`this` included) holds the argument, a variant, on one path
and a variant that an `astore` wrote on another. L1: "the parameter slots start with the arguments"; L30's join causes the flow into
the node's local to use the injection. Round 1's repair writes it at each `astore`, and nothing writes it at the entry, so the node's
local is unassigned on the entry path:

| Fixture | Compilers | Methods | On the branch (round 2) | What the texts give |
|---|---|---|---|---|
| `ParamJoin.asm` | assembler | `ifStore`, `loopStore` (a parameter), `PJV1#thisStore` (`this`) | the lifter's own validator stops the run: V-USE-2, "… is not assigned on every path that reaches this use", exit 2, no document | ACCEPT, the model equal to the JVM |
| | | `ifStoreCopied` (the control: the argument first copied by an `astore` into another slot) | extracted alone (round 1's repair) | ACCEPT |

No compiler of the three stores another class into a parameter's slot (javac's and ECJ's `N x = p; if (…) x = new V2(k);` and
`N x = this; …` copy into a new slot and are accepted); bytecode that gives a later local a dead parameter's slot does. The node is
a raw block (`PermittedSubclasses`, fixture-format 7.1), and the classes that merge the two variants are at version 49, since the
assembler computes frames from the ordinary blocks alone (the comment in the listing).

Repaired at `8a705c137` (the injection at the entry: after L7's copies, each class parameter's node locals above its class, `this`
included, from the parameter, in the separate entry block); green since, without `--plant` (round 3, approved).

`kotlinc`'s `val x: N` assigned on two arms is not here: kotlinc stores `null` into the slot first, and that null store into a slot of
several class types is L22's refusal (`UNSUPPORTED_INSN:astore`), a sound coverage limit.

## Files

| File | Marker | What |
|---|---|---|
| `SlotJoin.java`, `SlotJoinK.kt`, `SlotStale.java`, `SlotStaleK.kt`, `ParamJoin.asm` | yes | the judged fixtures (above) |
| `tools/probes/Controls4c.java` | no | the controls: the same methods with every store of the node's type (a stack join before the `astore`, which L15's flush writes with the successor's type); `expected/controls.txt` pins their extract and check: accepted, or refused with exactly the fixtures' reasons. They pass on the branch, and show that the checker gives the fixtures' verdicts on documents that inject |
| `tools/f2-prototype.patch` | no | round 2's prototype of F2's repair (not product code; it no longer applies, since F2 is repaired), against the branch's `Translator.java` at `633f2297d`: `signature()` also assigns, after L7's copies, each node-typed local of a class-typed parameter's slot (`this` included) above the parameter's class, from the parameter (the entry's injection; named after the parameter). Compiled and given with `--plant`, the set is green (8 ok), and with `fixtures golden --no-cache` every IR, manifest and Lean golden is equal |
| `tools/f1-prototype.patch` | no | round 1's prototype of F1's repair (not product code; it no longer applies, since F1 is repaired): `storeReference` also assigns each node-typed local of the slot that the stored class lies below in its tree (the injection of ownership 3.1), and `firstStore` names those pairs at that store. Applied to a scratch copy of `Translator.java` and given with `--plant`, the set is green: 19 judged methods pass, with their differentials, and the controls are unchanged |

## Checks of `run.sh`

1. lint and `fixtures build` of the five fixtures (seven units).
2. `achates evidence` on each fixture: the extraction, the headers' verdicts and reasons, and the differential of each ACCEPT part. When a
   unit's extraction stops, each of its judged methods is extracted alone, to name every shape that stops.
3. the controls against `expected/controls.txt`.

About 22 CPU s on the branch since F2's repair (round 3: U20.3 + S2.1 CPU s, eight units extracted, seven Lean packages for the
differential; 24 on the branch in round 2, when the listing's unit stopped); one JVM at a
time, no wall-clock limit. `--plant <classes>` runs every achates command with `<classes>` first on the install's class path (`java
-cp <classes>:<lib>/* achates.cli.Main`).
