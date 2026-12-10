status: reviewed, round 9 (promise package v4 after its limited revision at `HEAD`, round 9's five classes written in: the reviewer neither approves nor rejects; my round-8 observations **O1** to **O5** are placed as the summary's section 15.6 and 15.2 say. **One finding, F1 (round 9), for the person and for M6-P1-f1's builder:** the immutability rule of `assumptions.md` section 5 (*The controlled launch*), as M6-P1-f1 part 3 mechanizes it — "each file and each link under [the home] … has no write bit for its group or for others" — is **false of every symlink**, because a Linux symlink's own mode is always `0777` (`g+w` and `o+w` set) and cannot be changed; the pinned JDK home holds **205 such symlinks** (measured), all root-owned and resolving inside the home, so a literal check (lstat each entry, require `mode & 0022 == 0`) refuses the pinned image itself with `JDK_IMAGE_WRITABLE` and starts no evidence JVM. The rule must judge a symlink by its containing directory and its resolved target, not by the link's own mode bits. The promise text's own phrasing (§5: "no one else may write to any of them") is sound under its natural reading; only the mode-bit mechanization is wrong. Otherwise I found no execution the text places inside A, on the pinned JVM or another, that disagrees with the model, and no route — with the rights of the tool's user (uid 1000, no capability) — by which an evidence JVM runs bytes other than those checked; the keys the tests enumerate cover every key that names a JDK in `frontend`; part 4's image check plus L38.4 close the tool-JVM routes I tried (`--patch-module`, boot-class-path, a copied `java`); N19 and N20 and the class-path narrowing are each sound in the direction they state. Four observations, none holding the round: O1 ecj's and kotlinc's compile keys name their own tool version, not the JDK, so the "each key that names a JDK" test reaches them only after the census adds the checked hash; O2 the rule's root/euid/capability conditions are namespace-relative (defended three ways in this container); O3 the evidence JVM's dynamic-link closure (libc, libstdc++, ld.so) lies outside the checked home; O4 "nor does another process reach it" rests on the OS's ptrace restriction, with the claim backstopped by *Nothing outside the JVMS* either way)

# Promise package v4, round 9: the reviewer's reading

**Reviewer**, 2026-10-14, on branch `M6-P1` at `HEAD` (round 9's limited revision; `git log --oneline -1`: `907b9f85`; round 8 read `f375ea80` at `581fc93b`, and rounds 1 to 7 as `promise-v4-r2.md` to `promise-v4-r7.md` list), as the promise-package section of `agents/reviewer.md` says. The reviewer neither approves nor rejects; the person decides. No fixture is filed, no review set ran as a record and `make gate` was not run (the brief: probes of seconds in `build/`). No probe ran `achates`, so none touched a store.

Read: my round 8 (`docs/reviews/promise-v4-r8.md`), earlier rounds as needed; round 9's change — `git diff 1d3d2c46 HEAD -- docs/promise/` (the whole promise hunk, word by word), `docs/notes/promise-v4-summary.md` section 15 (15.1 to 15.10 and its appendix), decisions "M6-P1, round 8, the operator's answers" and "M6-P1, round 9" (`docs/decisions.md`), and `plan/M6-tasks.md`'s "M6-P1-f1, amended at round 9" (parts 3 and 4); and, for the surrounding text, `assumptions.md` section 3 (standing condition 1's *Another JVM* and *What they rest on, and what they cover*; standing condition 2's *Every other option and system property*) and section 5 (*The controlled launch*, *What the command line sets*), and `soundness.md` section 1 (*The JVM that `achates extract` runs on*, new) and section 7 (*What no run exercises*). For the mechanisms: `frontend/fixture/.../Compilers.java` (`version`, `compile`, the in-process `javac`/`ecj`/`kotlinc`), `frontend/diff/.../Fingerprints.java` and its callers, `frontend/jvmrun/.../JvmRunner.java`, `frontend/conformance/.../Harness.java`, `frontend/cli/.../ExtractionMemo.java`, and `docs/ir-spec.md` L38.4 (the tool JVM's input-argument list).

Probes (the pinned JDK `openjdk 21.0.12.1`, Temurin `21.0.12.1+1`, under `build/p1-r9-review/`, git-ignored, seconds each, in `env -i LANG=C.UTF-8 TZ=UTC`; no `achates`):
- the home's group/other-writable entries: `find /opt/java/openjdk \( -perm -g+w -o -perm -o+w \)` = **205, all symlinks**, each lstat mode `0777`, owner `root`, target inside the home (`legal/*/… -> ../java.base/…`); non-symlink entries matched: `0` — for F1.
- the container's namespace posture: `unshare -U`/`-r`/`-m` all fail `EPERM` (`Seccomp: 2`); `newuidmap`/`newgidmap` absent; `/etc/subuid` = `agent:100000:65536`; `CapEff` = 0, uid 1000 — for O2.
- the evidence JVM's shared libraries outside the home: `ldd lib/server/libjvm.so` → `libdl`, `libpthread`, `librt`, `libm`, `libc`, `ld-linux`, all in `/usr/lib/x86_64-linux-gnu`, root-owned, their directories not writable by uid 1000 — for O3.
- `kernel/yama/ptrace_scope` = `1` — for O4.

## 1. Round 8's observations, against round 9's placement

The summary's 15.6 (O1, O2, O4, O5) and 15.2/15.4 (O3) say where each of my round-8 observations went. All five are placed, checked against the text.

| # (round 8) | Where 15.6/15.2 says it went | Checked against the text |
|---|---|---|
| **O1** (`java.class.path` is a fixed evidence value; the narrowing's reach) | *Every other option and system property* names the class path a narrowing | **Placed.** The bullet now reads: the reference's class path is the evidence's (the analysed classes' directory and the pinned library), so a method reading `java.class.path` is outside A "in nearly every deployment"; "no method that v0.1 models reads it". Matches O1; §4(d) |
| **O2** (the tool's-own-JVM scope includes `javac`) | routed to part 4 and `soundness.md` section 1 (15.1 (c)); scope includes the compilers | **Placed.** `soundness.md` section 1's new bullet names the lifter's verifier and reflection; part 4 names `javac`, `ecj`, `kotlinc` and their keys; 15.6's O2 says "its scope includes the compilers that the tool JVM runs". Matches; §4(c) |
| **O3** (the `-Djava.home` list omits `JDK_JAVA_OPTIONS`/`_JAVA_OPTIONS`) | 15.2 item 3 and part 3: `-Djava.home` "in every variable", by rule | **Placed.** Part 3 takes the list by rule and names both; section 5 says "whichever variable carries it". Matches; §4(a) |
| **O4** (the differential's `TieredStopAtLevel=1` is no conformance config) | 15.6 O4: recorded, no change | **Placed.** 15.10 / decision item 9 record it; no text change, which is right (no modeled result depends on the level for v0.1). Matches |
| **O5** (the in-process JFR route is untested) | 15.6 O5: routed to a test in part 3 | **Placed.** Part 3's test fails if the harness's evidence-JVM code names `jdk.jfr` or loads a native library; N19's wording carries the half about another process. Matches; §4(d) |

## 2. The property

Round 9 leaves the property of round 8, with the launch's image now bound to be unchangeable and the tool's own JVM checked:

> **Every execution that the text places inside A, on any JVM, agrees with the model's outcome by `same-behavior.md` section 3; the evidence JVM and the tool's own JVM are the pinned JDK's image, checked by its bytes and established to be one that a non-root, uncapable user cannot change, under a fixed command line and an environment the runner builds; and a document the claim is about is one `achates extract` wrote on that image.**

The first two ways meet the first half as rounds 6 to 8 settled; round 9 adds, in the safe direction, a named narrowing (the class path), a wording of what the second way adds, and a wording of what turning attach off covers. The launch meets the second half — but **the rule by which it establishes "an image that cannot change" is where F1 lies.**

## 3. The finding

### F1 (round 9). The immutability rule's mode-bit clause is false of every symlink, so a literal check refuses the pinned image.

**The property it must preserve.** `assumptions.md` section 5 (*The controlled launch*) and M6-P1-f1 part 3 establish that the evidence JVM runs bytes that cannot change under a non-root, uncapable user, so that the one bytes-check holds for the process's life. Part 3 states the rule as (the plan, "The rule, by construction"):

> each directory from `/` down to the home, each directory under the home, each file and each link under it, and each directory on the way to a link's target, belongs to root (uid 0) and has no write bit for its group or for others …

**Why it is wrong.** On Linux a symbolic link's own permission bits are **always `0777`** (`lrwxrwxrwx`): `symlink(2)` sets them so and there is no way to change them — `lchmod` returns `ENOTSUP` on the filesystems in use, and `chmod` on a symlink path follows to the target. So **every symlink has the `g+w` and `o+w` bits set**, and the clause "each … link under it … has no write bit for its group or for others" is false of all of them.

The pinned JDK home holds symlinks. Measured on the pinned image:
```
find /opt/java/openjdk \( -perm -g+w -o -perm -o+w \) | wc -l      205
… -type l | wc -l                                                  205   (all symlinks)
… ! -type l | wc -l                                                  0
stat -c '%a %F %u' legal/jdk.compiler/LICENSE                      777 'symbolic link' 0
chmod 755 <a symlink>                                              Operation not permitted; the link stays 777
```
All 205 are root-owned and resolve inside the home (`legal/<module>/LICENSE → ../java.base/LICENSE`, etc.; `0` escape the home).

**The failing execution.** A builder who mechanizes the rule the way the words read — `lstat` each entry under the home and require `(st_mode & 0022) == 0` for files **and links** (the words list them together under the one condition) — finds 205 entries with `g+w`/`o+w` set. By the rule's own stop ("A home that fails it is refused … `JDK_IMAGE_WRITABLE`, no evidence JVM started, nothing stored"), **the runner refuses the pinned JDK image itself.** No evidence run, no differential run and no conformance batch can start; the acceptance gate cannot be green. The one input that must pass — the real pinned home — fails.

**Not caught by the plan's plants.** Part 3's five plants are a byte-identical copy in a user directory, a replaceable link selected as the home, a *user-owned* home of links, a stored result under a writable copy, and the root/capability halves of the rule. None exercises a **root-owned symlink inside the real home** with mode `0777`; the "home of links" plant is refused because its directory is the user's, which is a different reason. So nothing in the plan would catch the rule refusing the pinned image.

**The repair.** For a symlink the rule must not read the link's own mode bits (they carry no access-control meaning on Linux and cannot be cleared). What makes a symlink unchangeable is already in the rule elsewhere: its containing directory is root-owned and non-writable (so the link cannot be replaced), and its resolved target is covered by the walk as a file (so the bytes cannot change) with each directory on the way to the target root-owned and non-writable. The rule should say the mode-bit condition binds **directories and regular files**, and a **link** is judged by its owner, its containing directory, and its resolved target — not by `g+w`/`o+w` on the link itself. (The promise text's own phrasing in §5, "no one else may write to any of them", is already sound under its natural reading — a symlink can be neither written through nor replaced here — so only the precise mechanization needs the carve-out, and the promise sentence needs no change.)

**Severity.** This is a liveness/correctness bug of the rule as stated, not a soundness hole in the claim: it refuses too much, never too little, so it admits no wrong execution. But if built literally it stops the whole pipeline on the real image, and if a builder, hitting the refusal, instead *weakens* the symlink handling carelessly (e.g. "resolve every link and check targets only", dropping the containing-directory check) a real hole could open — so the rule should state the correct symlink carve-out explicitly before the builder meets it.

## 4. What I tried that did not break it

### (a) A route to other bytes, with the rights of the tool's user

The brief: a route, with the rights of the tool's user, by which an evidence JVM runs bytes other than those checked. I found none; the barriers held.

- *A writable byte-identical copy, swapped mid-process* (S11's own route). The rule refuses it before the first start, because the copy's directory is the user's (not root). The real-path start defeats a link swapped after the check. Both are the plan's plants; both hold (given F1's repair, which does not weaken them).
- *A user namespace to make a writable image appear root-owned.* This is the classic way a non-root user defeats a "root-owned?" check: inside a userns with a subuid→0 mapping, the attacker's own files `stat` as uid 0, while the process drops its capabilities and keeps a non-zero euid. In this container it is **blocked three independent ways**: `unshare -U`/`-r`/`-m` all fail `EPERM` under the seccomp filter (`Seccomp: 2`), so no userns can be created at all; `newuidmap`/`newgidmap` are absent, so the `/etc/subuid` range (`agent:100000:65536`) cannot be mapped — a self-written `uid_map` can map only the single uid 1000, which forces either identity (files `stat` as 1000, failing "root-owned") or `1000→0` (the process is ns-root, euid 0, failing "not root"); and the rule's own euid-`≠`-0 plus zero-capability conditions catch the single-mapping case regardless. So the route is unreachable here. It is an observation, not a finding, because the defence holds — see O2 for the one assumption it rests on.
- *Load-time or boot-time overlays of JDK classes in the evidence JVM* (`--patch-module`, `-Xbootclasspath`, a load-time transformer). The evidence JVM's command line is fixed and its environment is built from constants, so none of `JAVA_TOOL_OPTIONS`/`JDK_JAVA_OPTIONS`/`_JAVA_OPTIONS` or any other variable reaches it (round 7's and the plan's routes). These are also item 3 of 15.7 — an execution the text puts outside A by *The platform classes*. No route for the user to set them on the evidence JVM.
- *The stop before a stored result.* The key holds the measured hash (`JvmRunner` line 146 carries the JDK part; part 3 makes it the checked hash), so no key is formed, and no stored result returned, before the check passes. Sound as reasoned; the code is M6-P1-f1's to build.

### (b) The keys at fixed code

The brief: a key that names a JDK the tests miss, or a plant that passes with a label-keyed part.

- *The enumeration is complete for `frontend`.* Grepping every `jdkIdentity`, `Runtime.version()`, `java.vm.version`/`name` and `release`-file use that enters a key: `JvmRunner.jdk` (line 146); `Fingerprints.jdkIdentity()` through `DiffUnits`, `DiffCommand` and `EvidenceJudge` (the evidence identity) and through `ExtractionMemo` (part 4); `Harness.jdkIdentity(home)` = the `release` file (the conformance key); and `Compilers.version("javac")` = `"javac " + Runtime.version()` (the javac compile key). The round-9 list names every one. `JvmVerifier`'s `Runtime.version()` (line 286) is an error message, not a key; `JdkClosureCommand`'s is a version check; the adapter's `javac` is untrusted. No JDK-naming key is missed.
- *The per-key red plant is genuinely red for a label-keyed part.* The test gives the key's construction two identities with the same version strings and `release` text and different hashes and demands two keys; a label-keyed implementation produces **one** key (the labels are equal), so the test fails — it cannot pass with the label. The cross-revision replay plant (which the second opinion's S12 showed goes green on a mere code-hash move) is kept only "for what it shows". Sound.
- *One real gap for the compilers* — ecj and kotlinc — is an observation, O1: their keys name their own tool version, not the JDK, so they are not "keys that name a JDK" until the census adds the checked hash to them. See §5.

### (c) Part 4 and `soundness.md` section 1's new bullet

The brief: a route by which `achates extract` writes a document on an image other than the pinned one, or a reading of the bullet that narrows or widens beyond 15.7's item 8.

- *The image found from the process, not from `java.home`.* Part 4 finds the image from `/proc/self/exe` and the mapped `libjvm.so`, which the user cannot forge for their own process without exec'ing the real binary (then it is the real image). `-Djava.home` sets only the property, not the running bytes (measured in round 9's appendix: the exe stays `/opt/java/openjdk/bin/java`), and part 4 additionally requires `java.home`'s real path to equal the exe's home, so a `-Djava.home` override is refused rather than silently honoured — over-strict, never under. Sound.
- *The compilers run in-process.* `javac` (`ToolProvider.getSystemJavaCompiler`), `ecj` (`BatchCompiler.compile`) and `kotlinc` (`new K2JVMCompiler().exec`) all run in the tool JVM — never a spawned JVM or a daemon (confirmed in `Compilers.java`). So part 4's one process check covers every compile; there is no out-of-process compiler whose image escapes it.
- *`--patch-module`/boot-class-path/agents on the tool JVM* are refused by L38.4 during extraction (ir-spec L828: "Agents of every form, boot-class-path additions, module and patch options … also fail it", read from `getInputArguments()`), and part 4's image-bytes check covers the home. The plan's sentence — "L38.4 refuses an extra input argument of the tool JVM during extraction, but no input argument chooses its image" — is accurate.
- *`LD_PRELOAD`* is a stated trust-boundary exclusion (15.9; ir-spec L828 names it the host's trusted JVM): a preloaded library is "like an edited jar of the tool, which the user owns". A user who can set `LD_PRELOAD` on the tool can edit the tool's jar, so it adds nothing; part 4 does not and need not close it. Consistent.
- *The reading against item 8.* The bullet puts a document written on another JVM outside the claim and makes the tool stop before writing one; "a build of Achates from before that check" is one example, not a widening. It does not narrow below item 8 (another platform's build and another install are refused until a person adds the hash, which is 15.1 (c)'s stated cost). No reading found that disagrees with 15.7's item 8.

### (d) N19, N20, and the class-path narrowing

The brief: a reading that puts inside A an execution that disagrees with the model, or a false statement.

- **N19** (attach off keeps out another process only; in-JVM code can still start a recording or bind a native method; the harness's code does neither by its tests; a fixture's own code is the deferred census's). I found no false statement. An execution during which a recording is on is **outside A** by item 1 / *The Flight Recorder*, whether or not the harness notices it, so the deferred census leaves no execution falsely inside A — it leaves one possibly un-refused, which is sound because the model is not claimed for it. The in-process JFR start the second opinion measured (a class initializer under the worker's options) is exactly such an outside-A execution. Sound.
- **N20** (the second way can add scope on arguments the pinned JVM cannot build). Sound. The pinned JVM makes no `byte[]` of length `Integer.MAX_VALUE − 1` or more (measured, round 9's appendix), and the JVMS sets no such limit; on another JVM that holds one, `len(byte[] a)` is `aload_0; arraylength; ireturn` — no call, no class dependency beyond the array class the JVM makes, so the second way's conditions hold and `arraylength` returns the length (a valid `int`), which the model gives. It agrees. The claim that v2 already admitted this (an implementation of SE 21, every condition on the execution) is right, so it is no change of meaning.
- **The class-path narrowing** (O1 → *Every other option and system property*). A narrowing puts more outside A, never inside, so it admits no wrong execution. The one empirical claim — "no method that v0.1 models reads [`java.class.path`]" — is true: the modeled set (`Math` abs/min/max, `Integer`/`Long` bit operations, `Arrays` fill/copyOf, `System.arraycopy`) reads no system property. The two bullets are consistent, not contradictory: in an evidence run the run's class path equals the reference's (the evidence's), so a `java.class.path` read agrees and is inside A; in a user deployment the paths differ, so it is outside A.

### (e) 15.7's eight items and 15.8's list

Checked against the text. Item 6 ("Round 9, named: the class path …") matches *Every other option*. Item 8 (a document written on another JVM) matches `soundness.md` section 1's new bullet and part 4. Item 5's round-9 addition (the `Integer.MAX_VALUE − 1` array) matches *What they rest on, and what they cover*. The introduction's qualification — on another JVM the first way can keep an agreeing execution inside A, so "v4 puts each outside" is not unconditional there — matches item 5 (ii). 15.8's list (eight items with the qualification; M6-P1-f1 parts 1 to 4 merge first and recompute every differential, evidence, conformance and extraction result and the tool-JDK compiles once; `achates` refuses to extract or start an evidence JVM on any image but the pinned one) matches the plan's part 4 cost and the decisions. No mismatch between the summary's claims and the text.

## 5. Observations (nothing the claim rests on; for the person and the builder)

- **O1. `ecj`'s and `kotlinc`'s compile keys name their own tool version, not the JDK.** `Compilers.version` returns `"ecj " + ecjVersion()` and `"kotlinc " + kotlincVersion()`, where only `"javac " + Runtime.version()` names the tool JDK. Both compilers read the tool JDK's class library (ecj reads `lib/ct.sym` for `--release 21`; kotlinc resolves `java.*` against the running JVM's JDK, run in-process with no `-jdk-home`), so part 4 must add the checked hash to their keys "as the census finds". The subtlety: the "each key that names a JDK" test (part 3) reaches ecj and kotlinc **only after** that addition — before it, their keys name `ecjVersion()`/`kotlincVersion()`, which a "find the JDK label in a key" census would not flag. If the census misses either, a second person-added image (another platform's build of the pinned JDK) could cross-replay its compiles, and no test would catch it. This is store identity across two legitimately-pinned images, not a soundness hole (the image is byte-checked before any compile, and the differential run executes the real class files), so it is an observation; but the census step for ecj and kotlinc should be named concretely (they read `ct.sym` / the JDK's `java.*`), not left to "as the census finds".
- **O2. The immutability rule's conditions are namespace-relative.** "belongs to root (uid 0)", "effective uid not 0" and "`CapEff` zero" are all read in the tool process's user namespace. The rule is sound only when the check runs in the initial user namespace, or on a machine where an unprivileged user cannot remap uids. This container satisfies that three ways (seccomp blocks `unshare`; `newuidmap` is absent so the `/etc/subuid` range is unusable; the euid/capability conditions catch a single-mapping userns anyway), so the rule holds here. But the text states the three conditions without the "initial namespace / no subuid mapping" assumption they rest on. On a host with unprivileged user namespaces and a configured subuid range plus `newuidmap` (the default on many desktop distributions and in rootless-container setups), a caller could present a writable image whose files `stat` as root to a non-root, zero-capability process. The person may want the rule, or M6-P1-f1's note, to say that the check assumes the initial user namespace (or to read the real on-disk uids, e.g. via a path the attacker cannot reparent).
- **O3. The evidence JVM's dynamic-link closure lies outside the checked home.** `libjvm.so` links `libdl`, `libpthread`, `librt`, `libm`, `libc` and `ld-linux` from `/usr/lib/x86_64-linux-gnu`, outside the JDK home the rule checks. A non-root user cannot swap them here (root-owned, their directories not writable by uid 1000) and cannot preload (`LD_PRELOAD`/`LD_LIBRARY_PATH` are blocked by the clean environment), so the JVM's behaviour is as immutable as its home in this container. But "an image that cannot change" is, strictly, the JDK home; the JVM's behaviour also rests on these system libraries, whose integrity the check does not verify and which the promise covers only under the "same trust as the machine that runs the tests" posture (15.9). Worth one sentence that the immutability guarantee is the JDK home's, resting on the OS for the rest.
- **O4. "Nor does another process reach it while it runs" rests on the OS's ptrace restriction.** Turning the attach mechanism off closes `jcmd`; it does not close `ptrace`. A same-uid process can `PTRACE_ATTACH` and write the heap or a frame; this container restricts it to descendants (`yama/ptrace_scope = 1`), so an unrelated attacker process cannot, but under `ptrace_scope = 0` it could. The claim is backstopped either way: an execution a debugger reaches to write a frame or the heap is outside A by *Nothing outside the JVMS*, which `soundness.md` section 7 lists as something no test meets. So the sentence overstates slightly what the *launch* establishes, while the *claim* is safe. A note that the launch's "no other process reaches it" assumes a restricted-ptrace host, with the standing condition carrying the rest, would be exact.

## 6. For the person

- **My round-8 observations O1 to O5 are placed** as 15.6 and 15.2 say (§1).
- **One finding, F1** (§3): the immutability rule's clause "each … link … has no write bit for its group or for others" is false of every Linux symlink (mode always `0777`, unchangeable); the pinned home has 205 root-owned symlinks, so a literal check refuses the pinned image and starts no evidence JVM. It is a refuse-too-much bug, not a soundness hole, but it stops the pipeline on the real image and should be fixed before M6-P1-f1 is built, with an explicit symlink carve-out (judge a link by its owner, its containing directory and its resolved target, not by its own mode bits). The promise §5 sentence needs no change; only the mechanization does.
- **No other finding.** I found no route, with the user's rights, to run other bytes in an evidence JVM (§4(a)); the key enumeration is complete and the red plants are genuinely red (§4(b)); part 4 plus L38.4 close the tool-JVM routes I tried (§4(c)); N19, N20 and the class-path narrowing are each sound (§4(d)); the summary's 15.7/15.8 match the text (§4(e)).
- **Four observations, none holding the round** (§5): the ecj/kotlinc compile keys and the census that must name them (O1); the namespace-relativity of the root/euid/capability rule (O2); the dynamic-link closure outside the checked home (O3); the ptrace route the launch does not close, backstopped by a standing condition (O4).
- The disposition is yours.

## Appendix: the probes

`build/p1-r9-review/` (git-ignored), on the pinned JDK (`openjdk 21.0.12.1`, Temurin `21.0.12.1+1`), each in about a second, in `env -i LANG=C.UTF-8 TZ=UTC`. No probe ran `achates`.

**The home's writable entries (F1).**
```
find /opt/java/openjdk \( -perm -g+w -o -perm -o+w \) | wc -l       205
find … \( -perm -g+w -o -perm -o+w \) -type l | wc -l               205
find … \( -perm -g+w -o -perm -o+w \) ! -type l | wc -l               0
stat -c '%a %F %u %N' legal/jdk.compiler/LICENSE   777 'symbolic link' 0  '… -> ../java.base/LICENSE'
chmod 755 <symlink>                                Operation not permitted; lstat mode stays 777
symlink targets escaping the home (readlink -f)      0
find /opt/java/openjdk \( -perm -g+w -o -perm -o+w \) ! -type l      (none)   # the real non-link files are clean
```

**The namespace posture (O2).**
```
unshare -U true / unshare -r id / unshare -m true    unshare failed: Operation not permitted
/proc/self/status Seccomp                            2 (filter), 1 filter
newuidmap / newgidmap                                not present (only /usr/bin/unshare)
/etc/subuid, /etc/subgid                             agent:100000:65536
id ; CapEff                                          uid=1000(agent) ; 0000000000000000
```

**The shared libraries outside the home (O3), and ptrace (O4).**
```
ldd lib/server/libjvm.so   libdl, libpthread, librt, libm, libc, ld-linux  → /usr/lib/x86_64-linux-gnu (root:root, dirs not writable by uid 1000)
kernel/yama/ptrace_scope    1
```

**The process's image under `-Djava.home` (part 4, §4(c)); the longest `byte[]` (N20, §4(d))** — as the summary's section 15 appendix records (`exe=/opt/java/openjdk/bin/java` under `-Djava.home=/NONEXISTENT/img`; `byte[]` of `Integer.MAX_VALUE − 1` fails "Requested array size exceeds VM limit"), reproduced here.
