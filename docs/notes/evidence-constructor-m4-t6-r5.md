# M4-T6 round 5: constructor receivers from original JVM frames

The person's answer of 2026-10-06 about 22:55 authorizes the round-4
reviewer's frame-based repair of F4. `git merge main` was run first: already
up to date, main `a63290b6` being merged at `5852e55c`. Reviewer fixtures
and pins are unchanged.

`Weave` now makes a separate pass over each constructor that it will weave,
before inserting probes. An ASM 9.10.1 `AnalyzerAdapter` consumes the
original class with `ClassReader.EXPAND_FRAMES`. At each own-class `putfield`
and own-class `invokespecial <init>`, it inspects the operand stack's receiver
before visiting the instruction. A field write on `UNINITIALIZED_THIS`
and a delegation on `UNINITIALIZED_THIS` anywhere in the constructor cause
`CONSTRUCTOR_PREWRITE`. The two sites need not occur in code-array order.
Their co-occurrence is conservatively refused even on separate paths.

Inspection of the installed ASM Commons bytecode with `javap -c -p`
confirmed that the protected API-version constructor supports subclasses;
`visitFrame` accepts expanded frames only and restores locals and stack;
`visitFrameTypes` inserts `TOP` after `LONG` and `DOUBLE`; and `visitJumpInsn`
sets locals and stack to null after `GOTO`. Thus receiver indexing uses JVM
slots: one plus the field value's size, or one plus the sum of argument
sizes. A missing frame or receiver is treated as potentially uninitialized
at either relevant site, so old bytecode without frames cannot evade the
refusal. Initialized receivers and labels representing separate `new`
objects are distinct from `UNINITIALIZED_THIS`.

This fixes both the textual `PreWrite.asm` and reordered `Reorder.asm`
delegations, while preserving writes before `super(...)`, writes after
`this(...)`, and construction of a different object during delegation
argument evaluation. It replaces the round-4 code-order guard, leaving
probe placement and attribution comparisons unchanged. The existing
runner/ASM Commons content hashes invalidate witness memos (PLAN 10.3).

The new bytecode regression instantiates the reordered original class on
the JVM before requiring refusal. A compiler regression uses both javac
and ECJ to compile an inner constructor that writes its enclosing-instance
field and constructs another instance before `super(...)` (review N8).
It weaves the compiled classes, instantiates the recursive construction,
and checks the enclosing instance's identity. Existing boundary controls
continue to exercise the other two allowed field-write placements.

Acceptance results, the unedited `--deep` review set, and the single
foreground gate are recorded in `docs/runs/M4.md`, M4-T6 round 5.
