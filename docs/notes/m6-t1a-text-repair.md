# M6-T1a text-reader repair — 2026-10-13

Continuation from `13110185`, after the failed lane-T gate recorded in
[m6-t1a-gate.md](m6-t1a-gate.md). The person's repair brief requires the text to
obey the existing review-reader contracts, standalone affected sets, the normal
T0/hook, and another **M6-T1a · ready for its gate on lane T** handoff. No gate
runs in this continuation; no Done line or text review request is made here.
The container reads `cpu.max` as `400000 100000` and
`cpuset.cpus.effective` as `16-19`, the specified interim four-CPU lane.

## The text repairs

`tests/fixtures/review/M1-T1a/tools/Canon.java` 99–143 reads every inline code
span in section 10's Violation column as an executable patch. V-FLAG-1's cell
now contains only `add: set /methods/0/params/0/unsigned true`. Its compiler
explanation and the illustrative forbidden slots/mixed-compiler case are a
separate prose paragraph below the table, without code spans. The requirement
cell is unchanged from the checkpoint, including the whole-document compiler
condition and the receiver/type restrictions.

Every rule row of sections 9a and 10 through 10d was compared to the pre-text
checkpoint `3e9043ca`. Only V-FLAG-1 (10) and V-CLS-1 (10c) have requirements
changed by this branch; both Violation cells now equal their pre-text bytes.
All **102 Violation cells** equal that checkpoint, including every V-CLS-1
patch. The **44 inline spans** read in section 10, excluding V-SYN-1's byte
examples as Canon does, all match the existing executable-patch grammar.
Section 10c retains its backticked rule ids, which keep the old M2 reader's
inventory at 82 patches. No patch, example or reader is changed to make a
different verdict count as a violation.

The broader reader inspection found another formatting fault in the branch's
new ownership 6.2 inventory: M4-T3b's `tools/index3b.py:100–148` reads every
table from the 6.1 heading to the 7 heading as the existing five-column evidence
table. The four new three-column inventories produced **86 syntax errors**
(four headers and 82 entries), although the 32 actual evidence rows still
parsed identically. Ownership 6.2 now presents those **82 entries as lists**;
every original file/snapshot, selector and rule cell is retained byte for byte,
in order. The same reader now returns the same 32 evidence rows and zero
syntax errors. Neither its scope nor its five-column contract is weakened.

## Review-reader inspection

The source/declaration inventory was made with:

```sh
rg -n '(ir-spec|ownership)\.md' tests/fixtures/review -g 'run.sh' -g '*.java' -g '*.py' -g 'reads'
```

It finds 372 references. The runtime document selectors below were checked;
other matches are descriptions of the specs implemented by independent readers,
output text, or dependency declarations. The repair adds no new reader syntax.

| Set / reader checked | Form it reads and result |
|---|---|
| M1-T1a / `Canon.spec`, `Canon.patches` | Section 11 source/example markers and fences; every section 10 Violation code span. All markers/examples retained, 44 executable patches; full set passes alone. |
| M2-T1a / `Judge.examples`, `Judge.patches` | Section 11 source/example markers and fences; unbackticked rule rows and their Violation columns across the file. All source/example bytes retained, exactly 82 patches; full set passes alone. |
| M2-T1d / `Blocks.examples` | M2 source/example pairs through `Judge.examples`; unchanged section 11 payload. |
| M3-T4a / `objdocs.py` | `example-m4` markers and JSON fences; unchanged payload. |
| M4-T16b / `Review16.example` | The `m4-leaf` source/example markers and fences; unchanged source and JSON bytes. |
| M4-T4a / `Objects4 examples` | Named `example-m4` markers and JSON fences; unchanged payload and naming text. |
| M4-T3b / `index3b.parse_table`, `rule_names`, `rule_reject_codes` | Five-column rows throughout 6.1 to 7, section 6 rule tokens/reject codes, and cited prose/anchors. The new 6.2 lists preserve the original 32 rows; full set and all its plants pass alone. |
| M5-T1a / `Text1` | IR 2.7's JSON fence, L38.3's grammar bullets, M5 reason sentence, and all L38 table rows in both docs. Its 2.7/L38 selections and L38 table rows equal the pre-text bytes after the list conversion. |
| M5-T2a / `run.sh` Python readers | Naming's JDK/model table, the template-entry wording and section 7.2. Naming is unchanged; IR 7.2 equals the pre-text bytes. |
| M3-T12 / `reads` | Declares IR spec as a Gradle test input; no additional document-format reader. The fresh T0 runs the affected IR tests. |

The IR module's `SpecDoc.patches` reads section 10 through 10c's final column
and both rule-id spellings; `InvalidDocumentsTest` holds its generated invalid
inventory to those patches. It is covered by the fresh T0. M4-T1a's `Review4`
was also inspected: it reads the committed valid-document resources and its
four replacement patches, rather than parsing new documentation columns.

All **36 IR JSON blocks**, **three ownership JSON blocks**, all source/example
markers, **18 M1/M2 source blocks** and **six M4 source blocks** retain their
pre-text bytes (`3e9043ca`). The IR 6a metadata tables have no additional literal
document reader in this inventory. Their rule meaning remains the text's future
review scope, separate from this format repair.

## Standalone validation and T0

Each review command ran alone in the foreground. Bash `time` supplies raw U+S
and wall time below; these light-lane runs are not a lane-T cap measurement or
T1/T2 tier record. The initially attempted `/usr/bin/time` wrapper was absent
and started no reader; the actual runs used Bash's builtin.

| Command | Result | Wall s | Raw CPU s | Log |
|---|---|---:|---:|---|
| `bash tests/fixtures/review/M1-T1a/run.sh .` | PASS, exit 0; 44 patches, including V-FLAG-1; examples, fixtures and all three JVM modes pass | 10.835 | 20.003 | [M1-T1a](m6-t1a-text-repair-m1-t1a.log) |
| `bash tests/fixtures/review/M2-T1a/run.sh .` | PASS, exit 0; 82 patches, examples, fixtures, depth documents and plants pass | 14.561 | 25.757 | [M2-T1a](m6-t1a-text-repair-m2-t1a.log) |
| `bash tests/fixtures/review/M4-T3b/run.sh .` | PASS, exit 0; 32 rows, 140 paths, 347 parts, 585 results; 17/17 table plants and 9/9 result plants reported | 4.879 | 6.846 | [M4-T3b](m6-t1a-text-repair-m4-t3b.log) |
| `make t0` | PASS, exit 0; every check row ok | 74.6 | 222.5 | [T0 and its table](m6-t1a-text-repair-t0.log) |

T0 reads f1.00, Q4/1 and the 240 CPU-second share; judged C is **222.5**,
within that share, and no step ends at the 180-second limit. The fresh IR XML
reports **164 tests, zero failure/error/skip**, including DepthTest 22/22 and
InvalidDocumentsTest 5/5. AchatesExec builds; affected fixture/golden/differential
steps report no affected fixture or result. No retry, host-load wait, test/JVM
flag, stack, budget, cap or input-count change was made.

`git diff --check` passes. This continuation edits only `docs/ir-spec.md`,
`docs/ownership.md`, `STATUS.md` and its notes/logs. No tracked review fixture,
trusted implementation, golden, promise, governance or review-status file is
changed. The three step-0 rounds remain in `docs/reviews/M6-T1a.md`;
**R3-N1 remains open for the architect**. The ordinary commit hook must pass T0
again to save the handoff; it is not bypassed. Lane T still owns the gate, Done
line and text review request, and merge still waits for C1's close.
