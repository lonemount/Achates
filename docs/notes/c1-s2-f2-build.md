# C1-S2-f2 builder record

2026-10-12, continued from architect head `5ff3fcf2`, base `main` at
`78ed871e`. Implements decision "C1-S2-f2" and
`docs/notes/c1-s2-f2.md`, section 6 (K1–K6), in `scripts/gate.sh` only.

The differential and conformance reporters were inspected locally:
`Report.print` emits nine named differential columns and a per-method table
only up to 400 methods; `ConformanceCommand.report` emits nine named
conformance columns, omits NO_CASE rows, and counts the operations run in
its totals. Both send diagnostic details to stderr. The build reporter
emits only `hit`, `built`, or `failed` followed by a package path; its run
directories differ, so the existing final four path components remain
the package identity. No reporter, result key or plant expectation changes.

The reader keeps header columns and the two omitted wall columns by name,
validates anchored rows, counts and distinct identities, and compares
status, rows, mismatch, timeouts, not run and stop fail. Header whitespace
is normalized; row names retain their blanks. Selection/fresh and
base/fresh names are checked both ways, including an empty input file.
Each affected method must name a selection row, and all its rows must run.
The proof stops at a failed plant rather than continuing to further plants.

The small unplanted proof uses temporary stores under this worktree's
`.achates-cache`, removes them on exit, and reads independent fresh runs
against the memoized run. Its gate step follows the Lean build and the
generated-code build, runs also in deep's gate portion, and hashes the
install key and `keys_rows`, `keys_stale`, `keys_reading` text. It is absent
from T0. All required captured-text cases and the additional both-way
name, repeated/moved-header and build-package cases passed in a focused
development check. Ordered acceptance follows the implementation commit.

Implementation foreground `make t0`: PASS, exit 0, W9.0 s,
C/f10.6/240.0 CPU s, Q4/1, f1.00. Normal commit hook runs T0 again.

## Ordered acceptance on `f776d741`

All commands ran once each in the foreground in the prescribed order.
The implementation commit passed the normal T0 hook. No acceptance
command was repeated, and the old-reader plant was restored before the
full proof and gate.

### Self-test

`bash scripts/gate.sh --self-test`: PASS, exit 0, 339 output lines,
`self-test: all ok`. All 24 new captured-text cases:

```text
self-test ok: keys reading: today differential names two rows by method (unit), one kept
self-test ok: keys reading: inserted differential column refused
self-test ok: keys reading: M3 six-column differential refused
self-test ok: keys reading: missing differential row refused against totals
self-test ok: keys reading: duplicate differential name refused
self-test ok: keys reading: stray line inside differential table refused
self-test ok: keys reading: kept differential count must equal memoized total
self-test ok: keys reading: repeated header refused
self-test ok: keys reading: moved column refused
self-test ok: keys reading: kept and fresh wall times may differ
self-test ok: keys reading: not run differs in one kept result
self-test ok: keys reading: stop fail differs in one kept result
self-test ok: keys reading: fresh name absent from selection refused
self-test ok: keys reading: selection name absent from fresh refused even when run
self-test ok: keys reading: kept name absent from fresh refused
self-test ok: keys reading: base and fresh names checked both ways
self-test ok: keys reading: listed method without a selection row refused
self-test ok: keys reading: affected names its matched rows and kept count
self-test ok: keys reading: another build verb refused
self-test ok: keys reading: build package names compare across run directories
self-test ok: keys reading: build package name absent from fresh refused
self-test ok: keys reading: today conformance reads every result column except wall times
self-test ok: keys reading: inserted conformance column refused
self-test ok: keys reading: missing conformance row refused
```

### Small unplanted proof and cost

`bash scripts/gate.sh --check-keys-reading`: PASS, exit 0.
**19.369401 judged CPU seconds**, below the unchanged 40-second stop;
raw CPU equals judged CPU, W11.531057 s, f1.00, four quota cores.
Measurement used cgroup-v2 `usage_usec` around the whole standalone
command and the existing probe immediately before and after. Probe CPU
falls outside that interval; the minimum boundary factor is 1.00, quiet
CPU 1.906 s. The stores were temporary private directories under this
worktree's `.achates-cache`, removed by the check; the shared store was
not used. Operator's separate low-priority sweep was permitted beside
this session; no load wait or resource change.

```text
keys reading: base.diff: 8 result(s), 0 kept
keys reading: base.conf: 1 result(s), 0 kept
keys reading: sel.diff: 8 result(s), 8 kept
keys reading: sel.conf: 1 result(s), 1 kept
keys reading: fresh.diff: 8 result(s), 0 kept
keys reading: fresh.conf: 1 result(s), 0 kept
  diff: 8 result(s), 8 kept from the store, 0 run; 0 kept result(s) differ from the fresh run
  conf: 1 result(s), 1 kept from the store, 0 run; 0 kept result(s) differ from the fresh run
keys reading: all ok
exit=0 wall_us=11531057 raw_cpu_us=19369401 factor_milli=1000 judged_cpu_s=19.369401
```

Probe rows (start_us, end_us, cpu_ms, subtracted_us, factor_milli):

```text
1791798960164715 1791798961362524 1711 1711000 1000
1791798972896838 1791798974093563 1717 1717000 1000
```

### Planted old reader

Only the differential identity assignment in `keys_rows` changed, from
stripping the eight leading row columns to `name=$7 " " $8` (the two wall
times). `--check-keys-reading` failed, exit 1, with seven stale kept
results. Restored with `git restore -- scripts/gate.sh`; the worktree was
clean before `--prove-keys`. Exact plant output:

```text
keys reading: base.diff: 8 result(s), 0 kept
keys reading: base.conf: 1 result(s), 0 kept
keys reading: sel.diff: 8 result(s), 8 kept
keys reading: sel.conf: 1 result(s), 1 kept
keys reading: fresh.diff: 8 result(s), 0 kept
keys reading: fresh.conf: 1 result(s), 0 kept
NAMES: diff: 210 6: selection only
STALE: 210 6: kept, and absent from the fresh run
NAMES: diff: 26 6: selection only
STALE: 26 6: kept, and absent from the fresh run
NAMES: diff: 34 5: selection only
STALE: 34 5: kept, and absent from the fresh run
NAMES: diff: 22 5: selection only
STALE: 22 5: kept, and absent from the fresh run
NAMES: diff: 242 5: selection only
STALE: 242 5: kept, and absent from the fresh run
NAMES: diff: 15 7: selection only
STALE: 15 7: kept, and absent from the fresh run
NAMES: diff: 17 6: selection only
STALE: 17 6: kept, and absent from the fresh run
NAMES: diff: 27 4: fresh only
NAMES: diff: 233 5: fresh only
NAMES: diff: 24 5: fresh only
NAMES: diff: 26 4: fresh only
NAMES: diff: 230 5: fresh only
NAMES: diff: 21 4: fresh only
NAMES: diff: 31 7: fresh only
  diff: 8 result(s), 8 kept from the store, 0 run; 7 kept result(s) differ from the fresh run
  conf: 1 result(s), 1 kept from the store, 0 run; 0 kept result(s) differ from the fresh run
```

### Full keys proof alone

`bash scripts/gate.sh --prove-keys`: PASS, exit 0. Started
2026-10-12 09:57:09.685 UTC; completion observed at 10:07:51 UTC
(an observation interval of at most 642 s, not a separately measured
CPU reading). The base has 80 methods, 125 operations and 4 packages.
All nine plants report zero differing kept results; the isub plant keeps
80 differential results; Arith.add keeps 72 and runs 8. Every affected
method names selection rows and none of those rows is kept.

