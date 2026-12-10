status: approved

# Review of M6-T1a: the text for the metadata reader and `nullable`

## Text, round 3 (reviewer, 2026-10-13): approved

**The round.** The text's third review round, limited to the repair `git diff 96ce9556..206efe6e`: is the search complete by its
stated method (rerun it, and my no-filter recipe), are the two M5-F3a parts in 6.2's form with what moves, is the census restated,
does 6.2's sentence say exactly how the search was made, and did the repair change nothing else. **What was read.** The round-3
request below (`206efe6e`); the repair's two hunks of `docs/ownership.md` (6.2's search sentence rewritten with the N6 paragraph
after it, and the new `review/M5-F3a/expected/plant.tsv` bullet); `docs/notes/m6-t1a-text-round3.md`, the changed
`-round2-search.py`, `-round3-search.txt`, `-round3-null-pin-files.txt`, `-round3-additional-hits.txt`, `-round3-parts.tsv`, the
pointer added to `-round2.md`; `review/M5-F3a`'s `expected/plant.tsv`, `tools/F3aProbes.java`, `tools/dumps5.py`, and
`mutation/patches/own-off-null-elements-store.patch` with its catalog entry; ownership 4, 5, 5.0, 5.1 and 6 where the entry cites
them. **Probes of seconds, cpuset 16-19, C1 beside** (1-minute load 2.1 rising to 10), under `build/rv6t1a-r3/`: the set on the
branch; the builder's script rerun; my own searches below. No store, no gate, no record.

**The property, for this round** (as in round 2). 6.2 names, in its entry form with the recorded selector and what moves, every
part on record whose verdict, pin, flag or model the rules move, and its stated search is the search that was run.

### Verdict: approved, no finding

Round 2's F1 is repaired, and the probes below found no member that 6.2 leaves out and no claim of the repair that is false on a
member. Two wording notes (N8, N9) follow; neither blocks. **The branch is ready for its merge after C1 closes**, with the
operator's merge gate. The architect still has to confirm F2 (M5-T11's notes are not in this diff) before the merge, as the request
says.

The set: `tests/fixtures/review/M6-T1a/run.sh .` with the pinned metadata jar, **94 ok, 0 failed, 0 skipped** (all 24 parts of
`expected/nullable-parts.txt` named, 0 missing), 18.0 s wall, 36.1 CPU s raw (34.3 user, 1.8 sys) with C1 beside. No fixture
added this round: no finding.

### What was checked and held

- **The search, rerun.** `python3 docs/notes/m6-t1a-text-round2-search.py` gives output identical to the committed
  `-round3-search.txt`: 18,595 tracked files, 887 matching, 250 NULL-reason records (250 distinct (compiler, method) pairs). The
  256-path batches cover every listed path. Under `tests/fixtures` there is no tracked symlink, submodule or archive (no `.jar`,
  `.zip` or `.gz` among the 22 suffixes and the suffixless files). Git calls one file binary,
  `review/M5-T10a/expected/keys.txt` (two raw CRs); it holds no match, and `--text` reads it anyway. So the search reads every byte
  the owners wrote.
- **My no-filter recipe.** `git ls-files -z -- tests/fixtures | xargs -0 grep -l -a -E 'NULLABLE_FIELD|NULL_ELEMENTS'` finds 545
  files, the same list as `-round3-null-pin-files.txt`, 137 of them under `tests/fixtures/review`. (The "136" in round 2's README is
  my miscount: `git grep` gives 137 at `9c840cef` and at `206efe6e`.) Of the 90 tracked `.tsv` files, only the M5-F3a and M5-F3b
  plant tables hold those reasons, and M5-F3b's are `LIFT` rows (the lifter's constant rules), as the note says.
- **The 161 new hits.** Compared with round 2's output: 161 files added (131 `.lean`, 27 `.md`, two `.tsv`, one `.kts`) and none
  lost. Their matching lines number 445, which is `-round3-additional-hits.txt` line for line. The 116 generated Lean files (115
  `Funs.lean`, one `JdkExternal_Template.lean`) match only on `--` comment lines (252). Their 242 distinct (compiler, method) pairs
  are all among the 250 manifest records. The 15 review Lean files are runtime and library models that pin no checker verdict. The
  READMEs and the `.kts` are not pins.
- **Beyond the expression.** The expression matches a null constant only as `= null`, `aconst_null`, `const null` or the IR's
  `"value":"null"`. I read every tracked `.java`, `.kt`, `.kts` and `.asm` under `tests/fixtures` that holds the word `null` and
  that the expression misses (121 files):
  - Fixtures with goldens are reached through their IR goldens (`review/M2-T1e`'s `RefArgument` and `RefJoin`, `JdkArraycopyMixed`
    under javac, ECJ and kotlinc). The Kotlin files hold `null` only in comments, or as an `arraycopy` argument whose golden is hit.
  - The review probes without goldens move nothing. `review/M3-T1a/programs/Alias.java` is judged by the lifter's document only, and
    its `rowNull` and `joinRet` put an `M` into a row or an unflagged return, so `NULL_ELEMENTS` stays. `review/M3-T6`'s `Overflow`
    and `Recurse` return `null` from an unflagged return; their headers' `ALIAS_STORE` stands. `review/M5-T2c`'s `PB#nullAndLong`
    passes `Null` (not `M`) to `arraycopy` and is pinned `ACCEPTED`, unchanged. `review/M4-T15b`'s `rg` hooks are generator hooks
    with no checker verdict, and the rest are harness code.
  - No Kotlin source has a nullable function or parenthesised type (`)?`), which the `T?` alternative could not see.
- **The M5-F3a entry.** It is in 6.2's form: the path with its probe source, both selectors as the table records them, the text
  read, and what moves. Each reading against the source and the text:
  - `useMaybeTested`: `Null ⊔ Ref((A(s))) = M((A(s)))`, refined at the `nullcmp` before the `alen`, with E3's placeholder on the arm
    that did not allocate.
  - `useMaybe`: `M((P(0)))`, refined by the lifter's `check.nonnull` before the load; the null execution throws.
  - Under `own-off-null-elements-maybe-null-use`, rows 151 to 154 stay: `argMaybe` passes `M` to an unflagged parameter (5.1 rule
    1), `storeMaybe` stores `M` into a row (6, `null-elements`), and `retMaybeFresh` and `retMaybeParam` return `M` through an
    unflagged return (5's return row). Rows 155 and 156 disappear, as 6.2 says.
  - The twelve other NULL-reason control rows keep their verdicts and reasons. `mergeMaybe` keeps `AMBIGUOUS_PATH NULL_ELEMENTS`,
    because 4's tests refine only a one-path `M`.
  - The ledger has 115 rows: round 2's 113 verbatim, plus the two appended. All 115 selectors appear verbatim in 6.2.
- **The sentence.** 6.2 now says how the search was made: the enumeration command, no suffix filter, the `rg` flags, what the
  expression looks for, and the counts. It matches the run (but see N9).
- **N6, N7.** N6's paragraph names the tools and the three reviewer steps (M6-T1b, M6-T1c and M6-T1e), as asked. N7: the census is
  rerun (identical to the committed output) and its counts restated (8,166 and 726 become 18,595 and 887). Round 2's output stays as
  that round's record, with a pointer to round 3.
- **Nothing else changed.** The repair changed 12 files. In `docs/ownership.md` it has two hunks, both inside 6.2 (lines 567 and
  605). The rest are the notes, `STATUS.md` and this file (the status line and the new request; everything else verbatim). No
  product code, fixture, golden, promise text, `docs/ir-spec.md`, example, validator patch or `assumes` word changed.

### Notes (wording only)

- **N8. Two more planted rows of the M5-F3a table move, by the write rule.** These are rows 161 and 162 under
  `own-off-null-elements-store`, for `storeNull([[I)V` and `storeNullLocal([[I)V`, both pinned
  `REJECT NULL_ELEMENTS -> ACCEPT w=`. Today the plant deletes `rep("NULL_ELEMENTS", line)` from a branch that returns before any
  write. Under the text, a refused row store "still calls `write(q)`" (6, `null-elements`), and the universal write comes before the
  store effect (5.0, "Order and reasons"). So the planted run will read `ACCEPT w=m`. No claim is false:
  - the control rows 55 and 56 keep their pins;
  - 6.2 says nothing of rows 161 and 162, and gives the table's rederivation to M6-T1e's reviewer step.

  But the note's "The remaining planted rows follow the same boundary/alias/ambiguity rules" leaves out the write rule, the one rule
  that moves these rows. The step that rederives the table should expect four changed planted rows, not two. This is the class of
  M4-T2b's `d03_make_twice` `W` pin, which the ledger already lists.
- **N9. 6.2's sentence is a little wider than the expression.**
  - "a null constant/store" covers only the expression's four spellings. A source's `return null`, `c ? a : null` or `f(null)` is
    found only through the fixture's IR golden, and a probe without a golden only through its pins.
  - The sentence says the "exact expression" is in `m6-t1a-text-round3.md`, but it is in `m6-t1a-text-round2-search.py` and on the
    first line of `-round3-search.txt`, both linked from that note.

  The search found every member my probes looked for, so this is wording only. A clause would make the sentence exact.

## The set's declaration (reviewer, 2026-10-19): `reads` names the files `tools/inventory.py` opens

**The hand-off.** Triage's entry (`41e3b943`; STATUS.md, "Failures under triage"): the merge gate of 2026-10-18, 16:52 was red at one
row, `review fixtures: M6-T1a`, check "docs/ownership.md 6.2 names every part of expected/nullable-parts.txt". The set's `reads`
declared `cli loaded` and `path docs/ownership.md`; a `cli loaded` set runs in a copied world that holds only the selected tree
(`review_begin` in `scripts/gate.sh`, `tree_pick` of `reads_sels`, then `scripts/review-loaded-run.sh`), and `tools/inventory.py`
opens every path in the first column of `expected/nullable-parts.txt`: absent there, so 24 parts printed `MISSING <path> <selector>:
the pinned path does not exist`. The set passed on 2026-10-13 because it was run from the checkout, where the files are.

**The fix** (`tests/fixtures/review/M6-T1a/reads`): twelve `path <p>` lines, one per distinct path of `expected/nullable-parts.txt`
(the two test writer's files under `tests/fixtures/kotlin/ownership/`, the eight `.kt` parts under `review/M3-T1a`, `M3-T1c`, `M3-T4b`,
`M3-T6`, `M4`, `M4-T3a`, and the two pin tables `review/M5-F3a/expected/plant.tsv`, `review/M5-T2a/expected/probes.txt`), under a
comment that points at that file and says a part added under a new path adds its line here. Nothing else in the set changed
(`nullable-parts.txt`, `inventory.py`, `run.sh`, the pins). The text and its verdicts are untouched: the status line stays `approved`.

**Check 1: the set alone through `scripts/review-loaded-run.sh`, as the gate runs it.** Driver `build/rvfix/loaded.sh` (not
committed): it sources `scripts/gate.sh`, takes `tree_files` and `tree_versions`, `install_prepare`, `reads_prepare` and
`reads_parse`, `reads_install_prepare`, writes the selected tree with `tree_pick "$(reads_sels)"` and calls the runner with the nine
arguments `review_begin` gives it (an empty probe log, factor 1.00; the memo store under `build/rvfix/cache`, so the gate below
recorded its own pass).
- The old `reads`, the reproduction: the selected tree has 32 files and none of the 12; the whole world exits 1, `inventory: 24
  missing`, `M6-T1a review: 48 ok, 1 failed, 1 skipped`, C 15.5 s: the gate's red, line for line.
- The fixed `reads`: `reads_parse` accepts the 14 entries; the selected tree has 44 files, the 12 among them; the whole world exits
  0, `inventory: 0 missing`, `49 ok, 0 failed, 1 skipped`, W 7.9 s, C 15.5 s; the traced cut world the same, exit 0, C 15.5 s; the
  runner exits 0 in 17 s. The skipped check is the Facts comparison, as before: the metadata jar is not in the install's lib until
  M6-T1b, and `run.sh` says so.

**Check 2: `make gate` once on lane T, alone.** nproc 4, `cpuset.cpus.effective` 0,2,4,6, `cpu.max` 400000 100000; nothing else
of mine ran beside it; `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` exit 0 before it (decision "M4-S3", item 11).
Started 00:04:31: **total FAILED**, W 455.1 s (budget 600, limit 1,800), C/f 756.1 CPU s against S 2,400, f 1.00, Q 4/1; 58 rows:
55 ok (34 review sets), 1 FAILED, 2 cancelled; no memo hit, no row over its cap, none ended by the limit. **This set's row is ok:**
`review fixtures: M6-T1a ok 30.6 s 36.1 CPU s`; in its output both worlds print `inventory: 0 missing` and `49 ok, 0 failed, 1
skipped` (whole W 13.6 C 17.3 f 1.12 judged 15.3; cut W 15.7 C 17.6 f 1.10 judged 15.9). The table and the log: `build/rvfix/gate.log`
of this worktree (not committed). Not rerun: the failure is not a budget or a limit, and it is not this set's.

**The red row is outside this task: `review fixtures: M6-T5 FAILED (1)`** (24.7 s, 2.2 CPU s), its check 3, "the committed
disassembly is javap's output on the installed jar". `docs/notes/kotlin-intrinsics/Intrinsics.javap.txt` (builder-trusted,
`61059f3a`) begins with javap's first line, `Classfile jar:file:///home/wenye/projects/codetrans/achates/wt/M6-T5/frontend/cli/build/
install/achates/lib/kotlin-stdlib-2.4.20.jar!/kotlin/jvm/internal/Intrinsics.class`, which carries the absolute path of the jar; in
this worktree javap prints `.../wt/M6-T1a/...`, and `cmp` fails on line 1 and on nothing else (the diff's head is that one line; the
set alone here: `M6-T5 review: 1 FAIL`, the same line). The check passes only in `wt/M6-T5`, or where its memo key hits; the key
holds `docs/ir-spec.md`, which this branch changes (87 insertions), so the row runs fresh here, and will in the main checkout after
the merge. The two cancelled rows (`M3-T12`, `M5-T2a`) are the gate stopping at that failure. Recorded under "Needs a human" in
STATUS.md with the one-line repairs (compare from javap's second line in M6-T5's `run.sh`, or pin the file without its first line);
not repaired here, since M6-T5's set and its note are not this task.

## Text review requested, round 3 (builder-trusted, 2026-10-13)

Diff range: `main...M6-T1a`; repair since the round-2 verdict `96ce9556`.
Decision: **"M6-T1a-r2"**. This repairs F1's search/inventory class and takes
wording notes N6/N7; KN1–KN5, KN4 (a′) and E1–E3 stay unchanged.

Sections implemented: PLAN §3.1, §4 D12, §6.1–6.3, §7 and §8;
`plan/M6-tasks.md`, "Every text task" items 2–3 and M6-T1a's rule 3 (c);
`docs/ownership.md` 4's refinements, 5.0's boundaries, 6.2's inventory and
9's E3. The full text and its prior gate remain in the first request below.

F1: the corrected read-only script enumerates **every tracked fixture file**
with `git ls-files -z -- tests/fixtures`, no suffix filter, then searches
every listed path with `rg -l --null --text --hidden --no-ignore --pcre2`.
The rerun is **18,595 files, 887 matching files, 250 NULL-reason
method/compiler records**. All 161 additional file hits are read by class;
M5-F3a's plant table contributes the two moved control pins. Ownership 6.2
names `F3aOwn#useMaybeTested(I)I` and `F3aOwn#useMaybe([IZ)I`, their
refinements, admissions/models and the two plant differences that disappear.
The other table/null-boundary pins retain their rules. The ledger is now
**115 rows: 108 affected (24 required plus 84 more), seven controls**.
N6 names the tools that rederive these records in the implementation reviewer
steps; N7's counts are rerun and stated. Exact search, all additional hits,
ledger, exclusions and logs: `docs/notes/m6-t1a-text-round3.md`.

