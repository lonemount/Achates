# C1-N1: builder merge step (d)

Builder, 2026-10-20, branch `C1-N1`, lane L2 (cpuset `9,11`, quota two
cores). Starting HEAD: `7bfeca569a3f43163a9c1e0cab52386603ac7f8a`.
This session performs only the operator's step (d); the reviewer owns
step (e), and lane T owns the gate, affected deep and final request.

## Committed prerequisite

Step (c) is committed: main `fbc3c8e60` merged at `f9332a4b2`, the
separate rule-5 reading at `88f733af0`, and the scoped-validation
handoff at `7bfeca569`. The starting worktree was clean, and
`git merge-base --is-ancestor main HEAD` exits 0. The constants patch
starts byte-for-byte main's, as step (a) and the handoff required.

## Port against the entry's defect

The catalog entry `lift-const-d4-all-fields-not-fixed` describes extraction
restricted to the fields the lifted methods request. That misses sharing
with another declared static final field, contrary to IR section 2.7 and
L38.5. Main's patch is the base, with the earlier `69b8ded8` port as the
form. Only this patch file changes:

- Both scan calls use the merged `Refusal.scan` API, whose result contains
  step 1 only. The mutant still substitutes an empty scan while discovering
  the run, collects that run's GETSTATIC field requests, then performs the
  scan with that set fixed.
- The second hunk includes the existing `Refusal.unreachable` call as
  unchanged context, preserving the merged lifter's separate step 2 after
  class and instruction-link refusals. Hunk positions/counts match the
  merged source.
- `ExtractedConstants`' requested-field collection and batch filter are
  byte-for-byte main's patch. Extraction still runs over requested fields
  alone, so the catalog's defect is unchanged.

`git apply --check --verbose` passes every hunk with no offset or fuzz.
No trusted source, catalog text, fixture, reviewed pin, rule, budget,
profile or input count changes. Applying/building the mutant is the
runner's operation on its isolated copy, never an edit to trusted sources
in this worktree.

## Validation

The full inventory command is `bin/achates mutate --check-planting --tier
quick`, without selection options. Each entry's result is retained in
[`c1-n1-merge-step-d/`](c1-n1-merge-step-d/). These are L2 compatibility
checks, not lane-T suite-cap or catch-rate records. All long commands run
in the foreground and are waited for in bounded intervals.

The system has no `/usr/bin/time`: that attempted timer exited 127 before
Gradle started. Recorded timings use Bash's `time` keyword instead;
Gradle's child-process CPU excludes its daemon and is not a tier-cost
claim. Results and the handoff are appended after the commands finish.

| Command | Exit | Wall s | Child CPU s | Result |
|---|---:|---:|---:|---|
| Required root `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` | 0 | 181.025 | 1.001 (daemon excluded) | Quiet output, no native-trace stop |
| `bin/achates mutate --check-planting --tier quick` | 2 | 3091.549 | 5175.991 | All 242 entries: 231 ok, 10 not applicable, one known harness error |

The frozen inventory snapshot is
`4ced0c00190f7ee9eea62b96c3d185acb040bb6b1651f1cf20259579510b50c8`.
An independent comparison of catalog ids with completed output confirms
242 results, exactly one per catalog id, with no missing, repeated or
unexpected entry. The full output is `planting.txt`; Bash timings are in
`planting-time.txt`, and timestamped host-load readings taken roughly
every ten minutes beside the foreground wait are in `planting-load.txt`.
Nothing was selected away or rerun to replace a result.

The ported constants patch is **ok**, applies/compiles and changes three
fixture parts (14.2 s). The existing narrow-argument patch is **ok**, with
one changed part (13.8 s). There are no stale patches. Every Java patch
applies and compiles, including those whose dump has no changed part.

The one failure is another occurrence of the previously recorded
`lift-cf2-name-only` harness error:

```text
assembler/java/spec/ArrStoreNarrow.error:1: internal-failure: assembler: spec.ArrStoreNarrow#boolStore(I)I: the JVM's check class failed for another reason than the verifier: java.lang.IllegalStateException: the reader failed during a link
```