The stderr tails below are expected diagnostics from intentionally wrong
runtime definitions or broken generated packages. They are captured apart
from report stdout and are never parsed as report rows. Complete output:

```text
keys: scratch copy /home/wenye/projects/codetrans/achates/wt/C1-S2-f2/.achates-cache/review-scratch.c0mE7d
keys: the unchanged tree: 80 method(s), 125 operation(s), 4 package(s)
== plant: Java.iadd changed (used by methods; results change)
    model: {"v":"achates-value/0.1","ok":"-6","post":[]}
  spec.CallChain#mixedChain(I)J (ecj/java/spec/CallChain) row 4 mismatch: {"v":"achates-value/0.1","args":[2]}
    jvm:   {"v":"achates-value/0.1","ok":"10","post":[]}
    model: {"v":"achates-value/0.1","ok":"9","post":[]}
  spec.CallChain#mixedChain(I)J (ecj/java/spec/CallChain) row 5 mismatch: {"v":"achates-value/0.1","args":[-2]}
    jvm:   {"v":"achates-value/0.1","ok":"-10","post":[]}
    model: {"v":"achates-value/0.1","ok":"-11","post":[]}
  spec.CallChain#mixedChain(I)J (ecj/java/spec/CallChain): 60 mismatch(es) in all
    jvm:   {"v":"achates-value/0.1","ok":-2147483521,"post":[]}
    model: {"v":"achates-value/0.1","ok":2147483519,"post":[]}
  iinc row 4 mismatch: {"v":"achates-value/0.1","args":[2147483647,32767]}
    jvm:   {"v":"achates-value/0.1","ok":-2147450882,"post":[]}
    model: {"v":"achates-value/0.1","ok":2147450880,"post":[]}
  iinc row 5 mismatch: {"v":"achates-value/0.1","args":[-2147483648,-1]}
    jvm:   {"v":"achates-value/0.1","ok":2147483647,"post":[]}
    model: {"v":"achates-value/0.1","ok":-2147483647,"post":[]}
    model: {"v":"achates-value/0.1","ok":"-6","post":[]}
  spec.CallChain#mixedChain(I)J (ecj/java/spec/CallChain) row 4 mismatch: {"v":"achates-value/0.1","args":[2]}
    jvm:   {"v":"achates-value/0.1","ok":"10","post":[]}
    model: {"v":"achates-value/0.1","ok":"9","post":[]}
  spec.CallChain#mixedChain(I)J (ecj/java/spec/CallChain) row 5 mismatch: {"v":"achates-value/0.1","args":[-2]}
    jvm:   {"v":"achates-value/0.1","ok":"-10","post":[]}
    model: {"v":"achates-value/0.1","ok":"-11","post":[]}
  spec.CallChain#mixedChain(I)J (ecj/java/spec/CallChain): 60 mismatch(es) in all
    jvm:   {"v":"achates-value/0.1","ok":-2147483521,"post":[]}
    model: {"v":"achates-value/0.1","ok":2147483519,"post":[]}
  iinc row 4 mismatch: {"v":"achates-value/0.1","args":[2147483647,32767]}
    jvm:   {"v":"achates-value/0.1","ok":-2147450882,"post":[]}
    model: {"v":"achates-value/0.1","ok":2147450880,"post":[]}
  iinc row 5 mismatch: {"v":"achates-value/0.1","args":[-2147483648,-1]}
    jvm:   {"v":"achates-value/0.1","ok":2147483647,"post":[]}
    model: {"v":"achates-value/0.1","ok":-2147483647,"post":[]}
  diff: 80 result(s), 0 kept from the store, 80 run; 0 kept result(s) differ from the fresh run
  conf: 125 result(s), 0 kept from the store, 125 run; 0 kept result(s) differ from the fresh run
  affected: 15 method(s) listed for the change; 15 named rows of the selection; 0 of those rows kept a result
  build: 4 result(s), 0 kept from the store, 4 run; 0 kept result(s) differ from the fresh run
  build: 4 package(s); the selection kept 0 and built 4; 0 failed in the fresh run; 0 kept result(s) differ from the fresh run
== plant: Java.lxor changed (no method here uses it, and the keys do not ask)
    jvm:   {"v":"achates-value/0.1","ok":"0","post":[]}
    model: {"v":"achates-value/0.1","ok":"-9223372036854775808","post":[]}
  lxor row 4 mismatch: {"v":"achates-value/0.1","args":["9223372036854775807","9223372036854775807"]}
    jvm:   {"v":"achates-value/0.1","ok":"0","post":[]}
    model: {"v":"achates-value/0.1","ok":"9223372036854775807","post":[]}
  lxor row 5 mismatch: {"v":"achates-value/0.1","args":["0","-9223372036854775808"]}
    jvm:   {"v":"achates-value/0.1","ok":"-9223372036854775808","post":[]}
    model: {"v":"achates-value/0.1","ok":"0","post":[]}
    jvm:   {"v":"achates-value/0.1","ok":"0","post":[]}
    model: {"v":"achates-value/0.1","ok":"-9223372036854775808","post":[]}
  lxor row 4 mismatch: {"v":"achates-value/0.1","args":["9223372036854775807","9223372036854775807"]}
    jvm:   {"v":"achates-value/0.1","ok":"0","post":[]}
    model: {"v":"achates-value/0.1","ok":"9223372036854775807","post":[]}
  lxor row 5 mismatch: {"v":"achates-value/0.1","args":["0","-9223372036854775808"]}
    jvm:   {"v":"achates-value/0.1","ok":"-9223372036854775808","post":[]}
    model: {"v":"achates-value/0.1","ok":"0","post":[]}
  diff: 80 result(s), 0 kept from the store, 80 run; 0 kept result(s) differ from the fresh run
  conf: 125 result(s), 0 kept from the store, 125 run; 0 kept result(s) differ from the fresh run
  affected: 0 method(s) listed for the change; 0 named rows of the selection; 0 of those rows kept a result
  build: 4 result(s), 0 kept from the store, 4 run; 0 kept result(s) differ from the fresh run
  build: 4 package(s); the selection kept 0 and built 4; 0 failed in the fresh run; 0 kept result(s) differ from the fresh run
== plant: Planted.iadd added (no result changes, and every key moves)
  diff: 80 result(s), 0 kept from the store, 80 run; 0 kept result(s) differ from the fresh run
  conf: 125 result(s), 0 kept from the store, 125 run; 0 kept result(s) differ from the fresh run
  affected: 15 method(s) listed for the change; 15 named rows of the selection; 0 of those rows kept a result
  build: 4 result(s), 0 kept from the store, 4 run; 0 kept result(s) differ from the fresh run
  build: 4 package(s); the selection kept 0 and built 4; 0 failed in the fresh run; 0 kept result(s) differ from the fresh run
== plant: a set_option in Java/Result.lean (every module imports it)
  diff: 80 result(s), 0 kept from the store, 80 run; 0 kept result(s) differ from the fresh run
  conf: 125 result(s), 0 kept from the store, 125 run; 0 kept result(s) differ from the fresh run
  affected: 40 method(s) listed for the change; 40 named rows of the selection; 0 of those rows kept a result
  build: 4 result(s), 0 kept from the store, 4 run; 0 kept result(s) differ from the fresh run
  build: 4 package(s); the selection kept 0 and built 4; 0 failed in the fresh run; 0 kept result(s) differ from the fresh run
== plant: an instance added to Java/Result.lean
  diff: 80 result(s), 0 kept from the store, 80 run; 0 kept result(s) differ from the fresh run
  conf: 125 result(s), 0 kept from the store, 125 run; 0 kept result(s) differ from the fresh run
  affected: 40 method(s) listed for the change; 40 named rows of the selection; 0 of those rows kept a result
  build: 4 result(s), 0 kept from the store, 4 run; 0 kept result(s) differ from the fresh run
  build: 4 package(s); the selection kept 0 and built 4; 0 failed in the fresh run; 0 kept result(s) differ from the fresh run
== plant: the line of isub in the conformance runner
    jvm:   {"v":"achates-value/0.1","ok":1,"post":[]}
    model: {"v":"achates-value/0.1","ok":-1,"post":[]}
  isub row 8 mismatch: {"v":"achates-value/0.1","args":[0,1]}
    jvm:   {"v":"achates-value/0.1","ok":-1,"post":[]}
    model: {"v":"achates-value/0.1","ok":1,"post":[]}
  isub row 10 mismatch: {"v":"achates-value/0.1","args":[0,2147483647]}
    jvm:   {"v":"achates-value/0.1","ok":-2147483647,"post":[]}
    model: {"v":"achates-value/0.1","ok":2147483647,"post":[]}
    jvm:   {"v":"achates-value/0.1","ok":1,"post":[]}
    model: {"v":"achates-value/0.1","ok":-1,"post":[]}
  isub row 8 mismatch: {"v":"achates-value/0.1","args":[0,1]}
    jvm:   {"v":"achates-value/0.1","ok":-1,"post":[]}
    model: {"v":"achates-value/0.1","ok":1,"post":[]}
  isub row 10 mismatch: {"v":"achates-value/0.1","args":[0,2147483647]}
    jvm:   {"v":"achates-value/0.1","ok":-2147483647,"post":[]}
    model: {"v":"achates-value/0.1","ok":2147483647,"post":[]}
  diff: 80 result(s), 80 kept from the store, 0 run; 0 kept result(s) differ from the fresh run
  conf: 125 result(s), 0 kept from the store, 125 run; 0 kept result(s) differ from the fresh run
  affected: 0 method(s) listed for the change; 0 named rows of the selection; 0 of those rows kept a result
  build: 4 result(s), 4 kept from the store, 0 run; 0 kept result(s) differ from the fresh run
  build: 4 package(s); the selection kept 4 and built 0; 0 failed in the fresh run; 0 kept result(s) differ from the fresh run
== plant: Java.imul renamed (the packages that use it do not build)
error: Funs.lean:32:7: Unknown identifier `_root_.Java.imul`
error: Funs.lean:47:7: Unknown identifier `_root_.Java.imul`
error: Funs.lean:56:43: Unknown identifier `_root_.Java.imul`
error: Funs.lean:56:71: Unknown identifier `_root_.Java.imul`
error: Funs.lean:76:27: Unknown identifier `_root_.Java.imul`
Some required targets logged failures:
- Funs
error: build failed
value-vectors: lake build conformance failed (exit 1):
✖ [36/38] Building Conformance.Main (1.6s)
trace: .> LEAN_PATH=/home/wenye/projects/codetrans/achates/wt/C1-S2-f2/.achates-cache/review-scratch.c0mE7d/lean/.lake/build/lib/lean /cache/elan/toolchains/leanprover--lean4---v4.34.1/bin/lean /home/wenye/projects/codetrans/achates/wt/C1-S2-f2/.achates-cache/review-scratch.c0mE7d/lean/Conformance/Main.lean -o /home/wenye/projects/codetrans/achates/wt/C1-S2-f2/.achates-cache/review-scratch.c0mE7d/lean/.lake/build/lib/lean/Conformance/Main.olean -i /home/wenye/projects/codetrans/achates/wt/C1-S2-f2/.achates-cache/review-scratch.c0mE7d/lean/.lake/build/lib/lean/Conformance/Main.ilean -c /home/wenye/projects/codetrans/achates/wt/C1-S2-f2/.achates-cache/review-scratch.c0mE7d/lean/.lake/build/ir/Conformance/Main.c --setup /home/wenye/projects/codetrans/achates/wt/C1-S2-f2/.achates-cache/review-scratch.c0mE7d/lean/.lake/build/ir/Conformance/Main.setup.json --json
error: Conformance/Main.lean:85:48: Unknown identifier `Java.imul`
Some required targets logged failures:
- Conformance.Main
error: build failed

error: Funs.lean:32:7: Unknown identifier `_root_.Java.imul`
error: Funs.lean:47:7: Unknown identifier `_root_.Java.imul`
error: Funs.lean:56:43: Unknown identifier `_root_.Java.imul`
error: Funs.lean:56:71: Unknown identifier `_root_.Java.imul`
error: Funs.lean:76:27: Unknown identifier `_root_.Java.imul`
Some required targets logged failures:
- Funs
error: build failed
error: Funs.lean:32:7: Unknown identifier `_root_.Java.imul`
error: Funs.lean:47:7: Unknown identifier `_root_.Java.imul`
error: Funs.lean:56:43: Unknown identifier `_root_.Java.imul`
error: Funs.lean:56:71: Unknown identifier `_root_.Java.imul`
error: Funs.lean:76:27: Unknown identifier `_root_.Java.imul`
Some required targets logged failures:
- Funs
error: build failed
value-vectors: lake build conformance failed (exit 1):
✖ [36/38] Building Conformance.Main (1.8s)
trace: .> LEAN_PATH=/home/wenye/projects/codetrans/achates/wt/C1-S2-f2/.achates-cache/review-scratch.c0mE7d/lean/.lake/build/lib/lean /cache/elan/toolchains/leanprover--lean4---v4.34.1/bin/lean /home/wenye/projects/codetrans/achates/wt/C1-S2-f2/.achates-cache/review-scratch.c0mE7d/lean/Conformance/Main.lean -o /home/wenye/projects/codetrans/achates/wt/C1-S2-f2/.achates-cache/review-scratch.c0mE7d/lean/.lake/build/lib/lean/Conformance/Main.olean -i /home/wenye/projects/codetrans/achates/wt/C1-S2-f2/.achates-cache/review-scratch.c0mE7d/lean/.lake/build/lib/lean/Conformance/Main.ilean -c /home/wenye/projects/codetrans/achates/wt/C1-S2-f2/.achates-cache/review-scratch.c0mE7d/lean/.lake/build/ir/Conformance/Main.c --setup /home/wenye/projects/codetrans/achates/wt/C1-S2-f2/.achates-cache/review-scratch.c0mE7d/lean/.lake/build/ir/Conformance/Main.setup.json --json
error: Conformance/Main.lean:85:48: Unknown identifier `Java.imul`
Some required targets logged failures:
- Conformance.Main
error: build failed

error: Funs.lean:32:7: Unknown identifier `_root_.Java.imul`
error: Funs.lean:47:7: Unknown identifier `_root_.Java.imul`
error: Funs.lean:56:43: Unknown identifier `_root_.Java.imul`
error: Funs.lean:56:71: Unknown identifier `_root_.Java.imul`
error: Funs.lean:76:27: Unknown identifier `_root_.Java.imul`
Some required targets logged failures:
- Funs
error: build failed
  build: 4 result(s), 0 kept from the store, 4 run; 0 kept result(s) differ from the fresh run
  build: 4 package(s); the selection kept 0 and built 2; 2 failed in the fresh run; 0 kept result(s) differ from the fresh run
== plant: a fixture's source and class file changed (Arith.add)
  diff: 80 result(s), 72 kept from the store, 8 run; 0 kept result(s) differ from the fresh run
  conf: 125 result(s), 125 kept from the store, 0 run; 0 kept result(s) differ from the fresh run
  affected: 4 method(s) listed for the change; 4 named rows of the selection; 0 of those rows kept a result
  build: 4 result(s), 2 kept from the store, 2 run; 0 kept result(s) differ from the fresh run
  build: 4 package(s); the selection kept 2 and built 2; 0 failed in the fresh run; 0 kept result(s) differ from the fresh run
== plant: the code of the comparison changed (Diff.java)
  diff: 80 result(s), 0 kept from the store, 80 run; 0 kept result(s) differ from the fresh run
  conf: 125 result(s), 125 kept from the store, 0 run; 0 kept result(s) differ from the fresh run
  affected: 40 method(s) listed for the change; 40 named rows of the selection; 0 of those rows kept a result
keys: every result a selection kept is the result of a fresh run, for each planted change
```

