status: findings for the person (promise v4, round 9, second opinion; no approval or rejection)

# M6-P1 — promise v4, second opinion, round 9

2026-10-14. Reviewed `7e1c5eee`, limited to `git diff 1d3d2c46 HEAD -- docs/promise/` and the round-9 amendment of M6-P1-f1. This is a review of the promise and the planned construction, not acceptance of the runner implementation.

**Independence.** I read my round-8 opinion, summary section 15, decisions **M6-P1, round 8, the operator's answers** and **M6-P1, round 9**, the M6 plan and relevant task sections, the changed promise clauses with their surrounding definitions, PLAN §9/§11.7/§13 and the ownership value/call rules. No other review file, other reviewer's probe source, or commit subject was read. History printed hashes and dates only. STATUS reads were restricted to the prescribed architect/second-opinion lines, Needs-a-human entries, and section-heading locations. The permitted summary, decisions and STATUS lines disclosed the earlier review outcomes/topics. In particular, section 15 supplied the other review's round-8 O1–O5: class-path narrowing, the tool JVM and compiler keys, the extra `java.home` option channels, the worker's compiler level, and the harness recording/native-library test. I did not read the other round-9 result. The reused source shapes are my own round-8 probes; all new probe files are mine.

**Property.** Each covered execution must agree with its accepted method's model under the complete outcome relation. The promised image protection, origin of an extraction, cache identities and account of coverage must follow from the stated construction and conditions, including after path replacement and before a stored result is returned.

**Result.** No new execution inside A with a wrong model result was found. S11 is answered by the intended protected-image construction, subject to **S13** below: its literal mode-bit rule rejects the installed pinned JDK's ordinary symlinks, contrary to the claim that this installation meets the rule. S12's fixed-code requirement addresses my previous false green; N19 and N20 are answered. The new extraction-origin restriction and the eight-item approval account have the boundaries described below. These are findings for the person, neither approval nor rejection.

## 1. S13 — The stated symlink mode rule rejects the pinned installation

**Where:** M6-P1-f1, amended at round 9, part 3, *The rule, by construction*, second sub-bullet; summary 15.3; decision **M6-P1, round 9**, item 1. Part 4 reuses this rule.

The plan asks that each directory, file **and link** belong to root and have no group/other write bit. Summary 15.3 says the installed home meets this rule, citing 453 files and 88 directories. The promise's semantic goal—no non-administrator can change the image—is sensible. The specified mode test is not a valid implementation of that goal for an ordinary Linux symlink.

Measured without changing the installed image:

```text
/opt/java/openjdk/legal/jdk.security.jgss/LICENSE
  link target: ../java.base/LICENSE
  link itself: uid 0, mode 0777
  resolved target: uid 0, mode 0444
```

The Java API gives the same distinction, so this is not a Python traversal artifact:

```java
Path p = Path.of("/opt/java/openjdk/legal/jdk.security.jgss/LICENSE");
Files.readAttributes(p, PosixFileAttributes.class, LinkOption.NOFOLLOW_LINKS);
// isSymbolicLink=true, owner=root, permissions=rwxrwxrwx
Files.readAttributes(p, PosixFileAttributes.class);
// isSymbolicLink=false, owner=root, permissions=r--r--r--
```

The full walk found **248 regular files, 205 symlinks and 87 subdirectories**, plus the home itself. All 205 links have mode 0777. Following the links gives the reported 453 file entries and no non-root/group-writable/other-writable target. Following a link and inspecting its target does not inspect the link's own mode.

Linux's [symlink manual](https://man7.org/linux/man-pages/man7/symlink.7.html) explains that ordinary symlink permissions are fixed at 0777 and are not used for access decisions. Consequently a literal `NOFOLLOW_LINKS` mode check refuses the pin with `JDK_IMAGE_WRITABLE`. With part 4, it refuses ordinary extraction too. This is a concrete false refusal and a false statement about the prescribed check, not an in-A model counterexample and not evidence that these protected links can actually be replaced by this user.

