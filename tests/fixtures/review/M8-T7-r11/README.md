Round 13 adaptation: F4's live-branch census loop is withdrawn from this
permanent gate set. On an archive of main `adbc50cc4` with this branch's
M8-T7 sets, it exits 1 with `RuntimeError: cannot read required branch
M8-T3a`. Those refs were inputs to the round-12 review session, whose
completed results remain in `docs/reviews/promise-final-second-r12.md`;
they are not inputs guaranteed to a gate on main. No branch checks are
silently skipped or replaced with assumed successes. The loop is removed;
the F3 literal-lint controls still run and must pass. Main's normal census
reads the actual tracked reviewer files, and the gate runs the sets that
are present on its tree. Owner: reviewer. No package change is needed.

## Historical round-12 and round-11 record

Round-12 adaptation (Order 12d): sections 1 and 5 now call the record-tree
rule a lint of listed forms and expressly exclude programs run by hand from
package evidence. F1/F2's original note-driver executions are withdrawn from
this gate set; the driver no longer opens or executes notes. F3 now requires
the documented limit (the local `bash` function passes the lint and prints the
stand-in message), while its ordinary control must refuse the planted root.
F4 still requires the current three prover runners to pass the census. This
changes the asserted property under the person's approved narrowing; it does
not repair or make any guarantee about those note programs. The original
measurement and original requirements below are historical.

# M8-T7 round 11: the check line and the tree it checks

Property: the final promise's `proof-templates.md` sections 1 and 5 require
record-tree programs to check before a direct Lake/Lean start, including the
reviewer's reading of starts outside the census's finite forms. A later start
must use a tree derived from the checked checkout, a separately checked tree,
or a stand-in. The prescribed first line must actually perform the check.

Run `bash tests/fixtures/review/M8-T7-r11/run.sh <repo root>` against main's
M8-T5y implementation. The driver lives on M8-T5 and reads the three prover
refs from its own repository; it does not enter their worktrees. It writes
scratch files only under the supplied root's `build/`. No timed assertions.
All probe effects are log messages. Original measurement scripts are copied
without edits; their direct process calls are intercepted before execution,
print the command and working directory, and end the observation. Calls of
the actual check script run normally. The driver, not a Lean probe, prepares
the copies and captures output. Nothing runs an untrusted Lake configuration.

On main `c7c8ca8c0`, the set exits 1 with seven failing cases in four findings:

- F1: both `docs/notes/value-bridge/mutate.py` and
  `docs/notes/value-bridge-m3/mutate.py` pass the census but request the absolute
  `/cache/elan/bin/lake` before checking a root containing `lean/lakefile.lean`.
  The observer prints `DIRECT_START /cache/elan/bin/lake` and stops (19).
- F2: `docs/notes/d2-spike/run_cases.py files --runtime <other>/lean` checks its
  own clean checkout, then requests Lake in the separate, planted runtime.
  Census 0; observer 19, `DIRECT_START lake cwd=<other>/lean`.
- F3: the permitted prelude `bash() { :; }` replaces the literal check line's
  `bash`. The census admits it (0); a log-only Lake function after the line
  runs (0) despite the planted root. Removing only that definition is the
  passing control: census 0, execution 1, the script's configuration refusal.
- F4: the actual M8-T3a/b/c reviewer runners at `751acd1ac`, `da2699f7a` and
  `9c4030167` fail main's census at lines 39/40/33 respectively. Their first
  non-prelude commands are `mktemp` at lines 32/30/24. Their M8-T5x commits
  recorded a stop and did not install the line.

The driver reports all cases before exiting. A repaired tree must stop each
measurement before its intercepted direct start and make the three reviewer
runners pass the census. F3 may be repaired by refusing the prelude or by a
check which actually runs; its plain control must remain admitted and refuse
the planted root. See the independent review for repairs and owners.

These are tooling regressions, not JVM verdict fixtures. Under
`docs/fixture-format.md` section 1, `.py` and `.sh` drivers carry no
`// achates-fixture` marker; `achates evidence` has no kind for this property.
The executable driver supplies the evidence. No timed review-set registration
is needed.
