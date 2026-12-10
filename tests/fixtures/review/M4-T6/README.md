# Review fixtures: M4-T6 (`achates evidence`: `static-write`, `shared-vs-copied`, instance methods and constructors, `ALIAS_ARGS` by check (5))

Reviewer's set for the builder step of M4-T6 (`plan/M4-tasks.md`; the verdict is `docs/reviews/M4-T6.md`). No file here carries the
`// achates-fixture` marker: the probes are fixtures only in the scratch roots that `run.sh` makes, and the set is judged by `run.sh`
alone. The set's line under "Waiting fixtures" in `STATUS.md` covers marked files, of which there are none.

## The property

From `docs/fixture-format.md` 6.2, 8 and 12.1, PLAN §9.4 and decision "M4-S2" item 6, for a judged method M of a part:

- **`monitor` for `ALIAS_ARGS`** passes only on a violation of check (5) in an activation of M: at a call that the activation makes to
  a method of the fixture's classes (in its body or a callee's, recursive calls included; the witness's own call into M is not one),
  or, since C1-S4-f1, at an `invokestatic`, `invokevirtual` or `invokeinterface` whose named owner is a class of the JDK's image
  (6.2: a primitive type or array of one, or a class file in the content of a boot-layer module of the boot or the platform loader, in
  a package the module does not open to every module), an object reachable from two or more reference arguments (the receiver included; objects of value classes left out) whose own
  fields or elements differ at the call's return (primitives by value, references by identity). The overlap must be one the
  activation made: an overlap the witness made before the activation is not the rejected pattern (PLAN §9.4: "proves the rejected
  pattern really shares"; "M4-S2" item 6: the callee's precondition is disjointness, and `call-sites` rejects the call that breaks it),
  as what the arguments already shared at entry is not the method's for checks (1) to (4) (review M3-T6, F1 and F2; `docs/notes/evidence.md`).
- **`static-write`** passes when, after every class of the fixture is initialised (the primary first, then the others by binary
  name), a deep snapshot of all their statics (primitives, `String` and boxed values by value, arrays by element, objects of fixture
  classes by field, shared references tracked) differs after some activation of M from the one taken before it.
- **`shared-vs-copied`** passes when the witness, run with `true` and with `false` in two fresh loaders, completes both times with an
  activation of M in each and two different results (arrays by element).
- **Instance methods and constructors** are activations like static methods for every kind: the receiver is argument 0, a
  constructor's arguments are its declared ones and its result is the new object.

## Files

| File | What |
|---|---|
| `run.sh` | The checks below; `--deep` adds three. |
| `reads` | What the gate part reads (`cli`, `versions.toml`, `lean/lean-toolchain`). |
| `tools/probes/*.java`, `KtCalls.kt` | The probes, with fixture headers whose first line is not the marker (`run.sh` writes it in the scratch root). |
| `tools/probes/Jdk5.java` | C1-S4-f1: check (5) at a JDK call, its passes and the guards that a token crediting arguments alone would pass ("C1-S4-f1, the set at the gate"). |
| `tools/attribution.txt` | The reviewer's expected `--verbose` line for every judged method and kind of the probes. |
| `tools/Judge6.java` | Compiles `tools/objects` with javac and ECJ, reads the class records with ASM, classifies them with `OwnChecker.classify` and runs `MonitorRun` as `EvidenceJudge` would (every reference parameter written, the receiver argument 0). |
| `tools/objects/obj6/Objs.java`, `tools/objects.txt` | The object shapes and their pins. |
| `tools/objects/asm6/PreWrite.asm`, `Reorder.asm` | Listings for F4 (rounds 3 and 4), assembled by the fixture assembler, each into an output of its own (the pins' compiler `assembler`). |
| `tools/objects/asm6/Catch.asm`, `Old.asm`, `Copy.asm`, `Switch.asm` | Round 5: four more orderings of F4 that the frame-based refusal must see (guards, not findings). |
| `tools/objects/asm6/Local0.asm` | F5: open in round 5 (pin `open:`; "Open findings" below), judged since M4-T6b. |
| `tools/objects/asm6/Handler0.asm`, `Early0.asm`, `Old0.asm`, `Fresh0.asm` | M4-T6b: more shapes of F5 (`docs/reviews/M4-T6b.md`). |
| `tools/objects/asm6/Keep.asm` | M4-T6b: `Copy.asm` with local 0 kept, so that only the F4 refusal sees it. |
| `tools/objects/asm6/Inst0.asm` | M4-T6b: the F5 refusal's scope: instance methods that overwrite local 0 are woven and judged. |
| `tools/objects/asm6/Swallow0.asm`, `SwallowPre.asm`, `VerifyCatch.asm` | M4-T6b, F6: a refusal of `Weave`, or a `VerifyError` of a woven class, caught by the judged method. |
| `tools/probes/Swallow.asm`, `SwallowPre.asm`, `VerifyCatch.asm` | M4-T6b, F6, through `achates evidence` (compiler `assembler` in check 1). |
| `tools/probes/PairSwallow.asm`, `PairVerify.asm` | M4-T6b round 2: F6 under `shared-vs-copied` (guards of the repair). |

## The checks

1. **The probes through `achates evidence`** (scratch root of milestone M4, javac, ECJ and the assembler, 159 expected lines). Their headers
   contradict this branch's manifests on purpose (exit 1); their verdict lines are not pinned, their evidence lines are.
   - `Calls5` (23 methods): one array twice to a writer; a reader; a write undone before the return; the write in a callee's callee;
     two arrays; a matrix and its row (the row written, another row written, the matrix's own cell rebound); a recursive call; a callee
     in another class; a throw after and before the write; `System.arraycopy(a, 0, a, 1, 1)` (no fixture method: `fail` until C1-S4-f1,
     whose JDK call check gives it `[5]`); a constructor's arguments; `this(x, x)`
     in a called constructor; a judged method called by another (the caller's, not its own); the witness's own call; an instance method
     passing its field twice; a judged constructor; `long`/`double` slots; rows swapped and swapped back; `static synchronized`.
   - `Implicit5`: two methods judged in one run (the implicit entry): the finding at the call into `inner2` is `outer2`'s alone.
   - `Jdk5` (C1-S4-f1): check (5) at a JDK call, the same token as at a fixture call. `[5]`: `System.arraycopy` within one array
     (`shift`), two paths that the activation's indices make one row from a forest at entry (`rows`, the shape of
     `own-jdk-arraycopy-unequal-paths-accepted`), reference cells by identity (`refs`). Nothing: no cell changes (`equalCells`), equal
     positions (`samePath`), two arrays (`two`), one array twice from the witness (`atEntry`: not a forest at entry), `Arrays.fill(m,
     m[0])` (`fillRows`: m changes but is reached from the first argument alone; the row in both is unchanged), an
     `IndexOutOfBoundsException` before any copy, caught (`bounds`).
   - **F1** (`PreAlias`): `either` and `rows` are rejected for their `k == 0` path; their witnesses alias the arguments (or rows), then take
     the other path, whose call is accepted under the method's entry conditions. Want `monitor fail`; **round 1: `monitor pass`, checks [5]**.
     `guilty` (the rejected path) and `made` (the activation aliases the rows itself) pass.
   - **F3** (`FreshShared`, round 2): `fresh`, `freshCallee` and `freshDeep` are rejected for their `k == 0` path; their witnesses pass one
     matrix for `m` and `n` (one `int[][][]` for `c` and `d`); the activation moves a fresh row into it (`m[0] = new int[] {1}`, in the
     body or in a callee; `c[0][0]` one level down), then takes `add(m[0], n[0])`, which the checker accepts under `disjoint(m, n)`.
     The overlap at that call is the fresh row, reached through both arguments only because the witness made them one object. Want
     `monitor fail`; **round 2: `monitor pass`, checks [5]**. `freshGuilty` (the rejected path on two matrices) passes.
   - `static-write`: `StaticShapes` (a change undone; the witness's writes outside; a field of a fixture object; another class's final
     array; `String` and arrays by value; `b = a` changes the snapshot; a recursion with no net change; a throw; `<clinit>` writes;
     an instance method; a field inherited from a fixture class; a constructor; a record in a static); `StaticOrder` (two classes whose
     initialisers read each other: the primary first gives `B.x = 2`).
   - **F2** (`StaticEnum`, `StaticThrowable`): a file with an enum, and an exception object in a static: `bump()` changes `n`. Want
     `static-write pass`; **round 1: "could not run: cannot snapshot private int java.lang.Enum.hash"** (and `Throwable.backtrace`).
   - `StaticBodies` (round 2, after the F2 repair): a field of an enum constant's class body (`Op$1` below `Op` below `Enum`) and a field
     of the fixture's own exception class are read (pass); `Enum.hashCode()` and `Throwable.getStackTrace()` fill JDK caches only
     (`Enum.hash`, `Throwable.stackTrace`), no write of the method (fail).
   - `shared-vs-copied` (`Paired`): different results; equal ones; arrays by element; no activation in one run; a static counter
     (fresh loaders); a helper; a `byte[]`; a throw caught by the witness.
   - `Mixed`: one witness named for `static-write` and `monitor` runs once per kind, each judged alone.
   - **F6** (M4-T6b; `Swallow.asm`, `SwallowPre.asm`, `VerifyCatch.asm`, compiler `assembler`): `m(mat, a)` builds an object of a second
     class of the listing and, on any `Throwable` from that, stores `a` into `mat[0]`. Unwoven, the object is built and `m` stores
     nothing. Woven, `SwallowZ` is refused by `CONSTRUCTOR_LOCAL0` (F5's shape), `SwallowPreZ` by `CONSTRUCTOR_PREWRITE` (F4's), and
     `VerifyCatchZ` fails verification (`Weave`'s catch-all over uninitialised code); each is thrown inside `m`, which catches it. Want
     `monitor fail`; **M4-T6b: `monitor pass`, checks [1], for all three** (round 5's `Weave`: `Swallow` fails, the others pass).
     Check 1's "no `VerifyError`" test leaves `VerifyCatch.asm` out, as a refusal of its run is an outcome its line accepts.
     **Repaired in round 2** of the M4-T6b review: `MonitorRun` defines and links every class of the fixture before the witness
     runs, and the three are refused there.
   - **F6 under `shared-vs-copied`** (M4-T6b round 2; `PairSwallow.asm`, `PairVerify.asm`, guards): `m(a, b)` builds an object of a
     second class of the listing and returns 7, or `a == b` when that throws. Unwoven both runs return 7. `PairSwallowZ` has F5's
     shape, `PairVerifyZ` is `VerifyCatchZ`. Want `shared-vs-copied fail` (equal results, or a refusal of the runs). Round 1's
     `MonitorRun`, and one that links the classes first in monitor mode only: `pass` for both; `main`: `pass` for `PairVerify`
     (no class is defined before a `shared-vs-copied` witness). `PairVerify.asm` is left out of the `VerifyError` test too.
   - A second run gives the same lines from the witness memo, stored under `<cache>/evidence`.
2. **The object shapes** (`tools/Judge6.java`, 87 pins). The documents of this branch carry no class records (the object lifter comes
   with M4-T2a's activation), so the CLI tracks no object yet; the judge classifies the records itself, as `EvidenceJudge` does from
   the document. Check (5) with a receiver (`x.add(x)`), an object and its array (written; only the object's scalar written: none),
   value objects, nested objects; **F1** with objects (`either`) and with fields aliased by the witness (`Fields#both`); checks (1) and (3)
   on instance methods and constructors (`keep`, `leak`, `Hold`), the entry discount of review M3-T6 for owned fields and objects
   (`Two#rot`, `Pair#flip`; a sharing of their own: `dup`, `share`). **F3** (round 2) with objects: a fresh array moved into a `Box`
   passed twice (`freshBox`), a fresh `Box` into an `Outer` passed twice (`freshOuter`), the receiver passed as the argument
   (`Box#freshMine`), a constructor (`Hold(Box, Box, boolean)`): want checks `[]`, round 2 `[5]`; `freshBoxGuilty` keeps `[5]`.
   `viaBoxes` (N6 of the review): two `Box`es that the witness made share one array, then the innocent call: `[]` with the classification.
   **F4** (round 3; `tools/objects/asm6/PreWrite.asm`, assembled by the fixture assembler as the pins' compiler `assembler`; javac and
   ECJ never write a field before `this(...)`, a listing may, fixture-format 7): the judged constructors `PreWrite(int[], int)` (check
   (5)) and `PreWrite(int[], int, int)` (checks (1) and (3)) are entered through a `this(...)` whose caller stored the argument into
   `this.w` first, and on the path the witness takes they do nothing with it: want checks `[]`, round 3 `[1, 3, 5]` and `[1, 3]`. The
   same path from `new` and the rejected paths are controls. A run that refuses the shape (`failure: `) passes every F4 pin.
   **F4 again** (round 4; `tools/objects/asm6/Reorder.asm`): `PreWrite`'s delegating constructors with the store into `this.w` placed
   after the `this(...)` call in the code array and reached by a `goto` (`goto Pre; Call: this(r, 1); return; Pre: this.w = r; goto
   Call`). It still runs before the call: the class verifies under `java -Xverify:all` and the object comes out with `w` holding the
   argument. Want checks `[]` or a refusal; round 4 `[1, 3, 5]` and `[1, 3]`. Since round 4 `Judge6` assembles and classifies each
   listing alone and runs an `assembler` pin in the output that holds its target: with both listings in one output, the run resolves
   every owned class, so `PreWrite`'s refusal failed the `Reorder` runs too and the two pins passed on the branch.
   **Round 5** (the frame-based refusal, which holds): four more listings, each a delegating constructor that stores its argument into
   `this.w` before its `this(...)` call runs, and a judged constructor that stores nothing on the witness's path. Each class verifies
   under `java -Xverify:all` and comes out with `w` holding the argument. `Catch`: the store in an exception handler placed after the
   call in the code array, reached when a division throws. `Old`: `Reorder`'s shape at class-file version 49, which has no frames.
   `Copy`: the receiver copied to local 3, local 0 cleared, both sites fed through `swap`. `Switch`: a `tableswitch` loop that takes
   the store first and then jumps back to the call, which passes a `long` before the array. Want checks `[]` or a refusal. Each is
   credited `[1, 3]` by round 4's array-order refusal and by a `Weave` with no refusal. Two narrower plants, in `build/` only: `Old` alone
   fails when an unknown frame counts as initialised, and `Switch` alone fails when the call's arguments are counted one slot each.
   **F5** (open in round 5, judged since M4-T6b, whose `Weave` refuses a probed constructor that stores into local 0 or increments it,
   `CONSTRUCTOR_LOCAL0`): `asm6/Local0` (below, "Open findings") and four more ways to leave something other than the receiver in local
   0 at a constructor's return, each a listing of its own that verifies, the receiver holding nothing on the witness's path. `Handler0`:
   the store in an exception handler that returns normally. `Early0`: the store before `super(...)`, the receiver initialised through
   local 3 (first in the code array, so `AdviceAdapter` places no catch-all over the uninitialised code and the woven class verifies).
   `Old0`: `Local0` at class-file version 49, the store after a `return` where no frame is known. `Fresh0`: a fresh object of the
   class, built through the rejected path, in local 0. Want checks `[]` or a refusal. Round 5's `Weave` credits each `[1, 3]`; narrower
   refusals, in `build/` only, let exactly one through each: reading only an initialised local 0 (`Early0`), skipping unknown frames
   (`Old0`), skipping a stored value of the class's own type (`Fresh0`), checking local 0's type at each `return` (`Old0`, `Fresh0`).
   Since M4-T6b `Copy` is refused by `CONSTRUCTOR_LOCAL0` (it clears local 0) before the F4 check is asked, so `asm6/Keep` is `Copy`
   with local 0 kept: M4-T6b's `Weave` without its F4 refusal credits `Keep` `[1, 3]` and passes `Copy`. `asm6/Inst0` holds the refusal
   to constructors: instance methods whose receiver is argument 0 at entry and whose result is their return value, overwriting local 0,
   are woven and judged (`keep` `[1]`, `drop` `[]`; no failure alternative, as a refusal there would be a coverage change).
   **F6** (M4-T6b): `Swallow0`, `SwallowPre` and `VerifyCatch`, check 1's three probes under `Judge6` (with class records), the
   `VerifyCatchZ` there owned: `MonitorRun` defines it before the witness, but the JVM verifies it only when `m` first uses it. Want
   checks `[]` or a refusal; M4-T6b `[1]` for all three, round 5's `Weave` `[]` for `Swallow0` only.

`--deep`: (3) `KtCalls.kt` under kotlinc (the facade, a `$default` bridge, a class, a companion method, an object witness, a top-level
`var`); (4) the waiting ownership fixtures with `--with-waiting`: all 48 `static-write` and `shared-vs-copied` checks pass; (5) seven
plants of `frontend/evidence` compiled ahead of the install (the witness's call checked, recursive calls left out, a finding credited to
every judged method, the primary not initialised first, since M4-T6b round 2 the classes linked before the witness in monitor mode
only, and since C1-S4-f1 no token at a JDK call (`jdk-closed`) and a JDK token that credits `[5]` when two arguments are one object
(`jdk-count`)): each changes some expected line against the unplanted run.

About 12 CPU s for the gate part alone; `--deep` about 3 minutes.

## Open findings

A pin whose compilers column starts with `open:` is a finding outside the scope that the person gave a round. `Judge6` runs it and
prints `OPEN FINDING` when it misses, without counting it as failed, and `OPEN PIN HOLDS` when it holds. `run.sh` echoes both. When
the person routes the finding to a repair, drop the `open:` prefix, and the set fails until the repair lands.

None is open. Closed:

- Round 5, `asm6/Local0.asm` (F5; routed to M4-T6b and judged since its review, `docs/reviews/M4-T6b.md`): `Weave` closes a constructor's activation with `aload 0` as its result, but bytecode may store another
  reference into local 0 after `super(...)`. On the path `k == 1` the judged constructor stores nothing and leaves its argument in local
  0, and it is credited checks `[1, 3]`: the "result" is the argument, which existed before the call and is reachable from it. Want
  checks `[]`. `guilty3`, the rejected store, is the control (`[1, 3]`). As with F4, only an assembler listing can do this, and the CLI
  cannot show it before M4-T2a's class records.

## What a repair must keep

M4-T6b (F6; repaired in round 2 by this repair, `c857eec7`): a scratch repair of `MonitorRun` (in `build/`, not filed) passes the whole set, `--deep` included, `evidence --all` from an
empty witness memo (7665 methods, 992 results equal) and the M3-T6 set: before the witness runs, every class of the fixture is defined
and linked (`Class.forName(name, false, loader).getDeclaredMethods()`, so `Weave` refuses and the JVM verifies there), and the
failure text is one line (`replace('\n', ' ')`, as `EvidenceJudge` stores it in the memo; check 1 compares a fresh run with a memo
run). Defining without linking leaves `VerifyCatch` alone failing. Any repair under which no refusal or verification error of the
weaving can reach fixture code is accepted.

Round 1: a scratch repair of both findings (in `build/`, not filed) changed exactly the eight F1 and F2 lines of check 1 and the four
of check 2 and nothing else: F1 by not crediting a check (5) finding whose changed object was reached twice from the activation's
arguments at its entry; F2 by snapshotting only the fields that classes of the fixture declare.

Round 2: two scratch repairs of `Probe` (in `build/`, not filed) each turn exactly the six F3 lines of check 1 and the eight F3 pins of
check 2 (`viaBoxes` passes with both), and change nothing else of the gate part, the M3-T6 set or the M4-T6 `--deep` checks: (a) no check (5) credit at all for an
activation whose arguments were not a forest at its entry (a witness that wants check (5) passes disjoint arguments, which is the
callee's own precondition); (b) besides the entry's identity set, discount the objects reached at the call's entry from the objects
that were reached twice at the activation's entry. No pin asks for credit in an activation entered with shared arguments, so either is
accepted.

Round 3: a scratch repair of `Weave` (in `build/`, not filed; it read the code in array order, so it had round 4's gap too: a constructor that stores into a field of its own class before an
`invokespecial` of its own class's `<init>` is refused when the class is woven) turns exactly the two F4 pins of check 2 (the four F4
controls become refusals, which their pins accept) and changes nothing else of the gate part. The pins ask for no credit in such an
activation and accept a refusal, so a finer repair (no credit, for any check, to a constructor activation entered through `this(...)`
after its caller wrote the receiver) is accepted too; it was not tried.

Round 4: a scratch repair of `Weave` (in `build/`, not filed) that does not depend on the order of the code, in place of round 4's
check: before weaving, an `org.objectweb.asm.commons.AnalyzerAdapter` pass over each constructor (the class's own frames,
`EXPAND_FRAMES`) notes a `putfield` of the class's own field whose receiver is `UNINITIALIZED_THIS`, and an `invokespecial` of the
class's own `<init>` whose receiver is `UNINITIALIZED_THIS` (an unknown frame, as after a `goto` in a class file without frames, counts
as both); a constructor with both is refused. It turns exactly the two round-4 pins of check 2 into refusals of `Reorder` itself, keeps
the other 68 pins, the 136 lines of check 1 and the `--deep` checks (kotlinc 7, the 48 ownership witnesses, which run on the install,
and the four plants), and treats the three shapes of the builder's `ConstructorEntryTest` as the branch does (prewrite then `this(...)`
refused; a write before `super(...)` and a write after `this(...)` woven). It also weaves a javac inner class that writes `this$0` and
then builds an instance of its own class in its `super(...)` arguments, which the branch refuses (the `<init>` call there initialises
the new object, not the receiver). A repair that credits nothing to a constructor activation entered with a written receiver is
accepted too; not tried.

## C1-S4-f1, the set at the gate

2026-10-21, reviewer, lane L1 (cores 8,10), on branch `C1-S4-f1` at `7eb435c8d`. The builder's one gate on lane T was red here
alone: `FAIL 2 of 141 expected lines are missing`, the two lines of `probe.Calls5#platform([I)V` (javac, ECJ), wanted `monitor fail:
no violation of check [5] (ALIAS_ARGS) in 1 activation(s)`, got `monitor pass: witness probe.Calls5Driver#run: 1 activation(s), checks
[5]`. Reproduced alone, the same two lines and nothing else.

**Read against the texts.** C1-S4-f1 opens check (5) at an `invokestatic`, `invokevirtual` or `invokeinterface` whose named owner is a
class of the JDK's image (`docs/fixture-format.md` 6.2 on the branch; `docs/notes/evidence.md`, "Check 5 at fixture and JDK calls";
`docs/notes/c1-s4-f1-design.md`, sections 1, 2 and 4: P3 names `System.arraycopy`). `platform` calls `System.arraycopy(a, 0, a, 1, 1)`
on `{1, 2}`: `java/lang/System` is in `java.base`, defined to the boot loader, its package not open, so the site opens the fixture
call's token; `a` is reachable from two reference arguments and its element 1 changes from 2 to 1, which 6.2 calls a violation of
check (5); the activation's one argument is a forest at entry, so the finding is credited to it. The text gives the witness the set now
gets, and the set's old line was the old text's ("opened at each fixture call"). The method is the equal-path row of
`docs/ownership.md` 5.2, which the checker accepts; the branch's `evidence.md` says such a copy supplies check (5) too, which is why
section 11 of the design note binds the test writer's fixture. The probes' verdict lines are not pinned here. No finding.

**Not a count.** To tell the text's witness from a token that credits a JDK call for its arguments alone, `tools/probes/Jdk5.java`
(nine methods, 18 lines) holds JDK calls where 6.2 gives no violation: no cell changes (`equalCells`), equal positions
(`samePath`), one array twice from the witness (`atEntry`, not a forest), an exception before any copy (`bounds`), and a change of an
object reached from one argument only (`fillRows`), beside three passes (`shift`, `rows`: the unequal-paths shape made one row by the
indices from a forest, `refs`: reference cells). All 18 lines hold on the branch.

**What changed in the set.** The two `platform` lines (`attribution.txt`, one `all` line) and nothing else of the 141; `Jdk5.java` in
`PROBES`; the floor 141 → 159; two `--deep` plants. The comments and this README say the new text.

**Power, run and recorded** (`docs/reviews/C1-S4-f1/m4t6-gate-sets.txt`):
- `jdk-closed` (`Weave` opens no token at a JDK call, `main`'s monitor) turns the gate part red: 8 of 159 missing, `Calls5#platform`
  again and `Jdk5`'s `shift`, `rows` and `refs`.
- `jdk-count` (a JDK token credits `[5]` when two arguments are one object, with no comparison and no forest) turns it red: 8 of 159,
  `equalCells`, `samePath`, `atEntry` and `bounds`. `Calls5#platform` passes under it as under the branch: the set before this change
  could not tell the two apart.
- `reach-any` (`HeapMonitor.CallOverlap` compares every reached object once any overlaps; scratch only, `jvmrun` is no plant source of
  the set): 6 of 159, `Calls5`'s `rowOther` and `rowRebind` and `Jdk5#fillRows`.
- `--deep` runs `jdk-closed` and `jdk-count` beside the five plants before them; all seven change lines (8 and 8). `--deep` ok: 249.3 s
  wall, 440.1 CPU s.

**The gate part alone after the change:** ok, 159 lines, 6.4 s wall, 8.4 CPU s. **Every set alone**, as the gate gives them: 116 of
116 ok (the table in the record above).
