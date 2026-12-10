# M5-F3b-f3 — round 1's F1 repair, step 1r (2026-10-12)

Resume `c9a88d42`, main `dd54dd5c`. The architect's amendment is read on
`M5-F3b-f2` at `6c0b09a4`: `plan/M5-tasks.md`, M5-F3b-f3, "Round 1's repair";
decision "M5-F3b-f3, round 1's F1"; `docs/notes/m5-f3b-f3.md`, section 7.
Those architect files are not ported here. Round 1's review remains rejected
until the required gate and round-2 request. F3-F1 is disposed by the reviewer,
and the four affected review sets' pins moved at `7df02292`.

## The API reading and boundary

The JDK 21 [ClassLoader API](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/ClassLoader.html#defineClass(java.lang.String,byte%5B%5D,int,int))
documents `SecurityException` for prohibited `java.*` definitions. The default
[loadClass](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/ClassLoader.html#loadClass(java.lang.String,boolean))
checks the loader's already defined class before consulting its parent and
`findClass`. Defining D explicitly then using the inherited loader therefore
keeps D local, with the same platform parent and no class-path provider.
The constructor checks both binary name and bytes non-null; `define()` is
exactly `return defineClass(binary, bytes, 0, bytes.length)`.

[Class.forName](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/Class.html#forName(java.lang.String,boolean,java.lang.ClassLoader))
with initialization enabled supplies the same linking/initialization step.
[JVMS 5.5](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.5)
wraps a non-Error of an initializer and passes an Error through. This does not
classify bare runtime exceptions of other JDK calls: the previous L13 type
list missed the JDK's SecurityException and is replaced by the decision's
rule about where a throwable leaves a call.

The lookup/getter APIs were also read:
[privateLookupIn](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/invoke/MethodHandles.html#privateLookupIn(java.lang.Class,java.lang.invoke.MethodHandles.Lookup)),
[findStaticGetter](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/invoke/MethodHandles.Lookup.html#findStaticGetter(java.lang.Class,java.lang.String,java.lang.Class)),
[MethodHandle.invoke](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/invoke/MethodHandle.html#invoke(java.lang.Object...)).
Access is checked when finding the getter; invocation initializes its declaring
class if necessary and propagates its throwable. L13 has already initialized D.
No type list is needed for any of the five calls.

Only `ConstantExtraction.java` changes in production. Each of `loader.define`,
`Class.forName`, `MethodHandles.privateLookupIn`, `lookup.findStaticGetter`,
and `getter.invoke` stands alone in its try with local-name/literal operands.
Each reference operand is made and checked non-null outside the try. The exact
Throwable caught there is recorded and rethrown to the worker's publication
cell. The existing VM-error walk takes precedence, including causes and
suppressed errors. A non-VM answer refuses the fixed batch with
`CLINIT_SIDE_EFFECT`; any other worker throwable gives the crash form.

L11 changes only its loader use: construct, define, forName. Its measurement,
named answers, messages and failure forms stay as before. OnlyD has no override.
No other trusted production path, text, promise, verdict fixture, golden,
reason vocabulary or resource limit changes.

## The census and module tests

The census has five `answer <call>` lines in source order, followed by the
unchanged crash-form walk line. Stable ordering of duplicate signatures lets
the JDK parser match each catch to its own try. An answer try must have one
statement, its named direct method call, an assignment only to a local when
needed, and operands that are identifiers or non-null literals. It has no
resource or finally code. The same parser checks OnlyD's two fields, constructor
and sole `define` method, including that method's one exact defineClass return.
Scratch-source plants add a second call, put `key.name()` in a classified call,
add a `loadClass` override, rename OnlyD out of the check, or put bookkeeping in
`define`. All five fail. The parser requires exactly one OnlyD in its source file.

`ConstantExtractionAnswersTest` compiles the reviewer's two javac source files
in each of `java.foo`, `java`, and `javax.foo`. The first two refuse the read;
the third lifts and records 3. A bad method in D pins VerifyError's batch refusal.
Null operands to OnlyD produce an internal LiftFailure. Existing tests still
pin initializer RuntimeException and bare Error answers, a missing getter,
and bookkeeping/list-iteration and walk crashes.

A test-only child loader copies lift classes and rewrites precisely one call
in L13's worker lambda. At each of the five calls it injects SecurityException,
a checked Exception, and AssertionError: each refuses. A VM error in either a
cause or a suppressed list instead gives an internal LiftFailure with that
same VM error as cause. Injected failures around the calls (loader construction,
MethodHandles.lookup, getter-type construction, list add) keep the internal
form and original throwable. This adds no production seam and runs no LLM.
The existing separate-JVM OnlyD probes follow its new explicit define step;
maximum frames at depths 0/1000 and interpreted/compiled isolation still pass.

## Validation and order

The first focused command reports 29 passes and one failure in the new test's
injection helper: it matched all constructors, including ConstantValues.Value.
The helper now selects only OnlyD's constructor. Production source did not
change for that test failure. `round1-repair-focused.log` retains that output.

The plan's full acceptance command passes:

```sh
./gradlew :frontend:ir:test :frontend:lift:test :frontend:structure:test :frontend:own:test :frontend:emit:test
```

1,595 normal tests plus 24 gate-tag tests, zero failures/errors/skips; W143.687 s.
Gradle may run work in its daemon; Bash U+S1.567 s is only the launching shell,
not a tier CPU judgment. Output: `m5-f3b-f3-data/round1-repair-modules.log`.

The standalone javac/CLI probe `m5-f3b-f3-tools/round1-probe.py` passes, exit 0,
W4.118 s, Bash U+S6.751 s. `java.foo.K` and `java.K`: `achates extract` exits 0
and writes p.R's document with CLINIT_SIDE_EFFECT at 0. `javax.foo.K`: exits 0,
no refusal, scalar F = 3. Output: `m5-f3b-f3-data/round1-repair-cli.log`.

Next, the repair commit goes through the normal hook's make t0. Only after that
commit, select patches by the plan's rule and run the selected patch check once.
Any stale patch requires its recorded builder-step-1b handoff, another normal
commit and STOP before gate. Current goldens/evidence will be established by the
later gate; the prior full equality record is historical acceptance, not a new
claim. No gate, Done line or new review request has run at this point.

The first repair commit `fd8175f1` passes the normal hook: T0 W77.9/180 s,
C/f139.0/240.0 CPU s, Q4/1/f1.00. All steps pass; smoke 4,221/4,221,
190,569 rows, zero mismatches/errors; full 1,884 IR + 1,884 manifest +
9,732 Lean comparisons equal. The hook log is `data/round1-repair-hook.log`.
A final census audit adds the explicit requirement that its source declare
exactly one OnlyD, with a rename plant. That small test correction is committed
through the hook before the patch check; production source is unchanged.

The final L13 audit also moves the retained internal-LiftFailure passthrough
inside the worker-crash branch, after the answer identity check. Thus no
non-VM throwable type can override the call-origin rule, even a planted
LiftFailure carrying internal() true. Both LiftFailure forms join each call's
injected answers; the test copy delegates that public failure class to its
parent so this test exercises the production instanceof branch. No reachable
JDK call on an admitted D throws the tool's own failure class. The walk's
existing internal object is still preserved on the surrounding-worker path.

The complete five-module acceptance command passes again on the final source:
1,595 normal + 24 gate-tag tests, no failures/errors/skips, W142.670 s;
`data/round1-repair-final-modules.log`. The census-existence commit `87b513ad`
also passed the normal hook: T0 W55.6/180 s, C/f68.3/240.0 CPU s,
Q4/1/f1.00, all steps ok. Its original hook log is in build/ (untracked output).
The final origin-order correction goes through the normal hook before the
single rule-selected patch check. No patch, fixture, golden or review pin
is changed.

## Patch handoff — STOP before gate

Final trusted source: `6d4c82f1`. Its normal hook passes **T0**, W77.3/180 s,
C/f138.9/240.0 CPU s, Q4/1/f1.00. Full golden comparisons in the hook:
1,884 IR documents, 1,884 manifests, 9,732 Lean modules equal; smoke
4,221/4,221, 190,569 rows, zero mismatches/errors/timeouts/crashes. The
origin and census hook tables are retained in `data/round1-repair-*-hook.table`.
All tracked expected and promise files remain byte-identical to main.

Patch selection walks catalog java-patch entries in catalog order, takes their
`+++ b/` paths, and intersects them with `git diff --name-only main...HEAD`.
Its 31 ids exactly equal the prior step-1b list. The one foreground command:

```sh
ids="$(cat docs/notes/m5-f3b-f3-data/round1-repair-patch-ids.txt)"
bin/achates mutate --targets lift,structure,own,emit --only "$ids" --check-patches
```

**Exit 1**, W600.385 s, Bash U1515.259 + S168.775 s (process timing,
not a tier CPU judgment). All 31 selected entries are accounted for:
**29 apply/compile/count, two stale, zero uncompilable or dump/control failures**.
The 29 available changed counts equal the previous step-1b counts (15 nonzero,
14 zero); this compares counts, not a new exact changed-part-set audit.

| Stale patch for builder step 1b | Failing context |
|---|---|
| `lift-const-d4-loader-defines-classpath` | `ConstantExtraction.java:87`: the worker and OnlyD now use the five-call boundary and an explicit define step. |
| `lift-const-d4-loader-reused` | `ConstantExtraction.java:99`: the worker and OnlyD no longer override loadClass; the old reuse patch cannot apply. |

Raw checker output, selected ids and summary: `data/round1-repair-patch-check.log`,
`round1-repair-patch-ids.txt`, `round1-repair-patch-summary.txt`. No mutation patch,
catalog, fixture or review pin is changed by this trusted session.

**Stop rule followed.** M5-F3b-f3 stays under Tasks in progress. No make gate,
Done line, new round-2 review request or deep run occurs in this repair session.
The existing review's `status: rejected` is retained. Builder step 1b refreshes
these two patches with the same bugs and reruns the rule-selected patch check;
then the operator starts the trusted gate continuation. That continuation runs
one gate, records its complete table as an append patch under docs/notes for
triage (this role may not write docs/runs), and follows the amendment's red-line
rule before the Done line and round-2 request. Round 2 names round 1's F1 and
any old-text plants the gate finds stale. No new human design/promise approval
is needed. The operator's already directed scheduling is next. No push, host
load wait, resource/budget/cap/limit/input-count change, or hook bypass.
