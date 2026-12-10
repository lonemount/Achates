# M5-T1-f1: G5's form by class (step 2, round 1, F1)

Architect, 2026-10-11, after round 1 of the reviewer's step 2 on the diff (`b0f50eed`, `docs/reviews/M5-T1-f1.md`, "Finding F1"). The decision is "M5-T1-f1, G5's form by class" in `docs/decisions.md`. The pinned JDK ships no `src.zip`, so every answer below is measured in the pinned JVM (`21.0.12.1+1-LTS`), not quoted from HotSpot's sources. No product code runs: `G5form.java` uses a plain loader of its own, as F5's probe did (`docs/notes/m5-t1-f1-redesign.md`, section 9).

## 1. The commands

One JVM per line, one core, in the foreground. The first line takes 1.5 s of wall time and 1.4 CPU s.

```
lib=frontend/cli/build/install/achates/lib
javac -nowarn -cp "$lib/asm-9.10.1.jar" -d build/g5form/cls docs/notes/m5-t1-f1-g5form/G5form.java
java -XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:TieredStopAtLevel=1 -cp "build/g5form/cls:$lib/asm-9.10.1.jar" G5form > g5form.txt
for f in "" -XX:-BytecodeVerificationRemote -Xverify:none -XX:+BytecodeVerificationLocal \
         "-XX:+UnlockDiagnosticVMOptions -XX:-BytecodeVerificationRemote" \
         "-XX:+UnlockDiagnosticVMOptions -XX:+BytecodeVerificationLocal -XX:-BytecodeVerificationRemote"; do
  echo "flags [$f]: $(java -XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:TieredStopAtLevel=1 $f \
    -cp "build/g5form/cls:$lib/asm-9.10.1.jar" G5form premise 2>&1 | tr '\n' ' ')"
done > premise.txt      # the second and fourth lines: the JVM does not start without the unlock option
```

## 2. The targets (34)