### Gate and steps run again

One foreground `make gate`: **PASS, exit 0**, W596.2/1800 s,
C/f1561.6/2400.0 CPU s, Q4/1, f1.00. Every one of 108 check rows
and 85 review sets is ok: 61 fresh, 47 memoized, with no cap failure,
cancellation, limit end or rerun. The new K6 step passed, W16.3 s,
C14.2 s. The Gradle build was memoized.

Full IR (1,884), manifest (1,884) and Lean (9,732) goldens equal;
conformance 125/125; differential 14,157/14,157, 2,797,659 rows,
zero mismatch/error/timeout/crash; evidence 12,239/12,239, all 1,884
stored results equal; determinism 1,227 fixtures.

Host 1-minute load: 8.26 at start, sampled peak 33.22, 9.87 at end.
The peak is the largest progress sample, not a continuous maximum.

```text
started=2026-10-12 10:08:17 UTC
start_load=8.26 6.95 4.91 7/1079 118043
ended=2026-10-12 10:18:14 UTC
exit=0
end_load=9.87 17.54 12.46 2/1067 334463
```

The 22 non-review rows that ran again (including the content hash):

```text
content hash of the checkout
install the achates command
achates fixtures lint
achates fixtures build
achates fixtures list
no forbidden keyword in AchatesExec
mutation runner self-test
deep verdict judge self-test
make check-promise
lake build AchatesExec AchatesProof conformance
golden IR and Lean of the fixtures
JDK model closure (35 roots)
make check-roles
build of generated code
keys: the proof's reading of the reports
conformance --profile quick
determinism check (extract, lean twice, cmp)
near-miss quick (11 programs, all compilers)
diff --profile quick, fixtures + generated
evidence --all
coverage rule (achates coverage)
licenses of the public fixtures (achates licenses check)
```

