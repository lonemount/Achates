# M8-T5v — the listing's verdict and its encoded records

Base: `fa9e920cb` (`Merge M8-T5u`), `main`'s head on its first-parent line.
Scope: decision "M8-T5b", round 10, items 97, 98 (ii) to (vi), 99 and 104, and
`M8-T5:plan/M8-tasks.md`, "M8-T5v"; the design is `M8-T5:docs/notes/m8-t5b-binding.md`,
"The verdict in Lean and the encoded listing (round 10)". Untrusted paths only:
`scripts/check_statements.lean`, `scripts/check-proof-statements.sh`,
`scripts/audit-axioms.sh`, `docs/proof-regression.md`, this note, and a comment of
`scripts/proofs.sh` that described the shell's old witness and module rules.

## What changed

- **`scripts/check_statements.lean`.** `verifyTagged` accepts into an array
  (`verifiedNames`); after the loop `AchatesProof.Templates.checkBindings env
  verifiedNames` gives the pairs, each a `refused` record, then exactly one
  `verdict<TAB>bindings<TAB>ok|refused`. The header gains `, <b> bindings refused`
  after `<r> refused`. The program's own `moduleOf` is gone (the library's
  `AchatesProof.Templates.moduleOf` is used). `enc` (of the UTF-8 bytes: 0x20 to 0x7E
  other than `%` as they are, every other byte `%` and two uppercase hexadecimal
  digits) is applied by one function, `record kind fields`, to every field after the
  kind of every record (`statement`, `witness`, `module`, `refused`, `verdict`,
  `axiom`, `type`), so no record is written without it; the name of each `# left out`
  line goes through `enc`. `oneLine` is removed (a reason's line breaks are bytes like
  any other). The header comment says the records, the verdict and the encoding.
- **`decide` of `scripts/check-proof-statements.sh`.** One awk function `valid`
  (`^([ -$&-~]|%[0-9A-F][0-9A-F])*$`, each `%XX` canonical: below `20`, `7F` and above,
  or `25`) is applied to every field of every record and to the name of every
  `# left out` line, else `unreadable listing line`, exit 2. Exactly one `verdict`
  record, else exit 2; refused (exit 1) unless `ok`; each `refused` record printed as
  `check-proof-statements: REFUSED, <declaration>: <reason>`; the `statement`
  record's template and fingerprint against the doc, their forms validated. No
  `witness` or `module` record is read for a decision (the maps `witnessed`, `mod` and
  `known` and the three refusals went). Exit 2 on: a second `statement`, `witness`,
  `module` or `refused` record of one declaration, a second `verdict`, a `module` record
  of a declaration no `statement` or `witness` record names, a record of an unknown kind
  or of another arity, no header, no `verdict`.
- **`audit` of `scripts/audit-axioms.sh`.** The same validation (its own copy of the
  function), for every record kind (`verdict` is a kind it skips); a second `type`
  record of one axiom (equal or not) and a repeated `axiom` pair are unreadable; its
  patterns are unchanged.
- **Two rules beyond the entry's text, both needed by its acceptance.** (1) A comment
  line is the header, `# left out: <name>` or `# left out (axiom, the audit's): <name>`
  and nothing else, in both readers, and a second header is unreadable: the plant of
  item 97 (2) is `axiom<TAB>…<TAB>propext` then `#<TAB>sorryAx`, which a reader that skips
  every line starting with `#` never reads; "refused or unreadable, never ok" needs the
  `#<TAB>sorryAx` line to be unreadable. (2) The names of the `# left out` lines are
  validated like fields (the entry encodes them; a reader that checks the encoding
  checks them).

## Where the entry's text and the measurement differ

