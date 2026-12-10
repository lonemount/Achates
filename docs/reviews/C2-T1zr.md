status: approved (round 2)

Range `afc110d4f..C2-T1zr` (head `d19d31d00`), `lean/AchatesProof/Tv/Walk.lean`, 45 lines added and 13 removed.

# C2-T1zr — the scalar walk's joins and the callee diagnostic

## Request

Review the change to the translation-validation walk made for the classes J1, J2 and C of `docs/runs/c2-t1zq.md`: find
every way the changed walk can accept a model whose meaning differs from the bytecode's; in particular whether, where a
local leaves a comparison at a join, the walk itself establishes in Lean that nothing reads it before it is bound again
(forward and backward, loops, recursion, calls, exceptions, a local of a wide type); whether every check the walk made
before still runs where it ran; whether the class C error is true to what stopped the walk. Build cases, file them
under `tests/fixtures/review/C2-T1zr/`, run them and the diagnosis's cases and controls. One round, everything.
What the walk must establish: `docs/achates-design.md`, "Translation validation" (line 307), and
`docs/promise/proof-templates.md`, "The generated theorem" (line 127).

## Review — Round 1 (2026-11-30)

**Rejected: three findings (F1, F2, F3), each a case that fails on the branch, each with its repair.** None is an
acceptance of a wrong model: I found no way to make the changed walk accept one. F1 and F3 are true correspondences of
the class the change set out to repair that the changed walk still refuses with J1's and J2's own error. F2 is the
class C defect through the second record that the forward walk reads from the backward walk.

### The property

`achates_tv` closes `<fn>.tv : Sem.tv Ir.doc "<id>" <fn> <writes> <words>` for a covered scalar method exactly when the
model agrees with the IR's semantics: never for a model that differs (the kernel checks the proof, the validation check
fixes the statement and the axioms), and always for one that agrees ("A covered method whose proof fails is a bug to
fix", design, line 308). A local that a join's proof no longer compares is one nothing reads before it is bound again,
and the join's proof holds for every value of it. A failure's message names what stopped the walk.

### The questions of the request

1. **Is it established in Lean that nothing reads the dropped local? Yes, by the join's lemma, not by the analysis.**
   `joinInputNames` is an unverified computation that only chooses which names the lemma speaks of. The lemma of a
   local join (`initProof`, line 1736) and of a helper join (`forwardRegion`, line 1343) is
   `∀ xs locals, Sim doc ⟨locals, heap, statics⟩ names → relation (exec rest k) model`, where
   `Sim doc s names := ∀ name value, lookup names name = some value → lookup s.locals name = some value`
   (`Tv/Step.lean:30`). A dropped local is absent from `names`, so the lemma is proved for every `locals`, whatever the
   dropped local holds. Every read of a local in the lemma's proof is justified by that `Sim` (a read of an unnamed
   local has no proof and the walk stops). At each entry `projectSim` proves the lemma's `Sim` from the entry's, name
   by name, and stops with `join local … differs` where the entry's value is another term. The kernel checks the whole
   term. So an analysis that dropped a live local could only make a proof fail. This holds on every path the request
   names, since each goes through that one lemma: the backward walk (same lemma, `relation` by direction; shown apart
   below), a loop after the join (walked inside the lemma under the same `Sim`), a recursive method's helpers (the
   changed site), a call's argument and a divisor check (both read through `Sim`), a `long` (locals are names, one
   binding each, never slots).
2. **Does every check still run where it ran? Yes.** The diff removes no `unless`, `isDefEq` or `throwError`.
   `projectSim` runs at the same jumps over a list that is a part of the old one; `unused mutual helper` and `unused
   model join` stand; the new handler of the forward walk rethrows on every path, so no failure of either walk can end
   in a theorem. The backward helper contexts (`mutualLoop`, line 1398; `backwardMethods`, line 2154) are unchanged.
3. **Is the class C error true to what stopped the walk? For the record it was repaired for, yes; for the other
   record the forward walk reads, no (F2).**

