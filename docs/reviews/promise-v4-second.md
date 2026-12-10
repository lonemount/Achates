status: findings for the person (promise v4, second opinion; no approval or rejection)

# M6-P1 — promise v4, second opinion

2026-10-13. Draft: `main...a3065528 -- docs/promise/` (the promise text last changed at `db9ab030`). Read all five promise documents, `docs/notes/promise-v4-summary.md`, decision **M6-P1**, PLAN §§9, 11.7 and 13, and the relevant ownership and fixture-format rules. Design references: `M6-T4a` at `2683ea7b` (KS1, KS2, KS4, KS6–KS8, M6-P1 and M6-T4e), and `M6-T2a` at `481b5530` (KU3–KU5). Neither design is an implementation on this branch.

**Independence limitation.** I did not open `docs/reviews/promise-v4.md`, any other promise review, or the first reviewer's probe sources. The continuation instruction required `git log --oneline main..HEAD`; the subject of `a3065528` contains the first review's four finding summaries, which that command exposed. This is therefore a separate examination of the text and fresh probes, but cannot honestly be called blind to those summaries. S1 below was derived from the named-class definition and checked with a new probe. The person should take this limitation into account when judging the independence requirement.

**Property.** Every execution covered by A must have an abstraction of all its arguments, including the fields of the actual variant of a node, and the generated function must agree under the package's exact equality and shape rules. Extending the available models to Kotlin library methods must preserve the pinned-behaviour condition and describe honestly what the tests can establish.

**Result.** S1 is a gap in the proposed boundary's assumptions: a valid input has no abstraction even though none of its conditions excludes the execution. S2 contradicts the promised test construction. N1–N4 identify wording and implementation dependencies to settle before approval. These are findings for the person, not an approval or rejection, and not a claim that today's tool accepts the proposed M6 boundary.

## S1 — The named-class closure omits the fields of a node's variants

**Where:** `assumptions.md` §1, *Classes that an activation names*; §2, `closed_world` case 2; the new node row of `same-behavior.md` §2; `soundness.md` §§1–3. KS2.1–2 admits the types below once M6-T4e takes nodes at the boundary.

The definition starts from the classes of parameters, results, locals and allocations, and closes through fields of those classes. It does **not** close through a node's variants. A fieldless node therefore conceals its variants' field types from this set, although the new equality row descends into precisely those fields.

Concrete program, each public class in its own file in package `p`:

```java
// The analysed directory contains these four classes only.
public abstract sealed class N permits V { public N() {} }
public final class V extends N {
    public L child;
    public V(L child) { this.child = child; }
}
public class L {
    public int value;
    public L(int value) { this.value = value; }
}
public class Entry {
    public static int node(N n) { return 7; }
    public static int direct(V v) { return 7; }
}

// Another runtime classpath element, NOT given to Achates:
public final class D extends L {
    public int tag;
    public D(int value, int tag) { super(value); this.tag = tag; }
}
// The caller, before the activation:
V v = new V(new D(11, 23));
int answer = Entry.node(v);
```

`N` is a closed node with the one final variant `V`. `L` is a leaf class in the analysed document: `D` is not on its classpath. `V` is an owned class whose field has a supported leaf type; there is no recursive field type and no field on `N`. The root's constructor is the trivial delegation. Thus KS1/KS2 do not refuse this tree or its types.

For `node`, the named-class set is exactly `{p.N}`. Its body has no call, allocation or reference local beyond its parameter, and `N` has no field. The IR's inclusion of the `V` and `L` records does not make the activation name them: the promise explicitly defines the **smallest** set by the listed operations, rather than every class record in the document.

The execution satisfies the draft's conditions:

1. `n` and its sole reference field are non-null. The heap is a tree, no static reaches it, and there is one argument, with no concurrent writer. There is no range condition.
2. Case 1 of `closed_world` is vacuous: the method makes no call. Case 2 is vacuous: the activation names no leaf class. In particular it does not name `L`.
3. Case 3 holds: `V` is the analysed final variant with the original bytes. `D` extends `L`, **not `N`**, so is not an outside subclass of any named node.
4. The analysed classes have their original bytes in one defining loader and unnamed module. Linking `Entry.node` needs no `D`; no lifted symbolic reference names it. The outside caller constructs the argument before entry. No initializer runs during this two-instruction method, and there is no exceptional condition.

Yet `n` has **no model value**. The node row requires `V`'s case; the final-class row then compares `V.child` by its declared type `L`. The leaf row requires an object of exactly `L`, and expressly gives an object of `D` no model value. `soundness.md` §1 consequently has no abstraction to which it can apply the generated function. Returning the constant 7 does not remove the requirement to abstract its argument.

**Control:** `Entry.direct(v)` names `{p.V, p.L}`. Case 2 then excludes the very same argument, as v2 intended. `Entry.node(new V(new L(11)))` has an abstraction and is an ordinary positive control.

**Measured:** pinned Temurin `21.0.12.1+1`, `javac --release 21 -g`, separate analysed and outside output directories, runtime `-Xverify:all`. Both node calls and the direct call return 7. `javap` shows both methods as just `bipush 7; ireturn`; the node descriptor/local names only `p.N`. Reflection confirms `N` permits `V`, `V` is final, the actual child is `p.D`, its field type is `p.L`, and `D` is not assignable to `N`. A small independent traversal of the promise's field-closure rule prints the two sets above; this is a reading of the definition, not a measurement of a future checker.

**What needs deciding:** close the definition through each named node's variants and then through their fields, transitively. This makes `L` named and case 2 do its existing job. The same reach must cover a node inside a field and a variant below an intermediate node. Alternatively the subset would have to refuse these boundary types. An implicit additional assumption that all values are already representable would narrow the claim and hide this gap; it is not in the draft.

**Why PLAN §9 misses it:** the harness builds inputs from the analysed build alone; moreover its present exact-class check excludes this child's subclass. A golden can show all the right records and a differential test can pass every generated input while the quantified boundary claim remains false. S1 needs a change to the promise's reach, not more ordinary generated inputs.

## S2 — The promised input construction forbids every non-null node value

**Where:** `assumptions.md` §5, the `closed_world` construction, now extended by “Case 3 (M6) is met the same way”; `soundness.md` §7's hook description; `docs/fixture-format.md` §9.1. M6-T4e's builder step explicitly proposes building a node input as each of its variants.

Take the positive control above: `Entry.node(new V(new L(11)))`. It satisfies A and the new value row. But the default construction in §5 asks for `N`'s own constructor, and `N` is abstract. A hook returning the `V` fails the requirement that its runtime class be the declared class itself. The same contradiction occurs for a final holder with a field declared `N`: the reachable-field exactness check rejects the valid variant. Nullable nodes do not solve it; testing only `null` omits every non-null case.

The fresh-loader explanation establishes where classes come from, but does not make this hook rule satisfiable. In the probe, even the positive control's `V.getClass() == N.class` is false. This is a contradiction between the new tested domain and the package's account of how its tests reach it, not an argument for accepting an arbitrary subclass.

**Repair direction:** state the node exception to exact runtime classes: the runtime class must be an analysed variant of the declared node; validate and build its fields by that variant's declarations, recursively. Keep exactness for leaf classes. Carry it to §9.1, the input builder and the value bridge before M6-T4e's activation. Include two variants with equal field values (including two empty variants), so a comparison that discards the variant tag fails. PLAN §9's differential and monitor checks can test this once the construction admits those inputs; today the wording disallows them.

## N1 — Scope the “only where the activation meets” explanation to cases 1 and 2

`soundness.md` §3.1, *Where A is wider than PLAN's list*, says the word excludes an execution only through its receiver or a leaf-class object that it meets. Case 3 deliberately quantifies over classes created anywhere in the JVM before or during the activation. The decision explicitly retains that stronger form.

