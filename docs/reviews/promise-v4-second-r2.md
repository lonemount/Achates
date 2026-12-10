status: findings for the person (promise v4, round 2, second opinion; no approval or rejection)

# M6-P1 — promise v4, second opinion, round 2

2026-10-13. Reviewed head `d05b54c0`; promise text `910eba7a`. Ranges: `db9ab030..d05b54c0 -- docs/promise/` (round 2), `main...d05b54c0 -- docs/promise/` (all v4). Read my round 1 (`promise-v4-second.md`), the five promise documents, the summary's section 8 followed by its round-2 rows and wording explanations, decision **M6-P1, round 2**, PLAN §§9, 11.7 and 13, and the ownership type/value rules. Read KS1, KS2, KS4 and KS7 from `M6-T4a:plan/M6-tasks.md` at `8dcd6a19`, and KU3/KU5 from `M6-T2a:plan/M6-tasks.md` at `cfdd810c`. These designs are not implementations on this branch.

**Independence disclosure.** I opened neither `docs/reviews/promise-v4.md` nor `docs/reviews/promise-v4-r2.md`, nor any of that reviewer's probe sources. History used hashes and dates only. I read the architect's permitted section 8, including its account of the other review's round-one findings. However, the required initial `STATUS.md` read also exposed the other reviewer's round-two result: the signed-jar/sealed-package finding and its wording notes. Thus this pass is not blind to that result. The sources and probes below are fresh, but S3's agreement with that result is corroboration, not an independently discovered finding. My round-one review also records its earlier independence limitation.

**Property.** Every execution covered by A must admit an abstraction of its arguments, including the actual variants' fields, and satisfy the package's equality and shape rules. The description of library identity and of what the tests establish must distinguish mechanisms of the tool from conditions imposed on an execution.

**Result.** S1 and S2 are repaired, as are N1–N3. N4 has an explicit mechanism and implementation order now, but the sentence describing that mechanism overstates it (S3). I found no new execution inside the revised A whose node argument lacks an abstraction. The result is for the person; it neither approves nor rejects v4.

## 1. Disposition of my round-one findings and notes

| Round 1 | What I checked in round 2 | Result |
|---|---|---|
| S1, missing variant fields | `assumptions.md` §1 adds each named node's list to the smallest closed set; the field rule then applies to those classes too, repeatedly. The example under `closed_world` explicitly places my `D extends L` execution outside A. | Repaired. Intermediate nodes, a node inside a field, and another variant's leaf-typed field all participate; see the nested probe below. |
| S2, impossible node inputs | §5 defines exact classes as the node's variants, makes each in turn, checks hooks against the fresh loader's classes, and checks reachable fields by their declared types. `soundness.md` §7 carries the variant exception. | Repaired as a specification of the future harness. The exactness rule for a leaf is retained. Tag encoding remains an implementation obligation, with one wording note below. |
| N1, meet-only explanation contradicts case 3 | `soundness.md` §3.1 confines that explanation to cases 1 and 2 and explicitly states the global condition for case 3. The node equality row now states the same exclusion. | Repaired. An unused changed variant below the relevant node still excludes the execution; merely holding an unrelated loader's hierarchy does not. |
| N2, five exception classes | Standing condition 2 names exactly KS4's five, gives the Kotlin pin as reference, and describes the two compiler-generated throws. | Repaired. `ReadAfterEOFException` is not promised a no-argument constructor: the sentence says a constructor that L35 models. My round-one constructor measurements remain applicable; I did not rerun them. |
| N3, flat representation imposed | The node row refers to the value standing for V and the V structure it holds, rather than requiring an immediate V constructor of N. | Repaired. Both `N.v structure` and `N.i (I.v structure)` can meet it. Naming must give an unambiguous variant under either encoding. |
| N4, unsettled library-name mechanism | KU3 now specifies CP1–CP4 and P2k; section 8.3 and decision items 11–12 name their builders, the scan repair, and their order before activation. The new Analysed-classes bullet addresses the meaning of a classpath name. | Answered as a design/dependency, not established as implemented. S3 below remains in the wording that carries it. |

The summary accurately accounts for the changes to my six items. Its claim that the classpath wording states precisely what the mechanism guarantees needs the qualification in S3. The exception list, input rule, encoding and case-3 changes also match the other round-one topics as section 8 describes them; I did not consult the underlying review to re-audit that description.

