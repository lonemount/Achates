status: findings for the person (promise v4, round 21, second opinion; no approval or rejection)

# M6-P1 — promise v4, second opinion, round 21

2026-10-14. Reviewed round 21 at `d60f0c36`, limited to `git diff e8eee5f6 HEAD -- docs/promise/`, summary section 27 and its appendix, its marks in 12.8, 13.5, 23.7, 24.9, 25.4 and 26.1–26.6, decision **M6-P1, round 21** and its marks on rounds 19/20, and the two round-21 marks in the runner plan. Read my round-20 review, the governing promise definitions and outcome relation, ownership §1 and PLAN §9. Read the runner at **`c559a4aa`**, in my own `git archive` under `build/p1-r21-second/runner/`. This is the promise's second opinion, not implementation acceptance of that branch.

**Independence.** STATUS reading was restricted to the authorized architect/second-opinion grep and Needs-a-human entries (plus section headings for the status update); history printed hashes and dates only. Summary 27 supplied the other reviewer's **round-20** F1/F2/O1–O3: the source archive in the published image, B13's missing conditions, the line separator, B12's recursion wording and the extraction example. Its authorized earlier marks and decisions repeat those topics and the preceding rounds' topics. I opened none of that reviewer's package reviews, read no round-21 review result, and read no `build/p1-r*-review/` source or output. In particular, I did not read the other reviewer's `hashes.txt`: I downloaded the published archive and repeated the comparison independently.

**Property.** Every execution in A must agree with its model under the complete outcome relation. Round 21 must identify the pinned image consistently, preserve the conditions of both other-JVM ways, and describe the identity reader and the person's approval without promising more than the text or implementation establishes.

**Result.** N43's repeated-key/miss error and N44's missing archive qualification are answered. I found no new soundness gap, inconsistent image classification in the governing text, or unsafe movement across A. One small explanatory finding remains: **N45**, 27.4's “a blank line at either end” is false for a trailing blank line, which both real readers reject before stripping. The central “never a wrong value” conclusion holds. Nothing found requires M6-P1-f1 to build or test anything different, or changes its pin. The person decides; this review neither approves nor rejects.

## 1. The image, independently measured