- **The reviewer's step 2** (`review/M5-T1-f1`, `tools/Form1f1.java`), the same bytes. The seven shapes are `Own`, `OwnPriv`, `SubPs`, `SubPi`, `SubProt`, `q/SubPkg` and `Ifc`, and the four controls are `Plain`, `OwnPi`, `OwnBad` and `OwnPiBad`. One more shape, `AllStatic`, declares every one of `Object`'s eleven methods as `static`: no member of `Object` is out of reach of a declaration.
- **Step 0's G5 kinds** (round 2, `expected/probes.txt`, "G5: the kinds") and F5's targets:
  - `Good`, `BadV`, `NoSuper`, `CycA`, `Trunc`, `V99`, `ExtIfc`, `ExtJdk`, `ExtHidden` and `Missing`;
  - `Asg` (the verifier must load a missing class: `AsgBig`'s shape under the bound), `BadIfc`, `GoodIfc`, `ImplBad` and `Desc`.

  Three more: `Good49` and `BadV49`, at major version 49 (the inference verifier), and `DescF`, whose field and constructor name a missing class. `Big` and `AsgBig` are left out: W is the loader's (G4), not the form's, and this probe's loader has no W.
- **Initializers** (G0's second check): `Clinit`, `SubClinit` (it extends `Clinit`), `IfcClinit` (an interface with an initializer) and `ImplIfcClinit` (it implements `IfcClinit`).

Each form loads T with `Class.forName(T, false, loader)` in a fresh loader whose parent is the platform loader, then links T by the form. The JVM's own answer is `Class.forName(T, true, <a fresh loader>)`.

## 3. The forms, against the JVM (`g5form.txt`)

| Form | Agrees | JVM links, form says not linked | JVM does not link, form says linked | Initializer ran |
|---|---|---|---|---|
| A `privateLookupIn(c).findVirtual(c, "getClass", ()Class)` (the branch; `main`'s `linkClass`) | 26 / 34 | 8: the seven shapes and `AllStatic` | 0 | 0 |
| B `privateLookupIn(c).findStatic(c, "achates;link", ()V)` | 34 / 34 | 0 | 0 | 0 |
| B′ the same, with a name built at run time (the JVM has no symbol for it) | 34 / 34 | 0 | 0 | 0 |
| B″ `findStaticGetter(c, "achates;link", int.class)` | 34 / 34 | 0 | 0 | 0 |
| C `Class.forName(T, true, loader)` | 34 / 34 | 0 | 0 | 3: `Clinit`, `SubClinit`, `IfcClinit` |
| D′ `privateLookupIn(c).ensureInitialized(c)` | 34 / 34 | 0 | 0 | 3, the same |
| D `privateLookupIn(c).accessClass(c)` | 27 / 34 | 0 | 7: `OwnBad`, `OwnPiBad`, `BadV`, `BadV49`, `Asg`, `BadIfc`, `ImplBad` | 0 |
| E `Class.forName(T, false, loader)` alone | 27 / 34 | 0 | 7, the same | 0 |
| F `getDeclaredFields()` and `getDeclaredConstructors()` | 33 / 34 | 1: `DescF` (it loads `Other`) | 0 | 0 |

- **A** is F1. A declaration of `getClass()Ljava/lang/Class;` in T's hierarchy (`static`, or `private` or not accessible in a superclass) makes the lookup end with `IllegalAccessException` over `IncompatibleClassChangeError` or `IllegalAccessError` after HotSpot has linked T.
- **C and D′** link, but they initialize T. L12 and G0's second check say that a link runs no initializer. (`ImplIfcClinit` runs none, since a class's initialization does not initialize an interface that declares no default method, JVMS §5.5.)
- **D and E** do not link. They say linked for seven classes that HotSpot does not verify, which is the unsound direction.
- **F** links, but it loads every class that a field's or a constructor's descriptor names, which G1 forbids (round 2's reason against `getDeclaredMethods()`).
- **B, B′ and B″** agree on all 34 targets and run no initializer.
- **The names asked.** For each of the 34 targets, A, B, B′ and B″ ask the loader for the same names. So the new form loads no class that the old one did not.
- **Image targets, through `publicLookup()`**, which is how `JvmVerifier.execute` reaches a class the loader did not define (L31's `new` of an exception class of the image):
  - `RuntimeException`, `IllegalStateException` and `ArrayList`: A returns, and B ends with `NoSuchMethodException` over `NoSuchMethodError`. Both mean linked.
  - `sun.security.util.Debug`: both end with an `IllegalAccessException` with no cause, the lookup's own access check. That is the tool's under both, as today.

The pinned JDK offers nothing else. Its `Class` has no link-only call: no `linkClass`, and no `ClassForNameDeferLinking` flag in `-XX:+PrintFlagsFinal`. `Lookup` has `ensureInitialized` (C's kind) and `accessClass` (D). `Unsafe` has `ensureClassInitialized` and `shouldBeInitialized`, the first of which initializes and the second of which links nothing (`javap -p`).

## 4. Why B is a form by class

- **No class declares the name.**
  - JVMS §4.2.2 forbids `;` in every method and field name, at every class-file version. HotSpot's format check refuses a class that declares one: `ClassFormatError: Illegal method name "achates;link"` (or `Illegal field name`), at majors 45, 49, 50 and 61 (`g5form.txt`, last lines).
  - The pinned image is not format-checked. It has 27,777 class files with 346,164 fields and methods, and no name that §4.2.2 forbids: no `.`, `;`, `[` or `/`, no empty name, and no `<` or `>` outside `<init>` and `<clinit>`.

  So no class that a link's loader defines, and no class of the image, declares `achates;link`.
- **HotSpot links first, then looks the name up.** Every target that does not verify ends with the link's own error (`VerifyError`, or the `NoClassDefFoundError` of a class the verifier loads), never with "no such method". After a link, the lookup finds no member, whatever T and its supertypes declare. Only then does the answer depend on nothing but the link.
- **The two answers, at the top.** MethodHandles turns the JVM's answer into a `ReflectiveOperationException`, one level down, as round 2 measured:
  - the lookup's "no such method" (`NoSuchMethodError`) arrives as `NoSuchMethodException`;
  - every other `LinkageError` (the link's) arrives as `IllegalAccessException`.

  So *linked* is `NoSuchMethodException` over `NoSuchMethodError`, and *not linked* is `IllegalAccessException` over a `LinkageError`. The two are told apart by the exception at the top.
- **The link's "no" is never a `NoSuchMethodError`.**
  - Creation and loading (JVMS §5.3), verification (§5.4.1) and preparation with its loading constraints (§5.4.2) throw other `LinkageError`s. `NoSuchMethodError` belongs to method resolution (§5.4.3.3, §5.4.3.4).
  - Measured: none of the seven targets that fail at the link, nor any target of step 0's kinds, ends with one.
- **The symbol does not matter.** B uses a literal, whose symbol exists once the class that names it is loaded. B′ builds the name at run time, so the JVM has no symbol for it. Both give the same answer on all 34 targets. So the answer does not depend on whether some class's constant pool holds the string.
- **A static lookup.** `findStatic` fixes the lookup's kind for a class and an interface alike (`Ifc`, `GoodIfc`, `IfcClinit` are linked). The method form is taken over the field form (B″, equivalent) because it keeps the MethodHandles method resolution that round 2 measured.

## 5. The premise under the JVM's flags (`premise.txt`)

| Flags | G0's first check: `BadV` through B | A method named `achates;link` |
|---|---|---|
| none (the pinned defaults) | not linked (`IllegalAccessException` over `VerifyError`) | refused, `ClassFormatError` |
| `-Xverify:none` | linked | defined |
| `-XX:+UnlockDiagnosticVMOptions -XX:-BytecodeVerificationRemote` | linked | defined |
| `-XX:+UnlockDiagnosticVMOptions -XX:+BytecodeVerificationLocal -XX:-BytecodeVerificationRemote` | not linked | refused |

The two checks move together under every flag measured. So today's G0 already makes every link the tool's wherever the premise fails, and L38.4's list admits none of these flags. The decision still adds the premise to G0 as a fourth check (item 3): it costs one definition, and it makes the premise a measurement instead of a correlation.

## 6. What it changes

- **On record, nothing.**
  - A and B differ only where A's lookup of `getClass` meets a declaration in T's hierarchy. javac and kotlinc reject such a declaration ("getClass() in A cannot override getClass() in Object", JLS §8.4.8), and no `.asm` fixture writes one (`grep` over `tests/fixtures`).
  - So no golden, evidence result or manifest moves.
- **Beyond the record**, the seven shapes and `AllStatic` are linked, as the JVM links them:
  - L31's `new` and L32's `getfield` and `putfield` are lifted, where the branch refuses them with `UNSUPPORTED_INSN`;
  - L12 goes on, where the branch stops the tool.
- **The two controls** that do not verify stay not linked.