**Needed:** distinguish the link inode from its resolved target. State how the containing directories protect replacement of the link, how link ownership is checked, and how the target and every traversed directory are protected. Apply the write-bit/ACL test to objects for which those bits govern writing; do not require a Linux symlink's mode to lack write bits. Preserve rejection of a replaceable link/path and of a writable target. Add a positive check on the installed pin's legal-file links alongside the existing negative link-farm and replacement plants. The builder should implement the corrected rule explicitly, rather than silently interpreting “each link” as “its target.” This does not require weakening the semantic requirement that the selected bytes cannot change under the runner's rights.

Reproducer: `build/p1-r9-second/probes.py` (`protected` uses `lstat`), `links.json`, `src/Links.java`, `links_probe.py`, and `links-java.json`. The full metadata census took 0.017 wall s; the Java confirmation took 0.028 wall / 0.034 child CPU s after compilation. No installed file, permission or link was changed.

## 2. S11: the intended protection closes the demonstrated replacement route

Fresh accepted discriminator:

```java
public static int param(int x) {
    int[] b = null;
    kotlin.jvm.internal.Intrinsics.checkNotNullParameter(b, "b");
    return x;
}
```

A fresh scratch copy initially matched the pin: 451 non-archive entries, equal relative paths and content hashes. Its user-owned ancestor fails the protection rule before a launch or cache access, even if all leaf files are made read-only. My independent tree encoding is not asserted to be the builder's canonical encoding; equality here checks the underlying paths and bytes.

For the replaceable selector case I saved its resolved home, launched through that home, replaced the scratch selector with a link to the scratch copy, and replaced the copy's launcher with a wrapper adding `-XX:MaxJavaStackTraceDepth=4`. Each child used precisely section 5's proposed worker flags and an environment containing only `LANG=C.UTF-8` and `TZ=UTC`:

| Launch | Result |
|---|---|
| Resolved home, before replacement | NPE |
| Same saved resolved home, after replacement | NPE |
| Original unresolved selector, after replacement; negative control | AIOOBE |

Each launch took 0.032–0.033 wall s. The installed tree's hash was unchanged afterwards. These are direct launch controls, not a claim that the unmerged protection code has passed.

The new **before a stored result** rule also addresses the prior cache bypass: a rejected selection cannot return an old result merely because its bytes hash to the pin. Hash equality alone does not establish that the selected home passed protection. Acceptance must exercise the actual lookup paths, including outer differential/evidence/conformance hits and the extraction/compile hits added by part 4, before they can bypass a worker. I found no further route through the ordinary path replacements tested here once the resolved home and its traversed objects are protected. Administrator changes remain the stated exclusion.

This session has real/effective/saved/filesystem uid 1000 and zero permitted, effective, inheritable and ambient capabilities. An unprivileged namespace probe was refused (`Operation not permitted`); I claim no test of a privileged process or alternate filesystem. S13 concerns the rule as written on the ordinary installed filesystem.

## 3. S12: fixed-code tests, with every consumer included

The new tests remove the irrelevant variable exploited in round 8: identities differ only in checked image hash while version strings, `release` text and runner code remain fixed. Reverting only the JDK component must then collapse the keys and fail the assertions. Adding an unused class to a jar can no longer make that comparison pass. The older cross-revision replay is correctly retained only as a migration check.

I searched the product key construction and identity call sites. The plan's **each key** must be read literally, not as one representative test per module:

- `JvmRunner` has its own `jdk` component.
- `DiffUnits` and `DiffCommand` supply the differential identity; `EvidenceJudge` has a separately captured identity. A test below these callers must not substitute a good identity while leaving a caller label-keyed.
- `Harness` has both `conformance-result/1` and **`ground-truth/1`** keys. Testing only the combined result would miss a label remaining in the independently cached JVM answers.
- `ExtractionMemo` incorporates JDK identity into its code identity, used by both unit and pack keys.
- `CompileCache` has javac, ECJ and kotlinc paths. All three run in the tool JVM; testing `Compilers.version("javac")` alone does not test the other two. The assembler is not memoized.

