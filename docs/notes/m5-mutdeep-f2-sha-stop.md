# M5-mutdeep-f2: Ш attempt and the forced I6 exit-stop failure

Builder, 2026-10-15, starting from `1729e867`. Not Done. The twenty-first
note resolves the earlier K1 coverage stop. Its new component validation
stops before a Ш commit, on a different finding in the unchanged tracer.

The tentative change is K(d)'s script only: preparation of the whole
fixture set with `--no-cache`, in E_D and the domain, with its own empty
store; preparation file comparisons; masked non-result readings; and F
derived from the installs' positional parameter descriptions. K0 has its
model-argument wiring, and key-check.sh retains the setup output and masked
readings. No product, hashed byte, tracer, catalog or existing rule changes.

The added cases are module stand-ins, the third note's item 6 kind: reading
and exit comparisons for (ш0)–(ш5), changed/missing/extra preparation files,
a preparation store entry, an ordinary step store write, selection by the
installed model, a synthetic hidden subcommand's model, and disagreement
between two synthetic models. They read declared mutation/install inputs
and their own scratch. No case reads the checkout's fixture tree or gate.
These are attempted cases, not a claim that the real-tree plants passed.

## The measurement

From the worktree, in the foreground:

```text
./gradlew :frontend:cli:installDist --console=plain
./gradlew :frontend:cli:gateTest --rerun :frontend:cli:test --rerun --console=plain
```

The install succeeds. The forced invocation finishes exit 1, wall
262.480100 s, container CPU 252.083900 s. The complete XML counts are
477 fast tests, two failures, zero errors or skipped; 17 gate tests,
zero failures, errors or skipped. This failed invocation is an I6
measurement, not successful module validation and not a tier-budget result.

Two independent failures:

1. The new `KRuleCases.sha` uses `reading("stderr", ...)`. That tries to
   create `<case>/stderr` as a directory, where `MutationKDriverTest.run`
   has already opened its standard-error file. It fails with
   `FileAlreadyExistsException`. This is the builder's own setup defect.
   A distinct prefix for reading-case directories fixes that name without
   changing a rule or assertion. No repair or pass is claimed here.
2. `MutateCommandTest.selfTestUsesTheSameRunnerAsTheGate` fails because the
   self-test's TraceKinds crash-table trace stops. Its diagnostic is:

```text
STOP: native trace: java.io.IOException: pid=15204 command=[/opt/java/openjdk/bin/java, --enable-preview, --enable-native-access=ALL-UNNAMED, -XX:-UsePerfData, --class-path, /tmp/catalog-structure-5585642239562766949/checks, TraceKinds, --record, /tmp/catalog-structure-5585642239562766949/owner/missing-input, --co, /tmp/catalog-structure-5585642239562766949/owner, --scratch, /tmp/catalog-structure-5585642239562766949/owner, --traces, /tmp/catalog-structure-5585642239562766949/owner/missing-input, --shared, /tmp/catalog-structure-5585642239562766949/owner/missing-input, --jdk, /opt/java/openjdk, --allowed, system, --reader, any] read=ptrace 12 errno=3 fd-owner=0
mutation-check	NativeTrace/TraceKinds	CHECK_TRACE	2	0.304
mutation-check	TraceKinds/TraceKinds	CHECK_TRACE_KINDS	2	0.420
STOP: trace kinds: java.io.IOException: trace has no end row
```

The missing-input target's own exit 2 is expected in the crash table.
Its tracer stopping without an end row is not: the table's judge cannot
read that record. The closing self-test failure names exactly that
`TraceKinds` trace, and reports one failed self-test check.

## What the source shows, and what is unknown

`NativeTrace.java`, `RunCatalog.java` and the product CLI are unchanged
from `1729e867` throughout this attempt. Source hashes are retained.
`NativeTrace.dying` at line 574 calls
`request(12, pid, 0, registers, true)` (`PTRACE_GETREGS`). Its only caller
is the received exit-event branch at line 653. `request` at line 234
allows errno 3 only when its final argument is false; this read correctly
stops. No guard was changed.

The sixth and seventh notes say the exit stop holds the tracee's state.
This diagnostic is a refused register read in that branch. It establishes
neither the kernel/event sequence that caused it nor a permitted fallback.
In particular, it does not justify dropping the call, ignoring ESRCH,
inventing register values, relaxing a comparison or retrying the line.
The architect must classify it before another forced run or acceptance.

The self-test's existing `finally` removes its structural scratch, so the
raw failed trace is not available after the test. The full stderr, exact
target command, failure and all test XML remain. This limitation is
recorded; no successful reproduction or root cause is claimed.

## Final source and continuation

The exact unvalidated source diff is archived losslessly as
`m5-mutdeep-f2-domain-data/sha-stop/attempt.patch.gz`, its raw/decompressed
SHA-256 checked, and `git apply --check` passes after the permanent revert.
No plant is committed. The final production/test source is `1729e867`'s;
the session commits this record only. No source restoration follows T0
or the ordinary hook, and the failed cases are not hidden for a hook run.

First the architect's disposition of the exit-stop failure; then the own
case-name setup repair under the standing clarification, Ш validation
and its isolated commit, then acceptance from the beginning on that
commit. No standalone self-test, T/S series, K(d), overlay pass, mutation
acceptance, G1, gate, route comparison or review request ran in this
session. The session's ACHATES_CACHE stayed `/cache/achates`; no Ψ4 work,
host-load wait, push or merge.

The full forced output, XML and timing readings are retained under
`m5-mutdeep-f2-domain-data/sha-stop/`. Commit validation on the actual final
tree is recorded in `docs/runs/M5.md` separately from the failed I6 run.
