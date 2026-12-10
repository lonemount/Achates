# M5-mutdeep-f2: two results from one run that stops at the first (K5d)

Architect, 2026-10-15, on `4592362c`. The readings behind the seventeenth
note of 2026-10-15 to the fourth amendment (`plan/M5-tasks.md`; decision
"M5-mutdeep-f2, step 1, two results from one run that stops at the first").
No achates run and no probe: the head's sources and the builder's records
in `docs/notes/m5-mutdeep-f2-domain-data/k5-prepared/`.

## The stop rule, read in the code

- `frontend/diff/src/main/java/achates/diff/Diff.java`:76–84. With
  `stopAtFirstMismatch()`, "no method is started after a method has
  failed. The methods not started are not in the results … A run without
  a mismatch is complete and identical to one without this option."
- `Diff.java`:113–118. `runUnit` checks the shared `stopped` flag before
  each method and sets it after any `FAIL`. With `--jobs 1` the pool has
  one thread, so every later unit returns an empty list.
- `Diff.java`:288–309. A timeout line on either side is not a passing
  verdict, so it counts as a mismatch, and the method's status is `FAIL`.
  A limit-ended method sets the stop just as a wrong answer does.
- `frontend/cli/src/main/java/achates/cli/DiffCommand.java`:106, 236. The
  CLI's only run-level stop. `ConformanceCommand` and `EvidenceCommand`
  declare no stop option (their `@Option` lists). `EvidenceJudge` and the
  model batch have "batch stopped after N failure(s)": that ends rows of
  one unit, never another unit's result.
- `frontend/fixture/src/main/java/achates/fixture/FixtureBuild.java`:197–218.
  `runWitnesses` runs every witness and collects each refusal
  (`witness-run`). It does not stop at the first one.
- `mutation/RunCatalog.java`:
  - :86–87 (the class comment) and :1197–1208: a mutant's run has the stop,
    and "the control run of the unmutated copy has not, it runs every row".
    `mutantDiff` adds `STOP`.
  - :1325–1330: `diffCommand` fixes `--method all` and adds the owner's
    options (`--jobs`, `--cache-below`) and the extra words.
  - :1332–1341: `patchSuiteCommand` adds the stop only for `diff`.
  - :1385: the control's `diff` listing gets no extra words. :1413: the
    mutant's listing gets `mutantDiff(plant)`.
  - :1420–1426: MC2's stand-in lines, `stop` false.
  - :1434: `LINE_FLAGS` holds the stop as a harness flag. Round 11's F21
    lists it among the harness's options.
  - :1366: "a catch can end an entry early" (a mutant's suites).

## The builder's records

- K5d's differential at `4592362c` (`K5d/line-1`) was `diff --root <T_B⁺>
  --built <T_B⁺>/build/fixtures --method all --profile smoke
  --mutation-rows --jobs 1 --cache-below <copy> --stop-at-first-mismatch
  --cache <upper> <P3>`. It gave one method in one unit:
  `mutation.k5.K5Plant#wrong(II)I`, 58 mismatches out of 60 rows,
  memoized, and shown read. `#slow()I` was never started.
- K5d's conformance line (`line-0`) and evidence line (`line-2`) produced
  their four planted results. W's operation and the thrower were shown read.
  S's operation and the sleeper were not shown read. The upper's walk was
  empty (`readback-record.tsv`).
- K5c's differential (`K5c/line-2`) was the same B, run directly over a copy
  of `S_A⁺` with the tier's words and no stop. It ran 4,223 methods in
  16 units, 4,222 of them memoized, with one model timeout. `#slow()I`'s row:
  `fail 1 1 1 0 0 0 12020`, so the JVM side took 0 ms (read) and the model
  side 12,020 ms (its limit again). K5c added no entry.
- K5a's differential (`K5a/line-2`) had 110 failing methods (W's plant
  breaks `ishl` in the generated programs) besides P3's two.

## What follows from them

- The stop form gives both of P3's planted methods only if neither fails,
  and both fail by design. It reached W only because P3's unit came first:
  110 other failing methods were behind it.
- The stop is not a key input. W was read under B's key in the stop form,
  and the no-stop form read everything A kept. If a harness option moved a
  key, B would compute the result and keep it in the upper, and K5d's walk
  of the upper would be red.