These are applications of the already stated universal requirement, not an additional consumer outside it. In particular, a partial plant retaining the label only in `ground-truth/1` must be red even if the outer conformance key changes. No implementation of the new per-key tests was evaluated here. The current branch's old label uses are not reported as failures of unimplemented amendments.

The replay demonstration must exercise the relevant consumer. A direct `JvmRunner` NPE/AIOOBE replay cannot by itself detect a label restored only in `ExtractionMemo` or a compile key. Read “both tests fail” as requiring an appropriate same-build replay at each affected store boundary, not as expecting one worker replay to cover all independent stores. The per-key assertions remain necessary in either reading.

## 4. Part 4 and item 8: extraction origin, not a ban on another execution JVM

I built a `jlink` image from the pinned modules without `--add-options`. It reports `21.0.12.1+1-LTS`, just like the pin, but its image hash differs. With the existing pre-check CLI, both it and the initially byte-identical writable copy wrote the same unedited IR as the installed pin for the accepted method:

```java
public static int len(byte[] a) { return a.length; }
```

The three documents are byte-identical. That demonstrates the intended restriction also excludes harmless production histories; neither a version label nor the IR's contents certify the extraction origin. Part 4's new stop is meant to prevent those histories prospectively. `achates check` on a saved document is not a retrospective proof of which JVM produced it, just as validation does not prove an unedited extraction. No such provenance guarantee is stated.

The process-location control also agrees with the plan:

```text
-Djava.home=/NONEXISTENT/r9
java.home: /NONEXISTENT/r9
/proc/self/exe: /opt/java/openjdk/bin/java
mapped libjvm.so: /opt/java/openjdk/lib/server/libjvm.so
```

Checking the property alone would identify the wrong home; comparing it with the process-derived home refuses this mismatch. The generated launcher reads `JAVA_OPTS` and `ACHATES_OPTS`, and the launcher/JVM option channels give the three other variables named by the amendment. The rule-based census is preferable to treating the earlier three-name list as exhaustive.

The new claim condition concerns the **producer of the IR document**. It does not require the analysed program's later execution to use this protected installation: the two ways under *Another JVM* still decide that execution. Nor does it require every later reader of the document to be on the extraction machine. Part 4's operational stop for every CLI command is broader than the semantic extraction-origin clause; it is not a ninth change to the relation between an accepted method and its model.

Summary 15.9 explicitly treats injected native code or an agent changing the tool process as a changed tool. I did not reclassify that declared boundary as an unaddressed alternate-image route. The file check alone is not an attestation of arbitrary process integrity. The tool and evidence JVMs should also remain distinguished when describing CDS: the evidence explicitly turns sharing off; part 4 reuses an image hash that omits archives and does not claim an evidence-style clean launch of the already running tool.

## 5. N19, N20, the class path, and the approval account

**N19 is answered.** A fresh accepted `Entry.f(int)` calls `Helper.inc(int)`; `Helper`'s initializer reads `java.class.path`, starts a `jdk.jfr.Recording`, prints its state, then closes it. Under all the proposed worker flags it printed `recording=RUNNING` and returned 6. Both lifted methods were accepted. Even though the recording stopped before the outer call returned and the result agrees, it was on during the activation, so *The Flight Recorder* excludes that execution. The [Recording API](https://docs.oracle.com/en/java/javase/21/docs/api/jdk.jfr/jdk/jfr/Recording.html#start()) supports this in-process route. The revised text now expressly leaves fixture initializers to the deferred census; the harness-code source test establishes only the harness half. This is no longer attributed to disable-attach. The “no test meets” list must continue to carry its census qualification when summarized.

