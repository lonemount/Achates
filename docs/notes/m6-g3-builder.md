# M6-G3: untrusted builder step

Scope: docs/notes/m6-g3.md section 7 step 3, after UD1 at `35305a57` and step-0 approval at `176c73be`. Lane S2, cores 16–19. No gate at this step; the test writer, triage and reviewer follow on this branch.

The format adds section 7.1 and section 14, keeping every existing heading and section 6 unchanged. `stop` and `entry` are file fields. The JSON part's `stop` is the header's class and rule as one string; `entry` is its ordered list of extraction ids. Existing `entries` retains its judged-method meaning. Ordinary listings' JSON has no new fields. The old Header constructor remains an overload.

## Writer and class-file APIs

`RawClass` uses a text-only model and a direct DataOutputStream serializer. It never calls ASM or a lifter. Numeric pool items use unsigned bit patterns, so every integer/float/long/double bit pattern can be written without interpreting a floating-point value. Explicit class `attributes { ... }` tables distinguish class attributes from those attached immediately to the preceding member. Empty byte strings are `bytes ""`. Forward references are resolved only after all labels are known. Class blocks, pool entries, members and nested attribute tables retain their written contents, including duplicates and arbitrary UTF bytes. A raw block closes the preceding ordinary class's parser context, even though its lines are removed before the ordinary parser runs.

The serializer computes exactly the lengths/counts named by RW2. The UTF writer works on Java UTF-16 code units: NUL becomes c080, each surrogate remains its three-byte modified UTF form. Raw hex bypasses that encoding entirely. Thus c080 itself is standard modified UTF for NUL; the real-lifter nonstandard control uses c181 (an overlong A). Pool indices stop at 65,534, including the unusable slot after long/double. Hand-written expected byte arrays cover every constant kind and nested/member/class attribute placement.

The entry lint reads declarations and literal UTF items only. Its id grammar follows local docs/ir-spec.md 2.2, including Unicode scalar names and the descriptor's slash-separated class names. It never decodes a raw UTF byte item. The rest of each Code payload remains the fixture writer's responsibility. MD1 checks regular file names in the built unit, following links, before constructing a Resolver; the same check runs after a compile memo restore. Tests plant a descriptor-candidate filename after compilation through a package-private directory-check seam, so the check cannot be replaced with a listing-name check.

## Failure and reader construction

The stop extraction is the exact SF2 Lifting.document call, inside GoldenIr.unit. Its existing catch body serves both kinds of unit; only the decided reading differs. Whole-string prefix/subject/rule/detail checks implement SF3 without splitting detail on line breaks. Internal failures and runtime failures retain their existing payloads, and machine failures still end the command. SF0 reads only the outer LiftFailure's internal flag; its VM walk includes suppressed exceptions at every depth, with identity-based cycle protection. Tests compare the ordinary and stop readings for every nondecided throwable they exercise, and cover decided LinkageErrors with nested internal exceptions alongside the same chains without an Error.

Build, listing and coverage skip class-file reads for stop units. Evidence skips its method judge entirely and counts passing stops after the fail count, only when positive. Stop extraction never reads or writes a memo entry, including when only its header changes. Any artifact at its IR/manifest/Lean/evidence path fails before an update can erase it. Dump emits no artifact for a passing stop, and a mismatch emits the normal unit error. The mutation runner calls the mismatch an oracle catch (`stop`) while keeping internal failures as harness errors and dump errors as changed parts only. Existing schemas, statuses, and other part-error detections stay unchanged.

P5's dump probes request one generated program explicitly (less than the command's default 50) and distinguish that command's generated output from fixture output. The existing dump implementation always invokes its generator and does not accept a zero-count generator invocation; this step does not change that unrelated behavior. P9's real verifier probe keeps its selected method well formed and adds an unselected method with `iconst_1; areturn` in an integer-returning class at 49, so the JVM's class verification, rather than the selected method's analyser, produces L12's decided failure.

## Compatibility

R3-O1: DiffUnits.java and StaticReadEvidence.java are unchanged. HeaderParser's bound pattern and Resolver's array-range lines keep their exact text; the new stop branches are outside the deep plants' anchors. R3-O2: every existing public/package signature of the edited classes is retained, including GoldenIr.unit/Outcome/UnitExtraction, the fixture APIs, and RunCatalog's records and entry points. The full module acceptance also compiles the existing callers. No review set, fixture, expected file, catalog row, comparison rule or build file changes.

All seven patches touching ClassFiles.java pass `git apply --check -p1` against a scratch copy outside the repository after UD1. No patch context needs refreshing, and no changed patch line is edited. The later reviewer owns the seven review-set changes; the step-0 approval file stays intact here.

## Acceptance

- Before the first assembler edit: `bin/achates fixtures build --out build/g3-before $(git ls-files 'tests/fixtures/*.asm')`: 79 built, no errors.
- Focused writer/header tests: 10 passed. Focused stop-judge tests: 7 passed; ordinary GoldenIr and PipelineFailures regressions also passed.
- Full module checks, mutation self-test, the after-build byte comparison, required foreground root Gradle command, and pre-commit t0: results below after completion. Logs are under `build/m6-g3-builder/`.

Completed lane checks:

- `./gradlew -q :frontend:fixture:test :frontend:cli:test :frontend:coverage:test`: PASS, W515.657 s. Fixture 118, CLI 524 ordinary plus 40 gate-tagged, coverage 35: 717 tests, zero failures/errors/skips. Logs: `modules.log`, `module-counts.txt`.
- `bin/achates mutate --self-test`: PASS (`RunCatalog self-test: all checks pass`), W38.769 s. P8 covers both suites, changed-only dump errors, and stop internal failures. Log: `mutation-self-test.log` (its deliberate STOP probes are expected negative controls).
- `bin/achates fixtures build --out build/g3-after $(git ls-files 'tests/fixtures/*.asm')` and `diff -r build/g3-before/assembler build/g3-after/assembler`: both exit 0, 79 built, no errors or byte differences. Log: `after-build.log`.
- R3-O1's 20 substitutions, run as substitutions only against scratch copies, all change their source: `anchors.log`. No review set was run as a record.
- Added two assertions after the full module run: P4's bytecode check rejects a copied failure-classification body (one method owns the four ordinary catch branches), and P7's exact bytes for a three-byte overlong NUL. The required root Gradle run below checks these final assertions with all ordinary tests; the gate-tagged tests themselves did not change.

Required foreground root command: `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` PASS, exit 0, W339.318 s (`root-gradle.log`). It ran after the final STATUS edit and checks the added construction/byte assertions; StopFixtureTest now has 8 passing tests, including the single-catch-body assertion. No known native-trace stop occurred. Load samples: `root-load-before.txt`, `root-load-after.txt`. The shell's user/sys timings exclude the Gradle daemon and are not a tier CPU measurement.

Pre-commit `make t0`: PASS, `total ok`, W43.4/60 s (limit 180), C78.7, f1.80, judged43.5, Q4/1, S240 CPU s. Every row ok; unchanged goldens; smoke 4,221/4,221 methods pass, 190,569 rows, zero mismatches/timeouts/crashes, all 4,221 memoized. Log: `t0.log`. No known-stop occurrence. The commit also runs the installed hook's own t0; no hook is bypassed. The step ends at the test-writer handoff, with no make gate or final review request on this lane.
