# M5-T1a, the fifth redesign: the evidence

Architect, 2026-10-09, branch `M5-T1a` at `07df4b67` (round 5 of step 0 committed; the lifter is `main`'s, and the branch changes no code). This is the evidence for decision "M5-T1a, the operator's sixth round and the fifth redesign", for "Task 1: the design" (D1, D4, the family) and for M5-T1-f2's words in `plan/M5-tasks.md`. It follows round 5's F9 and its notes R5-N1 and R5-N2 (`docs/reviews/M5-T1a.md`, "Step 0, round 5"). Every number was read on this tree, in this container, with the pinned JDK (Temurin 21.0.12.1+1) and the CLI's install (ASM 9.10.1). The earlier evidence is in `docs/notes/m5-t1a-redesign.md` and `-redesign2.md` to `-redesign4.md`, and is not repeated here.

The operator's brief, under the person's standing OK of 2026-10-08 (about 23:55: prefer the design that closes a class of problems):
- close the family of F9, not F9 alone;
- state the general rule: D1's access decision depends only on classes already loaded before the read;
- measure it against the simplest alternative, which drops nestmate access from D1;
- choose the cleaner of the two that costs nothing on the record, and say why it closes the family, through every way an access check can load a class;
- take R5-N1 and R5-N2 into the words.

## 1. The program

`docs/notes/m5-t1a-redesign5/Access.java` is a measurement. It is not a check, and it is not the lifter. It reads every `getstatic` of every class file of a unit and resolves it by JVMS §5.4.3.2 over the unit: the owner first, then its superinterfaces, then its superclass. It keeps the reads that resolve to a constant field (`static final`, one of D2's types) of a class of the unit. A unit is a jar, or a class-path root of a directory, found from each class file's name. Versioned entries (`META-INF/versions/`) are left out, so that a name is one class. For each read it gives the path by which JVMS §5.4.4 decides it, which class the reference names, and what each option does with it (section 2).
- D is "in the form" when D2 and D3 hold under the second redesign's static reading (`docs/notes/m5-t1a-redesign2/Form.java`, compiled beside it).
- The nest is read as the pinned JVM reads it: `NestHost` and `NestMembers` count only from 55 (CF4 stops a class file that holds them below 55). The host must be in the same package, and must list the class by name.
- `--probes` reads the reviewer's probes of rounds 1 to 5 the same way: the set's listings and Java files, and the generators of `tests/fixtures/review/M5-T1a/tools/Probe5.java`. They are the reviewer's bytes, got by reflection.

Runs, from the root (`W` a scratch directory, `L=frontend/cli/build/install/achates/lib`, `J` the 392 jars under `/cache/gradle`):
```
javac -nowarn -cp "$L/*" -d $W/acc docs/notes/m5-t1a-redesign2/Form.java docs/notes/m5-t1a-redesign5/Access.java
javac -nowarn -cp "$L/*" -d $W/p5 tests/fixtures/review/M5-T1a/tools/Probe5.java
java -cp "$L/*:$W/acc" Access --reads build/fixtures            > reads-record.txt   # 0.6 s
java -cp "$L/*:$W/acc" Access --reads $L/*.jar                  > reads-libs.txt     # 5 s
java -Xmx2g -cp "$L/*:$W/acc" Access --reads $J                 > reads-gradle.txt   # 15 s; one jar in memory at a time
java -cp "$L/*:$W/acc:$W/p5" Access --probes tests/fixtures/review/M5-T1a > probes.txt
```

## 2. The general rule, and the options measured

**The general rule.** D1 decides a read only from classes that a JVM has loaded before the read: the reader, which L12 links, and D, which D4 defines in a loader that holds D alone (with `Object`, D's superclass by D2). No class that the pinned JVM loads first at the `getstatic` may enter D1's decision. That is F9's family, "D1 reads a class that no JVM has loaded before the read", stated once.

The options, each read by `Access.java`:
- **jvms:** JVMS §5.4.4 in full, through any owner. This is what the pinned JVM allows when every class loads, and it is the baseline: an option that lets in a read that the JVMS refuses would be unsound. None does.
- **A, the general rule with nestmates:** the reference names D, and §5.4.4 applies, but its nestmate test passes only through a nest host that is the reader or D. **A+** is the same rule at its widest: the reference may also name the reader, whose supertypes the JVM loaded with it, and the field is then found in a superclass D of the reader.
- **B, no nestmate:** the reference names D. Access is `docs/ir-spec.md` L19's strict link, (b) and (c), "the strict form that needs no class but the two it compares": D is public or in the reader's package; F is public, or protected or package-private with D in the reader's package, or private with the reader D itself. L32 already links fields this way on `main` ("a nestmate is left out, as there").
- **B′, same class or public only:** the reference names D, and either the reader is D, or F and D are both public.

## 3. What each option refuses, measured

Reads of a constant field of a class in D2 and D3's form that the JVMS lets in:

| Class files | Classes in the form, read | Reads | Their paths (JVMS §5.4.4) | A+ refuses | A refuses | B refuses | B′ refuses |
|---|---:|---:|---|---:|---:|---:|---:|
| The record (`build/fixtures`, 2,692) | 6 | 10 | the same class: 10 | **0** | **0** | **0** | **0** |
| The tool's 37 library jars (33,355) | 21 | 125 | the same class: 125 | 0 | 0 | 0 | 0 |
| The build's Gradle cache (392 jars, 216,792) | 201 | 1,500 | the same class 1,380; package 70; protected, the same package 22; public 24; protected, a subclass in another package 4 | 0 | 32 | 32 | 100 |

- **On the record, every option costs nothing.** The ten reads of the six classes' constants are each in D itself, through a reference that names D.
- **No read of a table in the form goes through a nestmate, anywhere measured.** None of the 1,635 reads is of a private field of another class. Across fields of every type, the tool's jars hold 22 such reads (each with D as the nest host, none of D2's types) and the Gradle cache holds one (with no nest at all). That is the reviewer's count again (round 5, F9's cost).
- **So A and B refuse the same reads**, and the nestmate clause gains nothing measured. The 32 refused in the Gradle cache are refused for the reference alone. Each names the reader, and F is declared in a superclass D of it (javac writes the qualifying type, JLS §13.1):
  - commons-lang3's `UnicodeEscaper` reads `HEX_DIGITS:[C` of `CharSequenceTranslator` (4, and 4 in gradle-api's copy);
  - jgit's `WorkingTreeIterator`, `EmptyTreeIterator` and `DirCacheIterator` read `zeroid:[B` of `AbstractTreeIterator` (12, and 12 in gradle-api's copy; 4 of them from another package).

  A+ takes them, since the reader's supertypes are loaded with it.
