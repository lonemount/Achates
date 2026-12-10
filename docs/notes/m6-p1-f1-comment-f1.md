# M6-P1-f1: reviewer F1 comment repair

Builder, 2026-10-14, continuing from `af193da8`; reviewer approval at
`489874c4`. Only the recompute comment in `versions.toml` changes; the image
pin and all product code are unchanged. The approved review remains intact.

The single-file source launcher cannot resolve JdkImage's same-package
dependencies. The replacement first builds the installed CLI, whose `lib/*`
class path contains verify and its dependencies. From the checkout root:

```sh
./gradlew -q :frontend:cli:installDist && java -cp 'frontend/cli/build/install/achates/lib/*' achates.verify.JdkImage /opt/java/openjdk
```

Executed the command extracted directly from the edited comment with
`ACHATES_CACHE=$PWD/build/m6-p1-f1/comment-f1/store`. Exit 0, empty stderr,
and stdout exactly equal to the committed `[java].image` value:

```text
f1926dd87b4beb18eb3c966d6055d1f720842679ea335348f3f606884902c90e
```

`JdkImage.main` calls `hash(Path)` and prints the result; it does not use the
immutable-image record to substitute a previously checked hash. The build
step makes this command usable without an existing install in a clean
checkout. No scratch checkout or worktree was created.

Although the change is a TOML comment, it touches what the gate keys:
`scripts/gate.sh`'s `tree_files` hashes whole file bytes; `_install_left_out`
explicitly retains `versions.toml`, and `gradle_left_out` retains it too.
The verify build also packages the entire file as `achates-versions.toml`.
The user's conditional gate therefore applies. No key, budget, CPU share,
wall limit, cache setting, or hook was changed.

O1 is recorded under Findings in `STATUS.md` for the operator: whichever of
M6-P1-f1 and C1-codecache-f1 merges second must address the Kotlin server's
launch. Recommend routing it through `EvidenceJvm` to share the checked
absolute executable and cleared environment rather than maintain a separate
launch policy. Adding `frontend/fixture` to the census would also guard
future bypasses at that call site; the current scan does not cover it.
No O1 code change in this follow-up.

T0 and the
normal hook use the container's `ACHATES_CACHE=/cache/achates`; no host-load
wait or hook bypass. The first T0 passed Gradle and every completed row,
then reached its 180-second wall limit during the progressing smoke step:
W180.0, C/f617.9/240.0 CPU s, Q4/1, f1.00. Retried immediately as permitted;
the completed Gradle result is memoized.

The immediate retry **passed**, W90.6/180 s, C/f238.4/240 CPU s, Q4/1,
f1.00. All 14,157 methods pass, 678,126 smoke rows, zero mismatch, error,
timeout, crash or unrun model row. No host-load wait.

The conditional foreground `make gate`, in this lane-S container
(cpuset 16-19, `cpu.max=400000 100000`), completed every check successfully:
**110 check rows / 87 review sets ok**, 97 fresh / 13 memoized. Make exit 2
is **only the total CPU budget**: W868.9/1800 s, C/f3161.4/2400 CPU s,
Q4/1, f1.00. No set exceeded its cap, no cancellation or wall-limit end.
This counts under the user's budget-only rule and is not rerun. The
operator's merge gate must still be green.

Full goldens remain equal (1,884 IR + 1,884 manifests + 9,732 Lean);
determinism passes all 1,227 fixtures; quick differential passes all
14,157 methods and 2,797,659 rows, zero mismatch/error/timeout/crash;
evidence passes 12,239/12,239 methods. The M6-P1-f1 review set passes,
32.6 judged CPU s. Review/M5-T2c passes at 48.5 CPU s (cap 60).

The complete final gate table, probe readings and timings are appended to
`docs/runs/M6.md`. Exact recompute stdout, tier tables, gate exit and UTC
boundaries are retained in `m6-p1-f1-data/comment-f1/`; full working logs
remain under ignored `build/m6-p1-f1/comment-f1/`. Only short read-only
log/process checks accompanied the foreground gate; their CPU is included
in its container accounting. No observer or product instrumentation was
introduced. The normal commit hook runs T0 on the final staged files.

Final ordinary T0 before staging also **passed**, W35.2/180 s,
C/f101.7/240 CPU s, Q4/1, f1.00; all 14,157 smoke methods pass
(memoized), zero mismatches/errors. Its unmodified table is retained as
`m6-p1-f1-data/comment-f1/t0-final-table.txt`.

No branch changes touch the trusted paths, expected fixtures,
ProofRegression or bridges/aeneas, so no new review request replaces the
reviewer's approved verdict in `docs/reviews/M6-P1-f1.md`.
