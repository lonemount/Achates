status: approved
Diff range: `main...M6-T3a`

# Review of M6-T3a: the text for data classes, companions and default arguments

## Limited merge-resolution review request (builder-trusted, 2026-10-19)

**Diff range:** `main...M6-T3a`.
**Merge commit:** `754531dee64bf3f30ce78c28d3a5b936f05aa116`
(parents `0c53e6f0` and `edf3e1ac`).
**Separate rule-5 STATUS cleanup:** `9383173af4cb4260175eb39dfbc56497a61e517f`.

This requests the limited round required by `plan/M6-tasks.md`, “Order”,
item 4.2: read the merge commit's resolutions alone, checking that both
approved texts are present in each conflicted region and that no sentence
outside those regions changed. The architect's port preceded this merge.
The staged specification resolutions from the lane-S2 stop were preserved
byte for byte on lane T. Inspect them with:

```sh
git show --remerge-diff 754531de -- docs/ir-spec.md docs/ownership.md
```

The complete resolution map is in `docs/notes/m6-t3a-main-merge.md`.
The scope is four IR regions and five ownership regions:

| Region | Resolution to check |
|---|---|
| IR 4 | Both marker/companion meaning paragraphs and main's flags/JVM meaning paragraphs. |
| IR L40 / 6a | The whole marker rule, followed by the whole metadata section. |
| IR V-TYP-1 / V-FLAG-1 | The marker type exception and the flags' placement rule; V-MARK-1 still requires both marker flags false. |
| IR V-CLS-1 / V-CLS-2 | Main's boolean flags and the ordinary-parameter class-set rule. |
| Ownership initial state | Main's nullable/unflagged bindings and copy groups; “An ordinary reference parameter” excludes the absent marker. |
| Ownership call sites / use | Ordinary-parameter argument positions and the nullable-boundary use rule. |
| Ownership call result | Main's allocation event, result binding and group, with “A callee in S*” retaining callable marker helpers. |
| Ownership rule table | Main's `null-elements` and `nonnull-params` rows, and the callable-closure `callee-models` row. |
| Ownership object-methods / 6.2 | The whole object-methods rule, followed by main's whole fixture inventory. |

The implemented contracts are PLAN 3, 4 (D12), 6 and 7;
`docs/ir-spec.md` 2.3, 4, L38, L40, 6a, V-TYP-1, V-FLAG-1,
V-CLS-1/2 and 10e; `docs/ownership.md` 4, 5, 5.0, 5.1, 6,
6.2 and 8. Both approved rule sets retain their meaning.

**Validation on lane T:** nproc 4; affinity and cgroup cpuset `0,2,4,6`.
The required one-off foreground
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed,
exit 0, W143.953 s. The merge's ordinary hook T0 passed, exit 0,
W20.1/180 s, raw C53.9, f1.04, judged51.4/240 CPU s, Q4/1,
every step ok. The separate STATUS cleanup's hook T0 passed, exit 0,
W7.5/180 s, C/f6.6/240 CPU s, f1.00, Q4/1, every step ok.
No new `make gate` in this continuation, as explicitly instructed;
the earlier text gate remains recorded, and the operator's merge gate decides.

**Two reviewer-owned probe pins still differ.** The previous continuation's
additional `bash tests/fixtures/review/M6-T3a/run.sh .` returned exit 1,
W7.218 s. In `tests/fixtures/review/M6-T3a/expected/probes.txt`:

- Row `h`, `K18 with C renamed jdk/internal/misc/Unsafe, parent-first loader`:
  the unnamed-module identity is pinned as `0x6842775d`, observed
  `0x6f79caec` (both occurrences in that error-message line).
- Row `j`, `K18$Companion.<init>(Marker) private, no nest`: the identity
  of `review.Probe3a$Loader` is pinned as `@768debd`, observed `@387c703b`.

All remaining bytes of those lines matched. The example, all nine
patches' parse/apply/violation checks, Lean name, KD4 census and
34 accepted / 118 rejected entry verdicts matched. The exact diff is in
`docs/notes/m6-t3a-main-merge/companion-acceptance.log`. No fixture,
pin or comparison was changed, and this additional set was not rerun
on lane T. Its pin discrepancy remains for the reviewer to resolve.

**Earlier reviews retained:** the text's round-2 approval on repair
`d87a59db` (`f7df5da5`), text round 1, and both step-0 rounds remain
below unchanged. Their approvals describe those earlier texts, not
approval of this merge. The top-level status requests this limited round.

## The merge of `main` (reviewer, 2026-10-19, merge commit `754531de`, request `bccb83e3`): approved