### Finding F1 — a loop after the join keeps every name the statements after the loop read, so J1's error remains

`joinInputNames`, the new `loop` case (lines 411-418): `return afterLoop ∪ (← joinInputNames args[1]! iter …)`. The
union keeps a name that the statements after the loop read even when the loop binds it on every path to its exit. The
emitter's liveness is exact there (the model's join does not take the name), so where an arm before the join rebinds
that name and the join follows a loop block, the join's proof still requires the entry's value of a dead local:

```java
public static int k1(int b, int n) {          // probes/Q.java
    int k0 = 0; boolean a = false;
    do { k0 += 1; a = k0 >= b; } while (k0 < 14);
    if (n > 0) { b = 1; }                      // b is dead here: the loop below binds it before any read
    int k1 = 0;
    do { b = k1 + 1; k1 += b; } while (k1 < 20);
    return k0 + k1 + b;
}
```

`achates_tv: t.Q#k1(II)I: stuck at statement /body/3 (assign), forward` / `join local "b" differs from the simulated
state`, under ecj and javac: J1's error on a true correspondence. Every instance I found, all filed:

| Case | Shape | On the branch | On the base `afc110d4f` |
|---|---|---|---|
| `Q` k1, k4 | as above (k4 with J1's forward first loop) | refused | refused |
| `S` s12 | the same, with `c` live | refused | refused |
| `N` n12 | nested later loops: the inner one binds `b`, the outer one reads it after the inner one | refused | refused |
| `ReturnInLoop` | a document whose last statement is a loop that returns from inside: after it stands the method's end, for which `joinContinuation` gives every name (`.finish`), and the union keeps them all | refused | refused |

The controls close: k2 (no loop block before the join), k3 (`b` bound on some paths only, so live), k5 (a `while`,
which may run zero times, so live), n11 (nothing reads `b` after the loop). `ReturnInLoop` is a valid document
(`achates check` accepts it) that the structurer never writes: from Java source it hoists such a return behind a break
(`probes/T.java` t1, t6, t7 close). It is the same rule all the same and the repair covers it.

**Repair** (the first hunk of `tests/fixtures/review/C2-T1zr/repair/Walk.patch`): the last line of the `loop` case
becomes `joinInputNames args[1]! iter lexicalNames`, without the union, and the comment's last sentence says why. The
names read after the loop are inputs only along a path to this loop's break that does not bind them, and `iter`
already carries them at the break target (`breaks[label] := afterLoop`). The first-iteration argument of the comment
needs no union: for the body's transfer `B` (with the after-loop names at the break), the least fixed point of
`L = B(L)` is `B({})`, because a later iteration can read first only what a first one can.

### Finding F2 — a backward stop before a helper is reached is reported as `tv.helper.scope.mismatch`

The diagnosis's class C: the forward walk reads what the backward walk recorded, so when the backward walk stops
early the forward walk fails on the missing record and its error is reported first. The change repairs this for the
association index (the tag `missingAssociationTag`). The forward walk reads a second record of the backward walk in
the same way: the helper scopes (`recordRegion`, line 2405, read by `forwardRegion` at line 1328). A model wrong in a
first helper join, before the jump to the second helper, stops the backward walk before the second helper's scope is
recorded; the forward walk then stops at its scope check before it walks anything:

```text
achates_tv: t.D#d1(II)I: tv.helper.scope.mismatch                                       (a recursive method, probes/D.java)
achates_tv: t.D#d4(II)I: stuck at statement /body/4 (loop), forward / tv.helper.scope.mismatch   (a loop block inside one)
```

Neither names the statement that stopped the walk (`/body/3 (assign)`, `/body/4/body/2 (assign)`: `assignment
expression differs from the model binding`, backward) nor says that a model differs. The theorem fails rightly; the
message is as untrue as class C's was, and by the same cause. d2 (a loop block of a plain method, whose forward walk
checks no scope) is reported truly. Same on the base.

