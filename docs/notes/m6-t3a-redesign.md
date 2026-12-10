# M6-T3a: the redesign after step 0's round 1 (architect, 2026-10-13)

The evidence for decision "M6-T3a, the redesign" and for `plan/M6-tasks.md`, "Task 3: the design" as redesigned. Round 1 is
`docs/reviews/M6-T3a.md`, "Step 0, round 1" (reviewer, `89a77360`); its set is `tests/fixtures/review/M6-T3a/`. Cited from the plan
as "the redesign note, section n".

## 1. What each finding and note became

| Round 1 | The redesign (`plan/M6-tasks.md`, "Task 3: the design") |
|---|---|
| F1: KD2's production cannot run under L38.4's loader, which defines D alone | KD2, *the loader*: the fresh loader defines exactly N(D), which is D and the class C that D's production names. Both come from the unit's indexed bytes; every other name is the platform's or fails. D4's isolation claim is amended to "the bytes of the classes of N(D)" |
| F2: no class-file version clause on the companion | KD2, *the version*: L38.4's major-50 refusal (`VERIFIER_CHOICE`) is read of C's bytes as of D's, before either is defined |
| F3: no rule refuses a data class's `hashCode()` | KD4: a lifted instance method `equals(Ljava/lang/Object;)Z`, `hashCode()I` or `toString()Ljava/lang/String;` is refused in the checker's own judgement, by its name, descriptor and `static` flag alone |
| N1: the companion's name | KD2, *the production*: any C ≠ D and any static final field f of D with descriptor `LC;`; the conditions are on C's bytes |
| N2: the caller's argument | KD3, *the call*: taken only when the instruction before the call is `aconst_null` and the call is not a branch target |
| N3: the marker in the manifest and the harness | KD3, *lifted, but not an entry*: the marker method's own entry is `REJECTED`, so no word, no registry entry and no input. Its callers are taken. "The promise" (section 4) |
| N4: superinterfaces of the companion | KD2, *the class C*: D2's clauses read of C (a class, final, extends `Object`, no superinterface) |
| N5: branch targets inside the production | KD2, *the production*: none of the five instructions but the first is a branch target |
| N6: which bytes | KD2, *the class C*: the unit's indexed bytes for C's name, by 2.6, CF1 to CF4, V-CLS-2, as for D |
| N7: "loads or stores its slot" | KD3, *a marker method*: no load, store, `iinc` or `ret` (short and `wide` forms) names slot s, and no two-slot load or store names s − 1. The JVM reads or writes a local by these alone (the choke point) |
| N8: the one-parameter marker constructor | KD3: a marker method like any other, a callee only; the production runs it and reads its bytes, never its verdict |
| N9: reflection on a class with a marker constructor | KD2, *the loader*: extraction never enumerates fields, constructors or methods by reflection, of D or of C |

No note became a follow-up of its own. M6-T3a-f1 exists only if the person adopts the two promise sentences (section 4).

## 2. The reviewer's set, read by the redesign

"Today" is `tests/fixtures/review/M6-T3a/expected/verdicts.txt` (the product before M6-T3b), and "JVM" is the pinned `loader` row of
`expected/probes.txt`. "Take" means that the form admits the initializer or lifts the method, and that no other rule of today's
refuses it. The text names the codes; M6-T3b's reviewer step re-pins `verdicts.txt` against this table. Checked on this branch:
`tests/fixtures/review/M6-T3a/run.sh` passes as pinned (5.4 s wall, 8.7 s user, load 0.8; nothing in the set changed).

### KD2: the outer class's `<clinit>`

