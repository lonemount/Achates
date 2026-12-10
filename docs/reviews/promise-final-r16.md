status: approved

# Review: the final promise package (v6 `DRAFT`), M8-T5, round 16 (scoped)

**Reviewer** (`agents/reviewer.md`, promise-package review). This is a recommendation; the person decides. A finding of round 16 would be the person's ("Needs the person" 28, `plan/M8-tasks.md`, step 16b). There is none.

**Scope** (as the person chose on 2026-10-29 about 09:35 -0700, "Round 16, one sentence"):
- The brief names steps "16d" and "16e". `grep -n '16[de]\.'` on the branch's `plan/M8-tasks.md` finds neither. The plan's round-16 steps are 16a (the second opinion) and 16b (mine). I read 16b, and 16a for the diff it names.
- The package: `git diff 9c6f603e7 -- docs/promise/` on `M8-T5` `07baa50cc`. Only `proof-templates.md` changed, and only line 3 (the version line). `APPROVED.lock` is unchanged.
- The package's rounds, as 16b asks: the round-14 amendment (`git diff a4e63544e 271e188d7 -- docs/promise/`), sentence-split.
- `main`'s code: `main` is `09253624f`, the commit round 15 read. No step lists lines of it for this round. Neither changed sentence says anything about code.
- Decision "M8-T5b", round 16: the headings of items 153 to 158 only.
- Text and code unchanged since round 15 keep round 15's reading.
- I read no round of the second opinion, no other review and no note. The precondition grep and one more grep printed the M8-T7 lines for rounds 15 and 16 in `STATUS.md` ("approved" both times). The round-16 sentence cites the round-15 verdict.
- After writing this review, I read the lines next to mine in `STATUS.md` to place my own line. They include M8-T7's round-16 summary: approved, and the amendment matches the round-14 and round-15 diffs. Nothing above depends on it.

**Summary.**
- My round-15 F35 and O1 are resolved.
- The two changed sentences are true of the package's rounds and of the record. I found nothing new.
- **Recommendation: approved.** O1 below corrects my round-15 account of the round-14 amendment. It asks nothing, and nothing is open.

## 1. Round 15's finding and observation

- **F35 (the version line's round-14 sentence): resolved.**
  - The sentence now contains my F35 repair word for word. The 337-character repair text occurs verbatim in line 3 (`grep -cF` gives 1).
  - The article "the" is gone, so the sentence no longer claims to cover every such list. That removes F35's second reading, the one under which the sentence stayed false as F34 found.
  - The fourth item is back, scoped to the list round 14 dropped: "the callers listed in the sentence on a file that reaches Lake only through a call of the script". The phrase points to one sentence of the package: line 16, section 1, "A file that reaches Lake only through a call of the script starts nothing the census reads …". `docs/promise/*.md` contains the phrase on only lines 3 and 16 of `proof-templates.md`. The round-14 diff shows that this sentence lost its parenthetical "(itself, the CLI, Gradle, `make`, the emitter's test helper)" at round 14.
  - Each round's drop of a callers list is now in that round's sentence:
    - round 14 dropped the parenthetical, and its sentence now says so;
    - round 15 dropped the "Of the one way" enumeration, which the round-15 sentence names. That sentence is unchanged; its text matches `9c6f603e7`.
  - F35's first reading, "no round's sentence accounts for the parenthetical's removal", no longer holds.
- **O1 (the round-15 sentence names the enumeration, not the count): resolved.** Recorded with no change (item 155), as I asked. The sentence is unchanged.

## 2. The changed sentences

**The round-14 sentence, as repaired.** Every item it names was dropped at round 14 (sentence-split diff `a4e63544e` to `271e188d7`, version line excluded):
- the sets that run a program of `docs/notes/`: "on `main` two sets do so …, `M3-T3c`'s `run.sh` … and `M5-T2a`'s …", and "item 113's seven sets";
- the shell files of the code trees: "(`Makefile`, `scripts/`, `ops/`, `bin/`, `demo/`, `mutation/`, a spike's script: …)";
- the files M8-T5w gave a line: "in 40 `run.sh` and 16 tools";
- the callers parenthetical in line 16.

The scoping items also match round 14's changes:
- "the ok line pinned by the census's self-test": "and the sets" became "(`scripts/lake.sh --self-test`)".
- "the worker's start and the parent's call": the `check-proof-statements.sh` line 196 text, "the same absolute path to `--run` and `--script`", and "the parent's binary, environment and build".

**The round-16 sentence.** Each part is true:
- "after round 15 of both reviews": the second opinion's round 15 is `7fb2eaeae` (06:49 UTC). Mine is `9c6f603e7` (06:59 UTC). The amendment `522ea68c6` comes at 16:43 UTC on 2026-10-29.
- "(the second opinion approved; the reviewer's F35 and O1)": the `STATUS.md` line for M8-T7 round 15 says approved. My round 15 has F35 and O1.
- "the person's choice of one sentence (2026-10-29 about 09:35 -0700, "Round 16, one sentence" …)": item 153 quotes the option as "Round 16, one sentence (Recommended)". The round-15 sentence also leaves out "(Recommended)", so the form is consistent. The first commit after my round 15 is the merge `3af3a8b56` at 09:36 -0700 (item 158's first run), which fits "about 09:35".
- "items 153 to 158": these are round 16's items in `docs/decisions.md`.
- "the round-14 sentence above as the reviewer's F35 repair words it": true, as section 1 shows. The diff has no other change, so "names F35 and claims nothing else" (item 156) also holds.
- The ordinal follows "a fifteenth time".

**Scenarios tried that did not break them.**
- *A reader rebuilds round 14's drops from the version line.* Each of the four items maps to text that is gone in the round-14 diff. None of them is a round-15 drop: by round 15's reading, round 15 dropped the "Of the one way" enumeration and "as its oracle".
- *A reader takes "the round-14 sentence above" to mean the sentence about round 14's reviews, i.e. the fifteenth amendment.* The words "as the reviewer's F35 repair words it" rule that out: the repair's text occurs only in the fourteenth amendment's sentence. The package's own numbering agrees: each sentence cites decision "M8-T5b", round N, for its N-th amendment.
- *A reader of today's package looks for "the callers listed in the sentence".* The callers are gone from line 16, and "drop" says so. "Listed" describes that sentence before the drop. The phrase resolves to one sentence.

## 3. Observation (not a finding; nothing open)

- **O1. My round-15 account of the round-14 amendment missed one dropped clause.** F35 said line 16 "lost, among the three items the sentence names, two more things": the callers parenthetical and the example `docs/notes/m8-t5h/enumerate.sh`.
  - Round 14 also dropped, in the same `docs/notes/` clause, "and none a set runs starts Lake or Lean". It went with the two-set enumeration, the repair of my round-13 F29, which round 14 read.
  - The repaired sentence has no "the" or "every", so it does not claim to list all of round 14's edits. The clause made a claim about the programs that sets run. Text unchanged since round 15 keeps its reading, and no guarantee reads the version line.
  - The example file is one file, not a list.
  - No repair asked.

## Appendix: probes (under `build/rvpf16/`, not committed)

- `proof-templates.{old,new,diff}`: the version line at `9c6f603e7` and now, sentence-split (`perl -pe 's/([.;:]) (?=[A-Z`(])/$1\n/g'`), and their diff: one sentence changed, one added.
- `pt-a4e63544e.txt`, `pt-271e188d7.txt`, `r14.diff`, `r14-words.txt`: the round-14 amendment without line 3, sentence-split, with a word diff (`git diff --no-index --word-diff=plain`). Ten sentences changed.