The 39 review sets that ran again; the other 46 were memoized:

```text
review fixtures: M0-T5
review fixtures: M1-T1d
review fixtures: M2-S1
review fixtures: M2-T1a
review fixtures: M2-T1d
review fixtures: M2-T1e
review fixtures: M3-T12
review fixtures: M3-T13a
review fixtures: M3-T1a
review fixtures: M3-T1c
review fixtures: M3-T3a
review fixtures: M3-T3b
review fixtures: M3-T3c
review fixtures: M4-F2
review fixtures: M4-F4
review fixtures: M4
review fixtures: M4-T15a
review fixtures: M4-T15b
review fixtures: M4-T16b
review fixtures: M4-T1a
review fixtures: M4-T1c
review fixtures: M4-T1d
review fixtures: M4-T2a
review fixtures: M4-T2b
review fixtures: M4-T3a
review fixtures: M4-T3b
review fixtures: M4-T6
review fixtures: M4-T8e
review fixtures: M5-F4
review fixtures: M5-t0warm
review fixtures: M5-T10a
review fixtures: M5-T10b-port
review fixtures: M5-T1-f2
review fixtures: M5-T2a
review fixtures: M5-T2d
review fixtures: M5-T7b
review fixtures: M5-T8-f1
review fixtures: M5-cpubudget
review fixtures: M5-T10b
```

The complete gate table, quota and probe readings are in `docs/runs/M5.md`,
"C1-S2-f2 — closed keys proof reading and completed acceptance". Task Done;
review requested in `docs/reviews/C1-S2-f2.md` on `main...C1-S2-f2`.

Completion foreground `make t0`: PASS, exit 0, W9.7 s,
C/f11.0/240.0 CPU s, Q4/1, f1.00. Completion commit also uses the
normal T0 hook; no push or merge by this builder.

## Round 1 repair: F1 and F2 (2026-10-12)

F1 closes the whole stdout reading. Outside the named header, anchored
rows and primary totals, only an exact profile title before the header
and an exact detailed timeout/batch totals line after the primary totals
are allowed, once each. A row, near-row, blank or unrecognized line
elsewhere is refused with the report path and original line. Existing
row counts, memoized counts, identity joins and compared columns stay.

F2 keys K6 on the entire source block of the keys proof, including the
function that extracts it. This includes keys_expect and keys_count and
any future helper regardless of its name, without a maintained callee
list. The self-test mutates each declared function of the block and
adds a newly named helper; every mutation must move the proof-text key.
Captured-text tests also exercise rows before the header, immediately
after totals and at EOF, arbitrary preambles/suffixes, and misplaced or
repeated detailed totals, for both reports. No fixture changes.

Repair acceptance will be recorded below after the implementation commit.

## Round-1 F1/F2 repair acceptance on `143a3850`

Each acceptance command ran once in the foreground, one after another,
in the directed order. No --power run, gate repeat, load wait, resource
change or fixture edit. The implementation's explicit T0 passed
(W10.1 s, C/f11.4/240.0 s); its normal commit hook passed
(W10.2 s, C/f11.5/240.0 s), Q4/1 and f1.00 in both.

### Self-test, then the unchanged reviewer set alone

Self-test PASS, exit 0: 333 ok checks, 59 keys-reading checks (35 added
for the repair). Bash time W120.041 s, user69.593 s + sys21.227 s.
All keys-reading lines, including how F2 is checked:

```text
self-test ok: keys reading: today differential names two rows by method (unit), one kept
self-test ok: keys reading: inserted differential column refused
self-test ok: keys reading: M3 six-column differential refused
self-test ok: keys reading: missing differential row refused against totals
self-test ok: keys reading: duplicate differential name refused
self-test ok: keys reading: stray line inside differential table refused
self-test ok: keys reading: kept differential count must equal memoized total
self-test ok: keys reading: repeated header refused
self-test ok: keys reading: moved column refused
self-test ok: keys reading: kept and fresh wall times may differ
self-test ok: keys reading: not run differs in one kept result
self-test ok: keys reading: stop fail differs in one kept result
self-test ok: keys reading: fresh name absent from selection refused
self-test ok: keys reading: selection name absent from fresh refused even when run
self-test ok: keys reading: kept name absent from fresh refused
self-test ok: keys reading: base and fresh names checked both ways
self-test ok: keys reading: listed method without a selection row refused
self-test ok: keys reading: affected names its matched rows and kept count
self-test ok: keys reading: another build verb refused
self-test ok: keys reading: build package names compare across run directories
self-test ok: keys reading: build package name absent from fresh refused
self-test ok: keys reading: today conformance reads every result column except wall times
self-test ok: keys reading: inserted conformance column refused
self-test ok: keys reading: missing conformance row refused
self-test ok: keys reading: diff row before table refused
self-test ok: keys reading: diff row after table refused
self-test ok: keys reading: diff row last table refused
self-test ok: keys reading: diff unrecognized preamble [stderr: unexpected detail] refused
self-test ok: keys reading: diff unrecognized suffix [stderr: unexpected detail] refused
self-test ok: keys reading: diff unrecognized preamble [] refused
self-test ok: keys reading: diff unrecognized suffix [] refused
self-test ok: keys reading: diff unrecognized preamble [diff, profile smoke trailing text] refused
self-test ok: keys reading: diff unrecognized suffix [diff, profile smoke trailing text] refused
self-test ok: keys reading: diff detailed totals before header refused
self-test ok: keys reading: diff repeated detailed totals refused
self-test ok: keys reading: conf row before table refused
self-test ok: keys reading: conf row after table refused
self-test ok: keys reading: conf row last table refused
self-test ok: keys reading: conf unrecognized preamble [stderr: unexpected detail] refused
self-test ok: keys reading: conf unrecognized suffix [stderr: unexpected detail] refused
self-test ok: keys reading: conf unrecognized preamble [] refused
self-test ok: keys reading: conf unrecognized suffix [] refused
self-test ok: keys reading: conf unrecognized preamble [diff, profile smoke trailing text] refused
self-test ok: keys reading: conf unrecognized suffix [diff, profile smoke trailing text] refused
self-test ok: keys reading: conf detailed totals before header refused
self-test ok: keys reading: conf repeated detailed totals refused
self-test ok: keys reading: K6 key moves with proof function keys_proof_text
self-test ok: keys reading: K6 key moves with proof function keys_rows
self-test ok: keys reading: K6 key moves with proof function keys_stale
self-test ok: keys reading: K6 key moves with proof function keys_changed
self-test ok: keys reading: K6 key moves with proof function keys_count
self-test ok: keys reading: K6 key moves with proof function keys_affected
self-test ok: keys reading: K6 key moves with proof function keys_reading
self-test ok: keys reading: K6 key moves with proof function keys_runs
self-test ok: keys reading: K6 key moves with proof function keys_expect
self-test ok: keys reading: K6 key moves with proof function keys_plant
self-test ok: keys reading: K6 key moves with proof function keys_replace
self-test ok: keys reading: K6 key moves with proof function prove_keys
self-test ok: keys reading: K6 key includes a newly added proof helper automatically
self-test: all ok
```

`bash tests/fixtures/review/C1-S2-f2/run.sh .`: PASS, exit 0,
93 ok / zero failed, W1.598 s, user0.671 s + sys1.023 s.
The set is unchanged from reviewer commit ef84fdd2. Final lines:

```text
== 4. not looser than M3's reading on conformance reports (which M3 read right): wherever M3's comparison fails, the new one fails
   ok: 80 variants: 0 where M3's reading refuses and the new reading passes
   ok: the differential's M3 form: refused (3 of 3), so never passed where M3's would fail
== 5. F2: the gate step's key (K6) moves with every function the step runs
   ok: the step's key evaluates on a copy (78e060c6c5158ae6491fa3a04ce9bb27686db6cf6fe80ba636d3a728a0875fa9)
   ok: keys_reading changed (one no-op command): the step's key moves
   ok: keys_count changed (one no-op command): the step's key moves
   ok: keys_expect changed (one no-op command): the step's key moves
   ok: keys_rows changed (one no-op command): the step's key moves
   ok: keys_stale changed (one no-op command): the step's key moves
== 0 failure(s)
C1-S2-f2 review: all ok
```

### Measured reading and planted old reader

Reading PASS, exit 0, **13.857687 judged CPU s**, below the unchanged
40 s stop; raw equals judged, W7.509300 s, f1.00. Cgroup-v2 usage_usec
around the whole command, with the existing probe just before and after;
probe CPU outside that interval; quiet CPU 1.906 s, four quota cores.
Output, measurement and probe rows:

```text
keys reading: base.diff: 8 result(s), 0 kept
keys reading: base.conf: 1 result(s), 0 kept
keys reading: sel.diff: 8 result(s), 8 kept
keys reading: sel.conf: 1 result(s), 1 kept
keys reading: fresh.diff: 8 result(s), 0 kept
keys reading: fresh.conf: 1 result(s), 0 kept
  diff: 8 result(s), 8 kept from the store, 0 run; 0 kept result(s) differ from the fresh run
  conf: 1 result(s), 1 kept from the store, 0 run; 0 kept result(s) differ from the fresh run
keys reading: all ok
exit=0 wall_us=7509300 raw_cpu_us=13857687 factor_milli=1000 judged_cpu_s=13.857687
1791802547646493 1791802548771714 1641 1641000 1000
1791802556283354 1791802557389448 1635 1635000 1000
```

The only working-tree plant changed the differential identity to
`name=$7 " " $8`. It failed with exit 1 and seven stale kept differential
rows. Restored scripts/gate.sh to repair HEAD before the full proof;
`git diff --exit-code -- scripts/gate.sh` passed. Plant output:

```text
keys reading: base.diff: 8 result(s), 0 kept
keys reading: base.conf: 1 result(s), 0 kept
keys reading: sel.diff: 8 result(s), 8 kept
keys reading: sel.conf: 1 result(s), 1 kept
keys reading: fresh.diff: 8 result(s), 0 kept
keys reading: fresh.conf: 1 result(s), 0 kept
NAMES: diff: 32 7: selection only
STALE: 32 7: kept, and absent from the fresh run
NAMES: diff: 23 5: selection only
STALE: 23 5: kept, and absent from the fresh run
NAMES: diff: 23 4: selection only
STALE: 23 4: kept, and absent from the fresh run
NAMES: diff: 175 6: selection only
STALE: 175 6: kept, and absent from the fresh run
NAMES: diff: 29 11: selection only
STALE: 29 11: kept, and absent from the fresh run
NAMES: diff: 32 8: selection only
STALE: 32 8: kept, and absent from the fresh run
NAMES: diff: 24 7: selection only
STALE: 24 7: kept, and absent from the fresh run
NAMES: diff: 34 5: fresh only
NAMES: diff: 26 5: fresh only
NAMES: diff: 32 9: fresh only
NAMES: diff: 161 8: fresh only
NAMES: diff: 26 9: fresh only
NAMES: diff: 20 5: fresh only
NAMES: diff: 31 4: fresh only
  diff: 8 result(s), 8 kept from the store, 0 run; 7 kept result(s) differ from the fresh run
  conf: 1 result(s), 1 kept from the store, 0 run; 0 kept result(s) differ from the fresh run
wall=7.209 user=13.249 sys=1.324
plant_exit=1
```

### Full --prove-keys alone

PASS, exit 0, W645.958 s, user1090.598 s + sys281.620 s
(U+S1372.218 s, not a cgroup/probe reading). Base unchanged: 80 methods,
125 operations, four packages. All nine plants zero differing kept
results; isub 80 kept; Arith.add 72 kept / eight run; every affected
method names selection rows. Expected mismatch diagnostics under the
changed-operation plants and build failures under the renamed imul
plant are preserved verbatim. Complete output:

```text
keys: scratch copy /home/wenye/projects/codetrans/achates/wt/C1-S2-f2/.achates-cache/review-scratch.UhsrP0
keys: the unchanged tree: 80 method(s), 125 operation(s), 4 package(s)
== plant: Java.iadd changed (used by methods; results change)
    model: {"v":"achates-value/0.1","ok":"-6","post":[]}
  spec.CallChain#mixedChain(I)J (ecj/java/spec/CallChain) row 4 mismatch: {"v":"achates-value/0.1","args":[2]}
    jvm:   {"v":"achates-value/0.1","ok":"10","post":[]}
    model: {"v":"achates-value/0.1","ok":"9","post":[]}
  spec.CallChain#mixedChain(I)J (ecj/java/spec/CallChain) row 5 mismatch: {"v":"achates-value/0.1","args":[-2]}
    jvm:   {"v":"achates-value/0.1","ok":"-10","post":[]}
    model: {"v":"achates-value/0.1","ok":"-11","post":[]}
  spec.CallChain#mixedChain(I)J (ecj/java/spec/CallChain): 60 mismatch(es) in all
    jvm:   {"v":"achates-value/0.1","ok":-2147483521,"post":[]}
    model: {"v":"achates-value/0.1","ok":2147483519,"post":[]}
  iinc row 4 mismatch: {"v":"achates-value/0.1","args":[2147483647,32767]}
    jvm:   {"v":"achates-value/0.1","ok":-2147450882,"post":[]}
    model: {"v":"achates-value/0.1","ok":2147450880,"post":[]}
  iinc row 5 mismatch: {"v":"achates-value/0.1","args":[-2147483648,-1]}
    jvm:   {"v":"achates-value/0.1","ok":2147483647,"post":[]}
    model: {"v":"achates-value/0.1","ok":-2147483647,"post":[]}
    model: {"v":"achates-value/0.1","ok":"-6","post":[]}
  spec.CallChain#mixedChain(I)J (ecj/java/spec/CallChain) row 4 mismatch: {"v":"achates-value/0.1","args":[2]}
    jvm:   {"v":"achates-value/0.1","ok":"10","post":[]}
    model: {"v":"achates-value/0.1","ok":"9","post":[]}
  spec.CallChain#mixedChain(I)J (ecj/java/spec/CallChain) row 5 mismatch: {"v":"achates-value/0.1","args":[-2]}
    jvm:   {"v":"achates-value/0.1","ok":"-10","post":[]}
    model: {"v":"achates-value/0.1","ok":"-11","post":[]}
  spec.CallChain#mixedChain(I)J (ecj/java/spec/CallChain): 60 mismatch(es) in all
    jvm:   {"v":"achates-value/0.1","ok":-2147483521,"post":[]}
    model: {"v":"achates-value/0.1","ok":2147483519,"post":[]}
  iinc row 4 mismatch: {"v":"achates-value/0.1","args":[2147483647,32767]}
    jvm:   {"v":"achates-value/0.1","ok":-2147450882,"post":[]}
    model: {"v":"achates-value/0.1","ok":2147450880,"post":[]}
  iinc row 5 mismatch: {"v":"achates-value/0.1","args":[-2147483648,-1]}
    jvm:   {"v":"achates-value/0.1","ok":2147483647,"post":[]}
    model: {"v":"achates-value/0.1","ok":-2147483647,"post":[]}
  diff: 80 result(s), 0 kept from the store, 80 run; 0 kept result(s) differ from the fresh run
  conf: 125 result(s), 0 kept from the store, 125 run; 0 kept result(s) differ from the fresh run
  affected: 15 method(s) listed for the change; 15 named rows of the selection; 0 of those rows kept a result
  build: 4 result(s), 0 kept from the store, 4 run; 0 kept result(s) differ from the fresh run
  build: 4 package(s); the selection kept 0 and built 4; 0 failed in the fresh run; 0 kept result(s) differ from the fresh run
== plant: Java.lxor changed (no method here uses it, and the keys do not ask)
    jvm:   {"v":"achates-value/0.1","ok":"0","post":[]}
    model: {"v":"achates-value/0.1","ok":"-9223372036854775808","post":[]}
  lxor row 4 mismatch: {"v":"achates-value/0.1","args":["9223372036854775807","9223372036854775807"]}
    jvm:   {"v":"achates-value/0.1","ok":"0","post":[]}
    model: {"v":"achates-value/0.1","ok":"9223372036854775807","post":[]}
  lxor row 5 mismatch: {"v":"achates-value/0.1","args":["0","-9223372036854775808"]}
    jvm:   {"v":"achates-value/0.1","ok":"-9223372036854775808","post":[]}
    model: {"v":"achates-value/0.1","ok":"0","post":[]}
    jvm:   {"v":"achates-value/0.1","ok":"0","post":[]}
    model: {"v":"achates-value/0.1","ok":"-9223372036854775808","post":[]}
  lxor row 4 mismatch: {"v":"achates-value/0.1","args":["9223372036854775807","9223372036854775807"]}
    jvm:   {"v":"achates-value/0.1","ok":"0","post":[]}
    model: {"v":"achates-value/0.1","ok":"9223372036854775807","post":[]}
  lxor row 5 mismatch: {"v":"achates-value/0.1","args":["0","-9223372036854775808"]}
    jvm:   {"v":"achates-value/0.1","ok":"-9223372036854775808","post":[]}
    model: {"v":"achates-value/0.1","ok":"0","post":[]}
  diff: 80 result(s), 0 kept from the store, 80 run; 0 kept result(s) differ from the fresh run
  conf: 125 result(s), 0 kept from the store, 125 run; 0 kept result(s) differ from the fresh run
  affected: 0 method(s) listed for the change; 0 named rows of the selection; 0 of those rows kept a result
  build: 4 result(s), 0 kept from the store, 4 run; 0 kept result(s) differ from the fresh run
  build: 4 package(s); the selection kept 0 and built 4; 0 failed in the fresh run; 0 kept result(s) differ from the fresh run
== plant: Planted.iadd added (no result changes, and every key moves)
  diff: 80 result(s), 0 kept from the store, 80 run; 0 kept result(s) differ from the fresh run
  conf: 125 result(s), 0 kept from the store, 125 run; 0 kept result(s) differ from the fresh run
  affected: 15 method(s) listed for the change; 15 named rows of the selection; 0 of those rows kept a result
  build: 4 result(s), 0 kept from the store, 4 run; 0 kept result(s) differ from the fresh run
  build: 4 package(s); the selection kept 0 and built 4; 0 failed in the fresh run; 0 kept result(s) differ from the fresh run
== plant: a set_option in Java/Result.lean (every module imports it)
  diff: 80 result(s), 0 kept from the store, 80 run; 0 kept result(s) differ from the fresh run
  conf: 125 result(s), 0 kept from the store, 125 run; 0 kept result(s) differ from the fresh run
  affected: 40 method(s) listed for the change; 40 named rows of the selection; 0 of those rows kept a result
  build: 4 result(s), 0 kept from the store, 4 run; 0 kept result(s) differ from the fresh run
  build: 4 package(s); the selection kept 0 and built 4; 0 failed in the fresh run; 0 kept result(s) differ from the fresh run
== plant: an instance added to Java/Result.lean
  diff: 80 result(s), 0 kept from the store, 80 run; 0 kept result(s) differ from the fresh run
  conf: 125 result(s), 0 kept from the store, 125 run; 0 kept result(s) differ from the fresh run
  affected: 40 method(s) listed for the change; 40 named rows of the selection; 0 of those rows kept a result
  build: 4 result(s), 0 kept from the store, 4 run; 0 kept result(s) differ from the fresh run
  build: 4 package(s); the selection kept 0 and built 4; 0 failed in the fresh run; 0 kept result(s) differ from the fresh run
== plant: the line of isub in the conformance runner
    jvm:   {"v":"achates-value/0.1","ok":1,"post":[]}
    model: {"v":"achates-value/0.1","ok":-1,"post":[]}
  isub row 8 mismatch: {"v":"achates-value/0.1","args":[0,1]}
    jvm:   {"v":"achates-value/0.1","ok":-1,"post":[]}
    model: {"v":"achates-value/0.1","ok":1,"post":[]}
  isub row 10 mismatch: {"v":"achates-value/0.1","args":[0,2147483647]}
    jvm:   {"v":"achates-value/0.1","ok":-2147483647,"post":[]}
    model: {"v":"achates-value/0.1","ok":2147483647,"post":[]}
    jvm:   {"v":"achates-value/0.1","ok":1,"post":[]}
    model: {"v":"achates-value/0.1","ok":-1,"post":[]}
  isub row 8 mismatch: {"v":"achates-value/0.1","args":[0,1]}
    jvm:   {"v":"achates-value/0.1","ok":-1,"post":[]}
    model: {"v":"achates-value/0.1","ok":1,"post":[]}
  isub row 10 mismatch: {"v":"achates-value/0.1","args":[0,2147483647]}
    jvm:   {"v":"achates-value/0.1","ok":-2147483647,"post":[]}
    model: {"v":"achates-value/0.1","ok":2147483647,"post":[]}
  diff: 80 result(s), 80 kept from the store, 0 run; 0 kept result(s) differ from the fresh run
  conf: 125 result(s), 0 kept from the store, 125 run; 0 kept result(s) differ from the fresh run
  affected: 0 method(s) listed for the change; 0 named rows of the selection; 0 of those rows kept a result
  build: 4 result(s), 4 kept from the store, 0 run; 0 kept result(s) differ from the fresh run
  build: 4 package(s); the selection kept 4 and built 0; 0 failed in the fresh run; 0 kept result(s) differ from the fresh run
== plant: Java.imul renamed (the packages that use it do not build)
error: Funs.lean:32:7: Unknown identifier `_root_.Java.imul`
error: Funs.lean:47:7: Unknown identifier `_root_.Java.imul`
error: Funs.lean:56:43: Unknown identifier `_root_.Java.imul`
error: Funs.lean:56:71: Unknown identifier `_root_.Java.imul`
error: Funs.lean:76:27: Unknown identifier `_root_.Java.imul`
Some required targets logged failures:
- Funs
error: build failed
value-vectors: lake build conformance failed (exit 1):
✖ [36/38] Building Conformance.Main (1.7s)
trace: .> LEAN_PATH=/home/wenye/projects/codetrans/achates/wt/C1-S2-f2/.achates-cache/review-scratch.UhsrP0/lean/.lake/build/lib/lean /cache/elan/toolchains/leanprover--lean4---v4.34.1/bin/lean /home/wenye/projects/codetrans/achates/wt/C1-S2-f2/.achates-cache/review-scratch.UhsrP0/lean/Conformance/Main.lean -o /home/wenye/projects/codetrans/achates/wt/C1-S2-f2/.achates-cache/review-scratch.UhsrP0/lean/.lake/build/lib/lean/Conformance/Main.olean -i /home/wenye/projects/codetrans/achates/wt/C1-S2-f2/.achates-cache/review-scratch.UhsrP0/lean/.lake/build/lib/lean/Conformance/Main.ilean -c /home/wenye/projects/codetrans/achates/wt/C1-S2-f2/.achates-cache/review-scratch.UhsrP0/lean/.lake/build/ir/Conformance/Main.c --setup /home/wenye/projects/codetrans/achates/wt/C1-S2-f2/.achates-cache/review-scratch.UhsrP0/lean/.lake/build/ir/Conformance/Main.setup.json --json
error: Conformance/Main.lean:85:48: Unknown identifier `Java.imul`
Some required targets logged failures:
- Conformance.Main
error: build failed

error: Funs.lean:32:7: Unknown identifier `_root_.Java.imul`
error: Funs.lean:47:7: Unknown identifier `_root_.Java.imul`
error: Funs.lean:56:43: Unknown identifier `_root_.Java.imul`
error: Funs.lean:56:71: Unknown identifier `_root_.Java.imul`
error: Funs.lean:76:27: Unknown identifier `_root_.Java.imul`
Some required targets logged failures:
- Funs
error: build failed
error: Funs.lean:32:7: Unknown identifier `_root_.Java.imul`
error: Funs.lean:47:7: Unknown identifier `_root_.Java.imul`
error: Funs.lean:56:43: Unknown identifier `_root_.Java.imul`
error: Funs.lean:56:71: Unknown identifier `_root_.Java.imul`
error: Funs.lean:76:27: Unknown identifier `_root_.Java.imul`
Some required targets logged failures:
- Funs
error: build failed
value-vectors: lake build conformance failed (exit 1):
✖ [36/38] Building Conformance.Main (1.7s)
trace: .> LEAN_PATH=/home/wenye/projects/codetrans/achates/wt/C1-S2-f2/.achates-cache/review-scratch.UhsrP0/lean/.lake/build/lib/lean /cache/elan/toolchains/leanprover--lean4---v4.34.1/bin/lean /home/wenye/projects/codetrans/achates/wt/C1-S2-f2/.achates-cache/review-scratch.UhsrP0/lean/Conformance/Main.lean -o /home/wenye/projects/codetrans/achates/wt/C1-S2-f2/.achates-cache/review-scratch.UhsrP0/lean/.lake/build/lib/lean/Conformance/Main.olean -i /home/wenye/projects/codetrans/achates/wt/C1-S2-f2/.achates-cache/review-scratch.UhsrP0/lean/.lake/build/lib/lean/Conformance/Main.ilean -c /home/wenye/projects/codetrans/achates/wt/C1-S2-f2/.achates-cache/review-scratch.UhsrP0/lean/.lake/build/ir/Conformance/Main.c --setup /home/wenye/projects/codetrans/achates/wt/C1-S2-f2/.achates-cache/review-scratch.UhsrP0/lean/.lake/build/ir/Conformance/Main.setup.json --json
error: Conformance/Main.lean:85:48: Unknown identifier `Java.imul`
Some required targets logged failures:
- Conformance.Main
error: build failed

error: Funs.lean:32:7: Unknown identifier `_root_.Java.imul`
error: Funs.lean:47:7: Unknown identifier `_root_.Java.imul`
error: Funs.lean:56:43: Unknown identifier `_root_.Java.imul`
error: Funs.lean:56:71: Unknown identifier `_root_.Java.imul`
error: Funs.lean:76:27: Unknown identifier `_root_.Java.imul`
Some required targets logged failures:
- Funs
error: build failed
  build: 4 result(s), 0 kept from the store, 4 run; 0 kept result(s) differ from the fresh run
  build: 4 package(s); the selection kept 0 and built 2; 2 failed in the fresh run; 0 kept result(s) differ from the fresh run
== plant: a fixture's source and class file changed (Arith.add)
  diff: 80 result(s), 72 kept from the store, 8 run; 0 kept result(s) differ from the fresh run
  conf: 125 result(s), 125 kept from the store, 0 run; 0 kept result(s) differ from the fresh run
  affected: 4 method(s) listed for the change; 4 named rows of the selection; 0 of those rows kept a result
  build: 4 result(s), 2 kept from the store, 2 run; 0 kept result(s) differ from the fresh run
  build: 4 package(s); the selection kept 2 and built 2; 0 failed in the fresh run; 0 kept result(s) differ from the fresh run
== plant: the code of the comparison changed (Diff.java)
  diff: 80 result(s), 0 kept from the store, 80 run; 0 kept result(s) differ from the fresh run
  conf: 125 result(s), 125 kept from the store, 0 run; 0 kept result(s) differ from the fresh run
  affected: 40 method(s) listed for the change; 40 named rows of the selection; 0 of those rows kept a result
keys: every result a selection kept is the result of a fresh run, for each planted change
wall=645.958 user=1090.598 sys=281.620
prove_exit=0
```

