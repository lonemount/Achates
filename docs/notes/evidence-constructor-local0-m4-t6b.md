# M4-T6b: constructor result local 0

F5 of `docs/reviews/M4-T6.md` demonstrates that a constructor's local 0
can contain an argument at return, although the constructor's result for
monitor checks must be the constructed receiver. The person's routing of
2026-10-07 about 09:00 permits either tracking the receiver or refusing
constructors that overwrite local 0. This repair takes the refusal.

The existing original-bytecode pre-pass in `Weave` visits only constructors
that will receive probes: explicitly judged constructors, or fixture
constructors when call monitoring is enabled. Before any probes are emitted,
it refuses every store instruction whose destination is local 0 (`ISTORE`
through `ASTORE`) and every `IINC` of local 0, with `CONSTRUCTOR_LOCAL0`.
This includes stores on alternative or unreachable paths, before or after
delegation, and stores that restore the receiver. It is deliberately
conservative. The original F4 frame-based prewrite refusal is retained.

ASM's `visitVarInsn` delivers the logical store opcode and index for compact
and wide encodings, so the guard does not depend on the byte encoding or
code-array ordering. Existing constructor boundary tests remain controls for
writes before `super`, after `this`, reordered prewrites, and javac/ECJ inner
construction. New tests instantiate JVM-valid constructors that overwrite
local 0 with each reference/primitive store kind, confirm the real receiver
has no stored field, and require refusal. An unjudged fixture constructor
is also refused with call monitoring enabled, and remains usable without
probes.

The witness memo already hashes the evidence artifact through
`MonitorRun.codeClasses()` and `Hashes.code`, and the ASM and Commons
artifacts. Changing `Weave` therefore invalidates old witness results
(PLAN 10.3); no cache comparison or budget changes are needed.

The builder's path checker denies `tests/fixtures/review/**`, including the
requested `tools/objects.txt` change. No author, role or hook was changed.
`docs/notes/m4-t6b/judge-F5.patch` is the exact one-line prefix removal for a
reviewer or human to apply. A scratch copy of the complete set with only
that patch applied passes: 136 CLI expectations, memo equality, and 76
judged object pins, zero failures. Running the same judged object pins with
the pre-repair `Weave` compiled ahead of the install fails F5 alone: the
innocent path reports `activations 1, checks [1, 3]`. The repaired refusal
also applies to the guilty-path control, whose unchanged pin permits
`failure:`. The checked-in set is otherwise untouched.

Run output and the single foreground gate are recorded in `docs/runs/M4.md`
under M4-T6b. Review is requested in `docs/reviews/M4-T6b.md`. The reviewer
pin commit must land before M4 closes.