1. **`diff` of the old and the new listing on the snapshot is not the `verdict` record
   and the header alone.** It is those, and 14 `axiom` lines of the *library* whose
   declaration names hold `«…»` (e.g. `AchatesProof.Models.Cell.«#T».mk.injEq`,
   `AchatesProof.FixpointCheck.«_aux_…#assert_all_jresult_fixpoints_1»`): `«` and `»`
   are the bytes `C2 AB` and `C2 BB`, so `enc` writes `%C2%AB…%C2%BB`. Every
   `statement`, `witness` and `module` record of the twelve statements and twelve
   witnesses is byte-equal; no line other than the header, the verdict and those 14
   differs (31 lines of `diff` output: the old header, the new header and verdict, 14
   old, 14 new). The entry's "a plain ASCII name is unchanged" holds; the library has
   14 non-ASCII names, which the decision's measurement of the twelve statements did
   not reach.
2. **`%23`.** Item 97 (2) says the name `«A<TAB>propext<LF>#»` prints as
   `A%09propext%0A%23`. By the encoding of item 98 (iii) `#` (0x23) is a byte from
   0x20 to 0x7E and stays itself: it prints `%C2%ABA%09propext%0A#%C2%BB`, and `%23` is
   not canonical (the readers refuse it). Built as the encoding says; the self-test
   uses `#`, and the real F1 listing (below) shows `…%0A#%C2%BB`.
3. **`tools/audit-internal-name.sh` of `M8-T5j` cannot exit 0** (since M8-T5l/M8-T5m the
   scan refuses `native_decide` at step 2: `docs/notes/m8-t5m.md`, "2", and
   `docs/notes/m8-t5o.md`, line 135); it exits 2 on this branch as it did before. The
   property it pins is shown by `docs/notes/m8-t5m/past-the-scan.sh` (Lake directly,
   then the listing and the audit): `_nd` and `nd` are both refused by the audit
   (below).
4. **A private name that two declarations share.** `userName` drops the
   `_private.<module>.0.` prefix (the check always did), so two private declarations of
   one name in two modules print as one name; two `statement` records, or two `axiom`
   pairs of the same axiom, are now unreadable (exit 2) as item 98 (v) says, where they
   passed before. The snapshot has none (0 repeated pairs among 1,760 names with an
   axiom, 12 statements); a future one is a rename in the suite or the library.

## Runs (foreground; lane T, cores 0,2,4,6; base `fa9e920cb`, implementation `dd836850d`)

| Command | Exit | Wall | Deciding output |
|---|---:|---:|---|
| `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` (cold, before the first commit) | 0 | 207 s | no output; no M6-flake3 occurrence |
| `bash scripts/check-proof-statements.sh --self-test` | 0 | 18.4 s (14.5 s before) | `self-test: ok` |
| `bash scripts/audit-axioms.sh --self-test` | 0 | 1.9 s | `self-test: ok` |
| `docs/notes/m8-t5v/enc-probe.sh` (`#guard`s on `enc` cut out of the program, a reference decoder, injectivity) | 0 | 6 s | `enc-probe: ok (19 guards)` |
| `make proofs` (branch, empty suite) | 0 | 6.0 s | `check-proof-statements: ok (0 statements, 0 witnesses, 0 templates in the doc)`; `proofs: ok` |
| `bash docs/notes/m8-t5m/snapshot.sh build/m8-t5v-snapshot` | 0 | 0.2 s | 47 files from `M8-T3a` `9d034924e`, `M8-T3b` `132a3b71e`, `M8-T3c` `c8f261e6e`; the doc of `M8-T5` `055cd0ab6` |
| `ACHATES_CLI=bin/achates make -C build/m8-t5v-snapshot proofs` | 0 | 23.0 s | `audit-axioms: ok`; `check-proof-statements: ok (12 statements, 12 witnesses, 4 templates in the doc)`; `proofs: ok`; listing: header `…24 verified, 0 refused, 0 bindings refused…`, `verdict<TAB>bindings<TAB>ok` |
| `tests/fixtures/review/M8-T7-r9/run.sh .` | 0 | 20.2 s | the quoted name and the plain control both `REFUSED, falsePrecondition: theorem falsePrecondition has no witness: no verified declaration of its module carries achates_witness_of falsePrecondition`; `PASS: both names preserve the missing-witness refusal` |
| `tests/fixtures/review/M8-T7-r5/run.sh .` | 0 | 19.3 s | F1, F2 and the control ok (`rootVacuous has no witness` is a substring of the reason) |
| `tests/fixtures/review/M8-T7-r6/run.sh .` | 0 | 1.3 s | both lines ok |
| `tests/fixtures/review/M8-T1b/run.sh .` | 0 | 7.1 s | `M8-T1b review: ok` (the `statement` and `witness` lines it matches whole are unchanged) |
| `tests/fixtures/review/M8-T5q/run.sh .` | 0 | 3.2 s | `Line.lean ok`, `scan ok` |
| `tests/fixtures/review/M8-T5j/tools/audit-internal-name.sh build/m8-t5v-snapshot <dir>` | 2 | 15.2 s | as before this task: `_nd: the run did not reach the audit` (the scan refuses `native_decide` at step 2) |
| `docs/notes/m8-t5m/past-the-scan.sh build/m8-t5v-snapshot <dir> _nd` and `… nd` | 0, 0 | 12.6 s each | `audit-axioms: REFUSED, ProofRegression.ProbeNd._nd uses the axiom …_nd._native.native_decide.ax_1` (and the same for `nd`): `_nd` is refused like `nd` |