**The property** (`plan/M6-tasks.md`, "Order", item 4.2): in each conflicted region the merge commit keeps both approved texts,
the branch's (`0c53e6f0`: data classes, the companion production, the default-argument marker, `OBJECT_METHOD`) and `main`'s
(`edf3e1ac`: M6-T1a's metadata and flags text), changes no rule of either, and changes no sentence outside those regions.

**What was read.** The request; the merge commit `754531de` (parents `0c53e6f0`, `edf3e1ac`; base `9ad4c4a1`); Git's automatic
merge rebuilt as a tree, `git merge-tree --write-tree 0c53e6f0 edf3e1ac` = `730f27d4` (the same two files conflict: four regions in
`docs/ir-spec.md`, five in `docs/ownership.md`, as the request's table); the diff of the merge commit against that tree: the two
texts, one line of `STATUS.md` (the builder's progress line) and six files under `docs/notes/m6-t3a-main-merge*`, nothing else (no
product code, golden, fixture, `docs/promise/**` file or `assumes` word). Against `main` the merge commit changes only `docs/`,
`STATUS.md`, this file and `tests/fixtures/review/M6-T3a/`: the code at the merge is `main`'s byte for byte. The rule-5 cleanup
`9383173a` (`STATUS.md` only) and the earlier text approvals are outside this round.

**Checks** (`tests/fixtures/review/M6-T3a/tools/merge/regions.py <auto> <resolved>` and `threeway.py <auto> <resolved> <base>`, the
three files of each text taken from the tree, the commit and the base with `git show`; not run by `run.sh`, since their inputs are
commits of this merge):

1. *Outside the regions, nothing changed.* Each text of the merge commit is the automatic merge with every conflict block replaced:
   the text between and around the blocks is present line for line, in order, with no line added, removed or moved, and no line
   after the last block (both files).
2. *Inside each region, the three-way union.* Every line of either side is in the resolution verbatim, or is the base's line that
   the other side edited, or (two regions) is merged word for word with the other side's edit:
   - IR 4: the branch's two paragraphs (markers, the companion production) then `main`'s two (flags and the JVM, `unsigned`),
     verbatim, a blank line between.
   - IR L40 / 6a: the branch's 12 lines (L40 whole) then `main`'s 69 (6a whole), verbatim.
   - IR V-TYP-1 / V-FLAG-1: V-TYP-1 is the branch's row (`main`'s row is the base's); V-FLAG-1 is `main`'s row (the branch's row is
     the base's). V-MARK-1 (10e) still requires both marker flags false.
   - IR V-CLS-1 / V-CLS-2: V-CLS-1 is `main`'s (booleans, "the flags obey V-FLAG-1"; the branch's is the base's); V-CLS-2 is the
     branch's ("an ordinary `params` entry"; `main`'s is the base's).
   - Ownership "Initial state": one sentence from neither side; its word edits from the base are exactly the branch's ("A" to
     "An ordinary") plus `main`'s (`M((P(k)))` when `nullable`, the group, `this`, the waived first part), nothing else.
   - Ownership "Call sites": the heading is the branch's (one argument per ordinary parameter, the marker has none; `main`'s heading
     is the base's); item 1 is `main`'s (`NULL_ELEMENTS` exactly when the parameter is not `nullable`; the branch's item 1 is the
     base's).
   - Ownership "The result": one sentence from neither side; its edits from the base are exactly the branch's ("An accepted callee"
     to "A callee in S*") plus `main`'s (event 3 before the binding, `M((A(s)))` for a `nullable` `ret`, the group), nothing else.
   - Ownership rule table: `null-elements` and `nonnull-params` are `main`'s rows (the branch's are the base's); `callee-models` is
     the branch's ("in S*", "including a marker callee"; `main`'s is the base's).
   - Ownership `object-methods` / 6.2: the branch's three paragraphs then `main`'s 156 lines (6.2 whole), verbatim.
3. *The three joined sentences read with both texts.* A marker parameter is not ordinary, so it gets no binding under either reading
   of "Initial state"; the call-site heading counts the ordinary parameters and `main`'s item 1 judges each by its own `nullable`
   flag; "a callee in S*" keeps the marker helpers that the branch's text puts in the closure. No rule of either text moves.

**Observation, no finding.** O1: `main`'s V-FLAG-1 alone would let `nullable` be true on a marker parameter of an all-`kotlinc`
document; the branch's V-MARK-1 requires both flags false on the marker. Both are requirements, so the stricter holds and a reader
of 10 and 10e reaches one answer; nothing for the resolution to do.

**The two probe pins (reviewer-owned).** Rows `h` and `j` of `expected/probes.txt` quote JVM error messages that name the unnamed
module (`@0x6842775d`) and the loader `review.Probe3a$Loader` (`@768debd`) by identity hash. HotSpot draws that hash from the
thread's hash sequence when the object is first hashed, so it is a function of everything hashed in that thread before the row.
`tools/Probe3a.java` compiles the probes with `achates.fixture.Compilers` first; `main`'s `c7507672` moved the in-process
`K2JVMCompiler` that `compile` ran into a private server JVM, so the probe's JVM hashes far fewer objects before the loader rows, and
both hashes move (the set's wall fell from 7.2 s to 3.5 s with it). Evidence that the change follows from `main`'s code alone and not
from the text's resolution: the probe reads no file of `docs/` (its only mentions are comments); the merge commit's code is `main`'s
(above); and the new values are the same on lane S2 (`docs/notes/m6-t3a-main-merge/companion-acceptance.log`) and on lane T today
(`0x6f79caec`, `@387c703b`), so they are deterministic in the code, not in the host. Each change follows from `main`'s code alone.
Repinned in this round: the two message printers of `Probe3a.java` now print `@<hash>` for an identity hash
(`withoutIdentityHashes`), so the rows pin the error's class and words and move with no future change of what runs before them;
`run.sh --update .` changed those two lines of `expected/probes.txt` and nothing else; `run.sh .` ok on this head (48 loader lines,
100 classes, 55 KD3 markers, 34 accepted / 118 rejected, KD4 census 10/0, 10e ok; W3.6 s, user 6.1 s).

**Verdict: approved. No finding.** Fixtures filed: none. The required one-off `./gradlew -q -Pachates.t0=true test
:frontend:cli:installDist` ran once in the foreground before this commit: PASS, exit 0 (W2.5 s, every task up to date). No gate in
this round: the operator's merge gate decides. `make t0` in the hook.

## Text review request, round 2 (builder-trusted, 2026-10-13)

**Diff range:** `main...M6-T3a`. **Repair commit:** `d87a59db`;
repair diff `75af91c9..d87a59db`. Review round 1 and both step-0 rounds
remain below unchanged. This request answers the text's round-1 findings;
the approved redesign's rules remain unchanged.

- **F1 answered:** IR 10e's second V-MARK-2 patch and first V-CALL-1 patch
  each lose their final extra `}`. All nine patches parse and apply.
- **F2 answered:** the function and call in the naming example use
  `p.A.«d$default»`, following "Names", rule 2 and the product's twin-class
  name `p.B.«d$default»`.
- **F3 answered:** the rule 3 (c) inventory in `docs/notes/m6-t3a-text.md`
  section 3 adds the full paths for `OwnRecordEquals`, `OwnRecordToString`,
  `ExDarkoFalse` and `ExDarkoTrue`. All ten golden Object-method entries
  remain lifter-refused, zero accepted.
- **N18 to N21 taken:** ownership 8 explicitly permits a rejected marker
  entry in an accepted caller's `callees`, and states the exact name
  comparison over accepted entries; L40 cites step 1's existing handler
  refusal; IR 4 names C's two constructors. **N22** (the PLAN-list note
  called N23 in the continuation brief) stays for the architect under
  STATUS's "Needs a human". The review's actual **N23** permits multi-rule
  patches; no change is needed.

**Sections implemented:** PLAN §3, §4 (D12), §6.1 to §6.3, §7 and §8;
`docs/ir-spec.md` 4, L40 and 10e; `docs/ownership.md` 8;
`docs/naming.md`, "Names" rule 2 and "Default-argument markers (M6)";
`plan/M6-tasks.md`, "Every text task" item 2 and rule 3 (c).
The original request below lists the full text's implemented sections.

**Validation:** `bash tests/fixtures/review/M6-T3a/run.sh .` **PASS, exit 0**,
W6.120 s, raw CPU10.559 s. Nine patches parse/apply, the naming example
agrees with the product, and every pin stays equal: 34 accepted / 118
rejected entries, 48 loader lines, 100 classes, 55 markers, KD4 ten refused /
zero accepted. Foreground `make t0` **PASS**, W73.9/180 s, C/f223.5/240 CPU s;
repair commit's ordinary hook T0 **PASS**, W7.5/180 s, C/f8.7/240 CPU s.
Both f1.00, Q4/1; every row ok. Results and the specification reading:
`docs/notes/m6-t3a-text-repair.md`.

"Every text task" asks for one lane-T gate, recorded at `ff7e9c4a` on text
`e36a506f`: **PASS**, W196.7/1800 s, C/f687.6/2400 CPU s, all 110 check rows /
87 review sets ok. It asks for no further gate after this documentation
repair; no lane-S gate or host-load wait. No product, fixture, golden,
promise or governance changes in the repair. Merge still waits for round-2
approval, C1's close and the operator's green merge gate.

## Text review request (builder-trusted, 2026-10-13)

**Diff range:** `main...M6-T3a`. Text commit: `e36a506f`.
**Design authority:** decision "M6-T3a, the redesign" (`docs/decisions.md`),
`plan/M6-tasks.md` "Task 3: the design" (KD1 to KD4) and "Every text task",
and `plan/M6.md` "Amended at M6-T3a's redesign". Step 0 round 2 found no finding;
this request is for the resulting text. Both step-0 rounds follow unchanged.

**Sections implemented:**

- PLAN §3, §4 (D12), §6.1 to §6.3, §7 (types, calls and constants), and §8 (fields).
- `docs/ir-spec.md` 2.3 (marker parameter kind), 3.3 and 4 (erased call and JVM
  meanings), L38.3 to L38.5 (companion production, N(D)-before-delegation loader,
  both version checks, reflection and refusal order), L40 (marker source and
  call form), 7/7.1 (type refusals and closure), 9/10/10a/10e (canonical members,
  signature/type/call rules, marker validator rules and example).
- `docs/ownership.md` 0, 3, 5/5.1, 6/7, 8/9 and 12: ordinary data-class rules;
  callable closure separate from accepted entries; the marker's entry-only
  `UNSUPPORTED_TYPE`; KD4's `object-methods` rule and `OBJECT_METHOD`; transitive
  summaries and assumption triggers; the emitter's callable information.
- `docs/naming.md`, "The package" / "Which methods", "The shape of a method",
  "Default-argument markers" and "The entry and the registry": a callable
  helper whose model erases the marker, with no registry entry for the helper.

**Validation:** text acceptance `make t0` PASS (W4.0 s, C/f4.6/240 CPU s);
one foreground lane-T `make gate` PASS, exit 0 (W196.7/1800 s, C/f687.6/2400.0
CPU s, f1.00, Q4/1). All 110 check rows / 87 review sets ok (49 fresh,
38 memoized), including this task's set fresh; no cap failure or limit end,
no second gate. Full goldens equal, quick diff 14,157/14,157 and 2,797,659 rows
with zero mismatches, conformance 125/125, evidence 12,239/12,239 and all
1,884 stored results equal, determinism 1,227 fixtures. Full outputs and tables:
`docs/notes/m6-t3a-lane-t/`; triage's run-record patch:
`docs/notes/m6-t3a-lane-t-runs.patch`. Final-records T0 PASS (W4.2 s,
C/f4.8/240 CPU s); the ordinary commit hook enforces T0 again.

**Deferred code-table row:** the exact `OBJECT_METHOD` row for
`docs/fixture-format.md` 6.1 is retained in `docs/notes/m6-t3a-text.md` section 2
and STATUS's "Needs a human", as directed. The architect is asked to arrange
its addition before headers name it or the implementation activates; that
file is currently in untrusted `builder` / `human` paths, outside this role's,
the architect's and the test writer's allowlists. The text task proceeds with
this hand-off. No product, golden or promise file changes in the builder text;
the earlier reviewer fixtures and architect plan/decision edits are in the diff.
Merge waits for C1's close and approval of this text, then the operator's gate.

**Preserved step-0 hand-off:** step 0, round 2 done: no finding; the redesign (decision "M6-T3a, the redesign") held on every probe; notes N10 to N17 for the text; the builder-trusted step may start (the text, then M6-T3b). Round 1's F1 to F3 are answered by the redesign

## Step 0, round 1 (reviewer, 2026-10-13): "Task 3: the design", KD1 to KD4

**Under review.** `plan/M6-tasks.md`, "Task 3: the design" (decision "M6-plan", item 5), as `main` holds it at `9ad4c4a1`: KD1
(data classes need no new type rule), KD2 (the companion's instance as one more production of M5's closed form, L38.3), KD3 (the
marker of kotlinc's default arguments) and KD4 (the generated `equals`, `hashCode` and `toString` refused by today's codes), with
the reviewer's two questions for step 0. Read with `docs/ir-spec.md` L38.1 to L38.5 (D1 to D5), 2.6 and 2.7, L33 and L35,
`docs/ownership.md` section 3 (the type rule, "Class flow") and section 5 (the call), `docs/promise/assumptions.md` (`clinit_ok`,
`extracted_constants`, `nonnull(p)`), `docs/notes/m6-plan.md` sections 2 and 3, `plan/M6.md` ("Carried from M3-T9c") and JVMS
§4.10.1, §5.4.3, §5.5 and §6.5. No text and no code exist: this round attacks the form, as rule 1 says, with probes of seconds under
`build/` (the pinned kotlinc with the fixture flags, ASM, fresh loaders, the installed CLI on the probe classes with a private
`ACHATES_CACHE`), no store, no gate, no set run as a record (B3).

**The property.** A constant that the companion production lets extraction read is, on every execution in A, the value the JVM
computes from the bytes of D and `D$Companion` and the pinned JDK alone, and nothing else runs or is observed while D's initializer
runs; and a method that KD3 takes behaves on the JVM the same whatever its marker argument holds, so the model may drop it.

**The set.** `tests/fixtures/review/M6-T3a/` (`run.sh`, about 9 CPU s; `README.md` has the tables). `kt/Probe3a.kt` and
`kt/Probe3b.kt` hold nine data classes, twenty companions, an `object`, an enum, an interface's companion, and the default-argument
forms of a top-level, an extension, a final, an open, an abstract, an interface, an `object` and a companion member, of primary and
secondary constructors, of `@JvmOverloads` and of an exception, with their callers. `tools/Probe3a.java` compiles them with the
CLI's own kotlinc and the fixture flags, prints what it writes (`expected/probes.txt`: versions, flags, nest attributes, fields;
every `<clinit>` read against L38.3's opcode list and KD2's production; every method whose last parameter is a reference and
whether any instruction names its slot; the instruction before every call of a `$default` method or a marker constructor), runs
L38.4's fresh loader (the platform loader as parent) on the classes KD2 names, and runs the taken `$default` methods and marker
constructors with `null` and other objects as the marker. `run.sh` also runs the installed CLI (`extract --closure`, then `check`)
on the 62 entries of `entries.txt` and pins today's verdicts (`expected/verdicts.txt`): the codes that refuse each construct before
M6-T3b, which M6-T3b's reviewer step re-pins. `expected/reading.md` is my reading of the design for each probe, by hand. No file
carries the fixture marker; the set waits for the D group (M6-T3b) from the switch on.

### Findings (each one stays caught by the set)

**F1. KD2's production cannot run under L38.4 as written, so the form admits nothing** (`loader a`, `loader b`). L38.4 (D4)
defines "only D, from its indexed bytes, in a fresh loader with the platform loader as parent. For any other name it delegates to the
pinned platform or fails; it never defines a second class from the run's class path." The production's first instruction,
`new D$Companion`, asks that loader for `D$Companion`: with the loader as written, initializing `K1` is
`NoClassDefFoundError: review/K1$Companion`, which D4 reads as `CLINIT_SIDE_EFFECT` at every read of D's constants. KD2 says
"Everything else of D1 to D5 stays as it is", so a text written from it would add a production that applies to none of the 42
initializers it was measured on: the form refuses what it was meant to take (rule 1). Repair: L38.4 defines exactly two classes,
D and the class the production names, both from the unit's indexed bytes (the reading of 2.6, CF1 to CF4, that gives D its bytes;
a duplicate or multi-release copy by the same rule), and says of both what it says of D: the version refusal (F2), "linking verifies
all D's methods" (now D$Companion's too, so a companion function whose verification needs a unit class fails to link, and the batch
is refused: coverage), and "the path and work are functions of D's bytes and the pinned platform" (of both classes' bytes). With
that loader, `K1` initializes and `x`, `arr` and `C` read as `1`, `[1, 2]`, `5`, twice alike, and neither
`kotlin.jvm.internal.DefaultConstructorMarker` nor `Intrinsics` is visible to the loader: the marker type is named in a descriptor
only, which neither the verifier (`aconst_null` is assignable to every reference type without loading, JVMS §4.10.1.2) nor
resolution in one loader (no loader constraint, §5.4.3.3) loads. So the production is realizable, and D2's "D is not an interface"
and D4's loader are what the text must extend, not the grammar alone.

**F2. KD2's conditions on `D$Companion` have no class-file version clause, and D4's reason to refuse major 50 applies to it**
(`loader e`). KD2 lists for `D$Companion`: analysed, final, superclass `java/lang/Object`, no field, no `<clinit>`, exactly two
constructors of the given bytes. `K1` at version 65 with `K1$Companion` rewritten to version 50 and its `StackMapTable` stripped
(`pick(Z)I` keeps its branch) initializes on the pinned JVM and reads `x=1`: HotSpot fails over to the type-inference verifier at 50,
the leniency that L38.4 records as `Fm50W1` and refuses for D with `VERIFIER_CHOICE` ("JVMS 4.10.1 permits fail-over only at 50.0
... Standing condition 1 carries neither divergence, so the refusal covers the whole major version"). The same bytes at version 51
are `VerifyError: Expecting a stackmap frame at branch target 8`, and at 49 they link under the inference verifier, which is the
JVM's permitted choice there, as for D. So with KD2 as written the extracted constants of D rest on `D$Companion` linking under a
verifier choice that D4 refuses for D's own bytes; a JVM without the fail-over throws from D's initializer where Achates's did
not. (`clinit_ok` puts an initializer that throws outside A, so this is a consistency gap of the design, not a model that lies on
an execution in A; D4 chose to refuse the same gap for D rather than lean on the word.) Repair: every reading D4 makes of D's
bytes before defining it (the version refusal first) is made of `D$Companion`'s too, or the text says why the companion may lean
on `clinit_ok` where D does not.

**F3. KD4 names no code that refuses a data class's `hashCode()`** (`expected/verdicts.txt`, `P#hashCode`, `Q#hashCode`,
`R#hashCode`, `V#hashCode`, `N#hashCode`, `hcP` to `hcN`). KD4 says the generated `equals`, `hashCode` and `toString` are "refused,
by the codes that apply to them today: an `Object` parameter, a `String` result, an `invokedynamic`". `equals(Object)` is
`UNSUPPORTED_TYPE:Ljava/lang/Object;` and `UNSUPPORTED_INSN:instanceof`, and `toString()` is `UNSUPPORTED_TYPE:Ljava/lang/String;`
and `INVOKEDYNAMIC`, as KD4 says. But the pinned kotlinc writes `hashCode()` of `data class P(val a: Int, val b: Int)` as
`aload_0; getfield a; invokestatic Integer.hashCode(I)I; istore_1; iload_1; bipush 31; imul; aload_0; getfield b; invokestatic
Integer.hashCode(I)I; iadd; …; ireturn`: scalars, arithmetic and a JDK static call, refused today only by
`UNKNOWN_EXTERNAL:java.lang.Integer#hashCode(I)I` (`Q`: `Long.hashCode(J)I` and `Boolean.hashCode(Z)I`; `R`:
`Arrays.hashCode([I)I`; `N`: through `P.hashCode`). None of KD4's three codes applies. Each of those JDK methods is one exact
line (`x`; `(int)(x ^ (x >>> 32))`; `1231`/`1237`), and a JDK row for it is the kind M6-T2d's closure listing or any later milestone
adds; then `hashCode()` of `P`, `V`, `S` and `N` lifts under today's rules, exactly (`same-behavior.md` section 2 compares an
`int`), and `plan/M6.md`'s task 3 ("generated `equals`/`hashCode`/`toString` rejected when called") is false with no rule broken.
This is not a model that lies; it is a design that claims a refusal that no rule gives (rule 1: the form would take what the
design says it must not). Repair: the text either names the refusal (a rule for the generated `hashCode` of a `data class`, which
`kotlin.Metadata`'s class flags identify, or a standing "no row for `Integer.hashCode(I)I` and its kin"), or KD4 and `plan/M6.md`
drop "rejected" for `hashCode` and say it lifts when its rows exist.

### Notes (not findings; for the text)

- **N1. The companion's name.** KD2's production names `D$Companion` and `D.Companion`. A named companion (`companion object
  Factory`) is the same shape with `K2$Factory` and `K2.Factory` (`loader d`: ok). The text should say the names are literal (a
  named companion stays refused: coverage), or take any final class C of the unit, C ≠ D, with the field's type `LC;`; the
  conditions are on C's bytes either way (R7).
- **N2. The caller's argument.** Every call of a `$default` method or a marker constructor on record pushes `aconst_null`
  immediately before the call (22 sites; the one `aload 3` is `I3a$DefaultImpls.f$default` forwarding its own marker, which KD3
  does not take). The closed form "the caller's argument for a marker is `aconst_null`" would replace "evaluated and dropped" and
  every question it raises (an owned array as the marker and the independence rule of `docs/ownership.md` section 5; a `new` whose
  constructor is refused; a value of a class type flowing into `Object`), and kotlinc meets it everywhere. For the constructor
  form only `null` is passable anyway: `DefaultConstructorMarker` is final with one private constructor (`marker`), so no verified
  caller holds an instance.
- **N3. The marker in the manifest and the harness.** "No assumption is listed for it" must reach `nonnull(p)` (listed for every
  reference parameter, `plan/M6.md`, "Carried from M3-T9c"), `reads`/`writes` (a reference parameter) and the differential's
  input builder, which cannot build a `DefaultConstructorMarker` and must pass `null` for a marker of either type; the manifest
  needs to mark the parameter kind for M6-T1d's harness.
- **N4. Superinterfaces of `D$Companion`.** D2 requires of D "no superinterface"; KD2 does not of `D$Companion`. A platform
  interface loads from the parent and initializes with the companion (JVMS §5.5, step 7, when it has a default method:
  `Comparator`, `loader c`: ok, no `<clinit>` of its own); an analysed one fails to load under F1's loader (`Marker3a`:
  `NoClassDefFoundError`). Mirroring D2 keeps "two trivial constructors and nothing else" literally true.
