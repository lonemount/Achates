# Findings from implementing the meaning of docs/ir-spec.md (M3-T1a text), from the text alone

What was built: `Interp.java` (sections 1, 3, 4, 5 as an interpreter, with a heap) and `Harness.java` (interpreter against the JVM on
edge inputs, aliasing included), tested by `HarnessCases.java` (hand-written IR plus Java and ASM classes, about 90 methods, planted
errors that the harness must see) and `InterpCases.java` (the narrowing tables against Java's casts, every guard and check, limits,
and the 17 documents of section 11 that have a Java source: 45 lifted methods of M1 and M2, all equal to the JVM). Build with
`run.sh`'s classpath into `OUT=/tmp/m3-interp-agent`; run `achates.lift.HarnessCases [limit]` and `achates.lift.InterpCases [spec]`
(both from the repository root, with the ASM jars on the classpath for the ASM-made class).

Checked against the pinned JVM (21.0.12.1) and found as the text says (in the default mode; the first group also in `-Xint`, in C1
and in C2 with `-Xcomp`): `ireturn` narrowing to `Z`, `B`, `S`, `C` (`tbool`, `tbyte`, `tshort`, `tchar`, every edge `int`); `bastore`
into a `boolean[]` stores `v & 1`; `bastore`, `sastore`, `castore` store the low 8 or 16 bits; reads sign- or zero-extend. Default
mode only: the order of `NullPointerException` and `ArrayIndexOutOfBoundsException` for two arrays (`a[0] = b[0]` with `a` null and
`b` empty gives the index exception); `NegativeArraySizeException` for `new int[0][-1]`, `new int[3][-1]`, `new int[0][0][-5]`; every
inner array distinct; two parameters that are one object, a parameter that is a row of another, a row stored into another matrix.
No contradiction between the numeric meaning and the JVM was found. What follows is about the text.

## Where the text is wrong, stale or contradicts itself

1. **A9 does not exist.** Section 4, Outcome: "the model does neither: assumptions A8 and A9". Section 12 lists A1 to A8 and no
   A9 (grep finds A9 only in that sentence). A8 is about stack depth. Nothing says what the model assumes about allocation.

2. **Lengths that no JVM can make.** Section 1: "a fixed length from 0 to 2³¹ − 1"; 3.2: `newarray` "defined only when `length` is
   not negative". On the pinned JVM `new int[Integer.MAX_VALUE]` and `new int[Integer.MAX_VALUE - 1]` throw `OutOfMemoryError`
   ("Requested array size exceeds VM limit") on every heap, and shorter huge arrays throw it when the heap is small. So for these
   defined lengths the model and the JVM always differ, and the text calls the case neither a refusal nor an assumption. A9 (item
   1) should say that the model assumes success for every length 0 … 2³¹ − 1 (or the text should cap the length), and that a
   differential run skips a JVM `OutOfMemoryError`. Chosen: the interpreter diverges on an allocation above a budget
   (`Interp.maxAlloc`, elements of one top-level run), and the harness skips a JVM `OutOfMemoryError` and a model that diverges.
   A different reader would let the interpreter allocate (or throw `OutOfMemoryError`, a class that section 4's outcome list
   does not have).

3. **`NegativeArraySizeException` against `OutOfMemoryError` in `multianewarray`.** L26 and section 5, rule 1: "`new int[n][m]` with
   a negative `m` throws `NegativeArraySizeException` whether or not `n` is 0". Observed on the pinned JVM: with `n = 0` every later
   count is checked first; with `n > 0` the outer array is allocated first and the negative inner count is found when the first
   inner array is made, so `new int[Integer.MAX_VALUE][-1]` throws `OutOfMemoryError` ("exceeds VM limit"), not
   `NegativeArraySizeException`. The IR (all counts checked, then allocate) is right for every case that has memory. Belongs in A9
   (item 1): a resource error can come first. Seen in the harness as 8 skipped JVM runs of `mk2`.

