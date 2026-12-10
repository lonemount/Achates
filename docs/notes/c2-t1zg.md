# C2-T1zg — Five programs per generator unit

Builder, 2026-11-24, lane S1 (cores 12–15), on `C2-T1zg` from `7ba1117a6`.
The person's approvals were “Approve 5” and “A, recheck at M10” for items 2 and 1 of the
combined C2-T1zf and C2-T1zh entry in `STATUS.md`.

`scripts/gen-step.sh` passes its chunk to the differential and records it in `build/gen-step/chunk`
alongside the seed and count. Both modes of `scripts/generated-tv-sem.sh` read that state and open
the existing packages, with `ceil(count / chunk)` units per compiler. The default yields 2,000
units per compiler for 9,999 programs, including a final unit of four.

## Self-tests

`bash scripts/gen-step.sh --self-test` exited 0. Its deciding lines were `the differential gets the
tier's flags, the seed, count, default chunk of five and jobs`, `the count and default chunk are
recorded for both generated rows`, `an explicit chunk is passed and recorded`, and
`gen-step self-test: all ok`.

The first `bash scripts/gate.sh --self-test` exited 1. Its single failed assertion followed
`lake: REFUSED, the statement lister's imports do not resolve on its search path` before
`AchatesProof` had been built. A later check in that run built the library. The focused command
`bash scripts/lake.sh env lean --run ../scripts/check_statements.lean --self-test | bash scripts/audit-axioms.sh`
exited 0 with `2 declarations audited, 2 use standard axioms` and `audit-axioms: ok`.

The rerun of `bash scripts/gate.sh --self-test` exited 0 in 326.686 s. Its deciding lines were
`records its seed, count and chunk (default five)`, `runs separate sem-diff and tv rows over every
exact package`, and `self-test: all ok`. The statement lister assertion passed in the rerun.

## Generated differential

`bash scripts/gen-step.sh --count 50 --seed 20261124` exited 0 in 578.488 s wall, measured with
Bash `time`. It ran while the cold gate self-test and the impact review were active in S1.
The first line reported `seed 20261124, 50 programs, chunk 5, under: ionice -c 3 nice -n 19`.
The saved seed, count and chunk were `20261124 50 5`.

```text
8606 method(s) in 30 unit(s): 8606 pass, 0 fail, 0 not modeled, 0 error(s); 1724169 row(s), 0 mismatch(es); 0 memoized
0 JVM timeout(s), 0 model timeout(s), 0 crash(es); 0 model row(s) not run; 0 failure(s) stopped batches
```

The method counts from the saved IR and the generator's artifact records agreed for all 30 units
(`diff` exit 0).

```bash
awk -F '\t' '$1 == "unit" {unit = $2} $1 == "methods-in-document" {print unit "\t" $2}' \
  build/gen/s20261124-n50/lean/*/c*/.achates-generated-unit | LC_ALL=C sort > build/c2-t1zg/document-methods.txt
jq -r '[input_filename, (.methods | length)] | @tsv' \
  build/gen/s20261124-n50/lean/*/c*/.achates-ir.json > build/c2-t1zg/ir-methods.txt
sed -E 's@^build/gen/(s[0-9]+)-n[0-9]+/lean/([^/]+)/([^/]+)/\.achates-ir\.json@gen/\2/\1/\3@' \
  build/c2-t1zg/ir-methods.txt | LC_ALL=C sort | diff -u build/c2-t1zg/document-methods.txt -
```

All 30 units (`gen/<compiler>/s20261124/<chunk>`) had more than 256 methods in their IR.

| Chunk | ecj | javac | kotlinc |
| --- | ---: | ---: | ---: |
| `c0000` | 305 | 305 | 315 |
| `c0001` | 294 | 294 | 304 |
| `c0002` | 300 | 300 | 310 |
| `c0003` | 302 | 302 | 312 |
| `c0004` | 301 | 301 | 311 |
| `c0005` | 296 | 296 | 306 |
| `c0006` | 306 | 306 | 316 |
| `c0007` | 302 | 302 | 312 |
| `c0008` | 302 | 302 | 312 |
| `c0009` | 294 | 294 | 304 |

## Impact sets

```bash
grep -lE 'gen-step|--chunk|chunk 25|gen-chunk' tests/fixtures/review/*/run.sh tests/fixtures/review/*/tools/*
```

The only match was `tests/fixtures/review/M6-T6-act/run.sh`. The command exited 2 because the
glob included 40 directories. Adding `-d skip` produced the same match and exited 0.

`tests/fixtures/review/M6-T6-act/run.sh .` exited 0 in 34.733 s. The review reported
`every selected entry is ACCEPTED in its unit's document (1708 entries)` and
`M6-T6-act review: 45 ok, 0 failed`.

`tests/fixtures/review/M6-T6-act/run.sh --deep .` exited 0 in 148.307 s. Its smoke differential
reported `335 method(s) in 3 unit(s): 335 pass, 0 fail, 0 not modeled, 0 error(s); 16733 row(s),
0 mismatch(es); 0 memoized`. All 30 hook-built entries passed and the final line was
`M6-T6-act review: 47 ok, 0 failed`.

## Commit checks

The implementation's first `make t0` exited 2 at the 180 s wall-clock limit in `gradle test
(excluding deep, gate)` with no test failure reported. The unchanged Gradle test-and-install
command from `scripts/gate.sh` exited 0 in the foreground. `make t0` then exited 0 with `total ok
wall=12.4`.
