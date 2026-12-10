# M4-T2a step-5 activation, third attempt

2026-10-08 UTC, builder-trusted, baseline `7e9901b6` on branch M4-T2a.
Reviewer owner steps `c331ff67`/`10fb2278` and test-writer owner step
`7e9901b6` close the prior attempt's 48 failures without a tool finding.
Prior trusted-code approval is round 4 at `c327de5b`; the separate
nine-file evidence refresh is `b15dce5c`.

## Baseline and selection

Main `49ac4fc9` is already an ancestor; `git merge-tree --write-tree HEAD
main` exits 0 and no new main merge is necessary. The initial tree is
clean. The exact lift/structure acceptance passes in 4.129 s wall
(Gradle's existing test cache is used). Saved SHA-256 hashes of all
7,936 existing expected files and the original STATUS under
`build/m4-t2a-s5-third/` before any activation edit.

Following plan/M4-tasks.md step 5.2, provisional Done lines activate
M4-T1c and M4-T2a, and exactly 258 waiting lines whose task sets equal
the ten pipeline tasks are removed, together with their obsolete
planning comment. The heading, initial syntax comment and 23 remaining
waiting lines stay: one M4-R2 line and 22 lines also naming M4-T16e.
No fixture, product source, promise, comparison, budget or input count
is changed.

The before/after fixture lists identify 1,274 newly active parts,
417 new fixture/compiler pairs and 2,201 selected method entries.
The pairs are 144 javac, 144 ECJ, 122 kotlinc and seven assembler.
None has an old active method. Generation writes exactly 2,919 new
files: 417 IR documents, 417 manifests and 2,085 Lean modules.
All 7,936 existing expected files retain their hashes. Every new pair
has its seven golden files, every IR digest matches its manifest,
and there are no extra additions. New selected methods comprise
1,659 ACCEPTED and 542 REJECTED manifest entries.

Representative output inspection includes FieldOps' repaired constructor:
its fresh zero-length array is moved into fA, the field is non-null on
return, and its ten callers now have their approved models. The new
manifest reasons and assumptions use the existing ownership and promise
vocabulary. The full golden/evidence commands, independent review sets,
determinism and differential are the output checks required by the task.

## Foreground commands

| Command | Result | Wall seconds |
|---|---|---:|
| gradlew :frontend:lift:test :frontend:structure:test --console=plain | pass | 4.129 |
| fixtures build --out build/fixtures | 1,409 built, 151 waiting parts, zero errors; 1,356 compile memos | 5.561 |
| fixtures golden --update | 2,919 new goldens; all old files unchanged | 15.569 |
| evidence --all --update | 9,866 judged, all pass, zero pending/fail; 417 new results | 64.896 |
| fixtures golden | 1,409 IR / 1,409 manifests / 7,045 Lean modules all equal | 9.274 |
| fixtures lint | 965 valid files, zero errors; 151 waiting parts, all M4-R2/M4-T16e | 2.766 |
| evidence --all | 1,409 results equal; 9,866 methods all pass, zero pending/fail | 51.951 |
| make gate (once) | FAILED on review/M3-T3c; 191.3/600 s, not budget-only | 191.397 |

Output validation passes: exactly 3,336 new files (eight per new pair),
with no old output change. Every new evidence file identifies exactly
its pair's selected methods and every evidence check passes (1,659
diff+monitor, 353 none, 132 monitor, 29 shared-vs-copied, 28 static-write).

Activation stops at step 5.5. The gate fails on independent reviewer
readers, outside the permitted waiting-state checks. Affected deep,
the activation commit, final Done lines and round-2 activation review
remain unstarted. The gate is not repeated. T1/T2 output is retained here for triage to transfer to
`docs/runs/M4.md`, which is outside builder-trusted's path allowlist.

## Reviewer-owned findings A9 and A10

**A9: review/M3-T3c/tools/Manifests3c.java calls the M3 prototype on
M4 methods before using its M4 classification.** Its section-2 judgment
reports 256 failed documents out of 1,409. The set prints only the first
12, all NullPointerException from `achates.lift.Json.m(...).get(...)`:
assembler FieldOps, CtorChainBefore, ValueCtorOther, ValueFinalWrites,
and eight ECJ ownership fixtures. The exact printed pairs and error
are in `m4-t2a-step5-third-findings.json`; the other 244 are unprinted,
so their individual diagnoses are not claimed. The 8,377-entry summary
is partial because document exceptions interrupt counting.

Read-only inspection explains the FieldOps case: `judge` computes
`m4Ids(doc)`, then unconditionally calls `OwnCheck.checkDocument(doc)`
(line 182) before selecting M4 entries at line 199. That scratch M3
prototype checks every method (OwnCheck lines 223-227), and its `store`
requires `place.array` (lines 730-732). The valid new constructor stores
the fresh array through a field place, which has `base`, `class` and
`name`, not `array`. The existing ownership/IR M4 rules and the approved
product support that store. A reviewer step on this branch must derive
its reader from the M4 text or apply its already documented M4 reader
routing before evaluating unsupported M3 forms, preserving every
independent comparison and planted fault. This session repairs no
reviewer file or scratch prototype.

**A10: review/M3-T3c/tools/headers.py loses the package for assembler
selectors naming another class.** Section 3 of the set reports three
failed pairs and 13 unmatched selectors. Every failure is an explicit
constructor selector of `review.Box`, `review.Pt` or `review.Seg` in:

| Assembler fixture under review/M4-T3a | Missing selectors |
|---|---:|
| CtorChainBefore.asm | 4 |
| ValueCtorOther.asm | 2 |
| ValueFinalWrites.asm | 7 |

`primary_class` returns the primary class and `None` as the package
for .asm (headers.py lines 60-62); `resolve` prefixes a simple class
name with `(pkg or "")` (line 91). Thus `Box#<init>(I)V` is sought as
`Box#<init>(I)V`, missing the actual `review.Box#<init>(I)V`.
Fixture-format sections 4 and 8 explicitly place a simple class name
in the file's package; assembler gets its package from the first
.class (section 12). The harness list and new manifests contain all
13 constructors, and full evidence already judges all of them pass.
Owner: reviewer step on this branch; independently derive this reading
from the format, retain the exact harness-id comparison. No fixture
expectation or product finding follows from this missing package.

These checks pin supported M4 output and selector resolution, not a
count, expected waiting path or missing golden. Step 5.5 therefore
does not permit the failures. The all-fixture evidence/golden checks
passed before the gate; this does not override the independent reader
failures.

## Single foreground gate and uncompleted checks

The gate exits 2, total 191.3/600 s. M3-T3c fails assertions (30.6 CPU s),
with no OVER CAP or time-budget failure. Runtime/proofs/conformance
build, full Gradle build, M4-T3a, coverage and licenses pass. M4-T3a's
103 ownership lines and its independent differentials pass; coverage
meets all 725 requirements. Cancelled: M3-T12, M3-T4a and generated-code
build. These remain unrun because the gate is not budget-only.

Review sets without a gate outcome (50 of 54):

M0-T3b, M0-T4, M0-T5, M0-T6, M1-S1, M1-S2, M1-T1a, M1-T1d, M1-T2, M1-T3, M1-T4b, M1-T6, M2-S1, M2-T1a, M2-T1c, M2-T1d, M2-T1e, M2-T2a, M2-T2b, M2-T3a, M2-T3b, M2-T6a, M3-D2spike, M3-R2, M3-S1, M3-T11, M3-T13a, M3-T16b, M3-T18, M3-T1a, M3-T1c, M3-T2, M3-T3a, M3-T3b, M3-T6, M4-T15a, M4-T15b, M4-T16b, M4-T16c, M4-T16d, M4-T1a, M4-T1c, M4-T1d, M4-T1e, M4-T2a, M4-T2b, M4-T4a, M4-T4b, M4-T6, M4-T8e.

Other checks without a gate outcome: full golden comparison, check-roles,
quick conformance, determinism, quick differential and evidence --all.
Full golden/evidence/lint acceptance already passes separately; their
unreported gate outcomes are not claimed green.

```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.7        -        -
install the achates command                  ok                  0.3    597.7      0.3
achates fixtures lint                        ok                  0.8    596.6      0.7
achates fixtures build                       ok                  4.1    595.7      3.1
achates fixtures list                        ok                  1.4    591.5      1.0
no forbidden keyword in AchatesExec          ok                  0.0    590.1      0.0
mutation runner self-test                    ok                  4.6    590.0      3.6
make check-promise                           ok                  0.0    585.3      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.2      0.0
review fixtures: M3-T3c                      FAILED (1)         79.3    495.2     30.6
gradle build                                 ok                 23.2    596.6      0.8
review fixtures: M3-T12                      cancelled             -        -        -
review fixtures: M3-T4a                      cancelled             -        -        -
review fixtures: M4-T3a                      ok                 57.0    495.5     25.1     1.00     25.1   376/25303ms
build of generated code                      cancelled             -        -        -
coverage rule (achates coverage)             ok                  3.2    590.1      1.4
licenses of the public fixtures (achates licenses check) ok                  1.1    590.1      0.3
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    104.5  took   5.3  cpu   1.9  factor 1.00
  at    129.9  took   3.6  cpu   1.9  factor 1.00
  at    153.5  took   5.5  cpu   1.9  factor 1.00
  at    179.0  took   6.9  cpu   1.9  factor 1.00
total                                        FAILED            191.3    600.0
```

## Restoration and handoff

Saved the provisional STATUS, new-pair/method inventories, output
audits, gate findings and representative failed IR/manifests under
`build/m4-t2a-s5-third/`. Following the stop rule, restored STATUS to
`7e9901b6` before adding this handoff, and deleted exactly 3,336 new
expected files. All 7,936 existing expected files retain their original
hashes and the expected-tree porcelain is empty. No activation edit
is committed. Earlier owner repairs, trusted approvals and the named
nine-file refresh stay committed.

Restored golden comparison passes: 992 IR documents, 992 manifests and
4,960 Lean modules equal (3.520 s). Restored evidence passes: all 992 results equal and all 7,665 methods
pass, zero pending/fail (8.059 s). Restored lint passes: 965 valid files,
zero errors, 1,425 waiting parts (1.145 s). Final T0/role results follow
below. Resume step 5 after reviewer A9/A10,
starting again with the main prerequisite and provisional activation.
The affected deep run remains required after a permitted gate outcome;
no generator step is run.

## Final checks

Explicit foreground `make t0` passes, 7.0/60 s (7.108 s command wall),
every step ok. `make check-roles` passes (5.888 s), `git diff --check`
is clean, and the findings JSON parses. The committed scope is STATUS,
the reviewer prerequisite handoff, this note and the findings JSON.
The normal pre-commit T0 and role/trailer hooks remain enabled.
No expected output, fixture, trusted source or governance file is staged;
the gate is not rerun and the branch is not pushed.
