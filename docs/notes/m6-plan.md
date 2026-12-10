# M6-plan: the evidence for decision "M6-plan" (architect, 2026-10-13)

`plan/M6-tasks.md` and decision "M6-plan" read this note, cited as "note, section n". It holds what the pinned kotlinc writes for M6's constructs, a census of the built fixtures, and the state of C1 and of the machine when M6 was planned. Nothing here is a rule: the rules are the texts that M6's tasks write.

**Where it ran.** In the architect's container on NEW's slow cores (`cpuset.cpus.effective` 12-15, `nproc` 4), beside M5-mutdeep-f2's running builder on the fast cores. 1-minute load 0.69 at the start, 3.02 at the end. Untimed work only (decision "C1-host", item 1): two kotlinc compiles of probe files, one `bin/achates fixtures build --no-cache` into `build/`, `javap`, one ASM program. Nothing read or wrote the shared store (`--no-cache`), and no tier, gate or review set ran. Times below are NEW's slow cores and decide nothing.

Files beside this note (`docs/notes/m6-plan/`):
- `Probe.kt`, `Probe2.kt`, `Probe3.kt`: the probe sources;
- `javap-c-p.txt`: `javap -c -p` of every class they compile to, and of `Probe3` again under `-Xwhen-expressions=inline`;
- `javap-v-sealed.txt`: the flags, version and `PermittedSubclasses` of the two sealed types;
- `Census.java` and `census.txt`: the census of section 3, its program and its output.

## 1. How the probes were compiled

