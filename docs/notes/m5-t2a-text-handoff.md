# M5-T2a: text handoff after step 0, round 2

Builder-trusted, 2026-10-09, branch `M5-T2a`, starting at `890d80ff`.

## Where this session stopped

Step 0 round 2 has no finding. The next prerequisite in
`plan/M5-tasks.md` (Summary, Order, M5-T2d step 2, and M5-T2a's
builder-trusted text) is **M5-T2d's committed listing of the redesigned
E3**. The available branch tip is `d99464b6`, and the only listing commits
on that branch are `07298a28` and `d99464b6`. Its
`docs/jdk-model-closure.txt` still starts with `format achates-jdk-closure/1`
and includes initialization and open-dispatch facts. Its round-2 note
describes the repair of the first design, not step 2 of the redesign.
Read this evidence with `git show M5-T2d:<path>`; no other worktree was
entered or changed.

The authoritative text has therefore not started. The insertion draft
below carries every note R2-N1 to R2-N7 forward without treating the
architect's measurement as the missing gate listing. It is a draft for
the next session, not an amendment to E1, E2, E3, or the approved promise.
`docs/reviews/M5-T2a.md` retains the reviewer's step-0 status and findings.

## Insertion draft: E3 in docs/ir-spec.md, beside section 7.1

### R2-N1: encoded forms and instruction positions

G includes the short and `wide` encodings of `iload`, `lload`, `aload`,
`istore`, `lstore`, `astore`, and `iinc`. A widened encoding is judged as
its modified instruction with its full local index and increment. It
counts as one instruction. Widening does not admit `ret`, floating-point
loads or stores, or any other instruction outside G. `goto_w` is judged
as `goto` with its full branch offset and counts as one instruction.

An instruction's index in the listing is its ordinal, starting at 1,
among the method's actual instructions. Labels, frames, line records,
operands and switch padding do not count. A bytecode offset, when given,
is a separate position starting at 0 in the method's `Code` array;
the offset of a widened instruction is the offset of `wide`.
`Arrays.rangeCheck(III)V`'s first rejected instruction in the reviewed
measurement is instruction 4, bytecode offset 5. The listing must state
which of these positions it prints.

### R2-N2: constants by tag

G admits `ldc` and `ldc_w` only for `CONSTANT_Integer`, and `ldc2_w` only
for `CONSTANT_Long`. A `CONSTANT_Dynamic` is outside G even when its
descriptor is `I` or `J`. Its bootstrap execution would otherwise evade
the closure's `invokestatic` edges. Strings, classes, method handles,
method types, floating-point constants, and every other constant-pool
tag are outside G.

### R2-N3 and R2-N4: resolution and access

Each `invokestatic` edge uses a `CONSTANT_Methodref`. Its symbolic owner
must resolve to an accessible class, not an interface. Resolve the method
by JVMS 5.4.3.3, including access control under 5.4.4, and require the
resolved method to be static. A public member alone does not make its
symbolic class accessible. Check run-time packages and module access,
not just member flags. An unresolved or invalid edge stops the render;
it does not silently leave a method out of the closure or admit the row.

For G's calls inside the pinned image, accessibility is the JVM's,
including its nestmate test for a private member. A shared nest-host name
alone is insufficient: the test also validates nest membership. This
differs from L19's conservative link for lifted program calls, which
continues to leave private calls to another class out. No admitted E1
closure in the reviewed measurement needs private nestmate access.
Confirm this reading against M5-T2d's step-2 listing and its `Nest` plant;
do not silently substitute the measurement program's stricter test.

### R2-N5: termination is checked per modeled row

G permits backward branches and gives no termination guarantee.
Admission by G is necessary, not sufficient for a model. In particular,
G can admit a method that diverges on an input; neither a timeout nor a
model that always returns establishes the promise's divergence bullet.
For each E1 row admitted by the final listing, record its termination
argument and make its model total: its outcome is `ok` or `throw`, never
`div`, on the executions inside A.

The step-0 measurement's 29 candidates have these arguments. The final
text must confirm them on the required listing; the table is not a
substitute for it.

| Rows | Count | Termination argument |
|---|---:|---|
| `System.arraycopy` | 1 | The primitive-array native validates its operands, then copies finitely many elements without Java callbacks. |
| `Math.abs`, `min`, `max`, each for `I` and `J` | 6 | Finite paths, no backward branch or call in their bytecode. |
| All five `Integer` rows | 5 | Finite paths, no backward branch or call. |
| All five `Long` rows | 5 | Finite paths; the two zero-count rows call the corresponding terminating `Integer` row. |
| Whole-array `Arrays.fill`, each of the six element types | 6 | The only loop increments `i` from 0 to the fixed array length. At every store `i < length`; `length - i` decreases. A JVM array length is at most 2147483647, so the final increment cannot wrap. Null throws before the loop. |
| `Arrays.copyOf`, each of the six element types | 6 | Finite paths with a terminating clone or allocation, `Math.min(II)I`, and primitive `System.arraycopy`; null or a negative size throws, and allocation failure is `no_oom`'s. |

