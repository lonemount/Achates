# Review set M6-T3a: step 0 of "Task 3: the design" (data classes, companions, default arguments)

The reviewer's probes of KD1 to KD4 (`plan/M6-tasks.md`, "Task 3: the design"; decision "M6-plan", item 5), written before any text
or code. The rounds are in `docs/reviews/M6-T3a.md`. No file here carries the fixture marker: the reason codes are the text's to
name, and the set waits for the D group (M6-T3b) from the switch on.

| File | What it is |
|---|---|
| `kt/Probe3a.kt` | data classes (scalar, `Long`/`Boolean`, an array, nested, `var`, a superclass, generic, a default), their callers (`==`, `hashCode`, `toString`, destructuring, `copy` with and without arguments); 16 companions (`const`, `val`, `@JvmField`, a named companion, platform and analysed superinterfaces, `init` blocks, `var`, `lateinit`, a call, a private companion, defaults, `@JvmStatic`, a getter, ordering, a loop, a `String`); an `object` and an enum with a companion; default arguments of a top-level function, `long`/`double` parameters, a default from a call and from another parameter, an extension, four defaults, a final, an open, an abstract and an interface member, an `object`'s member, constructors (primary and secondary); their callers |
| `kt/Probe3b.kt` | an interface's companion, `by lazy`, a `Comparator` companion, `@JvmOverloads`, an exception with a default, and a reader of another class's companion members (`const`, `val`, `@JvmField`) |
| `kt/Probe3c.kt` | round 2: companions whose functions need other unit classes to verify (a factory's merge and `areturn`, a throw and a catch of a unit and of a platform exception), KD3's private and `vararg` forms, overrides of `hashCode` in a final, an open, an abstract and a `super`-calling class, a static `hashCode`, a `@JvmInline value class` |
| `tools/Probe3a.java` | compiles both files with the CLI's own kotlinc and the fixture flags, prints the shapes (every `<clinit>` read against L38.3's list and KD2's production, every reference last parameter and whether its slot is loaded, the argument before every `$default` and marker-constructor call), runs L38.4's fresh loader on the classes KD2 names (round 2: what C's verification loads, C named like a platform class under both readings of the loader, C's attributes and its constructors' flags, two outer classes naming one C), runs the taken `$default` methods with `null` and other markers, and an ASM caller with an argument that has an effect in the marker's place |
| `entries.txt` | the probe entries that `bin/achates extract --closure` and `check` judge |
| `expected/probes.txt` | the pin of the driver's output |
| `expected/verdicts.txt` | the pin of the product's verdicts today (before M6-T3b; its reviewer step re-pins it) |
| `expected/reading.md` | the design's verdict for each probe, by hand from KD1 to KD4, beside today's and the JVM's |
| `run.sh` | runs the driver and the CLI and compares; `--update` rewrites both pins |

## Findings of round 1 (the details are in `docs/reviews/M6-T3a.md`)

- **F1.** KD2's production cannot run under L38.4 as written: the fresh loader defines only D, so `new D$Companion` is a
  `NoClassDefFoundError` (`loader a`) and every initializer the production was meant to admit stays `CLINIT_SIDE_EFFECT`. With the
  loader defining D and `D$Companion` from the unit's bytes the initializer runs and the constants read, with no standard-library
  class visible (`loader b`).
- **F2.** KD2's conditions on `D$Companion` have no class-file version clause: `K1` at version 65 with `K1$Companion` at 50 and its
  frames stripped initializes on the pinned JVM by the fail-over that D4 refuses for D (`VERIFIER_CHOICE`), and the same bytes at
  51 are a `VerifyError` (`loader e`).
- **F3.** KD4 names no code that refuses a data class's `hashCode()`: today it is `UNKNOWN_EXTERNAL` of `Integer.hashCode(I)I`
  (`Long`, `Boolean`, `Arrays.hashCode([I)`), rows that a JDK listing can add exactly; `equals` and `toString` are refused by the
  codes KD4 names (`expected/verdicts.txt`).

## What the pinned kotlinc writes (2.4.20, `-jvm-target 21`, the fixture flags)

- No `NestHost`/`NestMembers`: a companion's private `()V` is reached through the public synthetic marker constructor, and a
  companion `val` is read from another class through `getstatic D.Companion; invokevirtual D$Companion.getX()` (refused), from
  D's own code through `getstatic D.x` or a synthetic `access$getX$cp()`.
- A companion's `init` block and property initializers compile into D's `<clinit>` after the production; `const val` is inlined
  at every use; `@JvmField val` is a `getstatic` of D's field from anywhere.
- An interface's companion keeps its fields and a `<clinit>` (`$$INSTANCE`) in `I$Companion`; the interface's `<clinit>` reads it.
- Every `$default` method and marker constructor is `ACC_SYNTHETIC`; those of a final class, an `object`, a companion, a top-level
  or an extension function never load the marker; those of an open, abstract or interface member test it (`aload; ifnull`, then
  `UnsupportedOperationException`); `I$DefaultImpls` forwards it. Every caller pushes `aconst_null`.
- `kotlin.jvm.internal.DefaultConstructorMarker` is final with one private constructor: only `null` can be passed to a marker
  constructor from a verified caller.

## Round 2: the redesign (details in `docs/reviews/M6-T3a.md`, "Step 0, round 2")

No finding. The redesign's claims held on every probe; eight notes for the text (N10 to N17), among them:
- `loader h`: "C is defined when the JVM first asks the loader for C's name" has two readings for a C whose name the pinned platform
  has (`jdk/internal/misc/Unsafe`): answered from the bytes first, the constant is extracted; delegated first, the production fails
  with the JVM's `IllegalAccessError`. The text must say which; `ClassLoader.loadClass` delegates first, a trap for an implementation
  that overrides `findClass` alone.
- `loader g`: kotlinc's `checkcast` before every `areturn` and merge keeps the type checker from loading unit classes when C links; the
  loads that remain are a catch type and an `athrow` operand (`K19`, `K23`: refused, coverage). Without the `checkcast` (javac's shape)
  a factory's `areturn` loads too.
- `H#hashCode()I` in a final class is `ACCEPTED` today, with its caller: the first override KD4's code will refuse (M6-T3b's re-pin).
- `Caller3c.effect`: an argument with an effect in the marker's place throws on the JVM; the marker's evaluation, not its value, is
  why the call needs `aconst_null`.

## The text, round 1 (details in `docs/reviews/M6-T3a.md`, "The text, round 1")

The text (`e36a506f`: `docs/ir-spec.md` 2.3, 4, L38.3 to L38.5, L40, 7, 10e; `docs/ownership.md` 3, 5.1, 6, 7, 8, 9; `docs/naming.md`)
says what the redesign says on every rule I checked; the three findings are in the text's own examples, none a claim false on a
program member. The set gains:
- the 10e example's classes `p/A` (the marker method `d$default(ILjava/lang/Object;)I` and its caller `use`, assembled by
  `tools/Probe3a.java` as 10e's last paragraph describes them) and `p/B` (the same with an ordinary `d$default(I)I`, no marker), written
  into the class-path directory and judged through `entries.txt`; the verdicts pin now carries the Lean name (`lean=`) of every accepted
  entry, so `p.B.«d$default»` pins what "Names", rule 2 gives a `$` component;
- `tools/text10e.py`: 10e's example parses, each `m6-default` violation patch parses and applies to it, and `docs/naming.md`'s name
  for the example's helper is the one the product gives the same method name on `p/B`. Red on `e36a506f` (F1: two patches with an
  extra `}`; F2: `p.A.d_default` where the product writes `p.A.«d$default»`); green on a repaired copy;
- `tools/census4.py` and `expected/kd4-census.txt`: every entry of the stored golden manifests named `equals(Ljava/lang/Object;)Z`,
  `hashCode()I` or `toString()Ljava/lang/String;`, with its status and reasons (10 entries, 0 accepted: the list behind
  `docs/ownership.md` 6's sentence, and the lines M6-T3b's re-pin would show if `OBJECT_METHOD` moved one; F3: four of their fixtures
  are missing from the fixture list of `docs/notes/m6-t3a-text.md`, section 3).

## The text, round 2 (details in `docs/reviews/M6-T3a.md`, "The text, round 2")

The repair `d87a59db` (request `e7baedad`) closes F1 to F3 and takes N18 to N21; the set passes whole on the head. `tools/text10e.py`
gains step 2b: each `m6-default` patch, read from its own row of 10e's table, is applied and the row's requirement is checked on the
patched document by this tool's reading of the row (V-MARK-1: one marker, last, flags false, name and descriptor; V-MARK-2: no `local`
place or `assign` target named like a marked parameter; V-CALL-1: a call of a marked callee has exactly its ordinary parameters as
`args`; V-TYP-1: no class type in an ordinary parameter, local or result). A patch that parses and applies but leaves its row
satisfied fails. Red on `75af91c9`'s text (F1's two patches) and on two plants (V-MARK-2's `assign` renamed to `x`; V-CALL-1's
`insert` at `args/1` made a `set` of `args/0`); green on the head.

