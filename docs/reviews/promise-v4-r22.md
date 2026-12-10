status: reviewed, round 22 (promise package v4 after round 22's wording revision at `HEAD`, `git diff 15f9e2f2 HEAD -- docs/promise/`. The reviewer neither approves nor rejects; the person decides. **My round-21 F1, F2 and O1 to O4, and the second opinion's N45, are answered as section 28 says.** Round 22 is wording only, writing in the person's answer to F1 ("By its files; fix the three places", 2026-10-14, about 15:30). **No finding: no soundness gap in the text, and no execution or document moves across A in the unsafe direction by it; nothing that M6-P1-f1 builds or tests changes, its pin's value among it.** Held: the by-files reading is now self-consistent across the whole promise (the three places that read a copy of the pinned files as another JVM are fixed, `soundness.md` section 1's example being the `jlink` image alone); a copy of the pinned files hashes to the pin and is refused by C3, not as another JVM (re-measured); a document written on such a copy, while its files were the pinned ones, is the same document byte for byte (measured, round 21), and the claim about it is a sound conditional; a trailing blank line is refused by R2 (confirmed against the runner's `ChildOutput.read`); `.jsa`-by-name and *The platform classes*' default archive align the text to the code and to the bullet above. Three observations for the person, none holding.)

# Promise package v4, round 22: the reviewer's reading

**Reviewer**, 2026-10-14, on branch `M6-P1` at `HEAD` (`d3045592`, round 22's revision; round 21 read `b41839f5` at `d60f0c36`). I followed the promise-package section of `agents/reviewer.md`. The reviewer neither approves nor rejects; the person decides. I filed no fixture, ran no review set as a record and did not run `make gate` (round 22 changes drafts, plans and notes only).

Round 22 is wording only. The reviewer's round-21 **F1** asked the person which of two readings the text meant; the person answered, through the operator's direct question (2026-10-14, about 15:30): **"By its files; fix the three places."** The pinned JDK is its files — the release's Linux x64 JDK archive's files but `lib/src.zip`, hashed as the pin hashes them — wherever they lie and whoever owns them; the runner's check that only root can change the image (C3, with C5) stays a condition of the tool's run, not part of the definition. I checked that my round-21 findings and observations are placed as section 28 says, then attacked only what round 22 changed.

No probe ran an `achates` process or used a store. Two Java probes ran on the pinned JDK, one JVM at a time with `-XX:ActiveProcessorCount=1`, against `b41dd0fd`'s `verify`, `jvmrun` and `value` jars (round 19's `git archive` copy under `build/p1-r19-review/f1`), with `JdkImage.recordStore(null)` so no record was read or written: the image check (`build/p1-r21-review/img/Img.java`, re-run) and the Lean-identity reader (`build/p1-r22-review/nl/NlCheck.java`, the exact string logic of `achates.verify.ChildOutput.read` with the `lake --version` predicate from `Fingerprints.leanIdentity`). I changed nothing on any branch and nothing in the installed image.

**Read:**
- my round 21 (`docs/reviews/promise-v4-r21.md`);
- round 22's change to the promise (`git diff 15f9e2f2 HEAD -- docs/promise/`):
  - `assumptions.md` section 3, *The JVM* (the hash's exception by name) and *The platform classes* (the default archive the pinned JDK installs);
  - `assumptions.md` section 5, *The controlled launch* (the hash's exception by name);
  - `soundness.md` section 1, *The JVM that `achates extract` runs on* (the new sentences on a copy, and the `jlink`-only example);
- `docs/notes/promise-v4-summary.md`:
  - section 28 with its appendix (28.1 to 28.9), and 28.3, 28.4 and the list 28.5;
  - the round-22 marks in 20.5 (item 8), 26.1, 26.4, 27.2 (row 2), 27.4 and 27.5;
- decision "M6-P1, round 22" (`docs/decisions.md`), and its marks on decisions "M6-P1, round 8, the operator's answers" (item 3) and "M6-P1, round 21" (item 1);
- `plan/M6-tasks.md`'s round-22 change and marks (*The pin*, fixed in place; part 7b's census row for the Lean identity).

**Read on the runner task's branch, not changed** (`725c0082`): `git diff --name-only b41dd0fd 725c0082` lists only records (`docs/notes`, `docs/reviews`, `docs/runs`), the review set `M6-P1-f1-p7` and one test (`OutputConstructionTest`); `versions.toml`, `JdkImage`, `Fingerprints` and `Harness` are `b41dd0fd`'s. I read `ChildOutput.read` and `Fingerprints.leanIdentity` there.

## 1. Round 21's items, against round 22's answers

| # (round 21) | Where section 28 says it went | Checked |
|---|---|---|
| **F1** (the pinned JDK named by its files, so a copy/install of them is the pinned build; three places read it as another JVM) | 28.2 rows 1–4; 28.3; decision items 1, 2 | **Answered**, as the person chose. *The JVM* keeps the by-files name. `soundness.md` section 1 now says in the text that a copy of the pinned files a user can write is the pinned JDK, refused by C3, not as another JVM, and keeps the `jlink` image as the sole example of another JVM's document. 20.5's item 8 is marked. The plan's *The pin* is fixed in place ("an image with other files" for "another install") and marked. The copy's hash = pin and its refusal by C3 are re-measured (§3) |
| **F2** (B13 drops C3 and C5) | 28.2 row 5; 28.5 B13; decision item 3; 27.2's row 2 and decision round 21's item 1 marked | **Answered.** B13 now reads "and `achates` refuses that image; with its `lib/src.zip` removed it hashes to the pin, and C3 decides the rest, but as C5 says", with the two measured cases; and "a pin of another image … (another platform's build, or the release's archive as published, with its `lib/src.zip`) would contradict the text" |
| **O1** (the hash by name vs by kind) | 28.2 row 6; decision item 4 | **Answered.** *The JVM*, *The controlled launch*, B13 and C2 say "each file of its home but those whose names end in `.jsa` (its class-data-sharing archives)", the code's rule (§3, the code reads `.jsa` by name) |
| **O2** (*The platform classes*' default archive, loose on the container) | 28.2 row 7; decision item 4 | **Answered.** "a run that uses the default archive that the pinned JDK installs (the usual `-Xshare:auto`) uses that JDK's own classes", the words of the *that version's own* bullet above; the "dumped again … is not the JDK's own" rule still governs |
| **O3** (27.4's "never a wrong value" rests on more) | 28.2 row 8; 28.4; decision item 5 | **Answered.** 28.4 and the plan's census-row mark state the premise (no child writes another toolchain's version line); 27.4 and the round-21 marks in 26.1 and 26.4 are marked |
| **O4** (the runner branch's head) | 28.2 row 9; 28.7 | **Answered.** Head `725c0082`; 28.7's account holds (confirmed by `git diff --name-only b41dd0fd 725c0082`) |
| **N45** (the second opinion; a trailing blank line refused, not stripped) | 28.2 row 8; 28.4; decision item 5 | **Answered**, and confirmed against the code (§3): `ChildOutput.read`'s predicate `status == 0 && !last.isBlank()` refuses a trailing blank line; `.strip()` removes only a leading one |

## 2. The property

> **The pinned JDK is one build by its files; every sentence of the promise, and of the notes the list points to, now puts each image on the same side — the pinned build (hash equal to the pin, its `.jsa` files aside) or another JVM — and no image is the pinned one by one sentence and another JVM by another. A copy of the pinned files that a user can write is the pinned JDK and is refused by the tool's own check (C3), not as another JVM. The claim about a document written on such a copy, while its files were the pinned ones, is a sound conditional: the document is byte-identical to one written on the installed image. Round 22 changes nothing that M6-P1-f1 builds or tests.**

For the list the person approves:

> **Each changed item of 28.5 (B8, B13, C2, C3, D4, D5) says what the text says, no more and no less, keeps every qualification, and carries "Corrects v2" exactly where the item changes what v2 says about methods accepted today.**

## 3. What I attacked, and what held

### (a) `soundness.md` section 1's new sentences

**The claim-condition sentence is true and self-consistent.** "That no one but the administrator can change the image is a condition of the tool's run, not of which JVM it runs on: an image is the pinned JDK by its files alone (`assumptions.md` section 3, *The JVM*), wherever it lies and whoever owns it, so a copy of the pinned JDK's files that a user can write is the pinned JDK while its files are the pinned ones, and `achates` refuses it by that check, not as another JVM."
- The copy *is* the pinned JDK: `JdkImage.hash` of the user-unpacked copy = the pin (re-measured, §below). So "by its files alone" names the same build.
- `achates` *refuses* it: `JdkImage.checked` on the copy throws `JDK_IMAGE_WRITABLE` (re-measured). A copy a user can write is exactly what C3 refuses; there is no copy a user can write that passes C3. So "refuses it by that check, not as another JVM" is exact. Definition (by files) and operational check (C3) are kept apart, which is the person's answer.

**No image is the pinned one by one sentence and another JVM by another.** This was round 21's F1. Round 22 removes "a writable copy of the pinned JDK" from `soundness.md` section 1's example: it now reads "one written on an image that `jlink` built from the pinned JDK's modules can equal byte for byte one written on the pinned JDK (measured)" — the `jlink` image alone, which has other files and is another JVM. 20.5's item 8 (a note) is marked, and the plan's *The pin* is fixed. I swept the whole promise (`grep` for `install`, `copy`, `writable`, `another JVM`): no other sentence of `docs/promise/` reads a copy or install of the pinned files as another JVM. The remaining mentions are the library jar's "a copy of it byte for byte" (`soundness.md` section 7), the install *location* (`assumptions.md` *Another JVM*), and the writable-copy check itself (*The controlled launch*) — none contradicts B13.

**No document moves across A's boundary in the unsafe direction.** "One that such a build of Achates wrote on a copy of the pinned JDK's files that a user can write, while its files were the pinned ones, was written on the pinned JDK, and the claim is about it: it is the same document, byte for byte, as the one written on the installed image (measured). Nothing in a document shows whether the copy's files were the pinned ones while it was written."
- This moves a document from "no claim" (round 21's reading) to "has a claim". It is a sound conditional. The extraction's lifter asks the copy's JVM verifier to link classes and its reflection to read constants; if the copy's files were the pinned bytes throughout the write, that JVM is byte-identical to the pinned JVM, so the IR is identical (measured byte for byte, round 21). The claim (model vs pinned-JVM execution) is then sound.
- The adversarial case is handled in the safe direction: a user who swaps a file (`libjvm.so`, a class file) during the extraction and restores it leaves a write during which "its files were the pinned ones" is **false**, so the document "was written on another JVM" and has no claim; the disclaimer "nothing in a document shows whether the copy's files were the pinned ones while it was written" states plainly that this is undetectable from the document. The claim does not extend to it. This is no weaker than v2, which named no tool JVM at all.

**The hash's exception by name.** *The JVM*, *The controlled launch*, B13 and C2 now say "each file of its home but those whose names end in `.jsa` (its class-data-sharing archives)". The code (`JdkImage.collect`/`hash`, read at `725c0082`) skips names that end in `.jsa`, so the text takes the code's rule. The parenthetical "(its class-data-sharing archives)" identifies those files on the pinned image, where they are exactly the two CDS archives; it is a gloss, not a definition that must hold on every image (O1's general-case parting — a non-archive `notes.jsa` skipped, a real `app.cds` not — stands, with no execution moving, as round 21 measured). Safe.

**The platform classes.** "a run that uses the default archive that the pinned JDK installs (the usual `-Xshare:auto`) uses that JDK's own classes". This names the archive the JDK ships, whose classes are the JDK's own; the bullet's own rule ("a default archive dumped again at its default path … is not the JDK's own") carves out the container's re-dumped archive. The fix aligns the loose sentence with the *that version's own* bullet above it, which the summary's O2 asked for. The evidence runs `-Xshare:off` (B11), so it meets neither archive.

### (b) 28.3, 28.4 and the runner task

**28.3 (a copy, and the archive as published).** Re-measured against `b41dd0fd`'s `JdkImage`, `recordStore(null)`:
```
pin                                         f1926dd87b4beb18eb3c966d6055d1f720842679ea335348f3f606884902c90e
/opt/java/openjdk                hash = pin     checked = pin
rel/y (release archive, user-unpacked, no lib/src.zip)   hash = pin     refused JDK_IMAGE_WRITABLE (store S3: another mount)
rel/x (release archive, as published, with lib/src.zip)  hash 41a7f4f4…  refused JDK_IMAGE_WRITABLE
```
So a copy of the pinned files is the pinned JDK (hash = pin) and is refused by C3 (28.3's first part, B13's first bullet); the archive as published has other bytes and is refused by the hash (28.3's second part, C2, B13's second bullet). "with its `lib/src.zip` removed it hashes to the pin, and C3 decides the rest, but as C5 says" matches both the code and round 21's measurement that a user's unpack is refused.

**28.4 (a blank line; the premise).** `ChildOutput.read` computes `finalLine` as the text between the last-but-one `\n` and the final `\n` (empty when a blank line ends the output, or when there is no trailing `\n`), and accepts only if the output ends in `\n` **and** `closing.test(status, finalLine)` holds. For `lake --version` the predicate is `status == 0 && !last.isBlank()` (`Fingerprints.leanIdentity`). I ran the exact string logic on four outputs:
```
plain      "…(Lean 4.34.1)\n"      accepted; result stripped
trailBlank "…(Lean 4.34.1)\n\n"    REFUSED (finalLine empty)
leadBlank  "\n…(Lean 4.34.1)\n"    accepted; leading blank stripped by .strip()
noNL       "…(Lean 4.34.1)"        REFUSED (no trailing \n)
```
So a **trailing** blank line is refused by R2, not stripped; only a **leading** blank line is stripped. 28.4's N45 statement, and the plan's census-row mark, are exact. 28.4's premise for "never a wrong value" (no child writes another toolchain's version line; a child's own line could otherwise make two outputs one, as round 21's O3 constructed, and as C12's whole-output route does) is the honest one: the line enters the identity (a key input), never an outcome, so it is never a value, and a run never takes a result stored under another identity text — resting on that one premise.

**The runner task.** Round 22 touches only `docs/promise`, `docs/notes`, `docs/decisions`, `plan` and `STATUS` (`git diff --name-only 15f9e2f2 HEAD`: no `.java`, no `.toml`, no `frontend/`, `lean/` or `bridges/`). So it changes no code, no test and no `versions.toml`; the pin's value is untouched. On the branch, `JdkImage`, `Fingerprints`, `Harness` and `versions.toml` are `b41dd0fd`'s (unchanged to `725c0082`). 28.7 holds.

### (c) The list 28.5

Against 27.5 (`items.py`, each item whole), exactly **B8, B13, C2, C3, D4 and D5** differ, plus the preamble; every other item and heading is word for word.
- **B8** (narrower). Adds that a document kept its claim "on any install or copy of its files, one that a user can write among them, while its files were the pinned ones (B13)" and "whether a copy's files were the pinned ones while it did" — matching `soundness.md` section 1 word for word in substance. "Corrects v2, narrower" is right: v2 named no tool JVM, so v4 only removes documents written on other files; it adds no claim v2 lacked.
- **B13** (both ways, unchanged mark). The new first bullet (a copy is the pinned JDK; execution on the pinned JVM; a document from before the check keeps its claim, the same document; refused by C3, not as another JVM) and the C3/C5 clause in the second bullet (F2) match the text; the last paragraph names "another platform's build, or the release's archive as published, with its `lib/src.zip`" as a pin that would contradict the text. No over- or under-claim.
- **C2** (O1). Adds "those whose names end in `.jsa`" to the hash's exception; its "In practice" clauses (only the pinned JDK runs; the archive as published refused; another image only after a person pins its hash; results keyed by the image checked) are each supported. No "Corrects v2" mark — right; C2 is the mechanism, the meaning-change is B8's.
- **C3** (the answer). Adds "This is a condition of the tool's run, not of which image is the pinned JDK: a copy of the pinned files in a user's directory is the pinned JDK (B13), and `achates` refuses it." True and measured. No "Corrects v2" mark — right; C3 is an operational check, not a change to A's meaning.
- **D4** (the answer). Adds "By its files; fix the three places" (2026-10-14, about 15:30) with its gloss, matching the person's confirmed answer.
- **D5**. "forty-four reviews over twenty-two rounds": 21 reviewer files + 21 second-opinion files for rounds 1–21 (`git ls-files docs/reviews`), plus round 22's two = 44. Right.

28.6 adds no item of what changes v2's meaning (a document on a copy whose files were pinned was inside v2's claim and stays inside v4's; an execution there is on the pinned JVM, the narrower reading, B0; O1 moves no execution; O2 is the bullet's own rule). Right. Nothing the person confirms is left out of 28.5: the by-files reading is in B8, B13, C3 and D4, and C3 as the tool's own condition is in B13 and C3.

## 4. The findings

**No finding.** Round 22 is a faithful wording revision. It writes in the person's answer to round 21's F1 (the pinned JDK by its files; the three places fixed), answers F2, O1 to O4 and N45, and introduces no false statement, no image that is the pinned one by one sentence and another JVM by another, and no execution or document that the text moves across A in the unsafe direction. Nothing that M6-P1-f1 builds or tests changes, its pin's value among it.

## 5. The observations (not holding the round)

- **O1 (carry-forward). The gloss "(its class-data-sharing archives)".** The by-name rule ("those whose names end in `.jsa`") is now the text's, matching the code. The parenthetical gloss identifies those files on the pinned image, where they are exactly the CDS archives; read as a general definition it would part from the code elsewhere (a non-archive `notes.jsa` is skipped; a real `app.cds` is not), but no JVM opens either by default, so no execution moves (round 21, measured). Harmless; noted so the gloss is read as the pinned image's identification, not a general one.
- **O2 (carry-forward). The container's re-dumped default archive.** "the default archive that the pinned JDK installs" names the archive the JDK ships; on the project's container image the archive at the default path was dumped again, and the sentence reaches the safe side only through the bullet's own "dumped again … is not the JDK's own" rule and B11. The fix is a real improvement over "the pinned JDK's default archive"; the governing disambiguation is unchanged.
- **O3 (the premise, now stated). "Never a wrong value".** 28.4 states that this rests on no child writing another toolchain's version line (round 21's O3; constructed with the branch's own `Fingerprints.leanIdentity`). No child is known to do so, and FR4's cell, R2 and the acceptance stay; the observation is now in the text, for the person to carry to the runner task's reviewer step if the set of children grows.

The disposition is the person's. The second opinion of round 22 (`promise-v4-second-r22.md`) follows, read independently of this.

## Appendix: the probes

All under `build/` (git-ignored), on the pinned JDK, one JVM at a time with `-XX:ActiveProcessorCount=1`. No `achates` process ran and no store was touched.

**The image check** (`build/p1-r21-review/img/Img.java`, re-run against `b41dd0fd`'s `verify`, `jvmrun` and `value` jars, `JdkImage.recordStore(null)`):
```
pin f1926dd87b4beb18eb3c966d6055d1f720842679ea335348f3f606884902c90e
/opt/java/openjdk                hash = pin                 checked = pin
rel/y (release archive, user-unpacked, no lib/src.zip)   hash = pin      refused JDK_IMAGE_WRITABLE (store S3: another mount)
```

**The Lean-identity reader** (`build/p1-r22-review/nl/NlCheck.java`; the exact string logic of `achates.verify.ChildOutput.read` with the `lake --version` predicate `status == 0 && !last.isBlank()`):
```
plain       …(Lean 4.34.1)\n       accepted=true   finalLine=[…(Lean 4.34.1)]   result stripped
trailBlank  …(Lean 4.34.1)\n\n     accepted=false  finalLine=[]                 REFUSED
leadBlank   \n…(Lean 4.34.1)\n     accepted=true   finalLine=[…(Lean 4.34.1)]   leading blank stripped
noNL        …(Lean 4.34.1)         accepted=false  finalLine=[]                 REFUSED
```

**The list** (`build/p1-r22-review/items.py`): 28.5 against 27.5, each item whole; only B8, B13, C2, C3, D4 and D5 differ, plus the preamble.

`make check-promise` fails exactly the three draft files (`assumptions.md`, `same-behavior.md`, `soundness.md`), as it must until the approval.