The sets `M8-T7-r5`, `M8-T7-r6` and `M8-T7-r9` are on branch `M8-T5` only; they were
read with `git archive M8-T5 tests/fixtures/review/M8-T7-r{5,6,9}` into
`build/m8-t5v/sets/` and run with `.` as the root (their `run.sh` take it as `$1`).

### The old and the new listing on the snapshot

The old program is `git show fa9e920cb:scripts/check_statements.lean`, run in the
snapshot after the new `make proofs` (`lake env lean --run`, the same modules):

| File | Bytes | SHA-256 |
|---|---:|---|
| `build/m8-t5v/snapshot-listing-old.txt` (4,107 lines) | 230190 | `81535f1c92b7820955e1baaa22b02be16530b070776478fe3d26f9d344466696` |
| `build/m8-t5v/snapshot-listing-new.txt` (4,108 lines) | 230342 | `6db8619a4d7ff7f32ef3090aaa5e9a0d83e3708085e31a41d0769402483eb20a` |

`diff old new`: line 1 (the header, `, 0 bindings refused` added), one added line
`verdict<TAB>bindings<TAB>ok`, and the 14 library lines of item 1 above. Nothing else.

### The real F1 listing (set `M8-T7-r9`)

`renamed.listing` of the set's evidence directory, the non-audit records:

```
witness	%C2%ABx%09zeroRemainder%0Amodule%09zeroRemainder%09zeroRemainder%0Awitness%09renamed%09falsePrecondition%0Amodule%09renamed%09ProofRegression.RenamedWitness%0A#%C2%BB.achatesWitness	zeroRemainder
module	%C2%ABx%09zeroRemainder%0Amodule%09…%0A#%C2%BB.achatesWitness	ProofRegression.RenamedWitness
refused	falsePrecondition	theorem falsePrecondition has no witness: no verified declaration of its module carries achates_witness_of falsePrecondition
verdict	bindings	refused
```

one `witness` and one `module` record where the old program printed six lines.

### The self-tests

