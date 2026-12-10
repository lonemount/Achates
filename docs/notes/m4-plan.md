# M4-plan: what the order of the pipeline tasks rests on (architect, 2026-10-05)

The evidence for decision "M4-plan", items 2 and 3. Read on branch `M4-plan` (`main` at `865f0ad8`, `Merge M3-S4`). Nothing here was run except `grep` over the committed goldens.

## 1. Which active parts M4's lifter changes

M3's lifter refuses every construct that M4 lifts: `new`, fields, `athrow`, `checkcast`, `if_acmp<cond>`, `this` and class types, the instance calls, and a static call whose descriptor has an array, a narrow type, `void` or a class type (L19). An active part refused for one of those today has a manifest golden that names it. When M4's lifter lifts the construct, that part's IR and manifest goldens change, and its evidence result, its header and, if it becomes accepted, its Lean golden may change too.

Command, in `tests/fixtures/expected/manifest/`:
```
grep -rlE '"detail":"(new|invokevirtual|invokespecial|invokeinterface|invokestatic|athrow|checkcast|if_acmpne|if_acmpeq|getfield|putfield|getstatic|putstatic)"|UNSUPPORTED_TYPE","detail":"L|UNKNOWN_EXTERNAL","detail":"[^"]*\)(V|\[|L|Z|B|S|C)|UNKNOWN_EXTERNAL","detail":"[^"]*\([^)]*[\[LBSCZ]' .
```

**51 (fixture, compiler) pairs: 31 of the test writer's, 20 in reviewers' sets.**

The test writer's (23 files):
- `java/spec/CallStatic` (javac, ecj) and `kotlin/spec/CallStatic` (kotlinc): the `callPick` part (a `boolean` argument, L19).
- `java/spec/Unsup{ClassLiteral,Lambda,MethodRef,StringConcat,TryCatch,TryFinally,TryResources}` (javac, ecj) and `kotlin/spec/Unsup{ClassLiteral,Lambda,MethodRef,StringConcat,TryCatch,TryFinally}` (kotlinc): a refusal beside the feature's own, at an instance call, a `new` or an `athrow`.
- `java/pitfall/PitNullFirst` (javac): `null == a` as `if_acmpne` (decision "M3-T1c-nullcmp").
- `kotlin/spec/ArrLength`, `kotlin/spec/ArrNested`: `checkcast` to an array type (decision "M3-S2", item 9).
- `kotlin/spec/KtIntrinsicsCheckNotNull`, `kotlin/tricky/{ArrEnhancedFor,ArrPrefixSum,KtForInArray}`: a call into the Kotlin standard library with an array or a class type in its descriptor.
- `kotlin/tricky/KtStep`: `kotlin.internal.ProgressionUtilKt#getProgressionLastElement` (decision "M2-plan2", item 3).

The reviewers' (16 files):
- `review/M1-S1/Mixed`, `review/M1-T1a/Refuse` (javac);
- `review/M2-T1a/Calls2` (javac), `review/M2-T1a/Refusals` (assembler);
- `review/M2-T1e/{AbsentRef,Closure,IrreducibleCaller,Shape}` (assembler), `review/M2-T1e/{RefArgument,RefJoin}` (javac);
- `review/M2-T2b/NopCallee` (assembler);
- `review/M3-T1a/{Calls,Refusals}` (javac, ecj), `review/M3-T1a/Intrinsics` (kotlinc; also the platform method of decision "M3-S4", item 6);
- `review/M3-T1c/Deferred` (javac, ecj), `review/M3-T1c/{Refusals,Shapes}` (assembler).

Not counted: a part whose method the closure reaches only through such a callee, and the reviewers' tools that re-derive M3's lifter (their sets go red with the change, whatever their goldens). The builder of M4-T2a lists the real set with `bin/achates fixtures golden` after the change.

## 2. What that means for the order

- **If a lifter task merges before the checker, the emitter and the harness can take what it lifts,** those 51 pairs move to an interim verdict first: a refusal by a consumer that does not know the new node yet, or an accepted method that `achates lean` cannot emit (the `Deferred` case of decision "M3-integ"). They move again when the consumer merges. Each move rewrites goldens, needs a test-writer step for the headers and a reviewer step for the sets, and a reviewer's confirmation.
- **If the consumers merge first**, no active document holds a node that they handle, so their merges change no active golden. The one exception is planned: if M4-T3a changes the manifest's form (`docs/ownership.md` line 227: "M4 makes both lists paths"), M4-T1d writes every manifest golden again once, with the verdicts unchanged.
- **Then the lifter merges last, once.** Its two tasks (objects, M4-T1c; calls, M4-T2a) reach `main` together, as M3-T1c did with M3-T4b, so that a part with both objects and instance calls changes once. The task that merges them carries:
  - the 51 pairs' new goldens, with their headers derived again from the M4 text by the test writer and the reviewers on that branch;
  - the goldens and evidence results of every M4 fixture its Done line activates.

## 3. The M3 pattern this follows, and what changes

- Decision "M3-integ" held an approved lifter off `main` and merged it with the emitter. That was decided after the fact, and its merge commit had to be made by a role that could write both plan and goldens.
- Decision "M3-T4b-done" made the activating task carry the goldens and evidence results of every fixture it activated, in one commit after one gate, confirmed by a second review round.
- **M4 plans both from the start.** M4-T1c commits no golden, so its branch never conflicts with `main`'s goldens (M4-T11b rewrites every Lean golden, and M4-T1d may rewrite every manifest). M4-T2a's first commit merges `main`, and its steps (builder, test writer, reviewer, builder) run before review round 1. The activation follows round 1 and comes before round 2.