## 2. S3 — Classpath reading is promised more broadly than KU3 guarantees

**Where:** `assumptions.md` §1, *As the JVM's class loaders read it*; `soundness.md` §5 item 2, the carried KU5.3 sentence. The former says the tool reads every element as the JVM's loaders do or stops, and that a document's class files are those from which those loaders can define a class. The latter repeats the read-or-stop promise. Neither carries KU3's explicit **Not claimed** exceptions.

**Concrete class of scenarios:** ordinary root class entries with valid bytecode and matching paths, but jar signature or package-sealing metadata makes the standard loader refuse them. There are no versioned class files, manifest `Class-Path`, duplicate zip names or wrong `this_class` names. CP1–CP4 therefore do not stop these runs. The non-library package also does not trip P2k if the pinned library is present. KU3 explicitly elects not to refuse signed or sealed jars and places their failures under the standing conditions instead.

**Fresh signed-jar probe.** Compile `package seal; public class B { public static int f() { return 7; } }`, jar it, and sign it with a disposable local key. Recompile the method to return 8 and replace only `seal/B.class`, retaining the original signature entries. On the pinned JVM, through fresh `URLClassLoader`s with the platform loader as parent:

```text
signed.jar=7
changed-signed.jar=java.lang.SecurityException: SHA-384 digest error for seal/B.class
```

On the changed jar, this branch's `achates extract --entry 'seal.B#f()I' --compiler javac` exits 0 and writes one method, zero refused, with a constant return of 8. Thus the class bytes are readable by Achates while the standard loader refuses to read them as a defining class. This is not an accidental new CP1–CP4 case: KU3 expressly preserves it.

**Fresh sealed-package probe.** `first.jar` contains `seal.A.f() = 3` and a main manifest attribute `Sealed: true`; `second.jar` contains `seal.B.f() = 7`, without sealing. In one ordinary `URLClassLoader` over those two elements, load A then B:

```text
zip class entries=[seal/A.class]
zip class entries=[seal/B.class]
A=3
B=java.lang.SecurityException: sealing violation: package seal is sealed
```

Achates extracts B from the same ordered pair and writes a document with zero refused methods. The loader's failure depends on its package state and jar origins, which enumerating root class entries does not reproduce.

**What this does and does not show.** These runs refute the unqualified read-or-stop description of the proposed mechanism. They do not refute the model's claim on an execution satisfying A: the direct invocation in the signed case never enters B at all, and KU3 already identifies the corresponding loader failures as outside its guarantee. Nor does this challenge P2k's narrower conclusion that a class successfully loaded from the specified path in a library package has the pinned library's bytes. A loader that refuses a class has not loaded substitute bytes.

**Repair direction:** state the name/byte-selection guarantee conditional on successful loading, and explicitly carry KU3's signature/sealing exclusions into the description of read-or-stop. Keep separate the structural forms on which the tool really stops. Do not reinterpret “can define a class” as successful class creation in every package/security state, and do not silently narrow the main claim or add a new manifest word to repair an explanatory sentence.

PLAN §9's ordinary differential harness does not authenticate or seal these jars; arithmetic conformance and the normal fixture build cannot establish this loader guarantee. The small probes make the discrepancy testable, but a future implementation of CP1–CP4 alone will not remove it. This is the same topic exposed in STATUS, independently reproduced here, not a second independent discovery.

## 3. What the hierarchy attacks established

### The new reach survives nesting

Fresh analysed classes, all in package `p`:

```text
abstract sealed N permits I, Empty
abstract sealed I extends N permits V
final Empty extends N
final V extends I { H h; }
final H { Q q; }
abstract sealed Q permits W
final W extends Q { L child; }
class L { int value; }
Entry.node(N n) { return 7; }
```

