status: approved

# M6-T2d — review, round 4 (reviewer, 2026-10-20): approved

Round 4 was allowed by the person after **rejected (three rounds)**, to the operator, 2026-10-20 about 05:20 -0700 (R10 (c)).
**Branch** `M6-T2d` at `bc299e7e`: the F7 repair `13661b3e`, the request `ef331794`, `main` (`afb69cb3`) merged in `0528fb6e`, rule 5's
reading `d05a0e81`, the lane-T gate recorded in `bc299e7e`. **The gate is recorded green on lane T on the branch's head.** STATUS.md
has the line "M6-T2d · gate green on lane T; round 4 next", and one `make gate` on `d05a0e81` passed: exit 0, `total ok`, W646.0/1800 s,
judged 1974.8/2400 CPU s, review/M6-T2d and review/M5-T2d ok in its table. The head commit adds only records (STATUS.md, `docs/notes/`,
`docs/runs/M6.md`, this file). Diff range `main...M6-T2d`, repair range `0b4e5632..13661b3e`. Lane T (cores 0, 2, 4, 6).

**The property** is the one from rounds 2 and 3. Each edge is resolved as the pinned JVM's application loader resolves it. Each class
of the jar that G reads (the nest host that a private call's access asks for included) is one that the pinned JVM derives and links.
So an admitted K row's call enters no code that the listing does not show, and ends in no `Error` (E3 item 3 and its step-2 nest
note, KU3). The review facts of rounds 1 and 2 also stand.

**The repair, read against round 3's statement (`fix-F7` as the form).** It holds. `ClosureListing.nestHost` reads the host's
header, then calls `image.linkJarClass(host.name())`, then checks the host's own `NestHost`, its package and its `NestMembers`. This
is `fix-F7`'s line in `fix-F7`'s place, with a different comment: the plant `revert-F7`, which removes the two lines, gives back round
3's `ClosureListing.java` byte for byte.
- `memberAccessible` asks `nestHost` for both the owner and the caller, so the hosts of both nestmates are linked, as HotSpot
  resolves both (`has_nestmate_access_to`).
- A host that the pinned JVM cannot derive and link stops the render through `JarLinker`'s existing `IOException`. On the JVM such
  a class is its own host, so the access fails (JVMS 5.4.4). Stopping is the sound direction.
- An image host does not go through `linkJarClass`. A jar class's image host fails `samePackage` and stops, as before.
- The branch's own diff against `main` differs from round 3's by those two lines alone. Paths: `frontend`, `mutation`, `scripts`,
  `docs/jdk-model-closure.txt`, `docs/ir-spec.md`, `docs/promise`, `lean`, `conformance`; compared without index and hunk lines.
- No trusted path, no `docs/promise/**`, no golden and no new `assumes` word. `docs/jdk-model-closure.txt` keeps its bytes (the
  pinned jar has no nest attribute).

