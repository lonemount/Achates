# Lift2: a second reading of `docs/ir-spec.md` sections 2.5, 5, 6, 7 (M3-T1a)

`Lift2.java` was written from the text alone (the allowed reading was: the spec, `Json`, `Structurer`, `RefAnalysis`, `Proto`, the harness and the
generators, lines 1 to 110 of `BlockLifter`, and the plumbing `Code`, `Names`, `MethodIds`, `Refusal` (it holds the M2 scan: opcode lists and the
mnemonic helper), `LiftFailure`). `BlockLifter` was not read beyond line 110, nor `Calls`, `Linking`, `Flow`, `Closure`, `Translator`.
Everything below is what the comparison with `BlockLifter` showed. Section (i) is about the text, (ii) about the author's lifter, (iii) is the count.

Files (all new, all in `docs/notes/ir-spec-check-m3/src/achates/lift/`):

| File | What |
|---|---|
| `Lift2.java` | `ownReasons` (steps 1 and 2 of section 7 and the calls), `typeReasons` (the five type rows of step 3), `lift` (L1 to L29: the block form, `BlockLifter.Result` shape) |
| `Lift2Run.java` | `Proto.pipeline` with `Lift2` in place of `BlockLifter` (closure and structurer shared), the two-pipeline comparison, and the modes `gen`, `gen2`, `spec`, `specm2`, `asm`, `file`, `kt`, `deepcases`, `frames`, `verify`, `altrows` |
| `Lift2Cases.java` | targeted Java sources (javac `-g`, `-g:none`, `-g:lines`, ECJ) and assembled classes (linking, intrinsics, doubles, rows, flush, LoadBeforeStore, ...) |
| `Lift2Fuzz.java` | random verifiable bytecode with arbitrary control flow, stack carried across blocks, nulls, arrays, all stack instructions, calls with and without a model, Kotlin intrinsics, colliding LocalVariableTable names; every backward jump is guarded, so the harness can run it |
| `Lift2Deep.java` | depth 64 and the 256-node copy bound in every position (L13, L3) |
| `Lift2Scan.java` | the scan of section 7 swept over every opcode and the operands that change the verdict (one instruction per method; only reasons and calls compared) |

```
export OUT=/tmp/m3-lift2-agent ECJ_JAR=.../ecj-3.46.100.jar; bash docs/notes/ir-spec-check-m3/run.sh build
run.sh run Lift2Run spec docs/ir-spec.md <kotlin lib dir>     # the 7 m3 examples, byte for byte (EXTRA_CP=kotlin-stdlib jar for m3-kotlin)
run.sh run Lift2Run gen 10000 1500 6                          # GenArr, javac; COMPILER=ecj for ECJ; HARNESS=all|diff|none|m2
run.sh run Lift2Run gen2 20000 800 8                          # Gen (M2 generator), HARNESS=m2
run.sh run Lift2Cases [java|asm|all]    run.sh run Lift2Fuzz <seed0> <classes> [methods]    run.sh run Lift2Deep    run.sh run Lift2Scan
LIFT2_COMPAT_FLUSH=1 ...  # report the flush row as BlockLifter does (item D6); the only switch in Lift2.java
```

## (i) Where the text is ambiguous, contradictory or incomplete

Each item: the sentence, what I chose, what another reader might choose and how the output would differ. "Author agrees" means `BlockLifter` made the same
choice (every item below where it did not is in (ii)).

1. **2.5 base of a local, and array locals.** 2.5: "the name in the LocalVariableTable entry for its slot that starts at the instruction after the lowest-offset
   `istore` or `lstore` of the pair (slot, type)"; L22: "These locals are named and listed like all (2.5, L11)". An array local is stored by `astore`, which
   2.5 does not name. *Chose:* `astore` is a store of the pair `(slot, [t)` (the `t` of the array stored). *Other:* literal (only `istore`/`lstore`): every
   array local of a `-g` class is `l<slot>`. Author agrees.
2. **Does an `astore` of a null count as the store of 2.5?** L22 "Stores of null" writes `assign((k,[t), const null)` for "the one array type [t that the slot k
   has"; 2.5 does not say whether that `astore` is *the lowest-offset store of the pair*. *Chose:* yes (`int[] t = null; … t = a;` names `t` from the
   LocalVariableTable entry that starts after the null store). *Other:* no; then `t` is `l<slot>` unless an entry starts after the first non-null `astore`.
   Author agrees.
