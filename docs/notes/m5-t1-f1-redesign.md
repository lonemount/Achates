# M5-T1-f1, the redesign: the evidence

Architect, 2026-10-09, branch `M5-T1-f1` at `7b51174c` (step 0's round 1 committed; the lifter is `main`'s at `d6656346`: the branch changes no code). The evidence for decision "M5-T1-f1, the redesign" and for the design in `plan/M5-tasks.md`, "M5-T1-f1", after round 1's findings F1 to F4 and notes N1 to N4 (`docs/reviews/M5-T1-f1.md`, "Step 0, round 1"). Every number here is from the runs below.

## 1. The programs

`m5-t1-f1-redesign/Paths1f1.java` is a measurement, not a check, and not the lifter. For a class X it reads:
- **P(X)**, the number of paths in X's supertype graph that start at X: P(X) = 1 + the sum of P(Y) over X's direct superclass and direct superinterfaces. The JDK's classes are read from the running JDK's image, as `World.known` reads them (the image first); a class on no class path and not in the image counts 1. P(X) is the number of nodes of X's supertype graph unfolded into a tree, so any walk of that graph from X, with or without a seen set, visits at most P(X) classes. It is computed by a loop (an explicit stack, three colours, memoized), and a supertype cycle has no P.
- **S(X)**, X and its supertypes that the class path has and the image does not: the classes that a link of X defines from the class path before the verifier asks for anything.
- **W**, a sum of P over the classes a loader defines. `--jars` and `--units` give W over S(X), from the class files alone. `--links` and `--links-units` run the link: a fresh loader per target, its parent the platform loader, that answers a name the image has with the platform loader's class, defines a name the class path has from its bytes after its supertypes (a work list), and finds nothing else; then `findVirtual(c, "getClass")`, as `JvmVerifier.linkClass` links. They report W over every class the loader defined, the verifier's included.
- `--cost` times HotSpot's define-and-link of generated shapes in such a loader, on a fresh thread of 8 MiB, by thread CPU time, after 20 warm-up links. `--depth` links one chain on a thread of a given size, in its own JVM.

`m5-t1-f1-redesign/ImgNames.java` counts the class files whose name the pinned image also has.

Runs, from the root (`L=frontend/cli/build/install/achates/lib`, `G` the 392 jars under `/cache/gradle`, every JVM with `-XX:ActiveProcessorCount=1 -XX:+UseSerialGC`):
```
bin/achates fixtures build --out build/fixtures                       # 2,799 class files, 1,690 units
javac -nowarn -cp "$L/*" -d $W docs/notes/m5-t1-f1-redesign/Paths1f1.java
java -cp "$L/*:$W" Paths1f1 --units build/fixtures $L/kotlin-stdlib-2.4.20.jar        > record.txt
java -cp "$L/*:$W" Paths1f1 --jars $L/kotlin-stdlib-2.4.20.jar                         > stdlib.txt
java -cp "$L/*:$W" Paths1f1 --jars $L/*.jar                                            > libs.txt
java -cp "$L/*:$W" Paths1f1 --jars $G                                                  > gradle.txt     # 40 s
java -Xss8m -cp "$L/*:$W" Paths1f1 --links-units build/fixtures $L/kotlin-stdlib-2.4.20.jar > links-record.txt
java -Xss8m -cp "$L/*:$W" Paths1f1 --links $L/kotlin-stdlib-2.4.20.jar                  > links-stdlib.txt
java -Xss8m -cp "$L/*:$W" Paths1f1 --links $L/*.jar                                     > links-libs.txt  # 20 CPU s
java -Xss8m -cp "$L/*:$W" Paths1f1 --links $G                                           > links-gradle.txt # 51 CPU s
java -cp "$L/*:$W" Paths1f1 --cost                                                     > cost.txt
(ulimit -c 1; java [-Xint] -cp "$L/*:$W" Paths1f1 --depth super|iface <n> <KiB>)       # depth.txt, one JVM each
java -cp "$L/*:$W" ImgNames build/fixtures; ... $L/*.jar; ... $G                       # img-names.txt
```
The host has 4 cores, and its 1-minute load was 21 to 37 during the runs (other sessions). The times are CPU times of the thread that did the work.

