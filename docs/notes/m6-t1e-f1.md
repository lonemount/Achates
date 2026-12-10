# M6-T1e: section 6.1's reject examples (F1)

2026-10-20, builder-trusted, lane L2, effective cpuset `9,11`, quota
`200000 100000`. This repairs only the index in `docs/ownership.md` section
6.1, following F1 in `docs/reviews/M6-T1e.md`, "Step before round 1"
(`096d9b8b`, `d08a8233`). The compatibility ports in `33906aaf2` and
`c12d4ad6e` stay as committed.

## Reading the examples from the rules

Read ownership sections 4, 5.0 and 5.1 and the source of both language twins
of `OwnMaybeNullUse`, `OwnCalleeRejected`, `OwnMaybeNullEscape` and
`OwnCalleeRow`. No verdict is derived from the tool's output.

- `OwnMaybeNullUse.may` has a `check.nonnull` before its array access;
  `testedFirst` tests the maybe-null local. Section 4 admits both tests and
  refines the copy group before the access. They are accepted.
- `OwnCalleeRejected.f` has that same tested local. With its own judgement
  accepted, `g` and `h` have the callable models required by section 5.1.
  All three are accepted, so none is a reject witness.
- Java's `OwnMaybeNullEscape.passMaybe` passes `M(P(0))` to an unflagged
  reference parameter without a preceding refinement. Sections 5.0 and
  5.1 rule 1 give `NULL_ELEMENTS`. Kotlin's `storeMaybe` stores a maybe-null
  fresh array into an array row; section 5.0 never admits a nullable row,
  so it also gives `NULL_ELEMENTS`. These exact selectors replace the
  `nonnull-params` reject citations; their accepted neighbours are excluded.
- `OwnCalleeRow.clear` stores null into an array row, which remains
  `NULL_ELEMENTS`. Its `wrap` and `wrapTwice` therefore lack a callable
  callee model, giving `UNKNOWN_EXTERNAL` through the closure. Those exact
  selectors replace the `callee-models` reject citations in both languages.

Section 6.1's prose now uses `OwnCalleeRow` to explain the separate covers
tokens and explicitly records the original examples' accepted verdicts.
No other spec section, fixture, golden, catalog entry, patch or review pin
changes. The reviewer still owns the set updates, including the check and
plant naming `OwnCalleeRejected` in `review/M4-T3b` and the compatibility
sets recorded in `m6-t1e-compat.md`.

## Validation and handoff

`./gradlew -q :frontend:ir:test :frontend:own:test :frontend:emit:test` passed,
exit 0, W10.609 s. The reports contain 730 tests, zero failures, errors or
skips: IR 168, ownership 435, emitter 123 and four emitter gate-tagged tests.
Output: `build/m6-t1e-f1-modules.log`.

After the final STATUS edit,
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed in the
foreground, exit 0, W0.775 s. Output: `build/m6-t1e-f1-root.log`. No
native-trace stop occurred.

`make t0` passed, exit 0, every row ok: W8.5/60 s, limit 180 s, C9.7,
f1.06, judged9.1/120 CPU s, Q2/1. Lint: 1,254 valid files, zero errors;
no fixture or differential result affected by this documentation repair.
Full table: `build/m6-t1e-f1-t0.log`. A scope check confirmed every byte
outside ownership section 6.1 unchanged and no mutation patch changed.

The commit's ordinary T0 hook remains mandatory. No gate or affected deep
on this lane. The parent task remains in progress for the reviewer's set
updates and later acceptance.
