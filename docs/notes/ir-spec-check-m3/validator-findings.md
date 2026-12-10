# Validator findings: the text of `docs/ir-spec.md` (M3-T1a), implemented independently

Scratch kit, written from the text alone (sections 0 to 10b, with 11 for the 18 examples and 13.6/13.8 for one cross-check). Files, all in
`docs/notes/ir-spec-check-m3/src/achates/lift/`: `Validator.java` (sections 10, 10a, 10b; depends on `Json` only), `PatchCheck.java`
(standalone now; expects the first V-TYP-1 patch to be reported by V-SIG-1), `ValidatorCases.java` + `MoreCases.java` (358 cases: 349 documents,
namely the 18 examples, 79 other valid ones and 252 invalid ones, each invalid one with the exact rule set expected; the V-SYN-4 (b) case; 8
measures of JSON nesting), `ValidatorFuzz.java` (300 000 mutated
documents, no exception). Run, after `run.sh build`: `run.sh run ValidatorCases docs/ir-spec.md`, `run.sh run PatchCheck docs/ir-spec.md 10.`
(and `10a.`, add `-v` to list the extra rules a patch also breaks), `run.sh run ValidatorFuzz docs/ir-spec.md 100000`.

Results: the 18 examples validate; 82 of 82 patches of sections 10 and 10a are reported (44 + 38; the first V-TYP-1 patch by V-SIG-1, as
10b says); the claim of 3.5 that each M3 node is at most 66 JSON levels below its statement holds (measured, 8 shapes).

Items 1 to 12 change the verdict of some document (or which rule reports it): read these first.

## A. Ambiguities and contradictions that change a verdict

