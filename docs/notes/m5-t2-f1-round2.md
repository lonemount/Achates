# M5-T2-f1: round 1 F1's repair

Builder-trusted, 2026-10-20, lane L1 (cores 8,10, 2 CPU quota, 7 GiB). Review head `73450cf8`;
request for round 2 follows this repair. No gate on this lane, by the person's instruction.

## Spec and API inspected

- [JVMS 4.4.7](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.4.7):
  the Utf8 entry's length is a `u2`. An ASCII primitive-array name therefore fits 65,534 dimensions and its
  one-byte leaf. The 255-dimension JVM constraint is checked later than these type rows, as F1 shows.
- [JVMS 4.10.1.2](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.10.1.2)
  and [checkcast](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.checkcast):
  primitive-array components require identity; reference arrays are covariant; an array's object supertypes
  are Object, Cloneable and Serializable. L36's existing restriction on interface-typed source leaves remains.
- Pinned ASM **9.10.1**, `Type.java`, from `build/m5-t2-f1-inspect/asm-sources.jar` (the source jar inspected
  in the first build), and `javap -p -c` of the installed `asm-9.10.1.jar`: `getDimensions()` scans the initial
  brackets in a loop; `getElementType()` calls it once and returns `getTypeInternal` over the same buffer
  with an adjusted offset. It gives the **leaf**, not the immediate component, without copying the prefix.
  The [API documentation](https://asm.ow2.io/javadoc/org/objectweb/asm/Type.html) agrees; the source and
  bytecode, rather than the site's newer version, establish the pinned implementation's cost.
- Pinned ASM 9.10.1, `SimpleVerifier.java` in the already inspected `asm-analysis-sources.jar`:
  `newValue` reconstructs an array with `i < type.getDimensions()` in the bracket-writing loop. Each
  condition rescans the prefix. The first corrected J3 input exposed this remaining quadratic work
  (16.8 s on the default compiler at the bound, after the first comparison repair). The array override
  preserves its four narrow primitive exceptions and scalar leaf normalization, with the count read once
  and one result descriptor. It delegates non-arrays to ASM, and does not change an operand check.

## Repair and preservation of the answers

`TypeAnalysis.arrayAssignable` compares the two dimension counts. At equal depth, equal arrays keep the
interface-leaf check, primitive leaves must be identical, and different reference leaves keep Object's rule
or the existing class-path assignability question. At unequal depth a shallower source cannot supply the
target's remaining array dimensions; a deeper source can supply a target leaf only when it is one of the
three array supertypes. `interfaceElement` gets the leaf once. The slicing helper `elementOf` is gone.

`mergeTypes` keeps identity and null handling. For different arrays let d be the smaller dimension count.
If either leaf at depth d is primitive, their common reference-array prefix has d-1 dimensions; otherwise
it has d. Different reference leaves still merge to Object, without a class-hierarchy question. The null
sentinel keeps its previous rule even as a reference component. The resulting Object-array descriptor is
built once. This is the same recursive rule with the common prefix skipped arithmetically.

Each operation now takes linear work in the input descriptors, fixed call depth, and at most one result
descriptor's linear memory. No sequence of suffix copies or per-dimension stack frames remains. J2's audit
line is corrected in `m5-t2-f1.md`. J7's record census, limits and counters are unchanged.

## Regression checks

- `ArrayTypesTest`: joins at equal and unequal depths in both argument orders, primitive and reference
  leaves, Object/Cloneable, and null; casts of primitive/class arrays compared with `Class.isAssignableFrom`
  at both dimension orders; array-value normalization compared with pinned `SimpleVerifier` for every primitive leaf, class/null leaves, and a malformed cast descriptor. The existing `ExceptionLinkTest` retains the stricter interface-source cases.
- `AnalysisChildTest`: the reviewer's `Dims2f1` shape, reproduced in `AnalysisChild.dimensions` (version 49,
  entry `(I)I`, three casts and a local merge), at 6,000 dimensions. A fresh JVM per mode, **-Xmx32m** in all
  three, default compiler, C1 and `-Xint`; each must exit 0 and give exactly the same three
  `UNSUPPORTED_INSN:checkcast` reasons at offsets 7, 10 and 20. Any VM failure fails that child/test; no lift
  follows a VM error in the same JVM.

## J3 at the bound and validation

The measurement harness `m5-t2-f1/Stack.java` now uses F1's cast/merge shape at **65,534 dimensions** for its
`arrays` input, retaining J3's stack bisection, three modes, heap, warm-ups, and stopping precision. The
original 255-dimension parameter-merge measurement remains evidence for the IR array type's unchanged
255-level recursion; it is no longer claimed as the bound of an ASM array descriptor.