**Repair** (the last hunk of `repair/Walk.patch`): line 1329 becomes
`throwError (MessageData.tagged missingAssociationTag "tv.helper.scope.mismatch")`. `buildTyped` then reports the
backward error when the backward walk failed, and the forward one, unchanged, when the backward walk passed (a real
scope mismatch). With it: `t.D#d1(II)I: stuck at statement /body/3 (assign), backward / assignment expression differs
from the model binding / in callee t.D#d1(II)I` and `t.D#d4(II)I: stuck at statement /body/4/body/2 (assign), backward /
assignment expression differs from the model binding`. The tag's name and the comment in `buildTyped` ("lacks an
association") may then say "a record of the backward walk"; I leave the words to the builder.

### Finding F3 — an `outlined` statement after the join keeps every name, so J1's and J2's errors remain

`joinInputNames` has no case for `Sem.Ir.Stmt.outlined`, the one statement kind of a scalar method's body that still
falls to `| _ => return lexicalNames` (line 419). The structurer writes it for the inside of thirty-two nested ifs (31
do not outline; one of the thirty programs `achates gen --features=m2 --count=30` wrote holds one). After such a
statement every bound name is an input of the join, as it was after a loop before this change:

```text
achates_tv: t.O#o1(II)I: stuck at statement /body/4 (assign), forward / join local "b" differs from the simulated state   (J1's shape)
achates_tv: t.O#o3(II)I: stuck at statement /body/5 (assign), forward / join local "a" differs from the simulated state   (J2's shape)
```

under ecj and javac (`probes/O.java`; o2, where `b` is never rebound, and o4, where the outline's body reads `b`,
close). Same on the base.

**Repair** (the middle hunks of `repair/Walk.patch`): `joinInputNames` and `joinContinuation` take the context, and a
case `outlined` reads the outline's body in place with the statement's own continuation,
`joinInputNames c (← semApp c ``Sem.Ir.Outline.body #[outline]) {flow with normal := ← next} lexicalNames (seen.insert id)`,
as `Sem.runStmt` runs it (`Run.lean`, `.outlined`: the body's completion is the statement's) and as the walk walks it
(line 1191, the same `k`). An id that is no literal, an outline the context does not hold, or one met again inside
itself (`seen`) keeps every name, as before.

### The repair, checked

`repair/Walk.patch` (107 lines, 46 changed) applies to the branch's file (`git apply --check`). I compiled the patched
file alone into a scratch copy of the library's objects under `build/` (nothing of the product was changed, and Lake
built nothing) and judged every package of the set against it with `tools/judge.py`: 49 of 49 ok, the eight planted
packages' refusals included (S planted 12 of 12 by the forward walk and by the backward walk alone, C planted 5, D
planted 3 with the true messages, O planted 1). Ten packages of the generated programs (59 theorems, the one with an
`outlined` statement among them) closed against it; all thirty (173 theorems) closed against the first hunk alone.
Round 2 checks the builder's text against the patch, `make proofs`, and the set's `run.sh --deep .` at exit 0.

### What I tried that did not break it

