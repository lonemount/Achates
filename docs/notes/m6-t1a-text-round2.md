# M6-T1a text review round-1 repair — 2026-10-13

Historical round-2 request: its suffix-filtered search missed the two M5-F3a
plant-table parts found at `96ce9556`. The corrected script and rerun counts,
ledger and validation are in [m6-t1a-text-round3.md](m6-t1a-text-round3.md).
The original output and counts below remain the record of that rejected round.

Base `1548d2e8`, the text's round-1 rejection. This continuation repairs F1
by class and answers F2 as the person directed. Decision "M6-T1a-r2" and the
three step-0 rounds remain the design; no rule, reason code, assumption word,
comparison, implementation, fixture or golden changes here. Lane S has
`cpu.max = 400000 100000`, `cpuset.cpus.effective = 16-19`. No host-load wait
or lane-S gate is made.

## F1: source and record search

The search is the read-only [search script](m6-t1a-text-round2-search.py),
run from this worktree's root:

```sh
python3 docs/notes/m6-t1a-text-round2-search.py > docs/notes/m6-t1a-text-round2-search.txt
```

It starts with `git ls-files tests/fixtures` and `rg -l --pcre2`, including
Kotlin, Java and assembler sources, review generators/scripts, JSON goldens
and text pins. Its printed expression selects every T? spelling, a true
nullable fact, NULLABLE_FIELD/NULL_ELEMENTS, null constants/stores, the new
intrinsic descriptor and the raw U+0085 detail. The complete path census is
[search.txt](m6-t1a-text-round2-search.txt): **8,166 tracked candidate-format
files, 726 matching files**, and **250 NULL-reason method/compiler records**,
each joined to its IR to distinguish lifted bodies from refused records.
These are search hits, not 250 admissions. Compiler variants and repeated
constructor names are retained with their full owners in that census.

The source declarations and selected IR/class records were then read against
KN1/KN2 and 4/5.0, and the review sets' own expected pins were read too. To
check that the source spelling had missed no type alias or generated accessor,
the existing Facts reader was compiled from the current reviewer source into
build/m6-t1a-text-r2/cls and run over the already-built fixture class files:

```sh
javac -d build/m6-t1a-text-r2/cls -cp 'build/rv6t1a/lib/kotlin-metadata-jvm-2.4.20.jar:frontend/cli/build/install/achates/lib/*' tests/fixtures/review/M6-T1a/tools/Facts.java
java -cp 'build/m6-t1a-text-r2/cls:build/rv6t1a/lib/kotlin-metadata-jvm-2.4.20.jar:frontend/cli/build/install/achates/lib/*' Facts build/fixtures/kotlinc > build/m6-t1a-text-r2/fixture-facts.txt
```

The nullable projections are retained in
[facts.txt](m6-t1a-text-round2-facts.txt). This uses the pinned library and the
approved rule reader, not a new metadata mapping. It reads bytes only, starts
no fixture build and touches no store. The library/API inspection is the one
already recorded in m6-t1a-r1/r2 and m6-t1a-text; this census adds no API claim.

The supplementary inventory's [source/selector ledger](m6-t1a-text-round2-parts.tsv)
has **106 affected parts: the reviewer's 22 plus 84 more**, and **seven explicitly
unchanged controls**. A part is a source/pin path plus its recorded selector;
javac/ECJ or the normal/stripped variants share a count but are named in the
entry. The earlier nullable-local candidate families and callers remain in
6.2 and are not added to this supplementary count. Each supplementary part
is in 6.2's path/selector/reading entry form. That section describes what
moves (IR flags/class records, verdict/reason pins, resolutions or models),
including parts that retain a verdict for an independent reason. Predictions
are rule readings for the implementation owners to measure, not fresh goldens.

The substantive omissions repaired are:

- OwnNullFieldSetter.set's NULLABLE_FIELD becomes ALIAS_STORE; the nullable
  OwnNullReturn parts admit null. Neither is an unchanged boundary control.
- FieldDefaults' nullable fields/constructors and their callers, nullable
  parameter tests, and nullable fields of still-open boxed/platform classes
  also require changed records; a stable verdict does not imply stable IR.
- The nullable review members retain their recorded owners/selectors, including
  KRHold's constructor, getter and setter, KtKt/IntrinsicsKt, the two Wrap
  support constructors and their selected Pt/Late boundaries, and KtAlias's
  deep return. The Wrap support constructors are not falsely called selected
  golden methods.
- The new L29 row moves the two assembler pins and outerCast's old refusal.
  M4-T1d's maybe-null/check probes, M5-T2c's orNull and M4-T2b's refused second
  store are included: the last changes a pinned W while remaining rejected.
- The text's own review set retains its fact pins but must rederive the
  checker/lifter readings listed from expected/verdicts.txt, including the
  stripped outer, stale-allocation and post-null-store cases.
- M5-T2a's two accounts of Nel2.f's raw checker detail now name the U+FFFD
  spelling and sanitized ordering; its IR id and callee list do not change.