They used the pinned kotlinc 2.4.20 (`kotlin-compiler-embeddable-2.4.20.jar` of the gate's install), with the fixture flags of `docs/fixture-format.md` section 5 (`frontend/fixture/.../Compilers.java`, `flags("kotlinc")`): `-jvm-target 21 -no-stdlib -no-reflect -nowarn -module-name fixture -cp <kotlin-stdlib-2.4.20.jar>`. There is no `-X` flag, except for the one compile that is named as such. One compile of `Probe.kt` took 2.9 s wall.

## 2. What kotlinc writes for M6's constructs

**Sealed types** (`Probe.kt`, `Probe3.kt`; `javap-v-sealed.txt`).
- Class files are major version **65**.
- A `sealed class` is `ACC_PUBLIC | ACC_SUPER | ACC_ABSTRACT`. It has a private constructor `()V`, a public synthetic constructor `(Lkotlin/jvm/internal/DefaultConstructorMarker;)V`, and a **`PermittedSubclasses`** attribute that lists every case.
- A `sealed interface` is `ACC_INTERFACE | ACC_ABSTRACT`, also with `PermittedSubclasses`.
- Every case of the probes is `ACC_FINAL`: a `class`, or an `object`, whose `<clinit>` creates its `INSTANCE`.
- So **task 1's question for `plan/M6.md` ("Carried from M3-T9c") is answered: with the fixture flags, the pinned kotlinc writes `PermittedSubclasses`.**

**`when` over a sealed type** (`Probe.kt` `area`, `apply`; `Probe3.kt`).
- **An exhaustive `when` with two or more `is` branches compiles to `invokedynamic`**:
  - the bootstrap is `java/lang/runtime/SwitchBootstraps.typeSwitch`, with the cases' classes as static arguments;
  - the call is `typeSwitch:(Ljava/lang/Object;I)I`, with the restart index `iconst_0`;
  - a `tableswitch` follows;
  - its default arm is `new kotlin/NoWhenBranchMatchedException; dup; invokespecial <init>()V; athrow`.
  
  This holds for a sealed interface (`apply`) and for a sealed class whose cases are all classes (`Probe3.two`).
- **These compile to an `instanceof` chain:**
  - a `when` with one `is` and an `else` (`withElse`);
  - `if (s is A)` (`ifIs`);
  - a `when` with no subject (`three`);
  - a `when` that has an `object` case (`area`).
  
  The subject is copied to a local. Each arm is `aload copy; instanceof P; ifeq next`, then `aload subject; checkcast P` in the arm. An `object` case is tested by `getstatic O.INSTANCE; invokestatic kotlin/jvm/internal/Intrinsics.areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z`. The exhaustive chain ends with the same `NoWhenBranchMatchedException` throw.
- **`-Xwhen-expressions={indy|inline}`** (`kotlinc -X`) selects the form. Under `inline`, `Probe3.two` is an `instanceof` chain (`javap-c-p.txt`, the last section). With the fixture flags (`-jvm-target 21`, no `-X`), the exhaustive `when` is `indy`.
- **`invokedynamic` is outside v0.1** (PLAN §3.2; `INVOKEDYNAMIC`). So the construct that `plan/M6.md` task 4 names first ("`when` over `is` becomes `match`") reaches the lifter as `typeSwitch` whenever it is exhaustive with two or more `is` arms. Decision "M6-plan", item 5, routes around it and asks the person.

**Data classes** (`Probe.kt` `P`).
- The class is final, with private final fields, the getters, `componentN()`, `copy(II)` and a static synthetic `copy$default(LP;IIILjava/lang/Object;)LP;`. The `copy$default` tests the mask's bits, reads the receiver's fields for the defaults, then calls `copy`. It never loads its last parameter.
- `equals(Object)` uses `instanceof P` and `checkcast`. `hashCode()` and `toString()` are generated too.
- A caller of `p.copy(x = …)` writes `aload p; …; iconst_0 (the other argument); iconst_2 (the mask); aconst_null; invokestatic P.copy$default`.

**Default arguments** (`Probe.kt` `dflt`, `Probe2.kt` `Q.f`).
- A top-level function and a member of a final class each get a static synthetic `<name>$default`. Its parameters are the receiver (for a member), the parameters, an `int` mask, and a last parameter of type `Ljava/lang/Object;`, which **neither loads**.
- Callers pass `aconst_null` for it.
- A constructor with defaults gets a synthetic constructor whose last parameter is `Lkotlin/jvm/internal/DefaultConstructorMarker;`.
- (A member of an open class tests the last parameter and throws `UnsupportedOperationException` when it is not `null`. That is not on record, and none of the probes is open.)

**Companion objects** (`Probe.kt` `K`).
- A `const val` is inlined: `iconst_5`.
- A `val` of a companion is a private static final field of the outer class. The outer class's `<clinit>` sets it after the companion's instance: `new K$Companion; dup; aconst_null; invokespecial K$Companion.<init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V; putstatic K.Companion`. A lifted read is a `getstatic` of the outer class's field.
- `K$Companion` has a private constructor `()V` and the synthetic marker constructor, which never loads the marker.

**`lateinit`** (`Probe.kt` `L`). The field is a plain field. Its getter is `getfield; dup; ifnull L; areturn; L: pop; ldc "arr"; invokestatic Intrinsics.throwUninitializedPropertyAccessException(Ljava/lang/String;)V; aconst_null; areturn`.

**Nullable values** (`Probe.kt` `elvis`, `bang`, `letIt`; `Probe2.kt`).
- A `T?` parameter gets no `checkNotNullParameter`. A non-null reference parameter gets one (L29).
- `a?.size ?: -1` is `aload; dup; ifnull L; arraylength; goto E; L: pop; iconst_m1`.
- `a!!` is `dup; invokestatic Intrinsics.checkNotNull(Ljava/lang/Object;)V` (L29).
- An inlined `let` is `dup; ifnull`, a store to a local, the body, and a `nop` (L21).
- A nullable return is `aconst_null; areturn` on one path.
- A nullable field `var arr: IntArray?` is read with `getfield; dup; ifnull`.
- So no new instruction appears. Every form is a stack shape and an `ifnull`/`ifnonnull` that the lifter takes today. The rendering of the IR into Lean already types every reference as an `Option`: `docs/naming.md`'s `Option <Class>.«#T»` and `JArrayRef := Option (JArray α)`.

**Unsigned types** (`Probe.kt` `ua`…`un`).
- `UInt` is `I` and `ULong` is `J` on the JVM. A function with an unsigned parameter gets a mangled name, `<name>-<hash>` (the fixture selectors' `-*` covers it, `docs/fixture-format.md` section 4).
- `a + b` is `iadd; invokestatic kotlin/UInt."constructor-impl":(I)I` (the standard library's identity).
- `a / b` is `invokestatic java/lang/Integer.divideUnsigned(II)I`.
- `a % b` of `ULong` is `java/lang/Long.remainderUnsigned(JJ)J`.
- `a < b` is `java/lang/Integer.compareUnsigned(II)I` then `ifge`.
- `a.toLong()` is `i2l; ldc2_w 4294967295; land`.
- `UInt?` is the box `Lkotlin/UInt;`, tested with `ifnonnull`.
- No `kotlin/UnsignedKt` helper appears in these probes at `-jvm-target 21`.

## 3. The census of the built fixtures

`bin/achates fixtures build --no-cache --out build/m6-plan-fixtures` on `main` at `e9e38f2b` (with this branch's claim commit, which changes no fixture):
- token M5;
- 1,884 units built, 0 deferred, 0 waiting, 0 errors;
- 70 s wall and 225 s user on the slow cores 12-15;
- class files: kotlinc 733, javac 1,134, ECJ 1,072, assembler 199.

`Census.java` (ASM 9.10.1, the install's jars) read every class file. `census.txt` has every count, with up to six examples each. The census counts every method of every class file, not only the judged ones, so each number is an upper bound for the judged set.

| What | kotlinc | javac | ECJ | assembler |
|---|---:|---:|---:|---:|
| `<clinit>` | 123 | 62 | 53 | 10 |
| …with D3's opcodes only (M5's closed form, by opcode alone) | 21 | 45 | 45 | 10 |
| …with D3's opcodes plus the companion's instance (`new X$Companion`, its `<init>`, `aconst_null`) and nothing else | **42** | 0 | 0 | 0 |
| …with D3's opcodes plus its own class's instance (a Kotlin `object`; ECJ's one is an `enum`) | 56 | 0 | 1 | 0 |
| …with anything else (a call, another class's `new`, …) | 4 | 17 | 7 | 0 |
| classes `X$Companion` | 43 | – | – | – |
| synthetic methods whose last parameter is `Lkotlin/jvm/internal/DefaultConstructorMarker;`, never loaded | 43 | – | – | – |
| methods named `*$default`, with their last parameter `Ljava/lang/Object;` never loaded | 3 (all three) | – | – | – |
| **methods that are not synthetic with a reference parameter that no instruction loads** | 1 | **29** | **22** | 20 |
| classes with `PermittedSubclasses` | 1 (`review/M4/KRejects`'s `KRSeal`) | 0 | 0 | 0 |
| `instanceof` | 2 (data-class `equals` in review sets) | 3 | 3 | – |
| `checkcast` | 32 | 24 | 17 | – |
| `invokedynamic` `SwitchBootstraps.typeSwitch` | 0 | 0 | 0 | – |
| calls of `Intrinsics.checkNotNullParameter(Object,String)V` | 1,233 | – | – | 3 |
| `Intrinsics.checkNotNull(Object)V` | 43 | – | – | 2 |
| `Intrinsics.checkNotNullExpressionValue(Object,String)V` | 17 | – | – | 1 |
| `Intrinsics.areEqual(Object,Object)Z` | 2 (`UnsupStringSwitch`) | – | – | – |
| `Intrinsics.throwUninitializedPropertyAccessException(String)V` | 2 (`OwnKtLateinit`, `review/M4/KRejects`) | – | – | – |
| other calls into `kotlin/` | 31 sites over 13 descriptors: progressions, `RangesKt.until`/`step`, `ArraysKt.sum`/`getLastIndex`, `UByteArray.getSize-impl`, `enumEntries` | – | – | – |
| reads of fields of `kotlin/` | 1 (`kotlin/_Assertions.ENABLED`) | – | – | – |

What the designs read from it:
- **Task 3's marker (KD3).** The 72 methods that are not synthetic and have a reference parameter no instruction loads are almost all reject fixtures of the type rule: `OwnTypeObject.f(Object)`, `OwnTypeString`, `UnsupStringParam`, `UnsupCollection.ignoreList(List,int)`, `UnsupDoubleArray.ignoreDoubles(int,double[])`, `OwnTypeBoxed.param(Integer)`, `OwnTypeInterface`, `CallInterfaceSingle.ignoreIface`, and the review sets' `Refuse`, `RefArgument` and `NamesUnwritableSubclass`. These fixtures give an unused parameter of an unsupported type on purpose. So a rule "a parameter no instruction loads is unused, and its type is not judged" would turn at least these verdicts. The closed form takes only kotlinc's shape: a synthetic method, last position, one of the two marker types, never loaded. On record that is the 3 `$default` methods and the 43 synthetic marker constructors, and it turns none of the 72.
- **Task 3's companions (KD2).** 42 kotlinc initializers are M5's opcodes plus the companion's instance, and nothing else. They are the set that one more production of the closed form would bring in, by opcode alone. D1 to D5's other conditions still apply to each. The 56 `object` initializers are not task 3's (`plan/M6.md` names companions). A read of an `object`'s state stays refused.
- **Task 4 (KS1).** One sealed type is on record, and no `typeSwitch`. Every sealed-`when` fixture is M6's to write.
- **Task 5 (KI).** Five `Intrinsics` descriptors are on record in kotlinc's class files. The catalog lists every method of the class in the pinned standard library, by exact descriptor, from the jar itself: not only these five.

## 4. C1 when M6 was planned

From `STATUS.md`, `plan/C1.md` and `plan/C1-tasks.md` at `e9e38f2b`:
- Steps 1 and 2 are done. Step 2, the deep run, ended exit 0 on OLD, every row ok (2026-10-13; `docs/runs/C1.md`).
- Step 3, the kill rates, waits for `ops/finish M5-mutdeep-f2`, whose builder is running on NEW, and `ops/finish M5-F3b-f2`. It runs in a worktree of its own from `main`, with step 2's store.
- The trusted paths stay at `c1-trusted-b`'s trees to the end of step 3 ("Amended at M5-F3b-f3"). C1's own trusted follow-ups merge after step 7: C1-N1, C1-N7, C1-N8 (the person's option (a), decision "C1-host-note", item 9), M5-T2-f1, and M5-T7d.
- Between step 2's start and step 3, every merge into `main` runs K (d) unless it moves no key ("Amended at M5-mutdeep-f2, round 10", on its branch).
- Steps 4 to 7 follow: survivors, fixes and reruns, the report, the M12 decision. The hand-off sets the milestone token to M6 and lists step 4's open gaps.
- C1-host-note recorded the host move and the operator's reports (a) to (c). It merged into `main` while this plan was written, and into this branch before its last commit: the caps hold on the fast cores; the slow cores stay untimed; C1-host-sup's fix is merged; C1-host-probe comes next.

What C1 measures, and so what an M6 branch must not change on `main` before C1's step 7:
- the trusted trees (step 3's patches are against them);
- `mutation/` (the catalog, the patches, `RunCatalog`);
- the gate's and the deep tier's suites: active fixtures, review sets, conformance cases, the generator's seed sets, `scripts/`;
- the token and the waiting lines (which parts are active);
- the image and the toolchains;
- step 2's store (never pruned before step 3's deep line ends).

A part whose milestone is later than the token is `deferred`: no tier builds, runs or checks it (`docs/fixture-format.md` 3.1).

## 5. The machine (NEW, `wy-home-dual`)

From `docs/notes/host-move.md` and decision "C1-host", and the person's brief for M6-plan (2026-10-13):
- 6 fast cores with two threads each (logical 0 to 11) and 8 slower cores (12 to 19); 62 GB.
- A timed tier runs under `--cpus=4 --cpuset-cpus=0,2,4,6`, one at a time, with the siblings 1, 3, 5 and 7 idle.
- The slow cores 12 to 19 take untimed work: editing sessions, test-writer work, long untimed runs.
- The spare fast threads 8 to 11 take light sessions.
- The session cap is the operator's: 6.

A slow core does the `xz` job in about 1.6 times a fast core's time. This note's fixture build (70 s wall on four slow cores) is one reading of the kind, recorded with its cores and deciding nothing.
