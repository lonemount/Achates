status: quick check, round 2 (promise package v2, leaf classes: F1 closed, F2 closed; the reviewer neither approves nor rejects, the person decides)

# Promise package v2, round 2: the reviewer's quick check

**Reviewer**, 2026-10-05, on branch `M4-T16a` at `274a8473`, as the M4-T16a section of `plan/M4-tasks.md` ("The quick checks") says. This check confirms only whether F1 and F2 of `docs/reviews/promise-v2.md` are closed by the text of round 2. It looks for no new finding, files no fixture and runs no gate.

Read: `git diff 4969b4c3...HEAD -- docs/promise/` (the three changed files, in the hunks and their context: `assumptions.md` section 1 "Analysed classes" and "Leaf class", section 2 `closed_world`'s case 2 and its bullets, section 5; `same-behavior.md` section 2, the leaf row; `soundness.md` 3.1, 6.1 and 7); `docs/reviews/promise-v2.md`; the lead and sections 1, 3 and 4 of `docs/notes/promise-v2-revision.md`. To check two citations the new text makes: `docs/scan.md` section 2 (units) and `docs/value-format.md` section 5. Not read: `docs/reviews/promise-v2-second*.md`, section 2 of the note.

## F1. Which classes the subclass search reads: **closed**

The finding asked for one of two sentences; the text takes option (a). `assumptions.md` section 1, "Analysed classes", now says: "From M4, every class whose class file is on the class path of the run of Achates that wrote the method's IR document (`achates extract`'s; for `achates scan`, the unit's, `docs/scan.md` section 2), other than a platform class …, whatever entries the run has", and under it:
- the set does not depend on the entries, on which methods a scan reports, or on the closure of 7.1; "A subclass in the same jar as a class, or in another element of that class path, is an analysed class";
- "To read a class file is to parse it: a class that cannot be linked (`docs/ir-spec.md` L12) is still read, and so is one whose name the IR cannot write", which answers the finding's second question (the class opened for its `super_class` that the tool could not link is analysed: `Cell` is no leaf, `put` is refused);
- "A class file on that class path that Achates cannot read is a failure of the tool, never a class left out", which replaces "one that could not be read, say";
- "A class whose class file is not on that class path is not an analysed class", which is the one way a class is outside by name.

The sentence that admitted reading B, "one outside a scan's filter", is gone, and so is "Why the analysed classes, and not the class path" in its old form: the bullet now speaks of the *program's* class path (a plugin's jar). The three examples under `closed_world` ("An example (M4)", "A mistake stays visible", "A chain through a class outside") say "on the class path given to Achates" where they said "in a jar that Achates read", and "A mistake stays visible" adds "whatever entries the run has (section 1)". The lifter's row of `soundness.md` 6.1 says the records come from "reading every analysed class (`assumptions.md` section 1)", the same set. The phrases "code that Achates did not read" that remain (`assumptions.md` standing condition 2, `soundness.md` 3.1 and 7) speak of platform code and of members linking resolves, which the new definition keeps outside by name; they do not reopen the set.

The scenario of the finding is decided: `p.Tagged` in `app.jar` is an analysed class under any `--entry` filter, rule 4 gives its record, `Cell` is no leaf class, and `put` is refused. For `achates scan` the set is the unit's class path, which `docs/scan.md` section 2 defines (a build directory is cut at its roots, each a unit that searches only itself), so it is definite there too.

Two sentences of the new text point at documents that do not yet say what they are cited for, and the person should know it when approving: "`docs/ir-spec.md` 2.6 says for which methods" (the tool's failure on an unreadable class file) and L34's "the class files of the run" are routed to M4-T16b (note, section 3), and the branch `M4-T1a` text does not yet carry them. Neither leaves the set open: the promise fixes the set itself, and the citations say where the tool's failure behaviour will be written.

## F2. The leaf row's clause and the two M4 cases, untestable by construction: **closed**

Both parts the finding asked for are in the text.
- `soundness.md` section 7, "What no run exercises", has a bullet for the clause: "an object of a subclass of a leaf class `C`, which the row of `same-behavior.md` section 2 for `C` makes equal to no model value. The value format writes an object by its declared class's fields (`docs/value-format.md` section 5), so no comparison checks the row's clause 'the object's class is `C` itself', and a run that met such an object could pass." `docs/value-format.md` section 5 says what the bullet cites ("Class name given by the descriptor, so not repeated in the value"). The first bullet of the list also now reads case 2 as "an object that the activation meets that is an instance of a class outside the analysed classes that extends a leaf class".
- `assumptions.md` section 5 no longer states the harness meets cases 1 and 2 as a bare fact: "A hook must return an object whose class is the declared class itself, and each object reachable from it through a field must be of that field's declared class itself; the harness checks both (`docs/fixture-format.md` 9.1, from M4-T15b)." The hidden-class hook of the finding breaks the stated rule, and the check catches it. The new paragraph at the end of the section says the rest: "`closed_world` is not covered by 'never a pass'. An execution that broke it could end as the model does, and its run would then pass … No run breaks it, by the construction above, and `soundness.md` section 7 lists it with what no run exercises."

One dependency, which the text itself dates: `docs/fixture-format.md` 9.1 does not yet carry the hook rule, and no harness check exists; both are M4-T15b's (note, section 3), and the sentence says "from M4-T15b". Until that task merges, "No run breaks it, by the construction above" rests on hooks that follow a rule the format has not yet written. That is the routing the finding proposed (the rule belongs to the test writer's format), not a sentence that leaves the finding open.

## Not done here

No new finding was looked for, and none is recorded. No fixture, no `make gate`. The reviewer neither approves nor rejects; the person decides.