*A care for whoever reruns `--depth`:* this session ran it under `ulimit -c 0`, and the four JVMs that died sent their cores to the host's `systemd-coredump` all the same (`core_pattern` is a pipe, and the kernel ignores a limit of 0 for a pipe). The reviewer's set uses `ulimit -c 1`, which the kernel honours; so does the line above.

## 2. P and W from the class files alone (W over S(X))

| Class files | Classes | Max P | Max W over S | Max \|S\| | Deepest chain | Cycles |
|---|---:|---:|---:|---:|---:|---:|
| The record (`record.txt`: each of the 1,690 units its own class path, kotlinc's with the standard library) | 2,799 | 9 | 17 | 3 | 3 | 0 |
| The pinned Kotlin standard library (`stdlib.txt`) | 994 | 98 | 214 | 25 | 13 | 0 |
| The tool's 38 jars (`libs.txt`) | 33,329 | 531 | 2,482 | 43 | 15 | 0 |
| The 392 jars of the Gradle cache (`gradle.txt`; one index, the first class of a name) | 117,086 | 762 | 5,374 | 49 | 19 | 0 |

The largest are classes of the Kotlin compiler's PSI (`KtNamedFunction`, `KtUltraLightClassForAnonymousDeclaration`), whose interfaces form diamonds. No class of the record has P above 9.

## 3. Links: W over every class a link defines, the verifier's included

| Run | Links | Not linked | Max W of a link | Max classes a link defines | CPU |
|---|---:|---:|---:|---:|---:|
| The record (`links-record.txt`) | 2,799 | 2 (M4-T9b's two ECJ classes, which HotSpot rejects) | **51** | 8 | 5.5 s (whole JVM) |
| The standard library (`links-stdlib.txt`) | 994 | 0 | 263 | 25 | 0.4 s |
| The tool's jars (`links-libs.txt`) | 33,329 | 10 (9 `NoClassDefFoundError`, 1 `IllegalAccessError`) | **7,005** (`PsiRawFirBuilder$Visitor`) | 190 | 19.8 s |
| The Gradle cache (`links-gradle.txt`) | 117,086 | 131 (129 `NoClassDefFoundError`, 2 `IllegalAccessError`) | 6,365 | 231 | 51.1 s |

So of 154,208 links of real code, none has W above 7,005, and none on record above 51. A link costs 0.4 to 0.6 ms of CPU on average.

## 4. HotSpot's cost by shape (`cost.txt`)

Define is `Class.forName(T, false, loader)` with the work list; link is `findVirtual(c, "getClass")`. W is over the classes the loader defines.

| Shape | Classes | P(subject) | W | Define + link, CPU s |
|---|---:|---:|---:|---:|
| Diamond ladder, n = 12, one default method | 27 | 32,766 | 98,242 | 0.002 |
| the same, n = 16 | 35 | 524,286 | 1,572,786 | 0.030 |
| the same, n = 18 | 39 | 2,097,150 | 6,291,370 | 0.125 |
| Ladder, n = 16, no default method | 35 | 524,286 | 1,572,786 | 0.002 |
| Ladder, n = 10, one default and 1,000 abstract methods | 23 | 8,190 | 24,522 | 0.738 |
| Ladder, n = 12, one default and 1,000 abstract methods | 27 | 32,766 | 98,242 | 2.169 |
| Ladder, n = 12, 1,000 default methods | 27 | 32,766 | 98,242 | 0.968 |
| Superclass chain of 362 | 362 | 363 | 66,065 | 0.009 |
| Superclass chain of 1,024 | 1,024 | 1,025 | 525,824 | 0.058 |
| Interface chain of 256 | 257 | 514 | 66,306 | 0.007 |
| Interface chain of 1,024 | 1,025 | 2,050 | 1,051,650 | 0.149 |
| Every interface extends all earlier ones, n = 16 | 17 | 65,538 | 196,608 | 0.005 |

- **The work follows the paths, times the signatures.** At one default method, the ladder's work grows as P (about 57 ns per path). With m methods in the ladder's root it grows as P × m: about 66 ns per path and abstract method, 29 ns per path and default method. That fits one walk of the unfolded supertype tree per method signature, which is what HotSpot's default-method processing is documented to do (a walk per empty vtable slot, with no seen set). The HotSpot source was not read here: the fit is the measurement, and the builder-trusted step measures again. With no default method the cost is far lower (2 ms at n = 16), and still grows with P: round 1 measured 7.0 CPU s at 28 levels, where P is about 2^29.
- **So a bound on W bounds the walks, and the signatures stay a factor that the bytes set.** At W = 65,536, the worst shape measured costs about 22 ns × W × m: 1.5 s at m = 1,000. At the format's largest class (65,535 methods) that would be about 95 s for one link (extrapolated, not run), and the program's JVM spends the same when it loads the subject. Polynomial in the bytes, never exponential.
- **Chains** cost little at any W the bound allows (9 ms at W = 66,065).
- **Every interface extends all earlier ones** (round 1's unmeasured O(n⁴) shape) has P = 2^(n−1) + 2: at W = 196,608 it costs 5 ms, and the bound stops it at n = 15.

## 5. The native depth at the bound (`depth.txt`; note N2)

HotSpot links a class's unlinked supertypes by native recursion, and in a fresh loader every supertype from the class path is unlinked. A chain of c classes of the class path has W ≥ c(c + 3)/2, so W ≤ 65,536 allows a superclass chain of 360 and an interface chain of 254 at most.

| Chain | W | 96 KiB | 128 KiB | 192 KiB | 256 KiB |
|---|---:|---|---|---|---|
| 360 superclasses | 65,340 | dies (139) | dies (139) | links | links |
| 254 interfaces | 65,280 | links | links | — | links |

The same in mixed mode and under `-Xint`. So the deepest link the bound allows needs between 128 and 192 KiB, and a thread of 8 MiB holds it more than 40 times. Round 1 measured 1,023 superclasses dying on 256 KiB and linking on 384 KiB: about 0.35 KiB per level, the same rate.

## 6. F2's family on `main`: what recurses over class files

A survey of `frontend/lift` (every method whose body calls itself, read by hand where the call was an overload):
- `World.lookup` (JVMS 5.4.3.2's field search, from `World.resolveField`) is **the one recursion over class files**. It recurses once per superclass and once per superinterface, with a seen set. `Linking.fieldLinked` (L32's field rows, through `Refusal.instructionClasses`) and `Translator.declaringClass` call it.
- Every other walk of the class path's graphs is a loop with a seen set: `World.throwable`, `World.assignable`, `World.modeledException`, `World.index`, `Dispatch`'s `chain`, `resolution`, `selection` and `maximal`, and the lifter's closure (`Lifter`'s work list).
- The other recursions are bounded by a method's own bytes or by fixed constants: `TypeAnalysis.arrayAssignable` (255 dimensions), `CallRanges.inRange` and `ClassSet`'s walks (the IR's depth, 64).
- Outside the lifter, `ObjectTypes.exception` (the emitter) recurses along a modeled exception class's chain of records, and the checker and the emitter run their walks on threads of their own that turn a `StackOverflowError` into `EmitException` or `OwnException`: a failure with no verdict, and not a link. Not this task's.

## 7. Names the image has (note N4; `img-names.txt`)

| Class files | Files | Whose name the pinned image also has |
|---|---:|---:|
| The record | 2,799 | 0 |
| The tool's 38 jars | 33,364 | 0 |
| The 392 jars of the Gradle cache | 217,889 | 576 (copies of `javax.xml` in `gradle-api-8.10.jar`, `xml-apis-1.4.01.jar`, and others) |

The program's application loader asks its parents first, so the image's class is the one the program runs under such a name.

## 8. Version 50 beyond the record (G6)

| Class files | Classes | At major 50 | Whose link verifies a class at 50 (itself, or a supertype from the class path) |
|---|---:|---:|---:|
| The record | 2,799 | 0 | 0 |
| The tool's 38 jars | 33,329 | 1,921 | 1,921 |
| The Gradle cache | 117,086 | 8,519 | 12,133 |

## 9. Link's form and its answer for "no" (round 2, F5; `F5form.java`, `f5form.txt`)

Architect, 2026-10-10, after step 0's round 2 (`e8343a64`). The pinned JDK ships no `src.zip`, so the form's answer is measured, not quoted. `F5form.java` loads each target with `Class.forName(T, false, loader)` in a fresh loader whose parent is the platform loader, and links it by one of two forms: MethodHandles' `privateLookupIn(c, lookup()).findVirtual(c, "getClass", …)`, as `JvmVerifier.linkClass` on `main`, or `Class.getDeclaredMethods()`. It prints the kind at the top of the thread, its cause one level down, and every name the loader was asked for. The targets are compiled by javac; `BadV`'s one `ireturn` is patched to `areturn`; `Gone`, `Sub` and `Other` are deleted after compiling.

```
javac -d build/f5form/cls F5src.java      # Gone, NoSuper extends Gone, Base, Sub extends Base, Asg { Base g(Sub s) { return s; } },
                                          # Other, Desc { void m(Other o) {} }, BadV { int m() { return 1; } }, Good
rm build/f5form/cls/{Gone,Sub,Other}.class; (patch BadV: the bytes 04 AC, one site, to 04 B0)
javac -d build/f5form docs/notes/m5-t1-f1-redesign/F5form.java
java -XX:ActiveProcessorCount=1 -cp build/f5form F5form build/f5form/cls > f5form.txt
```

| Target | `findVirtual(c, "getClass")`: top, cause | names asked | `getDeclaredMethods()`: top, cause | names asked |
|---|---|---|---|---|
| `Good` (verifies) | links | `Good` | links | `Good` |
| `BadV` (a method that does not verify) | `IllegalAccessException`, over `VerifyError` | `BadV` | `VerifyError`, bare | `BadV` |
| `NoSuper` (extends `Gone`, missing) | `NoClassDefFoundError`, over `ClassNotFoundException` (the load: bare) | `NoSuper`, `Gone` | the same | the same |
| `Asg` (`g(Sub)` returns a `Base`; the verifier must load `Sub`, missing) | `IllegalAccessException`, over `NoClassDefFoundError` | `Asg`, `Base`, `Sub` | `NoClassDefFoundError`, bare | `Asg`, `Base`, `Sub` |
| `Desc` (`m(Other)`, `Other` missing: named by the descriptor only) | links | `Desc` | `NoClassDefFoundError` | `Desc`, `Other` |

- **F5 holds, and G5 is stated by the form.** The load's "no" comes bare (`NoSuper`). The link's "no" is MethodHandles' `IllegalAccessException` with the JVM's `LinkageError` as its cause, one level down (`BadV`, `Asg`): the reviewer's reading of `MemberName.Factory.resolveOrFail` and `makeAccessException`, confirmed in the pinned JVM. G5 now names these two answers once and reads the cause one level; it does not search the chain.
- **The form stays `findVirtual`.** `getDeclaredMethods()` throws the `LinkageError` bare, but it resolves every method's descriptor: on `Desc` it loads `Other`, a class that only the descriptor names, and fails on it. G1 says Link(C) uses no such class (JVMS §5.4.3.3's loading constraint), and `findVirtual` links `Desc` without asking for `Other`.
- A first run of the probe with `MethodHandles.lookup()` in place of `privateLookupIn` ended every target, `Good` included, with an `IllegalAccessException` and no cause: the lookup's own access check of a package-private class in another runtime package, before any link. That is the tool's under G5 (a `ReflectiveOperationException` whose cause is not a `LinkageError`), which is the right reading of a form that cannot see its target.