## The merge of `main` (details in `docs/reviews/M6-T3a.md`, "The merge of `main`")

The limited round on the merge commit `754531de` ("Order", item 4.2): `tools/merge/regions.py <auto> <resolved>` checks that a
resolved text is Git's automatic merge with each conflict block replaced and reports, per region, which lines of either side are
present verbatim and the word edits of the rest; `tools/merge/threeway.py <auto> <resolved> <base>` adds the base, so a dropped line
is seen to be the base's (the other side edited it) and a merged sentence is seen to carry exactly both sides' edits. Their inputs
are `git show <tree-or-commit>:<file>` of the automatic merge tree (`git merge-tree --write-tree <ours> <theirs>`), the merge commit
and the base; `run.sh` does not run them. The same round masked the JVM's identity hashes in the loader rows `h` and `j`
(`Probe3a.withoutIdentityHashes`, `@<hash>`): `main`'s `c7507672` moved the in-process kotlinc into a server JVM and both hashes moved
with it, as any change to what runs before those rows would move them.

## M6-T3b's reviewer step before round 1 (details in `docs/reviews/M6-T3b.md`, "Step before round 1")

`expected/verdicts.txt` re-pinned to M6-T3a's text on M6-T3b's lifter and checker (`probes.txt` and `kd4-census.txt` do not move).
Each changed line was derived from the text before the product's line was read (`expected/reading.md`, the "take" and "refuse" rows):
L38.3's companion production takes `K1`, `K1b`, `K2` (a named companion: the clauses never test the name), `K4`, `K8`, `K10`, `K12`,
`K13`, `K14`, `K17`, `K18`, `K20` to `K22`, `K24` and `Reader#arr`, and leaves `K3` (a superinterface), `K16` (a backward branch),
`K7` (a call), `K19` and `K23` (L38.4: a unit exception the verifier needs) refused; L40 makes every listed caller of a `$default` or
marker constructor of a final owner `ACCEPTED`, and drops the old `UNKNOWN_EXTERNAL` of the callers the lifter still refuses (`K9#call`,
`callO`, `Reader#x`: L38.2's static of object type); a lifter-refused marker method (`ld$default`, `FLOAT`) keeps the ordinary refused
record without the marker's type row; KD4 adds `OBJECT_METHOD` to the lifted `hashCode` overrides (`H`, `HAC`, `HB`, `HS`), not to
`HO` (refused by the lifter: the checker adds nothing to a refused record), and `hh` becomes `UNKNOWN_EXTERNAL:review.H#hashCode()I`.
One moved line is pinned as the text gives it and the product does not (**finding F2 for round 1**): `docs/ownership.md` 8,
"Callees", as M6-T3a wrote it, rejects "a lifted method outside S\* … with its own reasons and `UNKNOWN_EXTERNAL:<callee id>` at the
`line` of each call whose lifted callee is outside S\*"; the product adds that reason to a marker method outside S\* but never to an
ordinary method with reasons of its own, so `copyR` (own `NULL_ELEMENTS`, calling `R#copy$default`, outside S\*) lacks it. This set
fails on that line until the product or the text moves. The lines the change did not move and that read the same sentence
(`HS#hashCode`, `hha`, `hhs`) keep their pins; they are in F2's census in the record.

## M6-T3b-F2, step (4) (reviewer, 2026-10-21; decision "M6-T3b-F2", items 2, 7 and 8)

F2 is settled by the text, not the product: `docs/ownership.md` 8, "Callees", now says that an ordinary method outside S has exactly
its own reasons, a method of S outside S\* exactly `UNKNOWN_EXTERNAL` at each call whose lifted callee is outside S\*, and a marker
method outside S\* its own reasons, that `UNKNOWN_EXTERNAL` and the marker's (builder-trusted's `e8e06ba43`). `copyR` is an
ordinary top-level function (not synthetic, no `$default`, no marker parameter) with its own `NULL_ELEMENTS`, so it is outside S and
has exactly `NULL_ELEMENTS`: the pin returns to that line, the product's. `R#copy$default` (a marker method outside S\*: own
`AMBIGUOUS_PATH`, the closure's `UNKNOWN_EXTERNAL:review.R#copy([I)…`, the marker's) and the three unmoved lines F2 named (`HS#hashCode`,
`hha`, `hhs`) already follow the text and keep their pins. A census of the set's own document by the three cases (S\* read from the
manifest: accepted, or a marker method whose one reason is the entry-only one) finds nine ordinary methods outside S, two of S outside
S\* and one marker method, each as the text gives it.