The existing ValueInitOrder Types.lean and naming's M4 conventions were also
read: Wrap.pt/late are already Option fields. The new flags admit their default
absence; they do not add a Lean type or require byte changes in the selected
Pt/Late constructors' Ref-only stores. The inventory names that class-record
and boundary change explicitly. More generally a newly permitted M-at-test
reading requires model rederivation, not a claim that every such function must
produce different Lean bytes.

The exclusions were checked from the records, not inferred from file names.
A refused record (UnsupBoxing, UnsupStringParam/Collection's nullable returns,
and generated equals on Any?) has no params/ret slot to flag. The nullable
String exception constructors are consumed by L35, not emitted method records.
An element T? gives no row flag; partial/object-array construction stays a
lifter refusal. A constant Null and a local T? alone give no metadata flag.
Unflagged Java fields/returns/arguments retain their null boundary. M5-T1c's
rb38 and the static extraction/null-row pins in M5-T1d retain those lifter
rules. M4-T16d's unset-field constructor and the other M4-T1d/T2b DA,
value-receiver-leave, stale/multiple-path, unflagged null-argument/return and
row-store controls retain their independent rules; the moved check/base and
W cases are separately named. Existing write-rule census controls keep the
covering/root distinctions explained in 6.2 and the r2 note. Review/M4-T2a's
module-info class has IR records only, no pinned checker verdict to move.

## F2: M5-T11 runs separately

**M5-T11 runs separately; its text notes are not in this diff.** There is no
M5-T11 branch (`git show-ref --verify refs/heads/M5-T11` finds none). The person
explicitly instructed this repair to record that scope rather than write those
notes. The architect must confirm this departure from M6-T1a's plan line
("It also takes") before merge. No M5-T11 note or rule is silently claimed
implemented. This same scope statement is appended to m6-t1a-text.md.

## The five wording notes

N1 uses the reading/printing of the same bits and input builder's edge values,
leaving M6-T2a's comparison text with its owner. N2 makes section 5's field
heap-read row carry the field's nullable bit, consistently with 5.0 and the
existing paragraph. N3 explicitly leaves non-ASCII field names for M7's
selector-format work; it adds no refusal to the approved class-name guard.
N4 replaces the blanket unchanged-boundary sentence with per-part readings;
a local T? alone still supplies no flag. N5 says in section 9 that naming's
Option conventions remain unchanged and E1–E3 supply M6-T1e's new emission.

## Validation and gate decision

`bash tests/fixtures/review/M6-T1a/run.sh .`, with the pinned metadata jar,
**PASS, exit 0: 94 ok, zero failed, zero skipped**. Bash time reports
W15.700 s, U33.022 + S1.793 = **34.815 raw CPU s**. This standalone lane-S
reading is acceptance of the repair, not a lane-T cap record. Full output:
[m6-t1a-text-round2-review.log](m6-t1a-text-round2-review.log). The independent
inventory check names all 22 required parts, zero missing; all earlier pins
remain unchanged.

Foreground `make t0`: **PASS, exit 0**, W74.7/180 s, C/f223.2/240 CPU s,
Q4/1, f1.00; every row ok, no limit end and no retry. It re-executed the IR
module's **164 tests**, zero failures/errors/skips (XML timestamps within this
run, 23:06:22–29 UTC), including DepthTest 22/22 and InvalidDocumentsTest 5/5.
The over-60-second wall time is not a budget failure: the judged CPU is below
its four-core share. Full output/table:
[m6-t1a-text-round2-t0.log](m6-t1a-text-round2-t0.log). No test flag, budget,
cap, input count, probe or hook was changed. The normal commit hook enforces
T0 again.

`git diff --check` passes; all **36 IR and three ownership JSON examples**,
and every executable validator patch retain their round-1 bytes. The repair
changes only docs, the inventory and its read-only search/evidence notes.

**No new lane-T gate is needed.** "Every text task", item 2, requires one
lane-T gate before the text review; it passed at `69acdf35` (W232.7 s,
C/f695.5 s, 111 rows / 87 sets). The repair adds no implementation, fixture,
golden, executable example or validator-patch change. Its newly added reviewer
inventory check passes in the standalone set, and its affected IR examples
pass fresh in T0. The person's lane-S repair instruction specifically asks
for this decision after those checks. The earlier lane-T gate remains the
task's gate; nothing timed is rerun here. The operator's merge gate remains
required after C1 closes.

Round 2 is requested in docs/reviews/M6-T1a.md on `main...M6-T1a`. The round-1
text verdict and all three step-0 rounds remain byte for byte below the new
request (SHA256 from "Text, round 1" through EOF:
`925081e867d247adade9f0e682da655893f21b68af253b9841234316381332a1`).
R3-N1 remains the architect's coverage question. Merge still needs the text
approval, C1's close and the architect's confirmation of the M5-T11 scope.