### One make gate

PASS, exit 0, W607.0/1800 s, C/f1641.0/2400.0 CPU s, Q4/1, f1.00.
All 109 check rows / 86 review sets ok: 69 fresh, 40 memoized. No cap
failure, cancellation or limit end. Wall above the 600 s budget is a
normal PASS under the CPU share, not a budget-only exception. Not rerun.
Host 1-minute load 5.55 at start, 6.46 at end. Full table and probe
readings: docs/runs/M5.md, "C1-S2-f2 — round-1 F1/F2 repair acceptance".

Full goldens equal (1,884 IR, 1,884 manifests, 9,732 Lean), conformance
125/125, differential 14,157/14,157 and 2,797,659 rows (all memoized),
zero mismatch/error; evidence 12,239/12,239, all 1,884 stored results
equal; determinism 1,227 fixtures. K6 ran again and passed, W13.7 s /
13.3 own CPU s. The new review set ran and passed all 93 checks in the
gate, W2.6 s / 1.8 own CPU s. Fresh table rows (the rest were memo hits):

```text
content hash of the checkout                 ok                  2.2        -        -
install the achates command                  ok                  0.2   1795.6      0.3
achates fixtures lint                        ok                  0.5   1793.4      0.7
achates fixtures build                       ok                  2.1   1792.8      3.7
achates fixtures list                        ok                  0.9   1790.6      1.1
no forbidden keyword in AchatesExec          ok                  0.0   1789.6      0.0
mutation runner self-test                    ok                 11.4   1789.6     27.1
deep verdict judge self-test                 ok                  1.0   1778.2      2.3
make check-promise                           ok                  0.0   1777.1      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1796.4      0.0
golden IR and Lean of the fixtures           ok                  4.0   1277.7      4.4
JDK model closure (35 roots)                 ok                  2.6   1271.8      1.8
make check-roles                             ok                  0.7   1302.8      0.3
review fixtures: C1-S2-f2                    ok                  2.6   1354.2      1.8     none      1.8         0/0ms
review fixtures: M1-S1                       ok                 27.9   1393.9     20.2     1.00     20.2         0/0ms
review fixtures: M1-T1d                      ok                 27.4   1444.1     23.5
review fixtures: M2-S1                       ok                 65.5   1531.4     42.1
review fixtures: M2-T1a                      ok                 47.7   1651.8     33.9
review fixtures: M2-T1d                      ok                 39.9   1484.1     36.3
review fixtures: M2-T1e                      ok                 40.1   1524.4     31.7
review fixtures: M2-T6a                      ok                 26.9   1351.0     22.6     1.00     22.6         0/0ms
review fixtures: M3-D2spike                  ok                 50.7   1462.8     40.1     1.00     40.1         0/0ms
review fixtures: M3-S1                       ok                 21.8   1337.9     20.9     1.00     20.9         0/0ms
review fixtures: M3-T12                      ok                 86.5   1696.6     22.6     1.00     22.6         0/0ms
review fixtures: M3-T13a                     ok                 43.3   1431.8     25.8     1.00     25.8         0/0ms
review fixtures: M3-T18                      ok                  0.5   1269.3      0.3     none      0.3         0/0ms
review fixtures: M3-T1a                      ok                 27.5   1378.7     35.9
review fixtures: M3-T1c                      ok                 22.4   1329.2     26.5     1.00     26.5         0/0ms
review fixtures: M3-T3a                      ok                 30.5   1384.8     23.6
review fixtures: M3-T3b                      ok                 31.4   1416.5     37.2     1.00     37.2         0/0ms
review fixtures: M3-T3c                      ok                 79.4   1651.7     44.6
review fixtures: M3-T6                       ok                 33.7   1465.6     27.8     1.00     27.8         0/0ms
review fixtures: M4-F2                       ok                 12.1   1299.5      9.9
review fixtures: M4-F4                       ok                 27.8   1365.8     19.2
review fixtures: M4                          ok                 11.3   1283.4      8.3
review fixtures: M4-T15a                     ok                  9.1   1279.7      6.9
review fixtures: M4-T15b                     ok                 12.2   1301.9      9.0
review fixtures: M4-T16b                     ok                  9.2   1287.2      7.2
review fixtures: M4-T1a                      ok                  5.2   1273.6      4.8
review fixtures: M4-T1c                      ok                  9.4   1289.3      7.4
review fixtures: M4-T1d                      ok                 31.3   1351.5     22.7
review fixtures: M4-T2a                      ok                 38.0   1388.2     25.2
review fixtures: M4-T2b                      ok                 64.1   1490.6     36.8
review fixtures: M4-T3a                      ok                 32.9   1411.8     24.3     1.00     24.3         0/0ms
review fixtures: M4-T3b                      ok                  8.9   1292.6      6.9     none      6.9         0/0ms
review fixtures: M4-T6                       ok                 21.9   1316.0     16.1
review fixtures: M4-T8e                      ok                 44.5   1696.6     29.1
review fixtures: M5-F3a                      ok                 32.1   1426.2     23.4     1.00     23.4         0/0ms
review fixtures: M5-F4                       ok                 78.4   1609.9     44.5
review fixtures: M5-t0warm                   ok                 10.0   1284.5      2.7     1.00      2.7         0/0ms
review fixtures: M5-T10a                     ok                 72.1   1572.1     25.4     1.00     25.4         0/0ms
review fixtures: M5-T10b-port                ok                 20.5   1350.1     15.9     1.00     15.9         0/0ms
review fixtures: M5-T1d-d3                   ok                 20.3   1320.0     14.1     1.00     14.1         0/0ms
review fixtures: M5-T1-f2                    ok                 20.6   1323.9     13.5
review fixtures: M5-T2a                      ok                 44.5   1696.5     32.9
review fixtures: M5-T2d                      ok                  9.1   1293.9      7.1
review fixtures: M5-T7b                      ok                  0.2   1269.3      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  4.6   1274.3      4.1     none      4.1         0/0ms
build of generated code                      ok                 80.3   1696.7     87.2
keys: the proof's reading of the reports     ok                 13.7   1306.5     13.3
conformance --profile quick                  ok                  9.0   1499.9      7.1
determinism check (extract, lean twice, cmp) ok                 79.3   1603.9     44.1
near-miss quick (11 programs, all compilers) ok                  1.1   1270.4      1.0
diff --profile quick, fixtures + generated   ok                 81.6   1616.2    140.1
evidence --all                               ok                 71.3   1534.3    110.5
coverage rule (achates coverage)             ok                  1.7   1789.7      1.5
licenses of the public fixtures (achates licenses check) ok                  5.1   1789.6      4.2
review fixtures: M5-cpubudget                ok                 51.8   1263.0     31.8     none     31.8         0/0ms
review fixtures: M5-T10b                     ok                 70.0   1264.0     44.6     none     44.6         0/0ms
total ok wall=607.0 budget=600 limit=1800.0 C=1641.0 f=1.00 judged=1641.0 Q=4/1 S=2400.0 (wall over the budget)
```

Done line retained and repair completion added to STATUS.md. Round 2
requested for F1 and F2 in docs/reviews/C1-S2-f2.md, main...C1-S2-f2,
decision "C1-S2-f2" and the note's section 6. Reviewer verdict then
operator merge gate remain; no push.

Completion's explicit `make t0`: PASS, W10.4/180 s,
C/f11.3/240.0 CPU s, Q4/1, f1.00, every row ok. Acceptance commit
uses the normal hook again; no hook bypass.