## M6-T3b's step after the dry run (reviewer, 2026-10-21; `docs/reviews/M6-T3b.md`, "Step after the dry run", mismatch 3)

`expected/kd4-census.txt` is re-pinned to the activated state. The activation adds group D's manifests, and with them 12 entries of
the three names. `Tag`'s three appear in `OwnKtDataClassEquals` under javac, ecj and kotlinc. `Pnt`'s `equals`, `hashCode` and
`toString` appear, one each, in the kotlinc `OwnRecordEquals`, `OwnRecordHashCode` and `OwnRecordToString` (7.1's closure: each file's
caller calls that one). Each line was derived from `docs/ir-spec.md` section 7 and `javap -c` of the clone's class files before the
census of the clone was read:
- javac's and ecj's record `Tag`: the scan finds `ObjectMethods`' `invokedynamic`, and `UNSUPPORTED_TYPE` for the `Object` parameter
  or `String` return.
- kotlinc's `equals`: `UNSUPPORTED_TYPE` for the `Object` parameter and `UNSUPPORTED_INSN:instanceof` (a class in no closed tree, the
  scan's last row). Its `checkcast` and `if_acmpne` are step 3's type rows, which a scan reason pre-empts.
- kotlinc's `toString`: the `String` return and `makeConcatWithConstants`' `invokedynamic`.
- kotlinc's `hashCode`: no scan reason; step 4's `UNKNOWN_EXTERNAL` at its two calls of `Integer.hashCode(I)I`, which 7.2 leaves
  unlisted.