3. **L13 against L22, the order of the temporaries.** L13: the stores "are statements at the position of the instruction, before any statement that the
   instruction emits itself"; L22: "An array instruction that takes a null entry as its array **first** writes `assign(t, const null)`". For `a[<depth 64>]`
   with `a` null (`int[] a = null; return a[-(-(…x))]`, 63 negations) which temporary comes first? *Chose:* L13's store is `t1`, the null temporary `t2`.
   *Other:* the null temporary first: names `t1`/`t2` and the order of the two `assign`s swap. Author agrees (checked at 10, 62, 63, 64 negations).
4. **L29 and the table of L22: the type of the temporary for a null given to a Kotlin function.** The table has no row for the three Kotlin calls
   ("a null entry, which gets a temporary as L22 says"). *Chose:* `[I` (as for `ifnull`, `arraylength`). *Other:* any array type; only the `type` of that
   temporary in `locals` changes. Author agrees.
5. **L29 the text entry.** "An `ldc` of a `String` … whose next instruction in the same block is an `invokestatic` of `checkNotNullParameter` or
   `checkNotNullExpressionValue`" against "with the descriptors above and no others". *Chose:* owner, name and descriptor all must match. *Other:* by name.
   Assembled `ldc "x"; ldc "y"; invokestatic Intrinsics.checkNotNullParameter(String,String)V`: mine `UNSUPPORTED_INSN:ldc` at both, and
   `UNKNOWN_EXTERNAL` for the call; the other reading drops the second `ldc` reason. Author agrees.
6. **Section 7 table: do two rows fire for one `multianewarray`?** "fewer counts than dimensions" (`NULL_ELEMENTS`) and "leaf is a class" (`UNSUPPORTED_TYPE`) or
   "leaf is float/double" (`FLOAT:multianewarray`) are independent triggers. *Chose:* both fire (`multianewarray [[F 1`: `FLOAT:multianewarray` and
   `NULL_ELEMENTS`). *Other:* the first row that applies. Author agrees. (Assembler only.)
7. **A callee with a `Z` parameter: model or not?** L19 "its descriptor has no type but I, J and Z" (a model) against "a descriptor with a parameter of type
   `Z` … is `UNSUPPORTED_INSN:invokestatic`" (the call is refused). So `UNKNOWN_EXTERNAL` for such a call is reported only when the callee is not in `M*`;
   a caller whose Z-callee is fine gets `UNSUPPORTED_INSN:invokestatic` alone. The text never says it; 7.1 only implies it. *Other:* both reasons always.
   Author agrees.
8. **Section 7 step 3, "only if steps 1 and 2 found nothing".** "The block form (L14, L15) and, only if steps 1 and 2 found nothing, the structurer: first
   the type rows …". Are the type rows asked of a method that step 1 or 2 refused? *Chose:* no (the analysis may not even exist for a method with a float
   instruction). *Other:* yes, when the analysis can run: `Lift2Run altrows` shows 101 of 27,000 fuzz methods would list one more reason
   (an `aaload`, a block-entry row, …). Author agrees with my choice.
9. **The flush row (L15, "a type row") and "lists every reason".** The row is tagged "(step 3, a type row)", which "reads the types of the analysis at an
   instruction or at the start of a block", but it needs the abstract stack (a null entry at the end of a block). *Chose:* decided with the other four rows,
   one reason for each block whose last instruction ends with such a null: all of them are listed, beside the other rows. The author's lifter finds it while
   translating (item D6). The text allows only my reading ("every reason").
10. **L19, the form that is "only asked about" (a caller whose callee has no model).** Not said: the entry type of a result that is `B`, `S`, `C`, `float`,
    `double`, a class or an array of classes; what `astore` of a class-typed entry does (no rule in L22: it stores "an entry of the type [t"); that a `double` is
    two words (L19 says "a `long` or a `double` is one entry, of two words", L2 says "every other entry … one word"). *Chose:* `I` for `Z B S C I`, `J`,
    opaque `F`, `D` (two words), `other` (class); `astore` of a class entry writes nothing and makes no local; the `pop`/`pop2` skip applies by words. These
    choices cannot reach the output (a call is a statement, so its block is never trivial; a block entered with such an entry is refused by the first
    type row), but the author's lifter fails on three of them (D3, D4, D7).
