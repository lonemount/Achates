# Review set M4-T3b: the fixture index of `docs/ownership.md` 6.1

**The property** (plan/M4-tasks.md, M4-T3b, "Review"): every fixture the index names exists, covers its rule, and has a
passing result; and what the text of 6.1 says about the names holds. A cited part declares the row's `rule:` token, verdict
and evidence kind (`docs/fixture-format.md` 3.3, 4, 6.2); Java parts are built by `javac` and `ecj` and Kotlin parts by
`kotlinc`; every method that a cited part judges has a saved result under each compiler that passes
(`tests/fixtures/expected/evidence/<compiler>/<path without extension>.evidence.json`, 12.1).

The set keeps the index true after the merge: a later change to a cited header, a selector, a saved result or the table
fails the gate here.

## Files

| File | What it is |
|---|---|
| `run.sh [--deep] [<root>]` | The driver. Gate part: checks 1 and 2 below, about 8 CPU s. `--deep` adds check 3. |
| `tools/index3b.py <root> <listing.json> [--plant] [--power] [--notes]` | A second reading of 6.1 from the text alone. It parses the table and its prose, the rules of section 6 and the reject codes of their table, each cited header (its own parser of fixture-format sections 2 to 4), the active state (3.1: STATUS.md's milestone and waiting entries), the class files of the build (its own class-file reader: the implicit entry and the selectors of section 4), the saved results, and `plan/coverage.toml`. The tool's `fixtures list --json` is read only to compare: each part's fields and each part's judged methods must equal this file's reading. `--plant` plants 17 tables and 10 saved results in memory, and each must be reported. `--power` measures the construct predicates. `--notes` prints the cited ACCEPT methods with no construct of their own (helpers, callees). |
| `tools/constructs.py` | Check 11: for each cited ACCEPT reference (row, file, compiler), some cited method's IR golden (`tests/fixtures/expected/ir`) contains the construct that section 6's "Accepts" column gives the rule: a write through a parameter path, a fresh root moved or returned, a reborrow used, a reference local assigned in an arm, a full allocation, a null test or `check.nonnull` of a parameter, a call, a class type, a reference field stored or a constructor of a class with one, a call with two reference arguments, a call cycle, a resolved call or `closed_world`, a `nullcmp`, a `throw`, a record type. It also checks that a `cha` call has `closed_world` in the manifest golden. |

## The checks (index3b.py)

1. The rows are the 17 rules of section 6, in order, an `ACCEPT` and a `REJECT` row each, `monitors` and `statics` `REJECT`
   only; an `ACCEPT` row's evidence is `diff+monitor`.
2. Each reference is `[<path>](../tests/fixtures/<path>)` with a `.java` path under `java/` in the Java cell and a `.kt` path
   under `kotlin/` in the Kotlin cell; the file exists; `records` has no Kotlin cell.
3. The header parses, its compilers are `javac, ecj` or `kotlinc`, and the listing reads each cited part as this file does.
4. Each `::` selector is exactly one header part's selector.
5. Each cited part is active (milestone at most the current one, no waiting entry with a task not done).
6. Each cited part's verdict, evidence and `covers` hold the row's; with no `::`, every part of the file does.
7. Each `REJECT` part has a code of its rule (section 6's table, with monitors' `EXCEPTION_HANDLER` and exceptions'
   `UNSUPPORTED_INSN`/`UNSUPPORTED_TYPE`/`EXCEPTION_HANDLER` from the prose), next to at most the companions the text gives:
   `UNSUPPORTED_INSN:getstatic` for statics, and for exceptions `UNKNOWN_EXTERNAL` naming a constructor (ir-spec L35).
   `UNSUPPORTED_INSN` for exceptions is `athrow` or `new` only. A `callee-models` reject's `UNKNOWN_EXTERNAL` names a method
   of the same fixture whose manifest is `REJECTED`. An `ACCEPT` part has no reason.
8. Under each compiler, the part's methods, resolved here from the class files, equal the listing's, and each has one saved
   result: verdict, manifest status, reasons by 3.2, the declared kinds in order, each `pass`; a witness kind with at least
   one activation, `shared-vs-copied` with differing results, `static-write` with a changed static, and `monitor` with a
   check of 6.1 for each sharing code (`ALIAS_STORE` 1 or 2, `ALIAS_RETURN` 3 or 1, `ALIAS_ARGS` 5).
9. Every `rule:<name>@accept|reject` of `[M3]`, `[M3.kotlin]`, `[M4]` and `[M4.kotlin]` has a cited part of that verdict in
   that table's language, and the index cites no rule/verdict/language that no table asks for.
10. The prose: `OwnCalleeRow`'s `clear` is a `REJECT` of `null-elements` alone and `wrap`, `wrapTwice` are `REJECT` parts
    of `callee-models`; `OwnMaybeNullEscape`'s `sameGroup` is an `ACCEPT`; `OwnMaybeNullUse`'s `may`, `testedFirst` and
    `OwnCalleeRejected`'s `f`, `g`, `h` are `ACCEPT` parts whose saved results are `ACCEPTED` (Java and Kotlin; since M6-T1e's
    repair of 6.1, F1: until then the example was `OwnCalleeRejected`'s `f` against `g`, `h`); `OwnArgsSelf`'s `add` is an
    `ACCEPT`; the example result paths exist; no `OwnMultiFull.kt` is cited; the `fixture-format.md` anchor is a heading.
11. `tools/constructs.py`, above.
12. The seven `ownership/` leaf entries of M4-F9 are cited in Java and Kotlin.

Check 3 of `run.sh` (`--deep`): `achates evidence` on all 138 cited files with an empty `--cache` (605 methods recomputed,
210 results equal to the saved ones; 594 until M6-T1e's merge step (d), and 140, 597 and 212 until M5-T2-f1, below), then `achates diff` on them from the same store:
every `ACCEPT` method has rows, at least two when it takes a parameter.

## Notes the set does not fail on

- 43 cited `ACCEPT` methods show no construct of the row's rule by themselves (`--notes`): callees and helpers judged in the
  same part as the rule's example, such as `OwnCalleeAccepted#twice` (a callee) and `OwnTypeLeafField#frameK` (a scalar
  read). The index cites files and parts as the fixture format counts them, so these are the test writer's tokens, not
  index errors.
- Outside the index: `java|kotlin/ownership/OwnDispatchCha` and `java/spec/CallPrivate#peekInner` carry `rule:dispatch` on a
  `REJECT` whose code is not `dispatch`'s (`UNSUPPORTED_TYPE`, `UNKNOWN_EXTERNAL`), against fixture-format 3.3 ("a reject
  names the rule its reason code breaks"). The index does not cite them.

**M5-T1d dry run (reviewer, 2026-10-10).** From M5 a static read is L38's, so the companion codes of a `statics` reject are those
section 10 gives "as L38 decides": `CLINIT_SIDE_EFFECT` joins `UNSUPPORTED_INSN:getstatic` (the Kotlin `OwnStaticArrayWrite*`, whose
`object` initializer constructs its INSTANCE, had it beside `STATIC_ARRAY_WRITE` until M5-T2-f1's J6, below). A descriptor's `UNSUPPORTED_TYPE` or `FLOAT` and the
walk's `NULL_ELEMENTS` would be L38's too; no cited part has one, so they stay out and a part that gains one is reported. No cited
`statics` part has `static-read` evidence (check 6 holds each to its row's `static-write`), so the result checks need no detail rule for it.

**Since C1-S2-f3 (2026-10-12).** `--deep`'s differential check read the last line of `achates diff` as its totals. Since
M5-deeprow-f2 (`804a84dc`, merged) a second line follows them: timeouts, crashes, model rows not run and the failures that stopped
batches. The check now reads the one totals line by its form (`<n> method(s) in <m> unit(s): `, exactly one), with the same test
on it (at least 399 methods since M6-T1e's merge step (d), 393 before; 0 fail, 0 not modeled, 0 errors). Every status but those three is a pass, and a timeout, a crash or a row
not run makes a method FAIL, so the new line adds nothing to judge. It also asks for one `pass` line per method: `Report` prints them
only up to `METHOD_LINES` (400) methods, then by unit, and the checks for no row and for under two rows would read nothing past it
(399 now). On crafted outputs, the block fails on a FAIL method, on two totals lines and on the per-unit form, and passes in either
order of the two lines. `--deep` alone: 130 s wall.

**M5-T2-f1 (reviewer, 2026-10-20; `docs/reviews/M5-T2-f1.md`, "The floors of review/M4-T3b after F1").** J6 asks L38's flow at
step 3 only, of a method that steps 1 and 2 let through. The Kotlin twins `OwnStaticArrayWrite.kt` and `OwnStaticArrayWriteNested.kt`
read a table that the `object`'s `<clinit>` builds beside `INSTANCE` (outside L38.3), so each read is `CLINIT_SIDE_EFFECT` at step 1,
their headers are `CLINIT_SIDE_EFFECT` alone with `evidence: none`, and the builder's F1 text (`194749e6`) took them out of 6.1's
`statics REJECT` row with two sentences in the scope paragraph (they "witness no rule of section 6"; "Kotlin's `statics` row cites the
two `MUTABLE_STATIC` parts; no `OwnStaticArrayWrite.kt` or `OwnStaticArrayWriteNested.kt` is claimed"). Read by this file's own
reader before and after the text, by name: the two files, their three parts (`write`, `bump`; `write`), the three `kotlinc` results
and two saved result files, nothing added, nothing else removed, and the differential's 393 `ACCEPT` methods unchanged. The floors
of `run.sh` follow: 138 files, 344 parts, 582 results; `--deep` 594 methods, 210 results equal. With the text, `CLINIT_SIDE_EFFECT`
left the companion codes of a `statics` reject (no cited part has it; one that gains it is reported by check 7, as the twins were
before the row moved); check 10 reads the two new sentences (neither twin in the table; the Kotlin cell of the row exactly two
parts, each `reason: MUTABLE_STATIC`); and an 18th planted table cites a twin again (checks 6, 7 and 10 report it). The twins keep
`covers: rule:statics` with `CLINIT_SIDE_EFFECT` alone: the coverage table says so in words (`plan/coverage.toml`, the `[M5.kotlin]`
comment: an `object`'s table is set in a `<clinit>` that first runs `new`, "so its reads are refused (`CLINIT_SIDE_EFFECT`): that
reject is `[M4.kotlin]`'s token", `rule:statics@reject`), and 25 `REJECT` fixtures of `rule:statics` in `tests/fixtures/{java,kotlin}`
carry that code alone (`OwnClinitCallsUnmodeled`, which fixture-format 3 names as the form, `StaticClinitLoop`, `KtStaticObject`, ...).
A reader that L38 refuses breaks the statics rule's accept (section 6: "a scalar or table read of an extracted constant"), which is
fixture-format 3.3's "the rule its reason code breaks". Not cited by 6.1 (the row cites the `MUTABLE_STATIC` parts), so outside this
index like the `OwnDispatchCha` note above; no finding.

**M6-T1e, merge step (d) (reviewer, 2026-10-20; `docs/reviews/M6-T1e.md`, "Step before round 1", section 10).** M6-T1e's repair of
6.1 (F1, part 3 above in that record) and M5-T2-f1's twins met on the merge of `main`: this file's reader on the merged text, read
by name against each side (main's text on the merged headers, this branch's text before the merge), removes exactly the twins from the
branch's reading and exactly `OwnMaybeNullUse` `may`, `testedFirst` and `OwnCalleeRejected` `g`, `h` (4 files, 8 parts, 12 results)
for `OwnCalleeRow` `wrap`, `wrapTwice` and `OwnMaybeNullEscape` `passMaybe` (Java), `storeMaybe` (Kotlin) (4 files, 6 parts, 9 results)
from main's; the 32 rows the same. The floors of `run.sh` follow: 138 files, 344 parts, 579 results; `--deep` 605 methods (594 less the
four files out, 15 methods, plus the four in, 26), 210 results equal, 399 differential `ACCEPT` methods (393 plus `OwnMaybeNullEscape`
`first` and `sameGroup`, Java under two compilers and Kotlin). Check 10 reads both sides' sentences, the planted tables are 19 and the
planted results 10, and `CLINIT_SIDE_EFFECT` stays out of a `statics` reject's companions.

## C2-S1-r (2026-12-09): tokens by the road

`tools/index3b.py` orders milestone tokens by the road (`docs/fixture-format.md` 3.1), not by number (`ms_pos`: checks 3 and 5, and the tasks of the waiting entries); it reads the road through `../C2-S1-r/tools/road.sh` (`../C2-S1-r/README.md`). A token off the road is not active (check 5 fails the part), and `STATUS.md`'s is refused. The 348 readings of cited parts are active under `M12` as before, by name, and under `M10`.