Acceptance on the interim four-CPU lane 16–19: the **whole reviewer set
passes, 94 ok, zero failed/skipped**, W15.755 s, raw CPU35.105 s; all 24
pinned parts named, zero missing. Foreground **T0 PASS**, W16.8/180 s,
C/f20.6/240 CPU s, Q4/1, f1.00. No retry, host-load wait or hook bypass.
All examples/validator patches retain their bytes; no product or pin change.

**No new gate:** the plan's one text gate already passed at `69acdf35`
(111 rows / 87 sets, W232.7 s, C/f695.5 s). This docs-only inventory/search
repair needs no rerun under "Every text task", item 2, and the person's
brief. The operator's merge gate remains required.

Review focus: F1's complete no-filter search and M5-F3a entry, the new
counts/exclusions, N6/N7, and nothing else changed. F2 remains stated:
M5-T11 runs separately; its text notes are not in this diff, for the
architect to confirm. R3-N1 remains open for the architect. All prior text
reviews and step-0 rounds are retained below. Merge waits for text approval
and C1's close.

## Text review requested, round 2 (builder-trusted, 2026-10-13)

Diff range: `main...M6-T1a`; repair since the round-1 verdict `1548d2e8`.
Decision: **"M6-T1a-r2"**. This is the repair of the text's inventory and scope;
the approved KN1–KN5, KN4 (a′) and E1–E3 rules remain the same.

Sections implemented: PLAN §3.1, §4 D12, §6.1–6.3, §7 and §8;
`plan/M6-tasks.md`, "Every text task" items 2–3 and M6-T1a's rule 3 (c);
`docs/ownership.md` 3, 5, 6.2 and 9; `docs/ir-spec.md` 4. The full text's
sections and its prior gate remain in the first request below.

F1 is repaired by a tracked-source/golden/review-pin search, whose commands,
raw file/record census and source/selector ledger are retained in
`docs/notes/m6-t1a-text-round2.md` and its linked evidence. The supplementary
6.2 entries name **106 affected parts (22 required plus 84 more)** and seven
unchanged controls, with each recorded selector and the flag, verdict/reason,
pin, resolution or model that moves. The earlier KN4 candidate families and
callers remain inventoried separately. OwnNullFieldSetter and OwnNullReturn
are no longer called unchanged controls. Nullable fields/accessors, review
support constructors, the two-argument intrinsic, raw U+0085 and additional
maybe-null/write-summary pins are accounted for by class.

F2's instructed scope answer: **M5-T11 runs separately and its notes are not
in this diff, for the architect to confirm before merge.** No such notes were
written here. N1–N5's wording is taken. `docs/naming.md`'s existing Option
conventions remain unchanged; section 9 says where E1–E3 supply the emission.

Validation on lane S (four CPUs, 16–19): the requested reviewer set **94 ok,
zero failed/skipped**, W15.700 s, raw CPU34.815 s; its 22-part inventory has
zero missing. Foreground **T0 PASS**, W74.7/180 s, C/f223.2/240 CPU s,
Q4/1, f1.00, with fresh IR 164/164 including DepthTest 22 and the five invalid
example tests. Logs/table are in the repair note. The normal commit hook runs
T0 again; no bypass or host-load wait.

**No new lane-T gate:** the plan's one text gate passed at `69acdf35` and is
retained; this repair changes docs/inventory only, with all JSON examples and
executable validator patches unchanged. The newly added inventory check and
fresh IR tests pass above. The operator's merge gate is still required.

Review focus: F1's completeness and the per-class readings, including the
additional parts and the distinction between a changed record/model and an
unchanged verdict; F2's architect scope confirmation. The earlier text review
and all three step-0 rounds are retained below. R3-N1 stays open for the
architect. Merge waits for text approval and C1's close.

## Text, round 2 (reviewer, 2026-10-13): rejected

**The round.** Limited to the repair `git diff 1548d2e8..9c840cef`: F1 (is 6.2's inventory complete by its stated search, rerun
as a stronger one; each entry in 6.2's form; the 84 additions right), F2 (M5-T11's separation stated for the architect), the five
notes, and nothing else changed. **What was read.** The round-2 request above (`9c840cef`); the repair's four hunks of
`docs/ownership.md` (3's N3 sentence, 5's heap-read row word, 6.2 rewritten from "Existing Kotlin declaration and control files"
to the end of the search-hit sentence, 9's N5 line) and its one line of `docs/ir-spec.md` 4 (N1); the builder's
`docs/notes/m6-t1a-text-round2.md`, `-search.py`, `-search.txt`, `-parts.tsv` (113 rows: 106 affected, 7 controls), `-facts.txt`;
`docs/notes/m6-t1a-text.md`'s scope paragraph; the sources and pins named below. **Probes of seconds, lane L1, C1 beside** (1-minute
load 2.0 to 2.2), under `build/`: the set on the branch before the new parts (94 ok, 16 s wall, 35 CPU s raw); my own search,
stronger than the script's: every `.kt` under `tests/fixtures/{kotlin,review,public,regression}` with a `T?` parameter, return or
field (47 files); every tracked file under `tests/fixtures` holding `NULLABLE_FIELD` or `NULL_ELEMENTS` with **no suffix filter**
(136 under `review`, the goldens by the round-1 census, two `.tsv`); the builder's Facts projection line by line; the raw U+0085
and the two-argument `checkNotNull` hits; each ledger row's selector looked for verbatim in 6.2 (113 of 113 found). No store, no
gate, no record.

**The property, for this round.** 6.2 names, in its entry form with the recorded selector and what moves, every part on record
whose verdict, pin, flag or model the rules move, and its stated search is the search that was run.

### Verdict: rejected

**F1. The repair's search never reads a `.tsv`, and `review/M5-F3a`'s pinned control table holds two maybe-null uses that section
4 admits.** A claim false on members. 6.2 says the inventory "was derived by searching every tracked source and recorded result
under `tests/fixtures`, including `tests/fixtures/review`, for ... a `NULLABLE_FIELD`/`NULL_ELEMENTS` pin"; the script
(`m6-t1a-text-round2-search.py`) keeps only `.kt .java .asm .py .sh .txt .json`, so no `.tsv` was a candidate (its census lists
`M5-F3a/tools/F3aProbes.java` and five tools, never `expected/plant.tsv`). `review/M5-F3a/expected/plant.tsv` pins the control
table of `tools/F3aProbes.java` whole ("the control's own table is pinned whole": today's verdict of every probe), and two rows move:
- `F3aOwn#useMaybeTested(I)I`, `REJECT NULL_ELEMENTS` (row 60): `int[] t = null; if (n > 0) t = new int[n]; return t == null ? 0 :
  t.length;`. Section 4: `Null ⊔ Ref((A(s))) = M((A(s)))` at the join, the `nullcmp` refines the group to `Ref((A(s)))` in the
  non-null arm, the `alen` is on a `Ref`: admitted, with E3's placeholder on the path that did not allocate. It is the shape the
  same inventory calls "admitted by refinement" for `JGroups#condAlloc(I)I` and `GroupsKt#condAlloc(I)I`.
- `F3aOwn#useMaybe([IZ)I`, `REJECT NULL_ELEMENTS` (row 59): `int[] t = c ? a : null; return t[0];`. `t` is `M((P(0)))`; the
  lifter's `check.nonnull t` before the load "refines it first" (4, "the two null refinements": after `check.nonnull x` on `M(p)`,
  the non-null refinement; the null execution throws), so the load is on `Ref((P(0)))`: admitted, the model throwing when `c` is
  false. It is the reading the ledger itself gives M4-T1d's `p.G#bad(I)I` (c30) and `p.G#maybeBase` (p28).
Both pins move to ACCEPT, and the plant `own-off-null-elements-maybe-null-use` (rows 151, 155, 156) then changes nothing for these
two (it stays caught by `argMaybe`, `storeMaybe` and the returns). M5-F3a is a java-patch pin set (M3-T18's `PIN_SETS`); its owner
is told nothing. *The other `.tsv` tables* under `tests/fixtures`: `review/M5-F3b/expected/plant.tsv` pins the lifter's constant
rules only (`BNullRow#at`, `BNullTop#readN`, `BNullConst#none`: unchanged); the rest hold no NULL reason, and no accepted method
on record can hold a null store today, so no `W` pin moves there. *The fixture.* Two lines in `expected/nullable-parts.txt`
(name `M5-F3a`, the selectors as the table records them); on the branch the set is **93 ok, 1 failed** (24 parts pinned). *The
repair:* a `review/M5-F3a/expected/plant.tsv` entry in 6.2's form (both selectors; what moves; the plant rows), the script's suffix
list gaining `.tsv` (or no filter at all) with the census and the note's counts rerun, and the ledger's count. Small, but the
sentence that claims completeness by its search is the one an owner trusts; round 1's F1 was the same class.

**F2 (round 1): settled as wording.** "M5-T11 runs separately; its text notes are not in this diff" is stated in
`docs/notes/m6-t1a-text-round2.md` and `m6-t1a-text.md`, in `STATUS.md` ("Needs a human", for the architect) and in the request;
the architect can confirm it. No member.

### What was checked and held (the repair against the record)

- **The Kotlin `T?` search.** 47 files; the 24 not in the ledger are locals only (`OwnCalleeRejected`, `OwnMaybeNullUse`,
  `PitNullNotAssumedLocal`, `review/M3-T3a/Intrinsics.kt`: in the first list; `ArrNullLocal`, `ConstNull`, `PitNullLocalUse`,
  `PitBoundsOrder`, `JdkArraycopyBad`: the control sentence), element `T?` only (`OwnNullElemsNew2D`, `UnsupPartialMulti`), refused
  records (`UnsupCollection`, `UnsupStringParam`: a refused record has no `params`, verified on `UnsupStringParam.ir.json`),
  exception constructors (`OwnExnAppClass`, `ThrowAppExn`, `ThrowNameGrammar`: no `<init>` record in any golden, L35 consumes them),
  and the set's own KN1/KN2 probes (`Kn12`, `Kn2r3`, `Mf1`, `Mf2`, `Ctx`, `Clash`, `Clash2`: fact pins only, no verdict pin, as 6.2
  says). The builder's Facts projection (`-facts.txt`) names no other member: `KAPt#equals`/`KRPair#equals` are not records.