- **Stale values (the request's case).** Twelve planted models, each wrong only in that it reads a stale value at or
  after a join (`expected/plants-S.tsv`): the join reads the method's variable instead of the rebound one after a
  later loop (s1), inside the loop on every iteration (s2), only after the loop's `continue` (s3), only after its
  `break` (s4), of a `long` (s6), after the diagnosis's backward loop shape (s7), by a call's argument (s8), by a
  divisor check, where the stale value throws and the bytecode does not (s9); a recursive method's first helper hands
  its own stale `a` to the second (s5); a loop block's body hands a stale `c` to its helper (s10); the model reads a
  local the join dropped (s11); the model reads the entry's `b` where the method reads the loop's (s12). All twelve are
  refused under both compilers, ten at the join (`join local … differs from the simulated state`), s11 and s12 at the
  read (`completion differs from the model result`); by the backward walk alone as well (`tools/backward.py`), and by
  the walk with the repair. The same with an `outlined` statement between the join and the read (O planted, o4).
  An earlier form of the plants (the rebinding keeps the old value, `let b := b`) is refused one statement earlier, at
  the assignment, so it never reached the join; I replaced it.
- **Honest shapes, base against branch** (the base's `Walk.lean` compiled alone into a scratch copy of the objects, the
  packages judged against both). Under ecj the base refuses 13 of the 22 methods of `P` and `R`, all 7 of `T`, 8 of the
  13 of `N`, 2 of the 14 of `S`, 2 of the 4 of `D`, 2 of the 4 of `O` and 2 of the 5 of `Q`; the branch refuses only the
  shapes of F1 and F3 among them (k1, k4, s12, n12, o1, o3). No method that the base closes is refused by the branch. Thirty generated programs (`achates gen --features=m2 --count=30 --seed=7741`, 173
  theorems, one package a class): all close on the branch.
- **The callee diagnostic.** `C` planted: on the base the recursive caller `rm` reports `callee has no checked model
  association / in callee t.C#pa(II)J`; on the branch all four callers report `completion differs from the model result
  / in callee t.C#f(II)I`. The tag survives the `in callee` wrappers because line 1509 now keeps the message as
  `MessageData`; no code routes a proof by a message's text or tag (`Tactic.lean`, `Method.lean`, `NodeDiagnostic.lean`
  read by grep).
- **Labels.** A block does not catch a `continue` and `withBreakTarget` leaves `continues` alone; a loop sets both;
  an inner label shadows an outer one in both maps; a label that is no literal keeps every name (as before the change).
  `Sem.runLoop` repeats on normal completion and on its own `continue`, which is what `withLoopTarget label {}` models.

### Sets run

One Lean build at a time on cores 18 and 19; the peak of the container's memory was 3.5 GB (`memory.peak`).

`tests/fixtures/review/C2-T1zr/run.sh .` (gate part), on the branch, exit 1, 36 CPU seconds:

```text
FAIL Q (ecj): t.Q#k1(II)I: stuck at statement /body/3 (assign), forward / join local "b" differs from the simulated state; t.Q#k4(II)I: stuck at statement /body/4 (assign), forward / join local "b" differs from the simulated state
FAIL ReturnInLoop: t.T#t1(I)I: stuck at statement /body/4 (assign), forward / join local "b" differs from the simulated state
FAIL D-planted (ecj): t.D#d1(II)I is refused with `tv.helper.scope.mismatch`, want /^stuck at statement …/; t.D#d4(II)I is refused with `stuck at statement /body/4 (loop), forward / tv.helper.scope.mismatch`, want …
C2-T1zr review: 3 FAIL
```

`run.sh --deep .`, on the branch, run in seven parts by `CASES` (each within the foreground limit), about 20 minutes:

```text
FAIL Q (javac): t.Q#k1(II)I: … join local "b" differs …; t.Q#k4(II)I: … join local "b" differs …            (F1)
FAIL S (ecj): t.S#s12(II)I: stuck at statement /body/4 (assign), forward / join local "b" differs …          (F1; javac the same)
FAIL N (ecj): t.N#n12(II)I: stuck at statement /body/4 (assign), forward / join local "b" differs …          (F1; javac the same)
FAIL D-planted (javac): t.D#d1(II)I is refused with `tv.helper.scope.mismatch` …                              (F2)
FAIL O (ecj): t.O#o1(II)I: … join local "b" differs …; t.O#o3(II)I: … join local "a" differs …               (F3; javac the same)
FAIL O-planted (ecj): t.O#o1(II)I: …; t.O#o3(II)I: …                                                          (F3: the package's unplanted o1 and o3; javac the same)
PASS: S-planted (ecj): 2 theorem(s) proved, 12 planted refused          PASS: S-planted (ecj): backward alone, 1 proved, 12 planted refused     (javac the same)
PASS: P (ecj): 11 theorem(s) proved, 0 planted refused                  PASS: P (ecj), the validation check: 11 accepted, 11 validated, 0 uncovered   (javac the same)
PASS: R (ecj): 11 theorem(s) proved, 0 planted refused                  PASS: R (ecj), the validation check: 11 accepted, 11 validated, 0 uncovered   (javac the same)
PASS: T (ecj): 7 theorem(s) proved, 0 planted refused                   PASS: T (ecj), the validation check: 7 accepted, 7 validated, 0 uncovered     (javac the same)
PASS: C (ecj): 7 theorem(s) proved, 0 planted refused                   PASS: C (ecj), the validation check: 7 accepted, 7 validated, 0 uncovered     (javac the same)
PASS: C-planted (ecj): 2 theorem(s) proved, 5 planted refused           (javac the same)
PASS: D (ecj): 4 theorem(s) proved, 0 planted refused                   PASS: D (ecj), the validation check: 4 accepted, 4 validated, 0 uncovered     (javac the same)
```

