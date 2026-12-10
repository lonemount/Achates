# M6-T1d: lane-T gate continuation

2026-10-20, builder, lane T. Initial checks: `nproc` 4,
`cpuset.cpus.effective` `0,2,4,6`, `cpu.max` `400000 100000`.
No other timed command was run beside the gate.

## Main and STATUS reading

The worktree began clean at `999744d9d`. `git merge-tree --write-tree
--name-only HEAD main` exited 0, printing only tree
`7f43a88daa2856fd098d1e93a242be98719a017d`: no conflict.
Main `325f3d9a22975e99be4a2dfc7334d87d1770e5f0` was merged at
`f39928787`. The required root command, foreground before that commit,
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, passed,
W175.359 s, without a native-trace stop. Merge hook T0 passed:
W39.0 s, C89.4, f1.01, judged88.2/240 CPU s, Q4/1.

Rule 5's reading was committed separately at `c8f257ab6`:
`git diff main -- STATUS.md` contained only this task's own progress line.
No line removed by main was restored by the union driver, so none needed
removal. The required foreground root command after that STATUS edit passed,
W157.367 s, without a native-trace stop. Its hook T0 passed:
W10.5 s, C/f7.9/240 CPU s, f1.00, Q4/1.
The final record moves that reading from the catalog row to this task's Done
entry. No production code changed in this continuation.

## Once-only foreground gate

Command: `make gate`, on `c8f257ab6102e56ed74931b3639903c9bd135539`.
Started 21:16:56 UTC. All **134 check rows / 111 review sets** passed;
22 rows were memoized. No set exceeded its cap, no step ended at its limit,
and no cancellation, missing verdict or native-trace stop occurred.

The shell command exited 2 (`make`, inner tier over budget only):
W836.3 s, budget600, limit1800; C2725.4, f1.00, judged2725.4 against
S2400 CPU s, Q4/1. The table says `total FAILED, over budget` and every
check row is `ok`. This **counts under CLAUDE.md's gate rule and the person's
continuation brief**; it was not rerun. Host one-minute load was 4.56 before,
14.15 at one observed point during, and 4.56 after. Probe readings and exact
row timings are retained with the table in `docs/runs/M6.md`.

- Quick differential: 14,340 methods in 1,372 units, all pass;
  2,829,631 rows, zero mismatches, errors, not-modeled results, timeouts,
  crashes or unrun rows; zero memoized method results.
- Evidence: 12,428 methods judged, all pass, zero pending/fail; 87 stops;
  10,119 differential results read.
- Goldens: 1,956 IR documents and manifests equal; 10,108 Lean modules equal;
  no failure or missing listed golden.
- Near-miss quick: 33 exact-code rejections, 1,143 accepted controls/support
  methods, zero failures. Conformance, determinism, generated builds,
  coverage, licenses, roles and promise checks all passed.

Full output: `docs/runs/M6-T1d-gate.log`. Complete table:
`docs/runs/M6.md`, section `M6-T1d — harness gate on lane T`.
The existing `docs/reviews/M6-T1d.md` request retains `status: requested`
and `main...M6-T1d`; its gate commit and result are recorded there.
No affected deep is required for this untrusted branch. Operator finish next;
the task's planned reviewer step remains requested. Nothing pushed.

## Completion checks

After the final STATUS edit, the required root Gradle command ran once more
in the foreground: exit 0, W0.652 s, no native-trace stop. `git diff --check`
passed. The completion commit uses the ordinary pre-commit `make t0` hook.
