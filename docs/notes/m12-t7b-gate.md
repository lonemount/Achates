# M12-T7b resumed gate — keyword-policy blocker

One foreground `make gate` on clean `5deedb0f7365cef868c139c853553f1d5b9b7ca9`,
2026-11-11, lane L, cores 8–11, 16 GB. Initial `/proc/loadavg`:
`1.35 2.17 3.14 2/1310`; during the run, observed 1-minute load up to 8.28.
The command exited 2; the tier failed on the proof-library keyword check.
This is a substantive gate failure, not an aggregate-budget-only result.
The gate cancelled Gradle after the failed row; it did not finish every step.
No step ended at its wall-clock limit. No confirmed M6-flake3 occurrence.

Decisive lines (`scripts/exec-keywords.sh`, launched by scripts/gate.sh:1322):

```text
exec-keywords: FAIL, a forbidden keyword is in the code of the proof libraries:
./lean/AchatesProof/TvCheck/Check.lean:197: unsafe def prepare (l : Layout) (ir : System.FilePath)
./lean/AchatesProof/TvCheck/Check.lean:234: unsafe def validate (root package manifest ir : System.FilePath) : IO Unit := do
./lean/AchatesProof/TvCheck/Main.lean:15: unsafe def main (args : List String) : IO UInt32 := do
./lean/AchatesProof/TvCheck/SelfTest.lean:40: unsafe def selfTest (root : System.FilePath) : IO Unit := do
```

The pinned `Lean/ImportingFlag.lean`:31 marks
`enableInitializersExecution` as unsafe. `Lean/Environment.lean`:2427–2433
requires it before importing with `loadExts := true`; Types reconstruction
and instance synthesis need those parser/macro/instance extensions.
`withImporting` resets the execution flag on return (ImportingFlag:54–60),
so the program explicitly enables each trusted import. The package import
uses `loadExts := false`. Removing annotations while keeping those calls is
not a valid fix; using the imports contrary to the documented precondition
would not establish safety.

The audit's policy is broader than the runtime-only rule in PLAN section 1
item 4: `scripts/exec-keywords.sh`:6–12 also bans this keyword throughout
AchatesProof. No keyword rule or comparison was changed, and no source was
moved or hidden for the check. Per M12-T7b's audit-blocker instruction, the
wiring/audit owner is M12-T7c, coordinated by the operator/architect because
C normally follows B's merge. A safe initialization design or a policy
resolution under PLAN 11.6 is needed before the gate can qualify; no exception
is assumed here. Next: resolve that prerequisite, rerun the gate, then request
review. No Done line or review request has been made.

Full gate table:

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.7   1799.4      1.1
content hash of the checkout                 ok                  1.0        -        -
install the achates command                  ok                  0.2   1797.0      0.3
achates fixtures lint                        ok                  0.4   1796.8      0.7
achates fixtures build                       ok                  1.5   1796.3      2.8
achates fixtures list                        ok                  0.6   1794.8      0.9
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression FAILED (1)          0.9   1794.1      0.8
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.5      0.1
gradle build                                 cancelled             -        -        -
coverage rule (achates coverage)             ok                  1.4   1794.1      1.4
licenses of the public fixtures (achates licenses check) ok                  4.2   1794.1      3.3
gradle daemons                               accounting            -        -    888.6
the gate's own shell                         accounting            -        -    222.4
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.9  factor 1.06
total FAILED wall=289.4 budget=600 limit=1800.0 C=1122.9 f=1.06 judged=1055.3 Q=4/1 S=2400.0
```

Raw evidence remains under build/: `m12-t7b-resumed-gate.log`, 299,578 bytes, SHA-256
`461e83f1e5c1d99bbf6272fde841fdc5c284b1e08c6eb6b51c302b86c9605b12`.
Reproduce from the checkpoint with `make gate > build/m12-t7b-resumed-gate.log 2>&1`.
