status: findings for the person (promise v4, round 22, second opinion; no approval or rejection)

# M6-P1 — promise v4, second opinion, round 22

2026-10-14. Reviewed round 22 at `0fafe231`, limited to `git diff 15f9e2f2 HEAD -- docs/promise/`, summary section 28 and its appendix, the specified round-22 marks in 20.5, 26.1, 26.4, 27.2, 27.4 and 27.5, decision **M6-P1, round 22** and its marks on rounds 8 and 21, and the two changed passages in `plan/M6-tasks.md`. Read my round-21 review, the governing promise definitions and outcome relation, ownership §1 and PLAN §9. Read and built the relevant runner modules at **`725c0082`**, from my own `git archive` under `build/p1-r22-second/runner/`. This is the promise's second opinion, not implementation acceptance of M6-P1-f1.

**Independence.** STATUS access was restricted to the requested architect/second-opinion grep, Needs-a-human entries, and section headings for the status update; history printed hashes and dates only. Section 28 supplied the other reviewer's **round-21** F1/F2/O1–O4: copy identity versus permissions, the published archive's remaining conditions, `.jsa` names, the default archive's provenance, possible identity collisions, and the runner head. The authorized marks and decisions repeat those topics and historical context. I opened none of that reviewer's package reviews, read no round-22 result, and read no `build/p1-r*-review/` source or output. Reused only my own prior probe sources and my own previously downloaded and verified release archive's unpacked files.

**Property.** Every execution in A must agree with its model under the complete outcome relation. Round 22 must classify images by the pinned files independently of runner permissions, preserve the standing conditions and document provenance requirement, and describe the reader and approval commitments without making stronger claims than the text or code supports.

**Result.** N45 is answered, including the historical marks. I found no new soundness gap, inconsistent image classification in the governing text, or unsafe movement across A. The six changed approval items retain their necessary qualifications. One small explanatory finding remains: **N46**, section 28.3's unconditional “refuses it by the hash” is not the actual refusal route when the published image fails C3 first. It changes neither the refusal nor the image's classification. Nothing found changes what M6-P1-f1 builds or tests, including its pin. The person decides; this review neither approves nor rejects.

## 1. Image identity and the boundary

The new sentences in `soundness.md` §1 consistently separate two questions: which JDK wrote a document, and whether the current runner permits a launch from that installation. A copy with the pinned files is the pinned JDK while those files remain pinned, even when a user can change them. A document extracted there by a pre-check Achates is not excluded merely by the copy's owner or location. The later runner refuses that installation under C3. A `jlink` image with different hashed files remains another JVM; equality of its resulting document does not establish the required provenance.

Read `JdkImage.hash`, `collect`, `checked`, `checkedTool`, and the pin in the archived runner. The raw hash uses relative names and file contents, follows links, skips directories as hash entries, and skips leaf names ending in `.jsa`. `collect` still judges those entries for C3. Thus excluding an archive from the content hash does not exclude its permissions or path from the installation check.

Independent measurements with the archived APIs, all on scratch files:

| Image | Hash | Raw hash time | `checked` |
|---|---|---:|---|
| User-owned copy of `/opt/java/openjdk` | `f1926dd87b4beb18eb3c966d6055d1f720842679ea335348f3f606884902c90e` | 0.283 s | `JDK_IMAGE_WRITABLE` |
| Same copy, added `notes.jsa` containing ordinary text | same pin | 0.234 s | `JDK_IMAGE_WRITABLE` |
| Same copy, real CDS archive added as `app.cds` | `cac11932…` | 0.275 s | `JDK_IMAGE_WRITABLE` |
| Same copy, published `lib/src.zip` restored | `41a7f4f4…` | 0.316 s | `JDK_IMAGE_WRITABLE` |
| My round-21 unpack of the release archive as published | `41a7f4f4…` | 0.316 s | `JDK_IMAGE_WRITABLE` |

The last two full hashes are `41a7f4f466a633a541465f9e3f4ebfc5f22c00576ab208e9979059fddc9a425c`. Checks took 0.014–0.017 s. This workspace is on a separate mount, so the reported C3 failure is `store=S3`, before the walker reaches the user-owned files. These measurements do not establish a root-owned installation's pass; that case is conditional on all of C3 and C5, as the text now says. The installed image was never changed.

Attacks that did not break the revised boundary:

