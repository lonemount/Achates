# M5-mutdeep-f2: K5d's differential stops before its second planted result

Builder, 2026-10-15, resumed 6988ecc9. Not Done.

The operator's own-setup clarification was followed. Three small repairs
were committed separately, each after foreground T0 and with the ordinary
hook: 6f7da5ca supplies --out from RunCatalog's fixture-build builder;
a9d6b09d makes P3's own bound 32..33 (the fixture grammar requires two
values); 44f604af connects that output to the private tree's build/fixtures,
which K5a–c's unchanged tier-form differential and evidence consume.
No producer, rule, assertion, comparison, guard, catalog, W or approved
expected row changed. The two earlier setup attempts remain records.

## The resumed real-tree case

New scratch: /var/tmp/m5-f2-K5-prepared.rvymn1zd. A and B built by C13
before the case, CLI sources restored before starting it. Every target
command runs in the unchanged ABI6 domain, with the session's store denied,
a private scratch store, named working directory and owner environment.
Compilation gives absolute explicit class/source/output paths. The real
container ACHATES_CACHE stays unchanged for Gradle, T0 and the hook.

The unvalidated archived driver was restored and completed before the
case. K5a–c use the approved conformance smoke form and tier differential
at smoke and evidence at its default profile, selecting only P3; their
default generated set is unchanged. K5d uses RunCatalog's own conformance,
diffCommand/mutantDiff and evidence patchSuiteCommand builders, selecting
P3, with its empty upper and copied lower. Its already-prepared fixture
output is reused; it runs the three suite lines. The code had not run K5d
before this case. No switch to form (2) exists.

K5a and K5b each show all six intended outcomes:

- W operation: FAIL, 20 mismatches/60 rows, no timeout;
- S operation: FAIL, one model timeout/one row, no crash;
- W method: FAIL, 58 mismatches/60 rows, no timeout;
- S method: FAIL, one model timeout/one row, no crash;
- throwing witness: the named exception;
- sleeping witness: did not finish within the unchanged 20-second limit.

The differential's default generated set also runs: 4,223 methods in
16 units, 110 fail and 1,616 mismatches/190,630 rows, one model timeout,
no crash. These are counts of this run, never fixed expectations.

K5b's rows match A's, its fresh store matches under K4's named time-line
normalization, and no A-against-A fallback runs. K5c's copy adds no entry
and preserves every entry of A's store. Each guard passes before K5d.
Per-phase wall/container CPU seconds:

| phase | wall | CPU |
|---|---:|---:|
| K5a | 147.244946 | 327.457464 |
| K5b | 147.186810 | 326.174394 |
| K5c | 79.433628 | 50.312326 |
| K5d conformance | 12.452 | 12.740039 |
| K5d differential | 1.258 | 3.887178 |
| K5d evidence | 32.748 | 13.363103 |

Whole case: W425.607/user690.084/sys46.912, container CPU 738.675612.
These are a real-tree K(d) case's measurements, not a CLI module test run
or a tier. No budget, input count, CPU share or limit changed.

## The stop

K5d's differential uses RunCatalog's form, including --jobs 1 and
--stop-at-first-mismatch. It returns exactly one method and one result
record: W, cached. The independent hit reader shows it read from below.
Its final stdout rows are:

```text
1 method(s) in 1 unit(s): 0 pass, 1 fail, 0 not modeled, 0 error(s); 60 row(s), 58 mismatch(es); 1 memoized
0 JVM timeout(s), 0 model timeout(s), 0 crash(es); 0 model row(s) not run; 0 failure(s) stopped batches
mutation-close\tdiff\tfail\t1\t1\t0\t1\t0\t
```

The closing row above displays its tabs escaped; the retained stdout is
verbatim. The S method has no row or result record. The guard stops:

```text
STOP: K5 real-tree cases: java.io.IOException: planted method is not unique: mutation.k5.K5Plant#slow()I []
```

This is the section's command form against its six-result requirement.
The operator's clarification keeps the stop for an approved line/rule or
a comparison mismatch; it permits setup repairs, not a changed form or
comparison. No rerun or repaired plant follows this stop.

Read-only API inspection establishes why a plant ordering repair cannot
supply both results in this form. Diff.runUnit checks the shared stopped
flag before every method (frontend/diff/.../Diff.java:113), then sets it
after any MethodResult.Status.FAIL (:117–118). Both W's mismatch and S's
model timeout are FAIL (:288–309, and the actual K5a/b rows). At one job,
the first ends the run before the second. RunCatalog.mutantDiff adds the
stop option (:1204–1207), and its live listing uses that same builder
(:1413). No hashed byte, command option, job count, selector or assertion
is changed. The architect must specify the permitted K5d procedure that
shows both methods under the retained six-result check and command rule.

The other read-back evidence is retained without claiming K5d passed:

- conformance: W shown read, S not shown read;
- differential: W shown read, S missing;
- evidence: W's differential and the throwing witness shown read; S's
  differential and the sleeping witness not shown read;
- independent protocol readers report no structural error;
- an inspection-only walk of the upper is empty.

The final two observations were obtained by rereading the retained
records only, with the existing KReads/StoreWalk classes. No suite ran
again. K5d's own final empty/lower assertions are not reached, so those
are not claimed passing either.

Evidence's internal differential runs at quick, while the missing S
result is the smoke differential line's. I found no sentence saying
that the former replaces the latter in the suite's six-result check.
If the approved reading counts those results across commands/profiles,
that reading also needs to be identified; the driver did not choose it
after the missing-result guard failed.

## Retained state

Full stdout/stderr, parsed rows, commands, stores' walks, timing samples,
source digests checked against the compiled inputs and inspection output
are in m5-mutdeep-f2-domain-data/k5-prepared/. Case kind (third note,
item 6): K(d)'s own real-tree K5 plant case, outside Gradle. No checkout
fixture is changed; P1/P2/P3 exist only in private archive trees.

The unvalidated KSteps/K5/K5Cases source is retained as attempt.patch.gz,
with source digests checked and git apply --check passing. It is an
attempt record, not a completed component or a base. Those three additions
were then permanently reverted. Nothing is restored after final T0 or
the ordinary hook: the final source tree remains 44f604af's validated
setup repairs. No file is hidden or substituted for either check.

Resume at K5d's disposition, then finish item 16, items 17–19 and acceptance
steps 1–7 in order. Earlier K0/T/Ψ/I6/self-test/P37 records stand. No
acceptance, gate, route comparison, Done line, requested review, new T
series, Ψ4 work, host-load wait or push is claimed.

Final stop-record foreground T0 PASS W125.2/C195.4/f1/Q4/S240, every
step ok, on the actual final source plus records after the permanent
revert. Complete printed output/table: k5-prepared/t0-record.log and
docs/runs/M5.md. The ordinary hook follows; no source is restored for it.
