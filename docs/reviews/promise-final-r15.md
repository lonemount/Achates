status: rejected

# Review: the final promise package (v6 `DRAFT`), M8-T5, round 15 (scoped)

**Reviewer** (`agents/reviewer.md`, promise-package review). This is a recommendation; the person decides. A finding of round 15 is the person's ("Needs the person" 26, `plan/M8-tasks.md`, step 15e).

**Scope** (step 15e, as the person chose on 2026-10-28 about 22:25 -0700, "Round 15, reviewer's words"):
- The package: `git diff 271e188d7 -- docs/promise/` on `M8-T5` `7fb2eaeae`. Only `proof-templates.md` changed: line 3 (the version line) and line 16 (section 1).
- M8-T5ac on `main` `09253624f`: `git diff 1420746ee..main -- scripts/lake.sh docs/proof-regression.md`.
- The lines of `main`'s code that step 15d lists, by `git show main:<path>`.
- Text and code unchanged since round 14 keep round 14's reading. I re-read them only where a changed sentence cites them.
- I read no round of the second opinion, no other review and no note. The precondition grep printed the M8-T7 round-15 line in `STATUS.md` (approved; its sets pass on `main`). That line names no topic of this review.

**Summary.**
- My round-14 F32, F33 and F34, and O1, are resolved for the sentences they name.
- **F35 (new, text only, the version line; owner M8-T5b).** Round 15 rewrites the round-14 sentence of the version line, and the rewrite leaves out a list that round 14 did drop. Round 14 dropped section 1's list of callers in the sentence on a file that reaches Lake only through a call of the script. The sentence named that list until round 15 took the item out. Read as "all such lists", the sentence is still false, as F34 found.
- No guarantee rests on F35. **Recommendation: rejected**, with a one-sentence repair to the version line. The person may also accept the line as it stands: it is a record of the rounds, and no check or claim of the package reads it.

## 1. Round 14's findings and observation

