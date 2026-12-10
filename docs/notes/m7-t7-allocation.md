# M7-T7 — the corpus harness's two input options: which allocation facility, and why

Builder, 2026-10-24, lane S2. Decision "M7-T4", item 5 (a) and (b); `docs/scan.md` section 8, "Inputs of a library method".

## What the decision left to the builder

(b) says a class with no `gen(int)` hook and no no-argument constructor is allocated, under `eval-corpus` only, "by a facility of the JDK's `jdk.unsupported` module (`sun.misc.Unsafe.allocateInstance` or `sun.reflect.ReflectionFactory`'s serialization constructor; the builder names the one it takes and why)". Both were inspected on the install's JDK (Temurin 21.0.12).

## The facility taken

`sun.reflect.ReflectionFactory.getReflectionFactory().newConstructorForSerialization(declared, Object.class.getDeclaredConstructor())`, then `Constructor.newInstance()`. The constructor it returns allocates an instance of `declared` and runs only the constructor of the class named second, here `java.lang.Object`'s, which has no effect. The library's constructors never run. The class is initialised (the allocation is a `new`), as `Class.forName(name, true, loader)` in `ObjectInputs.javaClass` has already done before the allocation is reached, so a static initialiser that fails ends the build there, as it does today (`GeometryKt$splitRings$1` stays a failure line; `WithoutConstructorsTest`, `aStaticInitialiserThatFailsStaysAFailureUnderTheOption`).

Why this one and not `sun.misc.Unsafe.allocateInstance`:

1. **No reflection into a private field.** `Unsafe` has to be read from its private static `theUnsafe` by `Field.setAccessible(true)`, which works only because `jdk.unsupported` opens `sun.misc`; `ReflectionFactory.getReflectionFactory()` is a public static method of an exported package, needs no `--add-opens` and no `setAccessible` on a JDK member.
2. **The declared reflective call sites.** `mutation/References.java` lists `sun/misc/Unsafe.allocateInstance` as a reflective call, and `mutation/reflective-sites.tsv` is the declared list of the tool's reflective call sites (`MutateCommandTest.selfTestUsesTheSameRunnerAsTheGate` stops on a site not in it; "a new entry needs a decision", `docs/notes/m6-g16.md`). `ReflectionFactory.newConstructorForSerialization` is not in that list, and the `Constructor.newInstance` and `Class.getDeclaredConstructor` calls it needs stay in the two methods the file already declares for them (`ObjectInputs.object`, `ObjectValues.to`), so the file is unchanged and the self-test passes. The reflective power is the same as what those two methods already have (they build a class by its constructor and set its fields).
3. **Same module in every run.** The worker JVM is the tool's own JDK (`Worker`, `EvidenceJvm.command(java.home ...)`), and the tool image is linked with `jdk.unsupported` (`ToolImageRoutesTest`, `ImageRoutesTest`: `--add-modules java.se,jdk.unsupported,...`), so the class is there in a source run and in the image.

What both share: the object is not made by any code of the library, so a library constructor that throws, loops or reads global state is not run for an effect the generator overwrites (`docs/fixture-format.md` 9.1, rule 2: every field the class declares is set; `docs/ir-spec.md` 2.6 lists them all). Fields the generator does not set (a superclass's, which a plain class has none of, or a static) keep their zero value.

## Where the option lives

- `RunShape.withoutConstructors()` and `RunShape.allocatingWithoutConstructors()` (`frontend/jvmrun`): a further optional wire block (`4`; `3` stays unassigned, `NodeValuesTest` pins it as refused), written only when the option is set, so the wire bytes of every shape without it are the ones they were (`FlagShapeTest.unflaggedWireKeepsItsPinnedBytes` passes unchanged). The wire is a part of `JvmRunner`'s result key and of `Diff`'s key (`shape`), so a result computed with the option is another memo entry; and it reaches the worker JVM with the shape (`WorkerMain`, `RunShape.read`).
- `ObjectInputs` (build of an input) and `ObjectValues.to` (materialising a datum in a worker that has no seed for it, e.g. after a timeout restart) take the option from the shape and use the facility only when `getDeclaredConstructor()` finds nothing (and, in `to`, no `gen` hook either).
- `CorpusUnits.allocating` sets the option on every shape of a corpus unit. `DiffUnits.shapes` is untouched: a fixture's shape never has it, and a fixture class without a no-argument constructor stays a fixture error (`Resolver.checkObjectInputs`).

## (a) in one line

`CorpusLibs` reads `[[library.bounds]]`; `CorpusBounds` resolves each against the class files of the library's own jar with `Resolver.checkBound` (the build check of 9.2, factored out of `Resolver.checkBounds` with its messages unchanged) and `DiffUnits.addRanges` (the function a fixture's header bound goes through); `CorpusUnits` hands the ranges and the length options to the `Unit` and the shapes. `HeaderParser.parseBounds` is the one public wrapper of the existing bound grammar.

## Tests

`WithoutConstructorsTest` (jvmrun, six cases: no option, the option, the existing constructor still runs, an inner object, a failing initialiser, the wire, and a worker end to end including a second worker with no seed), `CorpusLibsTest`, `CorpusBoundsTest`, `EvalCorpusCommandTest` (the cli, fast), and `EvalCorpusDifferentialTest.aBoundedArrayCountAndAnObjectWithoutAConstructorPassTheDifferential` (gate): it fails with `failure=2` when the option is switched off and with `mismatch=1` (`new int[n]`) when the ranges are dropped, and passes with both.