4. **A1 says `boolean` only, and four types need it.** Section 12, A1: "`boolean` arguments are 0 or 1". But 2.3 ("a value of that
   type (A1)"), section 4 State ("Every argument of type `Z`, `B`, `S` or `C` is a value of its type (assumption A1)"), L7 and
   Faithful use A1 for `byte`, `short` and `char` too, and for those the gap is the same: the verifier takes `byte`, `short`, `char`
   and `boolean` as `int`, so `sipush 300; invokestatic f(B)` verifies and `f` sees 300 (the JVMS narrows no argument). Observed on the pinned JVM in `-Xint`, C1 and C2: a caller made with ASM that passes 300 to `f(B)`, 70000 to `f(S)`, -1 to `f(C)` and 2 to `f(Z)` gets `f` reading exactly those values.
   `ofByte`, `ofShort`, `ofChar` are "the value, … preserved" only for in-range arguments. A1 should name the three ranges. The
   harness passes in-range values only.

5. **A3 is stale.** Section 12, A3: "No void, no narrow types. The M1 lifter refuses `V`, `B`, `S`, `C` at the boundary … both come
   with M3." Section 0 and section 1 now define them; the item reads as a current assumption.

6. **What "the heap at the end of the run" is.** Section 4, Outcome: "the elements, one by one and rows included, of every array
   object that is reachable from the arguments or from the returned reference. A returned array is observed as that content, and
   not as an identity." Two things are not decided. (a) *Reachable when*: from the argument references, in the heap at the end (a
   row that `m[0] = new int[3]` put there is reachable only at the end), or in the heap at entry (then that new row is not
   observed). Chosen: the argument references, the final heap. (b) *Sharing*: whether two rows that are one object at the end are
   observed as such. Section 4 State says identity "is observable only through such writes", and the Lean model "is the same
   function only when no two references … name one object that it writes", so a copy of a row where the JVM shares it gives the
   same contents but not the same later behaviour of a caller. Chosen: `Harness` compares contents (the text) and, with
   `Harness.strictAlias` (default on), also which reachable arrays of the arguments are one object (`@k` marks in the dump); the
   returned array is compared as a tree, as the text says. `HarnessCases` has `share` (Java stores a row, the IR stores a copy
   made by a loop): equal contents, caught only by the alias comparison. A literal reader compares contents only and accepts the
   copy. Say which.

7. **Which heaps are legal inputs.** Section 4 State: "Two parameters, or a parameter and a row of another, may refer to one object."
   Faithful says "any heap that holds them". The two shapes named are not all: one row twice in one array, a row of two
   different parameters that is one object, a row of a row. The harness generates all of them (and `null` rows). A different reader
   might test only the two named shapes. Suggest "any two references of the heap may name one object".

8. **`value` of the constant `null`.** 3.2: "For an array type `value` is `null`"; V-CONST-1: "for an array type it is `null`". Section 9,
   rule 2: "no `null` anywhere"; the example is `"value":"null"` (a string) and the member table says `value` "(a string)". Chosen:
   the string `"null"`; the interpreter also accepts a JSON `null` (the kit's `Json.o` drops null members, so a map built in Java
   has no `value` at all, which is accepted). A reader who takes the first two sentences literally writes a JSON `null`, which
   section 9 forbids.

9. **`check.nonnull`, `alen` and `check.index` take "a place", the validator wants a local.** 3.3 and 3.2: `check.nonnull` has "`place` (a
   place of an array type)", `alen` has "`array` (a place of an array type)"; V-ELEM-1 and 3.1: "In M3 the `array` of an `elem` is a
   `local`", "of a `check.nonnull` (its `place`) is a `local` place". `Interp` evaluates any place (a nested `elem` is a heap read
   with the same guards), so a document that breaks V-ELEM-1 still runs; a reader of 3.2 and 3.3 alone could believe a row place
   is allowed there (and save the temporary of L23). Say "a `local` place" in 3.2 and 3.3 or mark it as the subset's rule.

10. **Partial statements are not in the list of partial nodes.** Section 4, Expressions: "The only partial nodes are `idiv irem ldiv lrem`,
    `alen`, the heap read, `newarray` and `multianewarray`". `store` and `check.index` are also "defined only when" (3.3), but
    they are statements. What the interpreter does at an undefined statement is not said either: chosen `AssertionError` for all
    (the same as for an unguarded division in the M2 kit), including `check.index` of a `null` array (a JVM-minded reader would
    throw `NullPointerException` there, which the valid documents never meet, V-NN-1).

11. **`newarray` and the one-count `multianewarray`.** 3.2 and V-NEW-1 allow `multianewarray` with "at least one" count, so `multianewarray`
    of `[I` with one count is valid and means what `newarray` of `[I` means; L26 never writes it (javac does not either). Two
    spellings of one meaning in the document; the emitter must take both, or the validator should refuse one. (`Interp` runs both.)

12. **A reference that holds `null` and a local that holds nothing.** Section 4: "the locals hold nothing" at entry, and `const` of an
    array type gives `null`. An implementation that stores `null` for both cannot check V-USE-2 dynamically. The text is right; one sentence ("`null` is a value, holding nothing is not") would save the trap.
    `Interp` keeps the key with a null value.