| Class | Redesign | Today | JVM | Why |
|---|---|---|---|---|
| `K1` (`val x`, `@JvmField arr`, `const C`) | take: `K1#readX`, `K1#readArr` accepted | `CLINIT_SIDE_EFFECT` | `b`: ok, twice alike; no stdlib class visible | the production (C = `K1$Companion`, f = `Companion`), then D3's opcodes; N(K1) is `K1` and `K1$Companion` |
| `K1b` (read from `Reader`) | take: `Reader#arr`, `K1b#access$getX$cp`, and so `K1b$Companion#getX` (a value class's method), accepted | `CLINIT_SIDE_EFFECT`; `UNKNOWN_EXTERNAL` | (same shape as `K1`) | as `K1`. `Reader#x` stays refused: `getstatic K1b.Companion` is a static of object type |
| `K10` (`@JvmStatic`), `K14` (an instance `init`) | take | `CLINIT_SIDE_EFFECT` | (not run in the set's loader rows) | the production and scalar stores. `K14`'s `println` is in its `<init>`, which linking verifies against platform types only |
| `K12` (`y = x + 1`), `K13` (`z = arr.size`), `K4` (`init { arr[0] = 7 }`), `K8` (`private companion`) | take | `CLINIT_SIDE_EFFECT` | `f`: ok | D3's opcodes after the production. `K8$Companion` is package-private and final, which D2's clauses do not read |
| `K2` (`companion object Factory`) | take | `CLINIT_SIDE_EFFECT` | `d`: ok | N1: C = `K2$Factory`, f = `Factory` |
| `K16` (a loop in `init`) | refuse: `CLINIT_SIDE_EFFECT` | the same | `f`: ok | D3: a backward branch |
| `K3` (`: java.io.Serializable`), `Cmp` (`: Comparator<Int>`), `K3b` (`: Marker3a`) | refuse: `CLINIT_SIDE_EFFECT` | the same | `c`: ok, ok, `NoClassDefFoundError` | N4: C declares a superinterface |
| `K5` (`var`), `K6` (`lateinit`) | refuse: `MUTABLE_STATIC` and the rest, as today | the same | `f`: ok (`K5`) | L38.2 |
| `K7` (`val x = compute()`) | refuse: `CLINIT_SIDE_EFFECT` | the same | `f`: ok | D3: a call |
| `K11`, `K15`, `Lz` | refuse, as today | the same | – | a getter's call, a `String`, `by lazy` |
| `O` (an `object`), `E` (an enum), `IC` (an interface's companion) | refuse, as today | the same | – | C = D (`new O`); `E` extends `Enum` (D2); `IC` is an interface (D2), and `IC$Companion`'s own `<clinit>` creates its own instance |
| `K1` at 65 with `K1$Companion` at 50, frames stripped or kept | refuse: `VERIFIER_CHOICE` | – | `e`: ok (the fail-over when stripped) | F2: C's version is read as D's |
| `K1` at 65 with `K1$Companion` at 49, frames stripped | take | – | `e`: ok | type inference is the JVM's permitted choice below 50 |
| `K1` at 65 with `K1$Companion` at 51, frames stripped | refuse: `CLINIT_SIDE_EFFECT` | – | `e`: `VerifyError` | the JVM's answer at linking |
| `K1` at 65 with `K1$Companion` at 51, frames kept | take | – | `e`: ok | |
| `K1` at 50, frames stripped, with `K1$Companion` at 65 | refuse: `VERIFIER_CHOICE` | – | `e`: ok | D's version, as today |

### KD3: the callees and their callers

| Method | Redesign | Today |
|---|---|---|
| `Probe3aKt#dflt$default`, `g$default`, `h$default`, `ext$default`, `many$default`; `F#f$default`; `O#f$default`; `K9$Companion#f$default`; `Ov#f$default`; `P#copy$default` | marker methods: the entry `REJECTED` (one reason; today's line if the text keeps `UNSUPPORTED_TYPE:<descriptor>`), and a callee in S | `UNSUPPORTED_TYPE:Ljava/lang/Object;` |
| `C3a#<init>(IIILkotlin/jvm/internal/DefaultConstructorMarker;)V`, `C3a#<init>(JILkotlin/…;)V`, `D2#<init>(IIILkotlin/…;)V`, `K1$Companion#<init>(Lkotlin/…;)V` | marker methods, as above. `C3a`'s `(JI…)` writes `lstore 1`, which covers slots 1 and 2, below its marker's slot 4 | `UNSUPPORTED_TYPE:Lkotlin/jvm/internal/DefaultConstructorMarker;` |
| `R#copy$default` | a marker method, but not in S: its callee `R#copy([I)` is refused (`R#<init>`'s `ALIAS_STORE`) | `UNSUPPORTED_TYPE:Ljava/lang/Object;` |
| `Probe3aKt#ld$default` | refused: `FLOAT` (its marker changes nothing) | `FLOAT`, `UNSUPPORTED_TYPE`, … |
| `Ab#f$default`, `Op#f$default`, `I3a#f$default` (and `I3a$DefaultImpls#f$default`) | refused as today: no marker (`aload 3`) | the same |
| `Ex#<init>(Ljava/lang/String;ILkotlin/…;)V` | refused: a `String` parameter; `Ex` is an exception class | (a callee of `mkEx`) |
| `Probe3aKt#callDflt`, `callG`, `callH`, `callExt`, `callMany`, `callF`, `callCtor`, `callCtor2`, `callD2`, `copyB`, `copyNone`; `Probe3bKt#callOv` | **take** (`aconst_null` before each call; the callee in S) | `UNKNOWN_EXTERNAL:<the marker method>` |
| `Probe3aKt#callO`, `K9#call` | refused: `UNSUPPORTED_TYPE` of the `object`'s or the companion's static (`getstatic O.INSTANCE`, `K9.Companion`); the `UNKNOWN_EXTERNAL` of the marker method goes | both |
| `Probe3aKt#callLd`, `copyR`, `callOpen`, `callAb`, `callI`; `Probe3bKt#mkEx` | refused, as today | the same |

### KD1 and KD4

| Method | Redesign | Today |
|---|---|---|
| `P#<init>(II)V`, `P#copy(II)`, `P#component1/2`, `comp`, `copyAll`, `D2#<init>(II)V`, `callDfltAll` | take (KD1) | accepted |
| `R#<init>([I)V`, `R#copy([I)` | refused (KD1's last sentence) | `ALIAS_STORE`; `UNKNOWN_EXTERNAL` |
| `P#hashCode`, `Q#hashCode`, `R#hashCode`, `V#hashCode`, `N#hashCode` | refused. Today the lifter refuses each first (a JDK `hashCode` without a row, or `P#hashCode`); with every row present, KD4's code | `UNKNOWN_EXTERNAL` |
| `P#equals`, `P#toString` | refused (the lifter's types first; KD4 once lifted) | `UNSUPPORTED_TYPE`, `INVOKEDYNAMIC`, `instanceof` |
| `hcP`, `hcQ`, `hcR`, `hcV`, `hcN`, `tsP`, `eqP` | refused, as today (the closure; `eqP` calls `Intrinsics.areEqual`) | the same |

So on the set: 24 entries move from `REJECTED` to `ACCEPTED`, 12 by KD2 and 12 by KD3, and 23 are accepted as today. The marker
methods' own lines are as today if the text keeps the code, but for `R#copy$default`, which adds the closure's
`UNKNOWN_EXTERNAL:review.R#copy([I)Lreview/R;`. Every other line keeps its verdict. On record outside the set, KD3 takes
`review/M4/KRejects`'s `copyDefault` and the calls of the companions' and `KRSeal`'s marker constructors (`KRSeal$A#<init>()V`
keeps whatever else refuses it: task 4's). KD4 moves nothing, by section 3.

## 3. KD4's cost

On record: no override of the three is accepted today. The golden manifests hold four such ids, all `REJECTED`:
`ownership.Pair#equals`, `#hashCode` and `#toString` (a record's, `INVOKEDYNAMIC`), and `jpf_regression.MyInteger#equals`
(`UNSUPPORTED_TYPE`). The review sets' pins hold `review/M4`'s `KAPt`, `KRPair`, `JRec` and `VRec`, and this set's `P`, `Q`, `R`, `V`
and `N`. Each is refused by the lifter, so the checker's rule never judges one. The golden manifests were read by a few lines of Python:
every `tests/fixtures/expected/manifest/**/*.json`, every entry whose id ends in one of the three names and descriptors.

In libraries: `HashCensus.java` (beside this note; ASM 9.10.1 of the install) reads 14 library jars of the install:
`asm*`, `jackson-*`, `picocli`, `ecj`, `kotlin-stdlib`, `kotlinx-coroutines-core-jvm`, `kotlin-reflect` and `annotations`. It counts
the instance methods `hashCode()I` that are not private, not abstract and not in an interface, and among them those whose code
holds no call at all. Output: `hashcensus.txt`.

| | overrides | with no call | of those, in a final class |
|---|---:|---:|---:|
| total, 14 jars | 275 | 34 | 13 |

"No call" bounds from above what today's rules could lift. A field of an open type, a `String` or a `float` refuses more of them. So
KD4 costs at most 34 of 275 hand-written overrides in these libraries, and nothing on record.

## 4. The promise

**Read:** `assumptions.md` sections 1 ("Reference parameter": "A parameter whose descriptor type is an array or a class"), 2, 4 (the
list "exactly these words, no more and no fewer", "Callees") and 5. Also `same-behavior.md` sections 1 ("The Lean function is applied
to the abstraction of the arguments at entry") and 2 ("Outside a `T?`, a JVM `null` equals no model value"), and `soundness.md`
section 1 ("A construct whose model needs a word that `assumptions.md` lacks is refused until the promise has the word. The same holds
for a comparison that `same-behavior.md` lacks").

**KD3 as round 1 wrote it** would have accepted a marker method with "no assumption listed" for its marker. The marker is a reference
parameter, so the manifest must list `nonnull`, `unshared` and `disjoint` for it. Listed, `nonnull(marker)` excludes every real call,
since kotlinc passes `null`. Marked `nullable`, a non-null marker (any `Object` for a `$default`; a `DefaultConstructorMarker` made by
reflection) has no model value, and no word excludes it. Either way the promise has no comparison for the marker's value, so by
`soundness.md` section 1 the entry is refused until the promise has one.

**The redesign** refuses the entry and takes the callers. `assumptions.md` section 4, "Callees", asks only that the caller's checker
show that the callee's model describes the call, and the caller's words are its own. No sentence of the promise says that a package
holds functions of accepted methods only: that is `docs/naming.md`'s "Which methods", which M6-T3a's text amends. KD2 changes which
classes the extraction defines, not what the constant is: `extracted_constants` part 1 is "the value read by reflection after f's
class was initialized" (PLAN §7, "Constants"), and standing condition 1 has D and C defined by one loader, as the fresh loader does.
No promise sentence names D4's loader. KD4 only refuses.

**The two sentences** the person may adopt to accept the marker methods' entries too ("Needs a human"; M6-T3a-f1 if yes):
- `assumptions.md` section 1, after "Reference parameter": *"A marker (from M6) is not a reference parameter, and no word is listed for
  it: the last parameter of a synthetic method of kotlinc's default arguments that `docs/ir-spec.md` marks so, whose local no
  instruction of the method reads or writes. The JVM's outcome of such a method does not depend on the marker's value."*
- `same-behavior.md` section 1, "The model": *"The Lean function is applied to the abstraction of the arguments at entry, a marker
  (`assumptions.md` section 1) excepted, which it does not take."*

## 5. What ran

- `tests/fixtures/review/M6-T3a/run.sh` once, on `89a77360`, with its private `ACHATES_CACHE` (section 2): ok.
- `HashCensus.java` once (section 3): seconds.
- A Python reading of the golden manifests (section 3).

No store, no gate, no set run as a record; the hook's `make t0` on the commit.