The command's exit 2 is retained. This is not a successful planting or a
new patch failure. It matches the earlier compatibility record and
review/M3-T18's pinned finding; neither its patch nor the fixture changes.

The ten **not applicable** results all apply/compile but change zero
parts: `lift-cf1-compare-decoded-only`, `lift-cf1-unused-entries-skipped`,
`lift-cf2-off`, `lift-cf4-off`, `lift-cf4-nesthost-threshold-56`,
`lift-cf4-code-attributes-unchecked`, `lift-cf3-checks-used-classes-only`,
`own-statics-array-write-allowed`,
`own-statics-array-write-local-alias-missed`, and
`own-jdk-arraycopy-unequal-paths-accepted`. Their individual records remain
in the full output. The earlier inventory had eleven: the unchanged
`lift-jdk-link-interface-methodref` now changes one part on the merged
implementation (13.7 s). The two earlier stale patches now plant; together
these account for the move from 228 ok / 11 not applicable / three failures
to 231 ok / ten not applicable / one known failure. This is a planting
inventory, not a new quick mutation catch-rate result.

## Reviewer handoff

Step (e) follows on this branch after checking this step's commit. Its
existing obligations remain the merged `L5a` plant/README in
review/M5-F3b-f3 and the changed-line pins in review/M5-F3b. Reading the
pin reader's algorithm (plus/minus lines only, excluding diff headers)
and reproducing it with AWK and SHA-256 shows **two** hashes to review:

| Patch | Current reviewer pin | Ported changed-line hash |
|---|---|---|
| `lift-const-d4-all-fields-not-fixed` | `680d710c9fa56ecea43979b325ed0b605036349b8a05ed6fc635e81779ca7ceb` | `e79fa29ddae6be5b8ea30d12a7634086b1d10de3e21cffe3adf100d40edcda0f` |
| `lift-jdk-narrow-arg-range-unchecked` | `a42b94ffa7fe30ba60b01c681db66bbc3ae5bbc8cf9ae953534ee9ed6a469db7` | `4c660aa552a79aa090975b4d5763ef2960f612ba7adbff8cbb64caa8c5f97563` |

The constants patch's changed scan lines now name `Refusal.scan` rather
than `Refusal.reasons`; the added/deleted line counts and source paths
are unchanged. The reviewer owns the semantic read and all pin edits.
No review set is run or edited in this builder step. C1-N1 stays under
Tasks in progress, with step (d) done and step (e) next; its review document
and status remain untouched. No gate, affected deep, Done move or final
review request occurs on this lane.

## Commit validation

After the final STATUS edit, the required foreground root Gradle command
passed again: exit 0, wall 0.740 s, quiet output and no native-trace stop.
Standalone foreground `make t0` then passed, exit 0, all rows ok:
W6.8/180 s, budget 60 s, C8.1 CPU s, f1.00, judged 8.1/120 CPU s,
Q2/1. No step ended at its limit. Full logs and Bash timings are in the
data directory (`root-final*`, `t0*`). Neither root run had the known
native-trace stop, so this session adds no occurrence of that flake.

`git diff --check` passes. Trusted sources, fixtures, catalog and the
existing review document are unchanged from starting HEAD. The commit
contains only this task's STATUS changes, the one mutation patch and
these notes/logs. It goes through the unchanged pre-commit hook's own
`make t0`; no bypass, file hiding, budget or limit adjustment.

The initial commit's hook passed: W6.3, C/f7.4/120 CPU s, f1.00,
Q2/1 (`first-hook-t0.txt`). A final formatting check placed step (d)'s
record beneath step (c), under C1-N1's parent line as the brief requires.
After that STATUS edit the foreground root command passed again
(0.567 s, no native-trace stop), followed by standalone T0 (W6.2,
C/f7.3/120 CPU s, f1.00, Q2/1). Their logs are `root-status-nesting*`
and `status-nesting-t0*`. The same commit is amended through the ordinary
hook again; the patch and inventory results are unchanged.