Fetched the [published Temurin release](https://github.com/adoptium/temurin21-binaries/releases/tag/jdk-21.0.12.1%2B1), its Linux x64 JDK archive and its published SHA-256 file. The 207,473,347-byte archive matches that checksum:

`ce79869e1307ed8ee1e2baa86a412b1eb5b75d10a01006d788a6f968bcfaee94`.

Download and checksum took **21.025 s**, extraction **1.156 s**. Every image hash below calls the archived runner's actual `JdkImage.hash`, with a scratch `ACHATES_CACHE`. The installed image was read only.

| Image | Tree hash | Seconds |
|---|---|---:|
| Installed `/opt/java/openjdk` | `f1926dd87b4beb18eb3c966d6055d1f720842679ea335348f3f606884902c90e` | 0.227 |
| Release archive, unpacked as published | `41a7f4f466a633a541465f9e3f4ebfc5f22c00576ab208e9979059fddc9a425c` | 0.187 |
| Own unpacked image, only `lib/src.zip` removed | `f1926dd87b4beb18eb3c966d6055d1f720842679ea335348f3f606884902c90e` | 0.283 |
| Previous case, only `lib/server/classes.jsa` replaced with scratch bytes | same pin | 0.272 |

A file-by-file content comparison found exactly two differences between the installed and published images: `lib/src.zip` (53,599,217 bytes, absent in the install), and `lib/server/classes.jsa`. The scratch replacement tests exclusion from the hash, not whether invalid archive bytes can be loaded. I restored both original files in my unpacked image afterwards; no JVM ran from that image. These are content checks, not a claim that this user-owned scratch tree passes C3.

The new definition matches those measurements. Its first sentence now names the archive's JDK image **less the source zip**, not the whole published image; the later sentence consistently makes the published image another JVM. `release` identifies `JDK`, Linux, x86_64 and gnu. The actual pin, hash code, `Fingerprints` and `Harness` are unchanged between `b41dd0fd` and `c559a4aa`. The changed-path census of those revisions contains records, review fixtures and `OutputConstructionTest`, as 27.7 says.

### Classification and boundary attacks

- **Only the CDS archive changes:** the image stays pinned. The archive's classes still meet *The platform classes*, or fail it; a generated class from a re-dumped default archive remains B11's. Changing the archive alone does not acquire B5's first way. N44 is closed in *The JVM*, B13, C2 and the marked historical statements.
- **The source zip is added:** the image is another JVM. That does not itself admit an execution: its own conditions and one complete way are still necessary. An otherwise ordinary `inc(5)` can have an agreeing pinned witness; a run during Flight Recorder recording remains outside. A document extracted there has no claim under B8, even if identical to one extracted on the pinned image.
- **A hashed configuration/release file changes, or another platform/JRE image is selected:** “any other” covers it; there is no unnamed third category. Matching release labels alone is insufficient. Adding an unused file can change the classification, but cannot waive B5's complete conditions. The hash already had this effect before round 21.
- **The same bytes are copied into a user's writable directory:** content identity does not satisfy C3. Removing `lib/src.zip` repairs the published image's content mismatch only; 27.3 explicitly leaves C3 to decide the rest. B13 cites C2/C3 and keeps C5's exceptions, rather than promising that removal alone passes every check.
- **The container's re-dumped archive is called “that version's own”:** the revised text does not do so. It names the release's original image, then explicitly separates image identity from archive-class provenance. The historical “as the container installs it” statements are marked as the place the pin was computed, not as a new provenance rule.

The ambiguity of round 20's first sentence is removed in favor of its already explicit hashed-byte criterion. This is a wording repair relative to that criterion, not evidence that all earlier readings of that ambiguous sentence were equivalent. The published archive's treatment is now stated plainly for approval.

## 2. The two smaller promise edits

**Line separator.** The default remains LF on the pinned Linux build. Three fresh JVM controls took **0.159–0.253 s** each: UTC/C and Asia/Tokyo/C both gave U+000A, while the time zone changed; explicit `-Dline.separator=X` gave U+0058. The [Java SE 21 API](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/System.html#lineSeparator()) specifies that `System.lineSeparator()` uses the initial property value and identifies LF for Unix systems.

Removal from an illustrative list of environment/platform-derived defaults does not remove the general condition on options or system properties. For example, an initializer reading an explicitly changed `line.separator` is still judged by standing condition 2; the property's absence from that list is no exemption. It is also not a promise that Windows defaults are LF: Windows is another JVM, governed by the two ways. No new model dependency or movement across A follows.

**Extraction example.** The revised parenthetical is one scenario: an older Achates extracting on another platform's build. An older Achates extracting on the pinned image is not excluded merely by its age. B8 explicitly retains that distinction. Conversely, bypassing the new check does not give a document extracted on another image a claim. The edit changes neither condition.

## 3. N43 closed; N45 — a trailing blank line is rejected, not stripped

The new account correctly says that an accepted diagnostic can change the identity and key, that the same diagnostic can recur, and that a miss is not guaranteed. I repeated the round-20 demonstration through **both actual identity entry points**, in fresh Java processes using the new archive. A scratch `lake` wrapper runs real Lake and adds only its own stderr output; no unrelated process replaces the child's output. The demonstration stores a marker under a distinct `r21-identity-demonstration` kind, not evidence.

| Wrapper output | Both readers |
|---|---|
| Plain real Lake | Original identity/key, initial marker miss |
| Nonblank diagnostic before Lake | Changed identity/key, initial marker miss |
| Same diagnostic again | Same changed key; marker found |
| Blank line before Lake | Original key; original marker found |
| Blank line after Lake has exited successfully | **Error**, no identity/key returned |

The ten identity calls took **0.037–0.100 s each**. The original demonstration key starts `91326d47…`; the diagnostic key `7c98fa67…`.

**N45's exact location:** 27.4, “unless the strip removes it (**a blank line at either end**)”. A trailing blank line produces `version-line\n\n`. `ChildOutput.read` obtains an empty final line, and both callers require `status == 0 && !last.isBlank()`. It throws before either caller's `.strip()` executes. Both measured errors were:

```
cannot run lake --version: lake --version failed (exit 0): incomplete or invalid closing record
```

The first paragraph of 27.4 already states the nonblank-last-line condition correctly. The parenthetical contradicts it; it should say **a leading blank line**, and distinguish a trailing blank line's error. The nearby “at most which key” account should be read for output that passes R2; rejected output yields no identity at all. The historical marks' unqualified blank-line shorthand can likewise refer explicitly to the leading case that N43 measured.

**What holds:** for accepted output, the diagnostic is part of an identity/key input, not a parsed outcome; stripping a leading blank line retains the original identity. Reusing the same key does not convert the diagnostic into a value or reuse a result from a different identity. An invalid final line fails rather than producing a wrong value. C7/C12's forged store or substituted whole output remains a separate route, already stated. I found no new defect in the “never a wrong value” conclusion and no need to change R2, FR4's cell, the code or any acceptance test. N45 is a small error in the explanation, not an A-boundary or soundness finding.

## 4. The person's list and the runner task

Compared 26.5 with 27.5 mechanically: **43 items in each; only B12, B13, C2 and D5 changed; none added or removed**. Read each changed item against its governing passage.

| Item | Result |
|---|---|
| B12 | Now repeats the text's “needs more stack than its process can map” and the quantifier over every compiler setting. It does not assert a named recursion depth or extrapolate one measured setting to all settings. The two resource examples and their qualifications stay. “Not a change of v2's meaning” still describes this explanation; B13 separately marks the changed reference build. |
| B13 | Identifies the image and the archive exception explicitly. The Windows example keeps the execution's own conditions and incorporates all of B5's second way; “among it” makes its shorter list non-exhaustive. Thus the first way still needs a pinned execution in A with equal abstracted arguments and the full outcome relation, not merely an equal return value. An `inc(5)` whose argument a debugger changes to 99 has no agreeing pinned witness returning 100; a recording violates its own condition; a second-way attempt without A3 or the prescribed field narrowing still fails. The narrower clause now includes JVM steps. |
| C2 | The published-archive refusal is measured above. The existing archive exception, replacement of the one pin, C5 qualification and fixed-code key tests remain. No additional capability or test is promised. |
| D5 | Correctly describes this wording round and the prospective total of two opinions per round, forty-two after this step. Those are reviews, not approvals or empirical proofs. |

B13's **“Corrects v2, both ways”** remains appropriate under the v2 reading recorded in round 20: a platform-specific effect incompatible with the pinned reference can lose coverage; an agreeing other-JVM execution can gain it through the first way where only its witness must meet a standing condition. Both still require the execution's own conditions. No additional v2-correction label follows from spelling the existing archive exception or the source-zip distinction consistently. The former definition's ambiguity and its repair are explicitly recorded in 27.6.

The approval list retains the practical consequences: the published archive is another JVM, extraction there has no claim, its source zip prevents a content match, and the permission/system/store qualifications still apply. The alternative hash that also skips `lib/src.zip` in 27.9 is offered but **not chosen**; B13/C2 expressly describe the opposite choice, so the list does not silently approve that alternative. I found no further omitted commitment or unsupported practical claim among the round-21 changes.

**Nothing for M6-P1-f1.** The plan adds explanatory marks only: the place the pin was computed versus the provenance of its archive, and the repeated identity key. The pin, code, census verdict, plants, command lines, stops and acceptance requirements remain. PLAN §9 tests concrete inputs on the selected JVM; it cannot turn the other-JVM witness condition or the resource argument into exhaustive empirical evidence, and the text does not say it does. This opinion does not complete parent M6-P1 or authorize its approval lock.

## 5. Reproduction and validation

All probes and downloaded material are under **`build/p1-r21-second/`**, with source from my own `git archive c559a4aa` in `runner/`. No other worktree, installed image, product code, fixture or approval lock was changed.

- `build.log`: archived `./gradlew :frontend:verify:jar :frontend:conformance:jar :frontend:diff:jar`, successful, **6 s** reported by Gradle.
- `release.json`, `archive-check.txt`, the downloaded tarball/checksum and `release-image/`: upstream archive evidence. `hashes.log` gives the actual image hashes and content differences. To repeat, use `probes/HashProbe.java` with the archived module classpath; hash the unpacked image, move only its `lib/src.zip` outside the image, hash again, then restore it. The CDS control changes only that scratch image's archive and restores it afterwards.
- `probes/IdentityEnds.java`, `probes/lake`, `probes/classpath`, `probes/identity.log`: identity demonstration. Compile with the archived module classpath; put the scratch wrapper first on `PATH`, set `PROBE_REAL_LAKE` to the installed Lake's absolute path, and launch fresh processes with `PROBE_MODE` control, diagnostic, diagnostic, leading, trailing. The driver's arguments are the archived root and probes directory. Fresh scratch marker stores reproduce the first-miss table. The trailing wrapper's essential operation is `subprocess.run([real_lake, '--version']); os.write(2, b'\n'); sys.exit(0)` after a successful real Lake run.
- `probes/Defaults.java`, `probes/defaults.log`: line-separator controls. `list-comparison.txt`: approval-list comparison.

No `achates` CLI process ran. Every probe Java process used **`ACHATES_CACHE=build/p1-r21-second/probe-store`** (absolute path); the identity demonstration explicitly uses only scratch marker stores. No probe read or wrote the shared result store. API/spec observations and reproduction notes are kept here, within the reviewer's allowlist. No review set of record, gate, T1 or T2 run, as explicitly instructed.

`make check-promise` reports exactly the three existing draft mismatches: assumptions, same-behavior and soundness. The lock is unchanged. Foreground `make t0` passed with this container's own `ACHATES_CACHE`: **4.1 s wall, 4.5 judged CPU s / 120 s share, f=1.00, Q=2/1**, every step ok. `git diff --check` passed; the normal commit hook runs `t0` again. This second-opinion step is complete; parent M6-P1 remains pending the person's disposition, the runner prerequisite, approval and eventual acceptance. No implementation review request is needed for this review/status-only change. Nothing is pushed.