All 12 are refused by the lifter, so KD4's `OBJECT_METHOD`, a lifted method's own judgement (`docs/ownership.md` 6), moves none.
The pin has 22 entries, 0 accepted, and the 10 earlier lines are unchanged. The census of the clone equals the pin byte for byte.
On the branch before the activation the census has the 10 old lines, and this set is red on the pin. Caught when planted on the
activated tree: one new manifest gone (`OwnRecordHashCode`), and `OBJECT_METHOD` added to kotlinc's `Tag#hashCode()I`.

## M6-F7, the KD4 census

The test writer's `java/spec/AllStaticLink.asm` (M6-F7, goldens by triage at `4ceb4ed2d`) declares all eleven names of `Object`'s
methods as `static`, and its judged `hashCode()I` is ACCEPTED in `expected/manifest/assembler/java/spec/AllStaticLink.manifest.json`.
The census printed it as an eleventh entry, `1 accepted`, and failed against the pin. **The acceptance agrees with the text, so no
finding for builder-trusted:** `docs/ownership.md` 6 (`object-methods`, KD4) refuses "a lifted *instance* method", instance being "the
receiver count of IR 2.3 and V-SIG-1, reflecting the class file's unset `ACC_STATIC` flag", and says "a static method of that name and
descriptor does not match"; the sentence "No accepted override is in the stored golden manifests" is about overrides, which a static
method is not (JVMS 5.4.5); `docs/notes/m6-t3a-text.md` 3 carries no claim beyond it. The fixture's header (ACCEPT, `hashCode` returns
7) and its Lean (`.ok 7#32`) agree.