**The diagnosis's cases and controls** (the set's `diag-*` rows, sources read from `docs/runs/c2-t1zq/cases`), ecj and
javac, each with the validation check: 22 of 22 PASS, 44 lines. `j1-loop-block`, `j1-loop-block-backward`,
`j1-control-live-after`, `j1-control-no-later-loop`, `j1-control-plain-loop`, `j2-recursive`, `j2-control-one-join`: 1
theorem each; `c-after-failing-callee`, `c-control-after-passing-callee`: 3 each; `g0468-m0`: 2; `g0672-m2`: 5.

In all on the branch: 13 FAIL lines (F1: 7, F2: 2, F3: 4), every other line PASS. The gate's part fails on the branch
by design until the repair is in.

### Observations

- **O1.** A recursive method's own backward stop is reported `… / in callee <its own id>` (d1 above with the repair;
  s5 by the backward walk alone). The wrapper is older than this change; the id is right, the word "callee" is not.
- **O2.** For a handwritten document (no prepared order) `regionOrder` (line 717) also reads the recorded scopes, to
  filter the helpers' order. Only the library's own tests walk such documents; the emitter's packages take the
  prepared order. Not filed.
- **O3.** The planted s12 is refused at the return, not at the join, on the branch: a join's lemma is proved at its
  first jump before that jump's `Sim` is projected, so the lemma's own failure comes first. Both stops are true.
- **O4.** `joinContinuation` gives every name at the method's end (`.finish`). After the repair of F1 nothing reads
  it on a path that a valid document can take (a method ends by a return or a throw); it is the safe value.
- **O5.** The base walk closed the first ten of the thirty generated programs, so that seed's programs do not hold
  J1's or J2's shapes there; the comparison of base and branch rests on the written probes, the generated programs on
  the branch only show that nothing else broke.
- **O6.** The gate's part of the set runs three packages (36 CPU seconds beside a busy host); F3's class is in the
  deep part only, because its thirty-two-deep chains would take the part to about 56 CPU seconds, near the cap.

## Builder request, round 2

Review `7cc87abc9..C2-T1zr` through the commit carrying this request. The
proof-walk change is in `lean/AchatesProof/Tv/Walk.lean`. The governing
sections are `docs/ir-spec.md` §§3.3, 3.5 and 4, “Translation validation” in
`docs/achates-design.md`, and “The generated theorem” in
`docs/promise/proof-templates.md`.

- **F1.** A later loop's suffix supplies inputs at its break target. A name
  the suffix reads stays live along a path that reaches the break before
  rebinding it. The scan also tracks loop-body reads and jumps to enclosing
  labels.
- **F2.** A missing helper scope gets the same diagnostic tag as a missing
  method association. When the backward walk stopped, the tag selects its
  saved error. The registered scope checks still compare every recorded
  scope, and an actual disagreement keeps the forward diagnostic.
- **F3.** The input scan expands the outline in place using the proof
  walk's first-match table and the statement's continuation. Nonliteral,
  missing and cyclic references keep all lexical bindings live.