- **F32 (M8-T5ab's scope held `*.md` files): resolved by M8-T5ac.**
  - `scripts/lake.sh` 17 to 18 now reads "every Lake command of the files the census reads outside them (every tracked file but *.md and the data kinds) is a call of this script". `docs/proof-regression.md` 13 reads "from the files the census reads outside the record trees (…; every tracked file but `*.md` and the data kinds)". This is my round-14 repair, worded as I gave it.
  - It is true of `main`'s census:
    - The file list is `git ls-files -z -- . ':(exclude)*.md'`, then `-f` (`lake.sh` 626).
    - The header says the same: "every tracked regular file … but every *.md (prose)" (39), and "data: every other kind (…) … and every *.md, is not read" (67 to 69).
  - **By run** on an archive of `main` (`build/rvpf15/main`, `git init` and one commit):
    - `bash scripts/lake.sh --census` gives exit 0, "census ok (…; 69 files of the record trees check first)".
    - Each of three tracked plants holds the one line `lake build`. `probe.md` passes, exit 0 (a `*.md`). `probe.yml` passes, exit 0 (a data kind). `probe.sh` is refused, exit 1: `probe.sh:1: command position word:lake: lake build`.
    - So the scope the sentence names is the files the census reads.
  - The diff touches only comment and doc lines: every changed line of `lake.sh` begins with `#`. Its one added line moves the code below line 22 down by one. No text of `main` cites a line number of `lake.sh` (`git grep` over `docs/promise`, `scripts`, `tests/fixtures/review`, `frontend`, `mutation`, `Makefile`), and no set pins the old or the new wording. The id M8-T5ac appears in neither text.
- **F33 ("as its oracle"): resolved.**
  - Section 1 now says "a set may compile or run one in a step of a tier: that run is the set's, after the tier's first step".
  - On `main`, `tests/fixtures/review/M4-T4b/run.sh` 41 is the check line. Lines 75 to 77 run `M3-T4a/tools/objdocs.py … random "$nrand"`, and `objdocs.py` 54 to 59 imports `gen` (`docs/notes/ownership-m4/gen.py`) and calls `gen.gen_doc`.
  - That is a set's run of a notes program, in a gate step, after the tier's first step. The sentence now covers it.
- **F34 (section 1's enumeration of callers): resolved for section 1, with a new gap in the version line (F35).**
  - Section 1's "Of the one way" now reads "… as a call of it (`<root>/scripts/lake.sh --root <root> -C <dir> …`, `root` the checkout whose `lean/` the run reads), `frontend/emit`'s test helper builds the same line by the same rule, and the Gradle convention plugin's version line calls the script by its path". The CLI's five commands, the two `make` targets, the four harness and runner places, and "three projects'" are gone.
  - It is true of `main`:
    - `achates.verify.LakeRoute.command` (`frontend/verify/…/LakeRoute.java` 31 to 36) builds `List.of(script, "--root", root, "-C", dir)` and then the arguments, with `SCRIPT = "scripts/lake.sh"` (23).
    - `JavaModulePlugin.java` 108 to 118 runs `bash <root>/scripts/lake.sh --root <root> --version` in `lean/`. That is the script called by its path, for `:frontend:cli`, `:frontend:conformance` and `:frontend:emit` (108).
  - Round 15 handles the version line's side of F34 in two ways: a new round-15 sentence, and a rewrite of the round-14 sentence. The rewrite is F35.
- **O1 (the `*.md` files are the builders' and the operator's): resolved.** The decision records it, and nothing outside the package changed for it.

## 2. New findings

### F35. The version line's round-14 sentence, as round 15 rewrites it, leaves out the callers list round 14 dropped, or still claims every such list

**The sentence** (line 3, the round-14 sentence, changed at round 15):
> … sections 1 and 5 drop the counts, lists and enumerations of sets, files or places that no guarantee rests on (the sets that run a program of `docs/notes/`, the shell files of the code trees, the files M8-T5w gave a line) and scope what remains as the package already scopes it (…); no schema change.

Round 15 made two changes to this sentence: "every count, list and enumeration" became "the counts, lists and enumerations", and the fourth item, "the callers that reach Lake through the script", was removed. The new round-15 sentence says "section 1 drops its enumeration of the callers that reach Lake through the script and the words 'as its oracle'". The commit records the intent: "the version line's round-14 sentence names what round 14 dropped".

**What round 14 dropped.** By the sentence-split diff of the round-14 amendment (`git diff a4e63544e 271e188d7 -- docs/promise/`), line 16 (section 1) lost, among the three items the sentence names, two more things:
- From "A file that reaches Lake only through a call of the script (itself, the CLI, Gradle, `make`, the emitter's test helper) starts nothing the census reads …", the parenthetical. It is a list of callers that reach Lake through the script, and no guarantee rests on it.
- From the clause on `docs/notes/`, "`docs/notes/m8-t5h/enumerate.sh` for one", an example file.

Section 1's other list of callers, the one in "Of the one way", stayed until round 15 (F34).

**Scenario.**
- A reader rebuilds each round's drops from the version line and checks them against the two diffs.
- **Read as a list of what round 14 dropped** (the parenthetical naming them): the round-14 sentence now names three items. The callers parenthetical in the sentence on a file that reaches Lake only through the script is missing from it, though the sentence named that list as "the callers that reach Lake through the script" until round 15. The round-15 sentence's "its enumeration of the callers" is the one in "Of the one way". So no round's sentence accounts for the parenthetical's removal.
- **Read as all such lists** ("the counts … that no guarantee rests on", the way "every" read): after round 14, section 1 still held the "Of the one way" enumeration and the count "three projects'", and round 15 is what drops them. So the round-14 sentence is still false, as F34 found, now with "the" in place of "every".
- Either way, the changed sentence is wrong about the round-14 amendment.

**Cause, disclosed.** My round-14 F34 named only the "Of the one way" list. It did not note that round 14 had dropped the other list, the one the version line's fourth item was true of. F34's first repair asked only that section 1 drop its enumeration. It asked nothing of the round-14 sentence, so the item's removal was not in my words.

**What holds.** No guarantee, check or claim of the package reads the version line's account of the rounds. Section 5's list of routes ("`bin/achates` by hand, `make mutate`, `make corpus`, the Gradle tests of three projects, the demo", line 130) is the coverage of the second opinion's probe, which the check there rests on, so it is no list "that no guarantee rests on".

**Repair (text only, the version line's round-14 sentence).** Drop the article "the", so that the sentence makes no claim about every such list. Give back the fourth item, scoped to the list round 14 dropped:
> … sections 1 and 5 drop counts, lists and enumerations of sets, files or places that no guarantee rests on (the sets that run a program of `docs/notes/`, the shell files of the code trees, the files M8-T5w gave a line, the callers listed in the sentence on a file that reaches Lake only through a call of the script) and scope what remains …

The round-15 sentence stays as it is.

**Owner:** M8-T5b.

## 3. What held, and what I tried that did not break it

- **The census scope (F32), by run:** the three plants above, the unplanted census, and the line shift checked against every text that cites `lake.sh`.
- **The doc row's "the data kinds".** The row's census paragraph says "read by kind" and names the kinds it refuses starts in. The term is defined in `lake.sh` 67 to 69, which the row cites as "below" and the script. A reader of the row alone who asks whether a `.yml` file is in scope gets "not read" from the script. The probe shows the same.
- **The time correction.** Line 3 now gives round 14's answer as "about 19:30 -0700". By `git log --format='%h %ad'`, my round-13 commit `a31281d40` is at 17:30 -0700, and the first commit after it (`678501e4a`) is at 19:32 -0700. Round 15's answer, "about 22:25 -0700", comes before `0c241f712` (22:45 -0700). Both fit.
- **F33's sentence on `M4-T2b`, `M4-T16c` and `M4-T16d`.** They also run `gen.py` in their steps, by round 14's reading. Each run is a set's, in a step, so the new clause covers them too.
- **"one place" after the drop.** "Of the one way" still names its two exceptions, `frontend/emit`'s test helper and the plugin's line, and `RunCatalog.lakeRoute`'s copy. With the callers gone, the guarantee keeps its subject: every Java start builds its command line in `LakeRoute`.

## 4. Observations (not findings)

- **O1. The round-15 sentence names the enumeration, not the count.** Round 15 also dropped "for three projects' tests" from the plugin's clause. Read as part of the enumeration of callers, the sentence "section 1 drops its enumeration of the callers …" is true. No repair asked.

## Appendix: probes (under `build/rvpf15/`, not committed)

- `promise.diff`, `promise-split.diff`, `old.txt` and `new.txt`: the round-15 package change, sentence-split.
- `r14.diff`: the round-14 amendment, sentence-split (`a4e63544e` to `271e188d7`).
- `main.diff`: M8-T5ac.
- `main/`: an archive of `main` `09253624f` with `git init`. `census.txt` is the unplanted census run. The plants were added, run, unstaged and removed, one at a time.