So the census tells the two apart by the flag, not by a raised total (`tools/census4.py`, `run.sh`):
- it builds the fixtures of its entries with `bin/achates fixtures build --with-waiting` (memo and class files under `$tmp`; nothing
  is written in the checkout) and reads each entry's `ACC_STATIC` in its class file with its own reader (JVMS 4.1, 4.4, 4.6; equal to
  `javap`'s flags on all 88 methods of the 21 classes it builds and on 1,360 methods of 158 library classes);
- an instance entry prints as before: the ten lines of the pin are byte for byte the old ones, all REJECTED with the lifter's
  reasons, and their count stays `10 instance entries ..., 0 accepted`;
- a static entry prints after the word `static` and has a count of its own: `1 static entries ..., 1 accepted`;
- whatever the pin says, the census fails (`FAIL` lines, `M6-T3a review KD4 census: FAILED`) on an ACCEPTED instance entry, on
  `OBJECT_METHOD` on a static entry, on a lifted method whose IR golden's receiver count disagrees with the flag, and on an entry whose
  flag it cannot read (no single fixture source, no class file, no such method, no IR golden entry); `run.sh --update` rewrites no
  pin while it fails. M6-T3b's re-pin still shows each line that `OBJECT_METHOD` moves.

**Plants** (scratch roots under `build/`, every top-level path a link but `tests/fixtures/{java,public,kotlin}` and
`expected/{manifest,ir,lean}`, copied; a control root without a plant is green):
- P1: the stored manifest of `javac/java/ownership/OwnRecordHashCode` with the instance `ownership.Pair#hashCode()I` ACCEPTED and no
  reasons: red (the `FAIL` line, and the pin: its line and `10 instance entries ..., 1 accepted`).
- P2: `AllStaticLink.asm`'s `hashCode` made an instance method (with a `<init>()V`, which the header's object input needs; without
  it `fixtures build` stops first, also red), goldens untouched: red three ways (instance ACCEPTED, `the IR golden's receiver count
  is 0, the class file's ACC_STATIC is unset`, the pin: the line moves from `static` to the instance lines, `11 ..., 1 accepted` and
  `0 static`).
- P3: the same instance `hashCode()I` with its IR, manifest and Lean written by today's product (`fixtures golden --update`; before
  M6-T3b the checker accepts it, the IR has the `this` receiver): red (instance ACCEPTED, and the pin).
- P4: the static entry's golden REJECTED with `OBJECT_METHOD`: red (the `FAIL` line, and the pin).
- P5: `run.sh --update` of a copy of this set on P3's root: exit 1, `no pin rewritten`, the four pins byte for byte as before.
- The census on a root whose STATUS.md is the deep tier's reduced copy (the milestone, "Waiting fixtures", their Done lines) equals
  the pin.

The set alone after the change: ok (census, text, 48 loader lines, 34 accepted and 118 rejected entries), 9.6 s wall, 14.8 CPU s at
load 8.8 (the build adds about 3 CPU s).

Every set under `tests/fixtures/review/` alone on `99c4d0b07`, as a gate gives them (this set first, then the gate's order, the timed
sets last; 87 plain `bash run.sh .`, 26 `cli loaded` through `reads_loaded_gate` with `GATE_FRESH=1`), lane L1 (cpuset 8,10): **113 of
113 ok**, none over its cap; this set 7.9 s wall, 10.0 CPU s at load 1.8. Each set's line: `docs/reviews/M6-F7/kd4-census-sets.txt`.

