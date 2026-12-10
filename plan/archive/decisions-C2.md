# Decisions archive: C2

Moved from `docs/decisions.md` at C2-S1 (2026-12-09; decision "C2-S1", item 5): the decisions of C2 that no live rule names, by decision "M7-S1", item 7's rule. The text is unchanged and in its order. Find one with `grep -n '^## <name>' plan/archive/decisions-C2.md`.

## C2-T2e — step 2's patch check and its six pinned lines: C2-T2c's acceptance and C2-T2d's `--check-patches` line judge `mutate --check-patches --with-waiting` by `review/M3-T18`'s judge against the set's reviewed pins, as C1's step 1 judged the same command, never by its exit alone; the judge reads the 19 `tvcheck` lines under the default `--targets all`; none of the six closes in C2 (one is decided not catchable, five wait for fixtures that C2's plan left as open gaps), and step 2's record lists each as an open gap with its owner; no rule changes, nothing waits for the person (2026-11-17, architect)

**The facts** (read on `6cbfa7fba`, `Merge C2-T1g`, and on branch `C2-T2c`).
- C2-T2c's builder (its line in `STATUS.md` and `docs/notes/c2-t2c.md`, "Item 2", both on branch `C2-T2c`) ran `bin/achates mutate --targets all --check-patches --with-waiting`. It prints no stale and no uncompilable patch. Of the 116 `java-patch` entries, 110 print `applies, compiles, changed <n>` with n > 0, and the 19 `tvcheck` entries print `applies, builds`. The command exits 1 on six lines, and each is the line that `tests/fixtures/review/M3-T18/expected/check-patches.tsv` pins:
  - `lift-cf2-name-only`: the dump stops at the class-path index's `CF2: duplicate method` (pinned at M12-S4);
  - `kotlin-fact-wrong-overload` and `kotlin-arity-guard-dropped`: `not applicable`, `changed 0 (no fixture part is changed)` (pinned at M12-S4; M6-F6);
  - `lift-kd2-marker-ctor-body-unchecked`, `lift-kd3-marker-slot-read-allowed` and `lift-ks1-final-check-dropped`: `not applicable` (pinned at M6-F6b's reviewer step).
- `plan/C2-tasks.md` asks that command for exit 0 in C2-T2c's acceptance. In C2-T2d, a `--check-patches` line that fails stops the lines. Yet C2-T2c's item 3 already keeps the pins ("the `not applicable` pins of the six entries of M6-F6 and M6-F6b"). Five of those six are still pinned; the sixth, `kotlin-unsigned-classifier-as-signed`, has changed 15 parts since M12-S4. So the plan's two exit-0 readings contradict its own item 3. That is C2-plan's error, and the architect's to repair.
- C1 judged the same command by the same pins. `review/M3-T18 --deep`, deep 1, in C1's deep run (`docs/runs/C1-deep-3.log`, from line 16985): `checkpatches: 103 of 103 entries printed, 22 fail the check (21 not applicable, 1 other), exit 1; 0 failure(s)`.
- The set's judge (`tests/fixtures/review/M3-T18/tools/checkpatches.py`, its head) is stricter than an exit. It fails on any of these:
  - an entry not printed;
  - an unpinned line not in its ok form;
  - a pinned line in any other form, including a pinned `not applicable` entry that now changes a part ("re-pin it");
  - for the dump stop, the kept mutant's dump run again not stopping at the index on a class that has the name on two methods;
  - standard error other than one snapshot line;
  - an exit that is not the one the lines give.

  Only three pin kinds exist: `not applicable`, a harness error at a part, and a dump stop whose cause the judge reads. So a stale or uncompilable patch can never be pinned.
- The judge reads `java-patch` ids only. So `review/M3-T18 --deep` has been red since C2-F1's entries: 19 failures, `a line that is no entry's` (C2-T2c's note, its last section; "Failures under triage", the set's entry, (c)). C2-T2c's builder named two repairs, and left the choice to the set's reviewer, in C2-T2c's step 3:
  - the judge reads the `tvcheck` lines;
  - `run.sh` passes `--targets` the eight Java components.
- `lift-cf2-name-only`: decision "M5-F3b-f2, round 2" (`plan/archive/decisions-M0-M7.md`), items 1 and 3:
  - it is kept as it is, not re-aimed: the plant only refuses more, so no fixture can make it give a wrong output, and since M6 the class-path index stops the dump before any fixture's part (the pin's comment, M12-S4);
  - it is not removed or rewritten: "Changing the catalog so that the rate rises is a comparison loosened to pass";
  - it is a harness error in the denominator that counts against both targets, listed apart as "the tool failed under the plant";
  - any change to what the rate counts is the person's.

  C1's record lists it in that place (`plan/archive/C1-tasks.md`, "the F3 line under 'the tool failed under the plant'"). Decision "M6-T1e-B1M", item 6, keeps it as the standing entry that the pin records.
- The five `not applicable` entries are the test writer's gap, not a failure (decision "M3-mutkinds", item 4). Their fixtures are M6-F4's part 2, and their entries under "Failures under triage" (M6-F6, M6-F6b) hand them to the test writer. C2-plan placed them in C2-T2d's record (decision "C2-plan", item 12; "Deferred", row 9, "kept with their hand-offs"), not in a C2 task.

**Decided.**
1. **How the six lines are judged.** By `review/M3-T18`'s judge against the set's pins, not by the exit alone and not by a list written in the plan.
   - (a) **C2-T2c's acceptance.** The first line becomes this: every line of `bin/achates mutate --targets all --check-patches --with-waiting` is in its ok form, except the lines `expected/check-patches.tsv` pins, and each of those is exactly as pinned. The exit must be the one the lines give. This is met by `bash tests/fixtures/review/M3-T18/run.sh --deep .` exit 0 on the branch's final head, in the reviewer's step 3: its deep 1 is this command (the default `--targets all`, with `--keep` and an empty store of its own), judged by `tools/checkpatches.py`. The builder's own run of the command (done, the note's "Item 2") is a first reading, not the acceptance. *Reason:* it is the reading C1's step 1 gave the same command. It is the plan's own item 3 (the pins kept), stated once, in the set: `review/M3-T18` holds the pins and their records, so the plan copies neither.
   - (b) **C2-T2d's fourth line** becomes `bash tests/fixtures/review/M3-T18/run.sh --deep .`, under the same stop rule: a failed line stops the lines. *Reasons:*
     - Its deep 1 is the planned command, plus `--keep`, which the judge needs to run the dump stop again.
     - The pins must be read by the one program that reads them. A plan line that compared output to a list would be a second statement of the rule.
     - The run also takes the set's gate part, and deep 2 and 3 (the plants' dumps against their bugs, the attribution of the two own mutants). Each is one more check of the same patches and the same catalog. Nothing in the planned line is dropped.
   - (c) **The judge reads the `tvcheck` lines, and the set's launch keeps the default `--targets all`.** Of the two repairs named in the facts, only the first meets (a) and (b). The second would leave the 19 lines of the validation check's entries judged by no set: a narrowing. *The person's scope:* "Try to keep the planned scope and not narrowing" (2026-10-31 about 00:15 -0700). The reviewer writes the reading in C2-T2c's step 3. No `tvcheck` line is pinned, so each must print its ok form.
   - (d) **A pin added after this decision.** It counts for (a) and (b) only with a decision of its own: a new pin is a new open gap, and the architect places it, as this decision places the six. A pin that goes out (its entry now changes a part) needs nothing: the judge fails until the reviewer removes it.
   - (e) **Why this loosens nothing** (PLAN §11.6; `plan/C2-tasks.md`, "Nothing is loosened"):
     - each of the six has a reviewed pin and a record (the pins file's comments);
     - a seventh line that is not ok fails;
     - a pinned line in another form fails;
     - the exit is checked;
     - stale or uncompilable can never be pinned, so C2-T2c's item 2 holds by construction.

     No line is accepted without a pin, and no check is weaker than the exit it replaces. No rule of a result, verdict, comparison, target, budget or limit changes, so there is no entry under "Needs a human".
2. **None of the six closes in C2.**
   - (a) **`lift-cf2-name-only`.** No role can close it within C2's rules:
     - decision "M5-F3b-f2, round 2", item 3, forbids re-aiming the entry and rewriting it, and calls a catalog change that raises the rate a comparison loosened;
     - the builder's second option, a patch redefined in the reader of the translated classes alone, is such a change;
     - what the rate counts is the person's.

     I recommend no change. The entry plants a real bug of the format checks, and dropping it from the count would trade coverage for a cleaner number. It stays and counts against both targets, as at C1.
   - (b) **The five `not applicable` entries.** Not in C2. *Reasons:*
     1. C2-plan placed them as open gaps in C2-T2d's record (item 12; row 9), and the person's scope keeps the planned scope.
     2. No task can close them with confidence. The test writer reads neither the patches nor the product code (`plan/C2-tasks.md`, "Test-writer entries"), so whether a new fixture's dump changes under each plant is known only after the fixture is built. M6-F6b's builder saw each `lift` plant at work on review probes outside the fixtures (`docs/notes/m6-f6b-builder.md`). For `kotlin-fact-wrong-overload`, N7 of `docs/reviews/M6-F6.md` finds that the members its `caught_by` names keep the text's verdict under the plant.
     3. Fixtures before C2-T1d change step 1's inputs: parts, goldens and coverage. They also change the pins of `review/M3-T18` (and of any set that pins the same entries), which puts reviewer steps before step 1.
     4. Closing them would not give the command exit 0, because `lift-cf2-name-only` stays.
     5. C1's exit criterion allows an open gap with an owner. Each of the five counts against "every entry caught at deep" and sits in the quick tier's denominator.

     They go to "Deferred", row 10 (`plan/C2-tasks.md`):
     - deferred to M10-plan, the plan after C2's hand-off;
     - owners: the test writer (a fixture per entry, from its `bug` and `caught_by`, M6-F4's part 2), then the set's reviewer (a pin comes out when its entry changes a part);
     - it opens earlier if the person asks. Before C2-T1d starts, that is a test-writer task `C2-F2` and the reviewer's pin step. After, it is a measured-tree repair: step 1's affected deep and step 2's lines for `lift` and `kotlin` run again.
3. **What step 2's record says of the six** (C2-T2d's session, `docs/runs/C2.md`, "C2-T2d"):
   - (a) **The `--check-patches` line:** the set's exit, the judge's summary line as printed, and each of the six ids with its pin and the pin's record (the pins file's comment that adds it).
   - (b) **The tiers, per component:** each of the six is in the denominator and not caught at either tier, an open gap with its owner, counted against both targets.
     - The three `lift` and two `kotlin` `not applicable` entries: owner the test writer ("Deferred", row 10).
     - `lift-cf2-name-only`: listed apart as "the tool failed under the plant" with its line and changed parts (decision "M5-F3b-f2, round 2", item 1). Owner of the gap: the architect at the hand-off. What the rate counts is the person's (item 3).
   - (c) **`verified/`'s deep-run record for `lift` and `kotlin`:** by decision "C2-plan", item 7 (b) and (c). Where these entries keep a component from meeting it, the rows that hold it name them.
   - (d) **The release notes:** C2-T6's (c) and (d) already carry "every open gap and its owner"; they read these from C2-T2d's record, so C2-T6 is unchanged.
4. **Where this is read.**
   - `plan/C2-tasks.md`: C2-T2c's item 3 and acceptance, C2-T2d's lines and session, and "Deferred", row 10.
   - The builder's entry under "Needs a human" on branch `C2-T2c` ("`bin/achates mutate --targets all --check-patches --with-waiting` exits 1 on `main` ...") is answered here. C2-T2c's next session merges `main` first, which brings this decision and the plan, and marks that entry answered by this decision. This branch does not edit C2-T2c's lines.
   - Not measured here, for the reviewer's step 3: does `--keep` keep each `tvcheck` mutant's root, each of which starts from a copy of the control's built Lean library (`docs/notes/c2-t2b.md`)? If so, the set's temporary directory holds 19 of them. The size is unmeasured, and the step 3 run is its first reading. If the space does not hold, the repair is the set's reviewer's, under (c)'s constraint.
5. **Runs here.** No product command, no timed run (docs only). The hook's `make t0` on the claim's commit: `total ok`, wall 38.4 s (1-minute load 12.1).

## C2-T1i — step 1's red at the validation check: the check's id rule gives, to the rows it does not skip as `REJECTED` (its stated reason, that every `ok` and `uncovered` line names an id exactly as the manifest holds it, reaches no `REJECTED` row, and "A `REJECTED` method promises nothing"); the repair is trusted (`readMethods`, the check's self-test, `docs/naming.md`'s sentence), C2-T1k by builder-trusted with the reviewer's full review; M12's 1,547 packages never held the four (an affected run selects only fixtures with an accepted part), and nothing changed between; C2-T1j is the operator's discovery run; the whole step 1 again as C2-T1l once every repair merges, and steps 2 to 6 on its tree; no rule of the promise package and no part of the trusted base changes, nothing waits for the person (2026-11-18, architect)

**The facts** (read on `173e1cf1b`, `Merge C2-T1d`; no tier run).
- **The red** (`docs/runs/C2.md`, "C2-T1d", "The red, classified"; its entry under "Failures under triage"). `translation validation of fixture packages` FAILED at 4 of 2,193 packages, phase `validation check`, each `refused<TAB><package><TAB>input.schema<TAB><id>`: `assembler/java/spec/UnsupNelDetail`, `assembler/java/spec/UnsupNelDetailLifter`, `kotlinc/kotlin/spec/UnsupNelDetail`, `kotlinc/kotlin/spec/UnsupNelDetailLifter`. Each manifest lists two methods, both `REJECTED`, and no other: one whose id holds U+0085 (`spec.NelCallee#g<U+0085>([I)[I` and its three twins), and its caller, whose `UNKNOWN_EXTERNAL` detail spells that id with U+FFFD (V-RSN-1). The rows after `tv` did not run.
- **The two rules.**
  - The check: `readMethods` (`lean/AchatesProof/TvCheck/Input.lean`, 94 to 125) tests each row's id with `lineControl` (U+0000 to U+001F, U+007F to U+009F, U+2028, U+2029) at line 103. That is before it reads the status (106) and skips a `REJECTED` row (107). `docs/naming.md` lines 1341 to 1343 state it: "Manifest method ids with those characters refuse at `input.schema`; accepted ids retain their original spelling and full length." `InputTests.lean` 102 to 109 pins it, with a row that has no status.
  - The fixtures: a method's name may hold U+0080 to U+009F (`docs/ir-spec.md` 2.2, line 83, forbids U+0000 to U+0020 and U+007F). The four are the fixtures of the M5-T2a review's N8 (M6-F5, goldens of M6-T1c, `42052ceb3`), and their manifests hold the method's own id.
- **The id rule's reason, as its design gives it.** Decision "M12-T9" (`plan/archive/decisions-M12.md` line 168) and `docs/notes/m12-t9.md` line 536, "Method ids": "A line's method field is a manifest id, never a shown text. … So every `ok⇥<id>` and `uncovered⇥<id>` line names an id exactly as the manifest holds it. A method whose id holds such a character is a coverage loss, never a changed id."
  - The check writes those lines only for ids of the array that `readMethods` returns (`Check.lean` 292 and 293: `validated` and `skipped` hold `m.id` of `methods`). A `REJECTED` row never enters that array (line 107's `continue`).
  - A `REJECTED` row's id is read once more, by the duplicate test (line 104). Its refusal goes through `refuse`, which writes `?` for each such character in the method field (`Input.lean` 25).
- **The promise.** "A `REJECTED` method promises nothing" (`docs/promise/assumptions.md` line 324; `soundness.md` lines 49 and 169). The check's row in section 6.1 (`soundness.md` line 230) is "for a method of the first case", a method whose theorem it validates. No file of `docs/promise/` names the id rule, `input.schema` or control characters in ids (grep).
- **The open question: were the four among M12's 1,547? No, and nothing changed between.**
  - M12's three records of the step (`docs/runs/M12.md` lines 66, 80 and 95) are affected deeps (`AFFECTED=1`, line 61). M12-S7's are affected too: `docs/notes/m12-s7.md` line 414 says "The selected TV set has 1547 packages (`bin/achates affected … --list tv-units`) … An interim count of 2192 included built packages outside this selection".
  - Under `--affected-since`, `scripts/tv-build.sh` keeps only the units that `achates affected --list tv-units` prints (`selected_units`, lines 112 to 122). Those are `DiffUnits`' fixture units, all of them when the validation changed (`AffectedCommand.java` line 138). `DiffUnits` makes no unit of a fixture with no accepted part (`DiffUnits.java` 239 to 250, `if (ids.isEmpty()) return null`; the same at `987fd9586`). Each of the four fixtures has one part, `verdict: REJECT`.
  - C2-T1d's run is the first whole one: with no `--affected-since`, the step takes `all_units` (lines 101 to 110), every `expected/ir` golden with a built directory: 2,193.
  - Between `987fd9586` (M12-S2's run) and `73716d373` (C2-T1d's head), none of the following moved. The four manifests: last changed at `42052ceb3`, 2026-10-22. `Input.lean`: last changed at `73c683c12`, an ancestor of `987fd9586`. The selection in `tv-build.sh` and the `tv-units` line of `AffectedCommand`: the diff touches only the statement listing's arguments and an error text.
  - So since `73c683c12` any whole run would have been red here; C2-T1d's was the first to look. It measured 646 packages more than M12's selections (2,193 against 1,547; 12,623 accepted methods against 12,351), and every package but these four passed.

**Decided.**
1. **Which rule gives: the check's id rule, narrowed to the rows that the check does not skip as `REJECTED`.** The repair: `readMethods` tests a row's id with `lineControl` right after it skips a `REJECTED` row and before `manifest.status`. So the test covers every row the check reads as a method: `ACCEPTED`, and any other status, which is refused either way. A `REJECTED` row's id is still read by the duplicate test, and by nothing else. *Reasons:*
   - (a) **The rule's own reason is kept whole, by construction.** Every id that can enter an `ok` or `uncovered` line is tested before it enters. The test sits where `readMethods` admits a row, which is the only place that builds the array those lines come from. It is not a list of cases. Nothing else changes: `refuse`, `shown`, `lineControl`, the duplicate test, the line forms, the statement built.
   - (b) **The promise gives the reason a `REJECTED` row needs no test.** A `REJECTED` method promises nothing, and the check's row in 6.1 is about the methods that it validates. The four packages have nothing to validate. After the repair the check treats each of them as it treats the 434 other packages with 0 accepted methods (C2-T1d's summary), and C2-T1k's acceptance measures that.
   - (c) **It is not a weaker check, and nothing is loosened** (PLAN §11.6). For every package, these are the same: the methods it validates, the statements it builds, the kernel's re-check, the axioms it admits and the lines it writes. It still refuses every package that holds such an id in a row it does not skip. The only packages it now admits are those whose only such ids are in `REJECTED` rows, which carry no claim. No refusal is counted as expected. No comparison, count or rule of the step's result changes.
   - (d) **Not triage's second form**, in which `tv-build` expects the four refusals. That would be a list of cases inside the step's count, and the promise gives no reason to refuse a package in which nothing the check validates is wrong. A refusal of the same rule at an accepted id of a later fixture would then be told apart only by its id. The brief excludes it.
   - (e) **Not the third**, in which the manifest writer spells such an id with U+FFFD. The id would no longer be the method's name and descriptor: two methods that differ in one such character would share an id, and an honest class file would get `manifest.duplicate`. It changes a trusted writer (`frontend/emit`), four manifest goldens, the manifest that `docs/ownership.md` fixes, and what a user reads, all to make a check pass. V-RSN-1 writes U+FFFD in a `detail` because a detail is text; an id is an identity.
   - (f) **Neither the promise package nor the trusted base changes.** `soundness.md` section 6 names the validation check by its path (6.1) and states what it is trusted for, and both stay. The change is trusted code inside that part. Builder-trusted builds it, the reviewer reviews it in full, and it merges by `ops/finish -r` (`plan/C2-tasks.md`, "Trusted paths"). Nothing goes under "Needs a human".
   - (g) **What stands of M12-T9's text.** The "Method ids" clause of decision "M12-T9" (`plan/archive/decisions-M12.md` line 168) and the note's item (`docs/notes/m12-t9.md` line 536) say that an id `shown` would change refuses the manifest. From C2-T1k on, the rule is `docs/naming.md`'s sentence in item 2 (c), which narrows that clause to the rows the check does not skip as `REJECTED`. These stand: `shown` and where it applies, `refuse`'s method field, "never a changed id", and "a coverage loss" for an accepted method whose id holds such a character. The two records are not edited.
2. **Every place that follows, all in C2-T1k** (`[trusted]`, builder-trusted, then the reviewer).
   - (a) **`lean/AchatesProof/TvCheck/Input.lean`, `readMethods`:** line 103's test moves to directly after line 107 (`if status == "REJECTED" then continue`), before line 108's `manifest.status`. Nothing else in the file changes.
   - (b) **The check's self-test**, `lean/AchatesProof/TvCheck/InputTests.lean`, which `scripts/tv-check.sh --self-test` builds and runs:
     - The case at 102 to 109 keeps its throw and its expected line. Its row gains `"status": "ACCEPTED"`, because the reordered reader would otherwise refuse the missing field first.
     - Beside it, in the same test: a `REJECTED` row whose id holds a character of each of the three ranges is read without a refusal and yields no method.
     - Two `REJECTED` rows with one such id refuse at `manifest.duplicate`, with `?` in the method field.
     - A row with a status that is neither `ACCEPTED` nor `REJECTED` and such an id refuses at `input.schema`.
   - (c) **`docs/naming.md`**, "Kernel replay in the validation check (M12-T9)", lines 1341 to 1343. The sentence "Manifest method ids with those characters refuse at `input.schema`; accepted ids retain their original spelling and full length." becomes, verbatim: "A manifest method id with those characters refuses at `input.schema` unless its row's status is `REJECTED`; the check reads a `REJECTED` row's id only to refuse a duplicate, and a refusal's method field shows each of those characters as `?`. Accepted ids retain their original spelling and full length."
   - (d) **Review sets.** None plants such an id. A grep of `tests/fixtures/review` for `lineControl` and `input.schema` finds one row, `review/M12-T7b`'s `record`: a forbidden word, wanted accepted, unchanged.
     - The sets that run the check are found by `grep -lE 'tv-check|tv-build|TvCheck' tests/fixtures/review/*/run.sh tests/fixtures/review/*/tools/*`. On `173e1cf1b` there are ten: `C2-T2c`, `M12-T6a`, `M12-T7b`, `M12-T7c`, `M12-T7d`, `M12-T7e`, `M12-T7g`, `M12-T7h`, `M12-T9` and `M3-T18`.
     - By the plan's impact rule, they run on C2-T1k's head (the grep again there). A set made red is its reviewer's.
   - (e) **Goldens and fixtures: none.** The four fixtures and their IR, manifest and evidence goldens stay as they are. No `tests/fixtures/expected/**` path moves.
   - (f) **Mutation.**
     - `mutation/patches/tvcheck/tvcheck-digest-not-compared.patch` is the one patch of `Input.lean`. Its hunk is in `checkDigest` (133 to 140), and the move leaves its context. `--check-patches` shows it.
     - No catalog entry names the id rule (C2-F1's rule list did not), and none is added. The change keeps the rule for every id a line can name, and item (b)'s first case is its guard.
   - (g) **`verified/trusted.toml`.** The trees of `lean/AchatesProof` and `TvCheck` move. C2-T1l's triage rewrites the file at its head, and the operator makes `c2-trusted` there, not at C2-T1d's head (`git tag -l` shows no `c2-trusted` yet).
   - (h) **If a later phase of the check refuses one of the four after the move**, C2-T1k stops and records it for the architect, because this decision covers the manifest's id rule only. A later refusal is not expected: the IR writer writes U+0085 raw in a Lean string (`IrLeanWriter.string`), as it did for the package that `tv-build` built for each of the four, and each of those built.
3. **The tasks** (`plan/C2-tasks.md`, each entry with its acceptance). The next free letters are taken in order: C2-T1i is this decision, and C2-T1j is the operator's run.
   - (a) **C2-T1j** · `[untrusted]` · the operator's detached discovery run of the rows that C2-T1d's stop left unrun, on `main` before C2-T1k, then triage. Its record is discovery and is not step 1's.
     - A red it finds is classified and routed. A repair it routes is a task of the next free letter, and that task merges before C2-T1l.
     - It rewrites neither `verified/` nor `docs/runs/C2-words-generated.txt`; both are C2-T1l's.
   - (b) **C2-T1k** · `[trusted]` · builder-trusted, then the reviewer · item 2. Acceptance:
     - `bash scripts/tv-check.sh --self-test` exit 0.
     - After `bin/achates fixtures build --out build/fixtures`, `bash scripts/tv-build.sh --fixtures '*/spec/UnsupNelDetail*'` exits 0 with the four packages and 0 failures.
     - `bin/achates mutate --targets tvcheck --check-patches --with-waiting` prints each of the 19 `tvcheck` lines in its ok form.
     - The sets of item 2 (d).
     - `make gate` on T.
     - `docs/reviews/C2-T1k.md` approved, and `ops/finish -r C2-T1k`.
   - (c) **C2-T1l** · `[untrusted]` · the operator's detached run, then triage · **the whole step 1 again**: C2-T1d's command, machine and session, on `main` once C2-T1k, C2-T1j's record and every repair C2-T1j routes have merged, with nothing else on the host. *Why whole, not `AFFECTED=1`:*
     1. The measured-tree rule and the brief.
     2. C2-T1d's record has no row after `tv`. Step 1 has no record of the review part, `deepTest`, conformance and the differential at deep, `sem-diff`, the generator at scale (no seed drawn), the near-miss suite, or the generated programs' `tv` and `sem-diff`.
     3. An affected run would not measure this repair. `--affected-since` selects only fixtures with an accepted part, so it would leave the four out again, as it did at M12 (the facts).
     4. C2-T1j measures a tree before C2-T1k.

     A red row of C2-T1l is classified and routed. Its repair is a task of its own, and then the whole step runs again as a further task by C2-T1l's entry.
   - (d) **The measured-tree rule's affected form gains one condition**, for reason (c) 3. A repair after a green step 1 is followed by the whole `make deep`, not the affected form, when it changes `lean/AchatesProof/TvCheck/**`, `scripts/tv-build.sh` or `scripts/tv-check.sh`. A red step 1 is likewise followed by the whole step.
   - (e) **Steps 2 to 6 follow C2-T1l, not C2-T1d.** C2-T2d, C2-T3, C2-T4, C2-T5 and C2-T6 depend on C2-T1l on `main`, for three reasons:
     - C2-T2d's check line reads `verified/trusted.toml`, and `TvCheck` moves.
     - Its store is the one that step 1 leaves.
     - C2-T5 reads `docs/runs/C2-words-generated.txt`, which C2-T1l's triage writes from the generator step.

     C2-T6's step 1 numbers are C2-T1l's, with C2-T1d's red and C2-T1j's record named beside them ("A red row of a tier": the red occurrence is kept).
4. **C2-T1d's outcome** goes into its entry. It is recorded and merged; it was red at `tv` (4 of 2,193 packages), and the rows after `tv` did not run. Its `verified/trusted.toml` is superseded by C2-T1l's, and no tag is made at its head.
5. **Where this is read.**
   - `plan/C2-tasks.md`: "Rules" (the measured tree), "Summary", "Order" (items 5 to 8, with 5a and 5b added and nothing renumbered), C2-T1d's outcome, the entries C2-T1i to C2-T1l, C2-T2d to C2-T6, and "Deferred", rows 5 and 9.
   - `STATUS.md`: the entry under "Failures under triage" that names C2-T1d is marked answered by this decision, and "C2 task list" gains the four ids.
6. **Runs here.** No product command and no timed run (docs only). The hook's `make t0` on the claim's commit: `total ok`, wall 11.6 s.

## C2-T1m — the validation check's capacity restored by construction, not by a limit: every fact the automation computes over a whole document or a whole call cycle is precomputed before the first theorem by the library's commands, each over a bounded part under its own default heartbeats (the form of `achates_tv_helper`), so no declaration's work grows with records it does not name (C2-T1n, builder-trusted, accepted at the generator step's size; the prover regenerates the suite's models; the reviewer restores the sets cut for the capacity); the generated row becomes two rows, `sem-diff` of every package in the tier and the `tv` of every package as the next line of step 1's same run (C2-T1o), so the tier keeps PLAN §10.1's hours and nothing is narrowed or counted otherwise; C2-T1l runs C2-T1j's lines after a red row, so one run gives every row a result; M12-T7e's set (C2-T1p) and a quiet-host run of C2-T1j's generator seed (C2-T1q) before it; no rule of the promise package, the trusted base or the plan's binding rules changes (2026-11-19, architect)

**The facts** (read on `3377c6294`, `Merge C2-T1j`; nothing run or timed).
- **The capacity** (`docs/reviews/M12-S7.md`, O3 and O4). Since M12-T7a the first theorem of a document of more than about 220 methods reaches Lean's default 200,000 heartbeats at `whnf`. At 200 methods every theorem closes; at 230 to 270 only the first fails; at 470 every theorem fails. Classes show the same: `mkHold` closes with 22 value classes and not with 33; one candidate among 68 classes closes and among 90 does not. So does a cycle of thirty mutually calling methods: cycles of 10, 15 and 20 close, and built one at a time 29 of the thirty close. The reviewer cut both sets to fit (M12-T5b's cycle to ten; M12-T5d's steps 8, 9, 10 and 12 to 200 methods, 43 classes, 22 value classes among 35, one candidate among 68). `plan/C2.md`, "Amended at M12-S1", item 7 (c), carried it past C2 as the operator's decision; `STATUS.md`, "Needs a human", holds the operator's entry.
- **Where the cost is, read from the library** (not measured here). The automation reads a document's whole lists once and keeps what it learns in caches keyed by the closed query, `Ir.doc` included (`lean/AchatesProof/Tv/ClosedMetadata.lean`). `DocumentFacts.lean` says "Closed document computations are checked once and referenced by name"; `MethodLookup.lean` and `ClassFacts.lean` say "The document's method index is read once" and the same of the class index. TotalReader's shared table alone took 136,079 of the 200,000 heartbeats on M12-T7a's probe document (`docs/notes/m12-t7a.md`, F2). The first theorem that needs one of these pays for the whole document inside its own count. That matches O4's shape: just above the size only the first theorem fails, far above it every theorem does. The library already has a form that moves such work out of a theorem: `achates_tv_helper` (`Tactic.lean` 305 to 335), "Precompute an eligible marker's relational certificate under this command's own default heartbeat budget", a command the emitter writes before the theorems.
- **The generated packages.** C2-T1c measured the generator step's documents at count 9,999 and chunk 25: the largest holds 1,569 methods, and the longest call cycle is 2. Its six count-50 units (1,502 to 1,561 methods) all reach the limit at `lake build Types Consts Funs Ir Tv` (`docs/notes/c2-t1c.md`). C2-T1j (`docs/runs/C2.md`, "C2-T1j", Red 3) finished 85 of 1,200 units in 6.5 h, every one `fail` there, about 17 minutes a unit; the operator stopped it. The row writes its whole `sem-diff` only after every unit's `tv` (`scripts/generated-tv-sem.sh`, `run`: the workers first, then `achates diff --sem … --generated-units-root`). So C2-T1j recorded no generated package's `sem-diff`.
- **The cost of the scope.** The generator step's run holds 1,726,479 methods (C2-T1j, Red 2). M12-T5a measured a theorem at 1.15 s median and 1.18 s mean over the 4,621 fixture methods of its every-golden selection, entry and kernel included (`docs/notes/m12-t5a.md`, the table after "The default selection also closes"). Its round-4 probes put about 1.0 s of a theorem at body length 0 (`docs/notes/m12-t5a/round4/probe-costs.md`: `body200` 1.99 s, `body300` 2.48 s). At that rate the generated `tv` is about 2.0 million CPU s, about 31 h of 18 cores, before the check's replay. That is arithmetic, not a measurement of this row. The rest of the tier is hours: C2-T1j's other lines took about 4.2 h on 12 busy cores (the sum of their walls), C2-T1d's run up to its red at the fixtures' `tv` 3.4 h, and the generator 11 h in C2-T1j (5.7 h on four quiet cores in C1-S6).
- **The rules it meets.** PLAN §10.1 makes the deep tier "Hours, unattended"; it has no budget and no wall-clock limit (`run_tier deep 0`; `docs/runs/C1.md`, "budget=0 limit=0.0"). `plan/C2.md`, "Amended at M12-S1", item 5: "C2's planning decides from item 4's costs whether step 1 or a step of its own runs them"; decision "C2-plan", item 5, put them in the tier. `plan/C2-tasks.md`, "Rules that bind every task here": "Nothing is loosened" and "A red row of a tier". The promise (`docs/promise/proof-templates.md`, section 1) leaves out, in a model's generated `Tv.lean`, what Lean makes with no range and "a definition that the library's `achates_tv` adds (`_tv_data_<n>`)". It refuses an untagged proposition with a range, except a theorem of type `Sem.tv` in a model's `Tv` module.
- **The operator and the person.** The operator's decision on item 7 (c): the capacity is wanted back. The person to the operator (the brief gives it as 2026-10-31 about 00:15 -0700): "follow high confidence recommendation. Try to keep the planned scope and not narrowing."

**Decided.**
1. **The capacity is restored by construction, by one rule over every document-wide and cycle-wide fact** (C2-T1n, `[trusted]`; builder-trusted, then the prover's regeneration and the reviewer).
   - (a) **The rule.** The automation computes some facts over a whole document: its method index and selection equations, its class index, tag table and class tables, the static facts, the shared decoding tables, and any entry that a `ClosedMetadata` cache keys by the whole `Ir.doc`. It computes others over a whole recursive component of the call graph. Every such fact is computed before the first theorem of `Tv.lean`.
     - The form: library commands that the emitter writes there, as it writes `achates_tv_helper` today. Each command covers a bounded part: at most a fixed number of records (a constant of the code that no document chooses; one record per command meets it), or a combination of a fixed number of parts already named.
     - Each theorem's `achates_tv` reads these facts by name or from the cache, and never walks a whole document or component again.
     - So every declaration's work, under Lean's default count, grows only with the records it names: its part, or its method and what that method reaches. It never grows with the size of the document or the component.
     - The design note states this per command and per theorem, as a property of the code, and the measurement backs it. Another form that meets the rule and the stops of (d) is the builder's choice, stated in the note.
   - (b) **Reasons.**
     - *It removes the cause, not a case.* The capacity's three faces (methods, classes, a cycle) are one cost: whole-document or whole-component work charged to whichever declaration comes first. One rule removes it at every size, not up to 1,569.
     - *It is the library's own form for this cost* (`achates_tv_helper`, M12).
     - *No limit is raised.* Each declaration keeps Lean's default 200,000, counted from its own start, as Lean counts for every command. There is no `maxHeartbeats`, no reset or widening of a count (`withCurrHeartbeats`, `withHeartbeats` around a part, the core's initial count), no new `set_option` or build option, and `maxRecDepth` stays the emitted 16384. The limit is there to stop work that has no bound; a command that does bounded work under the default is not such work, and a theorem that redoes the whole document is.
     - *The trusted base does not change.* The change is in the kernel-checked automation (`lean/AchatesProof/Tv/**`) and in the lines the emitter writes in `Tv.lean`. Neither is trusted for a validated method (`docs/promise/soundness.md`, section 6). The theorem's statement and `Ir.doc` do not move, and the check (`lean/AchatesProof/TvCheck/**`) is not touched.
     - *The promise's text does not change.* The commands add only the kinds that `achates_tv` and `achates_tv_helper` add today: `_tv_data_<n>` definitions, and auxiliary lemmas with no declaration range. `proof-templates.md` section 1, and the scan, listing and audit of `make proofs`, already read these.
   - (c) **Not chosen.**
     - A higher heartbeat count, per declaration or per module: a limit raised (CLAUDE.md; PLAN §11.6).
     - A smaller chunk for the generated packages: a count changed, and the capacity stays where it is.
     - Building one theorem at a time (as the reviewer filed M12-T5b's set): it changes what a build is, and the first theorem still pays for the document.
     - A fix for some sizes only, such as a faster index: a case, not a rule.
   - (d) **Where it stops.** C2-T1n stops and writes the need in `STATUS.md` for the architect if the design needs any of these: a change of `lean/AchatesProof/TvCheck/**`, `lean/AchatesExec/**`, `frontend/ir/**`, the build's configuration or a script of `scripts/`; a declaration of another kind in `Tv.lean` (one with a range, or one that the promise's sentence does not name); or a change of the promise's text. Each is a change of the trusted base or the promise, and goes to the person. If the measurement shows that the cycle's cost (O3) is the method's own and not a whole-component fact, the cycle part stops the same way and the document part goes on.
   - (e) **Paths.**
     - Builder-trusted: `lean/AchatesProof/Tv/**` (the commands, the readers, their tests); `frontend/emit/src/main/java/achates/emit/TvEmitter.java` and its test; `tests/fixtures/expected/lean/**/Tv.lean` (the new lines only; no other golden); `docs/naming.md`, if it describes the `Tv` module's lines; `docs/notes/c2-t1n.md`; `STATUS.md`; `docs/reviews/C2-T1n.md`.
     - The prover regenerates the suite's products under `lean/ProofRegression/Models/**` on the branch, as at M12 (`28b50f28d`).
     - The reviewer restores `tests/fixtures/review/M12-T5b` and `M12-T5d` to the sizes they had before the cut, and repairs any set that the impact rule makes red.
   - (f) **Acceptance at the real size.**
     - *Before the code,* the note's measurement: heartbeats per declaration (`Lean.withHeartbeats`, as M12-T7a measured), at the default count, on the largest fixture document (68 methods); on M12-T5d's documents at 200, 230, 270 and 470 methods and its class shapes; on M12-T5b's cycle of thirty; and on C2-T1c's six units. Each cost is named document-wide, component-wide or the method's own.
     - *The real size:* `bash scripts/gen-step.sh --count 50 --seed 20261116`, then the generated row's `tv` on its six units (1,502 to 1,561 methods, the generator step's size). Every unit is ok, with 0 failures. Each unit's CPU seconds, peak RSS and median seconds a theorem are recorded, with the projection for 1,200 units on cores 0 to 17 (measurements, not caps).
     - *The bound:* the same probes again; the largest count per declaration does not grow with the document's size.
     - *No regression:* `bash scripts/tv-build.sh` (every fixture package) on a head with C2-T1k, with 0 failures, and with accepted, theorem and uncovered counts equal to C2-T1d's record with C2-T1k's four packages. `make proofs` exit 0. `bash scripts/tv-check.sh --self-test`. The module tests of `frontend/emit`. `bin/achates mutate --targets all --check-patches --with-waiting`, judged by `review/M3-T18`'s judge (decision "C2-T2e"), finds nothing newly stale. The sets of the impact rule. `make gate` on T.
     - *The review:* the reviewer's full review, with M12-T5b's cycle of thirty and M12-T5d's four steps at their old sizes, each `run.sh .` and `run.sh --deep .` exit 0.
2. **Step 1's generated row: the `sem-diff` of every package in the tier, then the `tv` of every package as the next line of step 1's same run** (C2-T1o, `[untrusted]`, builder; C2-T1l's lines).
   - (a) **The rows.** The row becomes two rows at its place, after the near-miss suite, each with its memo per unit (C2-T1c, item 4):
     - `generated programs: sem-diff (the generator step's programs)`: `achates diff --sem` over every unit, with the inputs the generator step gave them (C2-T1c, item 3).
     - `generated programs: tv (the generator step's programs)`: every unit's `tv`, as C2-T1c's item 2 says.
     - A tier variable `DEEP_GENERATED_TV=later` skips the `tv` row `LATER`, as `DEEP_MUTATION=later` skips the mutation analysis. `DEEP_GENERATOR=later` and the affected route skip both rows, as they skip the one row today.
     - The `tv` row has a command of its own. C2-T1l runs it as the line after `make deep`, on the same head, store and generator state.
     - Each finished unit writes one line (unit, result, wall, CPU, peak RSS) to the row's output as it ends.
   - (b) **C2-T1l's lines.**
     - The tier: `DEEP_MUTATION=later DEEP_GENERATED_TV=later JOBS=6 make deep`.
     - Then the `tv` row's command, whole, with `min(6, ⌊40 / P⌋)` units at once. `P` is the largest peak RSS of C2-T1n's six units, in GiB, rounded up. This follows the person's standing rule: a long run gets the cores, and its memory is bounded per unit of work.
     - Step 1 is C2-T1l's run, the tier and that line, and its record holds both.
   - (c) **Reasons.**
     - *The scope is whole.* It covers every generated package's `sem-diff`, and the `tv` of every generated package: all that the restored check can validate in that run (every accepted method whose kinds the automation covers, with the uncovered ones by kind, as C2-T1c's summary has them). No unit is chosen. No count, chunk, profile, seed rule, timeout, heartbeat, budget, comparison or input count changes.
     - *It ends.* The deep tier has no limit, every unit ends with its result under the default count (item 1), and nothing stops the line.
     - *The tier keeps its hours* (PLAN §10.1). At the fixtures' rate the `tv` of 1.7 million theorems is about 31 h of 18 cores. Inside the tier it would make step 1's table wait days on one row, whatever item 1 gains. As its own line, the tier's table is whole in hours, and the line's length is its own cost: C2-T1n measures it, and the operator plans the host for it. This is item 5's "a step of its own", run inside step 1's run, as the mutation analysis is run `LATER` as step 2.
     - *The `sem-diff` no longer waits on the `tv`.* In C2-T1j no generated package's `sem-diff` was written. As a row of its own before the `tv`, every package's `sem-diff` is written whatever the `tv` does.
   - (d) **Not chosen.** A sample of the units, one compiler's units, a row bounded in time, or a smaller `tv` scope: each narrows or limits what the person asked to keep. The `tv` left in the tier: step 1's table would wait days on one row.
3. **C2-T1l completes every row after a red, as C1 did; and what of C2-T1j it must still produce.**
   - (a) **The lines after a red.** If `make deep` exits non-zero, C2-T1l's payload runs C2-T1j's lines (`docs/runs/C2.md`, "C2-T1j", the command). It runs every line after the one that the red row belongs to, each alone and in the route's order, in C2-T1j's `run` form (output, exit and wall under `build/C2-T1l/`), on the same head, store and container:
     - the fixtures' `tv` (`bash scripts/tv-build.sh`);
     - the review part (the five `gate.sh --prove-*` lines and `--review-deep-sets`);
     - `gradle deepTest`; conformance and the differential at deep; the fixtures' `sem-diff`;
     - the generator (`bash scripts/gen-step.sh`); the near-miss suite; the generated `sem-diff`.
     - Then, red or not, the generated `tv` line.
     - A red line's own stop holds inside it, and the red row is not run again.
   - (b) **Reasons.**
     - *As C1 did.* C1 completed its record this way. Its step 6 named, for the row its red left unjudged, the run on the measured tree where that row ran whole (`docs/runs/C1.md`, "Step 6", "What this red leaves unjudged"). Its focused rerun was joined with the earlier run row by row (C1-S4-r).
     - *One run.* Here the run is the same one: every row has a result on step 1's head, and every red is found at once. The repairs of a red C2-T1l are all known from its own record, not from a further discovery run such as C2-T1j.
     - *The rule "A red row of a tier" stands.* Step 1's result is the tier's. A red row's repair is a task, then the whole step runs again. The lines after a red stand beside it, never in its place. In the further run every row whose key the repair leaves unchanged reads back (PLAN §10.3, item 1): that is C1's join, by key, not by hand.
   - (c) **What of C2-T1j stands, and what C2-T1l still produces.**
     - C2-T1j is a discovery record on `173e1cf1b`, before C2-T1k (decision "C2-T1i", item 3 (a)), and none of its results is step 1's.
     - C2-T1l produces every row again on its own head: the gate portion; the fixtures' `tv` (with C2-T1k); the review part (with C2-T1p's set); `deepTest`; conformance and the differential at deep; the fixtures' `sem-diff`; the generator at a fresh seed; the near-miss suite; and the generated `sem-diff` and `tv`. C2-T1j produced the last two not at all (85 failing units, no `sem-diff`).
     - Rows whose keys have not moved since C2-T1j read back from the store.
     - C2-T1j's reds go: Red 1 to C2-T1p, Red 2 to C2-T1q, Red 3 to C2-T1n and C2-T1o.
4. **C2-T1j's other two reds, each a task before C2-T1l.**
   - (a) **C2-T1p** (`[untrusted]`, review sets; the reviewer). `review/M12-T7e`'s F4 list (`run.sh` line 127, `git grep -l`) is read by the set's own rule, so that the checkout and the scratch copy list the same files; never a skip or a weaker check.
   - (b) **C2-T1q** (`[untrusted]`; the operator's detached run, then triage). `bash scripts/gen-step.sh --seed 20261118`:
     - *When:* on `main` before C2-T1n merges. C2-T1n's new `Tv.lean` lines move every generated unit's key, so a later run would run all 1,200 units again.
     - *Where:* with no gate, deep run or build beside it on the host, and the load sampled.
     - *What runs:* the units that passed in C2-T1j read back; those that failed or erred run again.
     - *Why before C2-T1l:* the 17 timeouts and 7 `tableSum` loads may be load (during C2-T1j's generator the 1-minute load had a median of 12.5 on 12 cores) or may be real. If they are real, C2-T1l's generator row would be red and the whole step would run again, generated `tv` line included. A quiet-host run of the same seed is how F-S6-1 was cleared (M6-G14; `plan/C2.md`, "Amended at M6-runs").
     - A unit that fails on the quiet host is classified and routed, and its repair merges before C2-T1l.
   - (c) **The builder's part of Red 2** ("whether a timed-out row is retried"): no retry, and no wait changes. A timeout is never a pass (D13); a retry that passed would read a timeout as a pass, and nothing is loosened. C2-T1q's reading decides whether a builder task follows.
5. **What else changes.**
   - `plan/C2.md`: "Amended at C2-T1m" (item 7 (c) is no longer carried past C2; item 5's choice).
   - `plan/C2-tasks.md`: the entries C2-T1m to C2-T1q; C2-T1l's run, record and dependencies; the outcome lines of C2-T1c and C2-T1j; "Order", items 5a and 5b; the summary's rows; C2-T6's items (c) and (d).
   - `STATUS.md`: the task list; the capacity entry under "Needs a human", marked answered (the operator's decision; C2-T1n); C2-T1j's two open entries under "Failures under triage", routed.
   - **Neither the promise package, nor the trusted base, nor a rule of "Rules that bind every task here" changes,** so nothing goes under "Needs a human":
     - Item 1 changes kernel-checked automation and the emitter's `Tv.lean` lines, by review (`ops/finish -r`).
     - Item 2 is the choice of item 5 of "Amended at M12-S1", made again from the costs it named.
     - Item 3 keeps "A red row of a tier" and runs C2-T1j's form inside the same run.

## C2-T1r — the route of C2-T1n's bounded source: the IR's Lean-term writer writes none of the document's lists (methods, classes, constants, and the lists of part names) longer than its bound (`RecordWriter.LIMIT`, 256), in the part form it already writes, and writes every list within the bound as today, so no golden moves (C2-T1s, builder-trusted, then the reviewer); no rule of the promise, of the check or of the semantics changes; the expected words are C2-T1n's, by its rule and within its paths; C2-T1n keeps its acceptance at the real size, builds on C2-T1s, and C2-T1l runs after both; nothing waits for the person (2026-11-19, architect)

**The facts** (read on `b6138528f`, `Merge C2-T1q`, and on branch `C2-T1n` at `ede4edeb6`. The goldens were counted by a script that reads files; nothing was run or timed).
- **C2-T1n's stop** (`git show C2-T1n:docs/notes/c2-t1n.md`, "Design and stop" and "Measurements"; its `STATUS.md` line). The task stopped before any code, at decision "C2-T1m", item 1 (d).
  - `IrLeanWriter` writes `Ir.doc.methods` as one literal list of every `«#method<i>»` (`IrLeanWriter.java` 56 to 60), and the constants the same way (61). The classes go through `RecordWriter.records` (326 to 344): named parts of at most `LIMIT` = 256 nodes (248), but under a parent `List.flatten [<names>]` whose count of names has no bound.
  - C2-T1n measured three links from records to that list. Copying the list, or a suffix of it, checks every cell. A chain of `.tail` projections costs 52, 240 and 767 heartbeats at positions 99, 469 and 1,499. Named parts joined bottom-up cost 306, 679 and 2,525 at their final `Ir.doc.methods = <root>`, at 230, 470 and 1,511 methods. Each link grows with the document.
  - It also names a second cost that covers the whole document. `Sem.tv`'s signature conjunct compares `Sem.expectedWords` (`lean/AchatesExec/Sem/Tv.lean` 127). `Sem.activation` (`Sem/Words.lean` 183) runs `doc.methods.length` closure rounds, and each round filters every record's edges. `Sem.reads` (192) walks every record. Its probe `expected-words-reduction` costs 46,844 heartbeats at 200 methods and reaches the default count at 470 and at 1,511.
  - It does not claim that no other construction exists.
- **Why a flat list makes a link grow, whatever the construction.** The kernel reaches the cell of record `i` of a cons list only by reducing `i` cells. A declaration that places record `i` either states the suffix, and so is checked cell by cell, or reduces to it. A declaration that cites one already checked has only moved the work into that one. So with a flat list at least one declaration per list grows with the document. C2-T1n's three measurements are these three forms.
- **The check and the promise.**
  - The check elaborates the fresh writer's output in stage 1 (`lean/AchatesProof/TvCheck/Stages.lean` 40 to 45, rule `ir.writer`: `Ir.doc` must be a definition of type `Sem.Ir.Doc`). It then compares every constant of that `Ir` module with the package's, by kernel term (`Check.lean` 187 to 192 and 290 to 291, `compareIr` over `moduleConstants`, rule `ir.term`).
  - The promise says what that comparison reads. `proof-templates.md` section 5: the check "refuses a package whose `Ir.doc` is not, as a term, the one that `frontend/ir`'s writer writes for the document". `soundness.md` 6.1, the row of `frontend/ir`: "`Ir.doc` in a package's `Ir` module, the document that `achates lean` read, as a Lean term".
  - Its section 6, "How `frontend/ir` is built", says: "a change to `frontend/ir` is built and reviewed as the rest of PLAN's list is". No sentence of the package reads the shape of a list in `Ir.lean`. `docs/naming.md`, "The IR semantics", names `Ir.doc`, `Ir.sha256`, `Ir.entries` and `Ir.helpers`, and no list form.
- **The goldens** (counted). There are 2,194 `Ir.lean` files: 2,185 fixture goldens and the 9 regression models. The largest document holds 68 methods (`kotlinc/kotlin/spec/KtDataClass`). The most constants in one is 6. Where a `List.flatten` parent holds only part names, it holds at most 2 of them. The generator step's units hold 1,502 to 1,569 methods (decision "C2-T1m").
- **The packs** (`frontend/cli/.../PackagePlan.java`, `sameIr` and `sameDoc`). A fixture pack, which holds at most 16 fixtures, is used only if its `doc` block has today's five lines with `methods := [`. Otherwise its members are built one each, "an extra cost and never a different model". A rough grouping of the goldens puts one `kotlinc/kotlin/tricky` pack near 256 methods (about 259). That is an estimate, not `PackagePlan`'s own run.
- **What else the `Ir` module holds.** The emitter writes `Ir.entries` and `Ir.helpers` into the `Ir` module (`TvEmitter.java` 29 to 50). Each is one `List.flatten` over a row per method, a list of the whole document, and the automation reads them (`EntryState`, `EntryGraph`, `ClosedMetadata`). They are not the writer's: `writer.source` is the CLI writer's output alone, and `compareIr` does not read them.
- **The operator and the person.** The capacity is wanted back without narrowing. The person to the operator, 2026-10-31 about 00:15 -0700: "follow high confidence recommendation. Try to keep the planned scope and not narrowing."

**Decided.**
1. **(a) The route: the writer's representation, bounded in the form it already has** (C2-T1s, `[trusted]`; builder-trusted, then the reviewer, `ops/finish -r C2-T1s`).
   - (a) **The form.**
     - The Lean-term writer writes none of these lists longer than `LIMIT` entries: the document's methods, its classes and its constants, and the list of part names that `RecordWriter.records` joins. An entry is a name, or a node as `RecordWriter` counts nodes.
     - A longer list is cut in order into named parts of at most `LIMIT` entries. The list of their names is cut the same way, level by level, until one list of at most `LIMIT` names is left, joined by `_root_.List.flatten` as `RecordWriter.records` joins parts today. The builder chooses whether the last list is named or inline in its field, and states the choice in the note.
     - The methods and the constants go through `RecordWriter.records`, or through one helper with its form. A record's own definition is written as today, `constantList`'s inline chunks of an array constant's elements included: its size is the record's own, which rule (a) allows.
     - A list within the bound is written as today, byte for byte.
     - `Sem.Ir.Doc`, the records, their definitions and names, `Ir.doc`'s name and type, and `Ir.sha256` do not change.
     - So no declaration the writer writes grows with the number of the document's methods, classes or constants, and every list keeps its order.
   - (b) **Reasons.**
     - *Only this route meets C2-T1m's rule at every size* (decision "C2-T1m", item 1 (a) and (f), "The bound"). With a flat list, one declaration per list grows with the document (the facts, second item). The writer's own `Ir.doc`, which the check elaborates again in stage 1, grows too. With bounded parts, no declaration in the package or in the check grows with the document.
     - *The trust argument holds.*
       - The statement `Sem.tv Ir.doc "<id>" …` does not change.
       - `Ir.doc`'s value does not change. Within the bound the bytes are equal. Above it the kernel checks the equality on the generator step's units (C2-T1s, acceptance).
       - The check does not change, and it already reads the parts. `compareIr` compares every constant of the fresh writer's `Ir` module, so a part is compared as a record is. Stage 1's rule still holds.
       - No rule of the promise reads a list's shape (the facts).
     - *It adds the least trusted surface of the routes that keep the scope.* The part form has been in the writer since M12 and is reused. No golden moves: in every golden, each list this item bounds is within the bound (the facts, "The goldens"). `lean/AchatesExec/**`, `lean/AchatesProof/TvCheck/**`, the promise package and the build's configuration do not change.
     - *It is the trusted process the promise names for `frontend/ir`.* The work is builder-trusted on the strong tier, with the reviewer's adversarial review (`soundness.md` section 6, "How `frontend/ir` is built"). The members of the trusted base stay as they are, and so do the promise's rules. This item replaces, for `frontend/ir/**`, decision "C2-T1m" item 1 (d)'s words "Each is a change of the trusted base or the promise, and goes to the person": a writer change that keeps the promise's rules is a trusted task with the reviewer, as C2-T1k's change of the check was (decision "C2-T1i"). The other clauses of item 1 (d) stand.
   - (c) **Not chosen.**
     - *A construction within C2-T1n's present paths:* named parts on the proof side, with one link per list to the flat field. It adds no trusted code. But that link, and the writer's `Ir.doc`, grow with the document (306 to 2,525 heartbeats over 230 to 1,511 methods). That is the "fix for some sizes only" that decision "C2-T1m", item 1 (c) refused, and C2-T1n's "bound" acceptance would have to narrow. The person asked for no narrowing.
     - *A change of `Sem.Ir.Doc`*, for example a tree type. It changes `lean/AchatesExec/**` and the semantics' readings, which goes to the person, and it adds more surface. C2-T1n's note says it is not needed.
     - *The writer change inside C2-T1n,* by widening its paths. One review would then judge a change to the trusted base beside the automation, which is not trusted for a validated method. On its own task the trusted diff stays small, its review is whole, and C2-T1n's rounds (PLAN §11.8) do not hold it up.
     - *Another bound, or a bound per document:* the rule is a constant of the code that no document chooses (decision "C2-T1m", item 1 (a)). `RecordWriter.LIMIT` is that constant already.
   - (d) **C2-T1s's scope.**
     - *Paths:* `frontend/ir/src/main/java/achates/ir/IrLeanWriter.java` and `frontend/ir`'s tests; `docs/naming.md`, one sentence (below); `docs/notes/c2-t1s.md`; `STATUS.md`; `docs/reviews/C2-T1s.md`.
     - *Not touched:* `frontend/cli` (`PackagePlan`), `frontend/emit`, `lean/**`, the goldens, `scripts/**`, `docs/promise/**`.
     - *The goldens:* none moves. `git diff --stat main...C2-T1s -- tests/fixtures/expected lean/ProofRegression` is empty, and the gate's golden checks pass unchanged. If a golden would move, a list within the bound has changed: the builder stops and writes it in `STATUS.md` for the architect. No one updates a golden.
     - *What the check must still hold:* `lean/AchatesProof/TvCheck/**` unchanged; `bash scripts/tv-check.sh --self-test` exit 0; the check refuses a package whose part differs from the fresh writer's or is missing (`ir.term`), shown by the reviewer on a document above the bound; and `Ir.doc` a definition of type `Sem.Ir.Doc`.
     - *The sentence for `docs/naming.md`*, after the paragraph of "The IR semantics" that names `Ir.doc`, word for word (the builder copies the quoted line):
       > In `Ir.lean`, `Ir.doc`'s lists of methods, classes and constants, and every list of named parts, hold at most the writer's bound of 256 entries (a name, or a node of a record): a longer one is cut in order into named parts within the bound, joined by `_root_.List.flatten` over a list of their names that is cut the same way, level by level (decision "C2-T1r"); a list within the bound is one literal, as before.
     - *Packs:* `PackagePlan` does not change in C2. A fixture pack whose merged document passes the bound is built one each, by its own rule. That changes cost, never a model or a comparison. The note counts the packs and the members built one each on the fixtures, before and after, and names any pack that moved.
     - *Keys:* `frontend/ir`'s jar is in keys. Rows whose keys hash it are computed again in C2-T1l, as rows whose keys C2-T1n's change moves already are. The operator plans the host by C2-T1l's "How long".
2. **(b) The expected words are part of C2-T1n, with its paths.**
   - *What:* a certificate of `Sem.expectedWords Ir.doc <id>`. It is built from library theorems in `lean/AchatesProof/Tv/**` about `Sem.activation`, `Sem.reads` and `Sem.expectedWords` as `lean/AchatesExec/Sem/Words.lean` defines them, unchanged, and from facts per part and per member under item 1 (a)'s rule. For example: a closed set reached from `<id>` equals the activation, and a part contributes no read unless one of its records is active.
     - The signature proof in `Tactic.lean` (`simp … <;> decide`) uses the certificate and never reduces the closure rounds over the document.
     - `Ir.entries` and `Ir.helpers` (the emitter's lists in the `Ir` module) follow the same rule, in C2-T1s's form, so within the bound their bytes and the `Ir.lean` goldens do not move.
   - *Paths:* C2-T1n's (decision "C2-T1m", item 1 (e)). Its stop: a change of `lean/AchatesExec/**`, such as another definition of `activation`, stops the task and goes to the person, as item 1 (d) says.
   - *Reasons:*
     - It is a fact of C2-T1m's rule: whole-document work charged to whichever theorem comes first. Item 1 (a)'s list did not name it, so this item names it.
     - The six units cannot pass without it, since the probe reaches the default count at 470 and 1,511 methods.
     - It shares `Tactic.lean`, the commands, the emitter's lines and the review with C2-T1n's other facts. A task of its own would edit the same files in the same order, with a second review.
3. **(c) C2-T1n's acceptance, and the order.**
   - *Acceptance:* C2-T1m's acceptance, at the real size, stands. The six units of `bash scripts/gen-step.sh --count 50 --seed 20261116` (1,502 to 1,561 methods) are each ok with 0 failures under the generated row's `tv`, so a package of the generator step's size validates. The bound, no regression, patches, sets, gate and review also stand. Changes:
     - It runs on a head with C2-T1s and C2-T1k.
     - "The bound" covers the links from `Ir.doc`'s fields to their parts and the probe `expected-words-reduction`.
     - Only `Tv.lean` goldens move.
   - *Order:*
     - C2-T1n resumes at once on its branch, by merging `main` with this decision: its design (item 2 of its entry), against item 1 (a)'s form, and its expected-words part.
     - It merges `main` again once C2-T1s is on it, before any build or measurement that reads the parts.
     - It merges after C2-T1s. C2-T1q's condition is met (`Merge C2-T1q`, `b6138528f`).
     - C2-T1l waits for C2-T1s as well (the measured tree: C2-T1s changes code).
4. **What else changes.**
   - `plan/C2-tasks.md`: C2-T1n's entry; the entries C2-T1r and C2-T1s; C2-T1l's dependencies; the summary's rows; "Order", items 5a and 5b.
   - `STATUS.md`: the task list.
   - **No rule of the promise package, `lean/AchatesProof/TvCheck/**`, `lean/AchatesExec/**`, the build's configuration or "Rules that bind every task here" changes.** So nothing goes under "Needs a human", and the person does not approve before C2-T1n resumes.
     - C2-T1s changes trusted code under the promise's own process (item 1 (b)).
     - It is a repair of C2-T1j's Red 3, through decisions "C2-T1m" and "C2-T1r", and merges by `ops/finish -r` ("Trusted paths").
     - It merges before C2-T1l ("The measured tree").
     - No count, chunk, timeout, heartbeat, budget, comparison or input count changes. `LIMIT` is the writer's existing constant.

## C2-T1u — the source of C2-T1n's call-cycle induction: a recursive component of at most 256 methods is one part under decision "C2-T1m"'s rule, so the compiler's joint fixed point of its `mutual` block is read whole by a command within that part, in the model's present form and within C2-T1n's paths; a component of more than 256 methods gets the construct kind `call.component`, which the covered set does not hold, so no declaration reads more than one part at any size; the model writer's form does not change (that would change the promise's form of recursion); C2-T1n keeps its acceptance at the real size and at C2-T1m's bound, resumes at once, and C2-T1l runs after it; nothing waits for the person (2026-11-20, architect)

**The facts** (read on `2746b9c57`, `Merge C2-T1s`, and on branch `C2-T1n` at `c3e5976c2`. The goldens' `mutual` blocks were counted by a script that reads files (`build/c2t1u-count2.py`, not committed: it reads every `Funs.lean` under `tests/fixtures/expected/lean` and `lean/ProofRegression/Models` and counts the `def` lines between a `mutual` line and its `end`). Nothing was built, run or timed.)
- **C2-T1n's second stop** (`git show C2-T1n:docs/notes/c2-t1n.md`, "Inspected compiler interface and source-link result" and "Stop: the packed route needs a bounded model-source interface"; its `STATUS.md` line).
  - Its packed induction algebra (`PackedInduction.lean`, merged on its branch) combines named binary observations and rules and ends in Lean's `fix_induct`. It needs the component's joint type, CCPO instance and functional as terms.
  - On the pinned v4.34.1, the compiler makes one constant per `mutual` block (`<root>.mutual`, `declNameNonRec`). Its value is `fix` applied to the joint type (an inline `PProd` tree), the joint instance (an inline `instCCPOPProd` tree), the functional (an inline lambda over the joint approximant) and the monotonicity witness, which alone is named (`<root>.mutual._proof_1`).
  - On cold cycles of 10, 20 and 30 members, in raw heartbeat counters (Lean's displayed unit is 1,000 of them, and the default count is 200,000 displayed): naming the functional costs 22,668, 44,015 and 66,465; the type 1,202, 1,667 and 2,129; a bottom-up tree of type aliases costs at most 751 a step, but its link to the original type costs 968, 1,141 and 1,309. All are far under the default count, and all but the alias steps grow with the component.
  - It found the cost component-wide, not the method's own, so decision "C2-T1m", item 1 (d)'s last clause does not apply. It does not claim that no other construction exists.
- **Why a link to the present form reads the whole component, whatever the construction.** A kernel term has no metavariables, and the kernel checks each declaration on its own. A declaration that applies `fix_induct`, or any fixed-point principle, to the component's fixed point holds the functional as a term, or reduces `<root>.mutual` to it, and checks it. A declaration that cites one already checked has only moved the work into that one. So, in the present form, at least one declaration per component reads every function of its `mutual` block. C2-T1n's two routes are two forms of this, as its three list links were for `Ir.doc` (decision "C2-T1r", the facts).
- **The induction is needed.** `Sem.tv` (`lean/AchatesExec/Sem/Tv.lean` 262) asks that every result the model returns agree with the semantics' run, `div` with `div` (`Agree`). That is a property of the model's least fixed point. Its unfolding equations alone do not give it, since they hold of every fixed point.
- **The promise fixes the model's form of recursion.**
  - `soundness.md` 3.4, "The form": "Every loop and every recursive method is a function defined with `partial_fixpoint` over `JResult` (PLAN D2 …)". Section 6's kernel row trusts "the proofs that `partial_fixpoint` makes", and its core-library row `Lean.Order`'s `CCPO` and `fix`.
  - `evidence-assumptions.md` section 1: the form again, and the second direction's continuity argument over "the functionals that the emitter writes".
  - `proof-templates.md` section 2: `$model` is never a name Lean made (`.mutual`); "Two methods of one block".
  - `docs/naming.md`: an executable module holds no theorem and none of the words `implemented_by` or `unsafe` (D7).
  - A `mutual` block of n functions compiles to one joint fixed point whose inline type and functional hold all n. A recursive component cannot be cut into blocks that are each defined before they are used. So a writer form whose joint term is bounded for a component of n methods makes some recursive method's function other than its own `partial_fixpoint` definition.
- **The sizes** (counted). The 2,194 `Funs.lean` files (2,185 fixture goldens and the 9 regression models) hold 387 `mutual` blocks of 2 to 13 functions (297 of 2; 1 of 13, `javac/review/M2-T3b/Joins`). The generator step's longest call cycle is 2 (decision "C2-T1m", the facts). `review/M12-T5b`'s cycle is thirty methods. At M12-S7, cycles of 10, 15 and 20 closed; at thirty the first theorem reached the default count at `whnf` (`docs/reviews/M12-S7.md`, O3). O3 also records that no count over real libraries shows a recursive component of thirty.
- **What a part is.** Decision "C2-T1m", item 1 (a): "Each command covers a bounded part: at most a fixed number of records (a constant of the code that no document chooses; one record per command meets it), or a combination of a fixed number of parts already named." Decision "C2-T1r" took `RecordWriter.LIMIT` (256) as that constant for the writer's lists: a part's declaration grows with its entries up to 256, and none reads more than one part.
- **The emitter's coverage record.** `TvEmitter` scans each method's construct kinds (`call.recursive` is one). A method whose kinds are not all in the covered set (`frontend/emit/src/main/resources/achates/emit/tv-covered.txt`) gets the record `tv-covered: no` and no theorem, and an uncovered member is carried to its callers (`TvEmitter.java` 118 to 135). The check takes any such record whose kinds line is not empty (`lean/AchatesProof/TvCheck/Check.lean`, `uncoveredIds`: "This record never validates a method. Its truth remains the emitter's"). No promise rule and no part of the check lists the kinds.
- **The operator and the person.** The capacity is wanted back without narrowing. The person to the operator, 2026-10-31 about 00:15 -0700: "follow high confidence recommendation. Try to keep the planned scope and not narrowing."

**Decided.**
1. **(a) The route: within C2-T1n's paths, a recursive component as one part.**
   - (a) **The form.**
     - A recursive component is a strongly connected component of the document's call graph of lifted methods, as `call.recursive` reads calls. One of at most 256 methods (the code's bound of a part, `RecordWriter.LIMIT`'s number) is one part under decision "C2-T1m", item 1 (a). Its methods are at most a fixed number of records, and the functions of each method's loops and joins are that method's own.
     - The compiler's joint fixed point of the component's `mutual` block belongs to that part: `<root>.mutual`, its type, its instance, its functional and `_proof_1`. A command may name it or link to it, and a step may reduce its functional, each reading that part and no other part. C2-T1n's two measured routes (the raw parts named; the alias tree and its root link) are both within the rule there, and so is the packed algebra above them. Which construction is the builder's, stated in the note.
     - A component of more than 256 methods has no form within the bound (the facts). `TvEmitter` gives each of its methods the construct kind `call.component`. The covered set does not hold it, and `tv-covered.txt` does not change. So each such method's record says `tv-covered: no` and it has no theorem, and the existing rule carries that to its callers.
     - So no declaration of `Tv.lean` or of the library reads more than one component part, whatever the size of the document or of the component. Within a part, a declaration's work grows with the part's records up to the bound, as a list part's does up to 256 entries.
     - The model writer, the model, `Ir.doc`, the statements, the check and the semantics do not change.
   - (b) **Reasons.**
     - *It meets decision "C2-T1m"'s bound, by its own definition of a part.* Every command covers at most one component part or a fixed number of named parts. No declaration grows past the work of one part at the bound, at any size.
     - *The trust argument holds whole.* No trusted path changes, no rule of the promise, nothing of `lean/AchatesProof/TvCheck/**`, `lean/AchatesExec/**` or the build's configuration. An uncovered record never validates a method (`uncoveredIds`), so the new kind can only withhold a theorem, never add one.
     - *It keeps the planned scope.* Every measured input lies within the bound: the goldens' blocks (at most 13 functions), the generator step's units (cycles of at most 2), `review/M12-T5b`'s thirty, and the corpus (no component of thirty). So no record of a measured input changes. The capacity comes back past every size the tool ever closed (O3: 20 closed, 30 did not).
     - *It adds no trusted surface.* The work is in the kernel-checked automation and the `Tv` lines, which are not trusted for a validated method (`soundness.md` section 6).
     - *It keeps the pinned compiler's internals out of trusted code.* The automation reads the compiler's records (`PartialFixpoint.eqnInfoExt`, `declNameNonRec`, `fixedParamPerms`, `PProdN`) and `Lean.Order`'s `fix`, `fix_induct` and admissibility lemmas, which C2-T1n's note inspected on v4.34.1. If a toolchain change moves them, the library's tests or a theorem's build fail: the kernel checks every proof and the check rebuilds every statement, so it is never a wrong validation. The trusted model keeps resting only on what `partial_fixpoint` makes, as section 6 says.
     - *It is a rule, not a case.* It uses one constant of the code, the bound of a part, which no document chooses.
     - *What it does not give.* A component of more than 256 methods is not validated. On `main` it is not validated either: at thirty, the first theorem reaches the default count. Covering it needs route (c)'s writer form and a promise round, which is the person's to want (`plan/C2-tasks.md`, "Deferred", row 11).
   - (c) **Not chosen.**
     - *The model writer's form for call cycles.* Lean does not compile a definition by `Lean.Order.fix`, which is `noncomputable` (`Init/Internal/Order/Basic.lean` 452 in the pinned sources; a `partial_fixpoint` function is compiled from its recursive text, `Lean/Elab/PreDefinition/PartialFixpoint/Main.lean` 218, `addAndCompilePartialRec`). The executable modules may hold no theorem and none of `implemented_by` or `unsafe` (D7). So the form must stay one `partial_fixpoint` definition that Lean compiles: a shared function over a tag of the component's methods, with each method's function a call of it. Its functional is bounded only if its branches are named definitions that the compiler's monotonicity proof reads through, over a domain that depends on the tag. That is a behavior of the pinned compiler's tactic and instance search, not an interface it states, and nothing has probed it.
       - *Paths:* `frontend/emit/src/main/java/achates/emit/LeanEmitter.java` and its tests; `TvEmitter.java`; `lean/AchatesProof` (`FixpointCheck` counts `partial_fixpoint` functions, `docs/naming.md`, "The check on a generated package"); `docs/naming.md`, "Recursion and the order of definitions" and "Names"; and the promise (`soundness.md` 3.4 and section 6; `evidence-assumptions.md` section 1, the form and the continuity argument; `proof-templates.md` section 2, `$model`, the roots, "Two methods of one block").
       - *Owner and review:* the architect's draft of a promise version (DRAFT, the reviewer's and the second opinion's reviews, the person's `make approve-promise`), then builder-trusted on the strong tier, the reviewer, and the prover.
       - *Goldens, by rule:* every `Funs.lean`, `Tv.lean` and bridge golden of a block that the new form covers. Above the bound, none today (the largest block holds 13 functions). For every block, the 387 blocks' packages and the regression models with one, and then the prover's regeneration and `make proofs`.
       - *What must still hold:* the model's meaning (each method's function the least fixed point of the same equations, with `div` at the bottom, and the continuity argument made again for the new form); the statements (`Sem.tv Ir.doc "<id>" <fn> …`, with `<fn>` the method's function by `docs/naming.md`'s name and its type unchanged); and the executable semantics (`lean/AchatesExec/**` unchanged, and the compiled model computing the same function).
       - *Why not:* it changes rules of the promise (3.4's "every recursive method is a function defined with `partial_fixpoint`", since the method's function becomes a call of a shared one; section 2's block rules). It adds a trusted model form for every method of such a component that the check does not validate, since section 6's second case trusts the emitter. It writes the compiler's internals into trusted text, unprobed, and it needs a promise round before C2-T1n's cycle part could resume. No measured input needs it.
     - *A link that grows past the bound* (C2-T1n's measured routes over any component size, without the record). Its work stays far under the default count at every measured size. But it is decision "C2-T1m", item 1 (c)'s "fix for some sizes only", and the brief keeps C2-T1n at that decision's bound.
     - *Another bound for a component*, or one per document: the rule's constant is the code's, and 256 is already the bound of a part (decision "C2-T1r").
     - *Fuel* (D2's fallback): a model in the fuel form is outside the claim (`soundness.md`, "No bound"), and its `div` at the end of the fuel is not the semantics' `div`.
2. **(b) C2-T1n's acceptance and the order.**
   - *Acceptance:* C2-T1m's acceptance at the real size stands, as decision "C2-T1r", item 3 amended it: the six units of `bash scripts/gen-step.sh --count 50 --seed 20261116` are each ok with 0 failures under the generated row's `tv`. No regression, patches, sets, gate and review also stand. The bound stands, and for call cycles it reads:
     - The note states, per command and per theorem, which component part each reads, and that none reads more than one.
     - Probes on cold cycles of 10, 20, 30 and 256 methods (built by the note's cycle builder): each declaration's count at the default count. The largest count per declaration at any of these sizes is at most its count at 256, and every count at 256 is under the default count.
     - A cycle of 257 methods: every method has the record with `call.component` and no theorem, and `bash scripts/tv-check.sh` counts them uncovered. `TvEmitter`'s test also holds a component of 256 (eligible by this kind) and one of 257, with a caller of each.
     - The census in the note: the largest recursive component in the fixtures, the generator step's six units and the review sets that build models. If one holds more than 256 methods, the builder stops and writes it for the architect.
     - The reviewer: `review/M12-T5b` at its cycle of thirty, built together as before the cut, and the guard at 256 and 257 methods in a set of the reviewer's.
   - *Its stops:* the stops of its entry stand. One is added: if a declaration of the cycle part reaches the default count at 256 methods, or the cold cycle's own `Funs` module does not build there, the builder stops and writes it for the architect. No other bound is chosen in the task.
   - *Paths:* unchanged (decision "C2-T1m", item 1 (e)). The kind is added in `TvEmitter.java` and its test. `docs/naming.md` takes this sentence, word for word, as a paragraph of its own after the paragraph that begins "**Translation validation (M12-T5d).**" (the builder copies the quoted line):
     > A method of a recursive component of more than 256 methods (the methods that call each other, directly or not, as the construct kind `call.recursive` reads calls) has the construct kind `call.component`, which the covered set does not hold (decision "C2-T1u").
   - *Order:* `ops/finish C2-T1u`. Then C2-T1n resumes at once on its branch, merging `main` first. It merges by `ops/finish -r` when its acceptance is met, and C2-T1l runs after it ("The measured tree"; its entry). No task is opened.
3. **What else changes.**
   - `plan/C2-tasks.md`: C2-T1n's entry; the entry C2-T1u; the summary's rows; "Order", item 5a; C2-T6's limitations (`call.component` beside `call.overlap`); "Deferred", row 11 (route (c)'s writer form, should the person want components above the bound).
   - `STATUS.md`: the task list.
   - **No rule of the promise package, `lean/AchatesProof/TvCheck/**`, `lean/AchatesExec/**`, the build's configuration or "Rules that bind every task here" changes.** So nothing goes under "Needs a human", and the person does not approve before C2-T1n resumes.
   - No count, chunk, timeout, heartbeat, budget, comparison or input count changes. 256 is the code's existing bound of a part.

## C2-T1v — C2-T1n's call-cycle bound after the cold 256-method model does not build: the bound is the model's, not the part's; its unit is the emitter's `mutual` block, and it bounds what a block adds to its functions taken alone (its references among them, and its statements in one command) by two constants of the code that the package build sets at half the default count; a method of a block above it is `REJECTED` with the checker's new code `FIXPOINT_BLOCK`, so no such model is written (C2-T1w, builder-trusted, then the builder's row, then the reviewer); a block within it is one part of C2-T1n's induction, which resumes at once on cycles that build, keeps its acceptance at the real size, and has `call.component` only as a named fallback; the test writer's fixtures of the rule (C2-T1x); C2-T1l after all three; no rule of the promise package, the check, the semantics, the build's configuration or the plan's binding rules changes, nothing waits for the person (2026-11-20, architect)

**The facts** (read on `9e04c3df7`, `Merge C2-T1u`, and on branch `C2-T1n` at `42bdf8ca0`. Measured on lane L, cores 8 to 11, this container 16 GB: heartbeat counts, which are deterministic, and two package builds; no gate or timed run beside.)
- **C2-T1n's stop** (`git show C2-T1n:docs/notes/c2-t1n.md`, "Stop: the cold 256-member model fails before proof preparation"; its `STATUS.md` line). The note's cycle builder (`tests/fixtures/review/M12-T5b/tools/gen.py`, its chain set to 256) checks and emits with exit 0. The package build of `Types Consts Funs` exits 1 at `Funs.lean:1786:0: (deterministic) timeout at whnf, maximum number of heartbeats (200000) has been reached`, in the `mutual` block that begins with `rv.Gap.f0`, before any Tv automation. Its cycles of 10, 20 and 30 built. So the model that `main` writes today fails; no line of `Tv` is involved.
- **Lean's count is per command.** `Lean/Elab/Command.lean` 259 to 273 of the pinned sources (`runCore`): each lift starts its own count, and the limit comes from the scope's options. The emitter writes a `mutual ... end` as one command (`docs/naming.md`, "Recursion and the order of definitions"). In that one command the compiler (`Lean/Elab/PreDefinition/PartialFixpoint/Main.lean` 113 to 220) builds the block's packed type and instance, rewrites each function's calls of the block into projections of one packed argument, proves each function monotone in it, defines `<root>.mutual`, and compiles the functions (`addAndCompilePartialRec`).
- **The probe** (scripts under `build/c2t1v/`, not committed: `gen.py`, 1,324 bytes, SHA-256 `81069a54270ba075617b2a43e172a1ec5763f2375aa8bc3182cfbb28b60ad47b`; `gen2.py`, 1,182 bytes, `0bfcf12ebfbb9771707c7469505df084b0f46b0020965b96cd5c13b4be93dcf1`). A file imports `Lean` and `AchatesExec` and sets `maxRecDepth 16384`, as `Funs` does. It holds one block of n functions in the text of the note's member (`rv.Gap.f<i> (p0 : JInt) : JResult JInt`: a test, a call of the next member, an add). The block is elaborated inside a command that sets no limit for it and prints the heartbeats it took, in Lean's displayed unit (1,000 raw; the default count is 200,000). Each file runs as `bash scripts/lake.sh env lean <file>`.

  | Shape | Count |
  |---|---|
  | n = 8, 16, 32, 64, 128, 192, 256; one call each | 609; 1,427; 3,971; 14,375; 70,014; 197,895; 428,948 |
  | n = 32 with 4, 16, 64 more statements a member | 4,697; 6,892; 16,092 (about 5.7 a statement) |
  | n = 8 with 64; n = 64 with 16; n = 128 with 16 and with 32 | 3,469; 20,738; 84,752; 99,738 (5.6 to 7.3 a statement) |
  | n = 32 with 2 and 4 calls a member; n = 64 and n = 128 with 2 | 6,200; 10,674; 24,661; 129,056 (about 70, 160 and 461 a further call) |
  | n = 64: the second call to the last member; 8 parameters | 16,589 (about 35 a call); 15,506 |
  | one function of 2,048 statements; of 4,096 | 30,733; `maximum recursion depth` (99,190 counted before it) |

  What a block adds grows with its references among its functions, and each reference costs more as the block has more functions. Its statements cost about the same each at any n, and they add: at 128 members the count is linear in them. At one product n × R (R, the block's references), more functions cost more: 14,375 at 64 × 64, against 10,674 at 32 × 128. A function's own length has its own limit: the chain of 4,096 stops at `maxRecDepth`, the per-function limit of `docs/notes/emitter.md`, "Limits".
- **The package build** (the note's reproduction, read only, at 128 and 192 members: `build/c2t1v/real128.py`, 700 bytes, `6c43654af5339b80c2247887fcc1242b76ccbb217e5d616e09b5d9a1eadf2158`; then `bin/achates check`, `bin/achates lean` and `bash scripts/lake.sh -C <package> build Types Consts Funs`). At 128 members it builds (`Built Funs (6.9s)`). At 192 it exits 1 at `Funs.lean:1788:4: (deterministic) timeout at «LCNF compiler», maximum number of heartbeats (200000) has been reached`. The probe counted 197,895 at 192, so it misses part of the build's work (the compiler's). A constant is therefore measured on the package build, never on a probe that does not agree with it.
- **Where a model's form is decided.** The checker decides S* and every verdict (`docs/ownership.md` 5.1 and 8). Every caller of `OwnChecker.check` reads that one answer: the CLI's check, scan, golden, plan and near-miss commands, and the emitter. The emitter writes a function for each callable method of S* (`docs/naming.md`, "Which methods"). It depends on the checker, never the reverse (`frontend/emit/build.gradle.kts`). `main` has no bound on a block. Past Lean's count the package does not build: a failure of the tool, with no reason code (`soundness.md` section 1: "A package that Lean does not build has no function").
- **`main`'s other limits.**
  - The analysis's limits refuse the document (`docs/ownership.md`, "Limits": "no reason code of section 7 says 'too large'").
  - Expression depth 64: Lean takes 248 levels and fails at 252, a margin of four. Nesting 32: half the 65 levels Lean takes (`docs/ir-spec.md` 3.4 and 3.5).
  - One function's length: "an elaboration error in the build of generated code, never a wrong model" (`docs/naming.md`; `docs/notes/emitter.md`, "Limits").
- **The blocks of a model.** A block comes from a call cycle, or from inside one method. A loop names itself, and a join point of a function in a cycle that leads into the cycle is a function of the block ("Which join points are made into functions"). So a loop whose merges lead back to its repeat is a block of the loop and those joins. The goldens' 387 `mutual` blocks hold 2 to 13 functions (decision "C2-T1u", the sizes).
- **The operator and the person**, as decision "C2-T1u" quotes them. The capacity is wanted back without narrowing.

**Decided.**
1. **(a) The bound is the model's, and a block within it is one part.**
   - **256 is withdrawn** as the bound of a component (decision "C2-T1u", item 1 (a)). At 256 the model itself does not build, so no constant chosen for the part alone can hold.
   - **The bound is item 2's,** and its unit is the emitter's block: the functions of one `mutual ... end` of `Funs`, whose joint fixed point `<root>.mutual` holds.
   - **Decision "C2-T1u", item 1 (a)'s route stands,** with "a recursive component of at most 256 methods" read as "a block within item 2's bound". The block's joint fixed point (`<root>.mutual`, its type, instance, functional and `_proof_1`) belongs to that part. A command may name it or link to it, and a step may reduce its functional, each reading that part and no other part.
   - **A part has at most √J_MAX functions.** Each function of a block names a function of the block, else it would not be in the strongly connected component. So R ≥ n and n² ≤ J_MAX. That is a fixed number of records, a constant of the code that no document chooses (decision "C2-T1m", item 1 (a)).
   - **Every declaration of the cycle part is measured as item 2's constants are:** on item 2's family, at the bound, under the default count. Each counts at most 100,000, half the default count.
   - **The fallback, if one does not** (named here, so the task records it and goes on):
     - `TvEmitter` gives `call.component` (decision "C2-T1u"'s kind) to each method one of whose functions is in a block above J_TV and S_TV. J_TV ≤ J_MAX and S_TV ≤ S_MAX are the largest powers of two at which, by item 2's form, every declaration of the cycle part on that family counts at most 100,000.
     - `tv-covered.txt` does not change, and `docs/naming.md` takes item 4's sentence.
     - It holds only if `review/M12-T5b`'s cycle of thirty and every block of C2-T1w's census lie within J_TV and S_TV. Otherwise C2-T1n stops for the architect.
   - **Without the fallback, `call.component` is not added.** No accepted method's block lies above item 2's bound, so the kind would have no input and no test that reaches it. Decision "C2-T1u", item 2's sentence for `docs/naming.md` is withdrawn with it.
2. **(b) What a method of a block above the bound gets: `REJECTED` with `FIXPOINT_BLOCK`, a code of the checker (C2-T1w).**
   - **The rule** (`docs/ownership.md`, the code's row and its paragraph; `docs/naming.md`, "Recursion and the order of definitions"). The blocks are those of the functions of S*'s methods, by the emitter's rule. For a block B:
     - n is the number of its functions;
     - R is the number of names of B's functions written in the text of B's functions, each occurrence once (a call, a repeat, a jump to a join function);
     - S is the number of statements of B's functions as the emitter writes them, each step once (a division step as the emitter counts it);
     - J = n × R.
     - B is within the bound when J / J_MAX + S / S_MAX ≤ 1, in integers J × S_MAX + S × J_MAX ≤ J_MAX × S_MAX.
     - A method of S* one of whose functions is in a block above the bound is `REJECTED` with `FIXPOINT_BLOCK`, and S* is computed again without it. Its callers are then outside S* by the existing rule (`UNKNOWN_EXTERNAL`).
     - Taking a method out removes functions and names, and puts no function newly in a cycle. So no block grows, and the rule needs no second round.
     - A function that is no block (a `def`, or a single `def ... partial_fixpoint`) is not judged here. Its length is its own, under `main`'s per-function limit, unchanged ("Deferred", row 12).
   - **Why these measures, and why they add.** What a block costs beyond its functions alone is its joint part. That part grows with the references among its functions, at a cost per reference that grows with the number of functions (the facts: 70 at 32 members, 461 at 128). The functions' statements share the block's one count, and they add linearly (the facts: 70,014, 84,752 and 99,738 at 0, 16 and 32 more statements a member, 128 members).
     - At one J, the shape with the most functions costs the most (the facts). So the cycle builder, with one reference a function, is the worst case at the J end.
     - A bound by the methods of a component (decision "C2-T1u"'s unit) misses both measures. A component of few methods can hold a block of many functions (loops and joins in a cycle), or many references.
   - **The constants J_MAX and S_MAX** are constants of the checker's code (the emitter reads them from it), each a power of two, set by C2-T1w's measurement:
     - *What is counted:* the package build, cold, at the default count. The count is that of the block's command as the build runs it, elaboration and compilation. A probe reads it, and the probe must agree with the build's outcome at two sizes of the note's cycle builder: 128 members build, 192 do not (the facts).
     - *J_MAX:* the largest power of two at which the note's cycle builder at J = J_MAX (one call a member, the statements the member has) counts at most 100,000, half the default count.
     - *S_MAX:* the largest power of two at which a block of two functions that hold S_MAX statements in all (one long, one of a few statements, each within the per-function limit) counts at most 100,000. It is measured in the plain step and in the division step.
     - *The family,* on the line J / J_MAX + S / S_MAX = 1, at its two ends and its middle:
       - calls to the first, the last and spread members;
       - eight parameters, and members with a heap state;
       - a join function in the cycle, and a loop in the cycle;
       - a block inside one method (a loop whose merges lead back to its repeat);
       - at each end, two calls a member at the same J.
     - *The family's test:* every shape counts at most 100,000. If one does not, the constant at that end steps down one power of two, and the family is measured again.
     - *Why half:* the count depends on a block's shape beyond the two measures (the facts: 35 against 160 a reference at 64 members, by the callee's place). The probe and the build already differ at 192. A shape that no one measured must still build. This is the margin of `docs/ir-spec.md` 3.5's nesting, 32 of the 65 levels Lean takes.
     - *The probe's estimate,* not the constants: J_MAX 16,384 or 8,192 (the cycle of 128 counted 70,014 in the probe, and more in the build); S_MAX 2,048 or 4,096.
   - **The checker's counts and the emitter's check.**
     - The checker computes each block's n, R and S from the IR alone, since `frontend/own` may not read `frontend/emit`. It does so by the emitter's rule exactly, or by an upper bound that the note proves and that changes no measured verdict (the census).
     - The emitter checks each block it writes against the checker's counts. A block whose own counts are larger is an internal error (`EmitException`) that names its first function, never a model: the form of "Names", two implementations of one rule with one compared to the other.
     - So every caller of the checker reads one verdict, and no model of a block above the bound is written, whatever error the copy of the rule has.
   - **Reasons.**
     - *It answers the stop by what the stop measured.* The model fails at 256, not the part, so the bound must be the model's. A part bound above the model's point still leaves models that do not build. One below it withholds theorems that the model allows.
     - *By construction.* Two counts read from the block's text bound what the block adds, each measured at its worst measured shape, and the margin covers shapes outside the family. No document-wide number is read.
     - *No input gets a model of a block that fails to build without a reason code.* Above the bound the checker refuses, with the code in the manifest. Within it, the measurement and the margin hold. A wrong copy of the rule stops the emitter before a model is written.
     - *It keeps the planned scope.* Every measured input lies within the bound, as the census shows; C2-T1w stops if one does not. On `main`, validation ends at cycles of thirty (`docs/reviews/M12-S7.md`, O3), and the bound holds the note's cycle builder at 32 members or more, or C2-T1w stops.
     - *What it narrows.* Models of blocks between the margin and Lean's own limit are refused where `main` writes them: for example the note's cycle builder from about 128 to about 190 members, if J_MAX is 16,384. No measured input lies there, none of them validates on `main`, and a shape that no one measured can fail there with no reason code. The person may ask for another margin. No rule of the kinds that need the person changes, and C2-T6 lists the refusal.
     - *The trust argument holds whole.* The rule only refuses, and a `REJECTED` method promises nothing (`assumptions.md` section 4). `soundness.md` 3.4's form of recursion is unchanged. The promise lists no reason codes (`same-behavior.md` names some, as examples). Nothing of `lean/AchatesProof/TvCheck/**`, `lean/AchatesExec/**` or the build's configuration changes.
     - *The checker, not the emitter.* The verdict must be in the manifest: one answer for every caller, and callers follow by S*. A refusal by the emitter would leave `ACCEPTED` entries with no model, and would refuse the whole document.
   - **Not chosen.**
     - *The writer's form for call cycles:* a promise round (decision "C2-T1u", item 1 (c); "Deferred", row 11).
     - *An option in `Funs` that raises the count:* a count changes, which is forbidden (PLAN §11.6).
     - *A refusal of the document, as the analysis's limits are:* narrower. Every other method of the document loses its model, and no code says why.
     - *J alone:* the block's statements share its count (the facts).
     - *A bound at the default count without a margin:* the probe and the build already differ at 192, and an unmeasured shape would fail with no reason code.
     - *An upper bound by the methods of a component, without the emitter's blocks:* a long method with many loops, or with one loop and many tests, would be refused for blocks it does not have.
   - **What it does not give.** A function's own length past Lean's limits stays `main`'s per-function stance: an elaboration error of the build, never a wrong model. This holds in a block or alone (`docs/notes/emitter.md`, "Limits", whose remedy is a body split into a chain of definitions). It is "Deferred", row 12: refusing such a method or splitting its body is a choice about coverage.
3. **(c) C2-T1n's acceptance and the order.**
   - **The acceptance.** Every item of its entry stands but the call-cycle items, which read:
     - *The bound for call cycles.* The note states, per command and per theorem, which block each reads; none reads more than one. On the note's cycle builder at 10, 20 and 30 members and at the largest member count within C2-T1w's bound, and on item 2's family at that bound, it gives each declaration's count. The largest count per declaration at any of these sizes is at most its count at the bound. Every count at the bound is at most 100,000, or item 1's fallback applies, with its bound measured the same way.
     - *Above the bound.* On the next size of the note's builder above the bound, every member is `REJECTED` with `FIXPOINT_BLOCK` and has no record in `Tv`, and `bash scripts/tv-check.sh` passes on the package.
     - *`TvEmitter`'s test* holds a block at the bound with a caller, and it has a theorem. With the fallback, it also holds a block at J_TV and S_TV and one past it, each with a caller.
     - *The census* is C2-T1w's, and C2-T1n reads it. Only the fallback adds one of its own, for J_TV and S_TV.
     - *The real size stands:* the six units of `bash scripts/gen-step.sh --count 50 --seed 20261116` under the generated row's `tv`, every unit ok with 0 failures. So do the list bound, no regression, the patches, the sets and the gate.
     - *The head:* C2-T1k, C2-T1s and C2-T1w. C2-T1n merges `main` once C2-T1w is on it, before any measurement at the bound or at the real size.
   - **Its stops.** Decision "C2-T1u"'s added stop is replaced: if a declaration of the cycle part counts more than 100,000 at the bound, and item 1's fallback cannot hold `review/M12-T5b`'s thirty and the census, the task stops for the architect. Its other stops stand. No bound is chosen in the task but by items 1 and 2's rules.
   - **The reviewer.** `review/M12-T5b` at its cycle of thirty. `review/M12-T5d`'s steps 8, 9, 10 and 12 at their sizes before the cut. The cycle part at the bound, in a set of the reviewer's, and the fallback's kind at its bound and one past it if it applies. Decision "C2-T1u"'s set at 256 and 257 methods is not made.
   - **Paths:** unchanged (decision "C2-T1m", item 1 (e)). `TvEmitter`'s kind and `docs/naming.md`'s sentence come only with the fallback.
   - **Until C2-T1w is on `main`,** C2-T1n works on cycles that build: the note's builder at 128 members or fewer (the facts), its design, and its stages. It merges after C2-T1w.
   - **The order.**
     - `ops/finish C2-T1v`.
     - At once: C2-T1w (builder-trusted on the strong tier; then a builder's session for `docs/fixture-format.md`'s row; then the reviewer; `ops/finish -r C2-T1w`). C2-T1n resumes on its branch at the same time, merging `main` first.
     - C2-T1x (the test writer, then triage's goldens) starts when C2-T1w is on `main`. It merges after C2-T1n, merging `main` first, so that its packages' `tv` runs with C2-T1n's capacity.
     - C2-T1l runs after C2-T1n, C2-T1w and C2-T1x, with the rest of its list ("The measured tree": every product change merges before step 1's run).
4. **The fallback's sentence.** `docs/naming.md` takes it word for word, only if item 1's fallback applies, as a paragraph of its own after the paragraph that begins "**Translation validation (M12-T5d).**". The builder writes the two numbers.
   > A method one of whose functions is in a block above the validation's bound (`TvEmitter`'s J_TV and S_TV, by the form of the bound of "Recursion and the order of definitions") has the construct kind `call.component`, which the covered set does not hold (decision "C2-T1v").
5. **What else changes.**
   - `plan/C2-tasks.md`: C2-T1n's entry; the entries C2-T1v, C2-T1w and C2-T1x; the summary's rows; "Order", items 5a and 5b; C2-T1l's dependencies; C2-T6's limitations (`FIXPOINT_BLOCK`; `call.component` only with the fallback); "Deferred", rows 11 (amended), 12 and 13.
   - `STATUS.md`: the task list.
   - **No rule of the promise package, of `lean/AchatesProof/TvCheck/**`, of `lean/AchatesExec/**`, of the build's configuration or of "Rules that bind every task here" changes.**
     - C2-T1w is a trusted repair of the defect that C2-T1n's stop record found, opened by the architect as decision "C2-T1r" opened C2-T1s, and it merges by `ops/finish -r`.
     - So nothing goes under "Needs a human", and the person does not approve before C2-T1n resumes.
   - **Nothing is loosened.** No count, chunk, timeout, heartbeat, budget, comparison or input count changes. J_MAX and S_MAX are new bounds that refuse. The margin tightens, and the replaced 256 never held.

## C2-T1y — the form and constants of the `mutual` block bound after C2-T1w's census stop: the bound counts what the block's one command grows with, by three measures of its text (J, its functions times the references among them; N, its nodes, each step and each expression node once; Q, the sum over its functions of their steps squared), J / J_MAX + N / N_MAX + Q / Q_MAX ≤ 1, with no weight per kind, each constant a power of two set at its own end by the costliest measured kind, on the package build at half the default count; decision "C2-T1v"'s S is withdrawn, because its end measured one function's own length and it does not count expression nodes; the stopping block counts 18,451, the ten highest blocks of M3-T4a's whole RandomFlow census build at 15,393 to 23,325, and the whole census lies at most 0.537 at the estimated constants; C2-T1w resumes, its census runs to its end over every input before any stop; the order is unchanged; no rule of the promise package, the check, the semantics, the build's configuration or the plan's binding rules changes, nothing waits for the person (2026-11-20, architect)

**The facts** (read on `3cc35a079`, `Merge C2-T1v`, and on branch `C2-T1w` at `1d1b06b40`, its stop. Measured on lane L, cores 8 to 11, this container 16 GB: heartbeat counts, which are deterministic, and package builds, with C2-T1w's counter; no gate or timed run beside. Every command, count and checksum: `docs/notes/c2-t1y.md`.)
- **C2-T1w's stop** (`git show C2-T1w:docs/notes/c2-t1w.md`, "Stop required by entry item 1"). `review/M3-T4a`'s deep input `random 0 1500 9`, at seed 152 with tricky names, holds a block of n 40, R 119, S 472. It scores 1.212 at the candidates J_MAX 16,384 and S_MAX 512, and the census stopped there. The counter counts elaboration and every compiler branch of the block's command, and it agrees with the package builds of the cycle builder at 128 members (76,468, builds) and 192 (200,001, fails).
- **The stopping block counts 18,451** (elaboration 14,727), and its package builds (the note, section 1).
- **M3-T4a's RandomFlow inputs, whole** (the note, section 2). The four ranges its `--deep` queues, each seed with tricky names false and true: 12,200 documents and 17,770 blocks. The emitter refuses none, and C2-T1w's 995 rows agree exactly. At C2-T1v's candidates, 27 blocks lie above, all in nine-method documents. The largest: n 41, R 129, J 5,289, S 549, longest function 122 steps. The ten highest by C2-T1v's score (1.073 to 1.374) were built: they count 15,393 to 23,325, at most 23.3 % of the 100,000 the constants are set at.
- **C2-T1v's S end is one function's own length** (the note, section 3). 1,024 division steps in one function count 122,660 as a lone `def`. As one self-recursive `partial_fixpoint` function, which is no block and which the rule does not judge, they count 149,656. In C2-T1v's two-function block they count 149,835. The same steps spread over a cycle count 32,110 over 16 functions and 44,880 over 64. Within one function the count grows faster than the steps; across functions, steps add linearly.
- **Kinds of step in one function** (the note, section 4: the long function of a two-function block). At 512 steps: plain `let` 4,819; a call 39,104; a division 41,440 (C2-T1w); a divisor check 58,920. 256 nested `if`s count 26,947. 512 statements of 32 additions each fail with `maximum recursion depth reached in the code generator`, and so does a lone `def` of them: one function's own length.
- **Expression nodes count as steps do, and S misses them** (the note, section 5). Spread over a cycle of 16 functions, statements holding 16,128 to 16,384 additions in all count 95,093 to 100,070, written as 256, 512 or 2,048 statements. Other operations (shifts, long multiplications through conversions, long comparisons) count 58,332 and 58,036 at 21,744 nodes. That is 2.1 to 2.9 a node, by kind and by depth alike. Under C2-T1v's form, the 256-statement shape scores 0.64 and counts 95,093: with twice its nodes, which the IR allows, a block within that form would exceed the default count.
- **Two shapes just above the amended candidate line** (the note, section 6; J_MAX 16,384, N_MAX 16,384, Q_MAX 262,144). A cycle of 90 with expression nodes (score 1.073) counts 61,812. A cycle of 73 with nodes and 290 divisor checks in one function (1.087) counts 62,617.
- **The operator and the person.** The capacity is wanted back without narrowing. The person to the operator, 2026-10-31 about 00:15 -0700: "follow high confidence recommendation. Try to keep the planned scope and not narrowing."

**Decided.**
1. **(a) The form: three measures of the block's text, and no weight per kind.**
   - **The measures.** The blocks are those of decision "C2-T1v", item 2: the functions of one `mutual ... end` of `Funs`, by the emitter's rule. For a block B:
     - n, R and J = n × R are item 2's: each occurrence of a name of B's functions in their text counts once (a call, a repeat, a jump to a join function).
     - N is the number of nodes of B's functions as the emitter writes them. Each step counts once (a division step and a divisor check as the emitter writes them). So does each node of the expressions a step writes: an operation, a local, a constant, the name of a function called, and each argument of a call or of a jump.
     - Q is the sum over B's functions of s × s, where s is the function's steps as N counts them.
     - B is within the bound when J / J_MAX + N / N_MAX + Q / Q_MAX ≤ 1. In integers: J × N_MAX × Q_MAX + N × J_MAX × Q_MAX + Q × J_MAX × N_MAX ≤ J_MAX × N_MAX × Q_MAX, computed exactly (a count past the integer type is above the bound).
   - **What stands of decision "C2-T1v", item 2.** S and S_MAX are withdrawn, and the three measures replace them. Everything else stands:
     - `FIXPOINT_BLOCK`: S* is computed again without the method, and its callers follow by the existing rule. Taking a method out grows no block, so there is no second round.
     - A function that is no block is not judged.
     - The checker computes the counts from the IR alone, by the emitter's rule exactly, or by an upper bound the note proves that changes no measured verdict.
     - The emitter checks every block it writes against the checker's counts. Now these are n, R, N and Q: a larger count of its own is an `EmitException` naming the block's first function.
     - The margin, the trust argument, and "What it does not give".
   - **Why these three.** Each is what the facts show the block's one count grows with.
     - *J* is the joint part, as decision "C2-T1v" measured it: references among the functions, each costing more as the block grows. Its worst shape is the cycle builder at the most functions.
     - *N* is what the functions' text costs, linear across functions, in steps and expression nodes alike (2.1 to 2.9 a node). S counted steps only. A block of few statements with large expressions lay within S's bound and could exceed the count (the facts): a model that fails without a reason code, the aim's case.
     - *Q* is what a function's length costs beyond linear: in a chain, each later step costs more. That cost stays within the function: the same 1,024 steps count 149,835 in one function and 32,110 spread over sixteen. S carried this cost at its end. So S_MAX was set by one function's own length, which the rule does not judge alone, and spread steps were charged as if they formed one function: the census's blocks scored up to 1.374 and counted 23,325 at most. A function's steps squared bound the sum of its steps' depths, whatever its shape, so Q holds a nested `if` and a chain alike.
     - *They add*, as the two shapes above show: about 62,000 at a score of 1.08.
   - **No weight per kind.** Each step, node and reference counts once, and each constant is set at its end by the costliest measured kind.
     - Every census block lies at most 0.537 unweighted. Weights would admit only long functions of cheap steps, and no measured input has one.
     - A weight needs the checker to classify every step as the emitter writes it: a finer second copy of the rule, where an upper bound now suffices. With each constant set at the costliest kind, the unweighted count bounds any weighted one.
     - A mixture's count depends on the order of the kinds in a chain, which a weight cannot see. The family measures a mixed chain instead.
   - **How the constants are set.** C2-T1w sets them, item 1, by decision "C2-T1v", item 2's rule, unchanged: constants of the checker's code, which the emitter reads; each a power of two; measured by the counter that agrees with the build at 128 and 192 members, on the package build, cold, at the default count; at most 100,000, half the default count.
     - *J_MAX:* as before. The largest power of two at which the note's cycle builder at J = J_MAX counts at most 100,000. C2-T1w measured 16,384: 128 members count 76,468, and 181 members count 179,739.
     - *N_MAX:* the largest power of two at which a cycle of 16 functions, holding N_MAX nodes in all, evenly, in statements of one kind of operation, counts at most 100,000. The kinds: int arithmetic; long arithmetic through conversions; shifts and bit operations; comparisons. Each at chains of 8, 32 and 63 operations a statement; the costliest sets it. The facts estimate 16,384 or 32,768.
     - *Q_MAX:* the largest power of two at which a block of two functions counts at most 100,000, one function holding ⌊√Q_MAX⌋ steps of one kind in a chain, the other a few steps. The kinds: plain; division; call; divisor check; nested `if`; and a chain repeating the four binding kinds in turn. The costliest sets it. The facts estimate 262,144 (512 steps; divisor checks 58,920; 1,024 division steps 149,835).
     - Each end holds the other measures as its shape has them (the J end's own nodes, the N end's references and steps), so it tests its end conservatively.
     - *The family,* on the face J / J_MAX + N / N_MAX + Q / Q_MAX = 1 at the constants:
       - the three ends, the midpoint of each edge, and the centroid;
       - decision "C2-T1v"'s shapes, each placed on the face: calls to the first, the last and spread members; eight parameters, and members with a heap state; a join function and a loop in the cycle; a block inside one method; two calls a member at the J end;
       - the two shapes of the facts.
     - *The family's test:* every shape counts at most 100,000. If one does not, the constant with the largest share in that shape steps down one power of two, and the family is measured again.
   - **What the estimates give,** not the constants:
     - M3-T4a's whole census lies at most 0.537; C2-T1v's form scored 1.374. A step down of any one constant leaves it at most 0.860; two steps leave it at most 0.912, except J_MAX and N_MAX both stepped (1.023).
     - The note's cycle builder lies within at about 120 members (C2-T1v's candidates: 79), and `review/M12-T5b`'s thirty at about 0.08.
     - C2-T1w's other measured inputs (largest J 988 and S 150) score lower than under C2-T1v's form: the two forms differ in S / 512 against N / 16,384 + Q / 262,144, which is no larger while N is at most 16 times the block's steps and no function holds more than 256 steps.
   - **What it does not give.**
     - J's constant is set by the cycle builder, where the count grows fastest with n. The ten built census blocks count 34,128 to 44,093 for each unit of score (20,596 at 0.537). So blocks of that shape are refused well below the count. A finer J would admit them, but no measured input needs it, and it would need its own end and family.
     - One function's own length stays "Deferred", row 12, alone or in a block. In a block, Q and N refuse it before its build fails.
   - **Reasons.**
     - *A block is refused by what its count grows with.* Each measure follows a growth the facts measured. The constants are set by the measured rule at the margin of decision "C2-T1v", so a refusal follows the block's own count, within the family's spread and the margin.
     - *Every measured block lies within it.* All of M3-T4a's RandomFlow inputs are within at the estimates, and so is every input C2-T1w measured. C2-T1w measures them again at its constants, with the rest, and stops if one is not (item 2).
     - *By construction.* The three counts come from the block's text, and no document-wide number is read. The worst measured shape at each end, a family on the face, and the margin cover what the measures do not see.
     - *Nothing is loosened.* The margin, the counter, the family's test and its step are decision "C2-T1v"'s. The candidates were never installed, and `main` has no bound: every block's model is written today, so the rule only refuses. The form now counts expression nodes, which C2-T1v's did not.
     - *The trust argument holds whole*, as decision "C2-T1v", item 2 states it: the rule only refuses, and a `REJECTED` method promises nothing.
   - **Not chosen.**
     - *C2-T1v's form with other constants.* At J_MAX 32,768 the stopping block still scores 1.067 (C2-T1w's note), and S_MAX 1,024 is ruled out (147,653 at the division end). It would still miss expression nodes.
     - *C2-T1v's form with a weight per kind on S.* It would hold the stopping block (about 0.70 with plain steps 1 and division 4). But S_MAX would still be set by one function's own length, and nodes would still be missed.
     - *Another margin:* it is the person's to set, and no input needs it.
     - *The checker building the block to measure it:* the checker would run Lean, and the bound would not be a rule of the block's text.
     - *Reducing or exempting a review set's inputs:* forbidden.
     - *No bound:* models that fail to build without a reason code would remain.
2. **(b) C2-T1w's item 1 after the amendment, and its acceptance.**
   - **The counter** is done (C2-T1w's note) and unchanged.
   - **The constants** by item 1 above: each end, then the family, a table per shape with each count.
   - **The census**, by the note's text counter (n, R, N and Q per block, as `docs/notes/c2-t1y.md` counts them, or by the emitter's own count), over every input. It runs to its end and does not stop at the first block above the bound. The inputs:
     - the fixtures' goldens and the regression models;
     - the generator step's six units (`bash scripts/gen-step.sh --count 50 --seed 20261116`), and the generator's size bounds, read from its code;
     - every review set that writes a model, at its `--deep` inputs. They are listed by a grep the note states, over `tests/fixtures/review/*/run.sh` and their `tools/`, with each set's inputs and count. Among them: M3-T4a's four RandomFlow ranges, M2-T3b's random inputs, the M12 generators, and `review/M12-T5b`'s cycle;
     - C2-T4's seven libraries.
   - **Its stops.** The task writes each for the architect and changes no constant, margin, set or rule:
     - the bound does not hold the note's cycle builder at 32 members;
     - the census lists a block above the bound. Each such block is listed with its own count by the counter, and whether that count is over 100,000;
     - a family shape stays over 100,000 only at constants that put a census block above the bound;
     - the checker's upper bound of a count puts above the bound a census block that the text counter puts within;
     - a golden would move.
   - **Item 2's design** adds how the checker computes N and Q from the IR (exactly, or by an upper bound the note proves), and the emitter's check of n, R, N and Q per block.
   - **Item 3** tests each of the three ends and one past it. `docs/naming.md` gives the three constants, why, and their measurement.
   - **Item 4:** the reviewer's sets hold each end at the bound and one past it.
   - **The acceptance's census:** every block of item 1's census within the bound by the checker's counts, and the checker's counts at least the text counter's. The other items stand.
3. **(c) The order.**
   - `ops/finish C2-T1y`.
   - Then C2-T1w resumes at once on its branch: builder-trusted on the strong tier, merging `main` first. Its stop note stays, and a section "Resumed by decision C2-T1y" follows it. Then a builder's session for `docs/fixture-format.md`'s row, then the reviewer, and `ops/finish -r C2-T1w`.
   - C2-T1n goes on as "Order", item 5a, says. It works on cycles that build, and it merges `main` once C2-T1w is on it, before any measurement at the bound or at the real size. Its cycle items read the bound as amended here:
     - a block within it is one part, with at most √J_MAX functions, as before (R ≥ n, so n × n ≤ J ≤ J_MAX);
     - the cycle builder's largest size within the bound, and the family at the bound, are C2-T1w's;
     - the fallback's constants are J_TV ≤ J_MAX, N_TV ≤ N_MAX and Q_TV ≤ Q_MAX, by the same rule and form, and they must hold `review/M12-T5b`'s thirty and every block of C2-T1w's census.
   - C2-T1x starts when C2-T1w is on `main` (the ends of the three measures among its fixtures), and it merges after C2-T1n. C2-T1l runs after all three. No task is opened.
4. **The fallback's sentence** (decision "C2-T1v", item 4) reads, if the fallback applies, word for word:
   > A method one of whose functions is in a block above the validation's bound (`TvEmitter`'s J_TV, N_TV and Q_TV, by the form of the bound of "Recursion and the order of definitions") has the construct kind `call.component`, which the covered set does not hold (decision "C2-T1v").
5. **What else changes.**
   - `plan/C2-tasks.md`: this entry (C2-T1y); C2-T1w's entry (items 1 to 4 and the census's acceptance); C2-T1n's entry where it reads C2-T1w's bound and the fallback; C2-T1x's fixtures; the summary's row; "Order", item 5a.
   - `STATUS.md`: the task list.
   - `docs/notes/c2-t1y.md`: the measurements.
   - **No rule of the promise package, of `lean/AchatesProof/TvCheck/**`, of `lean/AchatesExec/**`, of the build's configuration or of "Rules that bind every task here" changes.** The form of the bound is a rule of the checker (`docs/ownership.md`, `docs/naming.md`), which C2-T1w writes and the reviewer reviews; the promise lists no reason codes.
     - So nothing goes under "Needs a human", and the person does not approve before C2-T1w resumes.
   - **Nothing is loosened.** No count, chunk, timeout, heartbeat, budget, comparison or input count changes, and no review set's input is reduced. The margin and the family's test are decision "C2-T1v"'s, and the new measures only refuse.

## C2-T1z — the `mutual` block bound after C2-T1w's full census stop: the bound counts a fourth measure, P, each function's binds times its nodes, and Q's constant is set by pure steps alone, J / J_MAX + N / N_MAX + Q / Q_MAX + P / P_MAX ≤ 1 at J_MAX 16,384, N_MAX 16,384 (its end now also in one function), Q_MAX 8,388,608 and P_MAX 1,048,576, the four ends measured; every block of C2-T1w's recorded census lies within, at most 0.669 (the stopping block 0.400), and stays within after one step down of any one constant; C2-T1w's census does not run again, it measures the family's remaining shapes, then its design; the order is unchanged; no rule of the promise package, the check, the semantics, the build's configuration or the plan's binding rules changes, nothing waits for the person (2026-11-20, architect)

**The facts** (read on `1fae62f64`, `Merge C2-T1y`, and on branch `C2-T1w` at `a117f3996`, its full-census stop. Measured on lane L, cores 8 to 11, this container 16 GB: package builds with C2-T1w's counter, calibrated on two of its rows (4,762 and 60,659, equal), and C2-T1w's recorded census read again; no gate or timed run beside. Every command, count and checksum: `docs/notes/c2-t1z.md`.)
- **C2-T1w's stop** (`git show C2-T1w:docs/notes/c2-t1w.md`, "Resumed stop" and "Census at its end after C2-T1y"). The census ran to its end: 19,845 block occurrences, among them the four RandomFlow ranges whole, every other input family and C2-T4's seven libraries. One lies above the candidates J_MAX 16,384, N_MAX 32,768 and Q_MAX 262,144: `review/M12-T7k/run.sh` line 141, `honest mixed mixed` (`tools/gen_ir.py mixed`), an existing deep input whose two methods the checker accepts today. n 3, R 13, J 39, N 2,750, function steps 427, 285 and 5, Q 263,579 (Q's share 1.0055, score 1.092). Its own package build passes at 13,519. The next power of two for Q is ruled out by the end: 724 divisor checks count 116,234.
- **The stopping block is mostly pure steps** (the note, section 1). 571 of its 717 steps are pure `let`s (an addition, or a copy of a division's result). Its other 146 steps are binds, divisor checks written as statements, `if` heads, tail calls and a terminal.
- **A pure step costs a fraction of a bind** (the note, section 2). The long function of a two-function block, at 512 steps: plain `let`s count 4,762, divisor checks 60,659. Their quadratic terms differ 49 times. Live chains of pure `let`s count at most 67,939 at 2,896 steps (Q 2^23), over all four expression kinds; at 4,096 steps (2^24) one kind counts 105,835 and fails with `maximum recursion depth reached in the code generator`. So decision "C2-T1y"'s Q, set by the costliest kind, charges each pure step as a divisor check. Its reason for no weight ("Weights would admit only long functions of cheap steps, and no measured input has one") no longer holds: the stopping block is one.
- **A bind costs by the nodes of its function** (the note, section 4). With b_f a function's steps that are not pure `let`s, a first form, Σ s_f × b_f, misses it: 240 unary conversion chains and 250 divisor checks in one function score 1.054 on it and count 169,593. Per unit of P = Σ b_f × N_f, the shapes of that section and the stopping block count within one band, 0.040 to 0.077 displayed heartbeats a unit. P's end: at 2^20 the costliest kinds count 79,410 (unary chains and checks) and 79,019 (checks alone); at 2^21, 156,879 and 152,532.
- **N in one function reaches the code generator's recursion limit** (the note, section 3). C2-T1w's N end spreads the nodes over a cycle of 16. Held by one function, every kind of C2-T1w's builds at N 16,384 (at most 45,264). At 32,768, statements of 8 additions and chains of unary conversions fail with the emitter's own `maxRecDepth` 16,384; the unary chain builds at 16,350 and fails at 17,370. C2-T1y's form held one function's steps to 512 by its Q, and so its nodes; a larger Q constant needs N to hold them.
- **The face of the four measures** (the note, section 5). At J_MAX 16,384, N_MAX 16,384, Q_MAX 8,388,608 and P_MAX 1,048,576, nine rows of the note and twelve of C2-T1w's lie at or above the face and count at most 91,636. The stopping block's own loop pattern, at a score of 1.030, counts 44,961.
- **C2-T1w's census, read again** (the note, section 6). Every block of `census.json` under the four measures, with P bounded by the longest function's steps times N, and counted by text for the one block that bound puts above. The highest is 0.669 (a RandomFlow block, an upper bound); the stopping block is 0.400. One step down of any one constant leaves the census at most 0.956.
- **This is the second census in a row whose only input above the bound builds far below the target:** 18,451 at C2-T1y's stop, 13,519 here, of 100,000. Both stops came from the one fact above: a constant set at the costliest kind charged cheap steps at that kind's cost.
- **The operator and the person.** The capacity is wanted back without narrowing, and a form that the next census can stop again for an input that builds far below the target is not wanted. The person to the operator, 2026-10-31 about 00:15 -0700: "follow high confidence recommendation. Try to keep the planned scope and not narrowing."

**Decided.**
1. **(a) The form: four measures, each with its own constant at its own end.**
   - **The measures.** The blocks, n, R, J = n × R and N are decision "C2-T1y", item 1's. Q = Σ s_f² is unchanged, its constant now set by pure steps. P is new:
     - a step of a function is *pure* when the emitter writes it as `let <name> := <e>` with no `←` in it. Every other step is in b_f: a bind (`let x ← …`), an action written as a statement (a divisor, null or index check), an `if` or `else if` head, a call, and a terminal;
     - N_f is the function's nodes as N counts them, so N = Σ N_f;
     - P = Σ over B's functions of b_f × N_f.
     - B is within the bound when J / J_MAX + N / N_MAX + Q / Q_MAX + P / P_MAX ≤ 1. The comparison is computed exactly in integers over the product of the four constants; a count past the integer type is above the bound.
   - **What stands of decisions "C2-T1v", item 2, and "C2-T1y", item 1.** `FIXPOINT_BLOCK`; S* computed again without the method, its callers following by the existing rule; no second round, because taking a method out removes functions and grows no function's steps, nodes or b. A function that is no block is not judged. The checker computes every count from the IR alone, by the emitter's rule exactly or by an upper bound the note proves that changes no census verdict. The emitter checks every block it writes against the checker's counts, now n, R, N, Q and P (or each function's b and N_f): a larger count of its own is an `EmitException` naming the block's first function. The margin, the trust argument and "What it does not give" stand.
   - **Why four.** Each follows a growth the facts measured:
     - *J*, the joint part, as decision "C2-T1v" measured it;
     - *N*, the functions' text, linear across functions. It also bounds one function's depth: a function's nodes are its operations and their operands, and the code generator's recursion limit follows its operations;
     - *Q*, the pure steps' growth within one function;
     - *P*, the binds' growth within one function. A bind costs by the size of the function it lies in, whatever the order. Each bind's cost is bounded by its function's nodes, so b_f × N_f bounds the sum, and it holds a bind's cost against pure steps, expressions and other binds alike. N_f ≥ s_f and ≥ b_f, so P bounds Σ s_f × b_f and Σ b_f² too.
   - **No weight per kind, still.** Each step, node, reference and bind counts once in each measure, and each constant is set at its end by the costliest measured kind of its class. The line between the two classes is the text's (`←`, a statement, a head, against `let … :=`), which the checker can compute. A weight would be a fifth constant with no end of its own.
   - **The constants,** each a power of two, set by decision "C2-T1v", item 2's rule unchanged: constants of the checker's code, which the emitter reads; measured by C2-T1w's counter on the package build, cold, at the default count; each end at most 100,000, half the default count. The four ends are measured (C2-T1w's note and this decision's), so C2-T1w does not measure them again. The family's test (item 2) can step a constant down, never up.
     - *J_MAX 16,384:* the note's cycle builder at J 16,384 counts 76,468; at 32,761 it counts 179,739 (C2-T1w).
     - *N_MAX 16,384:* the end now has two placements, the cycle of 16 (C2-T1y's) and one long function of a two-function block (new), each in statements of C2-T1w's four kinds at 8, 32 and 63 operations, and in chains of unary conversions. At 16,384 every one builds, the cycle at most 48,697 (C2-T1w) and one function at most 45,264. At 32,768 one function fails in two kinds.
     - *Q_MAX 8,388,608 (2^23):* a two-function block whose long function holds ⌊√Q_MAX⌋ pure steps of one kind (plain, long, bits, cmp: live chains). The costliest counts 67,939; at 2^24 the next fails or counts 100,677.
     - *P_MAX 1,048,576 (2^20):* a two-function block whose long function is the largest of its kind with P ≤ P_MAX. The kinds: divisor checks; divisions; array loads; and unary chains with 60, 120 or 250 divisor checks spread. The costliest counts 79,410; at 2^21, 156,879. C2-T1w's 512-step kinds, the call and the four binding kinds in turn, lie below at P under 2^20.
     - *Why powers of two still:* it is decision "C2-T1y"'s own choice, kept on the facts. Each end lies between two powers with a clear gap: 79,410 against 156,879; 67,939 against a failure; 76,468 against 179,739; a build against a failure. The census lies at most 0.669, so a finer constant would buy no input and would need an end measured at it. The family's step stays one halving, against which the margin below is stated.
   - **The family,** on the face J / J_MAX + N / N_MAX + Q / Q_MAX + P / P_MAX = 1 at these constants. Every shape counts at most 100,000 and builds; if one does not, the constant with the largest share in it steps down one power of two, and the family is measured again (decision "C2-T1v"'s test, unchanged). A shape measured at or above the face stands as measured. Those are the note's nine rows (scores 1.009 to 2.127) and C2-T1w's twelve (1.043 to 2.059), all at most 91,636 (the note, section 5). The remaining shapes are C2-T1w's (item 2).
   - **The margin: every block of the census lies at most 0.669, and at most 0.956 after one step down of any one constant.**
     - The 0.669 is an upper bound: it takes every step of the RandomFlow blocks as a bind. The stopping block lies at 0.400 by its exact count. Taken alone, each constant can step down to J 8,192, N 8,192, Q 524,288 or P 524,288 before a census block leaves the bound.
     - *Why this margin suffices.* The constants can still move only by the family's step. The ends are measured with each class's costliest kind, and the shapes on the face count at most 91,636. So one step is the most the facts make likely, and the census holds it whichever constant takes it.
     - Two steps would put an upper bound above 1 if they fall on J and N, J and P or N and P, or twice on one of J, N and P. Item 2 says what C2-T1w does then: the exact count first, a stop only if it is above.
   - **What it gives.**
     - *A block is refused only where its own build could exceed the target by the measured rule.* Each constant is the largest power of two whose end's costliest kind stays within the target, and the next power exceeds it or fails, in each of the four classes. So a block above the bound has measures at which a block of the costliest measured kind of a class counts past the target within one power of two.
     - *The refusal tracks the count.* At the bound, the ends count 45,264 to 79,410, and the stopping block's own pattern 44,961. Under decision "C2-T1y"'s form, the stopping block was refused at 13,519.
     - *No input that builds today is refused.* The census holds every input the plan names, and every block lies within, with the margin above. The census does not run again: its recorded counts decide (item 2).
     - *The next census:* none is planned before C2-T1l. The fixtures C2-T1x writes are built to the rule. The census's highest blocks are now within 0.669 by an upper bound, against decision "C2-T1y"'s 1.092 for a block that counts 13,519.
   - **What it does not give.**
     - J's constant is set by the cycle builder, as decision "C2-T1y" states.
     - A divisor check on a constant, an `if` head and a terminal count in b at the costliest bind's cost; no measured block needs them finer.
     - One function's own length stays "Deferred", row 12. In a block, N, Q and P refuse it before it fails at every measured end; a lone `def` is not judged.
   - **Not chosen.**
     - *Decision "C2-T1y"'s form with Q_MAX not a power of two* (the largest divisor-check chain within the target, between 512 and 724 steps). The stopping block would lie near 0.7. But a pure step would stay charged at a divisor check's cost, 49 times its own, so a long function of arithmetic would be refused at a tenth of the target: the case the operator does not want.
     - *Σ s_f × b_f for P:* it misses binds among large expressions (169,593 at a score of 1.054).
     - *A weight per kind on Q:* the same split, with a weight that no end measures.
     - *Dropping Q* (one function's length is row 12). Q also carries two functions' costs into the block's one count, and pure chains past 2^23 exceed the target in a block.
     - *N_MAX 8,192,* half the recursion depth. Every kind builds at 16,384 in both placements, the unary chain (one level a node) is measured at the end, and 8,192 would leave the census no room for a step of J.
     - *Another margin, the checker building the block, reducing or exempting an input, no bound:* as decision "C2-T1y" states.
2. **(b) C2-T1w's entry after the amendment.**
   - **The census does not run again.** C2-T1w reads its recorded census (`build/c2t1w/resumed/census.json` and the note's tables) at the final constants. n, R, J, N and Q are as recorded. P is bounded by the longest function's steps times N, and counted by text only for a block whose bound puts it above 1. At the decided constants that is only the stopping block, P 207,827. If the family steps a constant down, the census is read again the same way. A block that the bound then puts above is counted by text first: its document regenerated by its recorded command, and its own P and package build. Only a block above by its exact counts is a stop.
   - **The ends** are this decision's and C2-T1w's; C2-T1w does not measure them again. Its note records them by reference.
   - **The family's remaining shapes,** each placed on the four-measure face:
     - decision "C2-T1v"'s shapes not yet measured: a join function in the cycle, a loop in the cycle, and a block inside one method, each at the J end and with its long function at the Q end and at the P end;
     - eight parameters and heap state at the Q end (pure steps) and at the P end. C2-T1w's Q-8params and Q-heap score 0.996 and 0.994 under the four measures; scaled onto the face;
     - the J–P edge (C2-T1w's edge-JQ-refined scores 0.978; scaled onto the face). The N–P edge over the cycle is C2-T1w's edge-NQ (1.697, 87,111);
     - decision "C2-T1y"'s two shapes, placed on the face.
   - **Its stops.** It writes each for the architect and changes no constant, margin, set or rule:
     - the bound does not hold the note's cycle builder at 32 members;
     - a family shape counts over 100,000 or fails to build only at constants that put a census block above the bound by its exact counts (as read above);
     - the checker's upper bound of a count puts above the bound a census block that the text counter puts within. The stopping block lies above by b_f = s_f (1.16), so the checker must class its pure `let`s as pure;
     - a golden would move.
     - The stop "the census lists a block above the bound" is answered for the decided constants by this decision's reading (the note, section 6). It arises again only through the second stop.
   - **Item 2's design** adds how the checker computes each function's b and N_f from the IR: which statements the emitter writes as pure `let`s, exactly, or by an upper bound the note proves. It also adds the emitter's check of P.
   - **Item 3:** tests at each of the four ends and one past it. `docs/naming.md` gives the four constants, why, and their measurement (this decision's note).
   - **Item 4:** the reviewer's sets hold each of the four ends at the bound and one past it, and a bind-holding function of large expressions.
   - **The acceptance's census:** every block of the census within the bound by the checker's counts, P included. The checker's n, R, N and Q are at least the recorded census's. The checker's b and N_f are at least the emitter's own, by the emitter's check on every census input. The other items stand.
3. **(c) The order.**
   - `ops/finish C2-T1z`.
   - Then C2-T1w resumes at once on its branch: builder-trusted on the strong tier, merging `main` first. Its stop note stays, and a section "Resumed by decision C2-T1z" follows it. Then the family's remaining shapes, item 2's design, the build, a builder's session for `docs/fixture-format.md`'s row, the reviewer, and `ops/finish -r C2-T1w`.
   - C2-T1n goes on as "Order", item 5a, says. It works on cycles that build, and it merges `main` once C2-T1w is on it, before any measurement at the bound or at the real size. Its cycle items read the four measures:
     - a block within the bound is one part, with at most √J_MAX functions, as before;
     - the cycle builder's largest size within the bound, and the family at the bound, are C2-T1w's;
     - the fallback's constants are J_TV ≤ J_MAX, N_TV ≤ N_MAX, Q_TV ≤ Q_MAX and P_TV ≤ P_MAX, by the same rule and form. They must hold `review/M12-T5b`'s thirty and every block of C2-T1w's census, read as item 2 reads it.
   - C2-T1x starts when C2-T1w is on `main` (the ends of the four measures among its fixtures), and it merges after C2-T1n. C2-T1l runs after all three. No task is opened.
4. **The fallback's sentence** (it replaces decision "C2-T1y", item 4's) reads, if the fallback applies, word for word:
   > A method one of whose functions is in a block above the validation's bound (`TvEmitter`'s J_TV, N_TV, Q_TV and P_TV, by the form of the bound of "Recursion and the order of definitions") has the construct kind `call.component`, which the covered set does not hold (decision "C2-T1v").
5. **What else changes.**
   - `plan/C2-tasks.md`: this entry; C2-T1w's entry (items 1 to 4, the census's acceptance and its dependence); C2-T1n's entry where it reads C2-T1w's bound, the fallback and its sentence; C2-T1x's fixtures; the summary's rows.
   - `STATUS.md`: the task list.
   - `docs/notes/c2-t1z.md`: the measurements.
   - **No rule of the promise package, of `lean/AchatesProof/TvCheck/**`, of `lean/AchatesExec/**`, of the build's configuration or of "Rules that bind every task here" changes.** The bound's form is a rule of the checker (`docs/ownership.md`, `docs/naming.md`), which C2-T1w writes and the reviewer reviews; the promise lists no reason codes, and the emitter's `maxRecDepth` is unchanged.
     - So nothing goes under "Needs a human", and the person does not approve before C2-T1w resumes.
   - **Nothing is loosened.** No count, chunk, timeout, heartbeat, budget, comparison or input count changes, and no review set's input is reduced. The target (half the default count), the counter, the end rule and the family's test are decisions "C2-T1v" and "C2-T1y"'s. The candidates were never installed and `main` has no bound, so the rule only refuses. The new measure P refuses a shape that decision "C2-T1y"'s form admitted near the target (the note, section 4: 88,755 at 0.963).

## C2-T1za — the `mutual` block bound after C2-T1w's review finding F3: route (a), what a block's functions carry is counted: N counts every token of a function's text (its signature and its binding patterns too), and a fifth measure A = Σ_f a_f × max(a_f, w_f) (each function's parameters times the larger of its parameters and its result's components), J / J_MAX + N / N_MAX + Q / Q_MAX + P / P_MAX + A / A_MAX ≤ 1 at A_MAX 131,072 (2^17), the other four constants unchanged; A's end, the four ends under the new counting, F3's family and A's edges measured; every block of C2-T1w's recorded census within, at most 0.601, and at most 0.909 after one step down of any one constant; the review's three part-6 programs refused; C2-T1w's repair session builds it beside F2 and F4, measures nothing for F3 and runs no census again; the order is unchanged; no rule of the promise package, the check, the semantics, the build's configuration or the plan's binding rules changes, nothing waits for the person (2026-11-21, architect)

**The facts** (read on `1134ab82e` and on branch `C2-T1w` at `a48d4d6e0`, its review's round 1. Measured on lane L, cores 8 to 11, this container 16 GB: package builds with C2-T1w's counter, byte-equal and calibrated equal on its `join-P` row (68,553); C2-T1w's recorded census counted again from its text; no gate or timed run beside. Every command, count and checksum: `docs/notes/c2-t1za.md`.)
- **F3** (`docs/reviews/C2-T1w.md` on the branch, "F3"). The four measures do not count what a block's functions carry. A loop's function and each join take every variable live in the loop, so `tools/gen_live.py` at 138 locals and 28 branches, and at 100 and 42, scores 0.714 and 0.880 and its package build fails at the default count: the document's other methods lose their models with no reason code, the case decision "C2-T1v" set out to end. 138 locals is the most the operator's count found in one method of four libraries. The reviewer names two routes: (a) a measure of what each function carries, its constant set as the other four, the family extended with `gen_live.py` at 138, 100 and 64 locals (`rw`, `rwn`, `r`) and the census read again under it; (b) the property scoped and the shape recorded as a limit beside "Deferred" row 12.
- **What fails, taken apart** (the note, section 1). Without loop0's 138 lets that change the carried locals, the reviewer's model counts 102,496, equal to a ring of 29 functions of the same parameters and width (101,978). With them it fails.
- **Why** (the note, section 2). Lean's `partial_fixpoint` takes out the parameters that every call of the block passes unchanged and packs the varying ones into the type of the fixed point (pinned source, `PartialFixpoint/Main.lean`: `getFixedParamPerms`, `PProdN.pack`, `pickVarying`). A let that changes a variable before a call makes its parameter varying in the whole block, and every function of the block carries it. With the other functions on one parameter, the same lets cost 2,332 at 8 functions and 2,370 at 29; with every function carrying them, 40,356 and more than 115,000. Lean's profiler puts the growth in the kernel's type checking and in the module's size.
- **One function costs quadratically in what it carries** (the note, section 3). About 0.42 a² + 0.175 a × w heartbeats a function, with a its parameters and w its result's components, where its parameters are varying; about 0.11 a² where they are fixed. A parameter's type adds about linearly (an 8-deep array type, 17 to 25 %); `JLong` as `JInt`. Against the body: a bind costs 0.156 more a parameter of its function, P's own rate once N_f counts the signature; a pure let 0.023 more.
- **Other text no measure counts.** N counts a step's expression tokens after its head and its binding pattern, and no signature. A tuple bind (`let (a, ret1, tag1) ← …`, `docs/naming.md`'s regions and write-backs) destructures a region's result whose names N does not count. That is the same class as F3, text the measures do not see.
- **A's end** (the note, section 5). At A 2^17 every kind builds, 51,831 to 80,532 (2 to 32 functions of 65 to 257 parameters; `JLong`, 8-deep arrays, and a result as wide as the parameters). At 2^18 a kind counts 116,902 (16 functions of 129), and 164,064 with a result as wide.
- **The four ends under N counted whole** (the note, section 4). The new counting grows N and P of every block and never lowers them. J's and Q's ends do not move. N's kinds at the new 16,384 are shorter than at the old, and the unary chain still fails between 16,384 and 32,768. P's divisor checks, which gain a third (their `_`), count 56,324 at the new 2^20 and 107,376 at 2^21, measured. The unary chains with checks gain about a twelfth, so they stay within at 2^20 and over the target at 2^21.
- **The family on the five-measure face** (the note, section 6). F3's family through the real pipeline at 138, 100 and 64 locals, `rw`, `rwn` and `r`, each at the first K at or above the face: eleven programs, 12,810 to 44,421. A's edges with J, N, Q and P: ten shapes at 1.078 to 2.010, 31,763 to 80,016. The review's three part-6 programs score 5.286 to 5.971.
- **C2-T1w's census, counted again from its text** (the note, section 7). All 19,845 occurrences: the 2,075 of saved models read in place, the 17,770 of the four RandomFlow ranges by replaying their 12,200 documents through C2-T1w's checker and emitter as its `Replay` does. Every recorded n, R, J, N and Q is reproduced. The census's functions carry at most 15 parameters (A at most 1,411); the highest block scores 0.535 under the four measures with P counted exactly, 0.601 under the five, the mixed block 0.491.
- **The person's rules the reviewer's brief carries.** On size (2026-10-31 about 11:24 -0700): "Does more divisions materially change if the emitter works? If not, these kind of stress test doesn't make much sense to me. Think through and make a wise decision"; the operator's count over 241,111 methods of four libraries: at most 138 local slots in one method, 99.99 % at most about 730 statements. On repetition (2026-11-02 about 09:43 -0800): "Repeating more times don't change how the lean code is translated and gets approved". And the operator's view (2026-10-31 about 00:15 -0700): "follow high confidence recommendation. Try to keep the planned scope and not narrowing", and no form that the next census or review can stop again for one more uncounted quantity.

**Decided.**
1. **(a) The route: (a), what the functions carry is counted, and every token of the text is.**
   - **The measures.** n, R, J = n × R and Q = Σ s_f² are decision "C2-T1y", item 1's; b_f and "pure" are decision "C2-T1z", item 1's. What changes:
     - *N_f counts the function's whole text:* s_f, plus every token of its signature (each parameter's name and the tokens of its type, and the tokens of its result type), plus every token of each statement, its binding pattern included (the names of `let x := …`, `let x ← …`, `let (a, ret1, tag1) ← …`, and `_`). Keywords, punctuation and comments are not tokens, as today. N = Σ N_f, and P = Σ b_f × N_f with this N_f.
     - *A, new:* a_f is the number of the function's parameters as the emitter writes them, every one (fixed or varying, the heap's, a root's and the step variables included). w_f is the number of its result's components (1 when the result is not a tuple, `Unit` included). A = Σ over the block's functions of a_f × max(a_f, w_f).
     - B is within the bound when J / J_MAX + N / N_MAX + Q / Q_MAX + P / P_MAX + A / A_MAX ≤ 1, computed exactly in integers: 512 J + 512 N + Q + 8 P + 64 A ≤ 8,388,608 at the constants below. A count past the integer type is above the bound.
   - **Why route (a), not (b).** A real method can carry 100 or more live locals through a loop of many branches (138 slots exist in the operator's count of four libraries). Under (b) its block's build fails and its document's other methods lose their models with no reason code: the case decision "C2-T1v" set out to end. A scoping would narrow the property the plan states. Under (a) the method and its callers are refused with `FIXPOINT_BLOCK`, and the rest of the document keeps its models.
   - **Why the whole text in N.** F3's class is text of the block that no measure counts. A signature was one such text; a binding pattern is another (a wide region destructured in a block). Counting every token of a function's text ends that class by construction: no part of a block's text is outside N, whatever the next shape. The signature's tokens cost less than N's rate (about 2 heartbeats a token against 6.1 at the target), so N stays conservative. And P = Σ b_f × N_f then charges a bind with the parameters of its function at the measured rate.
   - **Why A, and why this form.** A function's cost grows with its parameters squared and with its parameters times its result's width (the facts, 0.42 a² + 0.175 a × w). a_f × max(a_f, w_f) bounds both terms with one constant: it is a² where the result is no wider than the parameters, a × w where it is wider. On the end's kinds it lies within one band, 0.39 to 0.60 heartbeats a unit (the note, section 5).
     - *Every parameter counts as varying.* Lean's fixed-parameter analysis decides which are fixed. The checker does not mirror it: a parameter the checker took as fixed that Lean does not would undercount, which is unsound, so the checker counts all of them. A fixed parameter costs about a quarter of a varying one, so blocks whose parameters are mostly passed unchanged are refused early ("What it does not give").
     - *A cross-term between the five is left to the family's test at the face.* The largest measured is pure lets × parameters, about 8,500 at most on A–Q's face by its rate (0.023 a unit).
   - **No weight per kind, still.** Each parameter and component counts once, each token once. A's constant is set at its end by the costliest measured kind. A separate constant for signature tokens would be a weight with no end of its own.
   - **The constants,** by decision "C2-T1v", item 2's rule unchanged (constants of the checker's code that the emitter reads; measured by C2-T1w's counter on the package build at the default count; each end at most 100,000):
     - *J_MAX 16,384, N_MAX 16,384, Q_MAX 8,388,608 and P_MAX 1,048,576* stand, as decision "C2-T1z" measured them. Under the new counting each lies where the facts say: J's and Q's measures of their kinds do not change; N's kinds at the end are shorter and the next power still fails; P's divisor checks count 56,324 at 2^20 and 107,376 at 2^21, measured.
     - *A_MAX 131,072 (2^17):* at 2^17 every measured kind builds, at most 80,532; at 2^18 two kinds count 116,902 and 164,064, over the target.
     - *Why a power of two still:* decision "C2-T1y"'s choice, kept on the facts. A's end lies between two powers with a clear gap (80,532 against 116,902), and the census lies far below it.
   - **The family,** on the face J / J_MAX + N / N_MAX + Q / Q_MAX + P / P_MAX + A / A_MAX = 1. It is measured (the note, section 6), with the test unchanged: every shape builds and counts at most 100,000, and no constant steps down.
     - F3's family at 138, 100 and 64 locals, `rw`, `rwn` and `r`, through the real pipeline: at most 44,421.
     - A's edges with J, N, Q and P: at most 80,016.
     - A's end kinds above the face: at most 80,532.
     - The rows of decisions "C2-T1z"'s and C2-T1w's families lie at or above the new face and stand as measured.
   - **The margin.** Every block of the census lies at most 0.601 by its text's counts, the mixed block 0.491. After one step down of any one constant, at most 0.909 (J), 0.827 (N), 0.603 (Q), 0.737 (P) and 0.611 (A). Two steps put a block above 1 only on J twice, J and N, N twice or P twice; then decision "C2-T1z", item 2's reading applies (exact counts first, a stop only above).
   - **What it gives.**
     - *F3 closes by its own condition.* The review's part 6, `Live138x28`, its Kotlin twin and `Live100x42`, score 5.971, 5.971 and 5.286: `REJECTED` with `FIXPOINT_BLOCK` alone.
     - *No input that builds today is refused.* The census holds every input the plan names, every block lies within with the margin above, and no golden moves.
     - *The next review.* No token of a block's text is uncounted. The quadratic growths measured each have a measure: references across functions (J), pure steps (Q), binds by their function's size (P), parameters by what the function carries (A). A shape that mixes them is held by the family's test at the face.
     - *The rule only refuses.* N and P only grow under the new counting, and A only adds. So the form refuses every block decision "C2-T1z"'s refuses, and more.
   - **What it does not give.**
     - *A fixed parameter counts at a varying one's cost.* Blocks whose parameters are mostly passed unchanged are refused early. `gen_live.py`'s `r` programs count 12,810 to 20,983 at the face against 39,093 to 44,421 for `rw` and `rwn`. A call cycle of 80 methods of 20 parameters, all but one passed on, scores 1.034 and counts 32,532; 60 methods of 40, 1.485 and 29,052 (the review's two arity cycles count 37,383 and 35,960). No block of the census carries more than 15 parameters.
     - *Pure lets × parameters* has no measure of its own (0.023 a unit); A–Q's face measures it within the target.
     - *A lone `def` is not judged,* and one function's own length stays "Deferred", row 12.
   - **Not chosen.**
     - *(b), the property scoped:* it narrows what the plan states, and a real method of many live locals would fail its document's build with no reason code.
     - *Σ a_f²:* it misses a × w where the result is wider than the parameters.
     - *Σ a_f × (a_f + w_f):* it charges a result as wide as the parameters twice, refusing those blocks at half their count.
     - *(a_f + w_f)², or a signature's tokens squared:* they spread the end's kinds 4 to 20 times.
     - *A measure of the varying parameters alone:* it needs Lean's fixed-parameter analysis mirrored, and an error there undercounts.
     - *N left as it was, with A alone:* binding patterns and signatures stay uncounted text, the class of F3.
     - *The emitter's form changed* (state passed as one tuple): a golden would move, and it changes the promise's form of recursion.
     - *The checker building the block:* as decision "C2-T1y" states.
   - **The person's rules on size and repetition, weighed.** Those words concern stress tests of the translation, which more divisions or more repetitions do not change. F3 is not one: it found a cost of a different kind (what every function of the block carries, through Lean's fixed parameters), not a larger instance of a measured kind. Its sizes are real ones: 138 locals exist; a loop of K branches is K join functions in the emitter's form. So the decision answers it with a measure and its end, and adds no stress set. The family is ends and face points of fixed shapes; part 6 keeps its three programs.
2. **(b) C2-T1w's repair session for F3, beside F2 and F4.** One builder-trusted session on the strong tier, on branch `C2-T1w`, merging `main` first, repairs all three; then its acceptance and its impact sets run once, then its gate on T, then the reviewer's round 2.
   - **F2 and F4** as the review's repairs state; this decision does not change them.
   - **F3, the note.** A section "Resumed by decision C2-T1za" after the review's round 1: F3 and its table by reference to `docs/reviews/C2-T1w.md`; the form, the constants, A's end, the four ends under the new counting, the family and the census reading by reference to `docs/notes/c2-t1za.md`, not measured again.
   - **F3, the design** (in the note before the first code commit), by construction:
     - how the checker computes each function's a_f (the parameters its lowering gives the function) and w_f (the components it returns: the written variables handed back, a value, a tag, by `docs/naming.md`'s rule);
     - how it counts the tokens of each function's signature (each parameter's name and type; the result type) and of each binding pattern, exactly by the emitter's rule or by an upper bound the note proves;
     - the emitter's check of each block against the checker's counts, now n, R, N, Q, P and A, and each function's s, b, N_f, a and w: a larger count of its own is an `EmitException` naming the block's first function, never a model.
   - **F3, the build.**
     - `frontend/own`: the fifth measure and N's counting, with tests at each of the five ends and one past them, a block whose functions carry many varying parameters, and one whose result is wider than its parameters.
     - `frontend/emit`: the check of a, w, the new N_f and A, with a planted lower count giving the internal error.
     - `docs/ownership.md`: section 7's row (the detail gives n, R, N, Q, P and A), its paragraph and "Limits".
     - `docs/naming.md`, "Bound of a mutual command" and "Why these constants": the five measures, the five constants, why, and their measurement (`docs/notes/c2-t1z.md`, `docs/notes/c2-t1za.md` and the note). The census sentence gives 0.601, by the counts of the census's text. The sentence "This margin covers shapes outside that family." is replaced by, word for word:
       > A shape outside that family is held by the bound only as far as its cost grows with what the five measures count, at the rates of the measured kinds (decision "C2-T1za").
     - `docs/fixture-format.md`'s row names no measure and does not change. A builder's session runs only if the row's text must change.
   - **The census does not run again:** no extraction, generator run, input preparation or package build of the census. Its reading under the five measures is this decision's (the note, section 7). The acceptance's validation replays the saved models and the four RandomFlow ranges with the checker's new counts, as the acceptance already requires; it is not a census run. A block the checker's counts put above the bound while its text's counts put it within is a stop.
   - **No end or family shape is measured again** for F3. The note records them by reference.
   - **Its stops** stand as decision "C2-T1z", item 2 gives them. The task writes each for the architect and changes no constant, margin, set or rule:
     - the bound does not hold the cycle builder at 32 members (it scores 0.104 under the five measures);
     - a family shape counts over 100,000 or fails to build only at constants that put a census block above the bound by its exact counts;
     - the checker's upper bound of a count puts above the bound a census block that the text counter puts within;
     - a golden would move.
   - **The reviewer's round 2.** The set's parts 1 and 2 (`tools/Within.java`, `expected/ends.tsv`) follow the five-measure form; they are the reviewer's. Part 6 stands as written: its three programs are refused. The reviewer's sets hold A's end at the bound and one past it, and a function whose result is wider than its parameters.
   - **The acceptance's census:** every block of the census within the bound by the checker's counts, A and the new N included. The checker's n, R, N and Q are at least the recorded census's. Its b, N_f, a and w are at least the emitter's own, by the emitter's check on every census input. The other items stand.
3. **(c) The order.**
   - `ops/finish C2-T1za`.
   - Then C2-T1w resumes at once on its branch (item 2), and `ops/finish -r C2-T1w` after the reviewer's approval.
   - C2-T1n goes on as "Order", item 5a, says. It works on cycles that build and merges `main` once C2-T1w is on it, before any measurement at the bound or at the real size. Its cycle items read the five measures; the fallback's constants are J_TV ≤ J_MAX, N_TV ≤ N_MAX, Q_TV ≤ Q_MAX, P_TV ≤ P_MAX and A_TV ≤ A_MAX, by the same rule and form, holding `review/M12-T5b`'s thirty and every block of C2-T1w's census.
   - C2-T1x starts when C2-T1w is on `main` and merges after C2-T1n; its fixtures add the functions' parameters and results. C2-T1l runs after all three. No task is opened.
4. **The fallback's sentence** (it replaces decision "C2-T1z", item 4's) reads, if the fallback applies, word for word:
   > A method one of whose functions is in a block above the validation's bound (`TvEmitter`'s J_TV, N_TV, Q_TV, P_TV and A_TV, by the form of the bound of "Recursion and the order of definitions") has the construct kind `call.component`, which the covered set does not hold (decision "C2-T1v").
5. **What else changes.**
   - `plan/C2-tasks.md`: this entry; C2-T1w's entry (items 1 to 4, the census's acceptance and its dependence); C2-T1n's entry where it reads C2-T1w's bound, the fallback and its sentence; C2-T1x's fixtures; the summary's rows and "Order".
   - `STATUS.md`: the task list.
   - `docs/notes/c2-t1za.md`: the measurements.
   - **No rule of the promise package, of `lean/AchatesProof/TvCheck/**`, of `lean/AchatesExec/**`, of the build's configuration or of "Rules that bind every task here" changes.** The bound's form is a rule of the checker (`docs/ownership.md`, `docs/naming.md`), which C2-T1w writes and the reviewer reviews. The promise lists no reason codes, and the emitter's `maxRecDepth` is unchanged. So nothing goes under "Needs a human", and the person does not approve before C2-T1w resumes.
   - **Nothing is loosened.** No count, chunk, timeout, heartbeat, budget, comparison or input count changes, and no review set's input is reduced. The target, the counter, the end rule and the family's test are decisions "C2-T1v" and "C2-T1y"'s. `main` has no bound, and the new form only refuses more than decision "C2-T1z"'s.

## C2-T1zb — every generated test input stays within the sizes real code reaches: the envelope is a method of about 800 statements, 140 locals, 64 divisions and 8,000 tokens and a block of at most 32 functions and about 4 references a function, from the operator's count and C2-T1w's census; a bound is brought down to it rather than proved above it, and tested at shapes within it; C2-T1n's fallback applies at the validation's bound N_TV 4,096 (the other four constants the checker's), so its long loop is needed to 737 assignments, a method above it keeping its model and checker verdict with `call.component`, a library block above it a stop; the checker's five constants stay, its tests come to the envelope; C2-T1x's eleven stems above it are written again within it; C2-T1zc (builder-trusted, then the reviewer) brings the checker's bound tests and the review sets' inputs to it; no rule of the promise package, the check, the semantics or the build's configuration changes, nothing waits for the person (2026-11-22, architect)

**The facts** (read on `5218e9c4e`, `Merge C2-T1w`, on branch `C2-T1n` at `52050a265` and on branch `C2-T1x` at `3bce5055f`. Nothing was measured: no probe, package build, census or generator ran; every number is a record's or arithmetic on records' numbers, `docs/notes/c2-t1zb.md`. The review sets were read by four read-only searches, one per range of set names, each told the envelope and asked for file and line; their tables are the note's section 5.)
- **The person's words**, fixed facts. The operator reported C2-T1n's stop; the person to the operator, 2026-11-21 about 17:55 -0800: "again is that many assignments realistic and necessary?". The operator answered no (in 241,111 methods of four real libraries 99.99 % have at most about 730 statements in the whole method; the loops of 1,260 to 1,817 assignments are synthetic probes of the bound's edge; the one census block the next step of N_TV excludes, `flow:633:9:true` `a.m5`, is a RandomFlow program, not library code; a method above the validation's bound keeps its model and its checker verdict and gets a coverage record) and recommended that the validation proof cover only the sizes real code reaches, by the next step of N_TV, the blocks above it getting a coverage record and a real-library block above it being a stop. The person, about 18:02 -0800: "yes and make sure all the generated test cases are closer to real life code and don't go too extreme which wastes resources".
- **C2-T1n's stop** (`git show C2-T1n:docs/notes/c2-t1n.md`, "Unfolding long loop functions: design before code", "Prepared unfolding and the remaining long-body proof", "Architect stop: the permitted N step still fails the long-loop proof"; its `STATUS.md` line). The ring builds at 117 members (121,621 heartbeats, the walk and the kernel checks together); at 118 every member is `FIXPOINT_BLOCK` alone. The prepared, separately checked unfolding equation replaces the lazy `eq_def` that failed at the default depth. The long loop (`qloop`, 1,817 assignments) still stops at `maximum recursion depth` at its last branch (146,573 heartbeats), and the 1,260-assignment face of N_TV 8,192 at the same place (84,447). N is the largest share in both; N_TV 4,096 puts `flow:633:9:true`, `a.m5` at 1.278. Its remaining list: the bound family, the reached-forward target and aggregate, the other unfolding consumers, the production emitter schedule, the real-size checks and the whole acceptance.
- **The operator's count** (decision "C2-T1za", the facts; `docs/notes/m12-t5b.md`, the size scope since M12-T5b; `docs/notes/m12-t5ca.md`'s four libraries): 241,111 methods; at most 138 local slots in one, 99.99 % at most about 730 statements, at most 64 divisions.
- **C2-T1w's census, the library blocks** (`docs/notes/c2-t1w.md`, "Census at its end after C2-T1y"): the seven libraries' 812 accepted methods hold 8 blocks, at most 2 functions, 4 references, J 8, N 330 (C2-T1y's counting; at most 607 under the whole text, `docs/notes/c2-t1za.md`, section 7), Q 2,554 and 68 statements. The census's functions carry at most 15 parameters (A at most 1,411). The plan's ordinary inputs: the goldens' blocks at most 13 functions (J 325, N 448), the six generator units' 19 (R 52, J 988, N 711, 144 statements), `review/M12-T5b`'s thirty. The census's highest ratio of references to functions is 3.1 (M3-T11 and the RandomFlow ranges); its density at most about 9 tokens a statement under the whole text.
- **The checker's ten ends** (`tests/fixtures/review/C2-T1w/expected/ends.tsv`): `aloop` (136 array loads) and `mix` (223 statements) lie within the envelope; `jcycle` (117 methods), `ncycle` (16 methods, chains of 451 additions), `qloop` (1,817), `ploop` (194 divisions), `bigexpr` (101 divisions), `jedge` (60 methods), `acycle` (243 parameters) and `wloop` (175 locals) lie above it. F3's loops over 138, 100 and 64 locals on the face (`docs/reviews/C2-T1w.md`) lie within it.
- **C2-T1x** at `3bce5055f`: 15 stems, 58 files, 21,790 lines; 11 stems (44 files) above the envelope, 4 within (`docs/notes/c2-t1zb.md`, section 4).
- **The review sets** (`docs/notes/c2-t1zb.md`, section 5). Of 203 sets, 179 lie wholly within the envelope. Above it: the checker's ends and refusals in `review/C2-T1w`; the long bodies of `review/M12-T4` (1,202, 1,214 and 1,704 statements); `review/M12-T5a`'s deep probes (401 and 150 locals, 400 divisions); `review/M2-T2a`'s 400 nested loops; `review/C2-T1s`'s method lists of 65,536 entries; and inputs at the class file's and the IR's own limits, which no input within the envelope reaches (`wide` slots, `goto_w` offsets, `max_locals`, `max_stack`, the outline ids, the IR's element bound of 1,024, the reader's and lifter's stack and heap guards). M12-T7k's `flat800` and `mixed` and M12-T5a's `rot800` are built at the envelope's numbers. The random generators' settings lie within it; the census's 17,770 RandomFlow blocks reach at most 41 functions.

**Decided.**
1. **(a) The rule: every generated test input stays within the sizes real code reaches.** Its text is `plan/C2-tasks.md`, "Rules that bind every task here", "Sizes within the envelope"; its parts and their reasons follow. This is the person's instruction (2026-11-21 about 18:02 -0800); it needs no entry under "Needs a human".
   - **The envelope.**
     - *A method:* at most about 800 statements, 140 locals (its parameters among them), 64 divisions and 8,000 tokens of text.
     - *A block* (the emitter's `mutual` block: a call cycle, or a loop with its joins): at most 32 functions and about 4 references a function, its functions together within a method's numbers.
     - An input built at these numbers, with the checks and the few statements its form adds, is within (`flat800`, `rot800`, `mixed`).
     - Not sizes, and unchanged: the number of programs, seeds, units, chunks, mutants and runs; run-time values; a document's methods, classes, fields and lists.
   - **Why these numbers.**
     - *A method's* are the operator's count over 241,111 methods (99.99 % at most about 730 statements; at most 138 local slots and 64 divisions), each rounded up as the size scope has stated it since M12-T5b. The tokens are 800 statements at the census's density, at most about 10 tokens a statement (the libraries' 4.9 and the goldens' 4.6 under decision "C2-T1y"'s counting, at most 1.84 times that under the whole text).
     - *A block's* come from the census by a count. The seven libraries' 8 blocks reach 2 functions, 4 references, 68 statements and N 607. That sample is the 812 methods the checker accepts, so it is small: the envelope takes 32 functions, which hold every block of the plan's ordinary inputs (the goldens' 13, the six generator units' 19, `review/M12-T5b`'s thirty), and 4 references a function, above the census's highest ratio (3.1). A ring of 32 scores 0.221 at the validation's bound below: blocks of this size cost little.
     - The census holds no library block that comes near any of these numbers.
   - **The bounds.**
     - A bound whose constant admits more than the envelope (its proof or build fails, or would need a probe, only at shapes above it) is brought down to it rather than proved by a larger probe; what lies above is refused with its reason code or gets a coverage record (item 2 is the one case now).
     - A bound that holds is tested only at shapes within the envelope that reach its face. Its ends along one measure that lie above the envelope (the 117-member ring, the 1,817-assignment loop, the 243-parameter cycle) are not built again: they are points of the face where the other measures are zero, a shape real code does not have.
   - **A rule's boundary** is tested at the cheapest shape that reaches it: within the envelope where one does. Where none does (the class file's `wide` slots, `goto_w` offsets, `max_locals` and `max_stack`, the IR's outline ids, its element bound of 1,024 and its 256 entries of a method's locals or parameters, the reader's and lifter's stack and heap guards), it is tested at the smallest shape past the envelope that reaches it. These test that the tool refuses or fails safe on what real jars can hold and the envelope does not, which is the rule's own last clause.
   - **A correctness probe** (a construct shown translated and accepted) repeats its construct about ten times (the person, 2026-11-02 about 09:43 -0800: "Repeating more times don't change how the lean code is translated and gets approved").
   - **Above the envelope** the tool still refuses with a reason code or writes a coverage record. It never writes a model that fails to build or gives a wrong result. Nothing is loosened (PLAN §11.6): no timeout, heartbeat, depth limit, budget, comparison, rule of a result, verdict or count of inputs changes. Bringing an input to the envelope is the person's instruction, recorded as such. A review set's input is trimmed only by its reviewer.
   - **A generator** is held by its settings. The product generator's are within: a template and at most two statements before and after it a method; its `LIMIT` bounds work, not text; the six units' blocks hold at most 19 functions. So are RandomFlow's: 3 to 8 top-level statements a body, compound statements only above depth 4. A rare draw past the envelope is a draw, not a setting, and stays (the census: at most 41 functions among 17,770 blocks). Redrawing it would change every random document of `review/M3-T4a`, `review/M3-T11` and `frontend/emit`'s tests, and their pinned tables, to remove blocks that cost what ordinary ones do (the largest at 0.6 of the checker's bound).
2. **(b) C2-T1n's long-body proof: the operator's route, which the person accepted.** The validation's bound comes down to the envelope by the next step of N_TV. The fallback of decision "C2-T1v", item 1 applies at **N_TV = 4,096**, with J_TV = J_MAX, Q_TV = Q_MAX, P_TV = P_MAX and A_TV = A_MAX: in integers 512 J + 2,048 N + Q + 8 P + 64 A ≤ 8,388,608. It replaces decisions "C2-T1v", item 1, and "C2-T1za", item 3 on the fallback's constants and its census condition.
   - **What it gives** (`docs/notes/c2-t1zb.md`, section 3).
     - The long loop's face lies at 737 assignments (738 above), against 99.99 % of real methods at most about 730 statements in all. So the long-loop proof is needed to 737 assignments; the 1,260 and 1,817 that fail lie above the bound.
     - The ring's face lies at 93 members; the thirty scores 0.204.
     - By the families' maxima, the seven libraries lie at most 0.199, the goldens and proof regression 0.309, the six generator units 0.571. So no library block lies above it, and no golden's `Tv.lean` loses a theorem.
     - Above it lie RandomFlow's `flow:633:9:true`, `a.m5` (1.278), the mixed block of `review/M12-T7k` (1.120) and the other census blocks C2-T1n reads from the census's text. A method of such a block gets `call.component` (decision "C2-T1u"'s kind) and so does each caller, by the existing coverage rule. It keeps its model and its checker verdict, as the operator told the person. `tv-covered.txt` does not change; `docs/naming.md` takes decision "C2-T1za", item 4's sentence word for word.
   - **Why only N.** The proof fails only along N (the long body); the ring at 117, the J end, builds, and its walk and kernel checks pass (121,621 heartbeats in all). A step of J, Q, P or A would give coverage records to blocks within the envelope that nothing shows failing. So J, Q, P and A stay at the checker's constants unless the family below fails within the envelope.
   - **The family at the validation's face, within the envelope only.** Each kind is taken at its largest size within the validation's bound and one past it, the one past with a caller; every declaration of the cycle part counts at most 100,000, and its proof is checked:
     - the long loop (`review/C2-T1w`'s `tools/gen_end.py qloop`, read only) at 737 and 738;
     - `aloop` and `mix`;
     - F3's loops (`tools/gen_live.py`'s `rw`, `rwn` and `r` at 138, 100 and 64 locals);
     - `ncycle`'s 16 members;
     - a call cycle of at most 32 methods that its parameters bring to the face;
     - the note's cycle builder at 10, 20, 30 and 32 members, inside.
     No shape above the envelope is built or measured. The 1,260- and 1,817-assignment loops, the 117- and 118-member rings, the 118-member package's interrupted replay, and every end of decision "C2-T1za"'s family above the envelope stand as records.
   - **The stops.** The task writes each for the architect and changes no constant, set or rule:
     - a shape of that family fails its proof or counts more than 100,000 at the validation's face, after one step down of the constant with the largest share in it (J_TV, Q_TV, P_TV or A_TV, once each, by decision "C2-T1v"'s test). N_TV takes no further step: below 4,096 the proof would no longer cover the sizes real code reaches;
     - a block of the seven libraries, of the goldens or of proof regression lies above the validation's bound;
     - a golden moves other than by the new lines.
     If the long loop at 737 fails at the existing recursion-depth limit, the stop's route can need that limit changed. That is the build's configuration or the check's, and would go to the person; nothing goes to the person now.
   - **C2-T1n's remaining list** (its `STATUS.md` line), item by item:
     - *Finish the bound family:* changed. Only the family above, at the validation's face, within the envelope. The family's ends at the checker's face and every shape above the envelope are removed.
     - *The reached-forward target and aggregate:* stands. It is the construction the walk needs at any size; its tests are the family above.
     - *The other unfolding consumers:* changed. A consumer takes the prepared, checked unfolding equation where a shape of the family needs it, or every consumer does if one schedule is the simpler construction (the note's design says which, before its code). No consumer is extended only to make a shape above the envelope pass.
     - *The production emitter schedule:* stands.
     - *The real size:* stands. The six units of `bash scripts/gen-step.sh --count 50 --seed 20261116`: every unit ok, 0 failures, its uncovered methods by kind in the note.
     - *The 118-member package's replay:* removed. Its above-bound case is a shape within the envelope one past the checker's face (F3's loop over 138 locals at 4 branches, `aloop` at 137).
     - *The two fixtures the note found missing* (a three-member reference-call cycle, a reference loop with a join before its root): stand. They are within the envelope.
     - *`TvEmitter`'s test:* a block at the validation's face and one past it, within the envelope, each with a caller, replaces the 117- and 118-member case.
     - *The reviewer's sets:* the cycle part at the validation's face within the envelope, and `call.component` one past it. Every other acceptance item stands.
   - **C2-T1n's entry is amended in place:** its head line, the call-cycle source's fallback, family, census and stops, the reviewer's sets, the acceptance's bound for call cycles, and its dependencies.
3. **(c) The checker's merged `FIXPOINT_BLOCK` bound: its five constants stay; its tests come to the envelope.**
   - **Why not down.**
     - *The face already passes through the envelope.* On P and A, blocks within the envelope reach it and beyond: `aloop` at 136 array loads, `mix` at 223 statements, F3's loop over 138 locals from 4 branches are on the face, and a block of the envelope can carry P to 6.1 times P_MAX and A to 4.8 times A_MAX.
     - *A step down of J or N refuses blocks within the envelope.* Take a block of 32 functions of 4 references holding 800 statements of 10 tokens, with everything in one function (Q 640,000). On J, N and Q alone it scores 0.815 at the constants, 1.065 with J at 8,192 and 1.303 with N at 8,192 (`docs/notes/c2-t1zb.md`, section 2). So the constants are not above the envelope in the rule's sense: their proof neither fails nor needs a probe above it (the ends and the family are measured, decisions "C2-T1z" and "C2-T1za"). Only the ends along one measure lie above it, and those are not test inputs.
     - *A refusal costs the method's model and its checker verdict.* That is a coverage cut the person's words do not ask for; the operator told the person a method above the validation's bound keeps both.
   - **So no constant, rule, golden or record of the checker changes,** and no task is opened for its constants.
   - **Its tests at real sizes.**
     - `FixpointBlockTest`'s inputs above the envelope become shapes within it at the face and one past it, its arithmetic test of the five ends (numbers, no input) staying. These inputs are the cycles of 118 and 119 methods and the three body ends: 119 statements of 64-term expressions, 1,834 statements, 543 divisions. This is C2-T1zc's builder-trusted step, then its reviewer, `ops/finish -r`.
     - `review/C2-T1w` is trimmed by the reviewer (C2-T1zc, item 5).
     - C2-T1x's fixtures are written within the envelope (item 4).
4. **(d) C2-T1x's fixtures** (`docs/notes/c2-t1zb.md`, section 4). The test writer names its sizes from the docs and the envelope; this entry names features, not verdicts.
   - *Above the envelope, removed:* eleven stems (44 files) in both languages: `Ring`, `Through`, `Between`, `Plain`, `LoopJoins`, `Exprs`, `ExprsOne`, `CheckedDiv`, `CheckedLong`, `Outputs`, `WideParamsPast`.
   - *Within it, kept as written:* `CheckedArr`, `LocalsChg`, `LocalsRo`, `Wide`.
   - *Written instead, within the envelope:* each removed stem's feature, with the bound reached by the measures together, never by one measure past the envelope. Where a feature cannot reach the bound within it (one long function of plain assignments; expressions alone), the fixture lies within the bound at the envelope's edge.
   - *After C2-T1n is on `main`:* a long function of plain assignments at the validation's bound and one past it, each with a caller, as `docs/naming.md` will then state the bound.
   - *Then:* triage's goldens once C2-T1n is merged into the branch, then the gate. C2-T1x merges after C2-T1n.
5. **(e) The other open tasks and the sets.** Each input above the envelope, its owner and route, is `docs/notes/c2-t1zb.md`, section 5.
   - **Trimmed to the envelope by the reviewer, in C2-T1zc:**
     - `review/C2-T1w`: part 2's eight kinds above it; `Refuse.java`'s and `Blk.kt`'s blocks; part 6's `Live100x42`; part 7's six kinds above it. In their place go the shapes within the envelope that reach the face or lie past it; part 1, the numbers, stays.
     - `review/M12-T4`: F3's 1,202- and 1,214-statement bodies and F4's 1,700 cases, brought to about 800 statements.
     - `review/M12-T5a`: deep's 401 and 150 locals and 400 divisions, brought to 140 and 64.
     - `review/M2-T2a`: 400 nested loops, brought to the cheapest nest past the IR's nesting of 32 within about 800 statements.
     - `review/C2-T1s`: deep's method lists of 65,536 and 65,537 statements, locals and outlines, past what a class file holds. Part 2's cut (65,537 and 131,073 part names, no document) keeps the writer's second level.
   - **The smallest shape past the envelope that reaches its boundary, the reviewer cutting where the set's shape is larger:**
     - `review/M3-R2`'s chains of 32,768 and 65,536 outlines of 31 switches;
     - `review/M5-T2c`'s 5,400 switch levels and 8,000 `jsr`;
     - `review/M5-T2-f1`'s frames and work shapes.
   - **Stand as they are** (a boundary of the class file or of the IR that no input within the envelope reaches, at its smallest shape): `review/C2-T1s`'s lists of 255 and 257; `review/M2-T1a`, `review/M2-T1d`, `review/C1-N1`, `review/C1-codecache-f1`, `review/M5-T1a`, `review/M5-T1c`, `review/M5-T1d-d3`, `review/M5-T2a` and `review/M5-T2d`; and the fixture `java/spec/LocalsWide` (the JVM's `wide` slots), which `review/M6-F6`, `review/M6-F6b` and `review/M12-T4` read.
   - **The other open tasks** have no input of their own above the envelope:
     - C2-T1l, C2-T2d and C2-T3 run the sets, the fixtures, the product generator and the near-miss suite as merged;
     - C2-T4's input is real code;
     - C2-T5, C2-T6, C2-T7b and C2-S1 generate none.
     The release notes (C2-T6) name the envelope and what it leaves untested.
   - **Each trimmed set records the instruction.** Its README or header gives the person's words and this decision, and the purpose it keeps. A check whose purpose needs a size above the envelope goes with that size, and the set says so. This is not a loosening: no comparison, rule of a result or verdict of a kept input changes.
6. **(f) The order** ("Order", item 5a, amended).
   - `ops/finish C2-T1zb`.
   - Then at once, each on its lane:
     - C2-T1n resumes on its branch (builder-trusted, merging `main` first), by item 2;
     - C2-T1x resumes on its branch (the test writer, merging `main` first), by item 4;
     - **C2-T1zc** starts (builder-trusted's step, then the reviewer's: its review and the sets of item 5, then its gate and `ops/finish -r C2-T1zc`).
   - C2-T1n merges `main` once C2-T1zc is on it, before its acceptance's sets and the reviewer's sets run, and merges after C2-T1zc.
   - C2-T1x writes its fixture at the validation's bound, and triage writes its goldens, once C2-T1n is on `main`; it merges after C2-T1n.
   - C2-T1l runs after all three ("Order", item 5b).
   - The next free ids after C2-T1zc are C2-T1zd onward.
7. **What else changes.**
   - `plan/C2-tasks.md`: the rule; the entries C2-T1n, C2-T1x, C2-T1zb, C2-T1zc and C2-T1l's dependencies; C2-T6's limitations; "Deferred", row 12; the summary's rows; "Order".
   - `STATUS.md`: the task list.
   - `docs/notes/c2-t1zb.md`: the counts.
   - **No rule of the promise package, of `lean/AchatesProof/TvCheck/**`, of `lean/AchatesExec/**` or of the build's configuration changes.** The fallback's kind, its sentence and `tv-covered.txt` were named by decisions "C2-T1v" and "C2-T1za" as `TvEmitter`'s and `docs/naming.md`'s, outside the promise. A method with `call.component` has no theorem, so it falls under `docs/promise/soundness.md` section 6's second case, as every uncovered method does. So nothing goes under "Needs a human", and **the person does not approve before C2-T1n resumes.**
   - **Not chosen:**
     - the long-loop proof made to hold at 1,260 or 1,817 assignments (larger probes for sizes real code does not reach: the person's question);
     - N_TV at 2,048 (the proof would stop covering real sizes);
     - the checker's constants brought down (item 3);
     - an envelope of 2 functions, the libraries' count alone (it would put the goldens and the six units above it);
     - RandomFlow redrawn (item 1);
     - LocalsWide or the class-file limits trimmed (their boundaries lie past the envelope, and real jars hold them).

## C2-T1zd — C2-T1n's long-loop proof at the real-code boundary: the failing depth is a block member's lazy `eq_def`, which Lean derives through the whole block and whose depth grows with the block's deepest function (`join1.eq_def` builds at 494 assignments and fails at 495, the forward proof at the same step); the theorem's count grows with the statements the block's method walks (133,168 at 737 in one function, 129,004 at 736 in two, 114,127 for a plain method of 737), so the validation's face at N_TV 4,096 cannot hold the family's 100,000; real code's deepest function is at most 170 counted instructions on one path and its blocks reach N 2,048 in about 8 of 241,111 methods (a scan of the four libraries, M12-T5ca's method), none in the census; so every unfolding of a block member takes its prepared, checked equation, and N_TV takes one more step, to 2,048, by decision "C2-T1v"'s rule, its long loop's face at 384 assignments (51,557); C2-T1n resumes at once; no rule of the promise package, the check, the semantics or the build's configuration changes, nothing waits for the person (2026-11-22, architect)

**The facts** (read on `01b62cb37`, `Merge C2-T1zb`, and on branch `C2-T1n` at `d16f40315`; measured on lane L, cores 8 to 11, this container 16 GB, with C2-T1n's library at `d16f40315` copied into this worktree's `build/` and its built tree copied read only, every target up to date, and with this worktree's emitter, whose package for the 737-assignment loop is byte-equal to C2-T1n's; no gate and no timed run; `docs/notes/c2-t1zd.md`).
- **The person's words**, fixed facts: 2026-11-21 about 17:55 -0800, "again is that many assignments realistic and necessary?"; about 18:02 -0800, "yes and make sure all the generated test cases are closer to real life code and don't go too extreme which wastes resources" (decision "C2-T1zb", the facts).
- **C2-T1n's stop** (its note, "C2-T1zb resumption: the long loop at the real-code boundary"; its `STATUS.md` line): the checker accepts 737 and 738; the emitted blocks score 0.999926 and 1.001348 against the validation's bound at N_TV 4,096; `Types`, `Consts`, `Funs`, `Ir` and the prepared unfolding equation at 737 pass; the forward proof fails at `/body/3/body/738/then/0 (assign)` with maximum recursion depth at 41,837; N has the largest share, and decision "C2-T1zb", item 2 permits no further step of N.
- **M12-T5ca's lesson** (2026-11-02, `docs/notes/m12-t5ca.md`): real size is judged by the failing shape, by a scan of that shape over the real libraries' bytecode (its scanner, `docs/notes/m12-t5ca/scan-borrowed-stores.py`).
- **The family's count rule** (decision "C2-T1v", items 1 and 3; decision "C2-T1zb", item 2): every declaration, per command and per theorem, on the family at the validation's face counts at most 100,000, half the default count; the validation's constants are the largest powers of two at which it holds.

**Measured** (the note, sections 2 to 5).
- **What fails** (section 2). The error at `then/0` is raised after it: the model's next step is the join `join1`, whose `eq_def` the forward walk realizes lazily, and the empty list after `then/0` has no catch of its own. Lean derives a `partial_fixpoint` member's `eq_def` through the block's joint fixed point and normalizes every member's body. `join1.eq_def` alone (a function of two lines) builds at 494 assignments of `loop0` and fails at 495 with maximum recursion depth at the emitted `maxRecDepth 16384`. The whole proof passes at 494 (67,948) and fails at 495 at `/body/3/body/496/then/0 (assign)`, forward, maximum recursion depth: the same step. The prepared, checked equation of each member holds at every size measured (368 to 737; `loop0` at 1,817 by C2-T1n's record), at most 57 displayed.
- **What the depth grows with** (section 2): the nesting of the block's deepest function, its statements in sequence on one path. The same 737 steps with no chain through the local fail the same; two functions of 300 build; 737 chained steps with no loop (no block) prove.
- **What the theorem's count grows with** (section 3): the statements the theorem walks, whether in one function or two, and without a block: one function with no join (no lazy equation) 53,961 at 368, 76,798 at 494, 133,168 at 737; two functions of 368, 129,004; a plain method of 737, 114,127. So at N_TV 4,096's face no construction of the block's part holds the 100,000.
- **At N_TV 2,048** (section 4; in integers `512 J + 4,096 N + Q + 8 P + 64 A <= 8,388,608`): the long loop's face at 384 (385 above), 51,557; the loop of copies (`x = y;`, the fewest tokens a step) at 622 (623 above), deeper than the 494 at which the lazy equation fails, 67,593 in one function; the ring's face at 70 members. By the families' maxima: the seven libraries 0.347, the goldens and proof regression 0.510, the six generator units 0.890, `review/M12-T5b`'s thirty 0.350, the envelope's 32-member ring 0.378. At 1,024 the six units' maxima reach 1.529.
- **The real size of the shape** (section 5; a scan of the four libraries' bytecode, M12-T5ca's method and libraries, 241,111 methods, upper readings; `docs/notes/c2-t1zd/scan-block-bodies.py`): one function's depth, the longest run of counted instructions on one path that passes no merge, is at most 170 in a loop region (p99.99 141) and 135 in a method that calls itself; the 494 is 2.9 times it. A block's tokens, by its instructions: 2 loop regions and 2 recursive methods at 2,048 or more, none at 4,096; at N's 1.25 to 1.5 a step, about 5 loop regions and 3 recursive methods of 241,111 methods reach N 2,048, all compilers' own methods, none among the census's accepted blocks (8 blocks, at most 68 statements and N 607).
- **The census's per-block text** is no longer on disk: the worktrees of C2-T1w and C2-T1za are removed, their files kept out of git (section 4).
- **One probe of this session lay above the envelope** (two functions of 450, 900 statements), by my error; its result is not used.

**Decided.**
1. **(a) The failing depth and the real size of its shape.**
   - **The depth** is a block member's lazy `eq_def`, and grows with the nesting of the block's deepest function. It does not grow with the chain of a value, with the sum of the block's functions or with a method that has no block. Its real size is at most 170 counted instructions on one path of one function (the scan), against 494 nested assignments at which it fails. So no function of real code comes near it, and only shapes past the real size reach it: a loop body of 495 straight-line steps.
   - **The theorem's count**, the second limit this session found, grows with the statements the block's method walks. At N_TV 4,096's face it is above 100,000 however the statements are placed. Its real size is the size of a whole block: about 8 of 241,111 methods reach N 2,048 by the scan's upper reading, and none reaches 4,096.
2. **(b) The route: the proof form for the depth, and one more step of N for the count.**
   - **Every unfolding of a block member takes its prepared, checked equation** (`achates_tv_fixed_point_equation`, one command a member, written by the production schedule for every member of every block). This covers every function defined by `partial_fixpoint`, a loop of one function included. The validation realizes no such function's `eq_def`. This replaces decision "C2-T1zb", item 2's "the other unfolding consumers: changed …": every consumer, one schedule. Why the proof form and not a bound:
     - The lazy derivation's depth follows the nesting of the model's term, which differs by kind (a `let`, a bind, a check, a branch), so no count of tokens or statements bounds it by construction. Within the bound at 2,048, the loop of copies reaches 622 steps, past the 494.
     - The prepared equation is built and checked already, and it holds at every size measured.
     - A bound at the real shape's size (one function's depth at about 170) was the other route. It would add a sixth measure to `TvEmitter`, with its own coverage rule, sentence and tests, and it would leave the derivation's depth per kind unbounded below it. It would not hold the count either (two functions of 368 count 129,004).
   - **N_TV = 2,048**, with J_TV = J_MAX, Q_TV = Q_MAX, P_TV = P_MAX and A_TV = A_MAX; in integers `512 J + 4,096 N + Q + 8 P + 64 A <= 8,388,608`. This replaces decision "C2-T1zb", item 2's N_TV 4,096. Why:
     - Decision "C2-T1v"'s rule sets the validation's constants at the largest powers of two at which every declaration of the family at the face counts at most 100,000. At 4,096 the face's theorem cannot, by any construction of the block's part: the walk's count of a method of that many statements is above it with no block at all (114,127). At 2,048 the long loop's face counts 51,557, and the deepest face within it, the loop of copies, 67,593 in one function.
     - Decision "C2-T1zb" stopped N at 4,096 because below it "the proof would no longer cover the sizes real code reaches". For the count's shape that premise does not hold. About 8 of 241,111 real methods (upper reading) hold a block above N 2,048, and none of the census's.
     - Each method above the bound keeps its model and its checker verdict, with `call.component` and its callers by the existing coverage rule.
     - Every family the stops name stays within (0.347, 0.510, 0.890 by maxima). So no golden's `Tv.lean` loses a theorem, and no block of the six units comes above.
     - **N_TV takes no further step below 2,048:** at 1,024 the six units' maxima pass 1, and the goldens' reach 0.913.
   - **What the change gives.**
     - The long loop is proved to 384 assignments in one loop body, more than twice the deepest real function.
     - A block within the envelope above the bound, up to a block of 800 statements, has `call.component`, never a theorem that fails.
     - `docs/naming.md`'s sentence (decision "C2-T1za", item 4) names no value and stands word for word. `tv-covered.txt` does not change.
   - **Nothing is loosened.** The proof form changes only which checked lemma the walk reads. N_TV is the fallback's constant, `TvEmitter`'s (decisions "C2-T1v" and "C2-T1za"), and it comes down. No heartbeat count or option, recursion depth, timeout, comparison, rule of a result, verdict or count of inputs changes; the emitted `maxRecDepth 16384` stays.
3. **(c) What C2-T1n's next session does** (builder-trusted, on its branch, merging `main` first). Its entry is amended in place: the head line, the call-cycle source's fallback, family, census and stops, `TvEmitter`'s test and the acceptance's bound for call cycles.
   - **The design first**, in its note before the code: one schedule by which every unfolding of a block member takes its prepared equation. The consumers are the forward join in `ReferenceWalk` (the one that failed), its other realizations of a member's `eq_def`, the scalar walk's in `Walk.lean`, and `PreparedFixedPoint.unfold`'s branch for an unprepared block; the note finds them by a search of `lean/AchatesProof/Tv/**`. The design also states the production emitter's schedule of the equation commands, and a test that a block's theorem leaves no member's `eq_def` in the environment, extending the existing test of the loop root.
   - **The build:** those consumers; `TvEmitter`'s fallback at N_TV 2,048; and `TvEmitter`'s test with a block at the validation's face and one past it, within the envelope, each with a caller (the long loop at 384 and 385), in place of the 737 and 738 it planned.
   - **The family at the validation's face within the envelope**, each kind at its largest size within the bound and one past it, the one past with a caller. Every declaration counts at most 100,000 and every proof is checked. The kinds:
     - the long loop (`review/C2-T1w`'s `tools/gen_end.py qloop`, read only) at 384 and 385;
     - a long loop of copies, each step `x = y;` (the fewest tokens a step, and the deepest function the bound admits), at its face, about 622, and one past;
     - `aloop` and `mix`;
     - F3's loops (`tools/gen_live.py`'s `rw`, `rwn` and `r` at 138, 100 and 64 locals);
     - `ncycle`'s 16 members;
     - a call cycle of at most 32 methods that its parameters bring to the face;
     - the note's cycle builder at 10, 20, 30 and 32 members, inside.
     The 737- and 738-assignment loops are not built: at 2,048 they lie above the bound (`call.component`), and this decision's probes are their record.
   - **The census is read by the families' maxima** (decision "C2-T1zb"'s reading, at 2,048: the note's numbers above). Its per-block text is gone, and the census is not run again. The note names the blocks above the bound that a record names (`flow:633:9:true`, `a.m5`; `review.T7k.mixed.loop0`). Every other generated block above it has `call.component` by the rule, and the tv runs that read it count it among their uncovered methods by kind (the real size's six units: by the maxima, none).
   - **The stops** (each written for the architect, no constant, set or rule changed):
     - a shape of the family fails its proof or counts more than 100,000 at the validation's face, after one step down of the constant with the largest share in it (J_TV, Q_TV, P_TV or A_TV, once each; N_TV takes no further step);
     - a block of the seven libraries, of the goldens or of proof regression lies above the validation's bound;
     - a golden moves other than by the new lines;
     - a consumer cannot take the prepared equation without a change of `lean/AchatesExec/**`, `lean/AchatesProof/TvCheck/**` or a limit (that would go to the person).
   - **The rest of decision "C2-T1zb", item 2's remaining list stands:** the reached-forward target and aggregate; the production emitter schedule; the real size (the six units, every unit ok, 0 failures, their uncovered methods by kind in the note); the two fixtures the note found missing; the reviewer's sets at the validation's face within the envelope, and `call.component` one past it. Every other acceptance item stands.
4. **(d) The order, otherwise unchanged** ("Order", item 5a, amended).
   - `ops/finish C2-T1zd`; then C2-T1n resumes at once on its branch (merging `main` first) by item 3.
   - C2-T1zc and C2-T1x go on meanwhile as decision "C2-T1zb", item 6 placed them: C2-T1n merges `main` once C2-T1zc is on it, before its acceptance's sets and the reviewer's sets run, and merges after C2-T1zc; C2-T1x writes its fixture at the validation's bound and triage its goldens once C2-T1n is on `main`, and it merges after C2-T1n.
   - C2-T1l runs after all three ("Order", item 5b).
   - The next free ids are C2-T1ze onward.
5. **What else changes.**
   - `plan/C2-tasks.md`: C2-T1n's entry (above), this entry, the summary's row, "Order" item 5a, C2-T6's limitations (the validation's bound at N_TV 2,048, about 384 plain assignments in one loop), and "Deferred", row 12 (the lazy equation's failure at 495 steps of one function is the validation's, not the model's build, and the prepared equation removes it).
   - `STATUS.md`: the task list.
   - `docs/notes/c2-t1zd.md` and `docs/notes/c2-t1zd/`: the measurements and the scan.
   - **No rule of the promise package, of `lean/AchatesProof/TvCheck/**`, of `lean/AchatesExec/**` or of the build's configuration changes.** The equation commands and the walk are `lean/AchatesProof/Tv/**`, C2-T1n's paths. N_TV, the fallback's kind and its sentence are `TvEmitter`'s and `docs/naming.md`'s (decisions "C2-T1v" and "C2-T1za"). A method with `call.component` has no theorem and falls under `docs/promise/soundness.md` section 6's second case, as every uncovered method does. So nothing goes under "Needs a human", and **the person does not approve before C2-T1n resumes.** The operator tells the person that the validation's bound took one more step of N, with its reason and its effect on real code (about 8 of 241,111 methods by the scan's upper reading, none today).
   - **Not chosen:**
     - a bound on one function's depth at the real shape's size (item 2: a sixth measure, and it does not hold the count);
     - the lazy equation kept with a bound below 494 steps (its depth per kind is not bounded by construction);
     - N_TV kept at 4,096 with a cheaper walk (no construction is known: a plain method of 737 statements already counts 114,127);
     - the count rule read without the theorems (decision "C2-T1v", item 3 counts per command and per theorem; that would loosen it);
     - N_TV at 1,024 (the six units' maxima pass 1);
     - the recursion depth, the heartbeat count or the emitted options changed (a loosening, and the build's configuration).

## C2-T1ze — C2-T1n's remaining validation family, settled at once by real shapes: of its kinds still open, the call cycle that its parameters bring to the face and F3's loops carry what no real block carries (a scan of the four libraries, M12-T5ca's method: real cycles carry at most 14 parameters a method and 61 in all, real loop blocks within the bound at most 48 locals a function, 41 at the next steps of A), and the ring by its members lies inside; the validation's walk pays for each carried parameter several times A's weight (F3's faces at 64 parameters count 131,992 to 144,440), so A_TV takes three steps, to 16,384, by decision "C2-T1v"'s rule (at 32,768 the face at 48 parameters counts 100,665), and three limits at real shapes with a margin give every block above them `call.component`: a function at most 48 parameters and 48 result components, the methods of a block at most 16 parameters each and 128 in all; every face of the family then lies within real shapes, its loops count at most 87,749 and the staged bodies of its cycles measured at the face 33,112 to 43,712; C2-T1n resumes at once; no rule of the promise package, the check, the semantics or the build's configuration changes, nothing waits for the person (2026-11-22, architect)

**The facts** (read on `3e1848047`, `Merge C2-T1zd`, with `main` at `1af83f46b`, `Merge C2-T1zc`, merged into the branch; C2-T1n at `8172e4970`, branch `C2-T1n`, not merged; measured on lane L, cores 8 to 11, this container 16 GB, with C2-T1n's library, built tree and install at `8172e4970` copied read only into this worktree's `build/t1n`; no gate and no timed run; `docs/notes/c2-t1ze.md`).
- **The person's words**, fixed facts: 2026-11-21 about 17:55 -0800, "again is that many assignments realistic and necessary?"; about 18:02 -0800, "yes and make sure all the generated test cases are closer to real life code and don't go too extreme which wastes resources" (decision "C2-T1zb", the facts).
- **C2-T1n's stop** (`git show C2-T1n:docs/notes/c2-t1n.md`, "Architect stop at the parameter-heavy cycle's face" and "Reproduction of the parameter-heavy cycle"; its `STATUS.md` line): every unfolding takes its prepared equation; the staged 384-assignment and 622-copy loops pass, and the cases one past keep their checker verdict with uncovered callers; a cycle of 16 methods of 31 parameters scores 8,380,672 of 8,388,608, its staged backward body counts 82,824 and its two-direction body 100,683, and its full proof with the legacy document lookup reaches the default count at the recursive call; N is the largest share (0.859375) and takes no further step. Open: the rest of the family, the reached-forward aggregate, the full document schedule, the real size, the fixtures, the patches, the prover, the gate and the review.
- **This is C2-T1n's fourth stop at a face of its family**; three of them were shapes no real method has.
- **M12-T5ca's lesson** (`docs/notes/m12-t5ca.md`): real size is judged by the failing shape, by a scan of that shape over the four libraries' bytecode; C2-T1zd's scan read one function's depth and a block's tokens that way (`docs/notes/c2-t1zd.md`, section 5).
- **C2-T1n's family at its stop** (its note, "Checked unfolding and production block preparation", the table): passed at the face `qloop` 384 (51,440), the loop of copies 622 (57,647), `aloop` 84 (74,967), `mix` 120 (55,735) and `ncycle`'s 16 methods at 49 additions (99,745). Open: the call cycle that its parameters bring to the face, F3's loops (`rw`, `rwn`, `r`), and the note's cycle builder at 10, 20, 30 and 32 methods.

**Measured** (the note, sections 2 to 6; production is each emitted `Tv` command counted by C2-T1n's `measure_tv`, staged is C2-T1n's own two-direction body diagnostic regenerated for the probe's methods; both calibrated on C2-T1n's records within 2.3 %).
- **The real shapes** (section 2; `docs/notes/c2-t1ze/scan-cycles-and-carried.py` over the four libraries, 241,111 methods, upper readings: calls by the lifter's single-target rule, every other refusal ignored, a loop's every function carrying every slot of its region):
  - *call cycles:* 366 of two or more methods, 336 within the bound today: at most 12 methods, 14 parameters a method and 61 in all (A at most 504); every cycle at most 14 a method. The highest within reach 0.989, by their bodies (`KotlinLikeDumper`: 8 methods, 39 parameters in all). The stop's 31 a method and 496 in all are 2.2 and 8.1 times these.
  - *carried locals:* of 14,847 loop blocks (two or more functions), those within today carry at most 48 locals a function, those within at A_TV 32,768 or 16,384 at most 41; the two regions above 48 (51 and 59 slots, 18 and 38 functions) score 3.2 and 12.1. F3's 138, 100 and 64 locals carry 141, 103 and 67 parameters.
  - *members:* cycles within at most 12 methods; the 14 cycles of 13 or more (to 175) lie above the bound.
  - *the census per block* (`census-blocks.py`, the goldens' and proof regression's 387 blocks): at most 10 parameters or components a function; 57 blocks hold a method, at most 4 methods and 9 parameters in all; at most 0.371 at A_TV 16,384. C2-T1za's census: at most 15 parameters and 11 components a function, A at most 1,411. The product generator's cycles (`r0`, `pa`, `pb`) carry two parameters a method.
- **Call cycles** (section 3): the staged body grows with the parameters the cycle carries, 49,997, 60,757 and 98,376 at 240, 304 and 496 in all; at the face by their bodies, cycles within 16 parameters a method and 128 in all count 33,112 to 43,712 (12 methods of 5 with plain statements, 16 of 4 and 16 of 8 with chains, 4 of 16 and 8 of 16 with plain statements). Production adds the legacy document lookup, 57,000 to 103,000 for a cycle (94,512 to 135,753 at those faces; 179,868 for the ring of 16 methods of 15 at 0.531) and 6,457 for the one-method loop `qloop`.
- **F3's loops** (section 4; production, each face the largest K within): at today's constants the faces at 64 parameters a function count 131,992 (`rw`), 144,440 (`rwn`) and 135,491 (`r`), with A's share 0.09 to 0.16. At A_TV 32,768 the `rw` face at 48 parameters counts **100,665** (`rwn` 94,602; at 32, `rw` 80,461). At A_TV 16,384 the faces at 32 parameters count 66,754 to 70,448 and at 48 parameters 70,432 to 87,749, and the `rw` face at 61 parameters **102,413**.
- **At A_TV 16,384** (section 5): `qloop`'s face stays at 384 and `aloop`'s at 84; the loop of copies' moves to 621, `mix`'s to 119 and `ncycle`'s to 48, one step each. By the families' maxima the seven libraries lie at most 0.422 and the six generator units 0.965 (1.051 at 8,192). By the scan's upper readings, 127 of the 14,643 real loop blocks within today and 1 of the 336 cycles lie above it.
- **Above real shapes, by my error** (section 6): the parameter rings of 16 methods of 15, 19 and 31, a cycle of 2 methods of 32 parameters (emitted only), and F3's loops at 61 and 64 parameters a function. Their counts are only the record of where the count passes 100,000; none is a shape of the family, and C2-T1n builds none of them.

**Decided.**
1. **(a) Each kind still open, its real shape, and the face C2-T1n proves.**
   - **The call cycle that its parameters bring to the face (the stop).**
     - Real cycles carry at most 14 parameters a method and 61 in all, and parameters bring none of them to the face: 61 parameters weigh about a tenth of the bound, and the highest real cycles reach it by their bodies. The stop's shape is not real.
     - So C2-T1n proves the largest real shape with a margin: **16 parameters a method** (1.14 times the real 14; it holds the census's 15) and **128 in all** (2.1 times the real 61), at the face by the methods' bodies, at the two limits' corners: 16 methods of 8 (128 in all) and 8 methods of 16 (both limits). Their staged bodies count 43,712 and 40,537.
     - What lies between those and the bound's face along parameters (about 16 methods of 19 at A_TV 16,384) is not probed and takes `call.component` by two limits on the quantity the kind grows with (item 2): `CALL_WIDTH_TV` 16 and `CALL_PARAMS_TV` 128. No real cycle lies above them.
   - **The call cycle at the face by its bodies** (`ncycle`'s kind, passed): real cycles reach this face (0.989), so C2-T1n proves it at real shapes: `ncycle`'s 16 methods of 3 at its face, and the real shape, 12 methods of 5 parameters with plain statements (25 a method at A_TV 16,384; staged 37,068).
   - **F3's loops (a loop whose functions carry many locals).**
     - The validation's walk pays for each carried parameter several times what A's weight gives it. A_TV was the checker's A_MAX, set by the model's build at half the default count, not by the validation's family.
     - By decision "C2-T1v"'s rule (the largest power of two at which every declaration of the family at the face counts at most 100,000), with the family within real shapes and the width limit below: **A_TV = 16,384**. At 32,768 the `rw` face at 48 parameters counts 100,665, and real loop blocks within today carry 48; at 16,384 every face at 32 and 48 parameters counts at most 87,749.
     - At 16,384 the `rw` face at 61 parameters still counts 102,413. So **a function of a block carries at most 48 parameters and returns at most 48 components** (`WIDTH_TV`, on A's own factor max(a_f, w_f)): every real loop block within at 16,384 carries at most 41 (a margin of 1.17 times), the census at most 15 parameters and 11 components.
     - So F3's face lies at the limit: `gen_live.py`'s `rw`, `rwn` and `r` at 45 locals (48 parameters) at K 2 (87,749, 82,368, 70,432), K 3 above the five measures, and 46 locals (49 parameters) above the limit; inside, at 29 locals (32 parameters), `rw` K 4, `rwn` K 5 and `r` K 6 (67,992, 70,448, 66,754).
   - **The ring by its members** (the note's cycle builder at 10, 20, 30 and 32): real cycles within carry at most 12 methods; rings to 32 hold the census's (the goldens' 13 functions, the units' 19, `review/M12-T5b`'s thirty) and lie inside the bound and the limits (one parameter a method, at most 32 in all). They stay as the plan has them (C2-T1n: 7,671, 15,263 and 22,876 at 10, 20 and 30, both directions).
   - **The closed kinds under A_TV 16,384:** `qloop` 384 (385 above) and `aloop` 84 (85) unchanged; the loop of copies 621 (622), `mix` 119 (120) and `ncycle` 48 (49). Each face moves at most one step down its own kind, whose count grows with its size, so C2-T1n's record at the old face bounds it, and the old face is now the one past.
   - **Real code and the census.** By the scan's upper readings, 127 of the 14,643 real loop blocks within today, and 1 of the 336 cycles, lie above A_TV 16,384. Each keeps its model and checker verdict, with `call.component`; the limits cut none of them. Every block of the census stays covered: the goldens and proof regression per block at most 0.371; by the families' maxima the seven libraries 0.422 and the six generator units 0.965; `review/M12-T5b`'s thirty and the envelope's 32-member ring add 0.002; every census function and cycle lies within the three limits. The census blocks a record names above the bound stay above it (`flow:633:9:true`, `a.m5`; `review.T7k.mixed.loop0`). Every other generated block above it, by the step or a limit, has `call.component` by the rule and is counted among its run's uncovered methods by kind.
2. **(b) The bound.** The fallback of decision "C2-T1v", item 1 applies at J_TV = J_MAX, N_TV = 2,048, Q_TV = Q_MAX, P_TV = P_MAX and **A_TV = 16,384**, in integers `512 J + 4,096 N + Q + 8 P + 512 A <= 8,388,608`, with three limits of `TvEmitter`'s on what a block carries:
   - `WIDTH_TV` = 48: no function of the block has more than 48 parameters or more than 48 components of its result (the a_f and w_f of decision "C2-T1za", item 1, as the checker counts them);
   - `CALL_WIDTH_TV` = 16: no method of the block has more than 16 parameters;
   - `CALL_PARAMS_TV` = 128: the methods of the block have at most 128 parameters in all.
   - A method of the block is a function of it that is a method's own model, not a loop's or a join's.
   - A method one of whose functions is in a block above the bound or past a limit has `call.component`, and its callers lose coverage by the existing rule. It keeps its model and its checker verdict; `tv-covered.txt` does not change.
   - `docs/naming.md`'s sentence (it replaces decision "C2-T1za", item 4's) reads, word for word:
     > A method one of whose functions is in a block above the validation's bound has the construct kind `call.component`, which the covered set does not hold (decision "C2-T1v"). A block is above the validation's bound when its five measures exceed `TvEmitter`'s J_TV, N_TV, Q_TV, P_TV and A_TV by the form of the bound of "Recursion and the order of definitions", when one of its functions has more parameters, or more components of its result, than `TvEmitter`'s WIDTH_TV, or when one of its methods has more parameters than `TvEmitter`'s CALL_WIDTH_TV or its methods more parameters in all than `TvEmitter`'s CALL_PARAMS_TV (decision "C2-T1ze").
   - **Nothing is loosened.** A_TV comes down and the limits refuse coverage above real shapes; no heartbeat count or option, recursion depth, timeout, comparison, rule of a result, verdict or count of inputs changes, and the checker's five constants stay (decision "C2-T1zb", item 3).
3. **(c) What C2-T1n's next session does** (builder-trusted, on its branch, merging `main` first: this decision, and C2-T1zc, which is on `main`). Its entry is amended in place.
   - **The design first**, in its note before the code: how `TvEmitter` reads each function's a_f and w_f (the checker's counts it already checks) and which functions of a block are methods.
   - **The build:** `TvEmitter`'s fallback at the bound of item 2 and its three limits; `docs/naming.md`'s sentence; `TvEmitter`'s test with the long loop at 384 and 385 assignments as before, and for each limit a block at it and one past it, each with a caller (a loop's function at 48 and 49 parameters; a cycle's method at 16 and 17; a cycle's methods at 128 and 130 in all).
   - **The family**, each kind at its largest size within the bound and one past it, the one past with a caller. Every declaration counts at most 100,000 and every proof is checked, on the production schedule as C2-T1n writes it:
     - loops: `qloop` 384 and 385; the loop of copies 621 and 622; `aloop` 84 and 85; `mix` 119 and 120; F3's `rw`, `rwn` and `r` at 45 locals at K 2 and K 3, and at 46 locals at K 2 (past the width limit); inside, at 29 locals, `rw` K 4, `rwn` K 5, `r` K 6;
     - cycles (`docs/notes/c2-t1ze/gen_cycle.py`, read only): `ncycle` at 48 and 49; 12 methods of 5 with plain statements at 25 and 26; 16 methods of 8 with chains at 38 and 39; 8 methods of 16 with plain statements at 30 and 31; one past each cycle limit, 7 methods of 17 (119 in all) and 13 methods of 10 (130 in all); the note's cycle builder at 10, 20, 30 and 32 methods, inside.
     - Not built: every shape past a limit but these, and every shape above real shapes (the stop's 16 methods of 31, the rings of 16 methods of 15 and 19, F3 at 138, 100, 64 and 61 parameters): C2-T1n's and this decision's records stand.
   - **The schedules decide the cycles' counts.** Today's production counts 94,512 to 135,753 at the cycle faces above, against staged bodies of 33,112 to 43,712. The difference is the legacy document lookup, which the full document, helper-order and reached-forward schedules (C2-T1n's open items) replace.
   - **The census** is read per block for the goldens and proof regression (`docs/notes/c2-t1ze/census-blocks.py`, at most 0.371, every block within the limits), and by the families' maxima for the others (0.422 and 0.965); the note names the census blocks above the bound that a record names.
   - **The stops** (each written for the architect, no constant, limit, set or rule changed):
     - a shape of the family fails its proof or counts more than 100,000 at its face on the schedule as written, after one step down of the constant with the largest share in it (J_TV, Q_TV, P_TV or A_TV, once each; N_TV takes no further step; the limits take none). Every shape of the family now lies within real shapes with the margins stated, so such a stop is at a real shape;
     - a block of the seven libraries, of the goldens or of proof regression lies above the bound or past a limit;
     - a golden moves other than by the new lines;
     - a consumer or a schedule cannot hold the family without a change of `lean/AchatesExec/**`, `lean/AchatesProof/TvCheck/**` or a limit (that would go to the person).
   - **The rest of decision "C2-T1zd", item 3's remaining list stands:** the reached-forward target and aggregate, the production emitter schedule, the real size (the six units, every unit ok, 0 failures, their uncovered methods by kind in the note), the two fixtures the note found missing, and the reviewer's sets, now at the validation's face and at each limit within the envelope with `call.component` one past each. Every other acceptance item stands.
4. **(d) The order, otherwise unchanged** ("Order", item 5a, amended).
   - `ops/finish C2-T1ze`; then C2-T1n resumes at once on its branch (merging `main` first) by item 3.
   - C2-T1zc is on `main` (`1af83f46b`), so C2-T1n's acceptance's sets and the reviewer's sets run on a head with it; C2-T1n merges after it.
   - C2-T1x waits for C2-T1n: it writes its fixtures at the validation's bound, its limits among them, and triage its goldens once C2-T1n is on `main`; it merges after C2-T1n.
   - C2-T1l runs after all three ("Order", item 5b). The next free ids are C2-T1zf onward.
5. **What else changes.**
   - `plan/C2-tasks.md`: C2-T1n's entry (above), this entry, the summary's rows, "Order" item 5a, C2-T1x's fixture at the validation's bound, and C2-T6's limitations (the validation's bound at A_TV 16,384 and its three limits).
   - `STATUS.md`: the task list. `docs/notes/c2-t1ze.md` and `docs/notes/c2-t1ze/`: the scan, the probes and their scripts.
   - **No rule of the promise package, of `lean/AchatesProof/TvCheck/**`, of `lean/AchatesExec/**` or of the build's configuration changes.** The constants, the limits, the fallback's kind and its sentence are `TvEmitter`'s and `docs/naming.md`'s (decisions "C2-T1v" and "C2-T1za"). A method with `call.component` has no theorem and falls under `docs/promise/soundness.md` section 6's second case, as every uncovered method does. So nothing goes under "Needs a human", and **the person does not approve before C2-T1n resumes.** The operator tells the person that the validation's weight of what a block carries took three steps and has three limits at real shapes, with the reason (the stop's and F3's shapes carry what no real block carries; the walk pays per carried parameter) and the effect on real code (by the scan's upper readings 127 of 14,643 loop blocks and 1 of 336 cycles within today, none of the census; each keeps its model and checker verdict).
   - **Not chosen:**
     - the parameter cycle proved at its face (16 methods of 31: eight times what any real cycle carries; the person's question);
     - A_TV 32,768 with a lower width limit (62 loop blocks above it instead of 127 by the upper reading, but its face at the limit is not measured and lies nearer the count: at 48 parameters it counts 100,665);
     - A_TV 8,192 with no width limit (the six units' maxima reach 1.051, and 236 loop blocks lie above it);
     - N_TV for call cycles at 1,024 (a cycle at the face by its bodies counts 33,112 to 43,712 staged, so N is not what it pays for, and the step would put 33 real cycles above the bound);
     - a limit on a cycle's parameters in all alone (two methods of 64 would then be admitted, 4.6 times a real method's 14);
     - the checker's constants changed (the models build; decision "C2-T1zb", item 3);
     - the recursion depth, the heartbeat count or the emitted options changed (a loosening, and the build's configuration).

## C2-T1zh — C2-T1n's three stops at the five-program unit and guava's whole document. The listing's stop is not the part form: its words audit compiles the whole document as one term, and the compiler's recursion grows with that term (on `main` the real 306-method unit and 2,080 of the smallest methods fail; 257 to 1,040 small methods and `review/M12-T7k`'s 600 pass). So the audit evaluates a document in units of a bounded size (C2-T1zi, builder; a script, so after the person's approval). Every selection takes its bounded proof at every size, with no reduction chosen by a size (C2-T1n). The class side's commands go per part of the class list, and two more bounds of option A, 2,048 class names and the record bound over the constants, make A's construction hold for every list (C2-T1n). C2-T1n resumes at once; its 30 units wait for C2-T1zi, its bound step for the person (2026-11-23, architect)

**The facts.** Read on `a3f2910a2` (`Merge C2-T1zf`). C2-T1n was read at `f7c3b7cf5` (branch `C2-T1n`, not merged), with its files under `wt/C2-T1n/`, read only. Measured on lane L (cores 8 to 11, this container 16 GB). No generated unit's `Tv` and no guava `Tv` was built. The measurements, their commands and their scripts are in `docs/notes/c2-t1zh.md` and `docs/notes/c2-t1zh/`.
- **C2-T1n's stops** (its note, "Architect stops in the first generated unit and Guava"; its `STATUS.md` line).
  - The 30 five-program units hold the same 9,139 rows as the six old ones. The first, `ecj/c0000`, builds its `Tv` in 621 s at about 5.7 GB, and the check validates all 306 theorems.
  - (a) Its statement listing (`scripts/check_statements.lean`) then exits 1: `maximum recursion depth reached in the code generator`.
  - (b) guava 32.1.2's whole document (15,546 methods, 1,161 classes, 384 ACCEPTED) stops at the default count in `achates_tv_select`.
  - (c) Its class schedule writes 746,679 commands and theorems for 384 theorems, about 29 times the unit's for 306.
- **(a) The listing's stop holds by the document's whole term, not by the part form** (the note, section 2).
  - On this head, C2-T1n's isolated listing command (with `Tv` left out: the words audit reads `Ir.doc` alone) lists documents of 256, 257, 520 and 1,040 small methods (none, 2, 3 and 5 parts of the methods list) and 256 methods of 12 assignments. It fails on 2,080 small methods (`maximum recursion depth has been reached`).
  - `review/M12-T7k`, the set that guards this audit "at every size the emitter emits", passes `run.sh . --deep` (`methods300`, `methods600`, `flat800`). Its documents carry no class field, no constant and no `Nat` numeral in a record.
  - The real unit's document fails on `main` as on C2-T1n's branch. This checkout's writer gives the same `Ir.doc`, byte for byte: 306 methods, 30 classes, 10 constants. The same records as one flat list fail too. Without the classes, or with one constant of the ten, or with the first part only, it passes.
  - The cause, by the pinned sources. `wordsAudit` closes `Ir.doc` over its input definitions and compiles that one term by `Meta.evalExpr`. The compiler's simplifier recurses once for each `let` and each nested inlining (`Lean/Compiler/LCNF/Simp/Main.lean`, line 218; `SimpM.lean`, lines 146 to 170). Its limit is the context's `maxRecDepth`, 1,000 by default (`Lean/CoreM.lean`, line 224); the listing sets no option.
  - So any document whose whole term is large enough fails, parted or not. That is every whole-library document measured (guava 15,546 records, jackson 10,650 methods, commons-io 3,100), and units of five programs or of 25.
  - **For `main`.** No fixture document (at most 68 methods) and no review set reaches it, so the tiers are green. A user's validation does not change: `scripts/tv-check.sh` does not run the listing. The listing refuses (exit 1); it never gives a wrong verdict, and it is a tool of the evidence (`docs/promise/evidence-assumptions.md`, section 2). But the generated row's worker runs it, so C2-T1l's generated `tv` line would fail `statement listing` on such units, whatever C2-T1n does. The repair is `main`'s.
- **(b) guava's selection** (the note, section 3). `SourceSelect.prepareCodes` takes the key-code proof only for a leaf of at most 8,000 key bytes (`keyByteLimit`, `lean/AchatesProof/Tv/SourceSelect.lean`, line 109; the same constant in `ActiveLeaf.lean`, line 82). Above it, and for a needle above it or a code collision, `prepareLeaf` reduces `List.find?` over the leaf. guava's first leaves hold 19,953 and 21,208 key bytes, so its first selection times out at the default count.
- **(c) The class side** (the note, section 4).
  - `TvEmitter.ClassSchedule` takes its targets from the object types of the fields of every class record, the names and the sealed trees' roots. For each target it writes up to three commands per name of the whole ancestry order: targets × names. guava: 500 targets over 1,245 names, 494,639 of its 746,679 commands.
  - A document's class set is not bounded by its methods. IR spec section 2.6 closes it over superclasses, field types and the direct subclasses of every member of kind `class`, "in turn", so one entry can bring a whole hierarchy.
  - guava's whole document, the largest real one: 1,161 class records and 2 constants. With the 27 superclass names and 61 field types that have no record, its class side reads 1,242 names by the IR (1,245 ancestry names in C2-T1n's count, through the JDK's chains). A document holds at most its class path's analysed classes: the jars hold 2,020 class files (guava), 1,112 (jackson's three) and 339 (commons-io). The unit: 30 classes, 10 constants.
  - So decision "C2-T1zf"'s two bounds bound neither what the class side writes nor the constants' parts.
- **The rules it meets.** Decision "C2-T1m", item 1 (a): every fact over a whole document or component is prepared by commands over bounded parts. Its item 1 (b) and (c): "a fix for some sizes only … a case, not a rule". Its item 1 (d): a change of `scripts/`, `lean/AchatesProof/TvCheck/**`, `lean/AchatesExec/**`, `frontend/ir/**` or the build's configuration stops C2-T1n and goes to the person. Decision "C2-T1zf", item 1: the validation within constants of the code, `document.size` above, option A or B the person's. "Rules", "Nothing is loosened" and "Sizes within the envelope". The brief: a choice that changes a script of `scripts/` goes to the person.

**Decided.**
1. **(a) The words audit evaluates a document in units of a bounded size** (C2-T1zi, `[untrusted]`, builder; then the reviewer's case in `review/M12-T7k`; after the person's approval, "Needs a human", item 4).
   - **The rule.** `wordsAudit` compiles and evaluates no term that grows with the document.
     - It evaluates the document's closed value in units. Each unit is one definition of the program's own environment, of at most U nodes, U a constant of the script that no document chooses.
     - Each unit is made from the kernel values of the input definitions, as `closeInputTerm` makes the whole term today. A value larger than U, a record's included, is cut into units joined by reference to units compiled before it.
     - So no compilation's depth or work grows with the document, a list's length or a record's size. U is chosen, and its margin below the compiler's default depth stated, in the note.
   - **What stays.** The audit's records and their order; every refusal (the preflight, the inert allow-list, and the residual-input scan, now per unit: no unit names an input constant); its rule that no compiled code of an input module is run; `List.flatten`'s executable spelling by its `@[csimp]` theorem; Lean's default options in the listing's context.
   - **Why.** It removes the cause at every size: the measured stop is one compilation of the whole document, and the part form plays no part (the flat list fails too). No limit moves: raising `maxRecDepth` in the listing's context would be a limit raised (PLAN §11.6), and a case. Every evidence route that runs the audit keeps it: the suite, the fixture packages and the generated row.
   - **Not chosen.**
     - An option in the listing's context (`maxRecDepth`): a limit raised.
     - Meta reduction of the document (M12-T7k's removed route): its depth and work grow with a list.
     - Running the input module's compiled `Ir.doc`: it breaks the audit's rule that no compiled code of an input module runs (M12-T7f).
     - An audit per method over part of the document: `Sem.expectedWords` reads the method's closure through the whole document's lists.
     - No audit above a size: it narrows the evidence that `proof-templates.md` section 5 names for every fixture package and the suite.
   - **The trusted base and the promise do not change.** The listing is a tool of the evidence (`evidence-assumptions.md`, section 2). `proof-templates.md` section 5's sentence ("The words audit compares the `assumes` of each ACCEPTED entry with `Sem.expectedWords`") holds as written. It is a script of `scripts/`, so it is the person's ("Needs a human", item 4), and it is outside C2-T1n's paths (decision "C2-T1m", item 1 (d)).
   - **The set.** `review/M12-T7k`'s honest documents miss the measure that fails. Its reviewer adds, on C2-T1zi's branch, an honest case at a real generated shape within the envelope and real documents: classes with fields, constants and `Nat` numerals, at about a five-program unit's size. It fails on `main` with this stop and passes on the branch. The reviewer measures the shape.
2. **(b) Every selection takes its bounded proof at every size** (C2-T1n, its paths: `lean/AchatesProof/Tv/**`).
   - **The rule.** No command of the library chooses, by a size, to reduce a lookup over a whole leaf, part or list.
     - A leaf's key codes are prepared in commands each over at most a constant number of key bytes, or over one key alone when that key's own bytes pass it. They are joined by commands over a fixed number of such facts.
     - A needle's code is its own size.
     - A collision of codes, if the encoding admits one, is decided over the records that share the code, never by `List.find?` over the leaf.
   - `keyByteLimit` and the reduction fallback go, in `SourceSelect.lean`, in `ActiveLeaf.lean` and wherever a search of `lean/AchatesProof/Tv/**` finds another size-chosen reduction. The note's design names each before the code.
   - **Why.** The 8,000 bytes made the bounded proof a case (decision "C2-T1m", item 1 (c)): guava's real leaves hold 2.5 to 2.7 times as many, and a class path of longer names passes any such constant. A key's own size is the record's own, which rule (a) allows.
3. **(c) The class side per part, and option A's construction over every list** (C2-T1n: `TvEmitter` and `lean/AchatesProof/Tv/**`).
   - **(i) Per part, now** (no bound, so it does not wait for the person). No class-side command is per (target, class).
     - Each is per (target, part of the class list): C2-T1s's parts, or the library's own segments of at most 256 classes. Or it is per class, for that class's own ancestry facts, or per target.
     - So the class side writes at most about targets × ⌈classes / 256⌉ + c × (classes + targets) commands, each over a bounded part (decision "C2-T1m", item 1 (a)).
     - Its targets are what the theorems' proofs read, stated in the note as the code computes them. guava's 500 targets then take its 5 parts of the class list, not its 1,245 names.
   - **(ii) The class bound, 2,048 names** (option A; the bound step, after the person's answer).
     - The class side's names: every class record of `Ir.doc` and every other name the class side prepares a fact about (a superclass, an object field type, a target).
     - A document above it gives each of its methods `document.size`, as the other bounds do.
     - The largest real document's class side holds 1,242 to 1,245 names (guava), a margin of 64 %. Every document of the measured class paths holds at most its jars' 2,020 class files.
   - **(iii) The record bound over every list** (option A; the bound step). Decision "C2-T1zf"'s method bound, 16,384, bounds each of `Ir.doc`'s lists of methods and of constants. The classes lie within (ii). The largest real numbers: 15,546 methods and 2 constants (guava); a unit has 10 constants.
   - **Why both (i) and (ii).** Per part alone leaves the count growing with the class set, which section 2.6 does not bound by the methods. So decision "C2-T1zf"'s construction needs a constant for every list that a count grows with. The bound alone leaves the cross product: at the bound it is 2,048 × 2,048 pairs, which no real document has, and in guava's real document it is 494,639 of 746,679 commands.
   - **Decision "C2-T1zf", item 1 (a), amended: the construction.**
     - Every command of `Tv` is per method with a theorem (at most 512), per part of one of `Ir.doc`'s lists (at most 64 for the methods and 64 for the constants, 8 for the classes, with their lists of part names), or per class-side name, target or (target, class part) (at most 2,048 names, and 2,048 × 8 pairs).
     - So what one process holds is bounded by the three bounds, whatever the document.
     - The note states every command kind the emitter writes, with its count as a function of the bounds. A kind whose count they do not bound is a stop.
     - The release notes (C2-T6) give the three bounds.
   - **Not chosen.**
     - A class bound alone, or per part alone (above).
     - A class bound over the records alone: the names without a record come from fields and superclasses, and the records do not bound them.
     - The classes counted in the method bound: guava's 15,546 methods and 1,161 classes pass 16,384, so the largest real document would lie above it.
4. **(d) The person's options, with these changes** ("Needs a human", item 1, amended).
   - **Option A** (recommended): three bounds. 512 methods with a theorem; 16,384 records in each of `Ir.doc`'s lists of methods and constants; 2,048 class-side names. `document.size` above any of them.
     - The trusted base and the promise do not change.
     - No measured real document lies above any bound: guava's whole document holds 384 methods with a theorem, 15,546 methods, 2 constants and 1,242 to 1,245 names.
   - **Option B**: as decision "C2-T1zf" states it (the check, the promise, the scripts, the goldens). It takes (b) and (c) (i) as well. It needs (c) (ii)'s bound for one machine too, since the class side is per document under B as well.
   - Under either option, (b) and (c) (i) come first, and C2-T1n builds them now.
5. **(e) What C2-T1n's next session does** (builder-trusted, on its branch, merging `main` first). Its entry is amended in place.
   - **First, the design note**, before the code:
     - (b)'s search and its bounded construction;
     - (c) (i)'s schedule and its targets;
     - the table of every command kind with its count as a function of the three bounds.
   - **Then the build** of (b) and (c) (i), with tests beside the existing ones on small documents. The `Tv.lean` goldens move by C2-T1n's lines only, as before.
   - **guava**:
     - the 87-line prefix of its `Tv` (C2-T1n's reproduction) passes;
     - then its whole document, as decision "C2-T1zf", item 3 says: `Tv` built, `bash scripts/tv-check.sh`, every method with a theorem validated, its peak and CPU seconds in the note;
     - a failure, or a peak above the lane's 16 GB, is a stop.
   - **The 30 units wait for C2-T1zi on `main`.** C2-T1n merges `main` once C2-T1zi is on it, then runs the generated row once (`generated-tv-sem.sh tv` with `JOBS` at `⌊14 / P⌋`), as its acceptance states. It does not run a unit alone before that: the row's run is the measurement.
   - **The bound step waits for the person's item 1**, as before, now with the three bounds. Its tests are at each bound and one past, at the cheapest shapes, with no Lean build. The faces are as decision "C2-T1zf", item 3 states. The class bound's face is guava's whole document, the largest real class side; no larger probe is built ("Sizes within the envelope").
   - Whichever of the two waits ends first goes first: within the bounds the module does not change.
   - **The rest of its list as before**: the unfiltered fixture row, the patch judge, the prover's regeneration, the review and the gate.
   - **The stops** of decision "C2-T1zf", item 3, and two more:
     - a command kind whose count the three bounds do not bound;
     - a design that needs a reduction chosen by a size.
   - **Nothing must be answered before C2-T1n's next session.** It does (b), (c) (i) and guava's whole document. After that session, its 30 units wait for C2-T1zi (that is, for the person's item 4), and its bound step for item 1.
6. **(f) The order, otherwise unchanged** ("Order", item 5a, amended).
   - `ops/finish C2-T1zh`. C2-T1n resumes at once on its branch, merging `main` first.
   - **C2-T1zi** starts once the person has approved "Needs a human", item 4. Its builder, then the reviewer's case on its branch, then its gate, then `ops/finish -r C2-T1zi`.
   - C2-T1n merges `main` once C2-T1zi is on it, before its generated row's run.
   - C2-T1zg waits for items 1 and 2, as before. C2-T1x merges after C2-T1n.
   - C2-T1l runs after C2-T1n, C2-T1x, C2-T1zg, C2-T1zi and the rest of item 5b.
7. **"Needs a human"** (`STATUS.md`). Decision "C2-T1zf"'s entry and this decision's item become one entry with four items, since they interact.
   - Item 1: A (three bounds, recommended) or B.
   - Item 2: the chunk.
   - Item 3: optional, the share.
   - Item 4: the words audit's route in `scripts/check_statements.lean` (C2-T1zi). It is recommended: no trusted-base or promise change; without it, the generated row fails at the listing with units of five programs or of 25.
   - Nothing waits for the person before C2-T1n resumes.
8. **What else changes.**
   - `plan/C2-tasks.md`:
     - C2-T1n's entry: the stops' routes, the bounds, the next session, the stops and the dependencies.
     - The entries C2-T1zh and C2-T1zi.
     - C2-T1l's dependencies (C2-T1zi) and C2-T6's bounds.
     - The summary's rows, "Order", items 5a and 5b, and "Needs the person", item 4.
   - `STATUS.md`: the task list (C2-T1zh, C2-T1zi) and "Needs a human".
   - **No rule of the promise package, of `lean/AchatesProof/TvCheck/**`, of `lean/AchatesExec/**`, of `frontend/ir/**` or of the build's configuration changes.** One script changes, `scripts/check_statements.lean`, by C2-T1zi after the person's approval.

## C2-T1zj — C2-T1n's stop at the expected-word schedule's count, and every command kind of `Tv` against the bounds at once. The word search is proved by the names it reaches, not by its queue's points: library theorems about `Sem.wordsNamesLeaf.go` and `Sem.wordsNamesNode.go` as `Words.lean` defines them, unchanged, and facts per class-side name, per method record and per (theorem, part). So its count is a function of the three bounds, and no further bound is set. Every lookup in `Ir.doc`'s three lists goes by the list's order; every class pair goes by segments of 256 class-side names; the writer's class leaves, packed by nodes, are read per leaf only. A count is within the bounds when it is linear in one of five units; C2-T1n reschedules any other kind within its own paths, with no stop. The person's answers recorded: option A (the 512 bound checked again at M10), the chunk of five, the words audit (2026-11-24, architect)

**The facts.** Read on `7ba1117a6` (`Merge C2-T1zh`). C2-T1n was read at `cc0811538` (branch `C2-T1n`, not merged; `main` through C2-T1zh merged into it), with its files under `wt/C2-T1n/`, read only. Measured on lane L (cores 8 to 11, this container 16 GB). Nothing was built: scans of class files and IR, and counts of a saved module. The measurements, their commands and their scripts are in `docs/notes/c2-t1zj.md` and `docs/notes/c2-t1zj/`.
- **C2-T1n's stop** (its note, "C2-T1zh resumption and command-count stop"; its `STATUS.md` line).
  - `WordSchedule.search` follows the queue of `Sem.wordsNamesLeaf.go` and `Sem.wordsNamesNode.go`, duplicates kept. At each point it writes a `word_seen` command for every prior point.
  - One class with F fields of one type gives (F + 1)(F + 2) `word_seen` commands: 6, 42 and 132 at F = 1, 5 and 10 (its `commands.tsv`, SHA-256 `18c0ccc4…`, checked here). None of the three bounds limits that count.
  - Dropping duplicates alone would misalign the schedule with the queue and its fuel.
  - Class packing counts field nodes: guava's 1,161 classes take ten writer leaves, while C2-T1zh's construction counted 8 class parts at 2,048 names.
- **The semantics** (`lean/AchatesExec/Sem/Words.lean`, lines 269 to 299; trusted; the note, section 2).
  - A name in `seen` is skipped. A leaf (in the node search, a record with a permitted list) ends the search `true`. A name with no record joins `seen`. A record's name joins `seen`, and its permitted names (leaf search only) and object field types join the queue's end, one entry per field.
  - So each name is expanded at most once, and the result depends only on which names the search reaches.
  - The fuel counts the seeds, the records, and every record's fields and permitted names, plus 1. The queue's entries over a whole search are fewer than that, for every document.
  - The seeds are a method's object types and its `new` classes. IR spec 2.6, rule 1, puts them in the class set, so they are class records.
- **Real shapes** (the note, section 3: the four libraries of `docs/notes/c2-t1zb.md` and guava 32.1.2, by their class files).
  - The most fields of one type in a class: 200 (kotlin-compiler-embeddable's `BackendJsSymbols`); 12, 6, 6 and 5 in the other four.
  - The object field occurrences a document's search can reach: all its records' object fields. On kotlin-compiler-embeddable's class path, 15,052 in its 2,048 heaviest classes; guava's whole document holds 949 (at most 14 in a record, 5 of one type).
  - The most instance fields in a class is 219; no class of the five jars holds more than 255.
  - Under the queue schedule, `BackendJsSymbols` alone gives 40,602 `word_seen` for one theorem's two searches, and a search over 15,052 occurrences about 10⁸. A schedule linear in the points is still per (theorem, point), about 1.5 × 10⁷ at the theorem bound.
- **The writer's class leaves** (`frontend/ir/src/main/java/achates/ir/IrLeanWriter.java`, `RecordWriter`; the note, section 4).
  - A class record counts 1 node plus its fields when it holds at most 255; with more, its fields go into parts of its own and it counts 1.
  - Leaves hold at most 256 nodes, and each leaf holds at least one record. So the class leaves are at most the records: up to 2,048 at the class bound, 10 in guava.
  - The methods and constants lists hold one node a record: 256 records a leaf, at most 64 leaves at 16,384.
- **The lists' order** (the note, section 5). V-DOC-2, V-CLS-1 and V-CST-1: each of `Ir.doc`'s three lists is strictly ascending by the key a lookup names.
- **C2-T1n's inventory** (its note's table, twelve rows) and **guava's saved module** (the note, section 6: 746,295 commands of 84 kinds, written by C2-T1n's code before C2-T1zh's routes).
  - The class pairs: `subclass` 315,639, `subclass_prefix` 179,000, `class_node_member` 75,945.
  - Point selection: `select` 37,875, one line per (needle, leaf): 1,245 class names × 11 and 390 method ids × 62.
  - Per (theorem, part): `call_part_subset` 23,808 (384 × 62); `sparse_inactive` and `inactive` 23,005 each.
  - Activation roots are the methods with a theorem: 384 roots for 384 theorems.
- **The rules it meets.**
  - Decision "C2-T1m", item 1: (a) every whole-document fact by commands over bounded parts; (b) the cause removed, not a case; (c) "a fix for some sizes only … a case"; (d) its stops.
  - Decision "C2-T1zf", item 1. Decision "C2-T1zh", items 2 and 3 and its construction: "a kind whose count they do not bound is a stop".
  - "Nothing is loosened" and "Sizes within the envelope" (`plan/C2-tasks.md`, "Rules"); CLAUDE.md's rule on generated inputs at real sizes.
  - The brief: a choice that changes a rule of the promise, the check, `lean/AchatesExec/**`, `frontend/ir/**`, the build's configuration or a script goes to the person.
- **The person's answers** (to the operator, 2026-11-23 about 16:36 -0800, choosing among the operator's options on the entry of decisions "C2-T1zf" and "C2-T1zh").
  - Item 1: "A, recheck at M10". Option A's three bounds now. When M10 is planned, the 512 bound is checked again against real runs as coverage grows, with option B the route if real runs come near it.
  - Item 2: "Approve 5" (C2-T1zg). Item 4: "Approve" (C2-T1zi).
  - Item 3 was not asked. Its default runs: every program.

**Decided.**
1. **(a) The expected-word search is proved by the names it reaches** (C2-T1n; `lean/AchatesProof/Tv/**` and `TvEmitter` only).
   - **The rule.** No word command is per queue point, per occurrence of a name, or per (point, prior point). The search's result comes from two kinds of facts.
     - **Two library theorems** in `lean/AchatesProof/Tv/**`, proved once about `go` as `Words.lean` defines it:
       - *Closed set.* Take a set Z of names. Every seed is in Z. No name of Z is a leaf (for the node search: no record of a name of Z has a permitted list). Every record of a name of Z puts only names of Z in the queue. Then `go` gives `false` at every fuel.
       - *Reach.* A seed reaches a leaf through names whose records are not leaves (for the node search: a record with a permitted list, through records without one). Then `go` gives `true` at the fuel `wordsClosureFuel` gives. The theorem proves that this fuel suffices for every document: each name is expanded once, and the fuel counts every record's fields and permitted names and the seeds.
     - **Facts per document**, each over a bounded part:
       - per class-side name, a constant number: its record or none, whether it is a leaf or a node, its successors, and its standing (in Z, or with a successor nearer a leaf, by a rank). Its record's fields are read by the writer's parts of its own list: one part at every real class;
       - per method record that a theorem's activation reaches: whether every name of its `wordsMethodScan` lies in each search's Z (one for the leaf search, one for the node search), or one does not, and its `cha` flag;
       - per (theorem, part of the methods list): the joins over its activation, in the form of the read coverage;
       - per theorem: its two results.
   - **Its count.** At most a constant times (C + M + T × 64) under the bounds: 2,048 names, 16,384 records, 512 theorems. Duplicates cost only their own record's command, which cites the same successor once per field. They never add a command.
   - **Why.**
     - It removes the cause: the count followed the queue's multiplicity, a quantity no bound counts. The route follows no queue, so there is nothing to misalign.
     - Real shapes put the queue out of reach: 200 fields of one type in one class, 15,052 occurrences in a document within the class bound.
     - The per-name facts serve every theorem, where the queue's points were scheduled again for each distinct list of seeds.
     - The semantics does not move. Both theorems are about the definitions as they stand, the fuel included.
   - **Not chosen.**
     - *A further bound on the occurrences a search reaches,* with `document.size` above it. A bound that holds real documents (15,052; 200 of one type) leaves about 10⁸ commands under the quadratic schedule. A bound low enough for one machine lies below real documents. So no margin is stated: no such bound is set.
     - *The queue schedule made linear* (a `seen` fact per point, by the point where its name was added): it is still per (theorem, point), about 1.5 × 10⁷ at the bound.
     - *Dropping duplicates:* it misaligns with the queue and its fuel (C2-T1n).
     - *A search over distinct names in `Words.lean`:* a change of the trusted base and the semantics, which is the person's, and it is not needed.
   - **The trusted base and the promise do not change.**
     - The theorems and commands are kernel-checked automation, not trusted for a validated method (`docs/promise/soundness.md`, section 6).
     - `Tv.lean` gains only `_tv_data_<n>` definitions and auxiliary lemmas with no declaration range (decision "C2-T1m", item 1 (b)).
     - If a theorem cannot be proved about `Words.lean` as it is, C2-T1n stops (decision "C2-T1m", item 1 (d)). So does a need to change `Words.lean`.
   - **What the class bound and the class parts count**, so that the bound and the writer's packing agree.
     - *Class-side names*, the class bound's measure (2,048), as decision "C2-T1zh", item 3 (ii) defines them: every class record of `Ir.doc`, and every other name the class side prepares a fact about.
       - The word route adds none. Its seeds are class records (IR spec 2.6, rule 1), and its successors are permitted names and object field types, which the class side reads already (rule 3).
       - A name that any design prepares a per-name fact about is a class-side name by that definition. So the bound counts every name a per-name command names.
     - *The class list's parts*, two kinds, each named in the note:
       - the writer's leaves, as `IrLeanWriter` packs them by nodes: at most one a record, so at most 2,048 at the class bound (guava 10). Only commands per leaf read them, preparing the facts of their records;
       - the library's segments: the class-side names in their order, cut every 256, at most 8 at the bound (guava 5). Every command over a pair (a target or a name with a part of the class list) is per segment.
       - No command is per (target or name, writer leaf).
     - Decision "C2-T1zh"'s construction, amended: its "8 for the classes" is the segments; the class leaves are per leaf, at most the records.
2. **(b) Every kind of the inventory against the bounds, now.**
   - **The rule of a count.** It states what decision "C2-T1zh"'s construction means by a count "as a function of the bounds". A kind is within the bounds when its count is at most a constant of the code times the number of one of these units:
     - **U1:** the methods with a theorem (at most 512).
     - **U2:** the records of `Ir.doc`'s methods or constants list (at most 16,384 each); the class-side names and targets (at most 2,048); the rows of the fixed JDK inventory (a constant of the code).
     - **U3:** the writer's parts. These are the parts of the three lists with their lists of part names (at most 64, 64 and 2,048 leaves), and the parts of a record's own lists (a class's fields past 255; a method's locals, statements, cases and outlines) for a record that a unit names.
     - **U4:** the elements of a record that a unit names (a field, a statement, a call edge), each command over a bounded number of them.
     - **U5:** three pairs:
       - (method with a theorem, record its activation reaches): the theorem's own reach (decision "C2-T1m", item 1 (a): "its method and what that method reaches");
       - (method with a theorem, part of a list or segment): at most 512 × (64 + 64 + 8);
       - (class-side name or target, segment): at most 2,048 × 8.
   - **Outside the bounds:**
     - a count that grows with the repetitions of one name (a queue's points; a seed's or a field type's occurrences counted again);
     - a count that grows with points × prior points;
     - a pair not in U5: (key, writer leaf), (key, record), (target, name), (name, name).
   - **U3 and U4 grow with `Ir.doc`'s own size**, which the process holds as the records (decision "C2-T1zf": "above them it holds the records alone"). Commands linear in them are of that same order.
     - At real shapes a class's fields are one inline part: at most 219 instance fields in a class, against the writer's 255.
     - A method's own parts are the theorem's own, within the envelope and C2-T1w's and C2-T1ze's constants.
   - **The rows** (C2-T1n's inventory, in its order):

     | # | Row | Units | Within? | Route |
     |---:|---|---|---|---|
     | 1 | Writer and metadata preparation | U3 (the lists' parts, the entry and helper trees) | yes | — |
     | 2 | Key preparation | U2 and U4 (one slice a key, joins of a fixed fan-in); needles, one a lookup | yes, once row 3 is | — |
     | 3 | Point selection (`select`, `live_select`, `constant`) | (key, leaf) of each list: guava 1,245 × 11 and 390 × 62; up to 16,384 × 64 and 2,048 × 2,048 at the bounds | **no** | **R2** |
     | 4 | Activation roots and closure | roots U1 (guava 384); reach per (root, reached) U5; edges once a (caller, target) U4 | yes, while every root is a method with a theorem | — |
     | 5 | Activation source and selection | per active source node, per (theorem, part) and per active member: U3, U5 | yes, while every active set is a theorem's | — |
     | 6 | Read coverage | per root, per id, per (root, part), per static key (at most K distinct): U1, U2, U5 | yes | — |
     | 7 | Scalar frames and output | per active id (U5), per node (U3, U4), per root, entry and helper (U1, U2), theorem | yes | — |
     | 8 | Class sources and ancestry | per name (U2); its lookups (C × P_c) **no** | partly | **R2** for its lookups; chains of every length by one prepared-edge rule (decision "C2-T1zh", item 2: `short?` and `shortChain` are a reduction chosen by a size) |
     | 9 | Subclass, layout and decoder | the pair loop (C²) and the folds over raw sources (C × P_c) | **no** | **R3** |
     | 10 | Variant and class typing | per name, per permitted edge, per field (U2, U4); (variant, ancestor) and variant dispatch pairs **no** | partly | each name's facts from its parent's (U2); pairs by **R3** |
     | 11 | Component and singleton | per method with a theorem, loop or block function (U1, U4; the block within C2-T1w's and C2-T1ze's constants) | yes | — |
     | 12 | Expected words | `word_weight`, `word_class`, `word_empty`, `words`, `word_start` per leaf, name or root: yes; `word_head`, `word_seen`, `word_advance`, `word_close` per point: **no** | partly | **R1** (item 1) |

   - **R1, the words:** item 1.
   - **R2, lookups by the list's order.**
     - A lookup of a key in one of `Ir.doc`'s three lists reads at most a constant number of parts. The keys are a method id, a class name and a constant's key, the fixed JDK inventory's ids among them. The parts read are the one that holds the key, at its place, or the two neighbours between which it would lie. The list's order locates them.
     - The order is not assumed. It is proved of the literal parts, by commands per part and per adjacent pair of parts, joined over the list's parts by commands of a fixed fan-in (decision "C2-T1m", item 1 (a)'s form).
     - A library theorem gives the rest. In a strictly ascending list, the record at a key's place is `find?`'s first match, and a key between two neighbours has none.
     - So a lookup is a constant number of commands, each over one or two parts. It meets decision "C2-T1zh", item 2: no reduction over a leaf, chosen by a size or not.
     - The codes of decision "C2-T1zh", item 2, stay where a list has no such order, such as an activation's members in their order of discovery.
     - Another fact per part that decides a key's first match from the part that holds it is the builder's choice, stated in the note.
   - **R3, class pairs by segments:** item 1's parts. Every pair is per (target or name, segment). The writer's leaves are read per leaf, to prepare each segment's facts. Each name's ancestry facts come from its parent's, a cycle's members by their own checked closure (as C2-T1n's design routes them).
   - **Why one rule and three routes now.**
     - C2-T1n has stopped four times today, each time at one kind. The rule classifies every row, and the three routes cover every row it puts outside.
     - A kind found later is classified by the same rule. Item 3 lets C2-T1n reschedule it without a stop.
     - Each route removes its cause at every size: a quantity no bound counts, or a cross product. None is a constant chosen for some sizes.
3. **(c) What C2-T1n changes within its own paths, without a stop.**
   - **Its paths:** decision "C2-T1m", item 1 (e). That is `lean/AchatesProof/Tv/**`, `TvEmitter` and its test, the new lines of the `Tv.lean` goldens, `docs/naming.md` where it describes `Tv`'s lines, its note, `STATUS.md` and its review.
   - **What it may change there:** any kind's schedule, its commands, its readers, and the library theorems about `Sem`'s and the IR's definitions as they stand. Every kind must meet item 2's rule.
     - It may replace a kind, merge or split kinds, or make a kind's schedule linear in the records it names.
     - It may add library theorems: the two of item 1, R2's order theorem, theorems about the writer's parts.
     - The note's table states each kind's units before its code.
   - **A kind found outside the rule** is rescheduled to meet it, with no stop.
   - **It stops only for one of these changes:**
     - the trusted base: `lean/AchatesExec/**`, `lean/AchatesProof/TvCheck/**`, `frontend/ir/**`, or the build's configuration;
     - the promise: `docs/promise/**`, or a declaration in `Tv.lean` of a kind the promise's sentence does not name;
     - a script: `scripts/**`;
     - a bound: the three bounds; C2-T1w's and C2-T1ze's constants; the segment's 256 and the writer's 256;
     - a rule: Lean's default count, an option, a depth or recursion limit, a timeout, a comparison or a rule of a result, or a reduction chosen by a size.
   - **A failing acceptance item** (a unit, guava's document, a face, a peak above the lane's 16 GB) is repaired within these paths when it can be: a schedule, a proof, a command's part. It stops only if the repair needs one of the changes above. The note records the failure and the repair.
   - Decision "C2-T1zh", item 5's two stops are read this way. "A command kind whose count the three bounds do not bound" is rescheduled under item 2. "A design that needs a reduction chosen by a size" is a rule, so it stops.
4. **(d) What C2-T1n's next session does** (builder-trusted, on its branch, merging `main` first). Its entry is amended in place.
   - **First, the design note,** before the code:
     - R1's two theorems with their statements, and its facts per name, per method record and per (theorem, part);
     - R2's order facts and theorem;
     - R3's segments, and the writer's leaves read per leaf;
     - the class-side names as item 1 counts them;
     - the table of every kind with its units under item 2, which replaces the inventory's count column.
   - **Then the build** of the selection (decision "C2-T1zh", item 2, by R2), the class side (item 3 (i), by R3) and the words (R1), with tests beside the existing ones on small documents:
     - C2-T1n's word reproducer at F = 1, 5 and 10 (within the envelope and real shapes: 200 of one type is the real most). The word kinds' count is equal at the three, and the theorem is validated at each;
     - each order fact at its cheapest shape: a key at a part's first and last record, between two parts, before the first record and after the last.
   - **guava:** its 87-line prefix, then its whole document (decision "C2-T1zh", item 5).
   - **The bound step no longer waits:** the person chose option A. It follows guava's whole document as decision "C2-T1zh", item 5, states. The class bound is tested at 2,048 and 2,049 class-side names, as item 1 counts them.
   - **The 30 units:** once C2-T1zi is on `main` and merged, once, with no unit run alone before (decision "C2-T1zh", item 5).
   - **The rest of its list as before.**
   - **Nothing must be answered before this session.** Its stops are item 3's.
5. **(e) The order, otherwise unchanged** ("Order", item 5a, amended).
   - `ops/finish C2-T1zj`. C2-T1n resumes at once on its branch, merging `main` first.
   - **C2-T1zg** starts now (the person has answered items 1 and 2): its gate, then `ops/finish C2-T1zg`.
   - **C2-T1zi** starts now (the person has approved item 4): its builder, the reviewer's case, its gate, then `ops/finish -r C2-T1zi`.
   - C2-T1n merges `main` once C2-T1zi is on it, before its generated row's run. C2-T1x merges after C2-T1n. C2-T1l runs after C2-T1n, C2-T1x, C2-T1zg, C2-T1zi and the rest of item 5b.
6. **The person's answers, recorded.**
   - `STATUS.md`, "Needs a human": the entry of decisions "C2-T1zf" and "C2-T1zh" is marked answered, item by item, with the choices above. Item 3 is marked not asked, its default running.
   - "Recheck at M10" goes to `plan/C2-tasks.md`, "Deferred", row 14, deferred to M10-plan; C2-S1 forwards that table into `plan/M10.md`, "Carried from C2". When M10 is planned, the 512 bound is checked again against real runs as coverage grows. Option B (`Tv` in parts, with its check and promise changes) is the route if real runs come near it.
   - `plan/C2-tasks.md`, "Needs the person", item 4: marked answered.
7. **What else changes.**
   - `plan/C2-tasks.md`:
     - C2-T1n's entry: the amendment line, the next session, the three routes and the rule, the bound step, the stops and the dependencies;
     - the new entry C2-T1zj;
     - C2-T1zg's and C2-T1zi's entries (the person's answers);
     - the summary's rows, "Order", item 5a, "Deferred", row 14, and "Needs the person", item 4.
   - `STATUS.md`: the task list and "Needs a human".
   - **No rule of the promise package, of `lean/AchatesProof/TvCheck/**`, of `lean/AchatesExec/**`, of `frontend/ir/**`, of the build's configuration or of a script changes, and no bound changes.**

## C2-T1zk — the words audit's preflight refuses guava's whole document on its walk's fuel (C2-T1zi's stop). The fuel is the environment's constant count plus one, the most first inspections a walk can make, but the walk spends it on every pop, names already inspected included, so it counts edges against a count of names. It now counts first inspections. Every distinct term is still inspected, the refusal's rule and text stay, and the fuel can be spent before a name is left only on a walk that meets more names than the environment holds constants. Guava's closure then passes (15,702 inspections, 101,991 units left); wherever main's walk does not run out, the result is the same. One more count of the script spans the document, Lean's heartbeat count between units; the term walk's binder steps are made to read none. Every other walk and budget counts what it bounds. This lies within the person's approval of item 4, so nothing is asked again. C2-T1zi resumes at once (2026-11-24, architect)

**The facts.** Read on `7ab6b2af2` (`Merge C2-T1zj`). C2-T1zi was read at `4b4c7d1ba` (branch `C2-T1zi`, not merged), with its files under its worktree, read only. Measured on lane S1 (cores 12 to 15, this container 16 GB) by two probe programs run with `lean --run` on copies of two models C2-T1zi built: guava's whole document and the five-program unit `ecj/c0000` (`docs/notes/c2-t1zk.md`; the programs in `docs/notes/c2-t1zk/`). Nothing else was built or run.
- **C2-T1zi's stop** (its note, "Stop in the existing preflight"; its `STATUS.md` line). On guava 32.1.2's whole document (15,546 methods, 384 ACCEPTED; its four model modules built), the listing refuses before any compilation: "manifest document Ir.doc cannot be audited: Sem.Ir.Reason.mk closure walk exhausted before every term was inspected, so its compiled code is not its term". `main`'s script refuses with the same stderr, byte for byte. The probes 256, 257 and 520 and the unit listed on the branch; 2080, `256 12`, `make proofs`, the fixture comparisons and the impact sets were left unrun.
- **The walk** (`tvCompiledApart?`, called only by `wordsAuditPreflight`). A stack from the document's name, a set of names seen and a fuel of the environment's constants plus one. Each pop spends one unit, whether the name was seen or not. A name not seen is inspected once: native reduction, then (input constants only) safety, `implemented_by`, `extern`, `init`, and a kind other than a definition, constructor, inductive or recursor, each refused. Then its type's constants and, for a definition, its value's constants are pushed. The walk refuses with "closure walk exhausted before every term was inspected" when the fuel ends with the stack not empty.
- **Measured** (the note, section 2). guava: 117,692 constants (19,070 of the input modules, 98,622 of the others), so the fuel is 117,693. The closure needs 15,702 first inspections and pushes 171,470 names. Charged per pop, the fuel ends after 10,975 inspections. Charged per first inspection, the walk ends with every name inspected, no refusal and 101,991 units left. Every reached input constant is a definition, and each occurs once in the reached values (15,621 of 15,622; the root none). The unit: 9,068 pops and 422 inspections against a fuel of 100,326, the same result (`none`) in both forms. The only binders in either document's values are `let`s of type `List _`, at most 6 deep.
- **The pinned Lean** (the note, section 3). The words audit runs each document in one `toIO`, which begins Lean's heartbeat count. On the branch, each unit's compilation begins a count of its own (`withCurrHeartbeats`); nothing else does. Between units the term walk's binder steps (`Meta.withLocalDecl`, `Meta.withLetDecl`) call `isClass?` on the local's type. For a type headed by a definition, a `let` or a projection, that reaches `whnf` and its check of the count, a count begun at the document's start. `CoreM`'s `tryCatch` rethrows runtime exceptions, so `isClass?`'s own `try` does not absorb a heartbeat error. For `List _` the check is not reached.
- **The rules it meets.** Decision "C2-T1zh", item 1: the audit's records, every refusal (the preflight among them) and its rule that no compiled code of an input module runs stay, and no limit or option is raised. The person's approval of item 4 ("Needs a human", the entry of decisions "C2-T1zf" and "C2-T1zh"): "Its records, its refusals and its rule that no compiled code of a package runs stay as they are. No limit or option is raised." CLAUDE.md and PLAN §11.6: no rule is relaxed and no comparison loosened.

**Decided.**
1. **(a) The walk's fuel counts first inspections** (C2-T1zi, `[untrusted]`, builder, within its paths: `scripts/check_statements.lean`, its comments on it, its note and `STATUS.md`).
   - **The form.** `tvCompiledApart?` keeps its stack, its set, its order, its fuel's value and every inspection as they are. A pop of a name already seen costs nothing and goes on. Before a name not yet seen is inspected, the walk refuses with the same text, "closure walk exhausted before every term was inspected", if the fuel is 0, naming that name; else it spends one unit and inspects it. The walk ends when the stack is empty. Its comment states the bound and the reason below.
   - **Why it holds at every size, by construction.** Each name is inspected at most once, so first inspections are at most the distinct names the walk meets. Those are the document's name, a constant of the environment (the preflight checks it before the walk), and the names that inspected terms name. In an environment Lean elaborated, every name a term names is one of its constants. So first inspections are at most the constant count, and the fuel, that count plus one, is not spent while a name is left, at any size of document or environment. The walk's pops are 1 plus its pushes: each inspected input constant pushes the distinct constants of its type and value, so the work is linear in the closure's edges, as before.
   - **What stays.** The refusal's rule: a term not inspected is refused. Its condition is now its text: a name not yet inspected is left with the fuel spent. Before, it also fired when only names already inspected were left. Every other refusal stays, in the same order of inspection. So wherever `main`'s walk does not run out, the result is the same, refusal and named constant included (the unit: 9,068 pops, 422 inspections, `none` in both). Only where `main`'s walk ran out can the result differ: there the walk now finishes, and refuses for whatever its inspections find, or passes. The records and their order do not change.
   - **Why it is not a limit raised.** No timeout, heartbeat, depth or recursion limit, budget, input count or comparison changes, and the fuel's value is the same. The fuel is not a resource limit. It is the walk's own guard that it ends having inspected every term, and it is sized by the most first inspections a walk can make. Charged per pop, it counted what the walk pushes (171,470 on guava) against a count of names (117,693), and refused an honest document with no unsafe term. Charged per first inspection, it bounds the walk by what the walk must visit, each name once. Only a walk that meets more names than the environment holds constants can exceed it, which needs terms naming constants the environment does not hold, and such a walk is refused. So the guard still refuses every walk that would leave a term uninspected, and nothing the refusal kept out passes.
   - **Not chosen.**
     - A larger fuel (a multiple of the constants, or a size): a limit raised for a size, and a case.
     - A fuel of the closure's edges (the pushes, counted in a pass before the walk): it also holds at every size, but needs a second walk over every input term to count what the first counts already.
     - Marking names when pushed (a stack without repeats): it also bounds the pops, but changes the order of first inspections. A document with two refusable names could then be refused naming the other one, so a refusal's record would change.
     - Removing the fuel (the walk ends because the graph is finite): it drops the guard the decision keeps, for no gain.
     - Skipping the preflight above a size: it narrows the audit.
2. **(b) Within the person's approval of item 4; nothing is asked again.** The person approved a change of this script whose purpose is that whole-library documents and the generated units pass the words audit. The entry's text: "So whole-library documents and the generated units of five programs, or of 25, fail at the listing". The approval holds the audit's records, its refusals and its rule that no compiled code of a package runs as they are, and raises no limit or option. The repair keeps each of these: the preflight's refusals keep their rules, texts and order, and the fuel's value is unchanged. It changes the preflight's result only where `main`'s walk ran out of fuel (guava), and there it inspects the terms `main`'s walk left. Item 3's routing is inside the walk's own code and changes no record or refusal. It is the same script in C2-T1zi's paths, so no other task or path is touched.
3. **(c) Every other walk and budget of the script, read** (the note, section 4: `scripts/check_statements.lean` at `4b4c7d1ba`, by `grep -n` for fuel, budget, `while`, `partial def`, `fold`, `toIO` and heartbeats).
   - **Routed: Lean's heartbeat count between units** (C2-T1zi, the same session). The term walk (`closeWordsTerm`) makes its locals without the instance check: `Meta.withLocalDeclNoLocalInstanceUpdate` for `λ` and `∀`, and a `let` local added to the local context the same way (`LocalContext.mkLetDecl`, as `withLetDeclImp` does before `withNewFVar`). Then nothing between units reads the count, as `main`'s `closeInputTerm`, a pure function, read none. Every operation that reads it (`inferType`, `isDefEq`, the closure, `addDecl`, `compileDecl`) runs inside a unit, counted from the unit's own start, at Lean's default maximum. The audit makes no instance search, so a local that is not registered as an instance changes nothing it computes. The note names each operation of the walk outside a unit, and why none reads the count.
     - **Why.** A count begun at the document's start would charge the whole document's work against a maximum Lean applies per declaration: the stop's class at the next size. Today it is not reached (every binder of the writer's output is a `List _`), so the repair holds by construction rather than by the writer's binder types.
     - **Not loosened.** The maximum is Lean's default and does not change. Each unit is one declaration, counted as Lean counts one declaration. On `main` the whole document was one declaration, in one count.
   - **The rest count what they bound; no change:**
     - `inputNativeReduction?`, `listingDeclarations`, `inputDeclarationChecks`, `inertInputPreflight`, `checkProgramImports`: one pass each over the constants, the declarations, the modules and their extensions, with no budget.
     - `typeForm`: one type per record.
     - `spendWordsNodes`: it counts a unit's nodes, repeats included, against U = 192 and the piece bound 48, both measured the same way. A unit holds its own piece only: pieces of at most 48 nodes, at most three children a node, and references closed over the binders in scope (at most 6 `let`s on both documents, from the writer's bounded lists). So the count does not grow with the document.
     - `closeWordsTerm` (and `closeInputTerm` on `main`): no budget. It closes every occurrence of an input definition, and the writer names each definition from one place (each method by its index from one part, each constant node from its constant's list, each constant and part from one parent list). So it closes each definition once: 15,621 of 15,622 on guava, the root none.
     - Lean's recursion depth: a depth at each step, not a sum; inside a unit it follows the unit's size.
     - The records' `Meta.isProp`, `verifyTagged` and `collectAxioms`: one declaration each, each in its own `toIO`; `collectAxioms` caches every constant by name.
     - `Sem.expectedWords` and `Sem.method` (trusted): decision "C2-T1zj", item 1; the word search's queue holds fewer entries than `wordsClosureFuel` for every document.
   - The same fuel form occurs nowhere else under `scripts/*.lean` or `lean/AchatesProof/TvCheck/`.
4. **(d) What C2-T1zi's next session does** (builder, on its branch, merging `main` first). Its entry is amended in place.
   - **First, the two repairs,** items 1 and 3, with their comments and the note's paragraph on each.
   - **Then guava**, on the model and manifest it built (its note, "For resumption"): the listing exits 0 with 384 entries, every pair of words equal, none missing. `main`'s refusal on the same model is already recorded (its note, "Stop in the existing preflight"); it is the record of why the fuel changed and is not run again.
   - **Then the rest of its acceptance, once, on the branch's final head:** the note's probes (256, 257, 520, 2080, `256 12` and the unit), `make proofs`, the fixture selection's records by `main`'s script and by the branch's (byte-equal), the impact sets, the reviewer's case, `make gate` and the review. The earlier runs of 256, 257, 520 and the unit were made before these repairs and are not the acceptance.
   - **The reviewer** also reads the two repairs against items 1 and 3. The walk has the same stack and order of first inspections as `main`'s. The refusal fires only on a name not yet inspected. No operation between units reads the count. The impact sets' preflight refusals keep their records byte-equal.
     - **No case for the fuel in `review/M12-T7k`:** no document below a whole library reaches it. The unit's walk pops 9,068 against its 100,326, and guava needs 171,471 against 117,693. The rule holds by construction, and guava's listing is its case in the acceptance.
     - Decision "C2-T1zh", item 1's case (a five-program shape that fails on `main` by depth) stays as it was.
   - **It stops only** for a change of a rule, a refusal, a record, a limit or another path. A further walk found counting what it does not bound is repaired the same way, within its paths, and recorded in its note, with no stop.
5. **(e) The order, otherwise unchanged** ("Order", item 5a, amended). `ops/finish C2-T1zk`; C2-T1zi resumes at once on its branch. C2-T1n merges `main` once C2-T1zi is on it, before its generated row's run. C2-T1l runs after C2-T1n, C2-T1x, C2-T1zg and C2-T1zi, as before.
6. **What else changes.**
   - `plan/C2-tasks.md`: C2-T1zi's entry (its amendment line, items 1 to 3, its acceptance and its dependencies), the new entry C2-T1zk, the summary's rows and "Order", item 5a.
   - `STATUS.md`: the task list.
   - **Nothing waits for the person.** No rule of the promise package, of `lean/AchatesProof/TvCheck/**`, of `lean/AchatesExec/**`, of `frontend/**` or of the build's configuration changes. No bound, limit, option or comparison changes. The script changes only in C2-T1zi, under the approval it has.

## C2-T1zl — the memory of C2-T1l's run and its line 3's units at once, by the person's choice. The run's container gets 56 GiB of the host's 62, on cores 0 to 17 as before. Line 3 runs `min(18, ⌊52 / P⌋)` units at once: 52 is the container less a 4 GiB margin for what is not a unit's. `P` reads C2-T1n's sampled cgroup peak, not its Lean RSS: the cgroup's count needs no list of processes, so it loses none, it holds every process of a unit, and it is the larger. Today `P` is 9 GiB, so 5 units run at once, and line 3 takes about 320 to 330 hours, 13.5 to 14 days, by arithmetic on C2-T1n's worker times. Nothing is loosened, all 6,000 units run, and nothing waits for the person (2026-11-26, architect)

**The facts.** Read on `4345a0cf6` (`main`'s head). C2-T1n was read at `06d18f4a9` (branch `C2-T1n`, not merged): its note by `git show`, the section "Clean generated replay on the merged branch" and, by `grep -n`, the later sections' memory lines and the earlier records of a sampler losing a process. Reads and arithmetic only: no build, gate or timed run.
- **C2-T1l's entry** (`plan/C2-tasks.md`). The run: `--memory=44g --cpus=18 --cpuset-cpus=0-17`, C2-T1d's. Line 3 runs `min(18, ⌊40 / P⌋)` units at once, `P` the largest peak RSS of C2-T1n's 30 units in GiB, rounded up; 40 is C2-T1d's 44 less a 4 GB margin. Its "How long" is decision "C2-T1zf", item 2's arithmetic on the records (about 950 to 1,200 CPU hours, 5 to 8 days at 6 to 8 units at once), which that item says C2-T1n's measurement replaces.
- **The person's choice** (to the operator, 2026-11-26 about 10:52 -0800, among the operator's options on how to run line 3: 6,000 units, each about 16 minutes at 7 to 9 GB): "All memory here (Recommended)", that is, the run gets about 56 GB of the host's 62, so more units run at once.
- **The host** (wy-home-dual): 62 GB, cores 0 to 19. Its `MemTotal` reads 65,520,488 kB, 62.5 GiB (`/proc/meminfo` in this container, which shows the host's). The operator starts C2-T1l's run only when no other container runs, and holds the other lanes' builds until it ends.
- **C2-T1n's clean replay** (its note, that section; on `0b38ecf0e`, 10:44 UTC, with `main` merged through `4345a0cf6`). The stock generated `tv` row (`scripts/generated-tv-sem.sh tv`), one worker, alone in its container, on the 30 units of `gen-step.sh --count 50 --chunk 5 --seed 20261116`: 30 of 30 pass, 8,989 theorems validated, zero OOM kills. Samples every five seconds:
  - Lean RSS (the separate sampler: the unit's Lean processes, summed): 6,246,320 to 6,444,420 KiB a unit, 6.15 GiB at most, flat across the units.
  - Cgroup (the container's own count): 5,143,175,168 bytes at the first unit, then about 140 MB more a unit, to 9,215,770,624 bytes (8.58 GiB) at the last. At the first unit it reads 1.34 GiB below that unit's Lean reading.
  - Worker wall: ecj 912 to 946 s (mean 927), javac 917 to 954 s (mean 933), kotlinc 1,031 to 1,074 s over nine units (mean 1,046). Kotlin `c0006` took 426 s: its build reused an object from an isolated replay of the same source. CPU is 1.008 of wall over the 30, so a unit uses about one core.
  - At `P` = 9 GiB the note gives 4 workers (`⌊40 / 9⌋`) and about 395 hours for 6,000 units.
- **Samplers that read a list of processes lose some** (the note). "The stock RSS poller occasionally loses a process as it exits." In three earlier records a process-list sampler missed a whole Lean process: a unit of 25 programs killed for memory with Lean at 18,314,060 KiB ("The runner's RSS sampler missed the Lean process"); 252,920 KiB reported for a package at 5,695,564 KiB; 251,028 KiB for Kotlin `c0000`. In the first two a second sampler counted it; of the third no Lean reading exists.
- **After the replay** C2-T1n changed `TvEmitter.java` and `lean/AchatesProof/Tv/**` (`c541070da`, 12:01 UTC: marker helpers' read scopes, callee summaries). It ran nine Kotlin units again on the changed head, beside other work: Lean RSS at most 6,457,084 KiB (6.16 GiB, 0.2% above the replay's largest). Their cgroup readings count the other work, and their times (1,700 to 1,818 s wall) are not those of a unit alone.
- **The row** (`scripts/generated-tv-sem.sh`, `run_workers`): `JOBS` workers by `xargs -0 -n 1 -P "$JOBS"`. Each unit is a fresh process tree (the Lake build, the independent check, the statement listing, the two audits), so nothing a unit runs outlives it. No process has a memory option or limit (decision "C2-T1zf", item 1). Each unit's package keeps its build outputs.
- **The rules it meets.** "Nothing is loosened" (PLAN §11.6): no timeout, heartbeat, budget, comparison or count changes, and all 6,000 units run. The person's standing rule that a long run gets the cores and the memory. Soundness over coverage: no unit may be killed for memory. The person on cost (2026-11-10): no cost measured unless it decides quality or coverage. The brief: a script, the promise or trusted code changed goes to the person.

**Decided.**
1. **(a) The run's container: 56 GiB, cores 0 to 17.** `ACHATES_DOCKER_ARGS='--memory=56g --cpus=18 --cpuset-cpus=0-17'` (Docker's `g` is GiB). The memory is the person's choice. The cores are unchanged: cores 0 to 17, as at C2-T1d.
   - **The host keeps 6.5 GiB** (its 62.5 GiB less 56). That holds the host's kernel, Docker and the operator's session; nothing else runs during the run, because the operator holds the other lanes.
   - **The container keeps 4 GiB from the units**, as at C2-T1d (44 less 4). It holds what the container runs besides the units: the run's shell (`ops/sh`), the row's driver (`bash`, `xargs`), the kernel's own charges for the container, and the toolchain's mapped files, which are charged once to the container that first reads them. At the first unit those files are at most the 1.34 GiB by which the Lean reading exceeded the cgroup's.
   - **Lines 1 and 2 are unchanged** in this container: their commands, `JOBS=6`, budgets and comparisons. The tier's budget is CPU over cores, and the cores do not change.
2. **(b) Line 3's units at once: `min(18, ⌊52 / P⌋)`**, 52 being the container's 56 less its 4. With `P` = 9 (item 3): 5 units at once, `JOBS=5`. The operator writes the number in the payload and the record, as before.
3. **(c) `P` reads the cgroup peak.** It is the largest sampled cgroup reading of C2-T1n's 30 units run alone (one worker, nothing else in its container), in GiB, rounded up: 9,215,770,624 bytes, 8.58 GiB, so `P` = 9.
   - **Why the cgroup.**
     - It loses no process. The kernel charges every page a process of the container uses to the container, and the reading is one count, with no list of processes. Each Lean reading sums a list read one process at a time. A process that exits between the list and its read is lost, and the reading is then low; the note records losses of whole Lean processes.
     - It holds every process of a unit: the Lake build's Lean processes, and also the check, the listing, the audits and their shells. The Lean reading holds the Lean processes only.
     - It is the larger: 8.58 GiB against 6.15 GiB, so `P` = 9 against 7. `P` = 9 bounds both readings.
   - **What it counts besides a unit, a margin, not a loss of units.** Each unit is a fresh process tree, and the Lean reading stays flat while the cgroup's grows by about 140 MB a unit. So the growth is what the kernel keeps for the files the run has written and read, which it takes back before it kills a process. The reading also holds the run's own processes. Line 3 counts these once for each worker.
   - **So no unit is killed for memory at 5 at once.** By `P`, 5 × 9 = 45 GiB lies within the 52. By the Lean readings, five units at their peaks together hold 30.8 GiB, and 25 GiB of the container are left for everything else.
   - **The record `P` reads.** C2-T1n changed the emitter and the library after the replay (`c541070da`). Its nine Kotlin units on the changed head read Lean at most 6.16 GiB, within 0.2% of the replay's. `P` = 9 leaves 2.85 GiB above the largest Lean reading, where a unit of the replay shows at most 2.46 GiB (rounded up) of cgroup above its own Lean reading. So 9 stands on C2-T1n's merged head, with one exception. Its merged record may read a unit of the row above that: a Lean reading above 6.54 GiB (9 less 2.46), or a run of the 30 units alone with a cgroup peak above 9 GiB. Then `P` is that run's cgroup peak, or the Lean reading plus 2.46 GiB, in GiB rounded up, whichever is larger, and line 3's number follows by item 2. C2-T1n's acceptance records the row's units' peaks (decision "C2-T1zf", item 1).
   - **Not chosen.**
     - The Lean RSS (`P` = 7, 7 at once, about 231 hours): it holds the Lean processes only, and a list sampler that loses a process reads low. At 7 at once (49 GiB of the 52), a low reading has 3 GiB left.
     - A memory option or a cgroup a unit: decision "C2-T1zf", item 1 sets none, and the row's script would change (the person's).
     - A smaller margin, for a sixth unit (`⌊54 / 9⌋`): the margin holds what is not a unit's, and the host keeps its 6.5 GiB.
4. **(d) How long, by arithmetic on C2-T1n's worker times; no new measurement.** The 6,000 units are 2,000 at each compiler. At the means alone (ecj 927 s, javac 933 s, kotlinc 1,046 s, Kotlin `c0006`'s reused build left out), they take 1,614 worker hours. At 5 at once that is about 323 hours. At each compiler's slowest unit (946, 954 and 1,074 s), it is about 330 hours. So line 3 takes about 320 to 330 hours, 13.5 to 14 days, on 5 of the cores 0 to 17. Line 1's hours come before it.
   - **Not measured** (the person's rule on cost): a unit's time with four beside it, and the changed head's Kotlin units alone. If the Kotlin units took alone the 1,700 to 1,818 s they took beside other work, line 3 would take about 400 hours, 17 days.
   - The line's record gives its wall. Nothing ends it, and the operator plans the host for it.
   - Decision "C2-T1zf", item 2's 950 to 1,200 CPU hours were arithmetic on the records; C2-T1n's measured 1,614 replace them, as that item said. C2-T1n's own projection (its entry: 6,000 units at `min(18, ⌊40 / P⌋)`) is its record's and stays; line 3's number is item 2's.
5. **What else changes.**
   - `plan/C2-tasks.md`: C2-T1l's entry (its amendment line, the run's memory, line 3 and "How long"), its summary row, and the new entry C2-T1zl with its summary row.
   - `STATUS.md`: the task list.
   - **Nothing waits for the person.** The memory is the person's answer. No script of `scripts/`, rule of the promise package, trusted path, bound, limit, option, timeout, heartbeat, budget, comparison or count changes. Lines 1 and 2 are unchanged, and all 6,000 units run.

## C2-T1zm — how many of the generator step's 6,000 units C2-T1l's line 3 needs, by the redundancy of what their proofs exercise (the person's question, 2026-11-26). Measured on all 6,000 units, emitted and not built: four theorems of five repeat, byte for byte but for their program's name, a shape another theorem already has; yet every unit also holds about 60 shapes that no other unit holds, and that curve never flattens. So no count of units is redundant. The one reduction the measurement supports keeps every shape: a covering set (each shape twice where it occurs twice, and the first 100 units of each compiler whole), between three and seven tenths of the row's work; it needs a builder task and narrows what the person asked to keep, so it is the person's choice. Decided here, with nothing narrowed: line 3 runs 10 units at once, not 5, because the files a Lean process maps are shared and the file cache is no unit's memory; the whole row then takes about 160 to 165 hours (2026-11-26, architect)

Corrected at C2-T1zo (decision "C2-T1zo"): item 1's shape, now every reference resolved by the key the IR uses (column R of `docs/notes/c2-t1zo/shapes.py`); item 3's numbers (option S: 497,531 theorems, 0.28 to 0.65 of the row's work); item 6's first step and sizes. The person's choice is asked again.

**The facts.** Read on `01183337a` (`Merge C2-T1zl`, `main`'s head). C2-T1n was read at `06d18f4a9` (branch `C2-T1n`, not merged), its files under `wt/C2-T1n/`, read only. The record, with every command, count and checksum: `docs/notes/c2-t1zm.md`; its programs: `docs/notes/c2-t1zm/`. Scans, emission with no Lean build, and one memory measurement; no gate and no timed run.
- **The row** (`plan/C2-tasks.md`, C2-T1l, line 3). The generated `tv` row validates every theorem of every unit: 3 compilers × 2,000 units of five programs, about 300 methods a unit, about 950 s of one core a unit. Decision "C2-T1m", item 2 chose the whole scope ("The scope is whole"; "Not chosen": a sample of the units) because the person had asked to keep the planned scope (2026-10-31). Decision "C2-T1zl" gives it 5 units at once and about 320 to 330 hours. The same programs' `sem-diff` row runs whole and is not in question.
- **The person's question** (to the operator, 2026-11-26 about 11:00 -0800): "Is it really necessary to 6000 test units and 300 methods in each? Can we have Fable review the tests to reduce redundancy and improve speed?" and "Also why can't we parallelize the testing? Memory constraint?".
- **What a red theorem is.** A method whose theorem does not build is a method not validated: the trusted base keeps the ownership checker and the emitter for it (`docs/promise/soundness.md`, section 6, the two cases). It is never a wrong accept. So the row measures how much accepted code the automation proves, and a shape it does not run is a shape whose first failure a user would meet as a method without its theorem. The generator step's differential and the `sem-diff` row still run every program.
- **C2-T1n's two failures in its 30 units**, both repaired (its note, "Nullable arguments in directional preparation" and "Join inputs across a switch and its block exit").
  - *Nullable arguments:* 64 errors in one Kotlin unit of eight programs, eight a program. They are fixed text of the generator: `nullableBang` is one shape in all 9,999 programs.
  - *The scalar join:* `gen.G0029#h0(I)J`, `gen.G0030#m0(IJI)J` and `gen.G0035#m0(ZJ)J` under ecj, then `gen.G0034#m1(IJ)I` under javac. They are drawn code. What failed turned on which local a path overwrites before a join, and on a switch whose paths return or leave a block. ecj's record of `G0034#m1` differs from javac's, and ecj's unit passed on the head where javac's failed.
- **The scan** (the note, sections 1 to 3). All 6,000 units of `scripts/gen-step.sh`'s defaults at seed 20261116 were emitted by the differential's own route with C2-T1n's emitter and no Lean build (checked byte-equal to C2-T1n's own packages on 50 programs). Per compiler (ecj; javac; kotlinc):
  - Methods with a theorem: 601,944; 601,944; 591,934. Exact shapes among them: 122,875 (20.4%); 123,149 (20.5%); 129,543 (21.9%). Shapes seen once: 119,073; 119,398; 124,408.
  - New shapes a unit over the last 200 units: 59.6; 59.8; 63.1 (never fewer than 51; 53 under kotlinc). Units with no new shape: 0 of 6,000.
  - Exact shapes after the first N units, ecj: 7,027 at 100; 32,169 at 500; 62,844 at 1,000; 93,050 at 1,500; 122,875 at 2,000. A straight line; javac and kotlinc the same (the note's table).
  - Every shape seen 100 times or more (278; 278; 247) has appeared by unit 31 (also 31 under kotlinc).
- **The memory** (the note, section 5).
  - C2-T1n's samples of its 30 units alone hold a column decision "C2-T1zl" did not read, the cgroup's anonymous memory. It is at most 4,890,570,752 bytes (4.555 GiB), flat over the 30 units, where the Lean RSS is 6.15 GiB and the cgroup's count grows to 8.58. The RSS exceeds the anonymous memory by 1.58 to 1.60 GiB in every unit. The cgroup's count exceeds it by 0.25 GiB at the first unit and 4.41 at the last.
  - Two units built at once in this lane: the two `Tv` processes' RSS sums to 8.27 GiB, of which 4.98 is anonymous and 3.29 is mapped files, 1.65 each. The cgroup counts 4.97 GiB of anonymous memory for them and 0.23 GiB of mapped files.
- **The rules it meets.** "Nothing is loosened" (PLAN §11.6): no timeout, heartbeat, budget or comparison changes, and the `sem-diff` row is untouched. The person's rule on cost (2026-11-10): no cost measured unless it decides quality or coverage. The brief: recommend the whole row unless the curve shows the redundancy; any reduction is the person's choice.

**Decided.**
1. **(a) What makes one method's validation redundant with another's: the exact shape, per compiler.** The shape of a method is: its compiler; its IR record and its manifest record; and the IR and manifest records of every method, class and constant record it reaches by name, transitively. Two methods have the same shape when these are byte-equal once the source `line` fields are dropped and each program's class token (`G` and four digits) is replaced. Nothing else is abstracted.
   - **Why this is what a proof exercises** (from the emitter and the emitted modules).
     - The theorem is `Sem.tv Ir.doc "<id>" <model> [..] [<assumptions>]`, proved by `achates_tv` after the method's preparation commands. Its inputs are the method's term in `Ir` (id, parameters, return, locals, body, outlines), its model in `Funs`, the assumptions (the manifest record's), and the terms and models of what it reaches (the activation commands list them).
     - The emitter writes all of these from the records above. The term has no line number, so dropping `line` loses nothing the proof reads.
     - Measured: in 1,795,822 theorems, two methods of the same shape never differ, but in their program's name, in the commands and theorem `Tv.lean` writes for them (the note's "E with more than one O": 0, 0 and 0).
   - **Why nothing coarser.** A shape that differs where a failure could hide must never be merged with another, and the scalar join shows where failures hide: in which local is overwritten on which path. No summary holds that.
     - Each of the four failing methods is alone in its class among the 601,944 theorems of ecj, and of javac: by the exact shape, with constants reduced to their types, and by the emitter's own `tv-kinds` line with the assumptions. So no summary this scan can compute would have named another method to stand for one of them.
     - A coarser class also merges shapes that differ: under javac, 2,692 kinds classes hold more than one exact shape (383,641 theorems).
     - It would buy little: with constants as types the shapes are 14.6% of the theorems and still grow by 42 a unit; by kinds 8.9%, by 25 a unit.
   - **The compiler stays in the shape.** The Lean terms do not name the compiler, and on 50 programs 2,589 of 3,013 records are byte-equal between ecj and javac. That is not used: the release's lines are per compiler, the brief's rule is per compiler, and the failing `G0034#m1` is one of the records that differ.
   - **What the shape does not capture:** the document around the method. Its record is selected from lists whose other records, order and parts differ in every document, and the digits of its program's name differ. A failure there is not a method's; item 3's whole units are for it.
2. **(b) The redundancy: inside every unit, and between no two.**
   - **Four theorems of five repeat.** Of 601,944 theorems under ecj, 482,871 (80.2%) lie in 3,802 shapes seen more than once; javac 482,546 in 3,751; kotlinc 467,526 (79.0%) in 5,135. These are the generator's fixed text: the same methods in every program, with a few drawn constants.
   - **No unit is redundant.** Each unit holds about 60 shapes no other unit of its compiler holds (the drawn methods: `m0` to `m3`, the helpers, the array methods). The curve of distinct shapes over units is a straight line from the first hundred units to the last, per compiler, at every level of summary measured.
   - **So a count of units cuts shapes in proportion.** The first 500 units of a compiler hold 26.2% of its shapes, the first 1,000 hold 51.1%. Nothing about the shapes says which units to drop.
   - **And a set of whole units that covers every shape is all of them.** A covering set must choose methods, not units.
3. **(c) The reduced set: one the measurement supports, and it is the person's choice** (`STATUS.md`, "Needs a human"). Three options; hours by arithmetic on C2-T1n's 1,614 worker hours for the whole row, at item 5's 10 units at once and at decision "C2-T1zl"'s 5.
   - **Option W, the whole row** (what runs if the person does not answer): all 6,000 units. About 160 to 165 hours at 10 at once (320 to 330 at 5). Nothing is narrowed. It needs only the payload's `JOBS`.
   - **Option S, the covering set, recommended.** Per compiler:
     - *The whole units:* the first 100 units of the generator step, run by the stock `tv` worker unchanged.
     - *The covering documents:* in generator order over all 2,000 units, a method with a theorem is chosen when fewer than 2 chosen or whole-unit theorems have its shape. The methods it reaches come with it, by the tool's own route for a list of entries (as the reducer's one-entry documents are made). Documents are filled program by program up to 300 methods with a theorem, the stock unit's size. Each is validated by the stock worker's steps unchanged: the build, the validation check, the statement listing and the audits.
     - *The check, on what ran:* the shape of every method is computed again from the packages that passed, by the same code as for the stock units. Every shape of the 6,000 stock units must be held by passing theorems min(2, times seen) times. A shape short of that is a red row.
     - **What it keeps:** a theorem for every distinct shape of the 6,000 units, per compiler. Both of C2-T1n's failures are found by it: each failing drawn method is a shape of its own, and the fixed text is in every whole unit.
     - **What it drops:** the further copies of the repeated shapes outside the first 100 units, about 420,000 theorems a compiler (ecj 421,564; javac 421,390; kotlinc 403,918). Each has the records of a validated theorem, byte for byte but for its program's name; what its own run would add is its own document's lists around those records.
     - **Why k = 2.** A shape that occurs twice is validated in two documents, so no repeated shape rests on one document's context. It costs 1.7 to 2.0 points of the theorems over k = 1 (ecj, with the whole units: 30.0% against 28.2%); k = 3 adds 0.3 more and no third kind of evidence.
     - **Why 100 whole units a compiler.** They are for what the shape does not capture (item 1): stock documents, every method in place. The first 100 are a fair draw (programs are drawn by seed and index), and no chooser has to be reviewed. They see, with 95% probability, any failure of that kind that hits 3 units in 100; the whole row's 2,000 see one that hits 3 in 2,000. The 514 to 543 covering documents a compiler are documents too, of the stock size and part form. The 100 cost 5% of the whole row, 81 worker hours.
     - **Its work: between 0.30 and 0.70 of the whole row's**, about 490 to 1,130 worker hours: 49 to 113 hours at 10 at once (98 to 226 at 5). With the whole units the set holds 30.6% of the 1,795,822 theorems and 68 to 70% of the IR body bytes (ecj 180,380 theorems in 514 documents and 100 units; javac 180,554 in 515; kotlinc 188,016 in 543), because the drawn methods are the long ones, and a theorem's time is not measured. C2-T1zn's first step measures it.
     - **It needs** a script of `scripts/` and an option of the CLI: a builder task, C2-T1zn (item 6), `[untrusted]`, reviewed with one question: can it hide a real failure or record a wrong result? It starts on the person's answer. Its build can begin at once on `main`; its acceptance validates documents, so it needs C2-T1n on `main`. C2-T1l's run then waits for it; if it stops, line 3 runs whole.
   - **Option N, the first N units of each compiler: not recommended.** The curve does not show them redundant: N = 500 holds 26.2% of the shapes in a quarter of the hours. It is decision "C2-T1m"'s rejected sample. It would also need the row's script to take a count.
   - **Not chosen.** A class coarser than the exact shape (item 1). One compiler's theorems standing for another's (item 1). Fewer programs from the generator, or a smaller chunk: both change the `sem-diff` row and the generator step, which the brief keeps; and the chunk is the person's answer of 2026-11-23.
4. **(d) What the release record says of a reduced row**, so that no reader takes it for the whole. Under option W nothing changes. Under option S:
   - **The row's name** is `generated programs: tv, covering set (every shape twice, the first 100 units of each compiler whole)`, in `docs/runs/C2.md`, in the release notes' evidence table and in C2-T6's bounds. It is never written as "the generator step's programs" alone.
   - **Its summary gives four counts per compiler:** the methods with a theorem in the 6,000 stock units; their distinct shapes; the theorems built and validated, with the documents and whole units they lie in; and the theorems not built.
   - **The theorems not built are named as such:** "not built: each has the records of a validated theorem, byte for byte but for its program's name". They are in no count of validated theorems, in `verified/trusted.toml` or anywhere else.
   - **One sentence says what was not exercised:** "outside the first 100 units of each compiler, a repeated shape was validated in two documents, not in each document that holds it".
   - The `sem-diff` row's line is unchanged: every program.
5. **(e) Units at once: `min(18, ⌊(52 − F) / A⌋)`, today 10.** Decided here; nothing is narrowed by it. `A` is the largest sampled anonymous memory of the cgroup over C2-T1n's 30 units run alone, in GiB, rounded up: 4.555, so 5. `F` is what a unit's Lean processes map, counted once: the largest excess of the Lean RSS over that anonymous memory, in GiB, rounded up: 1.60, so 2. 52 is decision "C2-T1zl"'s: the container's 56 GiB less 4.
   - **Why `A` and not `P`.** Decision "C2-T1zl" read the cgroup's whole count (8.58 GiB, `P` = 9) because a cgroup count loses no process. The anonymous memory is a count of the same cgroup, so it loses none either. The rest of `P` is not a unit's:
     - *The file cache.* The whole count exceeds the anonymous memory by 0.25 GiB at the first unit and 4.41 at the thirtieth, while the anonymous memory stays at 4.5. Decision "C2-T1zl" named it a margin and counted it once per worker; the kernel takes it back before it kills a process.
     - *The mapped files.* Each Lean process maps 1.6 GiB of `.olean` files, the toolchain's and the library's. Its RSS counts them; they are the same pages in every process. Measured with two units at once: 3.29 GiB of mapped files in the two RSS readings, 0.23 GiB in the cgroup's count.
   - **No unit is killed for memory at 10.** If all ten are at their top at once: 45.6 GiB of anonymous memory and 1.65 of mapped files, 47.2 of the container's 56. By the rounded numbers, 10 × 5 + 2 = 52.
     - A unit's top is its last Lean process, seen in one five-second sample. In 29 of the 30 units it reads within 0.03 GiB of 4.54, so it is a level the process holds, not a slope the sampler cuts. `A`'s rounding leaves 0.45 GiB a unit above it.
     - The operator's record of line 3 reads the container's `oom_kill` count at the end (the cgroup's `memory.events`). A killed unit has a failed result and no memo; the row's command runs it again, at 5 at once. A kill is never a result.
   - **The record `A` and `F` read:** as decision "C2-T1zl", item 3 has it for `P`. If C2-T1n's merged record of the row's units alone reads a larger anonymous memory or a larger excess, `A` and `F` are that record's, rounded up, and the number follows.
   - **How long:** the 1,614 worker hours at 10 at once are about 161 hours; at each compiler's slowest unit, 165. So the whole row takes about 160 to 165 hours, under 7 days. *Not measured:* a unit's time beside nine others on cores 0 to 17 (the person's rule on cost); the line's record gives its wall.
   - **A smaller unit: not taken.** Its top is its last process, over the whole document, and five programs is the person's answer of 2026-11-23 (decision "C2-T1zf", item 2: a real document's size, and the part form). Nothing measured here asks for another.
   - **Lines 1 and 2 are unchanged:** `JOBS=6`, their budgets and comparisons.
6. **C2-T1zn, only on the person's choice of option S** (`[untrusted]`, builder, then the reviewer; `plan/C2-tasks.md`). Its entry holds the rules: the shape's definition (item 1), k and the whole units (item 3), the stock worker's steps, and the check on what ran are not the builder's to change. Size first:
   - *What its work grows with, and each bound.* A covering document's methods with a theorem: at most 300 (the stock units hold 294 to 316; C2-T1n's bound is 512; a real document's most is 384); above it, the next document. A program's chosen methods with what they reach: at most its about 65 methods, so a program is never split. A method's statements, locals and blocks: the generator's, unchanged, since the methods are the same. The documents: 514 to 543 a compiler (1,572 in all) and the 300 whole units. The shapes: 1.8 million records hashed once, minutes.
   - *Its first step* is a run on the current code, before the rest is designed: the covering document with the most IR body bytes among the first 200 units of one compiler, and one stock unit, each alone in a 16 GB lane on C2-T1n's library, with their wall, the cgroup's anonymous memory and the Lean RSS. That gives the set's hours and its `A` and `F`; the covering row's units at once follow by item 5's formula. If the set would cost more than 0.75 of the whole row (above item 3's range), or the document does not end within the lane's 16 GB, the task stops with the numbers.
   - *Within those bounds* the builder changes what lies in its paths without a stop. A covering package whose method has another shape than in its stock unit gets what its records need, inside the cap; if that cannot be done, the task stops.
7. **What else changes.**
   - `plan/C2-tasks.md`: C2-T1l's entry (its amendment line, line 3's units at once and "How long"), its summary row, the entries C2-T1zm and C2-T1zn with their rows, "Order", and "Needs the person".
   - `STATUS.md`: the task list, and "Needs a human" (the choice among W, S and N, with this recommendation).
   - **No script of `scripts/`, rule of the promise package, trusted path, bound, limit, timeout, heartbeat, budget or comparison changes here.** Until the person answers, line 3 is the whole row.

## C2-T1zo — C2-T1zn's stop at the size-first shape verification: the covering set's shape resolved as the IR resolves each reference, and its numbers measured again. Column E of decision "C2-T1zm" found a constant by its bare name and took the document's first record of that name. That is usually another program's, so a covering document could not reproduce the shape. It also merged kotlinc methods whose own constants differ. The corrected shape resolves every reference by the key the IR, the emitter and the semantics use: a method by its id, a constant by its `FieldKey`, a class by its name, with the class closure of IR 2.6. Every covering document of the whole set then reproduces its stock shapes (1,389 documents), and so does each of the 51 of the first 200 units of each compiler, the step C2-T1zn stopped at. Option S becomes 497,531 theorems, 0.28 to 0.65 of the row's work. That is outside the 0.30 to 0.70 the person was shown, and the shape's definition is part of the rule, so the choice goes back to the person, with option S still recommended (2026-11-27, architect)

**The facts.** Read on `90f65083a` (`Merge C2-T1zm`, `main`'s head). C2-T1zn was read at `b07003137` (branch `C2-T1zn`, not merged): its note, "Size first stopped at shape verification", and its `STATUS.md` line. Its raw files were read under `wt/C2-T1zn/`, read only. The record, with every command, size and checksum, is `docs/notes/c2-t1zo.md`; the programs are in `docs/notes/c2-t1zo/`.
- **The stop** (C2-T1zn, 2026-11-26).
  - On the first 200 ecj units, the largest of 27 proposed covering documents emitted 299 theorems, and 36 of them changed shape.
  - The cause: column E (`docs/notes/c2-t1zm/shapes.py`) keys constants by their bare `name` with `setdefault`, and finds a record's references as any string equal to a key. So a method that reads its own class's `GRID` is given the document's first `GRID`, another program's.
  - The task stopped, as its entry says, because a covering package cannot give its methods two different first records.
- **The person's choice:** "Covering set (Recommended)" (the person to the operator, 2026-11-26 about 13:45 -0800). That choice stands unless the corrected numbers move option S outside what the person was shown: 0.30 to 0.70 of the row's work, stopping above 0.75 (the brief of this task).
- **The scan.** Decision "C2-T1zm"'s caches are gone, so all 6,000 units were emitted again (the note, section 1).
  - The route and the code are decision "C2-T1zm"'s: C2-T1n's install at `06d18f4a9`, with `ShapeScan.java` unchanged.
  - The first 200 ecj units are byte-equal to C2-T1zn's.
  - C2-T1zm's column E, kept unchanged beside the new one, gives C2-T1zm's counts exactly: shapes 122,875, 123,149 and 129,543; option S 548,950 theorems in 1,572 documents.
- **The rules it meets.** "Nothing is loosened" (PLAN §11.6): no timeout, heartbeat, budget or comparison changes. k, the 100 whole units and the cap are decision "C2-T1zm"'s. The person's rule on cost (2026-11-10): no cost is measured; the hours below are decision "C2-T1zm"'s arithmetic on the shares.

**Decided.**
1. **(a) The shape, corrected: every reference a record makes, resolved as the IR, the emitter and the semantics resolve it** (column R of `docs/notes/c2-t1zo/shapes.py`, the measured form; the note, section 3).
   - **The shape of a method `m` with a theorem in document `D`** is SHA-256 over three parts:
     - the compiler;
     - `m`'s IR record and manifest record;
     - for every node of the closure of `m`'s references below, its kind and key with the record it resolves to in `D`, or the word `absent`. Nodes are ordered by that text.

     `line` members are dropped. `m`'s program token (`G` and four digits) is replaced by `G`. Nothing else is changed.
   - **The references, and how each is resolved.** Each is checked against `frontend/ir` (`Ir.java`, `IrWriter.java`, `docs/ir-spec.md` 2.6 and 2.7), against the emitter (C2-T1n's `TvEmitter`: `Kinds`, `ActivationSchedule`, `ClassSchedule`) and against the semantics (`Sem/State.lean`, `Sem/Words.lean`, `Sem/Tv.lean`).
     - *A method*, by its exact id in `D`'s methods, with its manifest record. It is named by a `call` node's `target` and by the manifest's `callees` and `externals`. Readers: `Kinds.call` and the activation walk, and Lean's `findMethod`. Its own references join the closure.
     - *A constant*, by its `FieldKey` (class, name and type, all three) in `D`'s constants. It is named by a `static` node. Readers: `Kinds.place`'s `reads` and `prepareConstant`, Lean's `constantsAgree` over `reads doc id`, and 2.7. Its holder's class record is not reached through it, since no reader reads one there.
     - *A class*, by its exact dotted name in `D`'s classes. It is named by the `class` of a `field`, `new`, `test` or `throw` node, and by every class inside a type descriptor: params, `ret`, locals, `const`, `newarray`, `multianewarray`, a static key's type, a field record's type and a constant node's type. Each reached method's own class (`methodClass`) is reached too. Readers: `Kinds.ty` and `thrown`, `ClassSchedule.chain` and `exceptions`, Lean's `findClass`, `classChain` and `methodClass` (read by `Sem/Tv.lean`), and 2.6 rules 1 and 3. From a class record, its `super`, `permitted` and field types are reached (2.6 rules 2, 3 and 5; `classChain`; `typingEdges`).
     - *The subclasses of a class that has a record*: the records of `D` whose `super` names it. 2.6 rule 4 puts them in the class set, and "What a reader takes from rule 4" reads a missing one as a fact, the leaf rule.
     - *Internal references* stay in the record's bytes: locals and parameters by name, loop, block, `break` and `continue` labels, outline ids, constant node ids, and a field's name inside its class record.
   - **Every lookup of `shapes.py` and `ShapeScan.java`, checked this way** (the note's table, L1 to L9 and S1 to S5).
     - *Wrong:*
       - L3: constants by bare name, first record kept.
       - L4: references as any string equal to a key. Through L3 that resolves a static read to another program's constant. It would take a field's or local's name equal to a key for a reference. It misses classes named only inside a descriptor, a class's subclasses and a method's own class. It reaches a constant's holder, which is harmless.
       - L8: the token replacement is sound only if every reached record is the method's own program's, and L3 and L4 broke that.
     - *Right, but in one map shared with classes and constants* (now kept apart): L1 (methods by id) and L2 (classes by name).
     - *Right:* L5 (manifest by id), L6 and L7 (`Tv.lean` lines by method id and marker, columns O and T, not the shape) and L9 (`line` dropped).
     - *`ShapeScan.java` (S1 to S5) resolves no record.* Its lookups are the product route's own: its run directory, a fresh memo store, the generator's entries, `DiffUnits.generated` by name and exact parameter types, and the route's constructor. Its packages are byte-equal to C2-T1zn's, and E gives C2-T1zm's counts.
     - *Programs that select with the shape had the same bare-string reach:* `docs/notes/c2-t1zm/cover.py`'s callees and C2-T1zn's scratch `SizeFirst.java`. The method reach there agrees with the resolved one, since method ids occur only as call targets.
   - **Why this is what a proof reads, and nothing of another program.**
     - Every reference is resolved by the key its readers use, so it reaches the record the proof reads.
     - Programs never reference each other: `GoldenIr.GeneratedClassPaths` refuses a class of one program that names another (`generated-cross-program`). So every reached record is the method's own program's, or absent: a JDK class or a JDK model.
     - Measured on 1,795,822 theorems: 0 reach a record of another program.
   - **What it does not hold**, as decision "C2-T1zm" item 1 says: the document around the method, which are reads of a whole list, not of a record a reference resolves to:
     - the class schedule over every class record (`class_predicate`, `variants`, typing, decoders);
     - `classFieldTargets(doc.classes())`;
     - the writer sources and the positions in the ordered lists;
     - the superclass index;
     - `document.size`;
     - the classes of `D` under a class that has no record (`java.lang.Object`).

     They hold other programs' records by construction. The whole units and the covering documents' own builds are for them.
   - **No reference kind is skipped unread.** Every member of every node kind is read by a table of `shapes.py`. A kind or member it does not name stops the program (exit 2). It named every one in the 6,000 units.
   - **Measured** (the note, section 4).
     - R decides O, the method's own commands and theorem in `Tv.lean`: 0 exceptions in 1,795,822 theorems.
     - Against E:
       - R merges 2,516 E classes under ecj and under javac (19,958 theorems each, every one `gridSum` or `tableSum`), and 2,733 under kotlinc (29,957 theorems, with `companionValue`). These are the methods E split by another program's first `GRID`, `TABLE` or `BIAS`.
       - R splits no E class under ecj or javac. Under kotlinc it splits 1,376 E classes (2,900 theorems, all `companionValue`). There E merged methods whose own `BIAS` differs, for example `G0003`'s 14 and `G0004`'s −13, because both resolved `BIAS` to `G0000`'s −8.

       So E was not only unreproducible. It would also have taken theorems whose proofs read different constants for copies of each other, and not built them.
2. **(b) The redundancy, measured again with R on all 6,000 units** (emission, no Lean build; the note, section 4).

   | | ecj | javac | kotlinc |
   |---|---:|---:|---:|
   | Theorems | 601,944 | 601,944 | 591,934 |
   | Distinct shapes (C2-T1zm's E) | 107,539 (122,875) | 107,813 (123,149) | 107,772 (129,543) |
   | Seen once | 102,185 | 102,510 | 102,501 |
   | Repeated shapes; the theorems they hold | 5,354; 499,759 (83.0%) | 5,303; 499,434 (83.0%) | 5,271; 489,433 (82.7%) |
   | New shapes a unit over the last 200 units: mean (least, most) | 51.0 (43, 59) | 51.2 (43, 59) | 51.2 (43, 59) |
   | Units with no new shape | 0 | 0 | 0 |
   | Distinct after 100 / 500 / 1,000 / 2,000 units | 6,783 / 29,487 / 56,076 / 107,539 | 6,786 / 29,530 / 56,187 / 107,813 | 6,755 / 29,498 / 56,155 / 107,772 |
   | **Option S** (k = 2, 100 whole units): theorems built; documents; share of the theorems; of the IR body bytes | 165,898; 463; 27.6%; 64.5% | 166,072; 463; 27.6%; 66.0% | 165,561; 463; 28.0%; 64.2% |
   | Not built | 436,046 | 435,872 | 426,373 |

   - Decision "C2-T1zm" item 2 stands with these numbers.
     - Five theorems of six repeat a shape: the generator's fixed text.
     - Every unit holds about 51 shapes no other unit holds.
     - The curve is a straight line to the last unit: no count of units is redundant.
   - **Option S in all:** 497,531 of 1,795,822 theorems (27.7%) in 1,389 documents and 300 whole units, and 64.9% of the IR body bytes. 1,298,291 are not built.
   - **Its work: between 0.28 and 0.65 of the whole row's.** That is about 447 to 1,047 worker hours, 45 to 105 hours at 10 units at once (C2-T1zm's arithmetic on C2-T1n's 1,614 worker hours). A theorem's time is not measured.
   - **The choosing rule is decision "C2-T1zm"'s, as its measured form reads it.**
     - In generator order over every unit, the whole units' programs too, a program's methods are chosen when fewer than 2 theorems of their shape are chosen or lie in a whole unit. This is judged before the program's own choices count. The methods with a theorem they reach come with them and count.
     - So a method of a whole unit whose shape the whole units hold once is chosen again into a covering document. 6,124 to 6,130 theorems a compiler are chosen this way.
     - C2-T1zn's scratch `SizeFirst.java` skipped the whole units' programs, a smaller set (by R, ecj 159,505 in 441 documents). That set is not the decided rule.
     - With its own `cover.py`, `docs/notes/c2-t1zo/cover.py` gives C2-T1zm's 180,380 theorems in 514 documents on column E.
3. **(c) A covering document's check: its emitted shapes equal their stock shapes, by R.**
   - **The method** (`docs/notes/c2-t1zo/CoverEmit.java` and `check-cover.py`).
     - Each document is emitted by the tool's route for a list of entries: `GoldenIr.generated` with closure over the document's programs' class files, as `DiffUnits.generatedChunk` does for a stock unit, with no Lean build.
     - Then R of every method with a theorem in it is compared with its R in its stock unit.
   - **The step C2-T1zn stopped at:** the first 200 units of ecj, by the decided rule, give 51 documents.
     - The largest by IR body bytes is document 34: programs `gen.G0676` to `gen.G0695` (units `c0135` to `c0139`), 244 entries, 294 theorems, 1,222,040 body bytes.
     - All 294 equal their stock shapes; none is missing and none extra.
     - By E, 28 of them differ, all `gridSum` and `tableSum`.
   - **The first 200 units of each compiler:** 51 documents each. Every theorem equals its stock shape: ecj 14,692, javac 14,701, kotlinc 14,701. By E, 1,130 of ecj's differ.
   - **The whole set:** every covering document of the three compilers, 1,389 documents. Every theorem in them equals its stock shape: ecj 135,790, javac 135,964, kotlinc 135,953. None differs, none is missing, none is extra.
   - So the next session does not stop there again. Its shape is R, and the route already writes what each record needs.
4. **(d) What C2-T1zn's next session does, and what else in its entry the correction changes** (`plan/C2-tasks.md`, its entry, amended in place). It starts on the person's answer to item 5, and only if the person chooses option S.
   - **Its shape is item 1's,** with column R as the measured form, in place of column E.
     - Its command's shape code gives `shapes.py`'s partition: its self-test runs on the first 200 units of each compiler at seed 20261116 (12,706, 12,712 and 12,681 shapes) and gets the same classes.
     - Its choosing code gives `cover.py`'s documents: there, 51 documents a compiler, with the programs and entries of each.
     - The definition is not the builder's to change, as before.
   - **The rule of item 2** (every unit's programs, the whole units' too) is written into step 3 in place of "over all the compiler's units", so that no reading skips the whole units.
   - **Size first, every quantity in one list** (measured on today's seed, the generator's programs unchanged):
     - Theorems a document: at most 300, the cap. Documents hold 172 to 300. Above the cap, the next document.
     - IR body bytes a document: at most 1,543,227 (kotlinc document 431). That is 2.3 times the largest stock unit's 676,845 (kotlinc `c1979`), since the drawn methods are the long ones.
     - Programs a document: at most 24. A program's chosen methods with what they reach stay within its about 65 methods, so a program is never split.
     - Method records a document: at most 300, all with a theorem. Class records: at most 24. Constants: at most 34. The stock units hold up to 320, 30 and 15. C2-T1n's bounds: 512 theorems, 16,384 records in each list, 2,048 class-side names.
     - Documents: 463 a compiler, 1,389 in all, and 300 whole units.
     - Shapes: 1.8 million method records hashed once, minutes.
     - A method's statements, locals and blocks: the generator's, unchanged.
   - **Its first step: the largest real input, not the first 200 units' largest** (the architect's size-first rule).
     - The covering document with the most IR body bytes of the whole set, and the stock unit with the most, each alone in a 16 GB lane on C2-T1n's library. Each run gives its wall time, the cgroup's anonymous memory and the Lean RSS.
     - On today's seed these are kotlinc's document 431 and unit `c1979`. They are made by `docs/notes/c2-t1zo/run-scan.sh`, `shapes.py`, `cover.py --docs` and `CoverEmit.java`, about 90 minutes of emission, most of it kotlinc compiling 9,999 sources.
     - First, the check of item 3 on that document.
     - The rest of the step is as before: the set's hours and its `A` and `F`; a stop above 0.75 of the whole row, or if the document does not end within 16 GB.
     - Why not the first 200 units: decision "C2-T1zm" chose them to keep the step short before a whole scan existed. Now that one exists, their largest (ecj document 34, 1,222,040 bytes) lies 21% below the whole set's largest. A unit-at-once number read on it could be too high.
   - **The review's plants gain four,** for this correction:
     - two programs' constants of one name and different values in one document (the shape must not merge the methods that read them, and must not split a method by the other's);
     - a class reached only through a type descriptor, with a different record;
     - a subclass present in one document and missing in another;
     - a node kind or member that the shape's table does not name (the command must stop, never give a shape).
   - **Unchanged:** k = 2, the 100 whole units, the cap of 300, the stock worker's steps, the check on what ran (now by R), the release record of decision "C2-T1zm" item 4, every timeout, heartbeat, budget and comparison.
     - The record's sentence for the theorems not built stays true: "each has the records of a validated theorem, byte for byte but for its program's name". Under R these records are the resolved ones.
5. **(e) Option S does not lie within what the person was shown, so the choice goes back to the person** (`STATUS.md`, "Needs a human").
   - **Why it goes back:**
     - The person was shown 548,950 theorems and 0.30 to 0.70 of the row's work. Corrected, option S is 497,531 theorems and 0.28 to 0.65: lower, outside that range.
     - The shape's definition, which decision "C2-T1zm" made part of the rule (C2-T1zn's entry: "not the builder's to change"), is corrected. Its effect cuts both ways: 51,419 fewer theorems built, since E's extra shapes were another program's first records; and kotlinc's `companionValue` methods with different constants are no longer taken for copies.
   - **Recommendation: option S with the corrected shape.**
     - It keeps a theorem for every distinct shape (two where a shape occurs twice), now each a shape of what its proof reads.
     - Every covering document of the whole set reproduces its stock shapes (item 3).
     - It costs 0.28 to 0.65 of the row's work.
   - **Option W, the whole row**, runs if the person does not answer, as before: about 160 to 165 hours at 10 at once.
   - **Option N** stays not recommended: the curve still does not flatten.
   - **Until the answer:** C2-T1zn waits. C2-T1l's line 3 is whole.
6. **What else changes.**
   - `plan/C2-tasks.md`:
     - C2-T1zn's entry (items 1, 2 and 4) and its row;
     - C2-T1l's entry where it reads C2-T1zn: its amendment line and line 3's last sentence;
     - "Order", item 5b;
     - "Needs the person", item 5.
   - `STATUS.md`:
     - C2-T1zm's entry: the person's answer, recorded as C2-T1zn's branch records it, byte for byte, and its option S marked corrected;
     - a new entry for this choice.
   - Decision "C2-T1zm": a line after its heading, pointing here for item 1's shape and item 3's numbers.
   - **No script of `scripts/`, rule of the promise package, trusted path, bound, limit, timeout, heartbeat, budget or comparison changes here.**

## C2-T1zp — C2-T1zn's stop on review round 1's F1 and F5. F1: a method's local and parameter names enter what its proof reads (the IR term the semantics runs, the model's binders, the proof walk's lookups by name), so they stay in the shape; what was wrong is column R's replacement of the program token, which is not invertible (`vG0000` and `vG` both become `vG`). The shape, R1, replaces the token invertibly (`%` → `%25`, then the method's own token → `%G`) in every name, and keeps literal payloads byte for byte. On all 6,000 units its partition is R's exactly, and it decides every method's emitted proof inputs, the `nullableLet` methods included. F5: the decided rule counts k in theorems and packs nearby programs into one document, so a shape's two validations can share one document. k is now counted in package identities, and a program that would bring a shape still short of two identities into a document holding it starts the next document. Every shape seen twice then lies in two documents, at 497,534 theorems in 1,402 documents. Option S stays at 0.28 to 0.65 of the row's work, so the person's choice stands and C2-T1zn resumes (2026-11-28, architect)

**The facts.** Read on `9a30ae3e4` (`Merge C2-T1n`, `main`'s head). C2-T1zn was read at `35c987004`: its review's round 1 (`docs/reviews/C2-T1zn.md`, F1 to F7 and the builder's round 2 request), its note's "Round 1 repairs and replay" and its `STATUS.md` line. Its emitted units were read only, under `wt/C2-T1zn/`:
- the archived scan of all 6,000 units, made by `docs/notes/c2-t1zo/run-scan.sh` at `06d18f4a9`, decision "C2-T1zo"'s route;
- the 50-program row (seed 20261127);
- the size-first covering package `d0431`.

The record, with every command, size and checksum, is `docs/notes/c2-t1zp.md`; the programs are in `docs/notes/c2-t1zp/`. It holds scans of emitted files only: no emission, no Lean build, no gate.
- **The stop** (C2-T1zn, 2026-11-28).
  - *F1:* the guard the review prescribed keeps local names unreplaced. It finds same-R kotlinc `nullableLet` methods whose one local differs: `_i_a__let_G0001_nullableLet_1` against `_i_a__let_G0003_nullableLet_1`, kotlinc's lambda-marker local, named after its class.
  - *F5:* the preflight finds, for ecj and for javac, 12 repeated shapes with omitted stock ids and fewer than two planned package identities on the 50-program row.
  - The builder kept R, the names, the packing, the cap, the prefix and k, and stopped.
- **The person's choice:** "Keep covering set (Recommended)" (the person to the operator, 2026-11-26 about 23:49 -0800, decision "C2-T1zo"'s option S), with the rule that the task stops above 0.75 of the row's work and line 3 then runs whole.
- **The rules it meets.** "Nothing is loosened" (PLAN §11.6): no timeout, heartbeat, budget or comparison changes, and no check of F1 to F7 is dropped. The person's rule on cost (2026-11-10): no cost is measured. The real-size rule (2026-11-21): no input is generated here.

**Decided.**
1. **(a) F1: local and parameter names belong in the shape, with the program token replaced invertibly** (the note, sections 1 and 2; `docs/notes/c2-t1zp/shapes1.py`, column R1, is the measured form).
   - **Whether the name enters what the proof reads: it does.** In archived kotlinc `c0000`, `_i_a__let_G0001_nullableLet_1` is written twice:
     - in `Ir.lean`, as a string of the method's term;
     - in `Funs.lean`, as the model's binder `let «_i_a__let_G0001_nullableLet_1» := 0#32`.

     It is in no command of `Tv.lean` and not in the manifest, and no hash or memo key takes it alone. Its readers:
     - the semantics' store, `List (String × Val)`, by equality (`Sem/State.lean`, `setLocal` and `lookup`);
     - the proof's walk, which records each IR name with the model's binder name and finds a binding by equality of names: `AchatesProof/Tv/Walk.lean` 428, 543, 618–619, 1035, 1194, 1545, 1857;
     - prefix tests on a binder name against `#`, `jp`, `join` and `←` (`ReferenceWalk.lean`, `BoundaryRows.lean`).

     Ids are split at `#` and `(`, and class names are read by character class. So every read is an equality of two names, or a test of fixed characters that hold no `G` and no digit.
   - **So the names stay in the shape, as column R already holds them, byte for byte but for the token.** What changes is how the token is replaced. R's `G`-and-four-digits → `G` cannot be undone: in F1's plant `vG` and `vG0000` both become `vG`, and two methods that return different parameters get one shape.
   - **R1, the shape:** R's closure, references and resolution unchanged (decision "C2-T1zo", item 1), with two changes.
     - The replacement: in every string of every record and key, except a literal payload, each `%` becomes `%25`, then each occurrence of the method's own token becomes `%G`.
     - A literal payload (a `const` node's `value`, a constant record's `value`, its arrays' `elements`) stays byte for byte. A literal is a value the program computes with, and the semantics reads its characters.

     `line` members are dropped; nodes are ordered by their replaced text. Reading `%25` back as `%` and `%G` as the token undoes the replacement. So two methods have one R1 exactly when each one's records are the other's with the two tokens exchanged. That exchange keeps every string's length and every character but the token's digits, so every read above gives one answer on both.
   - **Measured on all 6,000 units:**
     - *The partition.* R1's partition is R's: 107,539, 107,813 and 107,772 shapes; 0 R classes split and 0 joined. The first 200 units hold 12,706, 12,712 and 12,681 shapes.
     - *Why R's held.* No literal payload holds a token (0), and no method has two names that R's replacement merges (0).
     - *The names that hold their own token.* 26,559 kotlinc theorems have a local or parameter name holding their own token (kotlinc's inline-lambda locals): the 9,999 `nullableLet` in 31 repeated classes, and drawn methods' own shapes.
     - *The emitted proof inputs.* R1 decides P in all 1,795,822 theorems (0 classes with two values) and on the 50-program row. P is the method's `Ir.lean` record line, its `Funs.lean` model, its own `Tv.lean` lines, and the `Ir.lean` lines and models of everything it reaches, all under R1's replacement.
     - *The builder's methods.* `gen.G0001#nullableLet([I)I` and `gen.G0003#nullableLet([I)I` (R `810b602b62206bad`) have one R1 and one P. So do `gen.G0012#nullableLet([I)I` and its two twins on the 50-program row.
     - *A real covering document.* In `d0431`, 298 of 298 theorems equal their stock rows in R, R1 and P.
   - **So the shapes, the theorems built and the share of the row's work are decision "C2-T1zo"'s.** By rule Z, the decided packing, they are 497,531 theorems in 1,389 documents and 0.28 to 0.65 of the work. Item 2's packing moves them by three theorems.
   - **The guard (F1's repair, as the builder built it, with the replacement changed).**
     - Per R1 class, across the stock census, the emitted covering packages and the passing packages, one value of each of:
       - the records under R1's replacement, names included;
       - F2's binding of each reached marker helper's exact id to its checker callable name, under the same replacement;
       - P, as `shapes1.py` defines it, with a constant's Lean name `«#constants».f_<hex>_<hex>_<hex>` decoded first (`docs/naming.md`).
     - The shape and the guard call one replacement function, so the two cannot drift.
     - A disagreement or an ambiguous occurrence stops the reduction (exit 2). P is read from modules that F4's writer check has passed.
2. **(b) F5: k counted in package identities, and a document never holds a shape that is short of its second** (the note, sections 3 and 4; rule Q of `docs/notes/c2-t1zp/cover1.py` is the measured form).
   - **Why the 12, and why one identity.** The decided rule (rule Z, decision "C2-T1zo"'s measured form) counts k in theorems and fills documents program by program in generator order. So a shape's first two chosen theorems usually lie in nearby programs, and one document holds both. Its later occurrences are then omitted with one package identity behind them.
     - The 50-program row, 2 whole units: rule Z makes 4 documents a compiler.
       - Narrow (an omitted occurrence, fewer than 2 identities): 12, 12 and 10. That is the builder's 12 and 12; kotlinc stopped at F1 first. Every one has both chosen theorems in one covering document.
       - Broad (seen twice or more, an occurrence outside the whole units, fewer than 2 identities): 21, 21 and 18, the review's counts.
     - All 6,000 units: narrow 19, 18 and 18; broad 20, 21 and 21. Of each compiler's narrow ones, one is a shape that one whole unit holds twice (`c0098`'s `companionValue`); the rest are both in one covering document.
     - Decision "C2-T1zm", item 3 gave k = 2 as "a shape that occurs twice is validated in two documents", and item 4's release sentence says so. The measured rule never required it.
   - **The rule, step 3 of C2-T1zn's entry, decided.** Package identities: each whole unit one, each covering document one.
     - In generator order over every program, the whole units' too, a program's methods are chosen when their shape lies in fewer than 2 identities. This is judged before the program's own choices count; the methods with a theorem they reach come with them.
     - Documents are filled program by program up to 300 theorems.
     - A program that would bring a shape still in fewer than 2 identities into a document already holding it starts the next document.

     So each of a shape's first two theorems adds an identity.
   - **Measured, all 6,000 units:**
     - 165,899, 166,073 and 165,562 theorems in 466, 468 and 468 documents: 497,534 of 1,795,822 (27.7%) and 64.9% of the IR body bytes. That is three theorems more than rule Z, the whole-unit pairs' covering copies.
     - Narrow, broad and below min(2, times seen): 0, 0 and 0 per compiler.
     - Smallest document 111, 81 and 81 theorems; 8 to 10 a compiler below 250.
     - The first 200 units: 53 documents a compiler (rule Z: 51).
     - The 50-program row, 2 whole units: 7 documents a compiler, 0 shortfalls.
   - **The cap of 300, the 100 whole units and k = 2 are decision "C2-T1zm"'s.** k's unit is now the document, as its reason gave it. Identities are never more than theorems, so "min(2, times seen) theorems" still holds.
   - **The check, before dispatch and on what passed** (step 5; F5's repair, widened from narrow to broad):
     - every shape seen twice or more that has an occurrence outside the whole units lies in at least 2 distinct package identities;
     - every shape is held by at least min(2, times seen) theorems;
     - occurrences, distinct stock ids built and stock ids not built are counted apart.

     Broad holds narrow, so no check is dropped. It is what makes item 4's release sentence true.
   - **Not chosen:**
     - Counting a conflict on every shape a program brings: 7,499 documents a compiler of at most 37 theorems. A drawn method's helpers come with it in every program, and their shapes are already in two identities.
     - First fit (each program into the first open document with room): 9 to 10 fewer documents. But a document stops being a run of programs in generator order, and the rule must search every open document. That cost difference decides nothing about quality or coverage.
3. **(c) What F2, F3, F4, F6 and F7 need beyond the builder's repairs, and the reviewer's deep driver.**
   - *F2:* the binding goes through R1's replacement, by item 1's one function; P covers the class F2 belongs to (a document-level input of the writer shows as two values of P in one class). Nothing else.
   - *F3:* nothing.
   - *F4:* nothing. Item 1's P is read after F4's writer check.
   - *F6 and F7:* a receipt verified under R's guard is not reused under R1's. The covering memo namespace moves to `generated-tv-cover-v3`. Nothing else.
   - *The reviewer's deep driver* (`tests/fixtures/review/C2-T1zn/run.sh --deep`, the reviewer's set; owner: the reviewer, at the start of round 2). Its scratch control stops at its first check because its prepared library is not its packages' configured dependency, and its worker double writes no dependency lock and no staged receipt. Its scratch packages must resolve to the scratch's own prepared library, or to the real prepared library as the builder's scalar replay does. Its worker double must write what the stock worker writes on a first build: the lock with its one path dependency, and the receipt in the private store. Otherwise its deep controls run the real stock worker.
4. **(d) Option S's range: 0.28 to 0.65 of the row's work, as decision "C2-T1zo" measured it** (27.7% of the theorems and 64.9% of the IR body bytes, unchanged to the third digit).
   - It is at or under 0.75, so the person's choice stands and C2-T1zn resumes on this decision. C2-T1zn's own projection from its measured largest inputs, 1,402 documents and 300 whole units, is 910 of 1,614 worker hours: 0.56.
   - **Size first:** the largest document becomes kotlinc's at 1,608,011 IR body bytes, 4.2% above the measured `d0431`'s 1,543,227, at the same cap.
     - C2-T1zn's record: `d0431` took 2.28 times the stock unit `c1979`'s body bytes with 1.9% more anonymous memory (4.854 against 4.765 GiB) and less wall time. A document's memory follows its theorems, which the cap bounds, not its bytes.
     - So `A` stays 5, the 16 GB lane holds the document, and units at once stay 10.
     - No new Lean run: none could change a decision. The acceptance builds the 50-program row's documents on the current code.
   - **Nothing goes to the person.** No script of `scripts/` beyond C2-T1zn's command changes, and no promise file or trusted path. The person's choice keeps its meaning: every shape twice, each repeated shape now in two documents as decision "C2-T1zm" said, and the first 100 units whole.
5. **(e) C2-T1zn's next session, and review round 2.**
   - **The session** (builder, on branch `C2-T1zn`, lane S1):
     1. Merge `main` once this decision is on it. Run the root Gradle warm-up before `make t0`.
     2. *The shape:* item 1's R1 in place of R's replacement, one function for the shape and the guard. The self-test's shape counts stand: 12,706, 12,712 and 12,681, with `shapes1.py` column 6's classes.
     3. *The guard:* item 1's guard: names under the replacement, literal payloads byte for byte, F2's binding, and P. The archived kotlinc census then passes its `nullableLet` methods.
     4. *The packing and the check:* item 2's rule Q as step 3, and its check as step 5, both before dispatch and on what passed. The self-test's plans become rule Q's first-200 plans: 53 documents a compiler, the programs and entries of `build/C2-T1zp/docs-200-<compiler>-Q.tsv` (checksums in the note, section 7).
     5. *The memo namespace:* `generated-tv-cover-v3`.
     6. *The replays the builder named:* its own tests; the normal review set (24 controls); its scalar real-worker replay, whose one-document control now expects rule Q's two documents (the check's refusal of a one-identity plan stays as the command's test). Then the acceptance run, `scripts/gen-step.sh --count 50` and `scripts/generated-tv-cover.sh --whole-units 2`: every unit and document ok, 0 shortfalls, its record under `docs/runs/C2.md`.
     7. `make gate` on lane T, then the request for round 2.

     Within these rules the builder changes what lies in its paths without a stop. A change to R1, rule Q, the check, the cap, the whole units, k, the stock worker's steps or any timeout, heartbeat, budget or comparison comes back to the architect. If the session stops, line 3 runs whole.
   - **Round 2, the last of the narrow review, reads:**
     - the diff `c771318cc..<its head>` (round 1 reviewed `9a30ae3e4...c771318cc`);
     - F1 to F7, each against its round 1 repair as this decision amends it;
     - this decision and its note.

     Round 1's "Other checks" stand and are not reopened.
     - *Before its sets:* the reviewer repairs its deep driver (item 3).
     - *Plants, beyond round 1's set:*
       - F1's `vG`/`vG0000` plant: two shapes;
       - a class-named local (`nullableLet`'s kind) in two programs: one shape;
       - a `%` in a name;
       - a literal payload holding the program token: not replaced;
       - an emitted text that differs inside one R1 class: the reduction stops;
       - two occurrences of a short shape in nearby programs: two documents;
       - a shape held twice by one whole unit: one covering copy;
       - a pass whose two validations share one identity: the final check refuses it.

     A finding in round 2 comes back to the architect; line 3's named fallback is the whole row.
6. **What else changes.**
   - `plan/C2-tasks.md`: C2-T1zn's entry (steps 1, 3 and 5, the guard, the sizes, the review's plants, the next session) and its row; C2-T1l's entry where it reads C2-T1zn; this task's entry and row; "Needs the person", item 5, with the answer of 2026-11-26 about 23:49 -0800.
   - `STATUS.md`: the person's answers in "Needs a human", recorded as C2-T1zn's branch records them, byte for byte; this task's line.
   - **No script of `scripts/`, rule of the promise package, trusted path, bound, limit, timeout, heartbeat, budget or comparison changes here.**