11. **L24 is false: an `aastore` can throw `ArrayStoreException`.** "An `aastore` cannot throw `ArrayStoreException` here: the array is of a type `[[t…` that no
    other array object has, and the value is of its element type or `null`." The verifier lets any reference into an array of references, and the analysis types a
    slot by flow, so `Object[] o = m; o[0] = r;` (m `int[][]`, r `long[]`: valid Java, **javac**) is `aload m; astore o; aload o; iconst_0; aload r; aastore`: the
    flow type of `o` is `[[I`, the value is `[J`, the JVM throws `ArrayStoreException`. Both lifters write `store elem(o,0) := load r` of type `[J` into a
    place of type `[I`: the document breaks V-STORE-1 (the tool then fails, never refuses). Minimal source:
    `static void upcast2(int[][] m, long[] r) { Object[] o = m; o[0] = r; }`. *Fix to choose:* refuse an `aastore` whose value is not of the element type
    (`UNSUPPORTED_INSN:aastore`), or add `ArrayStoreException` to the outcomes. (Assembler: `Lift2Cases.asmHoles`, same.)
12. **L12's frame check is too strict for valid Java.** "an array against a frame class other than `java/lang/Object`, `java/lang/Cloneable` and
    `java/io/Serializable`" must not differ. `static int up(int[][] m, boolean c) { Object[] o = m; if (c) o[0] = null; return o.length; }`: the frame at the join
    says `[Ljava/lang/Object;` for `o`, the analysis `[[I`. By the text that is a failure of the tool ("the StackMapTable says local 2 is other … and the
    analysis says [[I"), not a refusal and not a lift. `[[I` is assignable to `[Ljava/lang/Object;` (JVMS 4.10.1.2): the rule should also accept a frame array
    of classes above a primitive array of arrays. (Both lifters share `RefAnalysis.crossCheck`.)
13. **13.1 is stale.** "`branch c T F` … `c` is a `cmp`": since M3 it is a `cmp` or a `nullcmp` (13.5 already says so).
14. **7.1, last paragraph is stale.** "`Lifter.liftBlocks` applies 7.1 to the verdict of steps 1 and 2 and the stack-entry row": `S0` is "the methods for which
    steps 1 to 3 gave no reason", and M3 has four more type rows (`aload`, `aaload`/`aastore`, `astore`, the flush).
15. **L3, "it stores for three reasons and no other"** is stale after L15 (the flush is a fourth, and L15's own policy says "the three reasons of L3, L13 and
    this flush").
16. **L3, a `dup2`-like instruction that copies two entries of more than 256 nodes.** The order of the two stores is not said. *Chose:* bottom to top (as L3
    says for its own stores). Author agrees (`Lift2Cases.asmBig`: `dup2`, `dup2_x1`, `dup2_x2`, and with `long`s).
17. **L3, the node count of an `alen`.** "a `const` or a `load` counts 1, every other node 1 plus its operands": `alen` has no expression operand, only a place.
    *Chose:* 1. *Other:* 2. `y = z = <balanced tree over a.length, 128 leaves>` is 255 nodes by mine (no temporary), 383 by the other. Author agrees
    (`Lift2Deep`: `dupAlen7`, and the edges 255, 256, 257, 259 with `x` leaves).
18. **L7: an `istore` into the slot of a `Z`/`B`/`S`/`C` parameter.** The parameter "is read only at entry and never assigned": the store assigns the copy
    (the pair `(slot, I)`), which L1 + L7 imply but nobody says. Author agrees.
19. **2.5, the order of creation inside one instruction** (a local needed by an `istore`/`iinc` that also needs L3 temporaries; a stack variable `s<i>` and the
    temporaries of the same flush). Vacuous: an entry that reads `x` is a `load` of `x` earlier in the walk, so `x` is already named; `s<i>` and `t<k>` never
    have equal bases. No output depends on it.
20. **L15, "a type that is not an array" for a successor's frame** means "not a primitive array" (a frame `[Ljava/lang/String;` is "another reference").
    Chose that; the block with that frame is refused at its entry by the first type row anyway.

## (ii) Differences from the author's lifter (every one)

Classes: (a) my bug (fixed, none left), (b) a bug of `BlockLifter`/`Proto`, (c) the text allows both. After the fixes, **the only differences are these seven**.
Everything else (see (iii)) is byte for byte equal.

| # | Class | What | Minimal source | Text |
|---|---|---|---|---|
| D1 | b | **No link check at all** (L19 Linking (a)-(c)): a private method of another class (a *nestmate* is the javac case), an inaccessible class or method of another package, a `private`/`protected`/package method across packages, an `InterfaceMethodref` for a class (or a `Methodref` for an interface) are all lifted as `call`. The text: no model, so the caller is refused with `UNKNOWN_EXTERNAL`. | javac, classes `p.A,p.A$N`: `private static class N { private static int f(int x) { return x + 1; } }  static int g(int a) { return N.f(a); }`. Author: `g` lifted; mine and the text: `UNKNOWN_EXTERNAL:p.A$N#f(I)I` at 1. Assembled (`Lift2Cases.asmLinking`, 11 callers, and `itfCall` of `asmCalls`): `p.B#priv`, `p.E#priv`, `q.C#pkg/prot/priv`, all of the non-public `q.D`, `invokestatic p/B.pub` with `itf` true, `p/I.pub` with `itf` false. | L19 Linking |
| D2 | b | A callee named `<init>` or `<clinit>`: no step-1 reason, and `UNKNOWN_EXTERNAL:p.A#<init>(I)I` (the author's `Call.idFits` is true). The text: `UNSUPPORTED_INSN:invokestatic` and **no** `UNKNOWN_EXTERNAL` ("whose callee is not named `<init>` or `<clinit>`", step 4 row and 7.1). | assembled (HotSpot refuses such a class, so no real class has it): `iload 0; invokestatic p/A.<init>(I)I; ireturn`; `Lift2Scan` `call_7`, `call_8`. | L19 "What is refused", section 7 rows |
| D3 | b | A callee that returns `byte`, `short` or `char`, its result used: `LiftFailure: type mismatch at 5: wanted I have F` (the entry type of `B/S/C` is `F`). The text: the caller is refused with `UNKNOWN_EXTERNAL` (and the structurer is asked about the form). | javac: `static short sh(int a) { return (short) a; }  static int useSh(int a) { return sh(a) + 1; }` | L19 first bullet and "What is refused" |
| D4 | b, c | `astore` of the class-typed result of a call that has no model: `LiftFailure: type mismatch at 4: wanted a reference, have Ljava/lang/String;`. L22 has no rule for it (item 10); the text still says the caller is refused with `UNKNOWN_EXTERNAL`. | javac: `static String str(int a) { return "x"; }  static int callStr2(int a) { String s = str(a); return a; }` | L19, L22 |
| D5 | b | **LoadBeforeStore**, which 2.5 names: a load before the lowest-offset store of its pair: `LiftFailure: load of slot 1 as I that nothing gave`. Mine names the local at the load (`x_1`/`x` in the order of the walk, `Lift2Cases.asmNames`). | assembled, verifiable: `goto init; body: iload 1; ireturn; init: iconst_1; istore 1; goto body` | 2.5 |
| D6 | b, c | The flush row (item 9): the author reports **the first** block only, and only when no other type row fired (it finds it while translating). Mine lists every block. 51 of 180,000 fuzz methods differ for this reason alone; with `LIFT2_COMPAT_FLUSH=1` the 10,000 fuzz documents are equal. | assembled, `Lift2Cases.asmFlush`: `two` (two blocks, each ending with a null whose successors give `[J` and `[I`): author one `ifeq`, mine two; `onePlusAaload` (a leading `aconst_null; iconst_0; aaload; pop`): author `aaload` only, mine `aaload` and `ifeq` | L15 Exit, section 7 table, "lists **every** reason" |
| D7 | b | A `double` result of a call that has no model is one word in the author's stack: `dup2`, `pop2` that is not next to the call (a `nop` between), `dup_x2`, a second `pop2`: `LiftFailure: stack underflow` / `long straddles`. The text: "a `long` or a `double` is one entry, of two words". javac cannot write it (every double instruction is refused); assembler or Kotlin can. | assembled: `iload 0; invokestatic dd(I)D; dup2; pop2; pop2` (`Lift2Cases.asmDoubles`) | L19 |

Not differences, checked equal (author and mine agree, and the text is clear): the 7 `m3-` examples, the M1 and M2 examples of section 11, entry stacks and
flush (L15) in 10,000 random control-flow graphs, null entries in every consumer of the table of L22, `dup`..`swap` in all forms with `int`, `long`,
arrays and nulls, the 256-node copy bound, depth 64 in every position of `Lift2Deep` (about 60 methods, L13), `nop` (L21) between a call and its `pop`, the pop/pop2 skip, the reasons of the scan
for every opcode and for 21 callee shapes, the type rows, `IRREDUCIBLE_CFG` (381 and 1,208 methods), the closure with recursion and cycles, `-g`/`-g:none`/`-g:lines`,
javac, ECJ, kotlinc.

## (iii) Final numbers (the final build; "documents" = pairs of `Json.write` texts compared byte for byte, then each of mine validated and run against the JVM)

| Run | Programs | Methods compared | Differences | Mine invalid | Harness runs, mismatches vs the JVM |
|---|---|---|---|---|---|
| the 7 `m3-` examples (6 javac, 1 kotlinc), against the printed text | 7 | about 40 | **0** (7 of 7 byte for byte) | 0 | 5,669 runs, 0 |
| M1 and M2 examples of section 11 (javac) | 17 | 50 | 0 (16 equal the printed text; `refused` differs from the printed M1 text in both lifters) | 0 | |
| GenArr, javac, seeds 10000 to 11499, 6 methods | 1,500 | 9,000 (8,957 lifted) | 0 | 0 | 864,902, 0 |
| GenArr, ECJ 3.46.100, seeds 20000 to 20499 | 500 | 3,000 (2,982 lifted) | 0 | 0 | 284,953, 0 |
| earlier build: GenArr javac 1000 to 2599 (1,600) and ECJ 5000 to 5499 (500) | 2,100 | 12,600 | 0 | 0 | 1,200,398, 0 |
| `Gen` (the M2 generator: int, long, calls, switches), 800 asked, 133 do not compile | 667 | 9,338 | 0 | 0 | 825,263 (M2 harness), 0 |
| `Lift2Cases java` (five source families, javac three ways, ECJ) | 32 (26 compared) | 605 | 0 (6 programs: the author fails, D3, D4) | 0 | 20,550, 0 |
| `Lift2Cases asm` | 20 (13 compared) | 136 | 18 methods = D1 x12, D2 x4, D6 x2 (7 classes: the author fails, D5 x3, D7 x4) | 2 (the two L24 holes, item 11, and a method whose name has a space) | |
| `Lift2Fuzz`, 10,000 classes (18 methods each, 15 helpers), `LIFT2_COMPAT_FLUSH` | 10,000 | 180,000 (104,938 lifted) | **0** | 0 | |
| the same without the flag | 10,000 | 180,000 | 51 methods, all D6 | 0 | |
| `Lift2Fuzz` with the harness (and Kotlin intrinsics) | 3,000 | 36,000 | 0 | 0 | 843,038, 0 |
| `Lift2Fuzz`, float / class results from calls without a model | 1,500 + 1,500 | 27,000 + 27,000 | 0 | 0 | |
| `Lift2Fuzz`, double results | 1,490 (783 compared) | 14,094 | 0 (the author fails on 707: D7) | 0 | |
| `Lift2Deep` (14 depths 1 to 130, 64 methods each) and `DeepCases`/`DeepArr` (37) | 51 | 1,029 | 0 | 0 | 41,957, 0 |
| `Lift2Scan`: one instruction per method, every opcode | 317 methods | 317 | 2 (D2) | | |
| kotlinc, 36 functions (arrays, `!!`, `?:`, `when`, loops) | 1 | 36 | 0 | 0 | 1,472, 0 |
| the hand-assembled `AsmArr` case (both variants) | 2 | 2 | 0 | 0 | 59, 0 |

About 31,700 documents and 500,000 methods were compared (15 of the 18 methods of a fuzz class are fixed helpers); **differences left: 0 unexplained, 7 classes explained (D1 to D7)**; no difference was a bug of
mine at the end (during the work: `aaload` of a non-null array threw in a `switch` default, a wrong `dup2_x1`/`dup2_x2` in my own test programs, and the first
version of the flush row listed blocks the author's did not: item 9/D6).

What the comparison could not test: (1) a reading that both lifters share and that no input separates (the items of (i) that say "author agrees");
(2) shapes no generator reaches (a `Kotlin` file larger than 36 functions, `jsr`/`ret`, methods over 32 KB); (3) the closure beyond one class (D1 shows what
a second class does).

Asides: ECJ 3.46.100 writes a class that HotSpot rejects (`VerifyError: Inconsistent stackmap frames`, found at seed 5466 of the earlier run):
`static void f(boolean[] p1) { p1[3] = !(p1[0] && ((1 / 32767) > (65536 >>> 127))); }` (javac's output verifies).