**Runs** (alone, lane T, 1-minute load 0.3 to 5.2 on 4 cores). The root command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` ran first (exit 0, everything up to date, so the install is the
head's).
- `review/M6-T2d` as committed in round 3: **212 ok, 0 FAIL** (W14.0 s, 18.3 CPU s). Compared with round 3's 214 lines on
  `16576d5c`, keyed on their first 90 characters:
  - F7's 4 FAIL lines clear. On `nest-host-version` and `nest-host-final-super`, both readings stop, and the listing does not
    admit the row.
  - The 2 reach comparisons of those plants are no longer made, because the branch stops on them.
  - Nothing else moved. In full text, the only other change is the JVM's unnamed-module hash in one message of
    `edge-unexported-super`.
  - The control `nest-host` is still admitted, with `cmp6d` in its closure, and the JVM returns `-1`.
  - This matches the builder's account.
- `review/M5-T2d`: **568 ok, 0 FAIL** (W2.9 s, 3.6 CPU s), the same 568 lines as round 3.
- `run.sh --deep`: **217 ok, 0 FAIL** (W19.9 s, 24.9 CPU s), with the same accounting against round 3's deep run. The jar's 6,769
  statics give equal readings, and none stops.
- `tools/plants.sh` on the repaired sources (by hand, W5 min 58 s, exit 0). Each of the 18 power plants still shows FAIL lines, and
  so do `revert-F1` to `revert-F5` (12, 2, 1, 1, 3). `revert-F6` shows 22: with no jar class linked, F7's 4 lines fail as well.
  The new `revert-F7` shows 4.

**Findings (round 4): none.** F1 to F7 are repaired. Round 3's notes R3-N1 and R3-N2, and round 2's wording item (N12, KU3 and
M6-T2a's 7.2 to twenty roots, 104 methods of 24 classes; it must land before M6-T2a merges), stay notes for the architect.

**What else held** (tried, no finding):
- *A host that derives but does not link.* For example, a host with a method that does not verify: the JVM's host resolution only
  loads it, so the access passes, but the branch stops. Same for a host with a `NestHost` of its own (HotSpot checks only the
  host's package and its `NestMembers`). Each is the sound direction, and no class of the pinned jar has a nest attribute.
- *A private call within one class whose `NestHost` fails.* HotSpot grants same-class access without resolving the host, and the
  branch stops. Also the sound direction.
- *A host in another package, in a boot-layer package, or in `java/`.* Its header or `samePackage` stops, as before the repair.
- *A host whose superclass is a nestmate.* The JVM and `JarLinker` load the same chain from the same bytes, so the two agree.
- *`NestMembers` compared by name.* HotSpot 21 resolves a matching entry only to compare classes of one loader, so no loader
  difference can arise.

**The set after round 4** (`tests/fixtures/review/M6-T2d/`). No check changed. `tools/plants.py` adds `revert-F7` and leaves
`fix-F7` (which applies to `16576d5c` only) out of `--list`. `README.md` records round 4.

**Gate.** The reviewer did not rerun it. The builder's lane-T gate on `d05a0e81` is green (above). This commit changes only the
set's by-hand plant list and README, this file and STATUS.md.

**Verdict: approved.** F7 is repaired as stated; both sets pass alone; no new finding.

---

# M6-T2d — round 4 requested

Builder, 2026-10-20. The person allowed this round after **rejected
(three rounds)**, to the operator, **2026-10-20 about 05:20 -0700**,
under **R10 (c)**, as supplied in this continuation instruction.
Round 3 is retained below (`0b4e5632a`), together with rounds 1 and 2.

**Diff range:** `main...M6-T2d`. **F7 repair commit:** `13661b3ef`;
repair range `0b4e5632a..13661b3ef`. The change implements
`plan/M6-tasks.md`, M6-T2d and KU3; `plan/M5-tasks.md`, E3 item 3
and its step-2 nest-access note; and the round-3 review's F7 repair
(JVMS 5.4.4 and 5.4.3.1 as read there).

**F7:** `ClosureListing.nestHost` now asks the existing jar linker to
link each named host immediately after reading its header. A host
that the pinned JVM cannot derive and link stops the render through
the existing failure path. The reviewer's `fix-F7` was read as the
form; this code was written independently. No review set, fixture,
comparison, trusted path, promise text or listing bytes changed.
R3-N1, R3-N2 and round 2's wording item remain architect notes.

**Validation on L1 (cores 8,10), in the foreground:**

- Module acceptance passed: `:frontend:jdkclosure:test`, CLI closure
  tests, convention-selected gate tests and `:frontend:cli:installDist`.
- Unchanged `review/M6-T2d` alone: **212 ok, 0 FAIL**. The baseline
  was 210 ok, 4 FAIL. All four F7 failures clear; 208 prior passing
  checks retain their result. The set's existing stop condition omits
  two reach comparisons for the now-stopping F7 plants; nothing else
  moves. The valid `nest-host` control still passes.
- Unchanged `review/M5-T2d` alone: **568 ok, 0 FAIL**, the same check
  lines as before.
- Two fresh renders equal each other and the committed listing;
  `jdk-closure --check` passes, 49 roots.
- Required root Gradle command, explicit `make t0` and the repair
  commit's ordinary hook all passed. No known native-trace stop.

Commands, timings and comparison accounting:
`docs/notes/m6-t2d-round4.md`. STATUS closes the human entry with the
same allowance citation. No gate ran on L1.

**Lane-T gate before round 4:** one foreground `make gate` on
**`d05a0e81c106bb8ce657cfff8f1b16c122460bea`**, after main
`afb69cb3e` merged cleanly as `0528fb6e8` and rule 5's STATUS
reading was committed separately as `d05a0e81c` (required root
Gradle command and T0 passed). **PASS, exit 0, total ok**:
all **130 check rows / 107 review sets ok**, 24 memoized.
W646.0/1800 s, C1974.8 CPU s, f1.00, judged1974.8/2400 CPU s,
Q4/1. Wall exceeded 600 s; judged CPU stayed within its share.
No cap failure, cancellation, limit end or rerun. The fresh 49-root
listing equals the committed bytes; unchanged `review/M6-T2d`
**212 ok, 0 FAIL**, unchanged `review/M5-T2d` **568 ok, 0 FAIL**.
No known native-trace stop. Table, output and resources:
`docs/notes/m6-t2d-round4-lane-t.md` and `docs/runs/M6.md`.
The task stays **gate green on lane T; round 4 next** under Tasks
in progress, by the specific continuation instruction. The result
commit changes records only. Earlier gate tables below belong to
the earlier repairs, before F7; rounds 1 to 3 remain intact.

---

# M6-T2d — review, round 3 (reviewer, 2026-10-20): rejected (three rounds)

**Branch** `M6-T2d` at `16576d5c` (the repairs `4b4bbba1`, the request `bcbfcfd6`, `main` merged in `e2739073`, rule 5's reading
`7069ebb6`, the lane-T gate recorded in `16576d5c`). The gate is recorded green on lane T on the branch's head: STATUS.md's line
"gate green on lane T; round 3 next", one `make gate` on `7069ebb6` PASS (the head adds only its record). Diff range `main...M6-T2d`,
repair range `bf48e006..4b4bbba1`. Untrusted paths only (`frontend/jdkclosure`, `mutation/reflective-sites.tsv`, docs); no trusted
path, no `docs/promise/**`, no golden, no new `assumes` word; `docs/jdk-model-closure.txt` keeps its bytes since round 2. Lane T
(cores 0, 2, 4, 6).

**The property** is round 2's: each edge resolved as the pinned JVM's application loader resolves it, and each class of the jar that
G reads being one that the pinned JVM derives and links, so that an admitted K row's call enters no code the listing does not show
and ends in no `Error` (E3 item 3, KU3); and the review facts of rounds 1 and 2.

**The repairs, read against round 2's statements (`fix-F5` and `fix-F6` as the form).** Both hold for what they name.
- *F5.* `JdkImage.header` reads a name that `jrt:/` lacks from the jar only when no module of the CLI's boot layer holds its package
  and it is not in `java/` (`JarLinker.allowsJarClass`), as `fix-F5`; `JarLinker` asks a boot-layer package of its parent alone.
  `split-package`, `split-java` and `java-package` stop; the control `jar-package` is admitted and the JVM returns `-1`. The CLI's
  launcher adds no JVM option (`DEFAULT_JVM_OPTS=""`), so its boot layer is the default graph of a class-path program; a boot-layer
  module of the application loader (`jdk.compiler`, `jdk.jshell`, `jdk.jartool`) is reached through the platform parent as the
  application loader reaches it (probed by hand); `jdk/incubator/vector` stays the jar's, as on the JVM (N10).
- *F6.* `JarLinker` is `fix-F6`'s loader (the platform loader as parent, boot-layer packages from it alone, then the parent, then
  the root-entry bytes that `KotlinJar` hashed and parsed) and links by `Class.forName(name, false, linker).getDeclaredMethods()`; a
  `LinkageError`, `SecurityException` or `ClassNotFoundException` stops the render. It is called where `fix-F6` calls it: for the owner
  of each closure method (a root's owner, each target's declaring class) and each edge's symbolic class. The nine plants stop. Two
  differences from the JVM, both in the sound direction: the symbolic class is linked where the JVM only derives it, and
  `getDeclaredMethods()` loads the classes of every declared method's descriptor and `throws` list. At the pin no byte moves
  (`--deep`: the jar's 6,769 statics in 108 batches, both readings equal, none stops).

**Runs** (alone, lane T, 1-minute load 2.4 to 5.7 on 4 cores).
- `review/M6-T2d` as committed in round 2: **200 ok, 0 FAIL** (W12.8 s, 17.0 CPU s). Against round 2's 212 lines on `6b20137b`
  (keyed on their first 90 characters): the 27 FAIL lines clear (24 now ok; 3 were reach comparisons that the set no longer makes,
  because the branch now stops on their plants), 9 ok reach comparisons are no longer made for the same reason, and nothing else
  moved. This matches the builder's account.
- `review/M5-T2d`: **568 ok, 0 FAIL** (W3.5 s, 3.6 CPU s), the same 568 lines as round 2.
- `tools/plants.sh` on the repaired sources (by hand, W5 min 46 s): each of the 18 power plants and `revert-F1` to `revert-F4`
  (12, 2, 1, 1) still shows FAIL lines. The new `revert-F5` (both places undone) shows 3 (`split-package`'s; the linker alone still
  refuses a new `java/` class, as `defineClass` does), and `revert-F6` shows 18.

**Finding (round 3).** It is FAIL lines of `review/M6-T2d` on `16576d5c`, on a changed pin, as F2 to F6 were; the pinned jar has no
nest attribute (all 52.0).

- **F7: the nest host that G reads for a private call is never derived** (plants `nest-host-version` and `nest-host-final-super`,
  two lines each; control `nest-host`). `ClosureListing.memberAccessible` grants a private member by `nestHost()`, which reads the
  `NestHost` that a 55.0 class names and that host's `NestMembers`. The repair derives and links a root's owner, each target's
  declaring class and each edge's symbolic class, and the host is none of these. JVMS 21 §5.4.4, as `docs/notes/nestmates.md` reads
  it, resolves the host (5.4.3.1), and if resolution fails the class is its own nest host.
  The plant: `UInt` and `UnsignedKt` (55.0) name a new class of the jar, `kotlin/Host6d`, as `NestHost`, `Host6d` lists both, and
  `uintCompare` first calls `UInt`'s new private static `cmp6d(II)I`. The listing admits the row with `kotlin/UInt#cmp6d(II)I in-G`.
  The pinned JVM, running `review6d.Call6d`'s `invokestatic`, throws `IllegalAccessError: class kotlin.UnsignedKt tried to access
  private method 'int kotlin.UInt.cmp6d(int, int)'` in both plants:
  - where `Host6d` is 66.0, the message adds "Nest host resolution of kotlin.UnsignedKt with host kotlin/Host6d failed:
    java.lang.UnsupportedClassVersionError", and the same for `kotlin.UInt`;
  - where `Host6d` extends `Integer`, the same with `IncompatibleClassChangeError: class kotlin.Host6d cannot inherit from final
    class java.lang.Integer`.

  With a 55.0 `Host6d` the JVM returns `-1` and the row is admitted (the control).
  The texts that apply:
  - E3 item 3 (`plan/M5-tasks.md`): "There is no `LinkageError`: the render resolves every `invokestatic` of the closure in the
    image, and stops on one that it cannot resolve", and "no admitted row throws an `Error` there".
  - E3's step-2 note: "Private access includes validated reciprocal nest metadata"; R2-N4: "An invalid or missing nest host stops".
  - KU3: "No model throws an `Error`, and E3's `Error` check covers the K rows".

  The image's hosts always derive, so E3 never met this case. The run is inside A: the host is named by the library's class files,
  not by lifted code (standing condition 1's "the classes the code names"), as for F6's edges.
  Round 2's statement of F6 named three classes ("its owner, each edge's symbolic class and each target's declaring class") under
  the property's "each class of the jar that G reads". My `fix-F6` named the same three. The builder repaired exactly those, so the
  gap is in that list: F7 is the class the list left out.
  *Repair:* G resolves a nest host of the jar as the JVM does. The pinned JVM must derive it (in `JarLinker`,
  `Class.forName(name, false, linker)`). When it does not, the member is its own host and the private access fails (JVMS 5.4.4), or
  the render stops (the sound direction). `fix-F7` adds `image.linkJarClass(host.name())` after `ClosureListing.nestHost` reads the
  host. It clears F7's 4 lines and adds none, and the pin's bytes are unchanged. Linking is stricter than the JVM's derivation (a host
  that derives but does not verify is a valid host), in the sound direction.

**Notes** (no fixture; numbered R3-N to keep them apart from the plan's N items).
- R3-N1. `JdkImage.header` resolves a name the same way whatever class names it. A name that an image class names could therefore
  fall back to the jar, where the boot or platform loader never reads the jar. At the pinned image this cannot happen: no
  `invokestatic` of the image names a class that `jrt:/` lacks (130,262 in 27,846 classes, a scan by hand), and an image class's
  supertypes and nest hosts are the image's. `Raw6d` resolves by the referring class's loader and agrees on every plant. A new JDK
  pin is a new render.
- R3-N2. The render does not derive or link the reach's classes (L29's four calls, KS4's constructors). 7.2 makes the reach a
  measurement for review ("not a claim that an unrendered changed pin passes"). KS4 keeps the library constructors and
  initializers "under L31/L35's existing assumptions". So if a changed pin's KS4 class failed verification, the listing would show
  it only as a new `kotlin-sha256`. This is for the architect, if KU3's "E3's `Error` check covers the K rows" is meant to reach the
  trusted calls as well.
- Round 2's notes for the architect stand. F1's wording must land before M6-T2a merges: N12 and KU3 ("L29's three calls", "KS4's
  constructor"), and M6-T2a's 7.2 ("eleven roots ... 94 methods of 20 classes", now twenty roots, 104 methods of 24 classes). KU3
  may also want the words that each class of the jar that G reads must derive and link (F6), the nest host included (F7).

**What else held** (tried, no finding):
- A host that derives but does not verify is a valid host on the JVM. A repair that links it stops where the JVM runs, which is
  sound.
- A changed signed entry or a split sealed package is outside A by 2.6's "Held and not claimed".
- The new reflective site in `mutation/reflective-sites.tsv` (`JarLinker.link`, `getDeclaredMethods`) passes the census comparison
  in the builder's lane-T gate.

**The set after round 3** (`tests/fixtures/review/M6-T2d/`, `README.md`):
- Three plants with `Call6d` witnesses: `nest-host`, `nest-host-version` and `nest-host-final-super`. The F7 witness also checks
  that HotSpot names each nestmate's failed host resolution.
- `tools/Raw6d.java` resolves a nest host of the jar by derivation (own host when that fails).
- `tools/plants.py` retires round 2's candidates from `--list` and adds `revert-F5`, `revert-F6` and `fix-F7`.

On `16576d5c`: **214 checks, 210 ok, 4 FAIL** (F7), W13.9 s, 18.0 CPU s alone. `--deep` gives 215 ok and the same 4 FAIL (W17.9 s,
25.7 CPU s). `bash scripts/gate.sh --prove-reads M6-T2d` gives, in the declared world, the same 214 lines as the checkout (exit 1,
as the set fails). `fix-F7` clears 4 lines and adds none.

**Gate.** The reviewer did not rerun it. The builder's lane-T gate on `7069ebb6` is green (W623.5 s, judged 2031.8/2400 CPU s). The
set now fails on the branch by design (F7), as it did after rounds 1 and 2.

**Verdict: rejected (three rounds).** Round 3 was the last. F1 to F6 are repaired; F7 is open, with its repair stated above
(`fix-F7` is one line). Under the reviewer's rule the current version stays, and what follows is the person's to decide.

---

# M6-T2d — round 3 requested (the last)

Builder, 2026-10-20, lane S1 (cores 12–15). Diff range:
`main...M6-T2d`; repair range: `bf48e0062..4b4bbba13`.
Rounds 1 and 2, including their findings and architect notes, are kept below.
Round 3 is the last before **rejected (three rounds)**.

Both round-2 findings are repaired in **`4b4bbba13`**:

- **F5:** `JdkImage.header` refuses jar fallback for an image-missing name
  in any boot-layer module's package or in `java/`. `JarLinker` uses the
  same boot-package ownership when loading dependencies. A missing class
  in such a package stops the render; a package of an image module outside
  the boot layer remains available to the jar.
- **F6:** `KotlinJar` captures the original root-entry bytes it hashes and
  parses. `JarLinker`, with the platform loader as parent, asks the pinned
  JVM to derive and link them using
  `Class.forName(name, false, loader).getDeclaredMethods()`, without
  executing initializers, methods or constant bootstraps. G checks each
  root/method owner, each edge's symbolic owner and each target's declaring
  owner. Derivation, verification or security failure becomes
  `JDK_CLOSURE_UNRESOLVED`. The new reflective site is declared exactly in
  `mutation/reflective-sites.tsv`; the census comparison is unchanged.

Sections implemented: `plan/M6-tasks.md`, KU3, M6-T2d and Every task;
`M6-T2a:docs/ir-spec.md` 2.6 and 7.2; E3; JVMS 5.4.3.1, 5.3.5,
5.5 and 5.4.1 as round 2 states them; PLAN 10.3. The architect's
7.2/N12/KU3 wording follow-ups remain the architect's and are untouched.

Validation: module acceptance passes (32 fast closure tests, two
gate-tagged image tests and CLI closure tests). Two fresh renders equal
each other and the committed 49-root listing byte for byte; `--check`
passes. The unchanged sets run alone: **review/M6-T2d 200 ok, 0 FAIL**;
then **review/M5-T2d 568 ok, 0 FAIL**. All 27 baseline failures clear;
the total falls from 212 because twelve reach comparisons are conditional
on a successful render (nine previously ok, three previously FAIL).
Every other baseline passing check remains passing. No fixture, review
set or comparison changed. The required root Gradle command passed after
registering the new reflection site; explicit T0 and the repair commit's
hook T0 passed. Full results and the initial integration failure:
`docs/notes/m6-t2d-round3.md`.

**Lane-T gate before round 3:** one foreground `make gate` on
**`7069ebb6a79a05769ec0021d6ec7137ef1e8fd1c`**, after main's
`fbc3c8e60` merged without conflict as `e27390738` and rule 5's STATUS
reading was committed separately. **PASS, exit 0, total ok**: all
128 check rows / 105 review sets ok (18 memoized), including unchanged
review/M6-T2d **200 ok, 0 FAIL** and review/M5-T2d **568 ok, 0 FAIL**.
The fresh 49-root listing equals the committed bytes. W623.5/1800 s,
C2031.8 CPU s, f1.00, judged2031.8/2400 CPU s, Q4/1; wall over the
600 s budget, judged CPU within its share; no cap failure, cancellation,
limit end or rerun. Nproc 4, cpuset `0,2,4,6`, nothing timed beside it.
The required foreground root Gradle command and ordinary hook T0 passed
before the gate commit. Table, full log and load readings:
`docs/notes/m6-t2d-round3-lane-t.md`; T1 record: `docs/runs/M6.md`.
STATUS keeps the task in progress with **gate green on lane T; round 3
next**, as the person's continuation instruction requires. This request
remains round 3, the last; the earlier reviews below retain their bytes.

---

# M6-T2d — review, round 2 (reviewer, 2026-10-20): rejected

**Branch** `M6-T2d` at `6b20137b` (the repairs `57b40d48`, the request `8117f4ba`, `main` merged in `e4654d8a`, the lane-T gate
recorded in `6b20137b`); diff range `main...M6-T2d`, repair range `92d4f9d9..57b40d48`. Untrusted paths only (`frontend/jdkclosure`,
`frontend/cli`'s tests, `scripts/gate.sh`, docs); no trusted path, no `docs/promise/**`, no golden, no new `assumes` word. Lane S1.

**The property** (round 1's, with round 2's reading of KU3's "the class path as the JVM reads it" and E3's error rule). The listing
adds exactly KU1's seven J rows to the image's root set and the seven K rows as a second root set, each edge resolved as the pinned
JVM's application loader resolves it (a package of a module of the boot layer from that module alone, then the jar's root entries;
JVMS 5.4.4's access), each class of the jar that G reads being one that the pinned JVM derives and links (JVMS 5.3.5, 5.4.1), E3's
grammar unchanged, so that an admitted K row's call enters no code the listing does not show and ends in no `Error`; and it renders,
for review, the K rows' owners and flags, the jar's packages and CP1 to CP4 facts, the K rows' initializer counts and the reach of
every trusted call with its census, so that a changed pin shows in each.

**The repairs, read against round 1's statements, KU1's rows (M6-T2a's step 0) and M6-T2a's text.** Each holds.
- *F1.* `ModelRoots.reach()` is the seven K rows, L29's four signatures and the nine `()V`/`(String)V` constructors that the pin
  declares in KS4's five classes: twenty roots, equal to what `Probe6d` reads from `docs/ir-spec.md` (unchanged since round 1). The
  reach is 104 methods, 24 classes, 23 initialized, 32 image targets, 26 overrides, 17 constants, 0 dynamic sites, 0 reflective
  loaders, equal to the reviewer's walk; the JDI windows `reach-*` see the JVM enter only listed methods; the listing's other lines
  keep their bytes (the 49 verdicts and G closures). KU1's fourteen rows are unchanged. The KS4 roots are the text's five classes
  with the pin's constructors written out: a changed pin that drops one stops the render (`method absent`), loud; one that adds an
  L35 constructor to a modeled class adds a trusted method that is not a root, but KS4 models the class only when that constructor
  has L35's trivial code, so it can only call its superclass's constructor. Whether the roots follow KS4's rule or the five
  classes stays the architect's, as round 1 said; M6-T2a's 7.2 still says "eleven roots ... 94 methods of 20 classes" (and N12,
  KU3 "L29's three", "KS4's constructor"): that wording follow-up is still open and must land before M6-T2a merges.
- *F2.* `JdkImage.header` keeps no nest attribute below major 55 (`version & 0xffff`). `nest52` stops in both readings and the JVM
  throws `IllegalAccessError`; `nest55` is admitted and returns. Tried also: a 52.0 host listing a 55.0 member (the render stops;
  the JVM throws), a 52.0 member naming a 55.0 host (its own nest; the access stops; the JVM throws), a 55.65535 class (55). Where
  the JVM makes a class with an invalid nest host its own host and the branch stops the render, the stop is E3's sound direction
  ("invalid resolution/access stops the render").
- *F3.* An `ldc` of a `CONSTANT_Dynamic` is a dynamic site in the reach and in the initializer facts; `condy` passes.
- *F4.* `loadClass` is matched on the resolved declaring owner as well; `loader-subclass` passes. A survey of `jrt:/` finds that no
  public class of an exported package overrides `loadClass(String)` or `loadClass(String, boolean)` (the accessible subclasses are
  `URLClassLoader`, `SecureClassLoader`, `MLet` and `PrivateMLet`; `MLet.loadClass(String, ClassLoaderRepository)` is another
  method, outside the plan's families), so every spelling that the jar can write resolves to `ClassLoader`'s.

**Runs** (alone, lane S1). Before round 2's additions: `review/M6-T2d` **160 ok, 0 FAIL** (W13.4 s, 19.9 CPU s). F1 to F4's fifteen
lines pass; against round 1's run nothing else moved but `nest52`'s reach comparison, which the set makes only when the branch
renders. `review/M5-T2d` **568 ok** (W4.6 s, 6.0 CPU s), and its 35 plants (`tools/plants.sh`) are all still caught on the repaired
`ClosureListing`. `review/M6-T2d`'s 18 power plants are still caught on the repaired sources (before and after round 2's additions).

**The set after round 2** (`tests/fixtures/review/M6-T2d/`, `README.md`). Thirteen plants with pinned-JVM witnesses (`review6d.Call6d`,
written by `Probe6d`: a `main` whose own `invokestatic` calls `uintCompare(1, 2)`, as a program's call site does), the rules F5 and F6
need in `tools/Raw6d.java` (and a guard for a circular superclass chain, on which it overflowed its stack), and in `tools/plants.py`
`revert-F1` to `revert-F4` (12, 2, 1 and 1 new FAIL lines), `fix-F5`, `fix-F6` and `fix-all2`. On `6b20137b`: **212 checks, 185 ok,
27 FAIL** (F5 and F6), W20.1 s, 27.3 CPU s; `--deep` 190 ok, 27 FAIL (all 6,769 jar statics in 108 batches equal, none stopping,
with `Raw6d` linking every owner), 39.5 CPU s; `bash scripts/gate.sh --prove-reads M6-T2d` gives in the declared world the same 212
lines as the checkout. `tools/plants.sh`: `fix-F5` clears F5's 9 lines and adds none, `fix-F6` clears all 27 (F5's too) and adds
none, `fix-all2` clears all 27 and adds none.

**Findings (round 2).** Each is a defect by the texts on a changed pin, as F2 to F4 were, and each is FAIL lines of `review/M6-T2d`
on `6b20137b`. Neither concerns the pin: every class the 49 roots read resolves and links there.

- **F5 — a jar class in a package of the image's modules is read from the jar** (`plant split-package`, `split-java`,
  `java-package`; three lines each). `JdkImage.header` takes a name that `jrt:/` does not hold from the jar, whatever its package.
  The pinned application loader asks a package of a module of the boot layer from that module alone, never from the class path,
  and `ClassLoader.defineClass` refuses a `java.*` class. So when `uintCompare` first calls `f()I` of a new jar class
  `javax/swing/Foo6d`, its row is **admitted** with `javax/swing/Foo6d#f()I in-G` in its closure, while the pinned JVM throws
  `NoClassDefFoundError: javax/swing/Foo6d` at the call. The same holds for `java/lang/Foo6d`, which the JVM ends in
  `NoClassDefFoundError`, and for `java/foo6d/Foo6d`, which it ends in `SecurityException: Prohibited package name`. The control
  `kotlin/Foo6d` is admitted and the JVM returns `-1`. M6-T2a's 2.6 says that "for a `java.*` class, the source is the JDK image
  even when a class file with that name is on the application class path". KU3 says the class path, "the pinned jar included, is
  read as the JVM's loaders read it", and E3 says "Missing or invalid resolution/access stops the render ... never ... admits a
  row". No standing condition places these runs outside A: the failing resolution is the library's own, not a lifted method's
  (standing condition 1's "The classes the code names").
  *Repair:* a name that the image does not hold is read from the jar only when no module of the boot layer holds its package
  and it is not in `java/`; otherwise the edge is unresolved and the render stops. `fix-F5` does this with `ModuleLayer.boot()`
  in the CLI's JVM, which, like a class-path program, runs with the default module graph. A package of an image module outside
  the boot layer (`jdk.incubator.vector`) is read from the class path by the JVM, and the branch already agrees. F6's loader
  below also repairs F5 within G.
- **F6 — a class of the jar that the pinned JVM does not derive or link counts as defined** (plants `edge-version`, `edge-sealed`,
  `edge-final-super`, `edge-unexported-super`, `edge-circular`, `edge-format`, `edge-verify`, `edge-symbolic` and `root-verify`;
  two lines each). G reads the jar's class files and admits a row whose closure has a class that the pinned JVM refuses. In each
  `edge-*` plant, `uintCompare` first calls `kotlin/Foo6d.f()I`, and the row is admitted. The JVM instead throws
  `UnsupportedClassVersionError` (Foo6d is 66.0), `IncompatibleClassChangeError` (Foo6d implements the sealed `ConstantDesc`, or
  extends the final `Integer`), `IllegalAccessError` (superclass access check failed: `jdk.internal.misc.VM`),
  `ClassCircularityError`, `ClassFormatError` (a method both public and private) or `VerifyError` (another method of Foo6d does
  not verify). In `edge-symbolic`, the call names a 66.0 subclass `kotlin/Sub6d` and the JVM throws
  `UnsupportedClassVersionError`. In `root-verify`, a method of `UnsignedKt` itself does not verify, and the JVM throws
  `VerifyError` at the call. The texts that apply:
  - JVMS 5.4.3.1: resolving a class creates it with the referring class's loader (5.3), and any error there is a resolution error.
  - JVMS 5.3.5: derivation fails on format, version, a superclass or superinterface of the wrong kind, a final, sealed or
    inaccessible supertype, or circularity.
  - JVMS 5.5 and 5.4.1: initialization verifies first.
  - E3: "Failed static resolution/access is a render failure ... There is no blanket exception for `LinkageError`", and its
    conclusion "On executions inside A no admitted row throws an `Error`".
  - KU3: "no model throws an `Error`, and the same E3 Error analysis applies".

  The image's classes are the JDK's own, which the boot loader always derives and does not verify, so E3's analysis never met
  these errors. The jar's classes are derived and verified by the application loader. All of these runs are inside A, except a
  failed derivation of the K row's own class at the lifted call: standing condition 1's "The classes the code names" asks that
  resolution succeed, which places it outside A, so it is not filed (`UnsignedKt` at 66.0, 61.1 or 44.0, or with a sealed, final,
  interface, circular or unexported supertype, was tried: admitted, and the JVM throws). Its *verification* happens at
  initialization, not resolution, so `root-verify` is filed. This withdraws round 1's note N1 into F6. N1's reason (Kotlin fixture
  runs load three of the classes) covers neither the other three owners nor an edge class.
  *Repair:* each class of the jar that G reads for a root (its owner, each edge's symbolic class and each target's declaring class)
  must be one that the pinned JVM derives and links, or the render stops. `fix-F6`: the JVM that runs the render, in a loader that
  reads the jar as the application loader does (F5's packages from their modules, then the jar's root entries), calls
  `Class.forName(name, false, loader).getDeclaredMethods()`. HotSpot links the class before answering, and no initializer,
  method or bootstrap runs. A `LinkageError` or `SecurityException` stops the render (`JDK_CLOSURE_UNRESOLVED`). At the pin it
  changes no byte (`--deep`, with `Raw6d` doing the same, links the owner of every jar static and stops none). A reader that
  applies JVMS 5.3.5, 4.8 and 4.10 itself would also do. *For the architect:* KU3's "the same E3 Error analysis applies" may want
  the words that the jar's classes must also derive and link, which the image's always do.

**Notes** (no fixture).
- N9. The reach dispatches a virtual call to the overrides in the jar's subclasses of the call's owner, followed through jar
  classes only (my `Reach2a` of M6-T2a's step 0 does the same). It also includes the image-method overrides of the jar classes that
  it initializes. A walk that follows subtypes through image classes as well (a jar class under `java.util.AbstractList` or
  `RuntimeException`) renders the same reach at the pin. What neither covers is the caller's object: L29's four calls take any
  reference, and at the pin they only test it for null. A changed pin that called a method on it, or passed it to image code,
  would show as a new image target or method. But the census would not count what a jar override that it selects runs. That is a
  question for the design (the architect's), not a defect of this walk.
- N10. The pinned JVM reads a package of an image module outside the boot layer (`jdk.incubator.vector`) from the class path, and
  the branch agrees. For an image class there whose name the jar also holds, the branch reads the image's class and then stops on
  module access. The JVM would run the jar's copy. The stop is the sound direction.
- N11. KU3's "class path as the JVM reads it" (the r2 note's 30 forms, read alike by `URLClassLoader` and the application loader)
  has no class-path class in a package of a boot-layer module: there the two loaders differ (`URLClassLoader` defines it, the
  application loader never does). For an analysed class, standing condition 1 places the failed resolution outside A, so it is not
  M6-T2g's finding. It is a word for the architect's census of forms.
- Round 1's N2 to N8 stand. N1 is now part of F6.

**What else held** (tried, no finding): a minor version at 52 (52.3) runs and is admitted. A plain jar package (`kotlin/Foo6d`) is
admitted and returns. Under `review/M6-T2d` the 18 round-1 power plants and the 4 reverts each add FAIL lines, and the unchanged
copy has exactly the findings' 27.

**Gate.** Not run: lane S1. The set fails on the branch by design until F5 and F6 are repaired; with `fix-all2` it passes.

**Next.** The builder repairs F5 and F6. `fix-F6`'s loader repairs both within G; `fix-F5` is the reader's rule alone. Then
`docs/jdk-model-closure.txt` keeps its bytes. Round 3 reruns both sets and `tools/plants.sh`, and is the last round before
"rejected (three rounds)". The architect still has F1's wording (N12, KU3, M6-T2a's 7.2).

---

# M6-T2d — round 2 requested

Lane-T gate update, builder, 2026-10-20: `main` at `2e6307c69` merged
without conflict in `e4654d8ab`; rule 5's STATUS reading committed
separately in `c89283723`, after the required root Gradle command passed.
One foreground **`make gate` on `c89283723b81e274fc461c8c2598804c5bd3c40d`
passed, exit 0, total ok**: all 125 check rows / 102 review sets ok,
17 memoized. W615.0/1800 s; C2020.1 CPU s, f1.00 as printed,
judged 2004.1/2400 CPU s, Q4/1. Wall over 600 s, judged CPU within its
share; no cap failure, cancellation, wall-limit end or rerun.
`review/M6-T2d`: 160 ok, 0 FAIL (W11.7, C12.1, judged 10.5 CPU s);
`review/M5-T2d`: 568 ok, 0 FAIL (W8.3, C7.4 CPU s). The 49-root closure
row passes its byte comparison. Lane checks: nproc 4, cpuset 0,2,4,6;
nothing else timed beside it. Table under the task's Tasks in progress
line and in `docs/notes/m6-t2d-lane-t/gate-table.txt`; full record:
`docs/notes/m6-t2d-lane-t.md`. **Gate green on lane T; round 2 next.**

Builder, 2026-10-20, lane S1. Diff range: `main...M6-T2d`;
repair range: `92d4f9d92..57b40d48a`. The original request and complete
round-1 review follow unchanged below.

Each finding is repaired in **`57b40d48a`**:

- **F1:** `ModelRoots.reach()` includes the seven K calls, L29's four
  signatures and KS4's nine declared constructors of five modeled
  classes. The regenerated listing and module assertions show twenty
  roots, 104 methods and 24 classes. Only the listing's reach facts move;
  its 49 root verdicts and G closures retain their bytes.
- **F2:** `JdkImage.header()` ignores both nest attributes below major
  version 55. The private-call test covers versions 52 and 55; the
  unchanged review's `nest52` stops in both readers and `nest55` admits.
- **F3:** `CONSTANT_Dynamic` loads count as dynamic sites in both the
  reach and initializer facts, using the existing `invokedynamic` count.
  The synthetic reach test and unchanged review's `condy` check pass.
- **F4:** reflective-loader detection also checks the resolved declaring
  owner of `loadClass`, retaining the symbolic spelling in the fact and
  deduplicating it. The synthetic `SecureClassLoader` call and unchanged
  review's `loader-subclass` check pass.

Sections implemented: `plan/M6-tasks.md`, "Task 2: the design" (KU1–KU3,
N12), "M6-T2d" and "Every task"; `M6-T2a:docs/ir-spec.md` 7.2 (the
fourteen exact descriptors and second root set), this branch's L29 and
KS4/L35 (the trusted calls); E3/G in `docs/notes/m5-jdk-closure-step2.md`;
JVMS 4.7's nest-attribute version rule and 5.4.4's access; PLAN 10.3.
The architect's F1 wording follow-up in N12/KU3 and the unsigned text's
7.2 remains recorded; no trusted text or governance path is edited here.

Validation: module acceptance passed (29 fast closure tests, two
gate-tagged image tests and CLI closure tests); two renders byte-equal
and `jdk-closure --check` passed. Then the unchanged sets alone:
**review/M6-T2d 160 ok, 0 FAIL**, **review/M5-T2d 568 ok, 0 FAIL**. The
M6 total is one lower than round 1 because the set skips `nest52`'s reach
comparison after its now-correct stop; all finding checks pass and no
other check fails. No fixture, set or comparison changed. The required
foreground root Gradle command passed before the repair commit; explicit
T0 and that commit's hook passed. The final foreground root command and
T0 precede this request's commit as the lane instruction requires.

Record: `docs/notes/m6-t2d-round2.md`. **No gate on S1**, per the person;
ready for the lane-T gate, with round 2 next. The task remains in progress.

---

# M6-T2d — review request

Diff range: `main...M6-T2d` (the builder's commits `a6f59d0c` and `240172a9`).

What it holds: `frontend/jdkclosure` (KU1's seven J rows in the image's root set, `ModelRoots.unsignedJdk()`; the pinned
`kotlin-stdlib` jar as a second root set with the seven K rows, `JdkImage.withKotlin`, `KotlinJar`; the review facts:
`kotlin-*` jar facts, `kotlin-initializer` facts, the `reach` walk of `KotlinReach`), `frontend/cli`'s `jdk-closure` (the jar from
`Compilers.kotlinStdlib()`, its `Implementation-Version` against `[kotlin].kotlinc`), the committed listing
`docs/jdk-model-closure.txt` (format 3, 49 roots), the gate's row `JDK/Kotlin model closure (49 roots)` and its key
(`jdk_closure_tree` hashes the installed jar too, with five self-test cases), `docs/testing.md` section 7, and the note
`docs/notes/m6-unsigned-closure.md`.

Sections the change implements: `plan/M6-tasks.md`, "Task 2: the design" (KU1's fourteen descriptors; KU2's "the listing renders the
row `public static` in the owner that the call names"; KU3's second root set and trusted names; N12, the reach) and "M6-T2d";
`docs/ir-spec.md` 7.2 on branch `M6-T2a` (KU1, KU3, "At each pin the listing renders ..."); E3 and G of M5 (`docs/notes/m5-jdk-closure-step2.md`);
L29 and KS4 of `docs/ir-spec.md` on this branch (the trusted calls); JVMS 4.7, 5.3, 5.4.3, 5.4.4, 5.5.

The request was the operator's (2026-10-20); this file did not exist on the branch, and the reviewer wrote it.

## Review, round 1 (reviewer, 2026-10-20): rejected

**Branch** `M6-T2d` at `240172a9`. Untrusted paths only (`frontend/jdkclosure`, `frontend/cli`, `scripts/gate.sh`, docs); no trusted
path, no `docs/promise/**`, no golden, no `assumes` word in the range. The listing is an evidence renderer: it activates nothing.

**The property.** The listing adds exactly KU1's seven J rows to the image's root set and exactly the seven K rows as a second root set,
each edge resolved as the pinned JVM resolves it (a jar class's name in the image first, then in the jar's root entries; JVMS 5.4.4's
access, a jar class being in the unnamed module), with E3's grammar unchanged, so that an admitted K row's call enters no code the listing
does not show and ends in no `Error`; and it renders, for review, each K row's owner and flags, the jar's packages and facts under CP1 to
CP4, each K row's initializers' string, class and dynamic constants, and the reach of every call whose pinned code a model stands for
(KU3's trusted names) with its counts of reflective loaders and dynamic sites, so that a changed pin shows in each (N12).

**The sets.**
- **`tests/fixtures/review/M6-T2d/`** (new; `run.sh`, about 17 CPU s alone; `--deep` about 29 CPU s; `reads`: `cli`,
  `docs/ir-spec.md`, `docs/jdk-model-closure.txt`; `bash scripts/gate.sh --prove-reads M6-T2d` gives in the declared world the same
  146 ok and 15 FAIL lines as in the checkout). On the branch: **161 checks, 146 ok, 15 FAIL** (the four findings). `README.md` has
  the files: `tools/Raw6d.java` (the second reading of G with the jar: review/M5-T2d's raw-bytes `Raw2d` extended by the application
  loader's resolution, the unnamed module's access and JVMS 4.7's version rule for the nest attributes), `tools/Facts6d.java` (the jar's
  facts from its own central directory, the initializers' counts, the reach walk), `tools/Probe6d.java` (texts; the pinned render
  against both readings; a JDI witness of the pinned JVM with the jar on its application class path; 18 planted copies of the jar, four
  of them also run by a child JVM), `probes/`, and `tools/plants.{py,sh}` (by hand).
- **`tests/fixtures/review/M5-T2d/`** brought to this listing, as the builder's note asked: `Probe2d` writes KU1's J rows out from the
  text and judges the 42 image rows as it judged the 35 (36 admitted; the JVM runs each J row under JDI), `Raw2d` prints format 3, the
  power checks find their rows by name; `want` 540 to 568. On the branch: **568 ok**; `--deep` 569 ok (31,661 image statics, 528 of 534
  batches equal and 179 roots stopping in both, as at M5); `--prove-reads M5-T2d` passes; its 35 plants (`tools/plants.sh`) run again
  on the branch's `ClosureListing.java`: each is still caught, the unchanged copy passes.

**What held** (tried, no finding):
- *The rows.* `ModelRoots.unsignedJdk()` and `ModelRoots.kotlin()` are KU1's fourteen descriptors written out from the text; `all()` is
  E1's 35 and the seven J rows, distinct, no K row; no pattern. The CLI renders 49 roots. Rows 01, 02, 05, 08, 10, 11, 14 (the J rows)
  are admitted and equal the second reading byte for byte; the six range fills stay blocked at `rangeCheck`'s instruction 4. The K rows
  (42 to 48) are each in their own owner, `public static` (`Intrinsics` `0x0021`, the others `0x0031`), every closure method in G, admitted:
  the constructors alone, `uintCompare` with `Intrinsics.compare(II)I`, `ulongCompare` with `compare(JJ)I`; their G lines equal `Raw6d`'s.
  The pinned JVM under JDI enters, from the driver or an in-G method of a K row, only closure methods and initializers of initialize
  classes (edge values, all seven rows). `--deep`: all 6,769 static methods of the jar in 108 batches, both readings equal on the 16
  flag bits (note N6).
- *Resolution and access with the jar* (plants): the image before the jar (`image-first`: a jar copy of `javax.swing.SwingUtilities`
  with a body in G is never read; the image's call of `EventQueue.isDispatchThread()` blocks the row); a public class in a package
  `java.base` does not export stops the render (`unexported`); a missing edge stops it (`missing-edge`); a K row with a `getstatic` is
  blocked at instruction 1 (`blocked-k`); at 55.0 nestmates' private access is admitted and the JVM agrees (`nest55`).
- *The jar's facts.* Equal to the reviewer's reading of the central directory: the SHA-256 of the jar the CLI reads, the manifest's three
  attributes, 47 packages, the module descriptor `META-INF/versions/9/module-info.class` alone, 994 classes, no name twice, none
  misnamed (the r2 note's). Planted: a versioned class is shown (`versioned=2`), a `Class-Path` is shown, a class name twice and a
  resource name twice stop (CP3), a misnamed class file stops (CP4).
- *The initializer facts.* Each of the K rows' 16 initialize facts has its `kotlin-initializer` line (34 lines at the pin), each
  line's counts are the reviewer's (zero string, class and dynamic constants at the pin); a planted `ldc` of a string in `UInt.<clinit>`
  is counted.
- *The reach's walk.* From the branch's own eleven roots it equals the reviewer's walk line for line (94 methods, 20 classes, 19
  initialized, 31 image targets, 26 image overrides, 17 constants), on the pin and on every plant that renders (a `getstatic`-only
  initialization, `field-init`, included); the census counts a planted `Class.forName` and a planted `invokedynamic`.
- *The power.* 18 plants of the branch's `frontend/jdkclosure` (`tools/plants.py`: the jar's facts, access, order, initializer facts,
  the walk and census, the tables) each show a FAIL line that the unchanged copy does not.
- *The key* (by hand: `jdk_closure_tree` extracted from `scripts/gate.sh` with `scripts/memo.sh`). It hashes `lib/modules` and the one
  `kotlin-stdlib-*.jar` of the install; that jar's SHA-256 is the `kotlin-sha256` of a fresh `bin/achates jdk-closure`, so the key reads
  the jar the CLI renders. Changed jar bytes move it; a renamed jar with the same bytes keeps it (the render reads bytes; the version check
  reads the manifest inside them); a symlinked jar's target bytes move it; a second `kotlin-stdlib-jdk8-*.jar`, a directory named like
  the jar, no jar and no image each fail it (loud). The install precedes the key in `tier_gate`; `versions.toml` is in the checkout part.
  No case where the key stays while a read input moves.
- *Kotlin facts against kotlinc.* kotlinc 2.4.20 with the fixtures' flags writes the K rows exactly as KU1 says (`UInt.constructor-impl`,
  `Intrinsics.compare` after the mask, `uintCompare`/`ulongCompare` for a range and a loop; `Integer.compareUnsigned` and
  `Long.divideUnsigned` for the J part), and all four L29 calls (`probes/Cast6d.kt`, `--deep`).

**Findings.** Each is a FAIL line of `review/M6-T2d` on `240172a9`; `tools/plants.sh` carries a candidate repair of each, which clears
exactly its lines and adds none (`fix-all` leaves no FAIL but the committed listing's, which a repair re-renders).

- **F1 — the reach leaves out trusted code at the pin** (`texts`, `pinned`, nine `jvm reach-*` lines). The reach renders the plan's
  eleven roots (N12: "the seven K rows, L29's three, KS4's constructor"), written when L29 had three calls and KS4 one constructor. On this
  branch `docs/ir-spec.md` trusts more of the pinned jar: L29 has four exact signatures since M6-T1a's text ("M6 adds one exact row:
  `checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V`", "These four signatures"), which kotlinc writes for `x as IntArray`; and KS4
  models five library exception classes since M6-T4a's text (`NoWhenBranchMatchedException`, `KotlinNothingValueException`,
  `UninitializedPropertyAccessException`, `KotlinNullPointerException`, `kotlin.io.ReadAfterEOFException`), whose constructors of L35's
  two descriptors the jar declares nine times. Under those twenty calls the reach is 104 methods of 24 classes; the listing renders 94 of
  20. The pinned JVM enters each of the ten missing methods (`Intrinsics.checkNotNull(Object, String)`, `throwJavaNpe(String)` and eight
  constructors) when the call runs (JDI). These are exactly the trusted names (KU3) whose census N12 asks for, so a changed pin that
  makes `throwJavaNpe(String)` or a modeled constructor load a class reflectively would show nowhere in the listing.
  *Repair:* `ModelRoots.reach()` holds every trusted call of the texts: the K rows, L29's four signatures, and the constructors `()V` and
  `(Ljava/lang/String;)V` that KS4's modeled classes declare (twenty at the pin; `fix-F1`); the listing is rendered again, and
  `KotlinListingTest` takes the new counts. *For the architect:* N12 and KU3 ("eleven roots", "L29's three calls", "KS4's constructor") and
  M6-T2a's 7.2 sentence ("the complete reach of eleven roots ... 94 methods of 20 classes"), which merges after this task, need the same
  words (twenty roots; 104 methods of 24 classes at the pin); whether KS4's roots are the text's five classes or KS4's rule applied to the
  jar is the architect's choice.
- **F2 — the access rule reads nest attributes in a 52.0 class file** (`plant nest52`, two lines; a changed pin). `JdkImage` keeps
  `NestHost`/`NestMembers` whatever the class file's version, and `ClosureListing.memberAccessible` grants a private member by them. JVMS
  4.7 gives those attributes to version 55.0 and above, and the pinned JVM ignores them below: a jar whose 52.0 `UnsignedKt` names
  `UInt` as nest host (and `UInt` names it back) and whose `uintCompare` calls a new private static `UInt.cmp6d(II)I` gets
  `uintCompare`'s row **admitted**, while the pinned JVM throws `IllegalAccessError` at the call (`threw java.lang.IllegalAccessError:
  class kotlin.UnsignedKt tried to access private method ...`). At 55.0 both admit and the JVM returns (`nest55`). The image is all
  65.0, so only the jar's second root set meets this; the pinned jar is all 52.0 with no nest attribute today. E3's `Error` check is to
  cover the K rows (KU3). *Repair:* a class file below 55.0 is its own nest (`JdkImage.header`: no nest host or members when
  `(version & 0xffff) < 55`; `fix-F2`).
- **F3 — the census reads a dynamic constant as nothing** (`plant condy`; a changed pin). `KotlinReach` records an `ldc` of a `String` or a
  `Type` and an `invokedynamic`, and skips an `ldc` of a `CONSTANT_Dynamic`; so does `initializerFacts`. A 55.0 `Intrinsics` whose
  `throwJavaNpe()` loads a dynamic constant whose bootstrap (a new method of the jar) calls `Class.forName("review6d.Marker2")` leaves
  the counts line equal to the pin's (`invokedynamic=0 reflective-loaders=0`), and neither the bootstrap nor its loader is rendered; the
  pinned JVM, running `checkNotNull(null)`, runs the bootstrap and initializes `Marker2`. N12: "a pin that changes either shows". The
  pinned jar is 52.0, where a dynamic constant cannot occur. *Repair:* report each dynamic constant as a dynamic site, beside
  `invokedynamic` (`fix-F3` adds it to the `invokedynamic` count), and count it in the initializer facts.
- **F4 — the census matches a reflective loader by the spelled owner** (`plant loader-subclass`; a changed pin). `KotlinReach.call`
  compares the call's symbolic owner with `java/lang/ClassLoader`; `((SecureClassLoader) ClassLoader.getSystemClassLoader()).loadClass(name)`
  resolves to `ClassLoader.loadClass(String)` and is not counted (`reflective-loaders=0`), while the pinned JVM loads the named class
  (`-Xlog:class+load`). The other families' owners are final classes or a prefix; `ClassLoader` is the one that a subclass can spell.
  The rule came from the reviewer's own `Reach2a` of M6-T2a's step 0, which the plan cites ("as the set's `tools/Reach2a.java` counts
  them"), and has the same gap. *Repair:* match the resolved declaring method as well as the spelling (`declaring()` already gives it;
  `fix-F4`).

**Notes** (no fixture; for the builder or the architect).
- N1. A class of the jar is verified when the application loader links it (the image's boot classes are not), so a changed pin whose
  K row's owner fails verification in any method would have its row admitted while the JVM throws `VerifyError`. Not filed: every Kotlin
  fixture run loads and verifies `UInt`, `UnsignedKt` and `Intrinsics`, so the gate sees such a pin elsewhere. The text may want a word.
- N2. `KotlinJar` adds the package of a root module descriptor (`<default>`) to the package facts; the pin has none. P2k's set is
  M6-T2g's to fix.
- N3. `KotlinJar` reports a versioned entry whatever `Multi-Release` says (CP1's "whatever the manifest says"); today's lifter index
  reads a non-multi-release jar's `META-INF/versions/` entries as root classes. M6-T2g's.
- N4. A K row's `kotlin-initializer` lines over-approximate its initialization (the row's own reach: row 44, `ULong`, lists
  `IntRange` and `CharsKt__CharJVMKt`). Harmless: more facts.
- N5. The CLI's line reads "49 roots (42 JDK, 7 Kotlin)" from constants, not from the tables.
- N6. ASM's `ACC_DEPRECATED` (0x20000) appears in the root flags of 421 deprecated jar statics in `--deep` (review/M5-T2d's N1);
  none on a K row.
- N7. The reach counts a `MethodType` constant as a "class" constant; the initializer facts exclude it. None in the reach at the pin.
- N8. The builder's `gate.sh --self-test` (five key cases) was not rerun whole on this lane (its fixed-affinity checks fail on cores
  12-15, as the builder recorded); its five cases and four more were run by hand (above).

**Gate.** Not run: lane S1, and the task's gate is on lane T after this step. The set fails on the branch by design until F1 to F4 are
repaired; with `fix-all` it passes but for the committed listing, which the repaired renderer writes again.

**Next.** The builder repairs F1 to F4 (and renders the listing again); the architect words N12, KU3 and M6-T2a's 7.2 for F1's roots;
round 2 reruns `review/M6-T2d` and `review/M5-T2d` and `tools/plants.sh`.