- **N5. Branch targets inside the production.** D3 says of an allocation that none of its count pushes but the first is a branch
  target. The production's `dup`, `aconst_null`, `invokespecial` and `putstatic` need the same sentence, or the text says it
  leans on the verifier (a jump into the sequence with another stack is rejected by both verifiers; one with the same stack
  shape runs the same bytes).
- **N6. Which bytes.** `D$Companion`'s bytes are the unit's indexed bytes of that name, by the rule that gives D its own (2.6,
  V-CLS-2; a duplicate or a multi-release copy as for D), never a class-path lookup at extraction; the text must say so, since the
  loader now defines a second class.
- **N7. "Loads or stores its slot".** The text should name every instruction that can read or write a local: `iload`/`lload`/
  `fload`/`dload`/`aload`, the stores, `iinc` and `ret`, with their `wide` forms, by the JVM's slot (two-slot parameters before
  the marker count twice: `ld$default`'s marker is slot 6), and say what a two-slot store at slot − 1 (`lstore`/`dstore`, which
  overwrites the marker's slot) is: harmless, but "stores its slot" as written includes it. The JVM reads a local by no other
  instruction, so this list is KD3's choke point (R7).
- **N8. The one-parameter marker constructor.** KD3 as written takes `D$Companion.<init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V`
  itself (synthetic, `<init>`, last and only parameter the marker, never loaded): a constructor of a fieldless final class whose
  `()V` the checker accepts today (`K1$Companion#<init>()V`: `ACCEPTED`). Say whether the lifter lifts it, and that it is not the
  production's concern (the production runs it, never lifts it).