- **The 84 additions, spot-checked against sections 3, 4, 5.0, 5.1 and 9:** `FieldDefaults` (`NullArray.w: IntArray?`,
  `NullObject.d: Defaults?`, a field of an owned class; the null store admitted, the fresh-root field test, the callers'
  `UNKNOWN_EXTERNAL` going); `OwnTypeBoxed`/`OwnTypeFinalFieldMutableObj` (the IR records `ownership.Slot` with `boxed`
  `nullable: false` today, so the class record does move; `UNSUPPORTED_TYPE` stays); `OwnIdentityNullTest`, `PitObjEqualsLike`,
  `OwnNullCheckThenUse` (flag, `M((P(0)))` at entry, ACCEPT stays); `OwnNullGuardAssign` (parameter and fresh root at the join:
  `AMBIGUOUS_PATH` stays); `OwnNullFieldSetter.set` (`M((P(0)))` into a flagged field: `ALIAS_STORE`); `KRPt#<init>(ILreview/KRHold;)V`
  (`init { h.p = this }` through the flagged setter; the receiver leaves before `y`: `NULLABLE_FIELD` stays); `ValueInitOrder`'s
  `Wrap` (already `Option` fields; the default null admitted); `KtAlias.deep` (the return flag; `ALIAS_STORE` stays); `Probe2`'s
  `outer`/`outerCast`/`inner` and the stripped variant (its unflagged return keeps the new `M` as `NULL_ELEMENTS`); M4-T1d's c30,
  c31, p28, v23 (the check refines the base; the DA and other-instance rules keep their `NULLABLE_FIELD`); M4-T2b's `d03_make_twice`
  (pinned `W=[P0.b]`; (a′) makes the refused second store a `write(q)` of `P1.b`); M5-T2c's `orNull` (the arraycopy operand's
  emitted check). Each reads as the entry says.
- **The pins not in the ledger, judged one by one:** M4-T1d's other 45 (DA: c02 to c34, v02 to v39; unflagged stores, returns and
  arguments: c17, c18, c27, p30 to p32, t10, x06; stale: p29), M4-T2b's other 18 (null or `M` arguments to unflagged parameters, the
  DA rows, callee closures), M3-T3a/M3-T3b/M4-T3a `.own.txt` (the first list's parts; the drivers' `NULL_ELEMENTS` are the lifter's
  2-D initializers), M4-T16d e08, M4-T1e (a comment), M5-T1a `NullShare` (statics), M5-T1c `rb38`, M5-T1d's static rows, M5-T2c
  `R1#nullElems` (partial `multianewarray`), M5-F3b's plant table: controls, as the note says or as the rules read.
- **U+0085.** `java/spec/NamesDetailControl.asm`'s golden already holds U+FFFD (the lifter's rule); today's checker keeps the raw
  character only for a callee in D, which is exactly `review/M5-T2a`'s pin, in the ledger. **The two-argument intrinsic:** the two
  assembler parts, in the ledger. **The seven controls and the 106/84/22 counts:** as the ledger.
- **F2, N1 to N5:** applied as round 1 asked (N1's sentence verbatim; N2's "nullable as the field"; N3's field-name sentence in 3,
  deferring to M7 without extending the guard; N4's blanket sentence gone; N5's line in 9). **Nothing else changed:** the diff's
  text files are `docs/ownership.md` (the four hunks above) and one line of `docs/ir-spec.md`; the rest is `docs/notes`,
  `STATUS.md` and this file. No golden, no fixture verdict, no promise text, no new `assumes` word.

### Notes for the repair (wording only)

- **N6.** 6.2 is a list of parts; the tools that re-derive these parts' IR or verdicts (`review/M1-S1`'s Goldens and Reemit,
  `M2-T2b`'s Linked, `M3-T1c`'s Judge, `M3-T6`'s `results.py` reason map, the java-patch pin sets) will see the new flag and the
  moved verdicts too. They belong to M6-T1b's, M6-T1c's and M6-T1e's reviewer steps, not to this list; one sentence saying so keeps
  an owner from reading 6.2 as the whole of what moves.
- **N7.** The `.tsv` gap is a property of the search, not of the ledger's judgement: once the script reads every tracked file (or
  `git grep` does), the census and the note's "8,166 tracked candidate-format files, 726 matching files" should be rerun and
  restated rather than patched by hand.

**Round 3** after the repair of F1. If it is approved then, the branch is ready for its merge after C1 closes.

## Text review requested (builder-trusted, 2026-10-13)

Diff range: `main...M6-T1a` (local main `9ad4c4a1`; text and reader-format
repair at `69acdf35`, followed by this validation/handoff commit).
Decision: **"M6-T1a-r2"**, the second redesign, approved by step 0 round 3
at `3e9043ca`; the three step-0 rounds are retained verbatim below.

The text specifies metadata facts that only widen flags, and the checker and
emitter rules for a maybe-null binding: copy groups, the two refinements,
allocation invalidation, a universal write of every stored slot and every
callee-summary write, and the same slot flag on both boundary sides. It adopts
one exact pinned `Intrinsics.checkNotNull(Object,String)V` row and inventories
the written fixtures whose owners must derive the implementation headers again.

Sections implemented:

- `plan/M6-tasks.md`, "Task 1: the design" KN1–KN5, KN4 (a′), E1–E3,
  "Every text task" item 2 and M6-T1a; decision "M6-T1a-r2".
- PLAN §3.1, §4 D12, §6.1–6.3, §7 and §8's null/exception semantics;
  the existing promise v2 `nullable` reading supplies the boundary meaning.
