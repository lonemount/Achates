# M6-T4a, the third redesign after step 0's round 3: the evidence

Architect, 2026-10-13, on branch `M6-T4a`, after the reviewer's round 3 (`docs/reviews/M6-T4a.md`, "Step 0, round 3"; the set
`tests/fixtures/review/M6-T4a/`, 426 checks). The person allowed a fourth round that day, at about 14:26 on their clock
(UTC-7; 21:26 UTC), under R10 (c). The redesign is `plan/M6-tasks.md`, "Task 4: the design"; the reasons are in decision
"M6-T4a-r3". It is limited to F6 and the notes N22 to N29. This note holds what the redesign rests on that the plan does not quote:
- section 1: the validator's rule on marked records, the proof that its six checks are KS1's definition read on records, and
  the probe that compares them on every small document (amended at M6-T4a-r4: the rule and the checks are stated in the plan
  alone, and this section points to them);
- section 2: the redesign's verdict on every document of the set's validator part;
- section 3: the 15 throwables of the pinned standard library (N29's measurement);
- section 4: where each note N22 to N29 went.

## 1. The validator's rule is the definition, read on the records (F6)

**Why.** F6: round 3's four bullets and their conclusion, "every marking that passes is the shape of a union of closed trees",
were false on three documents that the reviewer built:
- a `super` cycle of two marked records;
- a marked root with an empty list;
- a marked record of kind `final`, `class` or `interface`.

The reviewer named three bullets that repair those three. Closing F6 by class means stating the rule as the definition itself,
and then showing that the checks are that definition, not a list of the shapes found so far.

**What a document holds, the rule (D), what stays the lifter's, and the checks (V)** (amended at M6-T4a-r4, F7). This note no
longer states them. Their one statement is `plan/M6-tasks.md`, KS1, "The validator's rule is the definition, read on the
records": the table and the rule under it (D), what its right column drops (the lifter's), and V1 to V6 (V). The proof below
uses their words: a *candidate record*, the *tree* T(R) of a candidate record R whose `super` is `java.lang.Object`, and (c),
(d) and (e) as the table's right column states them, with (c) read for every entry of the list of every candidate record of
T(R), R's own list included.

At `2683ea7b` this section worded D and V itself. Its (c), "every listed name has a record whose `super` is its lister", meant
the per-entry reading, and `Trees.java` computes that reading. The plan's sentence at that commit did not mean it (F7). The
fourth redesign's measurement of the one statement against the reviewer's readings is `docs/notes/m6-t4a-r4.md`, section 1.

**V holds exactly when D holds.** Write M for the marked records, L(m) for a list, s(r) for a `super`, and Cand for the
candidate records (so Cand ⊆ M).
- *From V to D.*
  - By V1 and V2, M ⊆ Cand.
  - Take m in M. By V6 its chain m = m₀, m₁ = s(m₀), …, mₖ stays in M and ends at an mₖ whose `super` is `java.lang.Object`. So mₖ
    is a root.
  - By V5, each m_{i+1} lists m_i. Going down from mₖ, each m_i is in T(mₖ), since m_{i+1} is a candidate record of T(mₖ).
    So m is in a root's tree.
  - Each root's tree is closed. Its members other than R are names listed by its candidate records, and these are in M:
    - V2 gives each listed name a record and no list a name twice: (c)'s first half, and (e);
    - V3 gives (c)'s second half;
    - V4 with M ⊆ Cand gives (d).
  - So M ⊆ ⋃ (T(R) ∩ Cand). The other inclusion is Cand ⊆ M.
- *From D to V.* Take m in M, a candidate record of a closed tree T(R).
  - V1, and V2's first part, hold since m is a candidate record. V2's other two parts are (c) and (e). V3 is (c).
  - V4: a listed p is in T(R), so by (d) it is R, final, or a candidate record (so marked). It cannot be R: by (c), s(R) would be
    m, but s(R) is `java.lang.Object`.
  - V5: m is R, whose `super` is `java.lang.Object`; or m entered T(R) from the list of a candidate record n, and then s(m) = n
    by (c). n is marked and lists m.
  - V6: give each member of T(R) the step of the least-fixpoint iteration at which it enters. A member other than R enters from
    a candidate record that entered at an earlier step, and that record is its `super` by (c). So the `super` chain from m
    descends in steps, through candidate records (all marked), to R, whose `super` is `java.lang.Object`. In particular m is on
    no cycle.
- *No record in two trees, and none marked twice.* V-CLS-1 gives one record per name. By V3, a record is listed only by its
  `super`, so the `super` chain from a member is the one path up its tree, and it ends at one root.

Round 3's four bullets are V5, V3 with V4, and V2's "a record" and "no class twice". The reviewer's three are:
- V1;
- V2's "at least one entry" with V4. With V1, "final exactly when not marked" is "marked or final";
- V6.

The reviewer's three are therefore members of the class, and the class is D.

**The probe.** `docs/notes/m6-t4a-r3/Trees.java` computes D, V, round 3's four bullets (B), and the reviewer's three (R1 to
R3) on every document of two alphabets, then on named plants. It reads no clock, no file and no randomness. From the repository
root, inside the agent image (about 3.8 CPU s):
```
d=build/m6t4a-r3a; mkdir -p $d && cp docs/notes/m6-t4a-r3/Trees.java $d/ && (cd $d && java -XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:-UsePerfData Trees.java > trees.txt)
```
It ran on 2026-10-13 on the pinned JDK (Temurin 21.0.12.1): twice, and once in `env -i` with only the JDK and `/usr/bin:/bin` on
`PATH`. The three outputs are byte-equal; one is `docs/notes/m6-t4a-r3/trees.txt`.

The two sweeps:
- *Sweep 1*, three names, 36,264,691 documents. Each name has a record or not. A record has kind `final`, `class` or `abstract`;
  `super` `java.lang.Object`, `java.lang.Enum`, or one of the three; and no mark, or a mark with a list of up to two entries
  over the three names and Z (a name with no record).
- *Sweep 2*, two names, 78,961 documents: all four kinds, and `java.lang.RuntimeException` as a `super` too.
- Both D and V read a kind only as "is `abstract`" and "is `final`", so `class` stands for `interface` in sweep 1.
  `java.lang.Enum` stands for every other `super` without a record, and sweep 2 shows that a predefined class reads the same.

| | Sweep 1 | Sweep 2 |
|---|---|---|
| documents where D holds (with a marked record) | 4,204 (108) | 443 (2) |
| documents where V and D disagree | **0** | **0** |
| B admits, and D refuses (F6's class) | 13,212 | 534 |
| … of those, by which of R1 to R3 fail: R1 only, R2 only, R3 only, R1+R2, R1+R3, R2+R3, all, none | 234, 949, 1,104, 3,344, 1,428, 363, 5,790, **0** | 6, 45, 48, 171, 108, 6, 150, **0** |
| B refuses, and D admits | 0 | 0 |
| B with R1 to R3 disagrees with D | **0** | **0** |
| documents where only V1, V2, V3, V4, V5, V6 fails | 252, 5,661, 11,130, 252, 0, 1,104 | 6, 173, 110, 6, 0, 48 |

On three records, no document fails V5 alone. A record that only V5 catches has a marked `super` that does not list it. That
needs a root with a child of its own, the record, and a child of the record: four records, `T10` below. So each of the six
checks catches a document that the other five admit.

**The plants** (`trees.txt`, "plant"). Each prints the six checks that fail and D's verdict, and V agrees with D on each. These
are the members of F6's class beyond round 3's three:

| Plant | Document | V | D |
|---|---|---|---|
| `T1` | a marked record that is its own `super` and lists itself | V6 | fails |
| `T2` | a cycle of three marked records | V6 | fails |
| `T3` | a marked record below a cycle of two | V6 | fails |
| `T4` | a listed record of kind `class`, not marked (Java's `non-sealed`) | V4 | fails |
| `T5` | a listed record of kind `abstract`, not marked | V4 | fails |
| `T6` | a listed record of kind `interface`, not marked | V3, V4 | fails |
| `T7` | a listed name with no record | V2 | fails |
| `T8` | a list that names a class twice (`SDup`) | V2 | fails |
| `T9` | two marked records list one class | V3 | fails |
| `T10` | a marked record whose `super` is a marked record that does not list it | V5 | fails |
| `T11` | a marked record whose `super` is an unmarked record | V5, V6 | fails |
| `T12` | a marked record whose `super` is `java.lang.Enum` (`EB`, N20) | V5, V6 | fails |
| `T13` | a marked record whose `super` is a predefined exception class | V5, V6 | fails |
| `T14` | a marked root listed by another marked root | V3 | fails |
| `T15` | a marked root that lists itself | V3 | fails |
| `T16` | a cycle of two marked records, one of them a root's child | V3, V6 | fails |
| `K1` | kotlinc's `S` (lists `A`, `B`, `M`; `M` lists `C`, `D`) | valid | holds |
| `K2` | two disjoint trees | valid | holds |
| `K3` | three node levels (`S3`, `JD`) | valid | holds |
| `K4` | an unmarked final record whose `super` is a node that does not list it | valid | holds |
| `K5` | a record whose `super` is a variant | valid | holds |
| `K6` | `ir/cycle.json` as it is, with no mark | valid | holds |

**`K4` and `K5`: records outside every tree.** The lifter writes such a record when a method names a class that extends a node
without being listed, or that extends a variant. The JVM loads neither: JVMS §5.3.5 refuses an unlisted subclass (KS1's table,
link 3), and every version refuses a subclass of a final class (link 6). So no object of either exists. The rule reads marked
records, and these are none. A *variant* is a final class of a tree (the Words), so its record is one that a marked record's
list names, and the checker reads it so. `K4`'s `X` is then no variant. Its `super` is not `Object` or `Record`, so its type
is `UNSUPPORTED_TYPE` by M4's rule, as today.

**A listed class that can have no record** fails (c) on the class files: it is not analysed, cannot be written, or is a
throwable. So the lifter marks nothing of that tree. Its candidates stay abstract classes, refused as today:
- the type, `UNSUPPORTED_TYPE`;
- the test, `UNSUPPORTED_INSN:instanceof`;
- a cast below it, `UNSUPPORTED_INSN:checkcast` (L36).

**V-CLS-2's reach.** The class set's fifth rule adds the tree of a node to the set. V-CLS-2 reaches a record "by the `super`
of a record that has one, by the type of a field of a record, or by rule 4", so it must also reach a record named by the list
of a reached marked record. Otherwise a variant that no method names would be unreached and the document invalid.

**`K6`, the unmarked cycle.** A `super` cycle of unmarked records only is no marking, and M4's rules read it as before.
`bin/achates validate-ir` still says `valid` of `ir/cycle.json` on this branch, run again here, so the set's pin in `run.sh`
holds. The checker refuses each class of the cycle, whose `super` is neither `Object` nor `Record`. The JVM loads none
(`ClassCircularityError`).

## 2. The third redesign against the set's validator part

`tests/fixtures/review/M6-T4a/expected/reading.md`, "The validator's shape check", and `ir/cycle.json`. No row stands against
the redesign. Each document that the four bullets admitted and that is no union of closed trees fails at least one check, and
the one document that stays valid has no mark.

| Document | Round 3's four bullets | The third redesign | Plant |
|---|---|---|---|
| `ir/cycle.json` as it is (no mark; `run.sh` pins `validate-ir`: valid) | no mark, nothing to check | valid: no marking (M4's rules unchanged) | `K6` |
| `ir/cycle.json`, both records marked, each listing the other (kinds `class` and `final` as in the file) | admitted (F6) | invalid: V1, V6 | `F6a` |
| the same, both of kind `abstract` (only the cycle wrong) | admitted (F6) | invalid: V6 | `F6a'` |
| a marked root with an empty list | admitted (F6) | invalid: V2 | `F6b` |
| a marked record of kind `final` listed by a marked root | admitted (F6) | invalid: V1 | `F6c` |
| the same, of kind `class` | admitted (F6) | invalid: V1 | `F6c'` |
| the same, of kind `interface` | admitted (F6) | invalid: V1 | `F6c''` |

When M6-T4b's validator has the rule, `run.sh`'s pin on `ir/cycle.json` still holds, since the file has no mark. The marked
forms are the rule's patches in the text: each patch adds a mark to a valid example, as `F6a` to `F6c''` and `T1` to `T16` do.

## 3. The throwables of the pinned standard library (N29's measurement)

Section 4b of `tests/fixtures/review/M6-T4a/expected/probes.txt` (the reviewer's, round 3) gives one line per throwable class of
`kotlin-stdlib-2.4.20.jar`: 15 of its 994 classes. Each is at version 52; none declares `fillInStackTrace` or a `<clinit>`;
every chain is clean, and every name meets 2.6's rule. The column "first outside" is the first class of the chain that is not
of the library.

| Class | First outside | Constructors (`()V`, `(String)V`) | KS4 |
|---|---|---|---|
| `kotlin.NoWhenBranchMatchedException` | `RuntimeException` | both trivial | modeled |
| `kotlin.KotlinNothingValueException` | `RuntimeException` | both trivial | modeled |
| `kotlin.UninitializedPropertyAccessException` | `RuntimeException` | both trivial | modeled |
| `kotlin.KotlinNullPointerException` | `NullPointerException` | both trivial | modeled |
| `kotlin.io.ReadAfterEOFException` | `RuntimeException` | `(String)V` only, trivial | modeled |
| `kotlin.NotImplementedError` | `java.lang.Error` | not trivial | not modeled: no `Error` is |
| `kotlin.jvm.KotlinReflectionNotSupportedError` | `java.lang.Error` | both trivial | not modeled: no `Error` is |
| `kotlin.TypeCastException` | `ClassCastException` | both trivial | not modeled: not predefined |
| `kotlin.io.FileSystemException` | `java.io.IOException` | neither (a `File` each) | not modeled |
| `kotlin.io.AccessDeniedException` | `java.io.IOException` | neither | not modeled |
| `kotlin.io.FileAlreadyExistsException` | `java.io.IOException` | neither | not modeled |
| `kotlin.io.NoSuchFileException` | `java.io.IOException` | neither | not modeled |
| `kotlin.io.TerminateException` | `java.io.IOException` | neither (`(File)V`) | not modeled |
| `kotlin.io.path.IllegalFileNameException` | `java.nio.file.FileSystemException` | neither (a `Path` each) | not modeled |
| `kotlin.time.InstantFormatException` | `IllegalArgumentException` | `(String)V` not trivial (a `checkNotNullParameter`) | not modeled |

The first five are the classes that KS4's sentence models, and the text lists them (KS4, "What it models").

## 4. Where each note went

- **N22** (KS2.5's pushes): the pushes are the first three rows of section 6's table, `ldc` by the raw pool tag, as L38.3 reads
  it. D7 names the dynamically computed constant, whose resolution runs its bootstrap method (JVMS §5.4.3.6; `L18`), as outside
  the list by its tag.
- **N23** (the validator's must-analysis on the structured form): KS3.3 gives the state after every statement, as V-USE-2's
  *Assigned* does:
  - `assign` as on blocks, and any other statement that does not jump leaves the state;
  - a jump gives the top, and `break` and `continue` hand their state to their target;
  - `if`: the arms with their edges' facts, then the meet;
  - `switch`: every arm from the state, then the meet;
  - `block`: the meet of its end and its `break`s;
  - `loop`: the body from the greatest fixpoint of the entry, its end and its `continue`s; after it, the meet of its `break`s.

  These are the block form's equations read on the structure (13.8).
- **N24** (Link(E) for a standard-library class): KS4, "Where Link(E) finds E". The pinned library is a source of L31's loader
  for such a class: E and its chain's library classes come from the bytes that the sentence read. (Amended at M6-T4a-r4, N32:
  the loader has that source already, since the pinned library is an element of the class path, and the text adds none;
  `docs/notes/m6-t4a-r4.md`, section 3.)
- **N25** (a tree with an open variant): KS2.2. A node's type is a type only when every variant of its tree is one. An open
  variant makes the tree's nodes open, and its other variants stay types. The other form, an inductive over the closed variants,
  is sound only before v4, so it is not taken.
- **N26** (kotlinc writes no nest attribute) and **N27** (a root with both nest attributes never loads): two lines of
  `docs/notes/nestmates.md` in M6-T4a's "It writes".
- **N28** (two sound shapes refused on coverage): "What the form refuses that a list would take".
- **N29** (the five classes KS4 models): KS4, "What it models", with section 3 above as the measurement.

The promise question is unchanged. This redesign changes no meaning of KS7, and M6-P1's draft has the same two wording lines as
before (decision "M6-T4a-r2", item 7).
