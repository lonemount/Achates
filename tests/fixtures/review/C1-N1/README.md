# review/C1-N1

The reviewer's set for C1-N1, with C1-N7 and C1-N8 on one branch (`plan/M6-tasks.md`, "C1's follow-ups in M6"; `plan/C1-tasks.md`,
the three stubs). Record: `docs/reviews/C1-N1.md`. Written at the reviewer step before round 1 (2026-10-20), on the branch's
`69b8ded8` (the lifter change `72c7d596`), against `docs/ir-spec.md` as `main` has it at `6c5698e0` (the branch changes no line of it).
Brought to builder-trusted's repair of F1 and F2 (`6d227ea8`) the same day: F1's pins removed, the runs of F1's repair read added
(f1-deep to c-lt below), and three more at the repair's bounds (f1-max, f2-par, f2-d255). Round 1 (2026-10-20, on `28d82bf2`, the
merged branch) added F3's four runs and their controls, N7 on an admitted JDK row (n7j) and N1 for `java/lang/Record` (rec); each of
round 1's classes is linked, initialized and constructed on the pinned JVM by `Probes1` before any run (the derivations assume that
HotSpot verifies them: L12 would otherwise make the text's answer the tool's failure). Round 2 (2026-10-20, on `a2ffd9cb`, after
F3's repair `e8d531bd`) removed F3's pins and added `tools/Probes2.java` (f3w, f3k, f3h, f3n, f4, f4c), `tools/Fuzz2.java` (f3z) and
finding F4; Probes2 and Fuzz2 verify their classes on the pinned JVM the same way. Round 3 (2026-10-20, on `ff2ab0d3`, after F4's
repair `672e7014`) removed F4's pin and added `tools/Probes3.java` (f4s, f5, f5c, f6, f6c), `tools/Fuzz3.java` (f4z) and findings F5
and F6; f4s, f4z, f6 and f6c are verified on the pinned JVM first, f5 and f5c are not (see their entries). Round 4 (2026-10-21, on
`d90e5da4`, after F5's and F6's repair `4995db19`) removed their pins and added `tools/Probes4.java` (f7, f7b, f7c, h4, h4t) and
finding F7; f7, f7b, f7c and h4 are verified on the pinned JVM first, h4t is not (see its entry). Round 5 (2026-10-21, on
`a25a7c4e`, after F7's repair `e03d3f72`) removed F7's pins and added `tools/Probes5.java` (f8, f8l, f8t: F7's class, each shape with
and without an `astore 0`); f8 and f8l are verified on the pinned JVM first, f8t is not (see its entry).

`run.sh` writes the classes of `tools/Probes1.java` with the pinned ASM, runs `bin/achates extract --compiler=assembler` once per
directory (the real structurer: the module tests of the branch use a stand-in), and `tools/records.py` compares every record with
`expected/records.txt`, derived from the text alone, below; f3z's records are Fuzz2's, written beside its classes at run time and
joined to that file. CPU: 10.8 s in the lane-T gate before round 1 added seven runs; 41.6 s alone on lane S1 after it (E-cores, which
read about twice lane T's, at a 1-minute load of 8 to 12); 12.9 judged in the lane-T gate before round 2; 55.6 s alone on lane S2
after round 2 added seven runs (41.3 s for the set before them, same lane and load); 16.5 judged in the lane-T gate before round 3;
36.6 s alone on lane T (a 1-minute load of 0.5) after round 3 added six runs; 20.0 judged in the lane-T gate before round 4;
41.1 s alone on lane T (a 1-minute load of 1.1 to 1.3) after round 4 added five runs (36.9 s for the set before them, the same day);
22.8 judged in the lane-T gate before round 5; 79 s alone in round 5's container (cpuset 16-19, a 1-minute load of about 5) after
round 5 added three runs (74 s for the set before them, the same session and load).

## The records, by the text

Offsets are the bytes of the code as `Probes1` writes it (`aload_0` 0, `invokespecial` 1, the next instruction 4).

- **n1a, n1b** (`p/K`, `aload_0; [nop;] invokespecial java/lang/Object.<init>()V; return`). L30: `aload 0` pushes `load this`;
  L21: `nop` pops and pushes nothing; L33: `Object.<init>()V` with the receiver `this` in a constructor of an object class is no
  statement. Lifted, a body of one `return`; L21's list of differences has nothing for a lifted record whose statements carry no
  offset, so the two documents are equal byte for byte (check 2).
- **n1.** `p/Nops` (two nops), `p/DupPop` (`aload_0; dup; pop`: L2, `dup` copies the entry, `pop` drops it) and `p/IntAbove`
  (`aload_0; iconst_1; pop`) leave the entry `load this` under the call: lifted. `p/Alias` (`aload_0; astore_1; aload_1`) gives the
  call the entry `load l1` (L30: the receiver is never copied; L1, slot 1 is a local of its own): "Another receiver" of L33, so a
  constructor of a platform class with a receiver that is not `this`, `UNKNOWN_EXTERNAL:java.lang.Object#<init>()V` at 3 (7.1).
- **f1-ret, f1-first, f1-paren, f1-field.** A constructor whose `Object.<init>()V` has the receiver `this`, beside an instruction
  that a row of step 1 refuses for its descriptor. `invokestatic p/<C>.q()X` and `q(I` (no `)`) are calls whose callee id does not
  fit 2.2: `UNSUPPORTED_INSN:invokestatic` at the instruction (section 7's table; L19, "What is refused"); `getstatic p/BadField.f:X`
  names no field of the class, so L38 does not link it: `UNSUPPORTED_INSN:getstatic` (the row "Any other instruction"). Step 2 does
  not run (step 1 found a reason), and the analysis and every flow but L38's do not reach the record of a method that step 1
  refuses (L12, "The analysis ... runs only at step 3 of section 7"). `main` writes exactly these four records. **F1** (repaired at
  `0cc4b25f`): the branch stopped with `internal error reading constructor receivers` and an `IllegalArgumentException` or
  `StringIndexOutOfBoundsException` of ASM's descriptor parser: the receiver scan of `Constructors` runs `Frame.execute` over every
  instruction of a constructor at step 1, before any row has decided the method.
- **f1-deep, f1-deepj, f1-dead, f1-max, c-deep** (F1 again, repaired at `6d227ea8`). A constructor that calls `Object.<init>()V`
  with one block of more than 65,536 stack values, written with `max_stack` 65,535 (the code exceeds it, which HotSpot would refuse;
  the lifter asks no JVM about a method that step 1 or step 2 refuses). `p/Deep`: `aload_0; invokespecial; aload_0; aload_0`, 32,768
  `dup2` (6 to 32,773), `monitorenter` at 32,774, `return`: section 7's `MONITOR` row of step 1 at the `monitorenter`, and the call's
  receiver is `load this` (L30, L33's first case: no step-4 reason): `MONITOR@32774` alone. `p/DeepJ`: `iconst_0; iconst_0`, 32,768
  `dup2`, `aconst_null` 32,770, `monitorexit` 32,771, then the receiver and the call: `MONITOR@32771`. `p/DeadD`: `aload_0;
  invokespecial; return`, then `iconst_0; iconst_0`, the 32,768 `dup2` and `return`, all dead: step 1 finds nothing and step 2 names
  the lowest dead instruction, `UNSUPPORTED_INSN:iconst_0@5`. `p/Max`: `p/Deep` with 65,527 `dup2`, code_length 65,535 (the most;
  131,056 values), `monitorenter` at 65,533: `MONITOR@65533`. The control `p/DeepC`: 32,767 `dup2` (65,536 values, ASM's default
  bound), `MONITOR@32773`. ASM's `Frame.push` past its bound threw `IndexOutOfBoundsException`, which the scan made internal; `main`
  writes the five records.
- **f2-lt, f2-lts, f2-ltg, f2-ltf, f2-ltd, f2-par, f2-d255; the control c-lt** (F2, repaired at `6d227ea8`). `aload_0` (0), then an
  instruction (1, or 2 after a second `aload_0` that is its argument), then `invokespecial java/lang/Object.<init>()V; return`. JVMS
  4.2.1 and 4.2.2 exclude only `.`, `;`, `[` and `/` from a part of a class name, and 4.3.2 allows 255 array dimensions, so each
  descriptor is a field or method descriptor of 4.3: the instruction's stack effect is defined, it leaves the entry `load this`
  below, and the call has L33's first case (no statement, no step-4 reason). Each instruction is refused by its own row of step 1:
  `invokestatic p/Lt.q()Lp/A<B;` (popped), `q(Lp/A B;)V` and `p/Par.q(Lp/A);)V` (one parameter, `Lp/A);`) name a class that 2.2
  cannot write: `UNSUPPORTED_INSN:invokestatic@1`, `@2`, `@2`; `getstatic p/Ltg.f:Lp/A<B;` and `getstatic p/D255.f:` with 255 `[`
  before `I` (popped) name no field of the class, which L38 does not link: `UNSUPPORTED_INSN:getstatic@1` each; `aconst_null;
  putstatic p/Ltf.f:Lp/A<B;`: L38's row, `MUTABLE_STATIC@2`; `ldc` of a dynamic constant `Lp/A<B;` (major 55, popped): the row of
  a dynamic-constant `ldc`, `UNSUPPORTED_INSN:ldc@1`. The control `p/Ltok`: `invokestatic p/Ltok.q()Lp/A;`, which 2.2 can write and
  the class does not declare: step 4's `UNKNOWN_EXTERNAL:p.Ltok#q()Lp/A;@1` alone. A descriptor that JVMS does not allow (`q()X`
  between the load and the call, 256 dimensions) gives the instruction no stack effect, so the text gives no receiver there; none is
  a run.
- **n7** (`--closure`; `docs/reviews/C1-S2-f4/Probes6.java`'s N7 and N7c, and two reducible callers). N7's `f` passes `iload_1` to
  `g(Z)I` and has an irreducible loop: 13.2 gives `IRREDUCIBLE_CFG` at 9 (block A's start; B retreats to A, which does not dominate
  B). L19 (d) is decided only for a caller that steps 1 to 3 did not refuse, the structurer's verdict included (7.1, "The
  structurer's verdict is part of `S0`"), so the call links by (a) to (c): `IRREDUCIBLE_CFG` alone. N7c is the same with
  `iconst_1`: the same. `R7`'s `f(II)I` is `iload_1; invokestatic g(Z)I; ireturn`: steps 1 to 3 accept it, (d) is asked, and 3.2.3
  does not show `l1` in range of `Z`: `UNKNOWN_EXTERNAL:p.R7#g(Z)I` at 1. R7c (`iconst_1`, in range): lifted. Every `g(Z)I` is lifted.
- **n8** (`f(I)I`: `iload_0; ireturn` and the dead `iconst_0; pop; new T; pop; iconst_0; ireturn`, `new` at 4). Link(T) (L12) for
  N8b's `p/N8y`, whose `bad()V` returns a reference, ends in the verifier's `VerifyError`: not linked, `UNSUPPORTED_INSN:new` at 4, a
  link row of step 1 (L31), so step 2 does not run: that reason alone. N8c's `p/N8x` extends a class that is not on the class path:
  not linked by the load, the same. N8ok's `p/N8z` links: step 1 finds nothing, step 2 names the lowest dead instruction,
  `UNSUPPORTED_INSN:iconst_0` at 2. `p/N8v` (`iload_0; ireturn; iconst_0; ireturn`) is a class of major version 50: step 1's class
  row (`VERIFIER_CHOICE`, no `at`) fires, so step 2 does not run: `VERIFIER_CHOICE` alone. `p/N8w`, the same at 52: step 2's
  `UNSUPPORTED_INSN:iconst_0` at 2.
- **f3-swap, f3-dupx1, f3-dup2, f3-dupx2** (round 1, F3). A constructor `iconst_0` (and `iconst_1` for f3-dupx2), `goto L; L:`,
  then `aload_0` at 4 (5), a stack instruction, `invokespecial java/lang/Object.<init>()V`, `return`. L14: `L` is a leader (a jump's
  target, after a `goto`), so the int is carried in through a stack variable (L15: the block starts with `load s0`, `load s1`). L30:
  `aload 0` pushes `load this` in the block. L2 moves entries by their category: `swap; pop` leaves `[load this]`; `dup_x1; pop;
  pop` leaves `[load this]` (a copy under `s0`, then the two above it dropped); `dup2; pop2` copies `s0, this` and drops the copies,
  leaving `[load s0, load this]`, and the `pop` after the call drops `s0`; `dup_x2` over two `I` entries is form 1 (all one word, from
  the analysis), and its three `pop`s leave `[load this]`. No local is assigned and no entry has 256 nodes, so L3 stores nothing. The
  call's receiver is `load this`: L33's first case, no statement. Lifted. The branch refuses each,
  `UNKNOWN_EXTERNAL:java.lang.Object#<init>()V` at the call (7, 8, 7, 10), as `main` does: pinned as F3 in
  `expected/findings.txt` until its repair (`e8d531bd`) gave the text's records; round 2 removed the pins.
- **f3c**, F3's controls, lifted by the same rules: `p/In0` (`s0` carried in, `aload_0`, the call, then `pop` of `s0`);
  `p/InPopFirst` (`pop` of `s0`, then `aload_0` and the call); `p/SwapIn` (f3-swap's code with `iconst_0` pushed in the block, no
  jump: `[load this]` at the call); `p/TwoThis` (`aload_0; aload_0`, the call takes the top one, `pop` the other); `p/Ist0`
  (`aload_0; iconst_0; istore_0`, then the call: L1, slot 0 at `I` is a local of its own, so L3 stores no entry that reads `this`, and
  the receiver is still `load this`). `main` refuses SwapIn and Ist0 (the adjacency test).
- **n7j** (round 1, N7 with E2 of 7.2). `f(II)I`: `iconst_1; newarray byte` (0, 1), the byte (3: `iload_1` or `iconst_1`),
  `invokestatic java/util/Arrays.fill([BB)V` (4), an admitted row whose model needs (d) for its `B` parameter (L19, "The M5 platform
  case"). `p/N7j` and `p/N7jc` then have N7's loop, at 11 here: `IRREDUCIBLE_CFG@11`, and (d) is not decided for a caller that the
  structurer refuses, so the row links by its other conditions: that reason alone, for either byte. `p/R7j` and `p/R7jc` return
  `l0` at once: steps 1 to 3 accept them, (d) is asked, and 3.2.3 does not show `l1` in range of `B`:
  `UNKNOWN_EXTERNAL:java.util.Arrays#fill([BB)V@4` for R7j; `const 1` is in range: R7jc lifted.
- **rec** (round 1). `p/RecN` and `p/RecA`: final record classes of major 61 with no component, whose constructor is `aload_0;
  [nop;] invokespecial java/lang/Record.<init>()V; return`. L33's first case names `java/lang/Record.<init>()V` beside `Object`'s, and
  L21's `nop` moves no entry: both lifted.

- **f3w** (round 2, `--closure`). A `long` carried in (`lconst_0; goto L; L:`) or made in the block, `this` loaded in the block and
  moved by L2's two-word forms, which take the category from the analysis (each derivation names the form; entries bottom first):
  `p/WDupX2L` `[J, this]`, `dup_x2` form 2 `[this, J, this]`, `pop; pop2`; `p/WDup2X1` (an `int` carried) `[I, this, 1]`, `dup2_x1`
  form 1 `[this, 1, I, this, 1]`, `pop2; pop2`; `p/WDup2X2a` `[J, this, this]`, `dup2_x2` form 3, `pop2; pop2`, the call, `pop`;
  `p/WDup2X2b` (two ints) `[I, I, this, 1]`, form 1, `pop2; pop2; pop`; `p/WDup2X2c` `[I, this, J]`, form 2 `[J, I, this, J]`,
  `pop2`, the call, `pop; pop2`; `p/WPop2` `[I, this]`, `dup_x1`, `pop2` form 1. Then instructions that pop a `long` with `this`
  below: `p/WLshl` (`iconst_1; lshl; pop2`), `p/WLadd` (`lconst_1; ladd; pop2`), `p/WLcmp` (`lconst_1; lcmp; pop`), `p/WPutJ`
  (`aload_0; lconst_1; putfield y:J; pop2`: L32 lifts a `putfield` of `this` before the superclass's constructor), each after
  `aload_0; dup_x2; pop` gives `[this, J]`; `p/WInvoke` (`int`, `long` carried) `[I, this, J]` after `dup_x2; pop`, `iconst_1;
  invokestatic h(JI)J; pop2` (L19: the call is a statement), the call, `pop`. In each the call pops the `load this` of the block
  (L30, L33's first case): lifted; `h(JI)J` (`lload_0; lreturn`) is a callee of the run, lifted.
- **f3k** (round 2). Block 0 `aload_0` (and `iconst_0` for KDupX2), `goto`: the uninitialized `this` is carried in as `load s_0`
  (L15: a stack variable of the class type, never `load this`). `p/KCarried` calls at once (4); `p/KSwap` `aload_0; swap` (call 6);
  `p/KDupX1` `aload_0; dup_x1; pop` (7); `p/KDup2` `aload_0; dup2; pop` (7); `p/KDupX2` `[s0, s1, this]`, `dup_x2` form 1,
  `pop; pop` (9). Each call pops `load s_0`, which L33 names "another receiver": a constructor of a platform class with a receiver
  that is not `this`, `UNKNOWN_EXTERNAL:java.lang.Object#<init>()V` at the call (7.1); nothing else is refused.
- **f3h** (round 2). `iconst_1; iconst_0; idiv; pop` (0 to 3) under a handler of `java/lang/ArithmeticException` at 9, then
  `aload_0`, the call (5), `return` (8). The handler starts after a `return`, so it is a leader (L14) with one entry carried in,
  the exception. Step 1's row of a non-empty exception table: `EXCEPTION_HANDLER` at the first entry's `handler_pc`, 9. `p/HSwap`
  (`aload_0; swap; pop`, call 12) and `p/HDupX1` (`aload_0; dup_x1; pop; pop`, call 13) leave `load this` on top: that reason alone.
  `p/HCut` (`pop; aload_0; goto M; M:`, call 14) carries `this` on: `EXCEPTION_HANDLER@9` and `UNKNOWN_EXTERNAL@14`.
- **f3n** (round 2). `p/NJoin` and `p/NJoinThis`, constructors `(I)V`: `iload_1; ifeq A; iconst_1 (aload_0); goto J; A: iconst_2
  (aload_0); J:` at 9, so J starts with one entry from two paths. NJoin: `aload_0; swap; pop`, the call at 12: lifted. NJoinThis:
  `aload_0; swap`, the call at 11 pops `load s_0`: `UNKNOWN_EXTERNAL@11`. `p/NTwoCuts`: `iconst_0; goto L1; L1: aload_0; goto L2;
  L2:` (8) `swap; pop`, the call at 10 pops `load s_1`, the `this` of L1 carried on: `UNKNOWN_EXTERNAL@10`. `p/NFresh`: the same
  two cuts, then `aload_0; dup_x2` (form 1 over `[s0, s1, this]`) and three `pop`s: lifted.
- **f3z** (round 2, `--closure`). Fuzz2's 400 constructors (seed 20261020); each record by Fuzz2's own stack of entries, with JVMS
  6.5's forms on categories (its comment says how): lifted when the call pops an `aload_0` of its block, else
  `UNKNOWN_EXTERNAL:java.lang.Object#<init>()V` at the call; the helpers it calls are lifted.
- **f4** (round 2, finding F4). `p/Store0`: `aload_0` (0), the call (1), `aload_0; astore_0` (4, 5), `return`. L30: `aload 0` at the
  first instruction pushes `load this`; L33's first case: no statement. L1: slot 0 at the class type is the receiver's local, and 2.3
  lets a parameter of a class type, `this` included, be assigned: `assign(this, load this)`. No row of section 7 names the store, and
  steps 1 and 2 let the method through. Lifted. The branch, as `main`, refuses the call (`UNKNOWN_EXTERNAL@1`): an `astore 0`
  anywhere makes `Constructors.thisReceivers` take no receiver. Pinned as F4.
- **f4c** (round 2, `--closure`), F4's controls, lifted: `p/Store0c` (the store replaced by `pop`), and `p/Store0s`, which extends
  `p/Base0` and stores `this` after `invokespecial p/Base0.<init>()V`, a call of the run (L33: `call(p.Base0#<init>()V, [this])`);
  `p/Base0`'s own constructor (`aload_0`, `Object.<init>()V`) is lifted.

- **f4s** (round 3, `--closure`). Stores of slot 0 around the receiver of `Object.<init>()V`, each class verified and its `()V`
  constructors run first. The rules: L30, `aload 0` of slot 0 at the class type pushes `load this`; L1, a local is a pair (slot,
  type), so `astore 0` of an entry of the class type is `assign(this, entry)`, and a store at another type (`[I`, `J`, `I`, a
  subclass) assigns another local; L3 (and L22 for references and `null`), immediately before `assign(x, e)` every entry on the stack
  that reads `x` is stored to a temporary, so a pending `load this` becomes `load t`; L33, `load t` is "another receiver",
  `UNKNOWN_EXTERNAL:java.lang.Object#<init>()V` at the call. Lifted: `p/S1Path` (`(I)V`, `aload_0; astore_0` on one arm of an `ifeq`,
  then `aload_0` 6 and the call 7 at the join), `p/S1Else` (the store on the other arm; call 10), `p/SReload` (`aload_0; astore_0;
  aload_0`, call 3), `p/SVia` (`this` to slot 1 and back, call 5), `p/SCarried` (`aload_0; goto L; L: astore_0`: the store of the
  carried `load s_0`, then `aload_0`, call 6), `p/SCarriedJoin` (both arms carry `this`; the store at the join, call 11),
  `p/SCarriedBelow` (`[this, int]` carried, `pop; astore_0; aload_0`, call 8), `p/SLoop` (block 0 is the loop's header and holds the
  store; the call 10 after the loop), `p/SLoop0` (the store only in the loop's body, block 0 the header; call 13), `p/SNested` (`(II)V`,
  a loop around an `if` that stores `this` on one arm; call 17), `p/SNestedOk` (`aload_0; astore_0`, then an `if` whose two arms each
  load `this` and call, 7 and 14), `p/SArrBetween` (`([I)V`, `aload_0; aload_1; astore_0`: the local `(0, [I)`; call 3),
  `p/SLongBetween` (`aload_0; lconst_0; lstore_0`: the local `(0, J)`; call 3), `p/SCast` (`(Lp/SCastD;)V`, `aload_0; aload_1;
  checkcast p/SCast; astore_0`: L36, the cast of a `p/SCastD`, a subclass, cannot throw and the entry keeps the type `p/SCastD`, so the
  store assigns `(0, Lp/SCastD;)`; call 6), `p/SNullAfter` (the call 1, then `aconst_null; astore_0`). Refused, `UNKNOWN_EXTERNAL` at
  the call, because a store of the local `this` comes between the load and the call: `p/SBetween` (`aload_0; aload_0; astore_0`, 3),
  `p/SDupBetween` (`aload_0; dup; astore_0`, 3), `p/SViaBetween` (`aload_0; astore_1; aload_0; aload_1; astore_0`, 5),
  `p/SNullBetween` (`aload_0; aconst_null; astore_0`, 3: L22, slot 0 has one class type and no array type in the method, so the store
  is `assign(this, const null)`), `p/SMake` (`aload_0; invokestatic make()Lp/SMake;; astore_0`, 5; `make` is `aconst_null; areturn`,
  a callee of the run, lifted), `p/SCastSame` (`(Lp/SCastSame;)V`, the cast to its own class keeps the class type, 6), and
  `p/SNestedCall` (`p/SNestedOk` with `aload_0; astore_0` between the second arm's load and call: 16; the first arm's call at 7 is
  lifted).
- **f4z** (round 3, `--closure`). Fuzz3's 300 constructors (seed 20261021, 328 records): Fuzz2's operations, with `astore_0` of an
  entry that holds `this`, `aconst_null; astore_0`, `istore_0`/`iload_0`, `aload_0` of `this` or of `null` (a null entry, L22), and a
  copy of `this` in slot 4 (`aload 4`, `astore 4`). Its oracle applies L3 on entries as `f4s`'s derivations do (its comment says how);
  177 of the 328 records are refused at the call.
- **f5** (round 3, finding F5). `p/HEnd` (major 49, no frames): `aload_0` 0, the call 1, `aload_0; astore_0` 4, 5, `return` 6, and two
  exception-table entries over `[0, 6)`, the first to 6 and the second to 7, which is code_length. JVMS 4.7.3 wants a handler_pc at an
  instruction, and HotSpot's parser rejects the class; L12 makes a class the JVM rejects a failure of the tool only for a method that
  would otherwise be lifted, and step 1 refuses this one: `EXCEPTION_HANDLER` at the first entry's handler_pc, 6. The receiver at 1 is
  the `load this` that `aload 0` pushed at the first instruction, where slot 0 holds `this` (L30): no other reason. The branch stops
  the run, `internal error: java.lang.ArrayIndexOutOfBoundsException` (`ConstructorLocals` takes a block at the handler's position,
  the instruction count); `main` writes a record (with F4's extra `UNKNOWN_EXTERNAL@1`), and so does the branch without the store
  (`p/HEndc` below). Pinned as F5 until its repair (`4995db19`); round 4 removed the pin.
- **f5c** (round 3), F5's controls, step 1's `EXCEPTION_HANDLER@6` alone each: `p/HEndc` (`aload_0; pop` in place of the store; the
  same table) and `p/HStore` (the store, with the second entry's handler a `return` at 7, after a return). Neither is loaded: HotSpot
  rejects `p/HEndc`'s table and `p/HStore`'s stack height at 6; L12, a refused method remains refused whether its class verifies.
- **f6** (round 3, finding F6). `p/HDeadR` (major 49, no frames; loaded, verified and constructed on the pinned JVM): f3h's `p/HSwap`
  with `aload_0; astore_0` after the first call (8, 9) and a second exception-table entry, to the handler at 11, over a `return` at 18
  that no path reaches. Code: `iconst_1; iconst_0; idiv; pop` 0 to 3 under the first entry; `aload_0` 4, the call 5, the store, `return`
  10; 11: `aload_0; swap; pop`, the call 14, `return` 17; `return` 18. Step 1: `EXCEPTION_HANDLER` at 11. The receiver at 5 is the
  `load this` of 4. At 11, slot 0 holds `this` on every path into the handler (the exception edges of 0 to 3; no path reaches 18, and
  the store at 9 is followed by `return`), so `aload 0` pushes `load this`, which `swap; pop` leave on top (L2), and the call at 14 has
  L33's first case, as in `p/HSwap`: `EXCEPTION_HANDLER@11` alone. The branch adds `UNKNOWN_EXTERNAL:java.lang.Object#<init>()V@14`:
  `ConstructorLocals.connect` gives an exception range with no reachable instruction an unknown value for the handler's slot 0. Pinned
  as F6 until its repair (`4995db19`); round 4 removed the pin.
- **f6c** (round 3), F6's controls, `EXCEPTION_HANDLER@11` alone each, both loaded, verified and constructed: `p/HDeadRc` (`aload_0;
  pop` in place of the store: the branch's scan without definitions) and `p/HLiveR` (the store, no second entry).
- **f7** (round 4, finding F7). `p/DHand` (major 49, no frames; loaded, verified and constructed on the pinned JVM): `aload_0` 0, the
  call 1, `aload_0; astore_0` 4, 5, `return` 6, a `return` at 7 that no path reaches, and one exception-table entry, `[7, 8)` to 8
  (any); 8: `aload_0`, the call 9, `return` 12. Step 1: `EXCEPTION_HANDLER` at 8. The receiver at 1 is the `load this` of 0. At 9 the
  call pops the entry that `aload 0` pushed at 8, in the same block (8 follows a return: L14), with nothing between. Slot 0 holds
  `this` from the first instruction (L30), the one store of slot 0 (5) stores `this` (f4: `this := this`), and no path from it reaches
  8. L3: an entry stands for the value the JVM pushed and changes only when a local it reads is assigned between its push and its
  use; nothing is. So the record is `p/DHandc`'s below, which differs only in that store: `EXCEPTION_HANDLER@8` alone. The branch adds
  `UNKNOWN_EXTERNAL:java.lang.Object#<init>()V@9`: `ConstructorLocals` gives the handler's slot 0 only its ranges' reachable
  definitions, here none (an empty phi), and the query of no definition is `unknown`. Pinned as F7 until its repair (`e03d3f72`);
  round 5 removed the pin.
- **f7b** (round 4, finding F7). `p/DBlock` (loaded, verified, constructed): `p/DHand` with no exception table, the block at 7 after
  the live `return`: `aload_0` 7, the call 8, `return` 11. Step 1 finds nothing; step 2: `UNSUPPORTED_INSN:aload` at 7, the lowest
  instruction no path reaches. Step 4 asks the call at 8 (7.1: every call the scan finds, reachable or not); its receiver is the
  `load this` of 7, as in f7: `UNSUPPORTED_INSN:aload@7` alone, `p/DBlockc`'s record. The branch adds `UNKNOWN_EXTERNAL@8`
  (`connect()` gives a block with no reachable input `unknown`). Pinned as F7 until its repair (`e03d3f72`); round 5 removed the pin.
- **f7c** (round 4), F7's controls, all loaded, verified and constructed. `p/DHandc` and `p/DBlockc` (`aload_0; pop` in place of the
  store): `EXCEPTION_HANDLER@8` alone, and `UNSUPPORTED_INSN:aload@7` alone; the branch gives both (no `astore 0`: its scan without
  definitions). `p/DHandBetween` and `p/DBlockBetween` (a store of `this`, `aload_0; astore_0`, between the dead load and the dead
  call): L3 stores the pending `load this` to a temporary before the assign, so the receiver is not `this`:
  `EXCEPTION_HANDLER@8 UNKNOWN_EXTERNAL:java.lang.Object#<init>()V@11` and `UNSUPPORTED_INSN:aload@7
  UNKNOWN_EXTERNAL:java.lang.Object#<init>()V@10`. A repair of F7 keeps these two reasons.
- **h4** (round 4), handlers the repair must keep, each loaded and verified (the `()V` ones constructed), `EXCEPTION_HANDLER@11`
  alone each. `p/Nest`: `iconst_1; iconst_0; idiv; pop` 0 to 3 under `[0, 4)` to H1 at 11; `aload_0` 4, the call 5, `aload_0; astore_0`
  8, 9, `return` 10; H1: `pop` 11, `aload_0; astore_0` 12, 13 and a division 14 to 17 under `[12, 18)` to H2 at 23, `aload_0` 18, the
  call 19, `return` 22; H2: `aload_0; swap; pop`, the call 26, `return`. Slot 0 holds `this` before each instruction of both ranges
  (the store at 13 stores `this`), so the receivers at 5, 19 and 26 are `load this`. `p/NestSelf`: one handler at 11 under `[0, 4)` and
  under `[11, 16)`, its own code (`pop`, `iconst_1; iconst_1; idiv; pop`, `aload_0` 16, the call 17): `load this` at 17.
  `p/DRangeJump` (`(I)V`): `iload_1; ifeq` 0, 1 jumps to H at 11, which the one entry, over a `return` at 16 that no path reaches,
  names; the path 0, 1, 11 holds `this` in slot 0, so the call at 12 is L33's first case.
- **h4t** (round 4), tables HotSpot rejects (`ClassFormatError: Illegal exception table range`, or a `VerifyError`), not loaded; step 1
  refuses each method all the same (L12). `p/HRev`, `p/HEmpty`, `p/HEndEnd`, `p/HEndRev`: f6's `p/HDeadR` code (handler 11, its call
  14, code_length 19) with the second entry to 11 over `[18, 11)`, `[18, 18)`, `[19, 19)` and `[19, 11)`: no instruction is in such a
  range, so slot 0 at 11 is what the first entry's range gives, `this`: `EXCEPTION_HANDLER@11` alone, `p/HLiveR`'s record. `p/HFall`:
  `iconst_1; iconst_0; idiv; pop` 0 to 3 under `[0, 4)` to 5, `aload_0` 4 falling into the handler at 5, which is the call, then
  `aload_0; astore_0; return`. L14 cuts no block at a handler, so 4 and 5 are one block and the call pops the `load this` of 4:
  `EXCEPTION_HANDLER@5` alone.
- **f8** (round 5, F7's class; major 49 without frames, each loaded, verified and constructed on the pinned JVM). Each shape twice:
  S with the live prefix's store `aload_0; astore_0` at 4, 5 and P with `aload_0; pop` there (no `astore 0` in the method). The live
  prefix is `aload_0` 0, the call 1, 4, 5, `return` 6. Every call has L33's first case: its receiver is the `load this` that an
  `aload 0` of the same block pushed (L2, L14), nothing is assigned between (L3), and slot 0 holds `this` (L30) on every path from the
  first instruction; no path reaches a dead load, so nothing is assigned before it (f7's reading). So each record is step 1's or step
  2's reason alone, the same for S and P:
  - `p/EChain`: 7 `goto` 15; 10 `aload_0`, the call 11, `return`; 15 `goto` 10 (a chain of three dead blocks): `UNSUPPORTED_INSN:goto@7`;
  - `p/ECycle`: 7 `aload_0`, the call 8, `goto` 14; 14 `goto` 7 (a cycle): `UNSUPPORTED_INSN:aload@7`;
  - `p/EHandChain`: a dead `return` 7 under `[7, 8)` to H1 at 8 (`pop`, `aload_0`, the call 10, `return`), and H1's code under
    `[8, 14)` to H2 at 14 (the same code, the call 16): `EXCEPTION_HANDLER@8`;
  - `p/ESelf`: H at 7 (`pop`, `aload_0`, the call 9, `return`) under `[7, 13)` to itself: `EXCEPTION_HANDLER@7`;
  - `p/EMutual`: H1 at 7 and H2 at 13, each that code, under `[7, 13)` to H2 and `[13, 19)` to H1: `EXCEPTION_HANDLER@13`, the first
    entry's handler;
  - `p/EPrefixDead`: a dead `aload_0` 7 falling into H at 8 (the call, `return`), whose one range is a dead `return` at 12; L14 cuts
    no block at a handler, so 7 to 11 is one block: `EXCEPTION_HANDLER@8`;
  - `p/EStoreBefore`: 7 `aload_0`, `astore_0` (S) 8, `aload_0` 9, the call 10: the store of `this` is before the load, so L3 has
    nothing to store: `UNSUPPORTED_INSN:aload@7`;
  - `p/EPredThis`: 7 `aload_0`, `astore_0` (S) 8, `goto` 12; 12 `aload_0`, the call 13 (the dead predecessor stores `this` itself):
    `UNSUPPORTED_INSN:aload@7`.

  With the branch before the repair (`90ff3623`) each S class gets `UNKNOWN_EXTERNAL:java.lang.Object#<init>()V` at each dead call
  (F7; `p/EMutualS` at 9 and 15).
- **f8l** (round 5; each loaded, verified and constructed), reachable code beside code no path reaches, which keeps its proof. In S
  the dead code stores an `int[]` in slot 0 (`iconst_1; newarray int; astore_0`; P: `pop` for the store) where the control-flow graph
  would carry it to a live `aload 0`. No path from the first instruction passes that store, so slot 0 holds `this` at every live load:
  - `p/LDeadPred`: `goto` 7 at 0; the dead store 3 to 6 falls into 7: `aload_0`, the call 8, `return`: `UNSUPPORTED_INSN:iconst_1@3`;
  - `p/LDeadRange`: `iconst_1; iconst_0; idiv; pop` 0 to 3 under `[0, 4)` to H at 16; the live prefix at 4 to 10; the dead store and
    `return` 11 to 15 under `[11, 16)` to H; H: `pop`, `aload_0`, the call 18, `return`: `EXCEPTION_HANDLER@16`;
  - `p/LInRange`: one entry `[0, 13)` to H at 20 over the division, `goto` 13 at 4, the dead store 7 to 10 and a dead `iconst_0; pop`
    11, 12 after it; 13 (the jump's target and the dead code's successor): `aload_0`, the call 14, `aload_0; astore_0` (P: `pop`) 17,
    18, `return`; H: `pop`, `aload_0`, the call 22, `return`: `EXCEPTION_HANDLER@20`;
  - `p/LDeadHandFall`: `goto` 9 at 0; a dead `return` 3 under `[3, 4)` to H at 4; H: `pop` and the dead store, falling into 9:
    `aload_0`, the call 10, `return`: `EXCEPTION_HANDLER@4`;
  - `p/LCatchJump`, `p/LCatchJump2`: `aload_0` 0 (`iconst_0; aload_0` 0, 1), `goto` T; a dead `return` under the one entry to T; T:
    `astore_0` (P: `pop`), [`pop`,] `aload_0`, the call 7 (9), `return`. T is a leader, entered with `load s_0` (with `load s_0, load
    s_1`), the top of the class type (L15: `uninitializedThis` has it); S assigns it to `this`, and the load after it is `load this`.
    No path reaches T by the dead range: `EXCEPTION_HANDLER@5` and `EXCEPTION_HANDLER@6`. With the branch before the repair, S gets
    `UNKNOWN_EXTERNAL@7` and `@9`: the dead range's catch type joined T's carried entry (height 1), or made the heights disagree
    (height 2), so the store had no type;
  - `p/LHandDeadTail`: the division under `[0, 4)` to H at 11 (`pop`, `aload_0`, the call 13, `return`), the live prefix at 4 to 10,
    and a dead `aload_0` 17, the call 18, `return` after H: `EXCEPTION_HANDLER@11` (before the repair, S: `UNKNOWN_EXTERNAL@18`).
- **f8t** (round 5; HotSpot's verifier rejects each, "Expecting to find uninitialized object on stack": the handler's call takes the
  exception; not loaded). The division under `[0, 4)` to H; the live prefix at 4 to 10; a dead `aload_0` 11 falling into H (one L14
  block from 11, as h4t's `p/HFall`); H: the call, `return`. `p/EPrefixS`, `p/EPrefixP`: H at 12, the call pops the `load this` of 11:
  `EXCEPTION_HANDLER@12` (before the repair, S: `UNKNOWN_EXTERNAL@12` beside it). `p/EPrefixBetween`: `aload_0; astore_0` 12, 13
  between the dead load and H at 14; L3 stores the pending `load this` first, so the receiver is a temporary:
  `EXCEPTION_HANDLER@14 UNKNOWN_EXTERNAL:java.lang.Object#<init>()V@14`.

## Power

`C1N1_ACHATES=<command>` runs the set on another CLI (each a scratch build of a commit's `frontend/lift` against the install's other
jars). With `main`'s lifter (`6c5698e0`) the set fails n1a (`UNKNOWN_EXTERNAL:java.lang.Object#<init>()V@2`), n1 (`DupPop`,
`IntAbove`, `Nops` refused the same way), n7 (N7: `UNKNOWN_EXTERNAL:p.N7#g(Z)I@1` beside `IRREDUCIBLE_CFG@9`; N7c, R7 and R7c as the
text), n8 (N8b: `UNSUPPORTED_INSN:iconst_0@2` beside the `new`; N8v: `VERIFIER_CHOICE` beside `UNSUPPORTED_INSN:iconst_0@2`; N8c, N8ok
and N8w as the text), check 2, and f2-lt to f2-d255 and c-lt (N1: the extra `UNKNOWN_EXTERNAL:java.lang.Object#<init>()V` at the
call). With the branch's lifter before F1's repair (`2fd10601`) it fails f1-ret, f1-first, f1-paren, f1-field, f1-deep, f1-deepj,
f1-dead and f1-max (the internal stops). With the first repair (`0cc4b25f`) it fails f1-deep, f1-deepj, f1-dead and f1-max (the
stack bound) and f2-lt, f2-lts, f2-ltg, f2-ltf, f2-ltd and f2-par (F2's extra reason). Check 3's seven plants show the judge's own
power.

Round 1 (`build/` scratch builds, not committed): with `main` `fbc3c8e6`'s lifter the set also fails f3c (SwapIn, Ist0), n7j (N7j:
`UNKNOWN_EXTERNAL:java.util.Arrays#fill([BB)V@4` beside `IRREDUCIBLE_CFG@11`) and rec (RecN:
`UNKNOWN_EXTERNAL:java.lang.Record#<init>()V@2`), and F3's four runs give the pinned disagreement (F3 is older than the branch).
With the branch's lifter and the mutation `lift-jdk-narrow-arg-range-unchecked` applied, n7j fails (R7j: the lifter's own V-JDK-2
check stops the run, no document). Check 3 has four more plants: F3's run f3-swap stopped (the pin is that refusal, not any answer),
In0 refused, `main`'s (d) reason beside N7j's, `main`'s refusal of RecN; each fails.

Round 2 (`build/rv-n1r2/`, each lifter the branch's `Constructors.java` changed once and compiled over the install, or a tree's
`frontend/lift`): before F3's repair the set fails F3's four runs, f3w, f3h, f3n and f3z; with `main` `12b7d81b` it also fails those
and the runs above; reading missing words as `aload 0`'s origin fails f3k, f3n and f3z, and dropping the clear at a leader fails f3k,
f3h, f3n and f3z (the proof wrongly kept); a two-word operand popped as one word fails f3w and f3z. Each width mutant that changes an
instruction's total is caught by f3w or f3z (`lshl` four words, `putfield J` one, a two-word result as one, `ladd`, `lcmp`, `l2i`,
`lstore` out of the table); moving a width inside one instruction cannot be seen, since the frame discards popped operands. With
`astore 0` counted only in a method that has a `new` of `java/lang/Object` or `java/lang/Record` (F4's repair as the review states it)
the set passes and prints `STALE F4`. Check 3 has eight more plants, each failing.

Round 3 (`build/rv-n1r3/`): with the branch's `Constructors.java` of `4fa24b9e` (before F4's repair) the set fails f4, f4s (16 of 23
records), f4z (44 of 328), f5 and f5c (`UNKNOWN_EXTERNAL@1` beside `EXCEPTION_HANDLER@6`), f6 and f6c (`@5` and `@14` beside `@11`).
With F5's and F6's repairs as the review states them (`ConstructorLocals` skips an entry whose handler is at code_length, and gives a
range with no reachable instruction no value) the set passes and prints `STALE F5` and `STALE F6`. Offline, Fuzz3 with four more seeds
(1,500 constructors each, 6,592 records) agrees with the branch. Check 3 has eight more plants (an f4s record flipped each way, an f4z
record flipped each way, another stop on f5, the pre-repair answer on f6, an extra reason on f5c's `p/HStore` and on f6c's
`p/HLiveR`), each failing.

Round 4 (`build/rv-n1r4/`): with the branch's `ConstructorLocals.java` of `ac303903` (before F5's and F6's repair) the set fails f5
(the internal stop), f6, h4 (`p/DRangeJump`: `UNKNOWN_EXTERNAL@12`) and h4t (the four tables: `UNKNOWN_EXTERNAL@14`), and F7 stands.
With F7's repair as the review states it (in `ConstructorLocals.connect`, a local input of a block that no path reaches is the
parameter's definition, as at the first instruction: one line) the set passes and prints `STALE F7` for f7 and f7b. Check 3 has five
more plants (another answer on f7, an extra reason on f7c's `p/DHandc`, a lost one on f7c's `p/DBlockBetween`, an extra reason on h4's
`p/Nest`, a stop on h4t), each failing.

Round 5 (`build/rv-n1r5/`, each lifter the branch's `ConstructorLocals.java` changed once and compiled over the install): with the
`ConstructorLocals.java` of `90ff3623` (before F7's repair) the set fails f7, f7b, f8 (the eight S classes), f8l (`p/LCatchJumpS`,
`p/LCatchJump2S`, `p/LHandDeadTailS`) and f8t (`p/EPrefixS`). Mutants of the repair, each caught: a dead block's local input
`unknown` (or a phi as before) fails f7, f7b, f8, f8l and f8t; a dead range's catch type kept fails f8l (the two LCatchJump S); dead
predecessors read fails f8l (`p/LDeadPredS`, `p/LDeadHandFallS`, `p/LInRangeS`); every instruction of a range read, with dead stores
published, fails f8l (`p/LInRangeS`). Three parts of the repair cannot be seen and each mutant passes the set: a dead store published
alone (no live block reads a dead block's writes), a dead block's outgoing stack kept (no live block reads it), and a dead range kept
among a handler's ranges with its catch type dropped (its definitions are none). Reachability without exception edges also passes:
a handler's slot 0 is then the parameter's, which differs from the text only where a range stores a value whose type needs the
analysis in a refused method (not judged, as A1, A2 and A5). Check 3 has five more plants (the pre-repair answer on f8's
`p/EChainS` and on f8l's `p/LCatchJump2S`, a dead predecessor's store counted on f8l's `p/LDeadPredS`, a lost reason on f8t's
`p/EPrefixBetween`, a stop on f8t), each failing.

## Findings that stand

None since round 5. While a line `F<n> <run> <text>` is in `expected/findings.txt`, its run may give the pinned disagreement in place
of the text's record; any other answer fails; the text's answer prints `STALE`, and the next round removes the line. F1's four lines
stood until F1 and F2 were repaired (`6d227ea8`); F3's four (f3-swap, f3-dupx1, f3-dup2, f3-dupx2) until F3 was (`e8d531bd`), and
round 2 removed them; F4's (f4) until F4 was (`672e7014`), and round 3 removed it; F5's and F6's (f5, f6) until they were
(`4995db19`), and round 4 removed them; F7's (f7, f7b) until it was (`e03d3f72`), and round 5 removed them.