An outside directory, not part of the analysed build, contains `final D extends L`. Constructors initialize the fields. Run the control `V(H(W(L(11))))` and attack `V(H(W(D())))` (D's constructor initializes the inherited value to 11). An independent traversal of the textual closure and reflection-based check of the proposed exact-class rule report:

```text
old names=[N]
round2 names=[Empty, H, I, L, N, Q, V, W]
node(control)=7, node(attack)=7
node exact variant=true, intermediate=true, empty=true
deep child exact control=true, attack=false
```

This is a probe of the JVM shape and a direct reading of the rule, not a test of a future checker. The old closure concealed L; the new closure names it and case 2 excludes D, even though `node` never reads the field. Starting the same closure at H or I reaches the relevant fields too. Every step is recursive closure, not a one-level expansion of the parameter's node. The fields form no cycle. Arrays of object types and recursive node fields remain outside the specified subset, rather than missing edges of this proof.

For an admissible input, argue by its declared type: scalars/primitive arrays have the existing rows; a final or exact leaf object reduces to its fields; a node reduces to an analysed final variant and then that variant's fields. The list and field closure makes the necessary leaf/node exclusions apply at every such reduction. KS2's restrictions prevent open field types or an unrepresented cycle. I found no surviving S1-shaped input.

### Sibling loaders and delegation

Two sibling `URLClassLoader`s load the same original N hierarchy, both with the platform loader as parent. The second loader's Empty is not an instance of the first loader's N. Calling Entry from the second loader succeeds despite the first hierarchy still being loaded:

```text
siblings same name=true, same class=false, foreign below=false
sibling input result=7
```

Thus case 3 need not exclude successive fresh-loader runs: runtime inheritance uses class identity, and the new own-name clause is limited to the loader relevant to m. Comparing just binary names would be wrong.

Next, a parent loader defines a replacement `p.N` that is concrete and extends Object. A child defines the original bytes of Entry, delegating N to that parent. Entry's unchanged constant-return method accepts an actual N instance:

```text
delegated node concrete=true, entry defined child=true, node defined parent=true, child loads same=true
replacement node result=7
```

The replacement need not extend any original node. The new clause nevertheless catches it because it explicitly includes loading **by delegation**. An additional variant under a changed root, a changed intermediate node, and a non-final replacement for a final variant have the same exclusion: the root/intermediate name is named through the lists, or the replacement extends the relevant node. A final variant with changed fields is outside for the same reason. I found no need to broaden the clause to unrelated fresh loaders.

**Wording note N5:** the explanatory bullet *The node by its name* ends by saying that a class another loader defines is not the class whose objects m holds, and case 3 does not speak of it. Read literally this is false for the delegation probe. The operative definition already handles it correctly. Say “another loader to which this loader does not delegate that name,” or specifically “an independent fresh loader”; the harness example is sound. This is an explanation to align, not a gap in A.

### Inputs and variant equality

The revised exact-class set accepts V for N or I and Empty for N while still refusing D in an L field. The field check must inspect the actual variant's declarations; the text now provides that rule. A same-named variant from a sibling loader fails the fresh-loader identity check. Nullable nodes add `none`, without changing any non-null variant check. The ordinary ownership/tree requirements still exclude an illicit shared mutable input; enumerating a variant creates no exception to them.

**Wording note N6:** `soundness.md` §7 still says generally that the value format writes an object by its declared class's fields. `assumptions.md`'s final paragraph correctly limits that observation to a leaf class. Limit §7 likewise, or explicitly mention the node tag. With `N permits A, B`, both final and fieldless, a correct `mk(): N` returning a new A and a faulty model returning B cannot be distinguished by fields alone. The node equality row distinguishes them, and the summary routes the tag tests to the future harness. This is not a demand for a flat encoding: either encoding must retain the variant. No current bridge implementation is claimed tested here.

## 4. The library conditions and the five classes

Both changes to KU5.3 have a reason: “the pinned standard library's own” supplies the missing antecedent for “jar”; behaviour rather than byte identity is the condition on runtime replacements. For example, a replacement unsigned comparison that agrees at `(0, 0)` and differs at `(0, -1)` is not excluded by the Behaviour bullet merely because the method has different code. It is excluded on the call where it differs. A replacement class loaded before entry with a changed method that the activation never calls also does not violate this bullet merely by existing. The other standing conditions must still hold.

**Wording note N7:** read “binds what it does” and “behaves otherwise” as referring to the methods called on the actual values of this activation, precisely as the unchanged Behaviour bullet says. Adding that qualification would prevent the new explanatory sentence from sounding like global behavioural equivalence of an entire class. This is the intended direction of the second wording change; restoring the design's blanket exclusion would lose it.

Standing condition 2 now names `NoWhenBranchMatchedException`, `KotlinNothingValueException`, `UninitializedPropertyAccessException`, `KotlinNullPointerException`, and `io.ReadAfterEOFException`, exactly KS4's set. Its reference to L35 limits constructor descriptors; the four additional names do not promise every constructor of those classes. The description of Nothing's generated throw and of the exhaustive-when default arm is consistent with the design. Reading a pinned constructor to establish its trivial form does not establish that the program's different library copy behaves the same, so the new *Did not read* explanation has a real job. Conversely, loading the identical pinned copy does not waive the condition; it makes the required behaviour straightforward. Dropped constructors remain distinct from `externals`, as §5's exception says.

The same explanation should be understood as a category of code modeled without lifting its runtime body, not as an incidental filesystem-read test: KU3's closure listing reads pinned bodies while constructing the model. I found no further assumption word needed. The five-class sentence and this paragraph answer my N2 and the section-8 topics about constructors. The unchanged license and proof-template texts introduce no v4-specific issue in this pass; this is not a new upstream license audit.

## 5. Evidence, limits and handoff

All probes are scratch under `build/review-probes/promise-v4-second-r2/`. No fixture marker, review set, evidence-store record, golden, product, promise or lock edit. The durable evidence is the programs, commands and outputs in this review. API/spec observations are recorded here within the reviewer's allowed paths.

The sources compiled with pinned Temurin `21.0.12.1+1`, `javac --release 21 -g` for program classes; runtime commands used `java -Xverify:all`. `probe.py` builds/runs the hierarchy, loaders and split jars; `signed.py` builds/signs/changes/runs the signed jar. Extraction writes only scratch JSON. These are short exploratory probes, not timed review sets or tier records.

| Operation | Wall s | Child CPU s | Result |
|---|---:|---:|---|
| Analysed hierarchy compile | 0.277 | 0.465 | exit 0 |
| Outside classes and traversal compile | 0.393 | 0.689 | exit 0 |
| Hierarchy run | 0.065 | 0.078 | exit 0; outputs above |
| Replacement node compile | 0.271 | 0.468 | exit 0 |
| Loader driver compile / run | 0.358 / 0.071 | 0.628 / 0.090 | exit 0 |
| Sealed-jar classes compile | 0.292 | 0.498 | exit 0 |
| Sealing driver compile / run | 0.400 / 0.074 | 0.722 / 0.090 | exit 0; expected exception caught |
| Sealed-jar extraction | 0.303 | 0.460 | exit 0, one method, zero refused |
| Disposable key / signing | 0.396 / 0.274 | 0.727 / 0.485 | exit 0 |
| Replacement class / signature driver compile | 0.272 / 0.343 | 0.469 / 0.583 | exit 0 |
| Signed control and changed-jar run | 0.127 | 0.153 | exit 0; expected digest error caught |
| Changed-signed-jar extraction | 0.261 | 0.415 | exit 0, constant return 8 |

Specification references: [JVMS 21 §5.3](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.3) distinguishes initiating from defining loaders and identifies runtime classes by name and defining loader; [§5.3.5](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.3.5) checks inheritance when deriving classes. [URLClassLoader](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/net/URLClassLoader.html) and [ClassLoader](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/ClassLoader.html) document the loading/definition APIs and security failures. The concrete outcomes above are measurements of the pinned implementation, not inferences that every JVM accepts identical classpath metadata.

No finite probe proves the main claim. In particular, PLAN §9 does not explore arbitrary runtime replacements or all loader histories; the normal harness intentionally builds inputs that meet the exclusions. The reach and loader arguments must therefore hold by the definitions, independently of the harness. S3 concerns an additional tool guarantee, not a newly found unsound model.

Validation and final commit are recorded below. No gate runs in this step: the specific brief says “no store, no gate, no review set as a record.” The second-opinion step is complete; M6-P1 remains in progress for the person's disposition of round 2 and approval, then its post-approval `make check-promise` and single gate. No trusted implementation paths changed, so this session creates no `status: requested` implementation review.

`git diff --check` passed. Required foreground `make t0` passed: wall 4.1/180 s, judged CPU 4.5/120 s, f1.00, Q2/1; Gradle memoized, no fixture or differential result affected. The ordinary commit hook enforces T0 again.