| Check | Result |
|---|---|
| Root Gradle warm-up | Exit 0 |
| Library build | Exit 0 · `Build completed successfully (400 jobs).` |
| `bash tests/fixtures/review/C2-T1zr/run.sh .` | Exit 0 · `C2-T1zr review: ok` · 3 packages |
| `bash tests/fixtures/review/C2-T1zr/run.sh --deep .` | Exit 0 · `C2-T1zr review: ok` · 49 packages, 41 validation checks, 4 backward-only checks |
| Diagnosis and controls | `Diagnosis: 18/18 ok (10 controls, 8 formerly refused)` |
| Identity and larger reductions | `identity-ecj exit 0`, `identity-javac exit 0`, `g0468-m0 exit 0`, `g0672-m2 exit 0` |
| Stale-value near-miss | `Near-miss Tv exit 1` · `/body/5 (return), forward` · `completion differs from the model result` |
| Stock replay, run serially | `Stock replay: 16/16 built Tv with 0 errors` |
| `make proofs` | First run exit 2 · `ProofRegression.PopTricks` SAT timeout. Unchanged retry exit 0 · `proofs: ok` · 54 accepted entries and 54 validated `Sem.tv` theorems |
| `make t0` | Exit 0 · `total ok wall=19.8 budget=60 limit=180.0 C=19.6 f=1.00 judged=19.6 Q=2/1 S=120.0` |