`TreeInfo.firstFlag(0L)` from R2-N5 demonstrates why the argument is per
row rather than a consequence of G. It is not an E1 row and gains no
model. Termination of class initialization remains subject to `clinit_ok`.

### R2-N6: clone and freshness

The permitted array clone is shallow: it allocates a new outer array
with the same elements. Cloning a nested primitive array shares its
subarrays with the source. This does not imply freshness of the complete
footprint. E1 has only one-dimensional primitive-array parameters, so
its `copyOf` results have fresh footprints, even when the requested
length equals the source length. A future row taking a nested array
needs its own summary and review; G alone does not provide either.

Put the footprint distinction beside `copyOf`'s fresh-result summary in
`docs/ownership.md` 5.1 too. Do not grant a general fresh-result summary
to every clone that G permits.

### R2-N7: complete closure and initialization facts

The closure is the least set containing the root and every resolved
`invokestatic` target of every method in that set. Scan the entire code
of each method for those edges, including instructions after its first
instruction outside G and code that would not execute. A method's
negative verdict does not truncate its outgoing edges. Array-clone
sites are recorded separately as the permitted native operation;
neither initialization nor dispatch is a closure edge.

The initialization facts name the declaring class of the root and of
each resolved static target, rather than the instruction's symbolic
owner. Record the superclass and superinterface prerequisites prescribed
by JVMS 5.5 step 7 as well. These are potential initialization requests;
the listing does not assert that they run on every call or expand the
code of their initializers. Their completion and errors are `clinit_ok`'s.
For E1, `Integer` and `Long` have `Number` and `Object` as superclass
prerequisites. Confirm the full sets on the final listing.

## Specs inspected and what they establish

- [JVMS 6.5, wide](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.wide)
  treats the embedded opcode as an operand of the widened instruction.
  [goto_w](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.goto_w)
  changes branch encoding, not the branch's behavior.
- [JVMS 4.4](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.4)
  distinguishes literal numeric constants from dynamic constants.
  [ldc](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.ldc)
  may resolve a dynamic constant, so checking the pushed type is insufficient.
- [JVMS 5.4.3.3](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.4.3.3)
  first resolves the symbolic class and rejects an interface;
  [5.4.4](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.4.4)
  checks class access as well as member access and validates nests.
- [JVMS 5.5](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.5)
  initializes the resolved method's declaring class with its prescribed
  prerequisites. Initializers are not body-call edges in this design.
- [JLS 10.7](https://docs.oracle.com/javase/specs/jls/se21/html/jls-10.html#jls-10.7)
  makes a nested array clone shallow; a fresh outer identity does not
  establish a fresh footprint.

The row counts, first rejected instruction and termination shapes above
come from the repository's `docs/notes/m5-t2a-redesign.md` and the review's
R2-P1, R2-N1 and R2-N5, not from the general JVM specification.

## Resume checklist

1. Read the newly committed M5-T2d step-2 listing through git, record its
   exact commit and digest, and compare its facts with step 0's probes.
   Confirm R2-N2's `Condy`, R2-N3's `ItfRef` and `Hidden`, R2-N4's `Nest`,
   and R2-N7's complete traversal and initialization facts in the listing
   program's tests. A mismatch is a finding, not a reason to weaken E3.
2. Write the full builder-trusted text in `docs/ir-spec.md`,
   `docs/ownership.md`, and `docs/naming.md`, incorporating the draft in
   its stated places. Still required: E2 and the IR call form, validator
   rules for platform targets, null-check order, each row's final verdict,
   native reasons and remaining errors, model names and conformance names,
   ownership summaries with the overlapping-arraycopy exception and
   writes to statics, and the excluded template's writer and package
   checks. Read M5-T1a's state before reconciling the statics text.
3. Run the task's acceptance (`make gate` once). Record its table; an
   otherwise-green budget-only failure counts without a rerun. Run
   `make t0`, which must pass before committing. Move M5-T2a to Done only
   when the task is complete, and request the text review with first line
   `status: requested`, range `main...M5-T2a`, and the implemented sections.

No acceptance gate or review request was run for this incomplete text
task. `git diff --check` passed. Foreground `make t0` passed, exit 0,
6.6/60 s; its Gradle tests reused the existing content-keyed pass and
the smoke differential found no affected code. The hook runs t0 again
at the commit.

| T0 step | Result | Seconds |
|---|---|---:|
| Content hash of the checkout | ok | 1.7 |
| Gradle test (excluding deep, gate) | ok (memoized) | 0.0 |
| Install the achates command | ok | 0.2 |
| Fixture lint | ok | 0.5 |
| Fixture build (affected) | ok | 0.6 |
| Fixture list | ok | 0.5 |
| Golden IR and Lean (affected) | ok | 0.6 |
| Lake build AchatesExec | ok | 0.1 |
| Smoke differential (affected) | ok | 0.3 |
| Total | ok | 6.6 |