`check-proof-statements.sh --self-test` (the existing cases keep their expectations; the
fabricated listings gain their `verdict` record by `t`, and the cases of the removed shell
rules are now the library's pairs as `refused` records): names holding a tab, a newline,
`%`, `«»` and a non-ASCII letter (nine encoded spellings) in a `# left out` line of each
kind and in every record kind, run under a plain twin and under the encoded name, equal
exit status and equal words but for the name, for `verdict ok` and `refused`; the F1 listing
as the old program printed it (exit 2) and as the new one does (exit 1, the library's
reason); `%41`, `%20`, lowercase `%0a`, `%4`, `%`, `%%25`, a raw CR, a raw non-ASCII
character and a raw `0xFF` byte in a field of each of ten places (exit 2), the canonical forms
that pass; a raw tab (five fields); a second `statement`, `witness`, `module`, `refused`
record of one declaration (equal or not), two `verdict` records in three orders, a `module`
record of an unnamed declaration, no `verdict`, a verdict of another word, a second header, a
comment of another kind, `#<TAB>sorryAx`; the template and fingerprint forms; and that no
`witness` or `module` record is read for a decision.
`audit-axioms.sh --self-test`: the same names under plain and encoded spellings in every
record kind, with the `bv_decide` certificate name and type holding the characters in a
component, `sorryAx` and another axiom; the invalid fields in twelve places; a repeated
`axiom` pair, a second `type` record (equal or not), a second header, a comment of another
kind; and the plant of item 97 (2) in three forms: the two-line form (`axiom … propext`,
`#<TAB>sorryAx`: exit 2, "a comment that is no header or left-out line"), the raw old
print (exit 2) and the encoded name (one record, refused by name: exit 1).
Mutations tried by hand: dropping the canonical-`%XX` rule (20 failures in `decide`'s self-test, 24 in
the audit's), the duplicate rule of `decide` (7), the comment rule of the audit (3).

### Each prover branch alone

`docs/notes/m8-t5v/branch-snapshot.sh <branch> <dest>` is `snapshot.sh` for one branch;
`ACHATES_CLI=bin/achates make -C <dest> proofs` on each, all exit 0, `audit-axioms: ok`, one
`verdict<TAB>bindings<TAB>ok` in the listing:

| Branch (tip) | Files | `check-proof-statements` | Wall |
|---|---:|---|---:|
| `M8-T3a` `9d034924e` | 16 | `ok (4 statements, 4 witnesses, 4 templates in the doc)` | 12.4 s |
| `M8-T3b` `132a3b71e` | 16 | `ok (4 statements, 4 witnesses, 4 templates in the doc)` | 15.4 s |
| `M8-T3c` `c8f261e6e` | 15 | `ok (4 statements, 4 witnesses, 4 templates in the doc)` | 16.1 s |

and the three together: 12 statements, 12 witnesses (above).

## The gate

`make gate`, once, in the foreground of the session (started with `setsid nohup` and waited on with a
foreground poll, because a tool call ends at 10 minutes), lane T, cores 0,2,4,6, the tree at
`c0ce5d8b4` (implementation `dd836850d`): **exit 0**,
`total ok wall=644.3 budget=600 limit=1800.0 C=1966.9 f=1.00 judged=1966.9 Q=4/1 S=2400.0 (wall over the budget)`.
Judged by CPU over the probe's factor the gate is within its share (1,966.9 of 2,400 s); the wall is over
the budget by 44 s, which the rule counts as over budget only. Every step row is `ok` (104 of them
memoized), no set over its cap, nothing ended by the limit. Load at the start 0.5, at
the end 2.0. The `proofs` step: 3.1 s (the stored listing audited and decided again);
`M8-T1b` 8.6 s and `M8-T5q` 4.1 s ran; `M8-T5j` and `M8-T5u` were memoized. The gate's Gradle step
(553.3 s) and `build of generated code` (88.2 s) were the long ones. The two self-tests ran in the gate's own
checks (`scripts/gate.sh`, lines 2565 and 2569). Raw log: `build/m8-t5v/gate.log`, 1,560,257 bytes,
SHA-256 `c70368a3fb9b3746ddceb28a76cfc6995760d23a5a627cee85938e3e7bbbf40e`; its `STOP:` lines are
the expected stops of the catalog tests' plants.

Not changed: the labels of those two checks in `scripts/gate.sh` still read "a theorem without a witness
and a witness naming no theorem" (line 2569) and are not edited here, so that the gate's own bytes stay as
the gate ran them; the self-test they name now covers the library's pairs (a task that next touches
`scripts/gate.sh` can reword them).