- **B′ refuses 68 more:** package-private tables read by another class of their package (62), protected ones read in their package (2), and public ones in a class that is not public (4). The package test reads only the two names, so B′ closes nothing more than B does.

## 4. The probes of rounds 1 to 5 (`probes.txt`)

Of the 180 reads in the set's probes, 159 are each in D itself, and one (`OvlRef`, round 3) reads a public field of another class; every option lets these 160 in as the JVMS does (and CF1 stops `OvlRef`'s run first). The other 20 are listed here.

| Probe | Path | jvms | A+ | A | B |
|---|---|---|---|---|---|
| F9: `H5okR`, `H5dupR`, `H5bothR`, `H5lenR`, `H5srcR`, `H5finR`, `H5missR`, `HfOuter$A` | private, another class; nest host a third class | in | refused | refused | refused |
| `NtC` (round 2), `Nest55` (round 4), `Nest551`, `H5rdupR`, `H5ddupR` (round 5) | private, another class; nest host D | in | in | in | **refused** |
| `PrC`, `NlC`, `NestOld`, `NestOldA`, `NestOldB` | private, another class; no nest (the JVM's view, nests from 55) | refused | refused | refused | refused |
| `PkC` | package-private, another package | refused | refused | refused | refused |
| `RoE` (round 1) | the reference names the reader `RoE`; F is declared in the interface `RoI` | in | in (then outside at D2) | refused | **refused** |

- Under B, every F9 probe is refused at D1, whether its host loads (`H5ok`, `H5miss`) or not.
- The pins that move under B:
  - `NtC`, `Nest55`, `Nest551` and `H5rdupR` were in, `{1}`, and are now refused at D1. That is a cost: the JVM reads 1.
  - `H5ddupR` was refused at D4 (`ClassFormatError`), and is now refused at D1 first.
  - `RoE` was outside at D2 (an interface), and is now refused at D1 first.

  No probe that the JVMS refuses is let in by any option.

## 5. Every way the read can make the JVM load a class

What the pinned JVM does at a `getstatic` of a field reference `owner.name:desc` in the reader R, read from JVMS 21 §5.3.5, §5.4.3.1, §5.4.3.2, §5.4.4 and §5.5, and HotSpot's order (`Reflection::verify_member_access`, by reading, not run). "Loads" means that the JVM loads, or tries to load, a class that was not loaded before the instruction.

| Step | What it can load | Under B |
|---|---|---|
| §5.4.3.2 resolves the class reference first (§5.4.3.1) | `owner`, with its superclass and superinterfaces, transitively (§5.3.5 step 3) | `owner` is D, so the JVM loads D and `Object` (D2: superclass `Object`, no superinterface). D4 has defined and linked D alone in the pinned JVM before the read |
| §5.4.3.1's access check of the class | nothing: flags and names | D public or in R's package |
| §5.4.3.2's field lookup | nothing more than the step above: `owner`'s supertypes are loaded | D declares F (the lookup stops at its first step) |
| §5.4.4, public | nothing | F public |
| §5.4.4, protected: R a subclass of D | nothing: R's superclass chain was loaded with R | not read. Protected counts only in D's package, as L19 (c) |
| §5.4.4, protected or package: the same run-time package | nothing: names and the defining loader (one loader, standing condition 1) | the two package names, which CF1 makes the JVM's bytes |
| §5.4.4, private: the nestmate test | **the nest host of R and of D**, each resolved from its `NestHost` (the only clause of §5.4.4 that resolves a class). Neither L12 nor D4 loads a third host: F9 | private only with R = D. HotSpot returns at `current_class == member_class` before any nest test, and by the JVMS a class belongs to its own nest, whichever host that nest has |
| §5.3.4, loading constraints on the field's type | nothing for a primitive type, or an array of one: the constraint is on the element class | D2's types only |
| §5.5, initializing the declaring class | D's superclass (`Object`) and the superinterfaces that declare default methods (none: D2) | D3's initializer, which loads no class (D4) |

So under B, the read makes the JVM load D and `Object` and nothing else, both loaded before the read in D4. The reader is already running, and L12 linked it. Every class that D1's decision reads is R or D. It reads no attribute: not `NestHost` and `NestMembers`, and not R's supertypes.
- **F9's family is empty under B, by construction.** A member would be a class that D1's decision reads and that no JVM loads before the read. D1 reads only R and D, and this table lists every class that the read can load.
- **F8's road is gone from D1 as well.** D1 reads no nest attribute, so CF4 is no longer needed for D1. CF4 stays for every other rule that reads an attribute (M5-T1-f2).
- **Under A, the family is also empty**, since the host must be R or D. But D1 then reads two attributes of two classes, the host's package and a list by name, with CF4 for the version. Each is a place where a round can attack, and none lets in a table that B refuses (section 3).
- **A+ also stays within the rule.** It reads R's supertypes, which the JVM loaded with R, and L12 linked them in its scratch loader. It would take the 32 reads of section 3. That is a widening with its own design if C1 or M7 shows tables read so, as for loops. It is not needed to close the family.

## 6. The notes of round 5: where their words go

- **R5-N1, M5-T1-f2's words.**
  - Its last paragraph says: "CF1 and CF4 make the names, and which predefined attributes count at a class file's version, the pinned JVM's. Whether the pinned JVM loads a class file (JVMS §4.8's format checks, such as an attribute twice; a final superclass), and what an attribute means under another condition (`Record` in a class whose superclass is not `java/lang/Record`, `ConstantValue` on a field that is not static), is for the rule that reads it." That replaces "ASM reads names and attributes as the pinned JVM reads them".
  - In "The family" (task 1's and M5-T1-f2's), kind (iii) says that standing condition 1 holds a class that the program's JVM does not find, not one that it finds and cannot load. Such a class is held only where a JVM loads it before a rule reads it: D4 for D, L12 for the reader's class.
  - The rule for every later rule: **a rule that reads a class must read only classes that a JVM loads before the read, or load the class there itself.** It reaches L33's nestmate constructors (if M5 links them) and M6's `PermittedSubclasses`. `docs/promise/` is not touched.
- **R5-N2, D4's words at version 50.** JVMS §4.10 lets a JVM choose at version 50 only: when type checking fails, it may verify again by type inference. The pinned JVM does (`Fm50W`: `{11}`, and no option turns it off). A JVM that implements the JVMS for SE 21 and does not would throw `VerifyError` while D links, where the form extracts. Standing condition 1 admits such a JVM, and a `VerifyError` "with the same classes as L12's" stays inside A. So the promise does not carry the pinned JVM's choice, and decision "M5-T1a, the person's fourth round and the third redesign" did not take the like reading for F7.
  - Taken: **D4 refuses a D whose major version is 50**, before it defines D. Below 50 the JVMS has one verifier (inference), and from 51 one (type checking), so at every version that D4 lets in, D's linking has one outcome under the JVMS.
  - Cost (`docs/notes/m5-t1a-redesign4/floor-*.txt`, D2 and D3's form by version): none on record (the six are at 65); 8 of the Gradle cache's 254 class files in the form (11 fields); 1 of the tool's 22 (1 field).
  - `Fm50`, `Fm50F` and `Fm50W` are refused at D4 for their version.
  - L12's half (`main`): a lifted class of version 50 is linked by the pinned JVM's fail-over too. That is outside task 1, and goes to M5-T1-f1, L12's linking, designed at M5-S2. The record holds no class file at 50 (`-redesign4.md`, section 2), so a refusal there costs nothing on record. The person may instead give the promise word that the JVM's choice at 50 is the pinned JVM's: a promise change, and theirs to make (`STATUS.md`, "Needs a human").