- **Move or change ownership without changing hashed files.** `inc(5)` is still an execution on the pinned JVM, subject to every standing condition. Merely making the directory writable cannot give it B5's first way, under which some standing conditions would bind only its pinned witness. A recording still excludes it on either reading.
- **Use a re-dumped default archive.** The image can remain pinned, but a generated class taken from that archive still has to meet *The platform classes*. The new “default archive that the pinned JDK installs” repeats the bullet's provenance rule, not the current pathname. Its explicit exclusion of a default archive dumped again remains. B2/B11 preserve this in the list.
- **Add a non-archive `.jsa`, or rename a real archive.** The measured distinction matches the new suffix wording. Adding `notes.jsa` cannot move a pinned execution to the more permissive other-JVM route. Naming a genuine archive `app.cds` makes its bytes count. Where an option or code explicitly loads additional material, the existing class-origin, native-effect and option conditions still apply; the suffix is no exemption from them.
- **Change the copy between runs, or offer an identical document from `jlink`.** A content match at one instant proves no history of the copy. The new sentences expressly retain that limitation, and the `jlink` example retains the distinction between document bytes and provenance. Neither an old matching hash nor equality of documents makes a document extracted on other hashed files a pinned-JDK document.
- **Use a different class path, initializer, or manifest with the copied image.** The copy's identity waives none of the original requirements: the document must be the extraction of the analysed classes, the manifest must belong to it, and `extracted_constants` binds execution values. The byte-equality sentence reports the controlled same-extraction measurement; it is not a comparison of different inputs or builds of Achates. L38's initializer restrictions do not admit a `java.home` read as an extracted constant.
- **Remove `lib/src.zip` from a user's published unpack.** This repairs the hash difference but leaves C3's refusal. Conversely, keeping it gives another JVM; a document extracted there still has no claim even if an ordinary `inc(5)` execution can satisfy B5 through a pinned witness.

These checks do not prove universal JVM agreement. PLAN §9 tests particular executions; it cannot certify an old writable copy's history, every other JVM's behaviour, or the provenance of every archive-generated class. The text keeps those as conditions rather than test guarantees.

## 2. N46 — the published archive is not always refused “by the hash”

**Location:** summary 28.3, paragraph beginning “The image unpacked from the release's archive as published”:

> its bytes, so hashed, differ from the pin, and `achates` refuses it by the hash.

**Concrete scenario:** unpack the published archive as the session's user under this workspace, keeping `lib/src.zip`. My own round-21 unpack has raw hash `41a7f4f4…`, but `725c0082`'s actual `JdkImage.checked` reports:

```
JDK_IMAGE_WRITABLE ... entry=store=S3 mount=/home/wenye/projects/codetrans/achates type=ext4
```

`checked` calls `checkProcessRights` and the C3 walk before `hashLeaves`; this failure therefore occurs before the byte hash, not because it disagreed. The separate diagnostic call to `hash` above establishes the content mismatch; it is not a hash performed by `checked`. `recordStore(null)` disabled all records in this probe.

The repair is local: **the published image fails the content criterion; if C3 passes, the hash check refuses it, subject to C5. A user-owned unpack may be refused by C3 first.** Equivalently, omit “by the hash” and retain the stated content mismatch. This is a diagnostic/explanatory error, not an unnamed admission route or a soundness finding. B13 itself now says only “refuses that image” and correctly keeps C3/C5 for the source-zip removal, so its approval item needs no corresponding change. No code, pin, plant or acceptance test needs to change.

## 3. N45 closed, and the identity premise

Repeated the leading/trailing controls through **both actual readers**, `Fingerprints.leanIdentity` and `Harness.leanIdentity`, in fresh processes on the archived branch. The wrapper runs real Lake and writes the extra blank line to its own standard error.

| Output | Both readers |
|---|---|
| Plain version output | identity and demonstration key returned |
| Leading blank line | same identity/key; scratch marker found |
| Trailing blank line | error, no identity/key |

Calls took 0.038–0.059 s. Both trailing cases produced `cannot run lake --version: lake --version failed (exit 0): incomplete or invalid closing record`. `ChildOutput.read` checks the final line before the callers' `.strip()`. Section 28.4 now says exactly this; 27.4 and the specified shorthand marks distinguish the leading case. **N45 is closed.**

The new qualification of “never a wrong value” is necessary and accurate. With the same `lean-toolchain` text, I also constructed two command behaviours: real Lake followed by an alternate version line on stderr, and a stand-in writing the real version line before its alternate line. Both readers accepted the same combined text and produced the same demonstration key, `e5971a68…`; a marker stored by the first was found by the second. Calls took 0.014–0.058 s. This is a construction with a stand-in, not a known real second toolchain, and the marker is not evidence or a compared value.

