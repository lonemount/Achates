# M8-T1b: statement-check metadata and inline witnesses

Builder-trusted, 2026-10-25, lane T (`0,2,4,6`), branch `M8-T1b`
from `2d9e1ed08`. Opened by the person for the statement check, with no
open lemma request. Implements the M8-T4 → M8-T1 blocker and the M8-T3a,
M8-T3b and M8-T3c witness findings. Supersedes the example-metadata advice
in `m8-t1.md`; no theorem schema or fingerprint changes.

## Inspected Lean APIs (pinned v4.34.1)

- `Lean/Elab/MutualDef.lean`, `elabMutualDef`: an `example` runs under
  `withoutModifyingEnv`. Its attribute is discarded with its declaration.
  A named theorem persists, including its parametric attribute, on import.
- `Lean/Elab/Util.lean`, `mkUnusedBaseName`: checks the current namespace
  and appends an index on collision. Witnesses use accessible names
  `achatesWitness`, `achatesWitness_1`, etc.; the statement checker does
  not skip them as internal details. Several witnesses of one theorem
  and ordinary declarations with the same base name are supported.
- `Lean/ResolveName.lean`, `resolveGlobalConstNoOverload`: resolves a
  syntax identifier, respecting its pre-resolution information. The
  witness attribute stores this full name, and the public accessors
  `AchatesProof.templateOf?` and `AchatesProof.witnessOf?` read the
  existing parametric attributes without a second registry.