- **N9. Reflection on a class with a marker constructor.** `Class.getDeclaredConstructors()` on `C3a` loads
  `DefaultConstructorMarker` (an early run of the driver failed on it); D4's "never enumerate `getDeclaredFields`" should cover
  constructors and methods too, for any later reflective step of extraction.

### What I tried that did not break it

- **KD3's second question** (`marker`): `dflt$default`, `many$default`, `P.copy$default` and `C3a.<init>(IIIMarker)` return the
  same with `null`, `new Object()`, a `String` and an `int[]` as the marker; `Op.f$default` with `new Object()` throws
  `UnsupportedOperationException`, and it, `Ab.f$default`, `I3a.f$default` and `I3a$DefaultImpls.f$default` name the slot
  (`aload 3`), so KD3 does not take them. The JVM reads a local only by a load, a store, `iinc` or `ret` (N7), so a method with no
  such instruction on the slot cannot depend on the value; nothing else of the JVM (verification, resolution, the call) reads it.
- **KD2's first question** (`== shapes`, `loader f`): twenty kotlinc companions are the production followed by D3's opcodes;
  property initializers, `init` blocks (a write into an array, an ordering `y = x + 1`, `z = arr.size`, a loop) compile into D's
  `<clinit>` and D3's other clauses read them as today (the loop is refused by its backward branch; `var` and `lateinit` are
  non-final statics; a call, a `String`, `by lazy`, an `object`'s `INSTANCE`, an enum's constants and an interface's companion are
  outside the list). No companion of a class declares a field or a `<clinit>`, and every one has exactly the two constructors of
  KD2's bytes; `@JvmStatic`, a getter, a private companion and `@JvmOverloads` change nothing in `<clinit>`. Initialization is
  deterministic across two fresh loaders, and the companion's constructors run `Object.<init>` and nothing else.
- **KD1** (`verdicts`): `P.<init>`, `copy(II)`, `component1/2`, destructuring and `copy` with every argument are accepted today;
  `R.<init>([I)` is `ALIAS_STORE` as KD1's last sentence says; a lifted read of `D.Companion` and a companion `val` read through
  it from another class stay `UNSUPPORTED_TYPE:LD$Companion;`, and `const val` is inlined (`Reader`).
- **KD3's callee side** (`verdicts`): a constructor that delegates to `this(…)` is lifted today (`C3a.<init>(J)V` accepted), so
  the marker constructors' bodies (`iand`/`ifeq`, then `this(…)`) need nothing new; `callDfltAll` (no default used) is accepted.
- **Class-file facts** (`README.md`): no `NestHost`/`NestMembers` at `-jvm-target 21`; every `$default` and marker constructor is
  `ACC_SYNTHETIC`; the three KD3 forms the census counted are the only never-loaded ones.

**Next.** The architect's redesign of KD2 (F1, F2; N1, N4 to N6) and KD4 (F3), then round 2 of this step 0 with the set
(`run.sh`; `expected/reading.md` updated to the redesign). No gate (step 0; B3); `make t0` in the hook.

## Step 0, round 2 (reviewer, 2026-10-13): the redesign, decision "M6-T3a, the redesign" (`933bdb71`)

**Under review.** `plan/M6-tasks.md`, "Task 3: the design" as redesigned: KD2's production on any final class C of the unit and
L38.4's loader of N(D) with C's version read; KD3's marker methods as callees whose own entries stay refused, their callers taken
after an `aconst_null`; KD4's refusal of a class's overrides of `Object`'s three methods by name, descriptor and `static` flag; and
the architect's "reviewer's question for round 2". Read with `docs/notes/m6-t3a-redesign.md` (sections 1 to 4), `docs/ir-spec.md`
L38.1 to L38.5 and 2.6 (CF1 to CF4), `docs/ownership.md` sections 5, 5.1 and 8, `docs/naming.md` "Which methods",
`docs/promise/assumptions.md` (sections 1, 3 and 4, `clinit_ok`, `extracted_constants`), `docs/promise/soundness.md` sections 1 and
5, PLAN §7 ("Constants"), today's `ConstantExtraction.OnlyD` (what "as today" means for the loader), and JVMS §4.10.1.2, §5.3, §5.4.3,
§5.4.5, §5.5. Probes of seconds under `build/rv6t3a-r2/` and in the set; no store, no gate, no set run as a record (B3); the set ran
on `14c4e3da` after each change (last: 6.0 s wall, 9.9 s user, load 0.8).