1. **The constant `null` of an array type: JSON `null` or the string `"null"`.** 3.2 table: "`value` (a string)" and "For an array type
   `value` is `null`: the null reference of that type"; V-CONST-1: "for an array type it is `null`"; the example in 3.2 is
   `{"k":"const","type":"[I","value":"null"}` (a string of four letters); 9.2: "There are no other numbers, no floating-point numbers, and
   no `null` anywhere." Chose the string `"null"` (V-SYN-2 if `value` is not a string, V-CONST-1 for any other string, `"0"` or `""` say).
   A reader could take JSON `null` (then 9.2 and the JSON type "a string" are wrong, and the kit's `Json` cannot even parse it) or accept
   both. Needs one sentence in 3.2 and one in 9.2.

2. **V-SYN-4 and the depth of a call.** V-SYN-4: "each argument of a `call` ... has depth at most 64"; 3.4: "a `call` node has depth 1 plus the
   largest depth of its `args`" and "In a valid document every statement has depth at most N = 64"; 3.5: "a call argument of depth 63 (the call
   itself is the 64th level)". An argument of depth 64 satisfies the row and breaks 3.4. Chose 3.4/3.5 (as the M2 kit did): an argument of
   depth 64 makes the call 65 deep, and the error goes at the call node (the `value` of the assign, or the statement); an argument of depth 65
   or more gets its own error at `…/args/i`. A reader of the row alone allows arguments of depth 64. Related: for a heap read the "member" of
   "at the pointer of that member" is `value` (the load, 1 + the index), not `value/place/index`; chose `value`.

3. **"The same JSON tree"** (V-DIV-1, V-IDX-1, V-NEW-1; "a `check.nonnull` whose `place` is `a`" in V-NN-1). Chose structural equality
   (members in any order, no white space), because 9 says "a reader accepts ... any order of members". The M2 kit compared the compact
   serialization, which differs only for hand-edited documents (member order). A valid case has the check's `index` written with its members in another
   order than the use's. State which in 10.

4. **Does a guard see through `outlined`?** V-DIV-1, V-NN-1, V-IDX-1, V-NEW-1: "an earlier statement *of the same array as s*". 3.5 lists what
   follows an `outlined` statement into the body ("`completes`, label scope, the assignments of V-USE-2 and the writes of V-DIV-1") and not
   the guards. Chose the literal reading: a `check.nonnull` before an `outlined` statement does not guard the outline's statements, but a
   write inside the outline body does count as a write by the `outlined` statement (as the rows say: "holds, at any depth, the outline of an
   `outlined` included"). 13.6 and 13.8 make this consistent for the structurer (a cut moves whole arrays). A reader could treat the outline
   body as part of the array that holds the `outlined` statement. Say so in 3.5.

5. **V-USE-1 and V-USE-2 are worded for `load` only.** V-USE-1: "A `load` names a declared parameter or local"; V-USE-2: "A `load` of a local
   that is not a parameter reads a local that is assigned on every path". Since M3 a local is also read by a place that is not in a `load`: the
   `array` of an `elem`, `alen`, `check.index`, the `place` of `check.nonnull` and of a `store`; and section 4, "Assigned", says these read
   locals of `A`. Applied V-USE-1 and V-USE-2 to all of them. The rows are not in the list of rows "amended in place" (10b), though V-USE-2 has
   M3 patches in 10b's second table.

6. **No rule types the `length` of `check.newsize`.** 3.3: "`length` (expr of type `I`)". V-CHK-1 covers only `divisor`; V-NEW-1 covers "every
   count" of `newarray`/`multianewarray` (those are not the check's `length`); V-ELEM-1 covers the `index` of `elem` and `check.index`. Reported
   V-CHK-1 for a `J` length in a `check.newsize` (a `newarray` with a `J` count then breaks V-CHK-1 and V-NEW-1). A reader could use V-NEW-1, or
   report nothing, which leaves an unused `check.newsize` of a `long` valid. Extend V-CHK-1 (and say "also the `length` of `check.newsize`").

7. **Nested `elem`: V-ELEM-1 and V-IDX-1 both fire.** V-IDX-1: "an earlier statement ... is a `check.index` whose `array` and `index` are the
   same JSON trees as the `elem`'s". A nested `elem(elem(m,i), j)` breaks V-ELEM-1, and no `check.index` can match its nested array without
   itself breaking V-ELEM-1 (its `array` must be a local), so V-IDX-1 also fires, always. Reported both. A reader could report V-ELEM-1 alone.
   (V-NN-1 does not fire: it is "on the local `a`".)

8. **A misplaced heap read or allocation gets V-HEAP-1 only.** V-NN-1, V-IDX-1, V-NEW-1 are stated for "the place of a `store`, or the place of
   the heap read that is the `value` of an `assign`" and "in the `value` of an `assign`". For a heap read inside an `iadd`, a `store` value, an
   index, etc., reported V-HEAP-1 and no guard rule (its `alen`s and divisions inside are still guarded). A literal "each `elem`" adds V-NN-1
   and V-IDX-1, a literal "each `newarray`" adds V-NEW-1. Matters for a test that demands the exact set. Also, the list in V-HEAP-1 ("a `store`
   or a `return`, an argument, a `cond`, a `selector`, an `index`, a `length` or an item of `lengths`") omits the `divisor` of `check.divisor`
   and the `arg` of a conversion/unop (covered by "never inside another expression"); treated all positions but the whole `value` of an
   `assign` as forbidden ("occur only as the whole `value`").

9. **A node without `k`, or with a `k` that is not a string.** V-KIND-1: "`k` of a node is a kind of its class"; V-SYN-2: "exactly the
   members ... with the JSON types given there" (`k` is a member of every node). Without a `k` the shape cannot be chosen, so reported V-KIND-1
   alone ("unknown"). A reader could report V-SYN-2, or both. Related: a *malformed* statement (V-SYN-2) is treated as able to complete
   normally unless its `k` is `break`/`continue`/`return` (so no V-BODY-1 cascade), and a non-integer `id` of a `loop` is V-SYN-2 without a
   V-LBL-1 (the text says nothing on cascades; 10 allows more than one rule per fault).

10. **Reserved types and reserved conditions are not `k` values.** 1: "`L<class>;` ... reserved (section 8)"; 8: "A document may not use them:
    V-KIND-1 reports the construct as reserved". A type is not a `k`. Reported V-TYP-1 for `Lp/A;`, `[Lp/A;`, `F`, `D`, `[F` (the row lists the
    valid types), as V-KIND-1 cannot apply. The reserved `cond` row in 8 ("a test of one reference against another") names no `k`, so a
    `{"k":"acmpeq"}` cond is "unknown", not "reserved" (rule id the same). Reserved `k` values (`field static new throw`) are reported as
    reserved wherever they stand (a `throw` where an expression stands too), not only in the class listed in 8.

11. **V-BOOL-1: "only as the value of the return" and "that parameter's copy statement".** (b) `toBool`... "occur only as the `value` of the
    `return`": chose the whole value (3.3: "it is a `toBool` ... node"); a reader could allow a `toByte` nested anywhere inside a return's value
    (it then breaks only V-TYPE-1, an `I` operand being a `B`). (a) "only in that parameter's copy statement": chose positional (the statement
    at the parameter's index in `body`, with the shape of (c)); a reader could take it as "any statement of that shape", so that a second
    `assign(u, ofByte(load b))` would be valid. Also (c): "an `assign` of a local of type `I` that is not a parameter": the local must be a declared
    `locals` entry; a copy into a parameter breaks (c) and (a).

12. **The replacement V-TYP-1 patch and the old one break more than one rule.** 0 and 10b: "`B` is a type now, so the document breaks V-SIG-1,
    not V-TYP-1". Measured on `add`: `"B"` gives V-SIG-1, V-BOOL-1 ((a) and (c): the load of `a` stays a load of a `B` parameter, and there is
    no copy) and V-TYPE-1 (`iadd` of a `B`); `"F"` gives V-TYP-1 and V-SIG-1 (the descriptor still says `I`); `"[I"` gives V-SIG-1 and V-TYPE-1.
    "Reported by the rule it names" holds (10: "A validator may report more than one rule"), but a test that wants the set {V-SIG-1} or {V-TYP-1}
    fails; say "also" in 10b.

## B. Gaps and wording that the validator had to fill

13. **V-CALL-1 and a `target` that is not a method id.** V-CALL-1: "A `call` has a `target` that is a method id (2.2)". The M2 kit reported V-ID-1
    (whose row is about the method's own `id`). Reported V-CALL-1 (and V-CALL-2: no lifted method of that id).

14. **`call` descriptors: section 8 and section 0 disagree with V-CALL-1 on `Z`.** 8: "a `call` to a method ... whose descriptor has another
    type than `I`, `J`, `Z`" and 0: "calls whose descriptor has another type than `I`, `J`, `Z` (L19)" read as "`Z` may stand anywhere"; 3.3 ("no
    parameter is `Z`, no return is `V`"), L19 and V-CALL-1 ("parameters are all of type `I` or `J`, return `I`, `J` or `Z`") allow `Z` only as a
    return. Implemented V-CALL-1. "A method that is not static" (8) cannot be checked at all: an id carries no static marker, and V-CALL-2 only
    asks for a lifted method of the document.

15. **V-SYN-2 now says "with the JSON types given there".** Implemented per member: string, boolean (`nullable`, `unsigned`: a string is V-SYN-2,
    `true` is V-FLAG-1), integer, array, object; the elements of `keys` are strings (a number is V-SYN-2, a non-canonical string is V-SWITCH-1; the
    M2 kit gave V-SWITCH-1 for both). `lengths` is "a non-empty array" in 3.2: for `[]` reported V-NEW-1 (its row says "as many dimensions as
    `lengths` has items (at least one)"), a reader could report V-SYN-2. `return.value` is optional, so a missing or extra `value` is V-RET-1, not
    V-SYN-2 (V-RET-1 says "exactly when").

16. **V-ID-1 and 2.2.** "Each part of `<class>` between dots ... is a string of Unicode scalar values that contains none of ...": an *empty*
    part (`p..A`, `.A`, `p.A.`) contains none of the characters; read as invalid (JVMS 4.2.1), as for an empty part between `/` of a class in the
    descriptor (`Lp//A;`, `Lp/;`). A reader could accept them. "The descriptor is well formed (JVMS §4.3.3)": checked the grammar, 255
    dimensions, class-name parts; not the limit of 255 parameter slots (a `long` counts 2) that 4.3.3 has and the text does not mention.
    A lone surrogate is "not a scalar value": rejected.

17. **V-ELEM-1, last sentence.** "An `elem` has the access type of the element type of its array (3.1)" is a definition: no member of the JSON
    records a type for an `elem`, so nothing can disagree with it; its effects show in V-ASG-1, V-STORE-1, V-TYPE-1. Nothing implemented for
    that sentence beyond deriving the type.

18. **V-RSN-1's "control character"** (detail): chose Unicode `Cc` (U+0000–U+001F, U+007F–U+009F); the C0 range and DEL alone would also fit.
    **Section 7's "`line` ... is absent when `at` is absent"**, and the `at` column of the table (absent for the type rows, the instruction for
    the others), have no rule id: only V-RSN-4 (three codes) constrains `at`. Not implemented.

19. **V-DOC-1 stops the validation** (as the M2 kit did); the text does not say whether other rules are reported when `schema` is wrong. The
    message names both strings (2.1 says the reader's message does).

20. **V-SYN-4 (b): the "empty pointer".** Printed as `(root)` (the kit's convention since M2): `V-SYN-4 - (root): …`. Section 10 says "the
    JSON pointer", which is the empty string for the root; a test matching the whole line would differ.

## C. Rules I could not implement, or implemented only in part

21. **Section 10b's patch lists.** Every cell of the "Violation" column of 10b is the placeholder `PATCHES-V-…`, and no example marked
    `example-m3` (`m3-…`) exists in section 11 (0 says the 18 examples are the test, and 10b says its patches apply to the `m3-…` examples).
    So none of the 10b rules could be run against a patch of the text; I tested them with my own 252 invalid documents. `PatchCheck` accepts
    both markers (`<!-- example: valid/` and a guessed `<!-- example-m3: valid/`): 10b does not give the marker's exact form.
22. **V-SYN-1 (bytes)**: not checkable on a parsed tree (a second member name, `4.0`, `-0`, a BOM): as in M2. V-SYN-4 (b) is checked on the tree
    (`Json.nesting` > 256); the reader's "reads no further" cannot be tested after the parse.
23. **9 (canonical bytes, layout, order of members)**: the writer's, as the task says; the order of `params`, `locals`, `cases`, `refused` is checked
    where a rule names it (V-SIG-1, V-LOC-1, V-SWITCH-1, V-RSN-2).
24. **Non-static callees** (item 14) and the **L-rules** (lifter policy: e.g. the `line` of a copy statement is absent, L7) are not validator
    rules, and the validator does not check them (a copy statement with a `line` is valid).

## D. Observations that needed no choice (for the record)

25. V-SIG-1 compares descriptors as strings (`[[I` against `[I`, `[J` against `[I`, `Z` against `B`, `V` against `I`); `V` as a parameter type
    gives V-TYP-1 and V-SIG-1, and the id `(V)V` is not well formed (V-ID-1).
26. 255 dimensions are valid (parameter, local, `const`); 256 give V-TYP-1/V-CONST-1 and, in an id, V-ID-1.
27. Depth: the rules of 3.4 are consistent with V-SYN-4 and with 3.5's 66 levels (measured: heap read with an index of depth 63, `store` with an index of
    depth 64, `multianewarray` with an item of depth 63, a call as a value with an argument of depth 63: all 66 below the statement).
28. 13.6/13.8 (a cut moves whole arrays) make "the same array" safe for the structurer's outlines: a guard and its use stay together.
29. V-NN-1 and V-IDX-1 are independent: a `store` after the array local is overwritten (`NN a; CI a i; a := b; store a[i]`) fails both (both
    reported, a case checks it); a `store` between a check and its use does not stale the check (a valid case: `a[i] += x` as `t := a[i];
    a[i] := t + x` after one `check.index`).