- `docs/ir-spec.md` 1, 2.6, 4, L29, new 6a, V-FLAG-1 and V-CLS-1;
  `docs/ownership.md` 2–10 (including 5.0, 6.2 and 9's E1–E3) and
  examples 6–8. The existing Option conventions of `docs/naming.md` are used.

Review focus: KN1's complete value/member/absence tables, KN2's three guards
and descriptor placement, both sides of every nullable slot, pre-store operand
classification, universal writes and joined slot holds. R3-N2 through R3-N5
are explicit in the text. **R3-N1 stays open for the architect:** hidden
DefaultConstructorMarker constructors fail the approved arity guard; the text
adds no marker mapping or arity exception.

Validation: one foreground lane-T `make gate` after repair `69acdf35`,
**PASS, exit 0**, W232.7/1800 s, C/f695.5/2400 CPU s, Q4/1, f1.00.
All **111 check rows / 87 review sets** ok (71 fresh, 40 memoized), none
failed/over cap/cancelled/ended by the limit. No retry was needed. Goldens
(1,884 IR, 1,884 manifests, 9,732 Lean), determinism (1,227), quick differential
(14,157 methods, 2,797,659 rows), evidence (12,239) and conformance (125) pass.
The repaired table readers pass in the gate; the earlier failed gate remains
recorded. Full table/log and the triage run-log patch:
`docs/notes/m6-t1a-repaired-gate.md`; scope and API readings:
`docs/notes/m6-t1a-text.md`, `docs/notes/m6-t1a-text-repair.md`.

Final foreground `make t0`: PASS, exit 0, W4.4/180 s, C/f4.9/240 CPU s,
Q4/1, f1.00; all rows ok. The ordinary commit hook enforces it again.

The branch changes no trusted implementation/runtime, golden, promise,
assumption vocabulary or same-behavior comparison. All 36 IR and three
ownership JSON examples retain their pre-text bytes. This requests review of
the text; it does not claim a reviewer verdict. Merge waits for C1's close and
reviewer approval.

## Text, round 1 (reviewer, 2026-10-13): rejected

**What was read.** The request above (`c7610acf`); `plan/M6-tasks.md`, "Task 1: the design" as decision "M6-T1a-r2" left it (KN1 to
KN5, (a) to (g) with (a′), E1 to E3, the notes of three rounds), "Every text task" items 2 and 3, M6-T1a ("It also takes"), "Task 2:
the design" (KU4, for the `unsigned` sentences); decision "M6-T1a-r2" and "M6-plan" item 8; the diff `main...M6-T1a` of
`docs/ir-spec.md` (1, 2.6, 4, the `invokestatic` row, L29, 6a, section 10's V-FLAG-1 and its paragraph, 10c's V-CLS-1) and of
`docs/ownership.md` (0, 2, 3, 4, 5, 5.0, 5.1, 6, 6.2, 7, 8, 9, 10, 11 examples 6 to 8, 12); the builder's `docs/notes/m6-t1a-text.md`
and `m6-t1a-text-repair.md`; `docs/promise/assumptions.md` (`nonnull(p)`, its two parts and their M6 exceptions, unchanged on the
branch); `docs/value-format.md` 5 and 7 and `plan/M6.md`, "Carried from M5-S3" (the class-name rule, the raw U+0085); `docs/ir-spec.md`
2.5 (a refused method carries `compiler`) and section 7 (the U+FFFD rule); `docs/fixture-format.md` 3.2 (reasons compare by code, never
by line); the M6-T5 catalog at `c4f6270d` (`docs/notes/kotlin-intrinsics.md`, the row and section 5's proposals); the trees of
`M6-F1@1fa17634`, `M6-F2@03ab940f`, `M6-F4@3d975ba3`, `M6-F5@934da4d0` (`git ls-tree`, each the branch's head); the pins of
`review/M4`, `M4-T3a`, `M3-T1a`, `M3-T1c`, `M3-T4b`, `M3-T6` and `M5-T2a` named below.

**Probes of seconds, lane L1, C1 beside** (1-minute load 1.3 to 3.0), under `build/`: the set on the branch with
`ACHATES_KOTLIN_METADATA_JAR` (93 ok, 16 s wall, 35 CPU s raw with the load); `tools/census2.py` over the goldens (124, 99 in 19,
93 in 18, 23 callers: the record's numbers); `javap -c -p` of the pinned `kotlin-stdlib-2.4.20`'s `Intrinsics` (the L29 row);
`grep` of every `.kt` under `tests/fixtures/kotlin` and `tests/fixtures/review` for a `T?` parameter, return or field; the
inventory check on the branch and on a scratch copy of the text with the entries added. No store, no gate, no record.

**The property, for the text.** The two texts say what decision "M6-T1a-r2" says and nothing more: KN1's lists, members and model
table with each absence's meaning; KN2's three guards, the compared sets and the placement by the descriptor; KN3's direction and
both sides of every slot; KN4's `M(p)`, the copy groups, the two refinements, the allocation rule, the write rule (a′) with the
value's binding read before `write(q)` (R3-N4) and a slot held after a join only when both states hold it (R3-N5), (d)'s boundary
rows, E1 to E3; KN5's V-FLAG-1; the reason codes unchanged and in V-RSN-2's order; a JVM-meaning sentence for every flag and row;
and, by rule 3 (c), an inventory that names every written part whose constructs the rules read, for its owner to derive the header
again.

### Verdict: rejected

**F1. The inventory of `docs/ownership.md` 6.2 omits parts on record whose verdicts, pins or models the rules move, and calls two
moved parts unchanged controls.** A claim false on members. M6-T1a's line of the plan says what the text reads again: "every kotlinc
part with a `T?` parameter or field (...), and the review sets with such parts", and (g) says "the text lists the parts exactly
(rule 3 (c))". 6.2 lists the 12 files and 7 sets of the census (every selector byte for byte with `tools/census2.py`), the four
declaration files of the task's line, the F-branch files, and a sentence of "other already written Kotlin declarations" to be read
"for KN3's false-flag direction and the unchanged null/unflagged-field/unsupported-type boundary". What it misses:
- *Two of the "other" files move.* `kotlin/ownership/OwnNullFieldSetter.kt`, `set([IZ)V` (`w = if (keep) a else null`, `w:
  IntArray?`): the header pins `REJECT NULLABLE_FIELD`; under 5.0 the field is flagged, the value is `M((P(0)))` with `(P(0))` not
  a bare fresh root, and the row is `write(q)` and `ALIAS_STORE`, another code. `kotlin/ownership/OwnNullReturn.kt`, `nothing()[I`
  (`= null`) and `maybe(I)[I` (`r` is `M((A(s)))` at the `return`): the header pins `REJECT NULL_ELEMENTS`; under 5.0 a flagged
  `IntArray?` return admits both, `ACCEPT`. The sentence that names them says their boundary is unchanged.
- *Review sets with `T?` parts, none named.* `review/M4/KRejects.kt`: `KRHold#<init>()V` is pinned `REJECT NULLABLE_FIELD@38`
  (`expected/KRejects.kotlinc.txt`, the store of `null` into `p: KRPt?`), which 5.0 admits once M6-T1c flags the field: a pinned
  verdict that moves; `elvis(Lreview/KRBox;)I` (`b: KRBox?`, `AMBIGUOUS_PATH`, stays). `review/M4/KAccepts.kt`: `safeCall(Lreview/KABox;)I`
  and `bang(Lreview/KABox;)I` (`b: KABox?`, `ACCEPT` stays; the resolution carries an `M` at the test and the package is no longer
  R11's byte-for-byte case). `review/M4-T3a/ValueInitLeak.kt` and `ValueInitOrder.kt`: `Wrap#<init>()V` stores `null` into `pt: Pt?`
  and `late: Late?`, fields of a value-class type that the flag makes 5.0's null store and the copy of section 9's E2 (the pinned
  `Pt#<init>(Lreview/Wrap;)V` verdicts stay; the model of `w.pt` becomes an `Option`). `review/M3-T1a/Intrinsics.kt`
  (`IntrinsicsKt#size([I)I`, `maybe`, `firstOrNull`, `whenNull`, `letSize`) and `review/M3-T1c/Kt.kt` (`KtKt#firstOrNeg([I)I`,
  `lenOrZero`, `bang`, `elvisChain([I[I)I`, `whenNull`): `a: IntArray?` parameters whose IR goldens gain the flag and whose models
  change at E1. `review/M3-T4b/Arrs.kt`: `sizeOrNeg([I)I`, a promoted fixture. `review/M3-T6/tools/probes/KtAlias.kt`: `deep([[II)[I`,
  a `return null` under an `IntArray?` return (`--deep`; its `ALIAS_STORE` stays).
- *The pin of the raw U+0085.* Section 7's new sentence ("The checker sanitizes every control character in a generated `detail` to
  U+FFFD") changes the line that `review/M5-T2a/expected/probes.txt` pins of today's checker (`review.Nel2#f([I)V`'s
  `UNKNOWN_EXTERNAL` with `review.Nel2#g<U+0085>([I)V`, M5-T2a's N8): not named. (The sentence itself is M6-T1b's leftover by decision
  "M6-plan" item 8, beyond the design but inside the plan; keeping it is fine once its pin is in the list.)

*Why it matters.* The inventory is the one place that tells an owner to derive a header again before M6-T1c and M6-T1e move the
record; an owner who reads "unchanged" for `OwnNullFieldSetter` derives nothing, and the reviewer's sets above are not told at all.
*The fixture.* `tests/fixtures/review/M6-T1a/tools/inventory.py` and `expected/nullable-parts.txt` (22 parts, each with its recorded
selector); `reads` gains `path docs/ownership.md`. The check passes a part when one line of 6.2 holds the file's name (or the recorded
class) and the selector verbatim, as the section's own entries do; on the branch every part is `MISSING` and the set is **93 ok, 1
failed**. A repair in 6.2's entry form passes it (tried on a scratch copy with eight entries added). The repair should also reword the
"other" sentence: a `T?` *parameter* or *field* gives a flag; only a local `T?` does not.

**F2. M5-T11's notes are neither in the diff nor mentioned.** Wording and scope only; no member. M6-T1a's line ("It also takes")
names "M5-T11's notes, if M5-T11 has not merged at C1's close (it then closes unmerged; its notes are in this diff)". M5-T11 has no
branch and its notes (`plan/M5-tasks.md`, M5-T11: L34, L33, 5.1 rule 1, N3, L32, the store row and `DA` through `P(0)`, M4-R2's N2,
A9) are not in the diff; the builder's notes do not say so. Either the repair takes them, or the architect records that M5-T11 runs
on its own after C1's close. Not a reason to reject by itself; it must be settled before the merge.

### What was checked and held (the design against the text)

- **KN1.** 6a's member table (a function's `contextParameters`, receiver, `valueParameters`, `returnType`; a constructor's
  `valueParameters`; the getter's list; the setter's list and value, `setterParameter.type` when present and `returnType` when
  absent (F4 of round 2); the field's `returnType` only when `isDelegated` is false; the two synthetic signatures with no fact),
  each absent signature naming no member, no value for `this`, a non-empty `contextReceiverTypes` refusing the member, strict mode
  with the version bounds the set measured (1.1.0 to 2.5.0), no facts on two visible annotations, an invisible one, kinds other than
  1, 2 and 5, the key hashing the jar: the design's words. The model table has every row the design's test lists, plus `KmClass`,
  `KmPackage` and the class-level lists (R3-N2) with why they need no mapping; `KmValueParameter.type` and `classifier` not optional.
- **KN2.** The three guards in order and each refusing the whole member; the compared sets row by row (primitive arrays, `Array<U>`
  invariant or `out` with the boxed element forms, a scalar's primitive or box, an unsigned type's primitive or box, `Unit` as `V` or
  its class, everything else not compared, a `TypeAlias` at a value refusing); the placement by the descriptor alone (`nullable` on an
  array or class type when marked, `unsigned` on the matching primitive when the classifier is unsigned), `T : UInt` erased to `I`
  without a flag (R3-N3), the boxed `UInt?` `nullable` never `unsigned`, no element flag on an unsigned array (R2-N3). The set's 54
  classes of `Kn2r3.kt` and the four probe packages read the same under the text's table as under the architect's `Facts3`.
- **KN3.** One function that only sets; no flag as evidence of non-null; both sides of each slot reading one document's flag; a
  static field with no record and no flag (R2-N5); what a misorder costs, as KN2 says and no more.
- **R3-N1.** Handled as the design does: the arity refuses the whole constructor's fact, `b: IntArray?` beside the marker loses its
  flag, `copy` keeps its flags, nothing strips or maps the marker, and the question stays with the architect in 6a and the builder's
  note. Nothing invented.
- **KN4.** `M(p)` as a binding of its own with `Null ⊔ Ref(p) = M(p)`; the uses admitted (the two tests, 5.0's boundaries) and every
  other use `NULL_ELEMENTS` or `NULLABLE_FIELD`; the copy groups with each of (a)'s rules, R2-N6's one binding per group, R3-N5's join
  of a held slot; the two refinements (the whole group `Null` in the null arm, `Ref(p)` and the group holding `p` in the other;
  `check.nonnull` the same; no report for an `M`, `AMBIGUOUS_PATH` and no refinement for a stale or two-path binding; `aliasK`'s
  reading); the write rule as one function with its three effects, every store with a usable base and every call's shape, the value's
  binding read first (R3-N4, `storeBack`), the four ways a path changes; event 3 as a rule before the target is bound; (d)'s rows one
  by one in 5.0's table (entry, argument, result, return with `ALIAS_RETURN` reading `p`, the field read `M(p ++ [.f])` then the
  group rule, `DA` without flagged fields, the null store, the conditional move with the other `A(s)` bindings stale, `ALIAS_STORE`
  for an `M(p)` that is not a bare fresh root, the copy into a value-class slot (R2-N7), the unflagged field and the row); rules 3
  and 4 reading `M` as `Ref`; `returns.kind` unchanged; C4's exception and the cycle rule kept; section 5's table rows for `assign`,
  the heap reads, the stores, `return`, `check.nonnull`, `nullcmp`; the initial state; section 6's rule rows; section 11's examples 6
  to 8 and the `mk` line as (g) says; section 10's waiting row for two fresh roots at a join (N8). The set's 24 KN4 members read the
  same under the text as in round 3 (`expected/verdicts.txt` is today's tool; the text's readings are (f)'s).
- **E1 to E3** in section 9 with the design's words, R11's sentence, and the resolution carrying `M(p)`.
- **KN5.** V-FLAG-1's cell (the whole-document compiler condition, refused methods included, which is checkable: a refused method
  carries `compiler`, 2.5; the slots; the instance receiver by V-SIG-1), the paragraph below the table with the javac patch, V-CLS-1
  pointing at V-FLAG-1; the executable patch bytes unchanged (the builder's repair `69acdf35`).
- **L29's row** (N7, KI3): the catalog's one text proposal, adopted; `checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V` on the
  pinned stdlib is `aload_0; ifnonnull; aload_1; invokestatic throwJavaNpe; return`, and `throwJavaNpe` throws
  `java.lang.NullPointerException` after `sanitizeStackTrace`: the text's claim is true; the text entry, the origin check and the
  closure sentence as for the other three; the catalog's other rows stay ordinary calls, as 6 says.
- **Reason codes and order:** none new; V-RSN-2's order kept; 6a's "Refusal and order" names only existing codes.
- **JVM-meaning sentences:** section 4's two paragraphs for the two flags, the row of L29, the `M(p)` and groups as analysis facts;
  a "Meaning on the JVM" column on KN2's table and on 5.0's table.
- **The class-name rule** (section 3): `[A-Za-z_$][A-Za-z0-9_$]*` per segment is `docs/value-format.md` 7's spelling, the reason
  code and the no-line form are section 7's for an open class, decision "M6-plan" item 8's route; `p.module-info` on record is only in
  `review/M4-T2a`'s IR goldens (S30, S33, S34), where no checker verdict is pinned, and `p.Base` there is open already (a record
  names it as `super`).
- **The promise** is untouched on the branch, and `assumptions.md` already carries the M6 exceptions the text reads (`nonnull(p)`'s
  part 1 waived for a `nullable` p, part 2 excepting a field the IR marks `nullable`); no `assumes` word is new; no golden changed;
  no fixture verdict edited.
- **The handover to M6-T1e** (5.0's last paragraph, 6.2's first lines): the 99/93/23 as inputs, not verdicts.
- **The F-branch inventory:** the four heads match the snapshots named; the files not listed (`UnsupSwitchPattern`, `UnsupKotlinLambda`,
  `UnsupKotlinStringTemplate`, `OwnExnThrowNonFresh`, the four `OwnRecord*.kt`) hold no nullable declaration or null test.

### Notes for the repair (wording only; no verdict changes)

- **N1.** `docs/ir-spec.md` 4, the `unsigned` paragraph: "it changes the boundary comparison/printing and input edge values only".
  KU4 says the value format "reads and prints the same bits" and the input builder adds the edge values; "comparison" is not
  KU4's word and M6-T2a's text owns it. Say "the reading and printing of the same bits, and the input builder's edge values".
- **N2.** Section 5's heap-read row for a field of an array or class type says "nullable no" for a non-usable base, while 5.0's row
  says "nullable true" for a flagged field; the paragraph after the table resolves it, and no verdict depends on it (the use is
  reported). One word in the row would do.
- **N3.** Section 3's rule covers class names; `docs/value-format.md` 5 also needs each *field* name to be an ASCII identifier for
  the class to be codable, so a Kotlin field named outside ASCII in a value or owned class leaves an accepted method the harness
  cannot encode: M5-F4's F1 again, one level down. Decision "M6-plan" item 8 moved non-ASCII selectors to M7; say in section 3 that
  field names wait there, or extend the rule. Coverage, not soundness.
- **N4.** 6.2's sentence "a local `T?` alone never gives a flag" is right; the sentence around it, which puts files with `T?`
  parameters and fields under "the unchanged ... boundary", is what F1 corrects.
- **N5.** The request's "Sections implemented" names `docs/naming.md`'s Option conventions as used, and the diff does not touch
  `docs/naming.md`: right, since E1 to E3 add no Lean type; say so in one line of section 9 so that M6-T1e's builder does not look
  for one.

**Round 2** after the repair of F1 and the answer to F2. If it is approved then, the branch is ready for its merge after C1 closes.

## Step 0, round 3 (reviewer, 2026-10-13): the second redesign of decision "M6-T1a-r2"

**What was read.** `plan/M6-tasks.md`, "Task 1: the design" as rewritten (KN1 to KN5, (a) to (g) with the write rule (a′), the
nine notes of each round, "The reviewer's question for round 3"); decision "M6-T1a-r2" and `docs/notes/m6-t1a-r2.md` with its files
(`Facts3.java`, `facts3-r2.txt`, `kn2-compare.txt`, `Kn2r2.kt`, `SelfModel.java`, `self-model.txt`, `SelfSig.java`,
`self-signatures.txt`, `wcensus.py`, `wcensus.txt`); `docs/ownership.md` sections 4 (index expressions, the events, covering, "Null",
definite assignment), 5 (the table, the iteration), 5.1 (summaries, call sites, constructors, the SCC rounds), 5.2 (the JDK rows and
their `R`, `W` and results); `docs/ir-spec.md` 3.1 (places), 3.3 (every statement and what it changes), L23, L24, L27, L29, V-NN-1
(as the checker's "Input" paragraph reads it); `tests/fixtures/review/M4/KRejects.kt` (`swap`, one of the census's 17 calls).

Probes of seconds on lane L1 (two cores, 1-minute load 0.7 to 2.6, C1 beside) under `build/rv6t1a-r3/`: one kotlinc compile of
`Kn2r3.kt` (54 classes) and three that kotlinc refused (`CtxR.kt`, `CtxC.kt`, `CtxK.kt`), `javap -s`, the architect's `Facts3` on
the output with the pinned library, the JVM on the write-rule members; then the set. No store, no gate, no record (B3).

**The property, for round 3.** (a′): after every statement, a binding that is usable and a slot that a group still holds denote
the location they denoted before it, and it holds the object it held (C3, extended). KN2: a flag sits at a position only where the
value is marked nullable (or, for `unsigned`, where the descriptor holds the unsigned type's own primitive), and no compared set
refuses a member that kotlinc compiled in KN1's order. KN1: every value of the library's model that the reader reads and that may
be absent has its meaning in the table.

**The set:** `tests/fixtures/review/M6-T1a/`, brought to the second redesign: **93 checks, about 18 CPU s** (lane L1; 57 ok and 1
skipped without the metadata jar). `tools/Facts.java` is the architect's `Facts3` (the setter's value falls back to `returnType`,
the two synthetic signatures get no fact, the third guard compares only the descriptors a type can have and places each flag by the
descriptor), plus one line for a class-level `contextReceiverTypes` (R3-N2); `probes/Kn2r3.kt` (package `review3`) is the forms the
sets might lack; `probes/Groups.kt` gains `nullStoreJoin`, `scalarStoreKeepsHold` and `storeBack` (today's verdicts in
`expected/verdicts.txt`, the JVM's values in `expected/jvm2.txt`). The pin `expected/facts.txt` changes on 44 `kn2` lines of the
packages `review` and `review2`, the architect's count byte for byte (`kn2-compare.txt`), and the one line that goes from a fact
to no fact is `getSp$annotations()V` (R2-N8).

### Verdict: no finding

Nothing in the form still admits something wrongly. Each item of the reviewer's question for round 3, with what was tried:

**1. The write rule (a′).** No statement changes what a path holds without a `write` of a slot that covers it.
- *The statements.* `docs/ir-spec.md` 3.3 says of each statement what it changes: a `store` "changes the heap, and no local"; a
  `call` runs the callee "on the heap that the caller has", and what it writes through its arguments is there when it ends; an
  `assign` of a `new`, `newarray` or `multianewarray` makes a fresh object and writes no slot of an existing one; the checks,
  `throw` and `return` end the run or do nothing; the control statements change nothing. So (2) of the soundness argument's four
  ways is exactly the `store`s and the calls, and (1), (3) and (4) are event 1, (c) and the move.
- *The base of a store.* V-NN-1 (the checker's "Input": "a heap read, a store, an allocation and a check are statements", and the
  base of every `field` place and the array of every `elem` is a local that a `check.nonnull` guards, L24, L32). A `Null` base is
  `⊥` at that check, so the store is unreachable; an `M(p)` base is refined to `Ref(p)` by that same check (KN4 (b)); a stale or
  two-path base is reported at the check. So every reachable store in a method that can be accepted has a `Ref(p)` base, and the
  rule names its slot.
- *The calls.* Rule 4 of 5.1 writes each shape of the callee's `W` at the argument's path; a constructor's shapes at position 0
  (rule 5), a `this(…)`, a member of a call cycle (the SCC rounds: `Σ` only grows), and the JDK rows (5.2: `dst[*]`, `a[*]`; `copyOf`'s
  result is fresh and no admitted row returns an argument). A call's result is a fresh root whether or not the callee is accepted
  (rule 6), which is what the census's reading of `review/M4/KRejects.swap` rests on: `t` is the result of `a.getW()`, not a read
  through `a`, so `a.setW(…)`'s new shape `(0, .w)` covers nothing that `t` holds, and no `AMBIGUOUS_PATH` is added. The 18 rows:
  each store's slot against the local's path as the r2 note reads them (two constant indices differ, section 4, "Covering"; another
  root; a parameter's own path has no step), confirmed on the bodies.
- *Covering with an index local.* `[i]` may equal `[j]` and `[0]` (only two different constants differ), so a store or a callee's
  write at an index local ends every slot of that array that a group holds, and a scalar store covers no path (`scalarStoreKeepsHold`:
  `t[0] = 9` through the tested local, then `u = v` joins the group that still holds `(P(0), .v)` and reads 9, as the JVM does).
- *The members* (`probes/Groups.kt`, today's tool and the JVM). `nullStoreJoin` (`val t = v; if (t == null) return 0; if (c) v = null;
  val u = v; return u?.size ?: -5`): the write in one arm makes `t` stale there, the join keeps stale, `u` reads the slot after the
  join and is `null` or the array (-5 and 2 on the JVM): taken, with R3-N5 on the slot's hold. `storeBack` (`v = t` with `t` read
  from `v`): `ALIAS_STORE` today and under (a′), since the value is the slot's own path and not a bare fresh root (R3-N4 on the order).
  `nullStore`, `clearV`, `clearThenUse` and the re-reads as (f) says.
- *The moves and the allocation rule.* A move of a fresh root that a group holds rewrites the slot with the paths (a group holding
  `(A(s))` holds `q` after `store q := t`, and a group holding `(A(s), [0])` holds `q ++ [0]`), so a later `write(q)` covers them and
  a second run of `s` stales nothing that the move rewrote, rightly (the object at `q` is the first run's). A conditional move
  (`M((A(s)))` stored) is `write(q)` first, then the move or `null`, and the local's group holds `q` with `M(q)`: a test refines it
  and a later `write(q)` ends it (`condMove`, `condMoveThenRead`).

**2. KN2's comparison and placement.** `probes/Kn2r3.kt` (54 classes, `expected/facts.txt`): every form kotlinc writes is in its
type's set, and no member of the four probe packages is refused by the third guard (0 lines `NO FACT (types`; no type-alias
classifier at a value):
- a scalar returned by an override of `Number`, `Comparable<Int>`, `Comparable<*>`, `Serializable`, `Any` or `Number?` is its box
  (`f([I)Ljava/lang/Integer;`, the bridge has no fact); an `Int` parameter for a type parameter `T`, invariant or `in`, is `I`; an `Int`
  property for `T` has the field `I`, the getter boxed and the setter `I`;
- an unsigned type or a value class returned by an override of `Any`, `Comparable<UInt>` or `T` is unboxed under a mangled name
  (`r-OGnWXxg([I)I`, flagged `unsigned` for `UInt` and not for `PB`); `UInt?` for `T?` is `Lkotlin/UInt;` (flagged `nullable`); a
  `UInt` parameter for `T` is `I` with `unsigned`;
- `Unit` returned by an override of `T` or `Any` is `V`; `Unit?` for `T?` is `Lkotlin/Unit;`; a `Unit` parameter, property or receiver
  is `Lkotlin/Unit;`; `Array<Unit>` is not compared;
- `IntArray` for `Any` is `[I`; `Array<Int>` for `T` is `[Ljava/lang/Integer;`; `Boolean?` for `T` its box; a type parameter bounded by
  `Int`, `UInt` or `Int?` is erased to its bound and not compared (R3-N3); `vararg Int` is `[I`, `vararg Int?` boxed, `vararg UInt` a
  `UIntArray` (not compared), `vararg IntArray` `[[I`; receivers `Int`, `Int?`, `UInt`, `UInt?`, `Unit`, `Int.Companion`, `PB`, `PB?`,
  `UB`, `UB?`; `Nothing?` is `Ljava/lang/Void;` (flagged); `Float` and `Double` and their boxes are not compared; a value class over
  `Int?` is `Ljava/lang/Integer;` unboxed and its own class when nullable; `@JvmName` accessors of an `Int?` property; a data class's
  `copy`, `componentN`, `equals`; an enum's `Int`; an `object`'s `@JvmStatic`.
- *The direction.* Every flag the placement put sits on a box, a class, an array or, for `unsigned`, the primitive of its own type:
  no instance of "`nullable` where the value is not marked nullable" or "`unsigned` on other bits" was found, and none can be, since
  both read the mark and the descriptor only. *A misorder between two positions that are not compared* costs what KN2 says and no
  more: the never-null slot that gets `nullable` has kotlinc's own entry check (`checkNotNullParameter`, L29's `check.nonnull`), so a
  `null` fed there throws on both sides, and a read of it without a test is `NULL_ELEMENTS`; the nullable slot that gets none is
  judged as Java's (`nonnull(p)`, `NULLABLE_FIELD`, `NULL_ELEMENTS` at a `return null`); `unsigned` on the wrong `I` moves KU4's edge
  values and the printed reading. Coverage in every case.
- *What refuses a member that kotlinc compiled in KN1's order:* the arity, not a set, on a constructor with a value-class or
  unsigned parameter (R3-N1).

**3. KN1 against the library's own model.** `self-model.txt` against what `tools/Facts.java` reads: each property of the seven
classes is in the table (the lists, `returnType`, `setterParameter` with `returnType` when absent, a projection's absent `type` as a
star, `abbreviatedType` already expanded, the lower bound of a flexible type as the type itself, the seven signatures, `isNullable`,
`isDelegated`, `contextReceiverTypes` refused when non-empty); `KmValueParameter.type` and `KmType.classifier` are never absent, as the
reader assumes. What the test as written would not read: the containers the reader walks, `KmClass` and `KmPackage` (`functions`,
`properties`, `constructors`), and `KmClass.contextReceiverTypes`, a list of `KmType` that the reader neither maps nor refuses. The
pinned kotlinc cannot write it (probed: `-Xcontext-receivers` is an error, "superseded by context parameters"; `context(c: C) class`
and a `context(…) constructor` are "unsupported"), but a library compiled by kotlinc 1.6.20 to 2.1 with the flag carries it at a
metadata version strict mode reads: its constructor gets one hidden parameter per receiver, which the arity refuses, and its members
read the receiver from a field and keep their signatures. Coverage, not soundness (R3-N2).

**4. Round 2's cases against the redesign.** All four stand answered. F1: `nullStore` and `clearThenUse` are `AMBIGUOUS_PATH`
(the store and the call are `write((P(0), .v))`), `clearV` is taken with `writes` `[this]`, `nullStoreReread` and `clearThenReread`
are taken (`u` makes a new group): (f)'s rows, with the JVM's 41, 43 and -5 pinned. F2: `arrInt`, `arrBool`, `arrUInt`, `arrIntN` get
their fact and `b` its flag. F3: `pbox`, `rbox`, `nboxParam`, `boxParam`, `extOnBox`, `extOnPBox` get their fact (`nboxParam`'s `b`
flagged by the descriptor, `boxParam`'s `Box` not: R2-N9), `pboxN` and `rboxN` keep theirs. F4: `setV`, `Acc.stash`, `H.setW`,
`K.setW`, `O2.setW` get their fact with the value flagged, `K.setL` with none, `setDs` by its `setterParameter`.

### Notes for the text (coverage or words; no verdict changes)

- **R3-N1.** A constructor with a value-class or unsigned parameter, boxed or not (`KU(val u: UInt, val b: IntArray?)`, `KP(val p:
  PB, …)`, `KPN(val p: PB?, …)`, `KUN(val u: UInt?, …)`, the data class `D(val i: Int?, val u: UInt, val b: IntArray?)`): kotlinc
  appends `Lkotlin/jvm/internal/DefaultConstructorMarker;` to the descriptor, a Kotlin caller passes `null` for it, and the metadata's
  `signature` names it (`<init>(I[ILkotlin/jvm/internal/DefaultConstructorMarker;)V`, three parameters against two values): the arity
  refuses the fact, so the `b: IntArray?` beside it loses its flag, while the data class's `copy` keeps every flag. Add it to N8's
  list (KU4's classes with an unsigned constructor parameter are among them); the caller's `const null` argument stays `NULL_ELEMENTS`
  as today, so the class is refused with its callers.
- **R3-N2.** Add `KmClass` and `KmPackage` to the classes the module test reads: their lists are what the reader walks, and
  `KmClass.contextReceiverTypes` (and `inlineClassUnderlyingType`, `supertypes`) is a list of the model that the reader never reads. Say
  why it needs no mapping: a class-level context receiver (old kotlinc, `-Xcontext-receivers`) is a hidden constructor parameter,
  refused by the arity, and a field that the members read.
- **R3-N3.** A type parameter bounded by `UInt` (`fun <T : UInt> f(x: T)`) is erased to `I` and not compared: no `unsigned` flag, so
  KU4's edge values and printed reading miss it. Coverage; name it with R2-N2's bounded type parameters.
- **R3-N4.** The order at a store: say that the value's binding is read before `write(q)` is applied, as the table says of `assign`
  ("the right-hand side is read before the assignment"). Otherwise `storeBack`'s `v = t`, `t` bound `Ref((P(0), .v))`, is
  `AMBIGUOUS_PATH` (the write stales its own value) where today it is `ALIAS_STORE`; the same verdict, the text's words.
- **R3-N5.** The join of a slot held in one state only (`nullStoreJoin`: `if (c) v = null`, then `u = v`): (a)'s join rule speaks of
  pairs, a local with a local or a local with a slot, and a slot-only group has no pair, so it does not say whether the hold survives.
  Say that a slot is held after a join only when both states hold it (with the join of their bindings). The other reading is sound
  as far as the rules read a binding (`u` would join the surviving group as `Ref((P(0), .v))`, the emitter reads `none` through the
  path, and every use of `u` is a snapshot test, a guarded check or a boundary use that passes `none`), but the group's `Ref` would
  then name a slot that holds `null`, against C3's words.

### What was tried that did not break it

- **P1.** The soundness argument's four ways against 3.3's statements (above); a `putstatic` has no `store` (L38); a `putfield` to a
  `final` field is in a constructor of its class (L32) and a value class is never written after it leaves (section 4, rules 4 and 5).
- **P2.** The forged variants under the new tool (`expected/facts-forged.txt`): the same 12 classes read the same, with the 48 lines
  that change being "unmapped" positions now compared or flagged by the descriptor; no forged flag removes a refusal.
- **P3.** `Run2` on the three new members under kotlinc; the overrides of `Kn2r3.kt` on the JVM are not run (the descriptors are the
  question, `javap -s` and `Shapes` pin them).
- **P4.** (d)'s boundary with the write rule: a callee's write-back to an `M(pₖ)` argument happens only when the snapshot is not
  `none` (E2), and rule 4 reads the argument as `Ref(pₖ)`, so the caller ends every path through the callee's shapes whether or not
  the execution writes: an over-approximation, never a miss.

The record of rounds 1 and 2 stands below unchanged.

## Step 0, round 1 (reviewer, 2026-10-13): the closed form KN1 to KN5

**What was read.**
- `plan/M6-tasks.md`: "Task 1: the design" (KN1 to KN5 and the reviewer's question), "Every text task" item 1, M6-T1a, M6-T5
  (KI1 to KI3), the rules (R7's choke point for KN3), "Waiting lines at the switch", "The machine" (lane L1, B3).
- `plan/M6.md`: task 1, "Reviewer scope", "Carried from M3-T9c" (`nonnull(p)` for a `nullable` parameter), "Carried from M5-S3".
- `docs/notes/m6-plan.md` sections 1 to 3; decision "M6-plan", items 3, 7 and 8.
- `docs/ir-spec.md`: section 1 (the flags, D12), 2.1 to 2.6 (`compiler` of a method, V-CMP-1; the class record), 3.2.2 (`nullcmp`),
  section 4 ("Faithful": a parameter may be `null`), L2, L21, L22, L29, section 9, V-FLAG-1.
- `docs/ownership.md`: section 1 (C3), section 4 (bindings, the join `Null ⊔ Ref(p)`, uses, "Definite assignment"), section 5 (the
  rows of `nullcmp` and of a store of a maybe-null value), 5.1 (arguments, `returns`), section 6 (`null-elements`, `nonnull-params`,
  `field-nonnull`), section 9 (the emitter's snapshot of a reference local), section 11 (the examples, and "v1 has no state for a
  maybe-null reference").
- `docs/promise/assumptions.md` (`nonnull(p)`, its two parts), `docs/promise/same-behavior.md` section 2 (`null` where the type is
  not nullable "equals no model value"; the `T?` row), `docs/naming.md` (every reference an `Option`), `docs/fixture-format.md`
  section 5, `tests/fixtures/CATALOG.md` (the rows marked M6).
- The pinned `kotlin-metadata-jvm` 2.4.20 (`gradle/libs.versions.toml`), fetched from Maven Central for the probes (sha1
  `779f05a8ace2ec0612af15f12ccc4820284d28e2`, under `build/`, not committed), its API read with `javap`; kotlinc 2.4.20 of the CLI's
  install, with the fixture flags.

No text and no code exist yet. The attacks are on the design. Probes of seconds on lane L1 (two cores, 1-minute load 1.2), under
`build/rv6t1a/` and then the set; `ACHATES_CACHE` under `build/` for every `achates` command (B4); no gate, no record (B3).

**The property.** A fact of a class's `kotlin.Metadata` sets `nullable` only on the member of that class file whose JVM signature
it names, byte for byte, and only to `true`; no flag is ever evidence that a value is not `null`, so every value the metadata calls
non-null is judged by the bytecode and the assumptions, as for Java (KN3). And the form takes what `plan/M6.md` task 1 names: a `T?`
parameter, field or return as an `Option`, `!!` as `check.nonnull`, `?:` and the safe calls as a `match` (rule 1: a form that
refuses what it was meant to take is redesigned).

**The set:** `tests/fixtures/review/M6-T1a/`. Its README has the table. `run.sh` passes on the branch: **53 checks, about 11 CPU
s** (lane L1). It compiles five probe files with the install's kotlinc and the fixture flags, pins the bytecode shapes
(`expected/shapes.txt`), reads the metadata with the pinned library in strict mode and matches every fact to the class file's
members as KN2 says (`expected/facts.txt`, and `expected/facts-forged.txt` for twelve forged variants), runs the forged classes on
the JVM (`expected/jvm.txt`) and asks today's lifter and checker (`expected/verdicts.txt`). Without
`kotlin-metadata-jvm-2.4.20.jar` on the install's path (M6-T1b) or in `ACHATES_KOTLIN_METADATA_JAR`, the 26 Facts checks are
skipped and said so (27 ok, 1 skipped, exit 0). No file carries the fixture marker; the set waits under group N's line from the
switch on.

### Findings: what the form refuses that it was meant to take, and what it leaves open

**F1. KN4, as written, takes no method that tests, dereferences or `!!`s a `nullable` parameter or field.**
- *What KN4 says.* A `nullable` parameter's `nonnull(p)` first part is waived, `null` is among its inputs, and "the method meets
  `null` on the paths the JVM takes: an `ifnull` or `ifnonnull`, a `check.nonnull` (L29), a dereference's `NullPointerException`.
  The IR already has each of these." A `nullable` field's read "is a value that may be `null`, judged at each use as a local that
  may be `null` is today."
- *What the checker does today with a value that may be `null`* (`docs/ownership.md` section 4): a parameter with the first part of
  `nonnull(p)` waived is `Null ⊔ Ref((P(k)))`, "nullable with a path", which the join makes *unusable*; "the argument of a `nullcmp`"
  is a use; at a use "nullable with at least one path (maybe-null): the method is rejected with `NULL_ELEMENTS`"; and for `check.nonnull`,
  "on any other value the method is refused (a `Null` ends the path, a maybe-null binding is `NULL_ELEMENTS`)" (section 6,
  `nonnull-params`). Section 11 says it outright: "v1 has no state for a maybe-null reference … a maybe-null reference that is tested
  before it is used [is] rejected." The set's `aliasK` is that today: REJECTED `NULL_ELEMENTS` at its `if (x != null)`.
- *So, under the form:* `fun topNullable(a: IntArray?) = a?.size ?: -1` is `assign s0 (load a); if (nullcmp isnull a) … else
  {check.nonnull s0; alen s0}` (`expected/verdicts.txt`): `a` is maybe-null, the `nullcmp` is a use, `NULL_ELEMENTS`. The same for
  `bang` (`a!![0]`: `check.nonnull a` on a maybe-null), `withLet`, `ext` (a nullable receiver), `K.readW` (a nullable field read into
  `t1`, then tested) and `K.m`. Every row of group N in the catalog (`KtNullableOption`, `KtElvis`, `KtBangBang`, `KtSafeCall`,
  `KtLetApplyAlso`, `OwnKtSafeCallField`) would be REJECT, and task 1's "`?:` and safe-call patterns structure to `match` on
  `Option`" is reached by no method. A `nullable` parameter that a method never touches is the one case the form takes.
- *What the form must say, and why it is the form's and not the text's.* The maybe-null binding must become a state with rules: at
  `if (nullcmp isnull x)` the null arm has `x` as `Null` and the other arm as `Ref(p)`; after `check.nonnull x` the path goes on with
  `Ref(p)`; every other use stays refused. Which locals the refinement reaches is where soundness lives, and the two obvious answers
  both fail:
  - *the tested local only:* kotlinc writes every `?.` and `?:` as `dup; ifnull`, which the lifter turns into a copy made before the
    test and tested through the original (`assign s0 (load a)`, then `nullcmp a`, then `check.nonnull s0`). The copy is the local
    that is dereferenced, and it is never refined. `copyThenTest` (`val b = a; if (a == null) return -1; return b.size`, which K2
    smart-casts) is the same shape in source. The rule takes nothing unless the lifter (M6-T1c) tests the copy, or the text names the
    copies;
  - *every local whose binding equals the tested one:* `aliasK` gives `x` and `y` one binding, `Null ⊔ Ref((P(0)))`, and different
    values on every execution (`k` true: `x = a`, `y = null`; `k` false: `x = null`, `y = a`). After `if (x != null)`, `y` would be
    called `Ref((P(0)))` while it holds `null` on every execution of that arm: C3 (section 1) is false. The model still throws at
    `y`'s own `check.nonnull`, because the emitter reads the local's snapshot (section 9), so no run shows a mismatch here; but a
    rule that reasons from C3 (a move, `writes`, the forest) would be reasoning about a `null`.
  
  A sound rule that takes kotlinc's shapes is a *copy* relation: `assign y (load x)` makes `y` hold `x`'s reference, and both are
  refined together while neither is reassigned (`aliasK`'s `x` and `y` are assigned separately in each arm and are not copies of each
  other). The redesign chooses; this is rule 1's "refuses what it was meant to take", not a wording.

**F2. "What `nullable` changes, and nothing else" leaves out the boundary of a maybe-null value, and one of its cases bears
soundness.**
- *A caller's binding of a nullable result.* KN4 says of a `nullable` return only that "the method may return `null`" and leaves
  the rule to the text. Section 5.1 binds the result of a call to `Ref((A(s)))`, a fresh root, by the callee's `returns`. Nothing in
  KN4 changes that for a callee whose `ret` is `nullable`. `Probe2.kt`'s `inner(k: Boolean): IntArray?` and its stripped caller
  (`tools/Strip.java` removes the `!!`: `t1 = call inner(k); return t1`, the class a Java caller or an assembler writes, and what
  `--compiler kotlinc` on any class path reads) show the leak: with `inner` accepted under KN4 (its return `nullable`), `outer`'s
  `t1` is `Ref((A(s)))`, `return t1` is accepted, `outer`'s own `ret` is not `nullable`, and `outer(false)` returns `null`: "a
  `null` where the type is not nullable equals no model value" (`same-behavior.md` section 2), on an execution inside A. Today
  `inner` is `NULL_ELEMENTS` and `outer` `UNKNOWN_EXTERNAL` (`expected/verdicts.txt`). The form must bind such a result
  `Null ⊔ Ref((A(s)))` (then `outer` is `NULL_ELEMENTS`, as `nullRet` is today) and give `returns` a kind for it.
- *A maybe-null argument to a `nullable` parameter.* Section 5.1: "a `const null`, a `Null` and a maybe-null argument report
  `NULL_ELEMENTS`: the callee takes `nonnull(p)`". A callee whose parameter is `nullable` takes no first part of `nonnull(p)`, and
  `passAlong(a: IntArray?) = topNullable2(a)` is the plainest Kotlin call of a nullable function. Coverage, but a rule the form must
  state, since the call-sites rule reads the callee's manifest and the form says nothing of a flag there.
- *A store into a `nullable` field, and a return from a `nullable` method.* "The field-nonnull rule does not apply to it" should
  cover the row `store field … := const null` or maybe-null (`NULLABLE_FIELD`) and the three definite-assignment rules; the text
  decides, but the form should list the row. A `nullable` return of a maybe-null value (`inner`: `Null ⊔ Ref((A(s)))` at the return)
  is `NULL_ELEMENTS` today; KN4 leaves it to the text, which is fine once the `returns` kind exists.

**F3. Context parameters are not among KN1's values, and KN2's order is wrong for them.**
- With the fixture flags and no `-X` option, kotlinc 2.4.20 compiles `context(c: Ctx) fun IntArray?.ctx(i: Int)` (the flag
  `-Xcontext-parameters` is "redundant for the current language version 2.4"). The descriptor is `ctx(Lreview/Ctx;[II)I`: the
  context parameter first, then the extension receiver, then the value parameters. The library lists them in that order
  (`contextParameters`, then `receiverParameterType`, then `valueParameters`; `expected/facts.txt`).
- KN1's values are "an extension receiver, the parameters, the return, the backing field": no context parameter. KN2 maps "one to
  one onto the descriptor's (an extension receiver first)". With KN1's list every such function has an arity mismatch and gets no
  fact: `ctx`'s nullable receiver and `ctxN`'s nullable context get no flag (coverage). A text that adds context parameters after the
  receiver shifts every position: for `nullable` the shift only widens (KN3), but KU4's `unsigned` rides the same map, and
  `context(c: UInt) fun Int.ug(x: Int)` (`ug-…(III)I`) would put the flag on the receiver's position instead of the context's. The
  form should list the JVM order (context parameters, the extension receiver, the value parameters) or say that a function with a
  context parameter gets no fact.

### What was tried that did not break it

- **P1. The reviewer's question** (`plan/M6.md`: metadata says non-null, bytecode delivers `null`), answered by construction, and
  checked on each case: `fun boxParam(b: Box)` for `@JvmInline value class Box(val a: IntArray?)` is `boxParam-Q7OERjk([I)I` with
  **no** `checkNotNullParameter` (`expected/shapes.txt`); the fact's one value is the non-null `Box`, no flag, `nonnull(b)` as for
  Java, so `Box(null)` is outside A. The `lateinit` getter is refused today (`UNSUPPORTED_INSN:ldc`,
  `throwUninitializedPropertyAccessException`), and the field's fact is non-null, no flag. A platform-typed return (`platformRet2`)
  is a flexible type whose lower bound is not marked nullable: no flag. `fun <T> generic(x: T)` with the bound `Any?`: `T` not marked
  nullable, no flag. `nboxParam(b: NBox?)` over a non-null `IntArray` is the plain `[I` marked nullable: the useful case.
- **P2. The match (KN2).** Mangled names (`unsignedParam-qim9Vi0`, `boxParam-Q7OERjk`), `@JvmName("renamed")` and `internal` are
  matched by the signature the metadata records. `@JvmOverloads` overloads and `overloads$default` have no fact; `@JvmStatic`'s
  static copy in the outer class has none (the companion's instance method has it); a companion property's field lives in the outer
  class, so its fact names no member of the companion's class file and the outer static field gets none; an enum constructor
  (`(Ljava/lang/String;I[I)V`), an inner class constructor (`(Lreview/K;[I)V`), a `suspend` function (`(…Continuation;)Object`) and
  every member of a value class (`equals-impl([ILjava/lang/Object;)Z`) carry hidden parameters, and the arity rule gives each no
  fact; a value class's constructor fact names the static `constructor-impl([I)[I`; a delegated property's field signature is the
  delegate's (`lz$delegate:Lkotlin/Lazy;`); a typealias is read expanded and marked nullable; a data class's `copy` and
  `componentN` have facts, `copy$default` has none; an interface default method keeps its body and its fact in the interface, and
  `I$DefaultImpls` (kind 3) has no facts. Two declarations of one JVM signature are a compile error (`Clash2.kt`: four "platform
  declaration clash" errors), and a class and its companion with one property name get `w$1` and `w` (no duplicate for CF2).
- **P3. Forgeries** (`tools/Forge.java` on `Probe1Kt`): a `d2` string replaced so that two facts name `topNullable([I)I` (KN2: none
  for it, and `bang` gets none); a method renamed so that its fact names nothing; versions 0.0.0 and 1.0.0 (refused: below 1.1.0),
  1.1.0, 1.4.0 and 2.5.0 (read), 2.6.0, 3.0.0 and 9.9.9 (refused: above 2.5.0; lenient mode would read them); two annotations (the
  library reads the first; `Class.getAnnotation` throws `AnnotationFormatError`); the annotation made invisible (no facts). The JVM
  runs `topNullable(null)` to `-1` under every variant: the annotation decides nothing at run time.
- **P4. The direction.** In every case above a wrong or forged flag can only add `nullable` to a reference, which the model takes as
  `none`-or-`some` and the harness feeds `null`; no case gave a flag that removes a refusal or an assumption. KN3 holds as a
  property of the form, given F1's and F2's rules.

### Notes for the text (no verdict changes; the architect may fold them into the redesign)

- **N1.** KN1's strict mode refuses versions below 1.1.0 and above the library's minor plus one (2.5.0 for 2.4.20) and reads the
  rest, wider than what the pinned kotlinc writes (2.4.0). The form does not say what the reader does when it refuses: a stop of the
  run (as CF1 to CF4 do) or no facts for the class (sound by KN3, and the choice that keeps a scan of a library compiled by a newer
  Kotlin alive). The text decides, and the extraction's key must hash the library jar (R12, `--prove-keys`).
- **N2.** Two `kotlin.Metadata` annotations on one class, or one under `RuntimeInvisibleAnnotations`, are a reader's choice (the
  library reads the first; reflection throws); any choice is sound by KN3. The text should name one.
- **N3.** KN2's "Synthetic members (`$default`, accessors) have no metadata of their own and get no fact" is an observation about
  kotlinc's own synthetics, not a rule: `@JvmSynthetic fun synth` is `ACC_SYNTHETIC` with a fact. Either wording is sound; the text
  should say which (the lifter does not refuse synthetic methods).
- **N4.** A delegated property's field is the delegate (`Lkotlin/Lazy;`), not "the backing field": a fact's field value would mark
  a `Lazy` field nullable. Harmless (a platform type, `UNSUPPORTED_TYPE`), but the text's word for the field should be the
  library's.
- **N5.** KN5's "of a document whose compiler is `kotlinc`": a method record has `compiler` (V-CMP-1), a class record has none, and
  no rule says every method of a document has one compiler. The validator's rule for a field's flag needs one of the two.
- **N6.** No fact's value maps onto the IR's leading `this` (the descriptor has no receiver), so `this` is never `nullable`; KN5's
  "a reference-typed parameter" includes `this`, and the text should exclude it in words.
- **N7.** `x as IntArray` compiles to `Intrinsics.checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V`, which L29 does not list, so
  it is refused today (`UNSUPPORTED_INSN:ldc`, `UNKNOWN_EXTERNAL`). A KI3 proposal for the text, with M6-T5's catalog.
- **N8.** Coverage that the form gives up, for M6-F2's count: `@JvmOverloads` overloads, `@JvmStatic` copies, `DefaultImpls`,
  value-class members, functions with context parameters (F3), companion fields.
- **N9.** The lifter's shape for `dup; ifnull` (the copy before the test) is M6-T1c's; F1's rule and that shape must be designed
  together.


## Step 0, round 2 (reviewer, 2026-10-13): the redesign of decision "M6-T1a-r1"

**What was read.** `plan/M6-tasks.md`, "Task 1: the design" as rewritten (KN1 to KN5, (a) to (g), the nine notes, "The reviewer's
question for round 2"), M6-T1a, M6-T1b, M6-T1e, M6-F6; decision "M6-T1a-r1" and `docs/notes/m6-t1a-r1.md` with its files (the IR
shapes, `km-model.txt`, `census.py`, `census.txt`); `docs/ownership.md` sections 1 (C2 to C4), 3, 4 (bindings, the join, uses, the
events, covering, "Null", definite assignment), 5 (the table, the iteration), 5.1, 8 (`returns`), 9, 10; `docs/naming.md` ("Roots and
snapshots", "Objects, calls and exceptions (M4)": fields, calls, the zero object); `docs/promise/assumptions.md` (`nonnull(p)`: its
part 1 waived and part 2's field exception are v2's words already) and `same-behavior.md` section 2 (the `T?` row); `docs/ir-spec.md`
V-CALL-2; `lean/AchatesExec/Java/Array.lean` (`loadElem`); `scripts/review-reads.sh` (the `reads` form); `mutation/catalog.toml`.

Probes of seconds on lane L1 (two cores, 1-minute load 0.5 to 0.8) under `build/rv6t1a-r2/`: four kotlinc compiles, one javac and one
ECJ compile, six `extract` and `check` runs with `ACHATES_CACHE` under `build/` (B4), the JVM on the probes, the pinned library by
reflection through `tools/Facts.java`, the census over the goldens; then the set. No gate, no store, no record (B3).

**The property, for the redesign.** KN4's C3, extended: every reference local that the checker binds `Ref(p)` holds the object at
`p`, one bound `M(p)` holds `null` or that object, and the locals of a copy group hold one reference, on every execution in A; a
`null` meets a slot only where the IR marks it `nullable`, and both sides of the slot read the flag. KN1 and KN2: a fact puts a flag
only at its own value's position, and a list of the library is mapped or refused. The reviewer's question for round 2 is answered
below for each of its items.

**The set:** `tests/fixtures/review/M6-T1a/`, brought to the redesign: **81 checks, about 17 CPU s** (lane L1; 45 ok and 1 skipped
without the metadata jar). `tools/Facts.java` now applies KN1's lists and KN2's three guards and type table as the text writes them
(a `kn2` line per fact: `ok flags=[…]`, each flag at its position, or `NO FACT (<guard>: <why>)`); `probes/Kn12.kt`, `Mf1.kt`, `Mf2.kt`
are the table's and the lists' cases; `probes/Groups.kt` (kotlinc) and `probes/JGroups.java` (javac, ECJ) are KN4's shapes, lifted by
today's tool (`expected/verdicts.txt`, with the bodies the findings cite) and run on the JVM (`tools/Run2.java`, `expected/jvm2.txt`);
`tools/census2.py` is the census of (g), run by hand (a set that reads the goldens would be keyed on every one of them). The README has
the table. No file carries the fixture marker.

### Findings: each is a claim false on a member, and says what it costs

**F1. KN4 (d): a store of `null` into a `nullable` field is not a write of the slot, and a method that reads the old object through a
tested local is accepted and wrong** (soundness; the members are `review2.F.nullStore`, `clearV`, `clearThenUse` in `probes/Groups.kt`).
- *What the form says.* (d): "a store of `const null`, `Null` or `M` is no `NULLABLE_FIELD`". Nothing else changes for that store:
  section 5's row `store field(b, C, f) := const null, or := load t with t Null or maybe-null` has "Effect on the state: none" and an
  empty "Reads, writes" column, and (a)'s event 2 ("a write that covers `q` (event 2: a store of a reference, a callee's write)") is
  section 4's event 2, whose parenthesis is "the move and the copy of section 5". The conditional move of an `M((A(s)))` applies the
  move's steps, so it covers; a store of `const null`, of a `Null`, or of the `M` whose value is `null` on the execution, covers nothing
  and adds no shape to `W`.
- *The member.* `fun nullStore(): Int { val t = v; if (t != null) { v = null; return t[0] }; return 0 }` lifts to `t1 := this.v;
  t := t1; if (isnull t) return 0 else { store this.v := null; check.nonnull t; check.index t 0; t2 := t[0]; return t2 }`
  (`expected/verdicts.txt`; today `NULLABLE_FIELD` at the store). Under KN4 with `v` flagged: `t1` is `M((P(0), .v))` in the group that
  holds `(P(0), .v)`, `t` joins it, the test refines the group to `Ref((P(0), .v))`, the store reports nothing and ends nothing, and
  `t2 := t[0]` is a read at the path `(P(0), .v, [0])`. The emitter reads the path ("A path is read where it is used"): `getfield` of
  the root `«#P0»` at `.v`, which the store has just made `none` ("A write goes to the root"), then `Java.iaload none 0`, which is
  `JArray.loadElem none` and throws `NullPointerException`. The JVM returns 41 (`expected/jvm2.txt`: `F.nullStore -> 41, v after:
  null`). The execution is in A (`this` non-null, `v` a non-null array at entry). C3 is false on `t` after the store (it holds an object
  that is no longer at its path), and this time the snapshot does not save the model, because `t[0]` reads contents.
- *The summary.* `fun clearV() { v = null }` is `store this.v := null`: accepted under (d) with `writes` empty, while the field changes:
  the claim's point 2 ("no unwritten parameter changes", section 1) is false of its manifest. `clearThenUse` (`val t = v; if (t != null)
  { clearV(); return t[0] }`) is the same mismatch through rule 4 of 5.1: `W(clearV)` has no shape at `.v`, so the call ends nothing,
  and `t[0]` reads the `none` that the callee's write-back put at `(P(0), .v)`; the JVM returns 43.
- *The rest of the family.* `nullStoreReread` and `clearThenReread`: the group keeps holding the slot across the store, the re-read
  `u := this.v` joins it and takes `Ref((P(0), .v))`, and `u` holds `null`: C3 false, no mismatch (the test and the check read the
  snapshot; the JVM and the model both give -5).
- *What the form must say, and why it is the form's.* A store of `const null`, of a `Null`, or of an `M` into a `nullable` slot `q` is a
  `write(q)` whatever the value: it ends every path that `q` covers (event 2), the group that holds `q` stops holding it, and `W` gets
  the shape of `q`; the conditional move already does the first of these, so one sentence covers the row. KN3 states the slot's two
  sides, and this is the writer's side: the only place where a `null` that meets a slot changes a reference that bindings name. A
  Java field is never `nullable` (KN5), so nothing on record moves: `JGroups.nullStore` stays `NULLABLE_FIELD` under javac and ECJ
  (`expected/verdicts.txt`), and the record's `clearV`-like methods stay refused.

**F2. KN2's table: `kotlin/Array<T>` to `[` and T's is false where T is a scalar or an unsigned type, and the guard then refuses the
member and its other flags** (coverage; `review2.Kn12Kt.arrInt`, `arrBool`, `arrUInt`).
- kotlinc boxes the element: `Array<Int>` is `[Ljava/lang/Integer;`, `Array<Boolean>` is `[Ljava/lang/Boolean;`, `Array<UInt>` is
  `[Lkotlin/UInt;` (`expected/shapes.txt`). The table gives `[I`, `[Z`, `[I`, the type guard sees a mismatch at position 0 and the
  member gets no fact (`expected/facts.txt`: `kn2 arrInt(…): NO FACT (types at 0: kotlin/Array<kotlin/Int>->[I vs
  [Ljava/lang/Integer;)`), so `b: IntArray?` loses its flag; and "one mismatch means the member was not compiled in KN1's order" is
  false on them. Right by the table: `Array<IntArray>` `[[I`, `Array<Array<IntArray>>` `[[[I`, `Array<Rec>` `[Lreview2/Rec;`, and, by
  the class rule and not the value-class sentence, `Array<Box>` `[Lreview2/Box;` and `Array<PBox>` `[Lreview2/PBox;` (F3).
- The fix is the table's: inside `Array<>`, a scalar or an unsigned T is boxed, so unmapped, as a nullable `kotlin/Int` is; an array
  type or a class outside `kotlin` maps as written.

**F3. KN2's value-class sentence is false where kotlinc boxes the value class, and the flag the class rule then places is right**
(wording with a member; `review2.Kn12Kt.pboxN`, `rboxN`, `arrPBox`, `arrBox`).
- "A value class is a class the table maps, and its JVM type is its underlying one, so a member with a position of a value-class type
  gets no fact (N8)". kotlinc boxes a value class where its underlying type cannot carry the value: a nullable value class over a
  primitive (`PBox?` over `Int` is `Lreview2/PBox;`), over a nullable type (`RBox?` over `Rec?` is `Lreview2/RBox;`), and as an array
  element or a type argument. The class rule maps `review2/PBox` to `Lreview2/PBox;`, the guard matches, and the fact applies:
  `kn2 pboxN-…(Lreview2/PBox;[I)I: ok flags=[p:nullable, b:nullable]`. The flag is right: the JVM value is a boxed `PBox` or `null`, the
  IR's type is the class `review2/PBox` (a final class with a final scalar field: a value class of the checker), and the model is an
  `Option` of it. Where the underlying type carries the value the member is unboxed and the table mismatches, as the sentence says:
  `pbox(p: PBox)` is `I`, `rbox(p: RBox)` is `Lreview2/Rec;`, `nboxParam(b: NBox?)` over a non-null `IntArray` is `[I`, `boxParam`
  and a receiver `Box` are `[I`: no fact, N8's coverage.
- The text should say which: the table's class rule applies to a value class where kotlinc boxes it, and the member is refused where
  it does not. N8's list should name the unboxed cases only. One more P1: `rbox(p: RBox)` with `RBox(val r: Rec?)` delivers `null` as
  `Lreview2/Rec;` with no entry check, round 1's `boxParam` shape with a class; the guard's mismatch refuses the fact, so the right
  direction here comes from the type guard, not from KN3's sentence, and the text could say so.

**F4. KN1's setter list: `setterParameter` is absent for a default setter, so the arity guard refuses every default setter**
(coverage; `review2.F.setV`, `Props.setDv`, `setTop`, `MF__Mf1Kt.setMfTop`, `Ob.setSp`, `Acc.stash`).
- "its setter: the same, then `setterParameter`". The pinned library's `KmProperty.getSetterParameter()` is `null` for a setter that
  the source does not write and a `KmValueParameter` for an explicit `set(v)` (`expected/facts.txt`: `setV([I)V … values=[<no
  setterParameter>:kotlin/IntArray?]`, `kn2 setV([I)V: NO FACT (arity: desc 1 vs fact 0)`; `setDs(v)`: `ok flags=[v:nullable]`). Round
  1's `<set-?>` in the same column was the tool's fallback, not the library's value. The setter's value is then the property's
  `returnType`.
- The fix: the setter's value is `setterParameter` when present, else `returnType`. What it costs is small (a setter of an array
  property is `ALIAS_STORE` anyway; one of a value-class property is a copy, and a `null` argument from Kotlin would be `NULL_ELEMENTS`
  without the flag), and KN1's reflection test does not catch it: the getter's type is in the table. A claim false on a member.

### The census of (g), checked against the record

`tools/census2.py .` over this branch's goldens: the same 124 rows as `docs/notes/m6-t1a-r1/census.txt`, byte for byte; **99** by the
architect's criterion (a `nullcmp` or a `check.nonnull` on every line of a `NULL_ELEMENTS` reason), in the 12 files and 7 sets the text
names. A sharper criterion, nearer "whose only reasons were tests of a maybe-null": `NULL_ELEMENTS` its only code, a test on every such
line, and no `store elem := const null` and no `return null` on it: **93**, in the same 12 files and 6 sets (`review/M4`'s
`Rejects.retLoopNull` carries `AMBIGUOUS_PATH` too; `NullTable.aastoreNull` and five others have the test beside a null row store).
And **23 callers** whose every reason is an `UNKNOWN_EXTERNAL` naming one of the 93 (`OwnCalleeAfterNpe` 4 Java and 2 Kotlin,
`OwnCalleeRejected` 2 and 1, `review/M3-T3a/Closure` 6, `DeadCall` 4, `review/M3-T3b/Callees` 2, `OverloadScalar` 2): the sentence
"and so are its callers" has its number for M6-T1e's test-writer step. The record's usual callee and its caller are among them under
javac and ECJ (`JGroups.usual`, `caller`: `expected/verdicts.txt`). `own-off-null-elements-maybe-null-use` is in `mutation/catalog.toml`.
Both counts are candidates: the text lists the parts by its rules.

### What was tried that did not break it

- **P1. Loops and their heads** (`probes/Groups.kt`, `JGroups.java`; JVM values in `jvm2.txt`). `prevTestFirst` (the test before the
  allocation in the body): at the head `y` is `Null ⊔ Ref((A(s)))`, an `M((A(s)))`; the test refines it; `y[0]` reads the root's
  latest object, the previous iteration's, since `s` has not run yet this iteration; taken and right (3). `condAlloc` (the allocation
  in one arm, the test after the join): the arm that allocates stales the old `y` by (c) and rebinds it fresh, the other keeps the
  `M`; the join is an unstale `M((A(s)))`; on an iteration without the allocation the latest run of `s` is the object `y` holds;
  taken and right (4). `twoLocals` (`y = t; z = t` at the body's end, one group; split at the head's join): `z`'s test refines `z`'s
  group only, `y`'s own `check.nonnull` refines `y`, (c) stales both at `s`; taken (3). `staleAssign` (the allocation, then `if (c) y =
  t`, then the test): (c) stales `y` at `s`, the join after the `if` keeps stale, the test is `AMBIGUOUS_PATH`: refused, as (f) says
  for `prev`. The same bodies under javac and ECJ.
- **P2. Copies.** `copyTestParam` (`val b = if (c) a else null; if (b != null) return sum(a!!)`): `b` is in no group with `a` after
  the join, `b`'s test refines `{b}` to `Ref((P(0)))`, and (b)'s clause "and so is every local of the group that holds `p`, when
  another group holds it" refines `a`: the clause is reachable, it is what takes the method, and it is sound (`b` non-null means the
  argument's object exists, so `a` holds it). `aliasK` as (f) says: `x` and `y` in no group, `y!!` refines `y` by its own check where
  the JVM and the model both throw. `reassign` (`p := a; b := p; p := null`): `p` leaves the group, `b`'s test refines `{a, b}`.
- **P3. The boundary.** `passToWriter` (an `M((P(0)))` argument for a `nullable` parameter that the callee writes): `W(writer)`'s shape
  `(0, [*])` covers no bare path, the write-back is E2's non-null case; taken (7 and -1 on the JVM). `condMove` and `condMoveThenRead`:
  the move-or-null row, then a re-read that joins the group holding `q` and takes `M(q)`. `twiceAcrossCall`: a re-read across a
  callee that reads only keeps the slot. The multi-file facade `MF` (kind 4, no facts): its `mfTwo([I)[I` returns the part's
  `nullable` result from a method whose `ret` is not `nullable`: an `M` at a `return`, `NULL_ELEMENTS`, as the stripped `outer`.
- **P4. (c) against the record.** A binding rooted at `A(s)` that (c) stales is one the head's join made unusable (joined with the
  pre-loop state) or one that V-USE-2 forbids a load of (a local assigned only in the loop, joined with unassigned); and the groups
  never change a `Ref` binding (a heap read of a non-`nullable` field gives the group's binding, which is today's `Ref(q)`), so
  today's accepted methods keep their verdicts and resolutions. R11 holds as far as the text goes.
- **P5. `alenIdx`** (`if (a != null) { val t = m[a.size and 1]; t[0] = 1; return t[0] }`): the refined `a` is `Ref((P(0)))` in the arm,
  section 4's `alen` rule admits the path, and the emitter reads `alen(a)` from the snapshot at the use, non-null there; after the
  join `a` is `M` again and `t` is unassigned on the other path. Accepted today with no flag, taken under KN4.
- **P6. E1 to E3 against `docs/naming.md`.** E1 is today's `let «#P0» := a` (a reference parameter is an `Option` already). E2 is a
  new statement form: a test of the snapshot before the path is read, at a `return`, an argument and a store of an `M`; on the null
  execution the path must not be read (`M(p)` says nothing about `p`'s content when the local is `null`: `b = if (c) a else null`).
  E3's placeholder is `let «#A<n>» := (none : …)` with the type written, as `const null` writes it, before the loop or join function
  that takes the root; the parameter lists of "Control flow (M2)" already carry live roots. No Lean type changes.
- **P7. KN1's lists.** The measured order puts each flag at its value's position: `ctx` `[recv:nullable]`, `ctxN` `[ctx c:nullable]`,
  `ug` `[ctx c:unsigned]`. Context parameters on a primary constructor are refused by kotlinc 2.4.20 ("unsupported"), so the
  constructor's list (`valueParameters`) is complete. Kind 5 parts carry facts that match their own members; kind 4 has none.
  `@JvmStatic` in an `object` is the static method itself, with its fact. An `internal` member is matched under `intMember$fixture`. A
  local function (`outerF$loc`, the captured value first) has no fact. `@get:JvmName`/`@set:JvmName` are matched by the recorded
  signature. The anonymous object `Captures$mk$1` (kind 1) has a fact for `get` and none for its constructor. An enum's constructor is
  refused by arity.
- **P8. Unmapped positions refuse nothing:** `Int?` (`Ljava/lang/Integer;`), `Unit` as a parameter, a type parameter bounded by
  `IntArray?` or `Rec?` (`genBound`, `HolderA`, `HolderV`), `UIntArray?`, a function type: no flag at that position, the other flags
  stand. `Unit?` as a return is `Lkotlin/Unit;` against the table's `V`: no fact, harmless.
- **P9. The direction (KN3).** No probe gave a flag that removes a refusal without a reader on the slot's other side that takes
  `null`; every forgery of round 1 reads the same under the new tool.

### Notes for the text (no verdict changes)

- **R2-N1.** "`kotlin/Boolean`, …, `Long` to `Z B S C I J`, not marked nullable" reads two ways; say that a nullable `kotlin/Int` is
  unmapped (boxed `Ljava/lang/Integer;`).
- **R2-N2.** A position whose type is a type parameter bounded by a nullable type (`fun <T : IntArray?> f(x: T)`, `HolderV<T :
  Rec?>`'s field `Lreview2/Rec;`) can hold `null` and gets no flag: sound under `nonnull(p)` part 2 and `NULLABLE_FIELD`, as for Java;
  name it in N8, and M6-T1d's harness must not feed `null` there.
- **R2-N3.** `UIntArray`, `UByteArray`, `UShortArray`, `ULongArray` are not in the table: a nullable `UIntArray?` (`[I`) gets no flag;
  task 2 (KU4) may want them.
- **R2-N4.** Multi-file facades (kind 4): delegating members without flags; `mfTwo` and `getMfTop` are refused: N8.
- **R2-N5.** Static fields get facts (`Ob.sp`, `top`, `mfTop`): KN5 should say whether a flag may be true on one (L38 refuses mutable
  statics anyway).
- **R2-N6.** A slot-held group that loses its last local: "taking that group's binding when it has a local" drops the refinement; the
  "one binding per group" implementation keeps it. Either is sound; the text should say which.
- **R2-N7.** The copy of an `M` into a slot of a value class ("the copy, or `null`") is not in E2's list beside the move; add it.
- **R2-N8.** `getSp$annotations()V`, a synthetic method with a fact and no code: harmless; the text's N3 covers it.
- **R2-N9.** `rbox(p: RBox)` with a nullable underlying type: round 1's P1 with a class; the type guard, not KN3's sentence, gives
  the right direction (F3).