**The property.** A constant that KD2's production lets extraction read is, on every execution in A, the value the JVM computes from
the bytes of D, of the one class C that D's production names, and the pinned JDK, and extraction computes it the same way every time,
with nothing else running or observed while D's initializer runs; a caller that KD3 takes agrees with its JVM execution although its
callee's own entry is refused, because the callee's outcome on the JVM does not depend on the marker and the argument the IR drops
has no effect; and no lifted call reaches a class's override of `Object`'s `equals`, `hashCode` or `toString` without a refused
callee in its closure.

**The set** (`tests/fixtures/review/M6-T3a/`, `run.sh`; about 10 CPU s). Round 2 adds `kt/Probe3c.kt` (companions whose functions
need other unit classes to verify; KD3's private and `vararg` forms; `hashCode` overrides in a final, an open, an abstract and a
`super`-calling class; a static `hashCode`; a `@JvmInline value class`), the loader rows `g` to `k`, an ASM caller with an argument
that has an effect in the marker's place (`marker, round 2`), and 30 entries; `expected/reading.md`, "Round 2", gives the design's
verdict for each. 98 classes, 48 loader rows, 54 KD3 markers, 32 accepted and 116 rejected entries pinned.

### Findings

None. Every claim of the redesign held on every member I built; the architect's candidates for round 2 are each answered below.

### Notes (not findings; for the text)

- **N10. The loader's order for C's name is unstated, and the two readings disagree on a member** (`loader h`; a claim false on no
  member under the literal reading; an implementation trap). "C is defined when the JVM first asks the loader for C's name" and "for
  every other name the loader delegates" read literally: N(D) is answered from the unit's bytes before delegation. For `K18` with its
  companion renamed `jdk/internal/misc/Unsafe` (a class of java.base that the platform loader finds), that loader extracts `x=18`
  from the unit's bytes; a loader that delegates first, as `ClassLoader.loadClass` does when only `findClass` is overridden, gets the
  platform's class and the production fails with `IllegalAccessError` (java.base does not export the package): a refusal. Under the
  literal reading every sentence of KD2 holds on the member, and standing condition 1 ("the JVM runs the bytes that Achates read")
  carries the program side, as 2.6 already has it for a D in a JDK-module package; under the other, "defines exactly the classes
  N(D)" is false (the loader defines D only). The program's application loader delegates first and its java.base exports nothing
  there, so under the literal reading the tool computes a value that such a program's initializer never does (F2's genre: outside A
  by `clinit_ok`, no model lies). Today's `OnlyD` holds D's `Class` from `defineClass` itself and resolves D by no name, so "as today"
  settles nothing for C, which the JVM resolves by name. The text should say the order in one sentence, and its reviewer step should
  pin this row either way. `java/lang/Companion3a` is the JDK's `SecurityException` under both readings: the text's "the JDK's
  answer" covers it.