- `Lean/PrettyPrinter/Delaborator/Options.lean` and `Builtins.lean`:
  `pp.proofs` defaults to false, so subtype length proofs become `⋯`.
  Printing proofs alone still leaves implicit types unresolved when
  reading back their `decide` proof terms. `pp.explicit true` with
  `pp.proofs true` and `pp.fullNames true` retains the needed arguments.
  These are output options, not changes to proof reduction or resource
  limits. See also the official [printer option reference](https://lean-lang.org/doc/reference/latest/Tactic-Proofs/Reading-Proof-States/).
- `Lean/Elab/Term/TermElabM.lean`, `withoutErrToSorry`: disables recovery
  of failed elaboration into an admitted term. The witness runs its
  `by decide` check under this wrapper before declaring the named
  theorem. Otherwise a false witness inside `#guard_msgs` can leave a
  named admitted theorem behind. The existing false-input test and the
  axiom audit exposed this during development; the final checks pass.

The syntax round trip still requires `Kernel.isDefEq env {} pre roundTrip`
to return `.ok true`. Closed-input and parameter-count checks, the template
match and the loop witness comparison remain. A custom delaborator that
prints a different proposition is rejected before the `decide` check.

## Templates and M8-T5b hand-off

The draft inspected was `M8-T5` at
`3daffc9d93bbde91d38a3d1ab6e0d30e88b52394`. The four theorem expansions
and the fingerprint constants are byte-for-byte unchanged from
`2d9e1ed08:lean/AchatesProof/Templates.lean` (compare the ranges from
`syntax (name := achatesTheorem)` to `syntax (name := achatesWitness)`
and from `def fingerprints` to `syntax (name := achates_template)`).

The holes table's inline array form works: unannotated
`some ⟨[1#32, 3#32, 5#32], by decide⟩`, an explicitly typed `JArray JInt`,
and `some ⟨[49#8, 200#8, 0#8], by decide⟩` pass. Named constants remain
supported. **M8-T5b:** no holes-row amendment is needed for array witnesses.
The draft's sections 1 and 4 should describe a named theorem as the
attribute carrier instead of an `example`; the proposition and `decide`
obligation are unchanged. No promise-package file is edited here.

## Validation

- Required cold root command, foreground, before the first commit:
  `taskset -c 0,2,4,6 ./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`:
  exit 0 (`build/m8-t1b-cold-gradle.log`), no M6-flake3 occurrence.
- Claim `make t0`: total ok, wall 6.8 s, CPU/judged 8.0 s, factor 1.00;
  the claim hook also passed (wall 5.4 s, CPU/judged 6.5 s).
- `env -C lean lake build AchatesProof`: exit 0, wall 1.842 s after
  development builds, 61 jobs; 130 sealed-operation specifications;
  shapes and registry checks; 281 audited theorems, one native dependency
  in the existing bit-level examples only (`build/m8-t1b-acceptance.log`).
- `TemplateWitnessChecks` has small instances of all four schemas and
  checks inline/named arrays, the loop's matching witness, duplicate
  witnesses, namespace/name collisions and altered printer output.
  `TemplateImportChecks` reads the public accessors after importing these
  instances and M8-T1's checks: 13 statements, 15 retained witness theorems,
  exact template metadata, fully qualified targets, no admitted proofs,
  and `none` for missing or untagged declarations.
- End-to-end statement listing (the real checker, no stand-in):
  `env -C lean lake env lean --run ../scripts/check_statements.lean AchatesProof.TemplateWitnessChecks > build/m8-t1b-statements.txt`,
  then `scripts/check-proof-statements.sh --doc build/m8-t1b-proof-templates.md --listing build/m8-t1b-statements.txt`:
  exit 0, **6 statements, 8 witnesses, 4 templates**. The temporary doc is
  `git show 3daffc9d93bbde91d38a3d1ab6e0d30e88b52394:docs/promise/proof-templates.md`.
  The older `TemplateChecks` includes an intentional failed-attribute
  theorem, so the end-to-end listing uses this task's separate module.

- `make proofs`: exit 0, real 23.294 s, user 22.201 s, system 1.031 s;
  model regeneration check and complete axiom audit pass; existing
  `bv_decide` dependencies are listed separately (`build/m8-t1b-proofs.log`).
- `scripts/check-proof-statements.sh` on this branch's empty regression suite:
  exit 0, no statement (the nonempty check above exercises the accessors).
- `make check-promise`: exit 0; no promise-package changes.

One foreground lane-T gate will be recorded below. Its record lives in this
role's allowed `docs/notes/` path: `agents/paths.toml` does not allow
builder-trusted to edit `docs/runs/`; the operator/triage can copy this record
into `docs/runs/M8.md` without changing the role policy.


## One foreground gate (2026-10-25)

Command: `taskset -c 0,2,4,6 make gate`, foreground; implementation
`5adbd3590`, started at 21:04:25 UTC. Shell exit 2 because make reports
its step's exit 1. **Accepted, over budget only:** all 168 check rows ok,
71 memoized, including 144 reviewer sets; every step finished, no cap
exceeded, no wall-clock stop. No rerun. Judged CPU 5036.0 s exceeds the
2400.0 s share; wall 1406.9 s is below the 1800.0 s limit. Probe factors
and the exact unchanged table follow. The host's sampled one-minute load
ranged from 1.89 to 16.44 (last 4.49).

The Gradle build passed all 44 Test tasks (42 executed, 2 no-source).
Generated code built successfully (1187.9 s); the complete proof build
and axiom audit, statement check, differential and conformance checks,
evidence (2120 equal, 0 stale/differ/missing), coverage (802/802), role
paths and promise checks all passed. The regression suite on this branch
is empty; the separate six-statement test above exercises nonempty
statement checking against the M8-T5 draft. No M6-flake3 occurrence.

Raw evidence is not committed: `build/m8-t1b-gate.log`, 1641057 bytes,
SHA-256 `573f68dd25399a6e13439ae1fdf635931ffb8df35ef7a55f2062640b0975c634`. Reproduce with the command above. The complete
result/probe table is retained here (the role allowlist excludes
`docs/runs/`; operator/triage hand-off to `docs/runs/M8.md`).

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  0.1   1798.1      0.2
achates fixtures lint                        ok                  0.3   1797.9      0.5
achates fixtures build                       ok                  1.5   1797.6      2.0
achates fixtures list                        ok                  1.0   1796.0      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.1   1794.8      0.0
mutation runner self-test                    ok                 47.4   1794.7     53.2
deep verdict judge self-test                 ok                  1.0   1747.2      1.1
make check-promise                           ok                  0.0   1746.1      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1798.6      0.0
gradle build                                 ok                756.6   1797.9      3.0
golden IR and Lean of the fixtures           ok                  3.5   1104.2      2.6
JDK/Kotlin model closure (49 roots)          ok                  4.1   1093.7      2.3
make check-roles                             ok                  0.0   1149.5      0.0
proofs                                       ok                  0.3   1428.7      0.1
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
review fixtures: C1-N1                       ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S5-f1                    ok                 29.7   1273.0     20.2     1.14     17.6       59/40ms
review fixtures: M0-T3b                      ok                  4.7   1109.2      1.9     none      1.9        12/8ms
review fixtures: M0-T4                       ok                  7.4   1147.7      4.7     1.12      4.2        11/5ms
review fixtures: M0-T5                       ok                 15.2   1428.2      9.6     1.14      8.4       25/15ms
review fixtures: M0-T6                       ok                 20.7   1449.6     11.5     1.11     10.4       36/21ms
review fixtures: M1-S1                       ok (memoized)       0.0        -        -
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.4   1450.3      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok                 10.0   1371.3      6.5     1.12      5.7       19/13ms
review fixtures: M1-T6                       ok                 31.8   1041.2     19.2     1.10     17.5       31/21ms
review fixtures: M2-S1                       ok                  1.5   1343.9      1.0
review fixtures: M2-T1a                      ok                  0.2   1041.2      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.4   1543.0      0.1
review fixtures: M2-T1e                      ok                  0.3   1616.7      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok                 13.3   1383.7      8.8     1.16      7.5       20/12ms
review fixtures: M2-T3b                      ok                 31.2   1648.1     21.9     1.08     20.2       59/37ms
review fixtures: M2-T6a                      ok (memoized)       0.0        -        -
review fixtures: M3-D2spike                  ok                 36.9   1361.1     24.1     1.10     21.7       47/27ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                 15.4   1116.9     11.4     1.12     10.1       29/22ms
review fixtures: M3-T11                      ok                 19.7   1149.2     10.6     1.12      9.4       38/25ms
review fixtures: M3-T12                      ok                 52.1   1040.9     11.5     1.08     10.6       55/35ms
review fixtures: M3-T13a                     ok                 73.8   1648.1     29.7     1.08     27.5      135/88ms
review fixtures: M3-T16b                     ok                 23.8   1367.8     13.7     1.12     12.1       34/18ms
review fixtures: M3-T18                      ok (memoized)       0.0        -        -
review fixtures: M3-T1a                      ok                  0.2    967.7      0.1
review fixtures: M3-T1c                      ok                 13.2    988.5     14.2     none     14.2       24/18ms
review fixtures: M3-T3a                      ok                  0.2    968.2      0.1
review fixtures: M3-T3b                      ok                 50.5   1009.3     35.3     1.08     32.6       77/49ms
review fixtures: M3-T3c                      ok                  2.5   1374.0      1.5
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-F2                       ok                  0.6   1086.7      0.3
review fixtures: M4-F4                       ok                  0.5   1117.5      0.3
review fixtures: M4                          ok                  0.3   1087.1      0.1
review fixtures: M4-T15a                     ok                  0.2   1087.2      0.1
review fixtures: M4-T15b                     ok                  0.1   1087.4      0.1
review fixtures: M4-T16b                     ok                  0.2   1087.4      0.1
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.2   1087.9      0.1
review fixtures: M4-T1c                      ok                  0.2   1087.9      0.1
review fixtures: M4-T1d                      ok                  0.1   1088.2      0.1
review fixtures: M4-T1e                      ok                  7.1   1100.2      4.5     none      4.5         8/4ms
review fixtures: M4-T2a                      ok                  0.9   1173.4      0.5
review fixtures: M4-T2b                      ok                  0.2   1088.2      0.1
review fixtures: M4-T3a                      ok                 26.3   1279.8     14.1     1.11     12.7       47/31ms
review fixtures: M4-T3b                      ok                  5.6   1099.5      3.3     none      3.3         7/2ms
review fixtures: M4-T4a                      ok                 25.7   1173.6     18.6     1.11     16.6       35/22ms
review fixtures: M4-T4b                      ok                 38.5   1412.6     24.8     1.11     22.3       51/38ms
review fixtures: M4-T6                       ok                  0.2   1088.6      0.1
review fixtures: M4-T8e                      ok                  0.2   1088.7      0.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  2.2   1370.1      1.3
review fixtures: M5-t0warm                   ok                  6.7    975.1      1.4     1.09      1.3       19/11ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                 16.6   1126.0      8.8     1.08      8.1       23/16ms
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok                 21.0   1210.1     13.9     1.10     12.6       24/16ms
review fixtures: M5-T1d-d3                   ok (memoized)       0.0        -        -
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.1   1088.9      0.1
review fixtures: M5-T2a                      ok                  0.2   1089.1      0.1
review fixtures: M5-T2b                      ok                 11.5   1129.3      6.1     1.08      5.6       19/13ms
review fixtures: M5-T2c                      ok                 48.1   1473.3     28.3     1.11     25.5       87/55ms
review fixtures: M5-T2d                      ok                  0.2   1089.2      0.1
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.0   1089.4      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  3.0   1092.9      2.1     none      2.1         1/1ms
review fixtures: M6-F1b                      ok (memoized)       0.0        -        -
review fixtures: M6-F1                       ok (memoized)       0.0        -        -
review fixtures: M6-F2                       ok (memoized)       0.0        -        -
review fixtures: M6-F4                       ok (memoized)       0.0        -        -
review fixtures: M6-F5                       ok (memoized)       0.0        -        -
review fixtures: M6-F6b                      ok (memoized)       0.0        -        -
review fixtures: M6-F6                       ok (memoized)       0.0        -        -
review fixtures: M6-F7                       ok (memoized)       0.0        -        -
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   ok (memoized)       0.0        -        -
review fixtures: M6-flake8                   ok                 32.1    990.0     19.7     1.09     17.9       55/36ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok (memoized)       0.0        -        -
review fixtures: M6-G4-r                     ok (memoized)       0.0        -        -
review fixtures: M6-G4                       ok (memoized)       0.0        -        -
review fixtures: M6-G5                       ok (memoized)       0.0        -        -
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-p7                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1                    ok (memoized)       0.0        -        -
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-S1-f2                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 50.8   1041.1     13.6     1.08     12.6       52/34ms
review fixtures: M6-T1a                      ok                  0.2   1089.5      0.1
review fixtures: M6-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T1c                      ok (memoized)       0.0        -        -
review fixtures: M6-T1d                      ok                 41.2   1425.0     26.2     1.11     23.5       60/43ms
review fixtures: M6-T1e                      ok                 13.8   1140.1      9.0     none      9.0       30/23ms
review fixtures: M6-T2a                      ok                 67.3   1574.2     28.0     1.08     25.9       91/58ms
review fixtures: M6-T2b                      ok                 22.6   1172.3     12.1     1.11     10.9       29/19ms
review fixtures: M6-T2c                      ok                 25.9   1253.2     17.4     1.13     15.3       48/29ms
review fixtures: M6-T2d-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T2d                      ok (memoized)       0.0        -        -
review fixtures: M6-T2f                      ok                 30.2   1227.2     20.2     1.10     18.2       32/21ms
review fixtures: M6-T2g                      ok                 15.2   1188.9     10.8     1.14      9.5       27/17ms
review fixtures: M6-T2h                      ok (memoized)       0.0        -        -
review fixtures: M6-T3a                      ok                 22.8   1196.7     15.4     1.14     13.5       36/22ms
review fixtures: M6-T3b                      ok (memoized)       0.0        -        -
review fixtures: M6-T4a                      ok (memoized)       0.0        -        -
review fixtures: M6-T4b-f1                   ok                 29.6   1309.6     17.9     1.14     15.6       44/24ms
review fixtures: M6-T4b                      ok                 66.1   1609.4     36.3     1.10     32.9      116/79ms
review fixtures: M6-T4c                      ok                 32.9   1243.1     22.0     1.10     19.8       42/24ms
review fixtures: M6-T4e                      ok                 50.8   1324.1     30.8     1.11     27.7       77/47ms
review fixtures: M6-T5                       ok (memoized)       0.0        -        -
review fixtures: M6-T6-act                   ok                 32.4   1342.2     18.2     1.10     16.4       48/32ms
review fixtures: M6-T6                       ok                 56.3   1506.8     29.4     1.11     26.4       79/47ms
review fixtures: M7-T1b                      ok (memoized)       0.0        -        -
review fixtures: M7-T8                       ok (memoized)       0.0        -        -
review fixtures: M8-F1                       ok                  0.0   1089.7      0.0     none      0.0         0/0ms
build of generated code                      ok               1187.9   1648.1   2764.9
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  6.7   1616.3      3.9
determinism check (extract, lean twice, cmp) ok                 68.9   1542.4     22.3
near-miss quick (11 programs, all compilers) ok                  1.3   1086.7      1.0
diff --profile quick, fixtures + generated   ok                 27.0    460.0     91.6
evidence --all                               ok                 20.5    432.9     74.0
coverage rule (achates coverage)             ok                  2.1   1794.9      0.9
licenses of the public fixtures (achates licenses check) ok                  5.1   1794.8      2.3
review fixtures: M1-T4b                      ok                 13.5    409.3     15.8     none     15.8         0/0ms
review fixtures: M3-T2                       ok                  3.9    409.7      4.1     none      4.1         0/0ms
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -     13.5
the gate's own shell                         accounting            -        -   1256.6
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    151.8  took   1.2  cpu   0.9  factor 1.08
  at    173.1  took   2.2  cpu   0.9  factor 1.11
  at    195.3  took   1.6  cpu   0.9  factor 1.10
  at    217.0  took   1.9  cpu   0.9  factor 1.13
  at    239.0  took   1.9  cpu   0.9  factor 1.11
  at    261.0  took   2.2  cpu   0.9  factor 1.15
  at    283.2  took   2.4  cpu   0.9  factor 1.08
  at    305.6  took   1.8  cpu   0.9  factor 1.11
  at    327.5  took   2.0  cpu   0.9  factor 1.15
  at    349.6  took   2.0  cpu   0.9  factor 1.11
  at    371.7  took   1.6  cpu   0.9  factor 1.14
  at    393.4  took   1.4  cpu   0.9  factor 1.11
  at    414.9  took   1.7  cpu   0.9  factor 1.16
  at    436.6  took   1.7  cpu   0.9  factor 1.12
  at    458.4  took   1.5  cpu   0.9  factor 1.10
  at    480.0  took   2.0  cpu   0.9  factor 1.15
  at    502.0  took   1.8  cpu   0.9  factor 1.14
  at    523.8  took   1.7  cpu   0.9  factor 1.11
  at    545.6  took   1.9  cpu   0.9  factor 1.14
  at    567.6  took   1.7  cpu   0.9  factor 1.13
  at    589.3  took   1.3  cpu   0.9  factor 1.10
  at    610.7  took   1.4  cpu   0.9  factor 1.14
  at    632.2  took   1.4  cpu   0.9  factor 1.11
  at    653.7  took   1.4  cpu   0.9  factor 1.12
  at    675.2  took   1.2  cpu   0.9  factor 1.08
  at    696.5  took   1.7  cpu   0.9  factor 1.12
  at    718.3  took   1.0  cpu   0.9  factor 1.09
  at    739.3  took   1.1  cpu   0.9  factor 1.09
  at    760.4  took   1.5  cpu   0.9  factor 1.10
  at    782.0  took   1.4  cpu   0.9  factor 1.10
  at    803.4  took   1.4  cpu   0.9  factor 1.08
  at    824.9  took   1.4  cpu   0.9  factor 1.09
  at    846.4  took   0.9  cpu   0.9  factor 1.08
  at    867.3  took   0.8  cpu   0.9  factor 1.08
  at    888.1  took   0.9  cpu   0.9  factor 1.07
  at    909.1  took   1.2  cpu   0.8  factor 1.05
  at    930.4  took   1.0  cpu   0.9  factor 1.10
  at    951.4  took   0.9  cpu   0.9  factor 1.07
  at    972.4  took   1.2  cpu   0.9  factor 1.08
  at    993.7  took   0.9  cpu   0.9  factor 1.08
  at   1014.6  took   1.0  cpu   0.9  factor 1.15
  at   1035.7  took   0.8  cpu   0.9  factor 1.08
  at   1056.6  took   0.9  cpu   0.8  factor 1.03
  at   1077.5  took   0.8  cpu   0.8  factor 1.00
  at   1098.4  took   0.9  cpu   0.9  factor 1.08
  at   1119.3  took   0.8  cpu   0.8  factor 1.06
  at   1140.2  took   0.7  cpu   0.8  factor 1.05
  at   1160.9  took   1.0  cpu   0.9  factor 1.11
  at   1182.0  took   0.8  cpu   0.9  factor 1.07
  at   1202.8  took   0.8  cpu   0.8  factor 1.02
  at   1223.7  took   0.9  cpu   0.9  factor 1.11
  at   1244.7  took   0.8  cpu   0.9  factor 1.09
  at   1265.5  took   2.4  cpu   0.8  factor 1.00
  at   1288.0  took   1.3  cpu   0.9  factor 1.07
  at   1309.4  took   0.8  cpu   0.9  factor 1.08
  at   1330.3  took   0.8  cpu   0.9  factor 1.06
  at   1351.2  took   1.0  cpu   0.8  factor 1.06
  at   1372.2  took   1.1  cpu   0.8  factor 1.05
  at   1406.9  took   0.5  cpu   0.8  factor 1.00
total FAILED, over budget wall=1406.9 budget=600 limit=1800.0 C=5036.0 f=1.00 judged=5036.0 Q=4/1 S=2400.0 (wall over the budget)
```