Scenario: analyse `N permits V, W`, both final. At runtime load the original `N` and `V`, and a different build of `W`, without passing or reading any `W` object in `node(new V(...))`. The runtime `W` still extends `N` under its permitted name, but is outside the analysed classes by the draft's definition. Case 3 excludes the execution even though no such object is met. The broad “only” explanation does not. This is a textual scenario, not an additional probe; no inference that it satisfies all of A is needed to demonstrate the different descriptions of `closed_world`.

The new node equality row says meeting an outside subclass is sufficient for exclusion, which is true; it does not itself say that is the only exclusion. Retain case 3's chosen meaning and qualify the §3.1 explanation. The normal harness never substitutes another build, so does not resolve this wording difference.

## N2 — Synchronise the constructor example with KS4's actual class of exceptions

At `2683ea7b`, KS4 models five library exception classes. `assumptions.md` §3's fourth kind says a modeled constructor of a library exception class and then names only `kotlin.NoWhenBranchMatchedException` in parentheses. The leading words can be read as the general class, with the parenthesis an example; read as an exhaustive identification, they are stale. The summary and decision still describe KS4's addition as that one constructor.

Concrete reachable program: `static void fail() { throw new kotlin.KotlinNothingValueException(); }`. Its no-argument constructor is the same trivial superclass delegation as the named example. A fresh Java probe compiled against the pinned 2.4.20 jar constructs and throws all five: `NoWhenBranchMatchedException`, `KotlinNothingValueException`, `UninitializedPropertyAccessException`, `KotlinNullPointerException`, and `io.ReadAfterEOFException` (the last takes a `String`; it has no no-argument constructor). Each is caught with its exact binary class name. `javap` confirms the trivial admitted constructor forms of the four additional classes.

Spell the parenthesis as an example or list the five, and update the summary under decision M6-P1 item 8. Do not turn dropped constructors into `externals`: the general Behaviour condition already covers them, and the IR has no external call for them. I found no need for a new assumption word here.

## N3 — The flat equality row restricts KS2.2's two representation choices

KS2.2 permits either one inductive case per final variant, or one per directly listed class with an intermediate node's type as payload. The draft says the value is **V's case of N's type**, whose payload is compared by the final-class row.

For `N permits I`, `I permits V`, with `N` and `I` abstract and `V` final, a nested representation is `N.i (I.v value)`. There is no `N.v` case and `N.i`'s payload is an inductive, not `V`'s structure. The flat representation `N.v value` satisfies the draft literally; both can implement the same behaviour, but the draft does not literally describe both.

Choose the flat representation in the design, or define the row in terms of the recursive tagged representation. This is a design-to-promise consistency note, not a runtime counterexample. A Lean build checks either representation's types and cannot choose the intended meaning of the sentence.

## N4 — The library-name guarantee still depends on an unsettled tool mechanism

`soundness.md` §5 item 2 newly says a run holding the pinned library stops on an analysed class in one of its packages, and cites `docs/ir-spec.md` 2.6. KU3's P2k is still a design on another branch; the cited text on this branch contains no P2k rule. The summary itself records the unresolved multi-release case and requires a later KU5 change to be carried here.

Concrete scenario from that supplied summary: a non-platform jar with only `META-INF/versions/9/kotlin/jvm/internal/Intrinsics.class`, selected by the program's JVM. The promise's *Analysed classes* definition says every non-platform class file on the classpath, while the index reading discussed in the summary sees root entries. Those are not yet one specified meaning of “analysed class.” Similarly, “the class file of that name” in standing condition 1 needs a decision for a jar containing root and versioned entries with different bytes.

