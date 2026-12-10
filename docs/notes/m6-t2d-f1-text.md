# M6-T2d-f1 — section 7.2 after the builder step

Builder-trusted, 2026-10-23, lane L2 (cores 9,11). Starting HEAD
`08ddde9b1`; the tree was clean. The builder's implementation `07025a4be`
and handoff `08ddde9b1` are committed.

The authority is `plan/M6-tasks.md`, "M6-T2d-f1", and `docs/ir-spec.md`
2.6.1 (KS4), L29, L35 and 7.2. Read the committed implementation without
changing it:

- `LibraryRoots.constructors` calls `LibraryExceptions.modeled` on
  `ClassPath.ofClasses` built from the jar's bytes with every class marked
  as a platform class. Each modeled class contributes its declared L35
  constructors. The function is called, with no second predicate here.
- `ModelRoots.reach(JdkImage)` combines those constructors with the exact
  K and L29 lists.
- `KotlinReach.render` calls `callerObjects` before adding each root. An
  open argument's slot may only be loaded directly before a null test;
  a write or another use stops the render. A constructor receiver is exempt.

Only the two transitional sentences in 7.2 change. They now say that the
listing reads the sentence through the lifter's function on the pinned
jar alone and enforces the stop, and that K and L29 stay exact lists.
Every other byte of `docs/ir-spec.md` is retained. The listing and pin
are unchanged.

This is the text step before the reviewer step. The existing request in
`docs/reviews/M6-T2d-f1.md` stays requested. As the builder's handoff records,
`review/M6-T2d` needs its API and class-path update before the lane-T gate;
no gate or whole-task Done line on L2.

Validation, in the foreground:

- `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, once:
  exit 0, W102.055 s. No `MutationNativeTraceTest` stop.
- `make t0`: exit 0, `total ok`, W9.4 s, wall limit 180 s; C11.1,
  f1.00, judged11.1 CPU s against share120, Q2/1. Every step ok.
- A byte comparison against starting HEAD confirms the whole ir-spec
  equals its original bytes with exactly the two-sentence replacement.
  `git diff --check` passes; no code, test, fixture, listing or pin changed.

Logs are local at `build/m6-t2d-f1-text/{root,t0}.log`. The ordinary
commit hook also runs `make t0` and decides whether the commit proceeds.