Gate is deferred to lane T. [Detailed check results](../notes/c2-t1zr.md#round-2-checks)

## Review — Round 2 (2026-11-30)

**Approved: F1, F2 and F3 are repaired, and I found nothing new in the repair or in what it touches.** Range
`7cc87abc9..de1f2a957`, `lean/AchatesProof/Tv/Walk.lean`, 36 lines added and 25 removed. The property is round 1's.
One stop of another class turned up on the way (O7): it is on the base walk too, in code this task does not change.

### The repairs against round 1

- **F1 (repaired).** The loop case of `joinInputNames` no longer adds the after-loop names: the branch's text is
  `repair/Walk.patch`'s, word for word. `Q` k1 and k4 (both compilers), `ReturnInLoop`, `S` s12 and `N` n12 close.
- **F3 (repaired).** The `outlined` case, `c` threaded through `joinInputNames` and `joinContinuation`: the patch's
  text, word for word. `O` o1 and o3 close under both compilers; planted, o4 is refused.
- **F2 (repaired, by a narrower text than the patch's).** The patch tagged the scope refusal of line 1328 whole; the
  branch tags it only when no scope is recorded for the helper, and a recorded scope that disagrees keeps the forward
  walk's own message (the tag is renamed `missingBackwardRecordTag`). I checked that this is right and refuses the
  same proofs: before, `recorded? == some expected` or throw; now, no record throws, a different record throws, the
  same registered check follows. A record is written once, whole, by `recordRegion` (line 2416), and only after
  `PreparedHelperOrder.checkScope` has held it against the document's prepared scope; so in a registered document a
  record that is present equals the prepared scope, and a disagreement with the forward walk's expectation is the
  forward walk's own, whether or not the backward walk stopped. `D` planted: d1 `stuck at statement /body/3 (assign),
  backward / assignment expression differs from the model binding`, d4 `/body/4/body/2 (assign), backward`, d2
  `/body/3/body/2 (assign), forward`, under both compilers.
- **The same kind, searched again.** The forward walk reads three things the backward walk writes: the association
  index (lines 2368 and 2393, tagged since round 1), the helper scopes (line 1338, tagged now), and `regionOrder`'s
  filter for a document with no prepared order (round 1's O2: the library's own tests only). `MethodAssociations`'
  `regions` set is written and never read by the walk.

### What I tried that did not break it

- **Acceptance through the repair.** The three changes choose which names a join's lemma compares and which message a
  failure carries; none adds a proof step. The lemma is still `∀ locals, Sim names → relation …`, checked by the
  kernel, and both arms of the new scope test throw. The plants, on the branch as it is: `S` planted, twelve stale
  values refused under both compilers and by the backward walk alone; `O` planted (o4); `C` planted (five callers
  name `f`); `D` planted (three); and a new one, `X` planted: x1's model reads the entry's `b` where the method reads
  the one the later loop binds, with an outlined statement inside that loop: refused, `stuck at statement /body/7
  (return), forward / completion differs from the model result`, both compilers.
- **F1's and F3's repairs together** (`probes/X.java`, new): J1's shape with the thirty-two nested ifs inside the
  later loop's body, so the scan reads the outline in place inside the loop (x1), and with a `continue` of the loop
  inside the nest (x2). Both close under both compilers; the base walk refuses both with J1's error (`join local "b"
  differs`), so the case stands on the repaired path.
- **The names a dropped union could now miss.** A name the statements after a loop read stays an input when a path
  reaches the loop's break, or an enclosing label, without binding it: `Q` k3, `N` (a labeled block, a join that
  leaves a loop, nested loops), `P` (`continue outer`, a `long`), `T` (last loops with returns) close as before. The
  first-iteration scan is the least fixed point of the loop's flow (its transfer is of the form gen ∪ (in − kill)), so
  repeating adds no input; a wrongly dropped name would show as `missing model name`, which no package reports.
- **The back edge of an enclosing loop** (`joinContinuation`, the `.loop`/`.repeat` case, unchanged since round 1:
  every lexical name is an input there). If a local join inside a loop's body reached it, a local that one arm rebinds
  and nothing reads again would be kept and J1's error would remain. I could not build one from a compiler: `U` (nine
  methods: a per-iteration local dead at a second join, J1's shape one loop down, a `continue` between joins, a
  division's check after the join, recursive methods with joins around their own call) and `W` (six: joins that leave
  an inner loop toward the outer back edge by `break` and by `continue outer`, through a plain inner loop and through
  a helper join of its block, with controls) close under both compilers, on the base walk too. The reason is the
  emitter's, not the walk's: `LeanEmitter.liftJoins` makes every join of a function in a cycle a function of the
  block, and the structurer puts the code of a path that leaves a loop after the loop; a helper's context drops what
  the loop assigns (`helperContext`, line 649). Of the 489 emitted `Funs.lean` under `build/` (this set's runs, the
  builder's checks, other review sets' scratch) none holds a local join inside a loop function; the only local joins
  inside a helper are in joins of recursive methods that the emitter put before the block. See O8.
- **The diagnosis's cases and controls** (`docs/runs/c2-t1zq/cases`, the set's `diag-*` rows): 22 of 22 packages
  close under ecj and javac, each with the validation check.

### Sets run

One Lean build at a time on cores 18 and 19, beside the release run (1-minute load 11.7 to 13.5); the container's
memory peak was 3.6 GB (`memory.peak`) of 6 GB.

`bash tests/fixtures/review/C2-T1zr/run.sh .` (gate part), exit 0, before and after this round's additions:

```text
PASS: Q (ecj): 5 theorem(s) proved, 0 planted refused
PASS: ReturnInLoop: 1 theorem(s) proved, 0 planted refused
PASS: D-planted (ecj): 1 theorem(s) proved, 3 planted refused
C2-T1zr review: ok
```

`run.sh --deep .`, run in seven parts by `CASES` (`Q|ReturnInLoop|S|S-planted`, `P|R|T|C|C-planted`, `diag-.*`,
`D|D-planted|N|O|O-planted`, `X|U`, `W`, `X-planted`), each exit 0 with `C2-T1zr review: ok`: 108 PASS lines, no FAIL:
57 package judgments (round 1's 49, and `U`, `W`, `X`, `X-planted` under both compilers), 47 validation checks
(`n accepted, n validated, 0 uncovered` on every unplanted package), 4 backward-alone checks.

```text
PASS: Q (javac): 5 theorem(s) proved, 0 planted refused                 PASS: S (ecj): 14 theorem(s) proved, 0 planted refused        (javac the same)
PASS: S (ecj): backward alone, 13 proved, 0 planted refused             PASS: S-planted (ecj): 2 theorem(s) proved, 12 planted refused (javac the same)
PASS: S-planted (ecj): backward alone, 1 proved, 12 planted refused     PASS: N (ecj): 13 theorem(s) proved, 0 planted refused        (javac the same)
PASS: P (ecj): 11 …   R (ecj): 11 …   T (ecj): 7 …   C (ecj): 7 …   D (ecj): 4 …   O (ecj): 4 theorem(s) proved            (javac the same)
PASS: C-planted (ecj): 2 theorem(s) proved, 5 planted refused           PASS: D-planted (javac): 1 theorem(s) proved, 3 planted refused
PASS: O-planted (ecj): 3 theorem(s) proved, 1 planted refused           PASS: X-planted (ecj): 1 theorem(s) proved, 1 planted refused  (javac the same)
PASS: U (ecj): 9 theorem(s) proved, 0 planted refused                   PASS: U (ecj), the validation check: 9 accepted, 9 validated, 0 uncovered (javac the same)
PASS: W (ecj): 6 theorem(s) proved, 0 planted refused                   PASS: X (ecj): 2 theorem(s) proved, 0 planted refused         (javac the same)
PASS: diag-* : 22 packages, 44 lines (1, 1, 1, 1, 1, 1, 1, 3, 3, 2 and 5 theorems, each under ecj and javac)
```

`make proofs`: exit 0 at the first run, 197 s, `proofs: ok` (`check-proof-statements: ok (12 statements, 12 witnesses,
4 templates in the doc; 54 ACCEPTED manifest entries audited, 54 Sem.tv theorems)`). The builder's first run stopped in
`ProofRegression/PopTricks.lean` at the SAT solver's time limit; mine, on the same tree, did not.

Base against branch (the base's `Walk.lean`, `afc110d4f`, compiled alone into a scratch copy of the library's
objects; a package's `Tv.lean` elaborated against it): `X` refused on the base (x1, x2), closed on the branch; `U` and
`W` closed on both; `V` refused on both (O7).

### Fixtures filed this round

`probes/X.java` with `expected/plants-X.tsv` and its row of `verdicts.tsv` (rows `X`, `X-planted`); `probes/U.java`
(row `U`); `probes/W.java` (row `W`); all deep. `probes/V.java` is kept with its commands and is no row (O7).
`README.md` and the head of `run.sh` say so. No wall-clock assertion, so nothing for `TIMED_REVIEW_SETS`.

### Observations

- **O7, for the operator: a stop of another class, older than this task.** `probes/V.java`, `v1`: a `switch` whose
  default arm falls through into a `do`-`while`, inside an outer loop (the diagnosis's `m0`, one loop down). Under
  javac the method is ACCEPTED and its theorem stops: `achates_tv: t.V#v1(II)I: stuck at statement
  /body/2/body/0/body/3 (loop), forward` / `tv.helper.order.unprepared`. The base walk stops the same way, and ecj's
  form closes on both; the stop is in the prepared helper order (`regionOrder`, line 731, with
  `PreparedHelperOrder`), which this task's range does not touch, so it is no finding against this change and no row
  of the set (a row would fail the gate for a fault that is not the branch's). It is a covered method whose proof
  fails, so it needs a task of its own: owner builder-trusted (`lean/AchatesProof/**`), triage first for whether the
  release run's units hold the shape. The commands are in the head of `probes/V.java` (four, about 30 s).
- **O8.** `joinContinuation` still gives every lexical name at the back edge of a loop around the join. It is the
  safe value and, for the emitter's packages, unreachable by a local join (above). A document written by hand with a
  loop's exit code inside the loop's body (the structurer never writes one) could reach it; if the structurer or
  `liftJoins` ever changes so that a local join stays inside a loop function, the value to give there is the repeat
  edge's recorded names (`edge.names`), and `U` and `W` are the cases to run.
- **O9.** Round 1's O1 stands: a recursive method's own backward stop reads `… / in callee <its own id>` (`D`
  planted, d1: `… / in callee t.D#d1(II)I`, now that the statement is reported).
- **O10.** The deep part grows by four packages under two compilers (`U`, `W`, `X`, `X-planted`); the gate part is
  unchanged. I measured no cost.