**N20 is answered.** Under `-Xmx64m -Xshare:off`, a three-length probe printed:

```text
2147483645 = Java heap space
2147483646 = Requested array size exceeds VM limit
2147483647 = Requested array size exceeds VM limit
```

No large array was allocated. The [JVMS `newarray` description](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.newarray) does not impose this HotSpot ceiling. The revised text correctly marks an alternative JVM holding such an argument as a specification scenario, not an observed alternative implementation. Once that argument exists before entry, the accepted `arraylength` method has no allocation, call or initialization step that would introduce a new discrepancy. The proof of no extra scope where a pinned witness exists is still conditional on that witness; the categorical “means, not scope” is gone.

**The class-path narrowing is stated.** A deployed initializer that reads `java.class.path` can give the same final method result while its read differs from the evidence reference. The new paragraph explicitly excludes that case under standing condition 2, even though no model reads this property. It supplies a concrete reference choice and names the coverage cost. I found no in-A mismatch introduced by it. On another JVM the first way's witness/actual-execution distinction still matters; do not make this exclusion unconditional there.

**15.7 and 15.8.** Items 1–4, 6 and 7 retain their earlier subjects; item 6 now names the class path. Item 5 records both narrowing and widening, and N20's extra input-domain coverage is not presented as a new restriction relative to v2. Item 8 adds the extraction-origin restriction, including cases whose model happens to be right. The introduction now carries my round-8 qualification: the first way on another JVM can retain agreeing executions that fail standing conditions imposed only on the pinned witness; the actual execution's words and recording condition still bind it.

I found no ninth independent change to v2's claim in the round-9 diff. Protection and key construction are evidence/production obligations; they are not new manifest words. The seven entries in 15.8 name the operator's provisional choices, round-9 choices, eight-item meaning account, exact text, prerequisite runner merge and recomputation, earlier answers, and deferred matters. S13 needs correction before the protected-installation statement and associated operational cost can be treated as settled. I do not approve the package or substitute for the person's confirmation.

## 6. Evidence, validation and handoff

Scratch: `build/p1-r9-second/`, with source, `probes.py`, `results.json`, `summary.json`, the independent hash/protection controls, unedited IR/manifests, and the symlink census/Java confirmation. Source shapes and the distinguishing outputs are retained above so the finding remains reviewable without an ignored directory. API/spec observations are recorded here within the reviewer's allowed paths. No fixture marker or gate review set was added, as instructed.

Every achates probe set `ACHATES_CACHE` to this scratch directory and used the existing installed CLI. The probe commands were `extract` and `check`, which have no cache-mode option here. No probe used the shared store, ran a differential/evidence suite, or published evidence. The direct Java probes do not use Achates's store. No alternative released JVM, new Lean execution, or completed implementation acceptance is claimed.

Representative wall / child CPU seconds: compile 0.573/0.986; extraction/check 0.238–0.298/0.390–0.484; JFR/property probe 0.152/0.228; array probe 0.052/0.052; process-home controls 0.025–0.026/0.028–0.029; link-replacement launches 0.032–0.033/0.036–0.037; `jlink` 1.468/2.481. Copying took 0.171 wall s; each full independent image hash about 0.2 s. No time budget, resource limit or input count was raised.

The second-opinion step is complete. Parent M6-P1 remains in progress for disposition of S13, any revision, the person's approval, the runner merge and post-approval acceptance. The specific **no gate** instruction governs this session. No trusted implementation path was edited; no implementation review request is created. Nothing is pushed.

Validation: `git diff --check` passed. `make check-promise` fails exactly the three unapproved draft files (`assumptions.md`, `same-behavior.md`, `soundness.md`). Required foreground `make t0` passed: wall 4.3/180 s, judged CPU 4.6/120 s, f1.00, Q2/1; every step ok, Gradle memoized, no affected fixture or differential result. The ordinary pre-commit hook enforces T0 again. No gate or T1/T2 run.
