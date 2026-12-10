# M8-T5t: emitter tests use the checked Lake route

Base: `80a0a5bc1` (`Merge M8-T5r`), verified among the first five
first-parent commits. Task: branch `M8-T5:plan/M8-tasks.md`, M8-T5t;
decision "M8-T5b", round 9, item 96 (iv), the person's F23 answer (b).
Lane T, affinity 0,2,4,6. Only two test files change under `frontend/emit`.

`LeanScratch.lake(dir, args...)` resolves `leanDir()` to its real path,
takes its parent as the checked checkout, and returns
`<root>/scripts/lake.sh --root <root> -C <dir> <args...>`. A script that
is not a regular file raises an `AssertionError` naming that path before
any process starts. The helper documents the same rule as M8-T5s's
`achates.verify.LakeRoute`, without adding a dependency on `frontend/verify`.
Both scratch builds and the two installed-Lean queries call it.

## Inspected contracts

- Java 21 [`Path.toRealPath`](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/nio/file/Path.html#toRealPath(java.nio.file.LinkOption...))
  returns an absolute path and follows symbolic links by default. Resolving
  before taking the parent makes a linked `lean/` select the checkout Lake
  actually reads. Its `IOException` propagates through the existing callers.
- Java 21 [`Files.isRegularFile`](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/nio/file/Files.html#isRegularFile(java.nio.file.Path,java.nio.file.LinkOption...))
  follows symbolic links by default and returns false for absent files,
  other kinds, or an indeterminate kind. This is the task's regular-file
  refusal; the shell route enforces its own configuration rules.
- `scripts/lake.sh`'s header, `preflight` and final exec: `--root` selects
  the checkout checked, `-C` selects the package; the script refuses an
  entry named `lean/lakefile.lean` before starting Lake, and prints nothing
  of its own on success. It finishes with `exec env -C "$pkg" lake "$@"`.

## Acceptance

The required cold command ran once in the foreground before the claim
commit: `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`,
exit 0, no diagnostics or M6-flake3 occurrence. The claim's explicit
`make t0` and hook passed (7.2 s and 5.9 s).

`./gradlew :frontend:emit:test`: exit 0, `BUILD SUCCESSFUL in 1m 25s`,
138 ordinary and 6 gate tests, zero failures/errors/skips. Existing
scratch-output checks pass, including the warning/error refusals and
the installed-Lean queries that accept only their expected output.

Reproduce the plants after that command:

```
python3 docs/notes/m8-t5t/acceptance.py
git grep -n '"lake"' -- frontend/emit
```

The Python driver exits 0; the grep exits 1 with no matches. The driver
archives the checkout under `build/m8-t5t-acceptance/checkout`, copies the
two current test sources, and uses the compiled emitter tests and the
installed CLI's production jars. It invokes the **actual two EmitterTest
methods**, and separately both scratch helpers, with `achates.lean.dir`
pointing into the copied checkout. This keeps the test calls isolated
from the Gradle convention plugin's current direct `lake --version`
(M8-T5s's separate task).

The plant is the second opinion's exact six-line configuration at
`M8-T5:tests/fixtures/review/M8-T7-r7/lakefile.lean`, SHA-256
`0b473983505e8f9c55593f7d8d00fbd4dc93d74b4591e8e15bb0aa74cb21e2de`.
Its sole effect is `run_cmd Lean.logError "M8_T7_R7_CONFIG_EXECUTED"`.
The stand-in Lake first on PATH prints `M8_T5T_LAKE_STARTED` and exits 97;
the marker is text, never a file. Neither probe performs file or process
I/O. Each of tokens, constructors, build and attempt exits 1 with:

```
lake: REFUSED, lean/lakefile.lean exists (a file, a directory or a link, a dangling one too): Lake would read it before lean/lakefile.toml
```

Neither sentinel appears in any of the four logs. Removing the planted
configuration makes the same token-table test observe the stand-in's
sentinel, so absence in the refused runs is observable. Additional checks:
the normal and linked Lean directories select the same real checkout;
package and file arguments containing spaces stay separate arguments;
an absent route script raises `AssertionError: Lake route is not a regular
file: <path>` without starting a process. All logs remain under `build/`.

The first standalone constructor-query run exposed an existing IR
initialization-order issue before reaching Lake: the query
starts with `Ir.Prim.values()` and later calls `Ir.Type.valueOf`;
`IrValidator.CONVS` then dereferences a null conversion argument at
`IrValidator.java:925`. The normal suite passes. The driver explicitly
initializes `Ir$Type` first to reproduce the normal suite's context and
reach the route under test. No IR code is changed; this is recorded in
STATUS for follow-up.

Raw evidence (not committed):

| Log under `build/` | Bytes | SHA-256 |
|---|---:|---|
| `m8-t5t-cold-gradle.log` | 0 | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `m8-t5t-emit-test.log` | 6786 | `582a0036b5955217f7265ae821514e3ccca052f63adb1e0ad16518e63dcfa6a0` |
| `m8-t5t-acceptance.log` | 1033 | `f53c7a63d225c87c2e1740926e07b1cdfb723d86d0c4f979dbe83ba16896d17d` |

## Gate and review

One foreground `make gate` on implementation `94d3b09b3`: all 177 step
rows ok (144 ran, 33 memoized), including all 151 review sets. Gradle:
`44 Test tasks: 42 executed, 2 no-source`. No cap exceeded and no limit
stop. One gradle-build stall diagnostic (`under 1 CPU second in 120
seconds`) preceded its successful completion at 649.2 s; no M6-flake3
stop. The gate ended over budget only, make exit 2:

```
total FAILED, over budget wall=864.5 budget=600 limit=1800.0 C=3135.5 f=1.00 judged=3135.5 Q=4/1 S=2400.0 (wall over the budget)
```

Counted by CLAUDE.md, not rerun. Full table, probe readings and raw-log
size/checksum: [m8-t5t-gate.md](m8-t5t-gate.md). The role cannot edit
`docs/runs/M8.md`, so the operator/triage can copy the record there.
Review requested in `docs/reviews/M8-T5t.md`, range `main...M8-T5t`;
`ops/finish -r M8-T5t` requires the independent review before merge.
