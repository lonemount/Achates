# M6-T1b: round 1 F1 repair, 2026-10-20

Continuation from `d0162e070`, lane L1: nproc 2, cpuset `8,10`, CPU quota
`200000 100000`. The person's brief limits this continuation to F1, its
module regression, module acceptance, fixtures build/golden, and the
reviewer's set alone. The gate belongs to lane T, followed by round 2.

## Rule and repair

Read the round-1 finding and its repair in `docs/reviews/M6-T1b.md`,
`docs/value-format.md` sections 5 (codable classes) and 7 (class-name
spelling), and `docs/ownership.md` sections 3 and 3.1. The ASCII binary-name
requirement applies to every class before it can enter the type classes.
Section 3.1 changes a variant's superclass condition, but grants no exception
to that name requirement for either a variant or a node.

`TypeClasses.plain` already guards all three plain-class alternatives before
the field-type fixed point. The later node-classification rule bypassed that
predicate and lacked the guard. It now also requires
`valueClassName(c.name())` before adding a node as VALUE or OWNED, exactly as
F1 requests. The clean-tree and every-variant conditions are unchanged. A
badly named node stays OPEN; its variants and correctly named nodes still
follow their existing rules. The class-level comment now describes both
classification rules.

`ClosedTreesTest` constructs roots and intermediate nodes named `Bad-name`
or `Bad<U+0085>`, with both value and owned variants. It checks that the bad
node is OPEN, its variants and the other node retain their types, and a
method holding the bad node in a local gets exactly
`UNSUPPORTED_TYPE:Lr/Bad-name;` or `UNSUPPORTED_TYPE:Lr/Bad<U+FFFD>;`, with
neither `at` nor `line`. The new test failed before the repair with
`expected OPEN but was VALUE`. While constructing its checker document, the
validator also enforced the record order of ir-spec 2.1/2.6; the final test
sorts the records before checking them. The final module run is green.

## Sequential foreground checks

All commands ran from this worktree, alone and in the foreground. These are
lane-L1 checks, not a gate or a set-cap measurement.

| Command | Exit | Wall s | Result |
|---|---|---|---|
| `./gradlew -q :frontend:kotlin:test :frontend:own:test` | 0 | 3.950 | Kotlin 10 ordinary + 5 gate tests; ownership 433; zero failures/errors/skips |
| `bin/achates fixtures build --out build/fixtures` | 0 | 3.712 | 1,932 built; 1,852 compile memo hits, 0 compiled; 89 waiting parts, 0 errors |
| `bin/achates fixtures golden` | 0 | 10.766 | all 1,932 IR documents, 1,932 manifests and 9,988 Lean modules equal; zero missing/failures |
| `tests/fixtures/review/M6-T1b/run.sh` | 0 | 7.431 | 51 checks, 0 skips; part 3 green; 128 reader classes / 901 members / 0 disagreements; forged cases 0 disagreements |
| `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` (item 11, once before the first commit) | 0 | 191.621 | completed quietly; all 523 CLI tests pass; no native-trace stop |

No golden changes are required by F1 and none changed. No review set,
fixture or comparison was edited. All four existing pins are unchanged
against `d0162e070` and their SHA-256 values were checked again after the set:

```text
3b376eb90b9797fa26c72152e60dafbd06ead59f2e006d6497ded2169a97bcdb  expected/forged.txt
a053bd92fecbee322276f12722ad4411b24ee1ccde0a97579a31e5c2f4a4748c  expected/probes.txt
8a95a785e6c4365325f8f9aa044804fcee36a3feb571ac71d56e1896c4032ed7  expected/reader.txt
34ebbd48427bef59823e36a6fb31a1f4550dc617f76404f46593a0b1cc5f1a35  expected/round1.txt
```

Logs and Bash wall/user/sys timings are saved under
`docs/notes/m6-t1b-f1-data/`. The review request names repair commit
`71db5b375` and retains round 1 and the reviewer step before it. Observations O1 to O5
remain their owners' notes; this repair changes none of their scope.

## Repair commit

`71db5b375` committed the code, regression, status handoff and the scoped
checks above with `Role: builder-trusted`. Its normal pre-commit `make t0`
passed: W23.2/180 s, C32.4/f1.00 = 32.4/120 CPU s, Q2/1, every row ok.
All 4,221 smoke methods / 190,569 rows pass, zero mismatches, timeouts or
crashes; all fixture goldens are equal again. The log and full timing/table
are `repair-commit.log.gz` and `repair-commit.time` in the data directory.
No hook was bypassed. The follow-up review-request commit edits documents
only, with no further STATUS or build-file edit; its normal hook decides it
as well. No gate or affected deep ran on L1.
