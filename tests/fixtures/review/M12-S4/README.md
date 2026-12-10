# Review set M12-S4

The reviewer's round 1 on M12-S4 (`docs/reviews/M12-S4.md`): the repaired deep review families and the builder's two repaired
mutation patches.

**Property.** The deep tier's review families pass on main's code and no check is weaker than before the branch. A catalog
entry is a check of the suites: its patch plants the entry's `bug` and nothing else, so that what catches it is a suite that
sees the bug (decision "M5-F3b-guards", item 3: a failure of the planted component is no catch because "the runner cannot
tell the bug's effect from a patch that does more than its bug").

**F1, what this set holds.** `mutation/patches/ir-reader-switch-key-sign-dropped.patch` as repaired on the branch (`a299d3e00`)
plants two things: the entry's bug in `IrReader.java` (a key's leading `-` dropped) and a change of V-SWITCH-1's reading of a
key in `IrValidator.java`. The second refuses, with a reason code, every valid document whose negative keys do not stay in
order once the sign is dropped, and the lifter's own validation of its document meets it before any reader runs. The catalog
check now reads that refusal as the catch (`diff:smoke`, detection `error`, no input row), where the same entry was caught by
the oracle (`docs/runs/M5-mutation.md`, `docs/runs/C1-mutate-quick-final.md`: `oracle`,
`spec.LookupSwitch#unsortedScaled(I)I`). The patch without its reader's part gives the same verdict, so the entry no longer
says whether any suite sees a dropped sign.

| File | What |
|---|---|
| `run.sh [--deep] [<root>]` | the driver; exit 0 when nothing fails |
| `tools/S4Switch.java`, `tools/S4Own.java` | the probes: five switches (`one`, `wide`: the dropped sign keeps V-SWITCH-1's order; `down`: it breaks it; `min`, `pos`: nothing to change); helper programs, no marker |
| `tools/rest.py` | a patch less its part of one file |
| `tools/judge.py` | the judgement on the probes' table (A to D below) |
| `repair/ir-reader-switch-key-sign-dropped.patch` | the reviewer's proposal for the entry's patch: the reader alone |
| `expected/repair.tsv` | the proposal's six rows on the probes |

**Check 1 (the gate part).** The probes go through the product and through three plants, by review/M5-F3a's driver
(`tools/Plant5.java`, `tools/probes5.py`): the entry's patch, that patch less its part of `IrReader.java`, and the proposal.

- **A** no row is an error or the planted validator's: the plant refuses no document that the control takes;
- **B** the model of `one` and of `wide` changes (the entry's `caught_by`: "the model takes the wrong arm for a negative selector");
- **C** `min` and `pos` have no row (the entry: "the keys of a switch with no negative key are read as before"; -2147483648 keeps its bits);
- **D** the patch less its reader's part changes nothing.

On the branch: A, B and D fail for the entry's patch (three rows, each the refusal of `S4Switch#down`'s document; the rows of
the patch less its reader's part are the same three, one for one). The proposal passes all four.

**Check 2 (`--deep`).** The product's catalog check of the entry alone (`bin/achates mutate --targets all --tier quick --only
ir-reader-switch-key-sign-dropped`): caught, and the detection is the oracle's on a first method. On the branch the
detection is `error`.

**The proposal.** The reader drops the sign as the builder's reader part does and keeps the result only where the keys of
the switch, so read, still pass V-SWITCH-1 (no key twice, each case ascending, the cases ascending by their first key);
otherwise the keys are read as written. It changes `IrReader.java` alone, makes no document invalid (so nothing of the
planted component fails: no F3), and what it changes is a model. Measured in round 1 on a scratch copy of the tree with the
proposal as a second entry (`docs/reviews/M12-S4.md`, "The experiment").