13. **`call` and the restrictions of V-CALL-1.** 3.3, call bullet: "no parameter is `Z`, no return is `V`". V-CALL-1: all parameters `I` or
    `J`, return `I`, `J` or `Z`. The first sentence omits `B`, `S`, `C` and arrays (which V-CALL-1 and L19 refuse) and `V` is not the
    only return that is refused (`B`, `S`, `C`, arrays too). Consistent, but the 3.3 sentence reads as the whole rule. `Interp`
    follows V-CALL-1 (a reference, `byte`, … argument or result is an `AssertionError`).

14. **A void callee cannot be called.** Follows from items 13 and L19: a `static void f(int[] a)` is lifted (it has a record) and
    no caller of it can be (`UNKNOWN_EXTERNAL`). Not a defect, but a method whose only job is a heap write can never be a
    callee of M3, so the call rule and the heap model do not meet until M4. Worth a sentence in 4, Calls (which says the
    callee "has no effect that a caller can see in M2 and M3": true because it can get no reference).

## Where the text does not decide, and what was chosen (differences that matter to a second implementation)

15. **Result and argument values.** Section 4 says "returns v", "returns" and an array "as its content" without a representation.
    Chosen for `Interp.invoke`: `Z` Boolean, `B` Byte, `S` Short, `C` Character, `I` Integer, `J` Long (inside a body all five
    narrow ones are Integer, as section 1 says), `null` or an `Interp.Arr` for an array type, `Interp.VOID` for `V`. A different
    reader might return `0`/`1` for a `Z`.

16. **Divergence is a budget.** "A run diverges when a loop or a chain of calls does not end" cannot be run; `Interp` has a step limit
    (`maxSteps`), a depth limit (`maxDepth`) and the allocation budget of item 2, all `Interp.Diverges`; the harness skips such
    runs and does not run the JVM for them (a JVM that loops would hang the harness). A run that terminates after more steps than
    the budget is indistinguishable from a divergence. A8 says a stack overflow "is a case to investigate, never as agreement";
    the harness skips it (as it was asked), counted apart (`skippedJvm`).

17. **Element and value types are checked at run time too.** V-STORE-1, V-ASG-1 and V-RET-1 are static rules; `Interp` also checks the
    runtime value of every `assign`, `store`, `return`, argument and call (an `AssertionError` for a `Long` in `[I`, an `Integer`
    in a `Z` method, a `[J` stored into a `[[I`). This is a second reading of the same rules, and found no disagreement with the
    documents of section 11.

18. **Rows made by an allocation.** 3.2: "each a different object, and so on down; the elements of the last dimension are 0". For
    lengths `[2, 0, 7]` the rows of the second dimension are made (empty) and nothing below them is, and the 7 is checked but
    unused; the text says it only through "each element … of length `lengths[1]`". `new int[n][]` (rows `null`) is refused
    (`NULL_ELEMENTS`) although `null` rows are legal inputs and `store` of a `const null` is legal: a coverage choice, not a
    semantic one.

## About the text of the examples and the tables

19. **No `m3-` example exists yet.** The marker `example-m3` appears only in 10b's introduction; section 11 has the 18 examples of M1
    and M2, and every cell of the "Violation" column of 10b is a placeholder (`PATCHES-V-ELEM-1`, …). `InterpCases.specExamples`
    picks `<!-- source: NAME -->` / `<!-- example-m3: valid/NAME -->` pairs when they appear (and the M1 and M2 pairs now), so
    the examples of M3 will be run against the JVM as they are written; their Java blocks need `package` and a class.

## Notes on the kit (not the spec)

20. The M2 `Interp` counted `steps` across calls of `invoke` and never reset it, so after `maxSteps` in all every run diverged (and
    `Proto.compare` counted them as skipped). Now `steps` and `allocated` restart at each top-level `invoke` (depth 0); the M2 examples
    give the same results as before for runs under the limit. `Proto.compare` cannot run M3 signatures (it passes `Integer`,
    `Long`, `Boolean` only); use `Harness.compare`.
21. `Harness` needs the JVM's `byte[]`, `int[][]`, … as the type of an argument, so the document is compared with a class whose
    methods are `static` with such descriptors. Narrowing cases that Java source cannot say (a `bastore` of an int that no `i2b`
    narrowed, an `ireturn` of an int in a `byte` method) are made with ASM in `HarnessCases.asmClass`.