Commands from the worktree root, after installing the repaired CLI:

```sh
javac -nowarn -cp 'frontend/cli/build/install/achates/lib/*' -d build/m5-t2-f1-stack-r2 docs/notes/m5-t2-f1/Stack.java
java -cp 'build/m5-t2-f1-stack-r2:frontend/cli/build/install/achates/lib/*' achates.lift.Stack inputs arrays
java -cp 'build/m5-t2-f1-stack-r2:frontend/cli/build/install/achates/lib/*' achates.lift.Stack bisect /opt/java/openjdk/bin/java 'build/m5-t2-f1-stack-r2:frontend/cli/build/install/achates/lib/*' arrays
```

The bound input is 131,207 bytes of class file and gives the three checkcast refusals. The bisection's
`-Xint` row completes at 156 KiB and overflows at 140 KiB; default and C1 complete at the 128 KiB floor,
with the same refusal. All are under S/8. Total bisection wall 7.4 s, user + system 7.9 CPU s. The other
J3 inputs are not rerun. The earlier maximum, `ifs` under C1 (11,092 KiB), still stands.
Outputs: `m5-t2-f1/stack-arrays-round2-input.txt`, `m5-t2-f1/stack-arrays-round2.txt`.

The final `AnalysisChildTest` report gives 0.569 s for the new three-mode 32 MiB regression (2.333 s for
all three tests in the class). Before the `newValue` override, the new regression already gave the correct
refusal in every mode, but spent 18.146 s in the array reconstruction loop. The corrected J3 input is
0.2 s on S under the default compiler after the full repair.

The complete lift/structure module command, after the production repair:
`./gradlew :frontend:lift:test :frontend:structure:test :frontend:cli:installDist --console=plain`,
exit 0, wall 72 s. Lift: 611 ordinary tests and 25 gate tests; structure: 313 ordinary tests and one gate
test, all pass. The subsequent scalar/array normalization test against pinned `SimpleVerifier` is included
in the required root Gradle command below; no production change follows the module command.

The required foreground root command, once before the first commit:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, **exit 0**, wall **286.6 s**. No test failure or
known native-trace stop. The final lift ordinary suite has **612 tests**, including the new normalization
check, all pass; the 25 lift gate tests and structure's 313 ordinary + one gate tests above remain green.
Log: `build/m5-t2-f1-round2-root-gradle.log` (quiet, empty on success); shell timing in the adjacent `.time`
file. The shell timing's CPU is only the Gradle launcher, not its pre-existing daemon, so no suite CPU total
is inferred from it.

`ACHATES_NO_REBUILD=1 tests/fixtures/review/M5-T2-f1/run.sh`, alone on that install, **exit 0**:
**35 ok, 0 failed**, wall **11.1 s**, user + system **15.0 CPU s**. The exact round-1 output equals the unchanged
`expected/round1.txt` after the set's existing time normalization; F1's explicit refusal check is green.
Those are the two formerly red lines, with every other check green and no pin or comparison edited. The
6,000-dimension `-Xint` lift is 26 ms (default 7 ms, after its 255-dimension control). O1's ordered
`IDENTITY, STATIC_ARRAY_WRITE` pair is unchanged. Output: `m5-t2-f1/review-round2.txt`.

No review set, fixture, expected result, comparison, limit, meter, assumption vocabulary or CLI exit-code
mapping changed. No gate or deep on L1. The branch is ready for its gate on lane T, then round 2. The
request names this repair's commit; the previous rounds stay in the review file. The commit hook runs
`make t0` normally; its result is recorded with the round-2 request.

Before the repair commit, explicit foreground `make t0`: **PASS**, `total ok`, exit 0. W42.7/60 s
(limit 180), C60.7 CPU s, f1.42, judged42.5 of S120, Q2/1. All nine check rows ok; 1,910 golden IRs and
manifests equal, 9,870 Lean modules equal; the affected smoke differential 4,221 of 4,221 pass, 0 mismatches.
Log `build/m5-t2-f1-round2-t0.log`. No failure or limit stop to rerun.

Repair commit: **`49f8f4fd2`**, `Role: builder-trusted`. Its unmodified pre-commit hook's `make t0` passed:
`total ok`, exit 0, W22.1/60 s (limit 180), C32.1 CPU s, f1.43, judged22.5 of S120, Q2/1; all nine check rows ok.
Log `build/m5-t2-f1-round2-repair-commit.log`. The separate documentation commit requests round 2 in
`docs/reviews/M5-T2-f1.md`, first line `status: requested`, retains round 1, and changes no STATUS or build file
since the repair commit (no second root Gradle prewarm is required by the lane instruction).