- **N11. What C's verification loads, measured** (`loader g`; wording, and a measurement for the text's coverage sentence).
  kotlinc writes a `checkcast` before every `areturn` and at every merge of a subtype into a supertype, so the type checker compares
  names and loads no unit class for a companion factory: `K17` (a merge of `S3` into `Base3`), `K20` (`areturn` of `S3` for `Base3`),
  `K21` (`Any`, `listOf`, a string template) and `K18` link and initialize with D and C alone, at 49 and 51 alike, and `P3` is never
  loaded. The loads that remain are a catch type (`K19`) and the operand of `athrow` (`K23`), both checked against `Throwable`:
  `NoClassDefFoundError`, a refusal, coverage as the design says; a platform exception loads from the parent (`K22`, `K24`). Without
  the `checkcast` (javac's shape: `K20$Companion.mk()` with it removed) the `areturn` loads `Base3` and fails. The text should name
  these cases, so that M6-F4's near-misses can be written and the builder does not widen the loader for them. A census over the
  install's Kotlin jars (`build/rv6t3a-r2/census/Census3r2.java`; kotlinx-coroutines 1.8.0, kotlin-reflect 1.6.10, kotlin-stdlib
  2.4.20: 3,711 classes) finds 126 initializers with the production, 6 of them in D2 and D3 otherwise, 5 of those at major 50 (kotlin-
  reflect's target 1.6: `VERIFIER_CHOICE`, as for D) and 1 taken, which links and initializes in the fresh loader. Real companions
  mostly hold state outside D3 (strings, calls); the verification clause costs nothing there.
- **N12. KD4's first lifted member, for M6-T3b's re-pin** (`expected/verdicts.txt`). `H#hashCode()I` (a final class, `bipush 7;
  ireturn`) and its caller `Probe3cKt#hh` are `ACCEPTED` today: KD4's code will be the first the checker writes, and these two lines
  move. The static `Probe3cKt#hashCode()I` (a top-level function) and `hstatic` stay (the `static` flag). `HO#hashCode` (`super.
  hashCode()` to `Object`) is `IDENTITY`, `hh0` on a class that overrides nothing is `IDENTITY`, `HB`/`HS`/`HAC` are `UNSUPPORTED_
  TYPE` of the open receiver and `hhb` is `UNRESOLVED_DISPATCH`: KD4's question (a call that reaches an override with no refused
  callee: `cha`, an interface, `invokespecial` of a superclass's, a JDK row) found nothing, and a JDK row cannot carry an analysed
  receiver (its parameter would be `Object`). On record: the 12,796 golden entries hold no accepted override (the four ids the
  redesign note names, all refused), and M4's pins refuse `JRec`, `VRec`, `KAPt` and `KRPair`'s; `KShareDriver#run` shows
  `Object.toString()` as `UNKNOWN_EXTERNAL`, the other code the design names beside `IDENTITY`.
- **N13. A value class's generated equality is outside KD4 and outside M6** (wording). `@JvmInline value class W(val v: Int)`:
  `a == b` compiles to `invokestatic W.equals-impl0(II)Z`, `ACCEPTED` today with its caller `eqW`; `hashCode-impl(I)I` is F3's row
  (`UNKNOWN_EXTERNAL:Integer.hashCode`). Static and named otherwise, they are no override (JVMS §5.4.5), so KD4's claim holds; plan/
  M6.md's "generated `equals`/`hashCode`/`toString` rejected when called" is task 3's data-class sentence, and value classes enter M6
  only as the unsigned types. Say so if the sentence is meant beyond overrides.
- **N14. Why the call needs `aconst_null`: the marker's evaluation, not its value** (`marker, round 2`). `Caller3c.effect` (ASM)
  pushes `aaload` of an empty array in the marker's place: the JVM throws `ArrayIndexOutOfBoundsException` where a model that dropped
  the argument returns 3; `plain` (`aconst_null`) returns 3. The clause is necessary for that reason, which the text should give, and
  sufficient: the instruction before the call pushes the last argument, and a call that is no branch target has no other path.
- **N15. "D's initializer is its only caller"** (KD3, N8; wording). kotlinc's habit, not a rule: a lifted method may write `new C;
  dup; aconst_null; invokespecial C.<init>(Marker)V`, and KD3 takes it as any marker call (the allocation of a fieldless final class).
  Harmless; say "kotlinc's only caller".
- **N16. PLAN §7's "calls only modeled methods"** (wording). PLAN §7, "Constants", allows an extracted constant "only if `<clinit>`
  writes nothing except its own class's static finals and calls only modeled methods". D3 today calls nothing; the production calls
  `C.<init>(Marker)V`, `C.<init>()V` and `Object.<init>()V`. The text should say how the production meets the sentence (the closed
  codes are their own model: three calls that run no statement, the last the one every lifted constructor makes), or the architect
  amends the row.
- **N17. Two meanings of "refused", and the call's soundness sentence** (wording). KD4 refuses in the checker's judgement (not in S;
  callers `UNKNOWN_EXTERNAL`); KD3 refuses the *status* of a member of S. `docs/ownership.md` 5.1 ("a rejected callee makes its caller
  `UNKNOWN_EXTERNAL` anyway"; "Why a call is sound: an accepted callee agrees with its JVM execution") needs the marker form: the
  callee's function with the marker absent, its words for its other parameters shown at the call as for any callee, covered by the
  caller's claim (`soundness.md` section 5, "the callee's function is covered"). I read `assumptions.md` sections 1, 3 and 4 and
  `soundness.md` sections 1 and 5 for a sentence that KD2's C or KD3's callee contradicts and found none: "Callees" speaks of the
  callee's model, not its status; standing condition 1 has D and C defined by one loader; `extracted_constants` part 1 names the value
  read after f's class was initialized, whatever ran. The architect's reading of the promise stands.

### What I tried that did not break it

- **KD2's question.** C's other methods and their verification (N11); C's attributes (`loader i`: `PermittedSubclasses` on a final C
  is the JVM's `ClassFormatError`; a `NestHost` naming an undefined class and a `Record` attribute under `Object` change nothing);
  C's constructors' flags (`loader j`: a private marker constructor is `IllegalAccessError` without a nest and runs with `NestHost`/
  `NestMembers`, the nest check loading only D; `ACC_SYNCHRONIZED` on `<init>` is `ClassFormatError`): the grammar reads C's
  instructions, and every outcome is a function of D's and C's bytes; C at 49 and 51 with and without frames (`loader e`, `g`);
  C named like a class of the platform (N10); two outer classes naming one C (`loader k`: each in its own loader, ok); C = D, the
  production twice, a jump into it, f not final or of another type, and f written by another method of D are outside the grammar by
  its own words (f is never in the batch, `getstatic D.f` is refused as a static of object type, and D3 can neither read nor write f);
  defining C resolves only `Object` (no superinterface, lazy nest and sealing checks, annotations unread), and the stdlib's
  `kotlin.Metadata` on C loads nothing (`loader b`). Determinism: `loader b` twice, and one thread. The refusal order among C's
  clauses and C's version is the text's (L38.5).
- **KD3's question.** The new forms are never-loaded markers (a private function's `pf$default`, `vf$default` with a `vararg`,
  `Pv`'s marker constructor), and their callers push `aconst_null`; a non-null marker changes no outcome (round 1); an argument with
  an effect is the one way the dropped argument could matter (N14); a caller's model differing from the JVM because its callee's
  entry is refused needs a promise sentence that ties a callee's function to its status, and there is none (N17).
- **KD4's question.** `cha` (`hhb`: `UNRESOLVED_DISPATCH` today; with L34, both targets refused), an abstract override (`HA`/`HAC`),
  `super.hashCode()` to an analysed (`HS`) and to `Object` (`HO`: `IDENTITY`), a class with no override (`hh0`: `IDENTITY`), a static of
  the same name (lifted, no override reached), a value class's statics (N13), and the record (N12).

**Next.** The builder-trusted step: the text (`plan/M6-tasks.md`, M6-T3a, step 1), with N10 to N17 as its inputs; then M6-T3b, whose
reviewer step re-pins `expected/verdicts.txt` against `expected/reading.md` (round 1's table and "Round 2"). No gate (step 0; B3);
`make t0` in the hook.

## The text, round 1 (reviewer, 2026-10-13): `e36a506f`, the request at `ff7e9c4a`

**Under review.** The diff `main...M6-T3a` of `docs/ir-spec.md` (the M6 note; 2.3; 3.3; 4, "Markers (M6)" and "The companion
production (M6)"; L38.3's production and the class C; L38.4's N(D), loader, versions, verification, reflection and read; L38.5's
order; L40; 7's `UNSUPPORTED_TYPE` and `UNKNOWN_EXTERNAL` rows; 7.1; 9's `param` row; 10's V-TYP-1; 10a's V-CALL-1; 10b's V-CLS-2;
10e), `docs/ownership.md` (the M6 note; 1; 3, "Data classes" and "Marker declarations"; 5's initial state; 5.1, "Marker callees",
the call-site preamble, the soundness bullets and the SCC paragraph; 6's rule table, `callee-models` and `object-methods`; 7's
`OBJECT_METHOD` row; 8, "Marker entries" and "Callees"; 9; 11's bullets) and `docs/naming.md` (the package table; "Signature";
"Which methods"; "Default-argument markers (M6)"; the M4 section's callable information; the registry and "What the emitter does not
do"), read against decision "M6-T3a, the redesign", `plan/M6-tasks.md` "Task 3: the design" (KD1 to KD4, as redesigned) and
"Every text task" item 2, `docs/notes/m6-t3a-redesign.md`, my notes N10 to N17, and `docs/notes/m6-t3a-text.md`. Probes of seconds
under `build/rv6t3a-text/` (the 10e example assembled with ASM, run on the JVM and through the installed CLI with a private
`ACHATES_CACHE`); the set ran on the branch after each change; no store, no gate, no set run as a record (C1 beside me).

**The property.** The text says what the approved redesign says and nothing more: KD2's production on any C of the unit, judged on
its indexed bytes, with L38.4 defining exactly N(D) and answering a name of N(D) before any delegation (N10), reading C's version as
D's; KD3's marker methods lifted and callable with their own entries refused, a call taken only after an immediate `aconst_null` at an
invocation that is no branch target, for the argument's evaluation (N14); KD4's refusal of a lifted instance `equals(Ljava/lang/Object;)Z`,
`hashCode()I` and `toString()Ljava/lang/String;` by name, descriptor and `static` flag, in the checker's own judgement; every new
node, flag and row with its JVM-meaning sentence; the fixture list of rule 3 (c) complete; the `OBJECT_METHOD` row recorded for its
owner. A reader of the three documents, M6-T3b's builder first, must be able to build exactly the design from them.

**Verdict: rejected**, on three findings, every one a defect of the text's own examples or lists, none a claim false on a program
member (I say so for each). The design's content held on every check below, so the repair is small: two characters, one name and
four file names. Round 2 reads the repaired commit; nothing else of the text needs to move.

### Findings (each stays caught by the set)

**F1. Two violation patches of 10e are not JSON** (wording only; `tools/text10e.py`). V-MARK-2's second patch,
`insert /methods/0/body/0 {"k":"assign","local":"marker","value":{"k":"const","type":"[I","value":"null"}}}`, and V-CALL-1's first,
`insert /methods/1/body/0/value/args/1 {"k":"const","type":"[I","value":"null"}}`, each close one brace too many: `json.loads` stops
with "Extra data". Section 10 says of every row that "applied to the example, the patch makes the validator report the rule" and that
a test reads each patch; 10e says "a reader implementing this extension adds this fence and the following rows to its tests".
M6-T3b's module test would be written from a patch that no reader can apply. Dropping the last `}` of each is the repair; with it
all nine patches parse and apply to the example (the pointers resolve: the set's check applies each `set`, `insert` and `delete`).

**F2. `docs/naming.md` names the example's helper `p.A.d_default`; the rules of "Names" and the product give `p.A.«d$default»`**
(a claim false on the text's own example, not on a program member; `tools/text10e.py`, `expected/verdicts.txt`). "Default-argument
markers (M6)" ends: "the functions are `p.A.d_default (x : JInt) : JResult JInt` and `p.A.use (x : JInt) : JResult JInt`; `use`
calls `_root_.p.A.d_default x`". "Names", rule 2: a component that is not `[A-Za-z][A-Za-z0-9_]*` (a `$` among the examples) is
written between guillemets; rule 1 rewrites only the four words; nothing maps `$` to `_`. The installed CLI, on `p/B` with an ordinary
static `d$default(I)I` (`tools/Probe3a.java`, `example10e`), writes `lean=p.B.«d$default»`, as every golden with a `$` does
(`def «p$q».R.f`, `jpf_regression.«ExSymExeSimpleFalse$Node».new`). The same section says, rightly, "Apply the ordinary name and
collision checks to its function too"; the example contradicts it. Repair: `p.A.«d$default»` in both places (the call
`_root_.p.A.«d$default» x`). The set's check derives the expected name from the product's `lean` for `p/B`, not from my reading.

**F3. The fixture list of rule 3 (c) misses four written fixtures whose constructs KD4 reads** (wording only; `tools/census4.py`,
`expected/kd4-census.txt`). `docs/notes/m6-t3a-text.md`, section 3, names `OwnRecordHashCode.java` as "the unchanged `INVOKEDYNAMIC`
control". KD4 reads every lifted instance method with one of the three names and descriptors, in every class, Java or Kotlin. The
stored golden manifests hold ten such entries from six fixtures: `tests/fixtures/java/ownership/OwnRecordEquals.java`,
`OwnRecordHashCode.java`, `OwnRecordToString.java` (`ownership.Pair`'s three, `INVOKEDYNAMIC` with the type rows) and
`tests/fixtures/public/jpf-regression/ExDarkoFalse/ExDarkoFalse.java` and `ExDarkoTrue/ExDarkoTrue.java` (`jpf_regression.MyInteger#equals`,
`UNSUPPORTED_TYPE:Ljava/lang/Object;` and `UNSUPPORTED_INSN:instanceof`), each refused by the lifter, so none moves (the text's cost
sentence holds: 0 of 10 accepted). The list is for their owners to derive the headers again and should name all five files
(`OwnRecordEquals`, `OwnRecordToString`, `ExDarkoFalse`, `ExDarkoTrue` added). The companion list is complete: the 29 Kotlin fixtures
with a `companion object` under `tests/fixtures/kotlin` are the 29 it names; no Kotlin fixture has a default argument, a data class or an
override of the three (the markers on record are `review/M4`'s, as the list says).

### What held (checked claim by claim against the design)

- **KD2.** L38.3's production is the design's row, consecutive "ignoring labels, lines and frames", `new C` the only branch target,
  at most once among all `<clinit>` methods, C ≠ D and f static final `LC;` with no test of a name's spelling (N1); C's bytes the
  unit's indexed bytes under 2.6 and CF1 to CF4 with D's duplicate and multi-release rules and no class-path lookup (N6); D2's four
  clauses read of C (N4); no field, no `<clinit>`, exactly the two constructors with the closed codes, raw encodings and `wide` loads
  included, no handler, no flag condition (loader rows i and j); C's other methods verified at linking, never run by the production
  (N11's cases named: `K17` to `K24`, the removed `checkcast`). L38.4: N(D) defined by a loader that answers a name of N(D) from the
  bytes before any delegation, with the `findClass`-only trap and the `jdk/internal/misc/Unsafe` row stated (N10); the major-50
  refusal of every class of N(D) before either is defined and before the shared measurement, with the three version rows of
  `loader e`; both classes' methods verified; `SecurityException` on a `java.*` name as the JDK's answer (N10's second row);
  no reflective enumeration of fields, constructors or methods of D or C (N9); the read's classes D, C and `Object`, the assertion
  query of both, one defining loader so no loader constraint on the marker type, `null` type-checked without a load (`loader b`
  cited); the VM-failure rule over both frames. L38.5: grammar (the unique production and every clause on C), then the versions of
  all N(D), then extraction and walk; "C is not defined to decide a grammar or version clause". Section 4's production sentence makes
  extraction's execution the meaning, never an IR node (one wording below). PLAN §7's "calls only modeled methods" is answered in the
  text (N16), the closed codes being their own model.
- **KD3.** L40's two forms, the slot count (0 for a static, 1 for a constructor, two for `J` and `D`), the twelve mnemonics with
  `iinc` and `ret`, short and `wide` forms, every instruction reachable or not, s − 1 for the two-slot forms (N7); the choke-point
  sentence from JVMS 2.6.1 and 6.5; no general unused-parameter rule; the open and interface forwarders outside the form. The call:
  the instruction immediately before the invocation, ignoring labels, lines and frames, is `aconst_null` and the invocation is no
  branch target, refused otherwise with `UNKNOWN_EXTERNAL:<callee id>` at the invocation in step 4 while the callee may still be
  lifted; the reason given is the argument's evaluation (N14: the `aaload` row). 2.3's `kind: "marker"` kept in `params` so counts
  and positions stand; absent from the state, the type rows, the class set and the body (V-MARK-1, V-MARK-2); `nullable` and
  `unsigned` false whatever the metadata; the entry `REJECTED` with `UNSUPPORTED_TYPE:<marker descriptor>` and no `at` or `line`,
  today's line (the set's 55 marker lines are unchanged); S, S* and the accepted entries told apart (N17), the entry-only reason
  added after the closure and never removing a method from S or S*; `R#copy$default`'s two reasons; the call's soundness bullet
  rewritten for a marker callee (N17); the SCC paragraph on S*; section 8's `closed_world`, `extracted_constants` and `externals`
  traversal through marker callees; no manifest word, registry entry, harness input or codec for a marker; the companion constructor
  a callee of any `new C; dup; aconst_null; invokespecial` caller (N15). `docs/naming.md`: no Lean parameter and no `Unit`, the id
  and the overload suffix from the full descriptor, `Funs` for S*, `Bridge` for accepted entries, `Emitted.notEmitted()` without the
  helpers. The 10e example's bytecode behaves as the text says (`p.A.use(5) = 5`) and the product's verdicts today are the ones the
  text names as the lines M6-T3b moves (`UNSUPPORTED_TYPE:Ljava/lang/Object;`; `UNKNOWN_EXTERNAL:p.A#d$default(ILjava/lang/Object;)I`).
- **KD4.** `object-methods` and `OBJECT_METHOD` in `docs/ownership.md` 6 and 7: the three names and descriptors, instance by the
  receiver count (the unset `ACC_STATIC` flag), name, descriptor and flag only, a private one included, a static one not; no `detail`,
  `at` or `line`; sorted with the other line-less reasons; an own reason, so outside S, callers `UNKNOWN_EXTERNAL`; `Object`'s own
  methods `IDENTITY` or `UNKNOWN_EXTERNAL`, records `INVOKEDYNAMIC`, lifter refusals copied. The JVM sentence (JVMS 5.4.3.3, 5.4.5,
  5.4.6). N12's two review lines named as the ones that move, N13's value-class statics named as outside the rule. The census of the
  golden manifests agrees with the text's cost sentence (10 entries, 0 accepted; `expected/kd4-census.txt`).
- **KD1.** Section 3's paragraph matches section 3's definitions: final `val` scalar and value-class fields make a value class, a
  `var` or an owned field an owned class, `copy` and `componentN` ordinary, `R.<init>`'s `ALIAS_STORE` kept.
- **The meaning sentences.** 2.3 and 4 for the kind and the call without its argument; 4 for the production; L40's last paragraphs for
  the call rule; 10e's paragraph for each validator row; `docs/ownership.md` 3 for data classes and the marker declaration, 6 for
  `OBJECT_METHOD`. Every row added has one.
- **The codes and their order.** `CLINIT_SIDE_EFFECT` for every clause on C; `VERIFIER_CHOICE` for C's version; `UNSUPPORTED_TYPE:<marker>`
  entry-only; `UNKNOWN_EXTERNAL:<callee>` with `at` for a failed marker call (the lifter's) and with `line` for a KD4 caller (the
  checker's); `OBJECT_METHOD` without detail. L38.5's and section 7's orders are stated.
- **The `OBJECT_METHOD` row** is recorded exactly, in the table's three columns and as a cautious rule, in `docs/notes/m6-t3a-text.md`
  section 2 and under "Needs a human", with the ownership of `docs/fixture-format.md` named; nothing names the code in a header yet.
- **No promise file, golden or product file changes**; no new `assumes` word; the schema string is unchanged (an optional member, as
  M4's `classes` and M5's `constants` were).

### Notes (not findings; for the repair commit if cheap, else for M6-T3b)

- **N18. `callees` may now name a rejected entry** (wording). An accepted caller's `callees` lists "the lifted targets of every call",
  so `use`'s lists `p.A#d$default(ILjava/lang/Object;)I`, whose entry is `REJECTED`. Until now every id in `callees` was an accepted
  entry, a fact a consumer could rely on without the text saying it. Section 8, "Marker entries", should say in one sentence that a
  caller's `callees` may name a marker method whose own entry is rejected, and `docs/scan.md`'s activation sentence reads the same way.
- **N19. The M3-T3c comparison of `achates lean`** (wording). `docs/ownership.md` 8 says `achates lean` "fails when they differ" (the
  manifest's `lean` and the emitter's name). With a function that has no entry, the text should say the comparison runs over the
  accepted entries, each of whose `lean` must be a function of the package, and that a function without an entry (a marker helper in
  S*) is no difference.
- **N20. A handler's start as a path into the invocation** (wording). L40 says the invocation "must not be a branch target". An
  exception table entry whose `handler_pc` is the invocation would enter it with the exception on the stack, which the verifier
  accepts for a one-parameter `$default(Ljava/lang/Object;)`; the caller is refused first (`EXCEPTION_HANDLER` at step 1, the row "the
  exception table is not empty"), so no model is wrong. Say "a branch target or a handler's start", or cite that row.
- **N21. Section 4's production sentence omits `C.<init>()V`** (wording). "runs its marker constructor and `Object.<init>()V`": the
  marker constructor calls C's `()V`, which calls `Object`'s; L38.4's read paragraph has it right ("code only in D, C when present,
  and `Object`"). Say "runs its two constructors and `Object.<init>()V`".
- **N22. PLAN §7 lists no `OBJECT_METHOD`** (the architect's, not the text's). PLAN §7's "Other reason codes" and §9.4's cautious
  examples name every code of `docs/fixture-format.md` 6.1 but this one; `docs/ownership.md` governs where it differs from PLAN §7
  (its own first paragraph), so nothing is wrong, but the person's view of the code list is PLAN's. A line in the M6 plan-change note
  when the fixture-format row is arranged would close it.
- **N23. Multi-rule patches** (no change needed). Three 10e patches also violate another rule (the id patch V-CALL-2, the `nullable`
  patch V-FLAG-1, the local patch V-LOC-1); section 10 allows a validator to report more than one rule for one fault and the tests
  match on the rule id, so each row's claim holds as written.

### What I tried that did not break it

The text's rules against members: C named like the marker class itself, C = a `java.*` name, two outer classes naming one C, C's
`()V` or marker constructor without `Code`, `ACC_ABSTRACT` or `ACC_MODULE` on C (each the JVM's answer or a grammar clause; all
`CLINIT_SIDE_EFFECT`); the production's `putstatic` naming a superclass's field (f must be declared by D); a second `LC;` static of D
(never written, never readable); a `$default` whose penultimate parameter is a reference (`aconst_null; aconst_null; invokestatic`:
the first null is an ordinary `const null`, `NULL_ELEMENTS` at the checker or `UNSUPPORTED_TYPE` for an `Object`); the invocation as a
method's first instruction (no instruction before: refused); the marker's `aconst_null` itself a branch target (allowed, and null on
every path); `lload s − 1` (unverifiable anyway, refused by the rule); an analysed lookalike `kotlin/jvm/internal/DefaultConstructorMarker`
(judged by the ordinary rules, the declaration granting no type); a value class's `equals-impl0` and `hashCode-impl` (static, other
names: outside KD4, as N13 says); a Kotlin `object` and an enum (C = D, D2). Every one is where the text puts it.

**Next.** The builder-trusted repair of F1 (two `}`), F2 (two spellings) and F3 (four file names in `docs/notes/m6-t3a-text.md`
section 3), with N18 to N21 if cheap; `make t0` in the hook (the text's examples that T0 reads are unchanged by the repair); no gate is
needed for a text repair of this size unless the operator asks; then round 2 of this review on the repaired commit, which reruns
`tests/fixtures/review/M6-T3a/run.sh` (green on a repaired copy of the two files, `build/rv6t3a-text/fixed2/`) and approves if nothing
else moved. The branch is not ready for its merge until then.

## The text, round 2 (reviewer, 2026-10-13): the repair `d87a59db`, the request at `e7baedad`

**Under review.** The repair diff `75af91c9..e7baedad`, limited as the brief says to F1 to F3, N18 to N22 and the check that nothing
else of the text moved: `docs/ir-spec.md` (4's production sentence, L40's call paragraph, 10e's V-MARK-2 and V-CALL-1 rows),
`docs/naming.md` ("Default-argument markers (M6)", the example's names), `docs/ownership.md` 8 ("Marker entries", the `lean` row) and
`docs/notes/m6-t3a-text.md` section 3, with `docs/notes/m6-t3a-text-repair.md` as the builder's record. Probes of seconds under
`build/rv6t3a-text/` (the text tool on `75af91c9`'s text and on two planted copies); the set ran on the head; no store, no gate, no set
run as a record (C1 beside me).

**The property.** Round 1's: the text says what the approved redesign says and nothing more; its own examples and lists are right
(each 10e patch is one JSON text that applies to the example and makes its row's requirement false; the example's helper has the name
"Names" rule 2 and the product give it; the rule 3 (c) list names every written fixture whose construct KD4 reads). The repair changes
no rule.

**Verdict: approved.** No finding. **The branch is ready for its merge after C1 closes** (then the operator's green merge gate).

### The repair, item by item

- **F1 closed** (was wording only). V-MARK-2's second patch and V-CALL-1's first each lost one `}`; all nine patches parse as one JSON
  text and apply to the example. Each still violates its row: the V-MARK-2 patch assigns to `marker`, the name of the example's marked
  parameter; the V-CALL-1 patch gives the call of `p.A#d$default(ILjava/lang/Object;)I` two `args` where the callee has one ordinary
  parameter. The set now checks this for all nine (`tools/text10e.py` step 2b, below), not only the parse and the pointer.
- **F2 closed** (was a claim false on the text's own example, not on a member). Both places read `p.A.«d$default»`, the function and the
  call `_root_.p.A.«d$default» x`; the set derives the expected spelling from the product's `lean` for `p.B#d$default(I)I` and agrees.
  `d_default` is left nowhere in the text (the set's README and `expected/reading.md` keep it only as the record of F1 and F2).
- **F3 closed** (was wording only). Section 3 of `docs/notes/m6-t3a-text.md` names the five files with their paths. The five exist, and
  the reasons the sentence gives them are the census pin's: `ownership.Pair`'s three `INVOKEDYNAMIC` with the type rows of `Object` and
  `String`, `MyInteger.equals` `UNSUPPORTED_TYPE:Ljava/lang/Object;` and `UNSUPPORTED_INSN:instanceof`; ten entries, zero accepted
  (`expected/kd4-census.txt`, unchanged).
- **N18 taken.** Section 8, "Marker entries": "An accepted caller's `callees` may name this marker method whose own entry is rejected."
  `docs/scan.md`'s activation sentence ("the entry and its transitive callees") reads the same way and needed no edit.
- **N19 taken.** The `lean` row says the comparison runs over accepted entries, each naming its function in the package, and that a marker
  helper in S* with no accepted entry is no difference. That is the comparison the product already makes (`Manifests.requireLeanNames`
  walks the manifest's `ACCEPTED` entries against the emitted names and never the reverse), so M6-T3b changes no check here.
- **N20 taken.** L40 cites step 1's row "The exception table is not empty", `EXCEPTION_HANDLER`, which is the row of section 7's step-1
  table; an invocation at a handler's start is refused before L40's test is reached, as round 1 said.
- **N21 taken.** Section 4: "runs its two constructors and `Object.<init>()V`", agreeing with L38.4's read paragraph.
- **N22** stays the architect's (STATUS "Needs a human"; the repair note's "N22/N23" paragraph has the labels right). **N23** needed no
  change: multi-rule patches are allowed by section 10, and the set's new check reads each patch against its own row only.
- **Nothing else moved.** `git diff 75af91c9..e7baedad` touches four text files in exactly the hunks above (14 insertions, 9 deletions),
  plus `STATUS.md`, the new `docs/notes/m6-t3a-text-repair.md` and this file. No product, fixture, golden, promise or governance file;
  no new `assumes` word; the schema string unchanged.

### The set (`tests/fixtures/review/M6-T3a/`, this round)

`bash tests/fixtures/review/M6-T3a/run.sh .`: **ok, exit 0** on the head, W6.2 s, raw CPU about 10.6 s (user 10.1 s, sys 0.5 s); every
pin equal (48 loader lines, 100 classes, 55 markers; 34 accepted / 118 rejected entries with their `lean=`; KD4 census 10 / 0).
`tools/text10e.py` gains step 2b: every `m6-default` patch is read from its own row of 10e's table and, after applying, the row's
requirement is checked on the patched document (and holds on the unpatched one). Red on `75af91c9`'s `docs/ir-spec.md` (F1's two
patches, "Extra data") and on two plants (V-MARK-2's `assign` target renamed to `x`: "leaves `V-MARK-2` satisfied"; V-CALL-1's `insert`
at `args/1` made a `set` of `args/0`: "leaves `V-CALL-1` satisfied"); green on the head. No new fixture file carries the marker; the
set's judged files are unchanged.

### What I tried that did not break it

The repaired patches against the other rows (each still violates only what N23 listed); the `lean` row's new sentence against the
product's check (no reverse comparison exists to contradict it); the `EXCEPTION_HANDLER` citation against a handler whose `handler_pc`
is the invocation (step 1's row fires on any nonempty table, `at` the first entry's `handler_pc`); the F3 sentence's reasons against the
census of both compilers' manifests; a search for `d_default` and for a `"null"}}}` in `docs/` and `plan/` (none outside the round-1
record). The repair note's claims (nine patches, the name, the ten entries, no gate asked) match what I measured.

**Next.** Nothing for the text. The branch waits for C1's close, then the operator's merge gate (`ops/finish`). M6-T3b reads the
repaired text; its module tests take 10e's nine patches as they stand.