## M6-F7, main merged after M6-G4-r (reviewer, 2026-10-22)

Both sides changed the census. On `main`, `85053ee80` ("M6-T3b's step after the dry run", above) added group D's 12 lines: 22
entries, 0 accepted. On this branch, `99c4d0b07` ("M6-F7, the KD4 census") made the census read each entry's `ACC_STATIC`. The merge
keeps both. `tools/census4.py` is the branch's, with `main`'s sentence in its docstring. `expected/kd4-census.txt` is the merged
census's own output, not copied from either side:
- `main`'s 22 lines, byte for byte, as instance entries: `22 instance entries ..., 0 accepted`, each flag read from its class file
  (the census now also builds group D's ecj, javac and kotlinc fixtures);
- then the static `AllStaticLink#hashCode()I`, `1 static entries ..., 1 accepted`. It is the one lifted entry, and its IR golden's
  receiver count agrees with the flag;
- no `FAIL` line, exit 0.

The set alone on the merge, as a gate gives it (lane L2, cores 9,11): ok (census, text, 48 loader lines, 66 accepted and 86
rejected entries), 11.2 s wall, 14.1 CPU s at load 1.9.

## M6-F1b, the KD4 census pin (reviewer, 2026-10-24)

M6-F1b's test writer added `kotlin/spec/KtDataClass.kt` (`260260719`, goldens by triage at `d3f1577ab`). Its five data classes add 15
instance entries to the census, so the set was red at the pin alone (probes, verdicts and 10e unchanged). Each entry was read against
`docs/ownership.md` 6 (`object-methods`, KD4) before the pin moved. **All 15 are as the text says, so no finding:**
- each method's `ACC_STATIC` is unset in its class file, and the IR golden agrees (a receiver for the one lifted method);
- 14 are refused by the lifter (the IR golden has `refused`), and their manifest reasons are the IR's refusal, unchanged, with no
  `OBJECT_METHOD` ("a lifter refusal ... is copied without a new checker reason"). That is the five `equals` (`UNSUPPORTED_TYPE` of
  `Object`, `UNSUPPORTED_INSN:instanceof`; `Seg`'s also its two `Intrinsics.areEqual`) and the five `toString` (`UNSUPPORTED_TYPE` of
  `String`, `INVOKEDYNAMIC`). It is also four `hashCode`: `Pt`, `Cell` and `Wide` call boxed `hashCode`s with no row, and `Seg` calls
  `Pt#hashCode()I`, which the lifter did not lift, so it refuses the call (`callee-models`: "the lifter has already refused the calls
  whose callee it could not lift or link"; `invokevirtual spec/Pt.hashCode:()I` at 4 and 16 in `javap`);
- `Tagged#hashCode()I` (`override fun hashCode() = tag`) is the one lifted method (`this`, a field load, a return). It is REJECTED with
  `OBJECT_METHOD` alone, once, with no `detail`, `at` or `line`. It has no other own reasons. Its caller `tagHash` has
  `UNKNOWN_EXTERNAL:spec.Tagged#hashCode()I` through the closure, as the text says.

`run.sh --update .` moved `expected/kd4-census.txt` and nothing else. The 15 lines were added, and the count went to `37 instance
entries ..., 0 accepted`. The 22 earlier lines and the static line are byte for byte as before. `tools/census4.py` is unchanged
except for one docstring sentence: it still checks every entry.

**Plants** (`build/rvf1b/t3a/plant.sh`: a scratch root of links with `tests/fixtures/{java,public,kotlin}` and
`expected/manifest` copied, and the stored KtDataClass manifest edited; the whole set run on it). The control root without a plant
is green (37 and 1). Each plant is red:
- P1: `Tagged#hashCode()I` ACCEPTED with no reasons: the `FAIL` line (an ACCEPTED instance entry), and the pin (`1 accepted`).
- P2: the lifter-refused `Seg#hashCode()I` ACCEPTED: the `FAIL` line, and the pin.
- P3: `Tagged#hashCode()I` dropped from the manifest: the pin (its line gone, `36 instance entries`).
- P4: `Wide#toString()Ljava/lang/String;` dropped: the pin (`36`).
- P5: `Tagged#hashCode()I` REJECTED without `OBJECT_METHOD`: the pin.
- P6: `OBJECT_METHOD` added to the lifter-refused `Seg#hashCode()I` (a new checker reason on a lifter refusal): the pin.

The set alone after the re-pin, lane S1 (cores 12-15): ok (37 instance and 1 static entry, 10e, 48 loader lines, 66 accepted and 86
rejected entries), 12.4 s wall, 26.0 CPU s at load 1.4. The run before the re-pin took 26.3 CPU s, so the new pin costs
nothing. M6-F7's merge measured 14.1 CPU s on lane L2 (two cores). This step did not trace the difference.

## M6-F8, the KD4 census pin (reviewer, 2026-10-24)

M6-F8's test writer added `java/ownership/OwnObjectMethods.java` (`fc8c55093`, goldens by triage at `1208b3a89`, javac and ECJ).
Its two `hashCode()I` overrides add 4 instance entries to the census, so the set was red at the pin alone (probes, verdicts and 10e
unchanged). The diff was those 4 lines and the count. Each entry was read against `docs/ownership.md` 6 (`object-methods`, KD4)
and `plan/M6-tasks.md` ("KD4") before the pin moved. **All 4 are as the text says, so no finding:**
- each method's `ACC_STATIC` is unset in its class file (the census reads it; no `FAIL` line), and the IR golden agrees: one `this`
  receiver, no `refused`, so both methods are lifted;
- `Keyed#hashCode()I` (`a * 31 + b`, two field loads) and `Fixed#hashCode()I` (`return 7`, which the text names: "The rule also
  refuses a handwritten `hashCode() { return 7; }`") are REJECTED with `OBJECT_METHOD` alone, once, with no `detail`, `at` or `line`.
  They have no other own reasons, under either compiler;
- their callers `keyHash` and `fixedHash` (`invokevirtual` of the class's own method, `dispatch: exact`) have
  `UNKNOWN_EXTERNAL:ownership.Keyed#hashCode()I` and `...Fixed#hashCode()I` through the closure. That is the same form as
  KtDataClass's `tagHash`.

`run.sh --update .` moved `expected/kd4-census.txt` and nothing else: 4 lines were added and the count went to `41 instance entries
..., 0 accepted`. The 37 earlier lines and the static line are byte for byte as before. `tools/census4.py` is unchanged except for one
docstring sentence: it still checks every entry.

**Plants** (`build/rvf8/plant.sh <root> <plant>`: a scratch root of links with `tests/fixtures/{java,public,kotlin}` and
`expected/manifest` copied, and `expected/ir` copied for P7; one stored OwnObjectMethods golden edited; the whole set run on it). The
control root without a plant is green (41 and 1). Each plant is red:
- P1: javac `Fixed#hashCode()I` ACCEPTED with no reasons: the `FAIL` line (an ACCEPTED instance entry), and the pin (`1 accepted`).
- P2: ECJ `Keyed#hashCode()I` ACCEPTED with no reasons: the `FAIL` line, and the pin.
- P3: javac `Keyed#hashCode()I` dropped from the manifest: the pin (its line gone, `40 instance entries`).
- P4: ECJ `Fixed#hashCode()I` REJECTED without `OBJECT_METHOD`: the pin.
- P5: `OBJECT_METHOD` twice on javac `Keyed#hashCode()I` (the text says once): the pin.
- P6: `OBJECT_METHOD` with a `detail` on ECJ `Fixed#hashCode()I`: the pin (`OBJECT_METHOD:java.lang.Object#hashCode()I`).
- P7: the javac IR golden's `Fixed#hashCode()I` without its `this` receiver: the `FAIL` line (`the IR golden's receiver count is 0,
  the class file's ACC_STATIC is unset`).

The set alone after the re-pin, lane S1 (cores 12-15): ok (41 instance and 1 static entry, 10e, 48 loader lines, 66 accepted and 86
rejected entries), 12.2 s wall, 25.9 CPU s at load 0.9.