I did not repeat that design's probes or inspect its review. This is a documented unresolved dependency, not a newly reproduced tool failure. A replacement `Intrinsics` that behaves differently is outside A under standing condition 2; it does not by itself refute the main claim. But a condition on program behaviour does not establish the separate promise that Achates stops a tool run. Carry the settled KU3/KU5/index meaning into the draft and summary, and specify when P2k must hold, before treating this sentence as an implemented guarantee. Merely testing the pinned library's arithmetic cannot verify classpath identity.

## What held, and the limits of these checks

- For an ordinary closed class hierarchy, the new row discriminates variants even when their fields are equal, and its nullable wrapper distinguishes `none` from a non-null variant. The field recursion in S1, not the top-level tag, is the missing reach.
- A mutable variant is an object of a final class; its owned fields remain in the footprint. I found no need to add a second copy of that object to the footprint just because its declared type is a node.
- An intermediate node has the variants below it; an outside subclass of a named node is excluded by case 3. Interfaces remain outside the design, so the proposed row does not silently rely on the verifier enforcing interface membership.
- Admitting Kotlin externals changes the model-side classification. Standing condition 2 already binds the behaviour of every unread method called in the activation, including dropped constructors. Pinning a model to `[kotlin]` and giving it conformance cases does not require another manifest word.
- The trusted-base wording places the node mark on the lifter and the new library models in `AchatesExec`; a forged class record is a trusted-code error, not a new assumption to hide it. Nothing here proves the future implementation correct.
- The unchanged license and proof-template documents add no v4-specific ambiguity. This pass made no new upstream license evaluation and did not inspect other promise reviews.
- PLAN §9 cannot establish divergence, arbitrary runtime classpath substitutions, outside writers, or all named-module/loader scenarios through its ordinary finite runs. The package largely acknowledges those limits in §7. S1 shows why the text must still close the input domain independently of the harness.

## Evidence and continuation

All new probe files are untracked scratch under `build/review-probes/promise-v4-second/`; no fixture marker, review set, evidence-store entry, product change or golden change was made. The examples and outputs above are the durable record, as the task brief requests. API/spec observations are recorded here within the reviewer's allowed paths.

The hierarchy probe compiled the analysed files and outside files separately, then ran:

```sh
java -Xverify:all -cp build/review-probes/promise-v4-second/analysed:build/review-probes/promise-v4-second/outside p.Probe
```

Output:

```text
node/control=7, node/attack=7, direct/attack=7
names(node)=[p.N], names(direct)=[p.L, p.V]
N permits=[class p.V]
V final=true, D below N=false
child runtime=p.D, declared=p.L
hook exact node=false, hook exact child=false
```

Timings (Python `monotonic`, child user+system CPU; no tier budget changed): hierarchy compile 0.403 wall / 0.889 CPU s; outside compile 0.509 / 1.310; runtime 0.109 / 0.146; `javap` 0.156 / 0.337. Exception compile 0.471 / 1.154; runtime 0.088 / 0.107; `javap` 0.198 / 0.479. All final commands exited 0. The initial timing attempt found no `/usr/bin/time`, and an initial exception source incorrectly called a nonexistent no-argument `ReadAfterEOFException`; both were corrected before these runs.

Specification consulted: [JVMS 21 §4.7.31](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.7.31) defines the permitted-subclass attribute; [§5.3.5](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.3.5) gives the superclass and subclass-creation checks. They constrain the inheritance edge `N`–`V`; they do not seal the unrelated declared type of `V.child`. The pinned-JVM run above verifies that distinction for S1.

Validation: `git diff --check` passed. The required `make t0` passed (7.6 wall seconds, 8.6 judged CPU seconds, f1.00, Q4/1, share 240 CPU seconds; Gradle memoized, no fixtures or differential affected). The ordinary pre-commit hook runs again when this review is committed. No `make gate` ran: this second-opinion brief expressly forbids it. Decision M6-P1 item 9 keeps the parent task in progress until the person settles the draft, approves its hashes, and the post-approval `make check-promise` and single gate run. This review changes no promise file or approval lock and issues no approval on the person's behalf.
