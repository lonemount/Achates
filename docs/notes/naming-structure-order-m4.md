# M4-T4a round 3: field descriptors and structure order

Read on 2026-10-06: [JVMS SE 21 §4.3.2, Field Descriptors](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.3.2), `docs/ownership.md` section 3, and review round 2's F5 in `docs/reviews/M4-T4a.md`.

The JVMS distinguishes an object descriptor `L<ClassName>;` from an array descriptor `[` followed by a component descriptor. Thus `[Ls2/D;` describes an array, even though its component descriptor names `s2.D`. The specification supplies this distinction; Achates chooses which descriptors its structure-order search follows.

`docs/naming.md`, "The structures (`Types`)", now explicitly follows only fields of class type `L<c>;`. It skips array fields at any depth, including arrays whose elements are classes. The search still starts at every class record, visits each once and writes only value and owned classes. Accepted structures' array fields have primitive leaves under the ownership rules; skipping those fields loses no structure dependency.

This takes the unchanged `TypesOrderArr` pin's reading: the self-reference `next : Ls2/A;` stops at the visited set, `ds : [Ls2/D;` adds no visit, and `e : Ls2/E;` visits `s2.E`. The structures appear as `s2.E`, `s2.C`, `s2.B`, `s2.D`. The review's `dfsArrayFields` alternative follows the component class and produces different bytes. No fixture or pin needs to move.

F6's dropped reference-result call already takes an allocation number under the text and the `DropCall` pin. Round 2 assigns its checker implementation to M4-T2b; no sentence change is requested here.
