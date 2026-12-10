# C2-T1x Round 3 call evidence

`docs/ownership.md` sections 5 and 8 and `docs/ir-spec.md` sections 3.3 and 3.5 define the edges used by the callable closure. A call counts anywhere in a method’s body or outlines, including unreachable statements. A call statement supplies its own `line`. A call that supplies an assignment’s entire value uses the assignment’s `line`. Both can lack a line. An admitted JDK target has no program-callee edge.

`JsonTree.parse(byte[])` supplies object members, array items and integer values from the same bytes the test gives to `IrReader`. Walking the tree gives the test each call’s target and statement line independently of the checker’s call scan. The manifest’s `callees` check and the grounding check for rejected cycles still run.

`docs/ownership.md` sections 5.1, 7 and 8 specify the exact marker entry-only reason (`UNSUPPORTED_TYPE:<marker descriptor>` with neither `at` nor `line`). A marker outside the final callable set carries closure reasons even when it has its own reasons. Reasons are a set, so multiple calls with the same target and line require one identical reason. Ordinary methods rejected on their own judgement keep their own reasons.
