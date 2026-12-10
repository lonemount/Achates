# M4-T2a — resolved merge awaiting its commit

Builder-trusted, 2026-10-07. HEAD is `683ddff7`; main and MERGE_HEAD
are `01a7e8bafd7547afbdb7b84df547acd348d9e166`.

## Observed state and stop

The session began with the reviewer-resolved main merge staged, not
committed. `git ls-files -u` and the unmerged-path diff are empty.
`tests/fixtures/review/M4-T1a/README.md` retains both the structurer
and emitter notes. No reviewer file was edited in this session.

The unchanged role check reports:

```
pre-commit (builder-trusted): path not allowed tests/fixtures/review/M4-T1a/README.md
Unstage those files (git restore --staged <file>); agents/paths.toml says which role owns them.
```

The pre-commit hook runs that same check first. The resolved merge is
preserved, rather than unstaging or aborting it. The reviewer must
complete its merge commit. The STATUS and review-request updates are
reviewer-allowed paths; this new builder note should be committed by
builder-trusted after that merge. No role identity, hook, governance,
fixture, pin, default, comparison or budget was changed.

## Format sources inspected for the next implementation

`docs/value-format.md` section 7 spells exception names as ASCII
`[A-Za-z_$][A-Za-z0-9_$]*` segments separated by single dots.
`lean/AchatesExec/Bridge/Json.lean`, `Bridge.isClassName`, implements
exactly that spelling: each segment is nonempty, its first character
is an ASCII letter, underscore or dollar, and its remaining characters
may also be ASCII digits. Thus excluding non-ASCII alone would miss
IR-writable names such as `p.1E` and `p.E-Name`.

`docs/ir-spec.md` 2.6 currently admits modeled application exceptions
with broader IR-writable names. M4-T2a step 1.2 and M4-S2 item 13 require
restricting the modeled exception's own name to the value format; L35
then refuses its `new` as `UNSUPPORTED_TYPE:L<class>;`. Object-class
names continue to follow the IR grammar. The next implementation must
test both refused spellings and accepted ASCII names, including nested
names and dollar/underscore segments. This inspection changes no spec
or product in the pending merge.

## Validation on the resolved merged tree

Foreground task acceptance:
`./gradlew :frontend:lift:test :frontend:structure:test --console=plain`
passes in 1m42s, 27 tasks (2 executed, 25 up-to-date). XML results:
433 lift tests / 37 suites and 305 structure tests / 17 suites, no
failures, errors or skipped tests. Log (ignored):
`build/m4-t2a-resolved-merge-acceptance.log`.

Foreground `make t0` passes in 48.3/60s. It compares 992 IR documents,
992 manifests and 4,960 Lean modules equal to their existing goldens;
smoke differential: 8,169/8,169 methods, 413,049 rows, zero mismatches,
not modeled or errors, 8,083 memoized. Log (ignored):
`build/m4-t2a-resolved-merge-t0.log`.

```
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.5        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.9     57.1      0.3
achates fixtures lint                        ok                  1.4     56.1      0.9
achates fixtures build (--affected)          ok                  3.7     54.6      2.6
achates fixtures list                        ok                  1.6     50.8      1.2
golden IR and Lean of the fixtures (--affected) ok                  3.7     49.2      3.4
lake build AchatesExec                       ok (memoized)       0.0        -        -
achates diff --affected --profile smoke      ok                 33.2     45.4     23.2
total                                        ok                 48.3     60.0
```

No gate or affected deep at this stop, before the step-1 merge commit;
no activation, Done lines or waiting-line changes. The scale generator
belongs to M4-genrun1/M4-genrun2 and was not run. This allowed notes
file retains the table for triage to transfer to `docs/runs/M4.md`.

## Final check and ordinary commit attempt

After the handoff updates, foreground `make t0` passes again in
23.1/60s; all 8,169 smoke methods are memoized and pass, zero mismatches
or errors. The ordinary `git commit -m "M4: lift: merge main after
reviewer conflict resolution"` exits 1 at the role hook, before its t0,
with the README rejection above. No commit is created: HEAD and
MERGE_HEAD are unchanged. STATUS and the review request are staged;
this builder note is left unstaged so it does not introduce a
builder-only path into the reviewer's pending merge commit.

```
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.9        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.5     56.1      0.4
achates fixtures lint                        ok                  1.8     55.5      1.0
achates fixtures build (--affected)          ok                  3.1     53.7      2.7
achates fixtures list                        ok                  2.1     50.5      1.1
golden IR and Lean of the fixtures (--affected) ok                  3.6     48.3      3.2
lake build AchatesExec                       ok                  0.1     57.9      0.0
achates diff --affected --profile smoke      ok                  7.6     44.6      8.4
total                                        ok                 23.1     60.0
```

## Resolution on continuation

The reviewer completed this merge as `20678e0a` (2026-10-07), with
main `01a7e8ba` as its second parent. The merge/role-hook blocker above
is historical and closed. This note is committed by builder-trusted
before continuing step 1, as the person requested.