A line is never parsed as an outcome on this path. But the same identity text need not identify the same binary, so reusing a result from another toolchain cannot be ruled out by that fact alone. Section 28.4 now states the missing premise and the possible reuse, rather than treating a changed key as necessarily unique or necessarily a miss. This affects evidence integrity, not the mathematical model's definition. The census verdict and existing reader contract need no change under this round's scope.

## 4. The complete approval list and runner task

Mechanically compared 27.5 and 28.5: **43 items in each; exactly B8, B13, C2, C3, D4 and D5 changed; no item added or removed.** Read the changed items against their governing passages and the unchanged qualifications they invoke.

| Item | Result |
|---|---|
| B8 | Separates the content check from C3; keeps C5 and the pre-check document case. The writable copy keeps its provenance claim only while its files were pinned. “Corrects v2, narrower” still describes exclusion of documents extracted on other files, not exclusion of a copy by its owner. |
| B13 | States the files/ownership distinction in plain words. Keeps the `.jsa` exception, B2/B11, the full B5 conditions, and C3/C5 after source-zip removal. A new pin for an actually different image would contradict the named image, not merely require editing a configuration value. Its pass example is governed by its explicit C3 reference, including the runner's namespace and rights. |
| C2 | Names the suffix exception that the implementation uses. C5 remains attached to its practical claim, and B13 supplies the promised-image restriction. It does not choose the alternative hash that also omits `lib/src.zip`. |
| C3 | The new final sentence makes the check a launch condition, not a definition. Its preceding owner, mount, namespace and rights rules remain, including refusal whatever the hash. |
| D4 | Includes the person's “By its files; fix the three places” and explains it, with the earlier answers still present for confirmation. No newly selected alternative is hidden in the wording. |
| D5 | Describes the round-22 diff and the prospective total of forty-four reviews after this step. Reviews are not human approval or proofs. |

B13's **“Corrects v2, both ways”** remains appropriate for the one-build reference and B5. The copy clarification adds no new v2 correction: v2 did not exclude a document by its extraction JVM, and the pinned-file copy remains in scope here. Relative to earlier drafts that called writable copies other JVMs, making their executions pinned removes the first-way relaxation of standing conditions; it does not admit an unsafe execution. Retaining their documents rests on the pinned extraction, not on a permission check that older Achates lacked.

No further omitted confirmation, unsupported practical claim, or dropped qualification was found in the changed approval items. C5–C14 remain the explicitly approved obligations and limitations. The unchanged C16 and 28.9 keep the deferred options separate from the chosen work.

**Nothing for M6-P1-f1.** Independently checked `git diff --name-only b41dd0fd 725c0082`: records, review fixtures and `OutputConstructionTest` only. Direct diffs of `versions.toml`, `JdkImage`, `ChildOutput`, `Fingerprints` and `Harness` are empty. The plan's two changed passages are explanatory; the pin value, code, census verdict, required plants and acceptance remain. This second-opinion step does not complete parent M6-P1 or authorize the approval lock.

## 5. Reproduction and validation

Probes and logs are under **`build/p1-r22-second/`**. `probe.py` builds the small Java drivers against the archived modules, uses a fresh copied image, and records the hash/C3 and blank-line controls. `probes/lake` also holds the two collision modes; `PROBE_VERSION` supplies real Lake's line for the stand-in. `identity.log`, `images.log`, `published-check.log`, `collision.log` and `list-comparison.txt` record the results. The exact published image comes from my own round-21 download, whose upstream checksum verification and original extraction are recorded in that review. No other reviewer's probe was used.

The archived Gradle build succeeded (**6 s**, as reported by Gradle). No `achates` CLI process ran. Probe Java processes set `ACHATES_CACHE` to the absolute scratch `build/p1-r22-second/probe-store`; image probes explicitly disabled records, and identity probes used only their own demonstration-marker stores. No probe accessed the shared result store. No installed image, other worktree, product code, golden, fixture or approval lock was changed. API observations and reproduction notes are recorded here, within the reviewer's allowlist. No gate, review set of record, T1 or T2 run, as explicitly instructed.

`make check-promise` reports exactly the three existing draft mismatches: assumptions, same-behavior and soundness. Foreground `make t0` passed with this container's own `ACHATES_CACHE`: **4.1 s wall, 4.5 judged CPU s / 120 s share, f=1.00, Q=2/1**, every step ok. `git diff --check` passed. The normal commit hook also runs `t0`. Nothing is pushed.
