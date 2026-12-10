# M5-T4 generator and activation boundary

2026-10-09, builder, branch M5-T4, base `d6656346`.

## Compiled recipes

The design is `plan/M5-tasks.md`, M5-T4, D2/D3 and E2/E3; the final rules are `docs/ir-spec.md` 2.7, L38 and L39. `M5Programs` extends the bounded m4 source before its object recipe is appended. Each source retains one owner class and one object class, so compilation, chunks and memory lifetimes stay as before. No new class-path layout or output file kind is needed.

`SourceSet.compile` (`frontend/fixture`) compiles each source separately, as required by the duplicate top-level Kotlin function names. Its flags are the pinned fixture compiler flags, including Kotlin's disabled parameter assertions. The generator tests use that API with no compile memo so their bytecode checks actually run; Gradle keys the test result on its dependencies, including the fixture/compiler jars. Product `gen` retains `GenRun.codeHash`, covering all generator classes and `Rng`, together with the complete options. No key exception was added.

`M5CompiledTest` compiles ten successive complete m5 sources under javac, ECJ and kotlinc. Ten cover every scheduled rotation distance for both scalar widths and all six array leaves. It checks exact method descriptors and every JDK call-site count against the declared histogram, call-free initializers and the conservative `MethodSize.Parts(160, 6, 12)` envelope. The JVM checks use fresh arrays for written parameters; the static constants remain read-only. Both overlap directions have cells that visibly differ. Table readers return scalar sums only.

The tables allocate nine elements per owner: TABLE's three, GRID's three references, and row lengths one, zero and two. Their rows and fields share no array identities. Narrow constants are converted before storage; fill parameters have their primitive types. The six range-fill rows excluded by E3 are never generated.

The first generator acceptance run found two older unknown-feature tests that still used m5 as their invalid token. They now use m6, retaining the unknown-option rejection check. No fixture or verdict changed.

## Pipeline boundary and continuation

This checkout contains neither activation: M5-T1d and M5-T2c have no Done entry and their fixtures still wait in STATUS. A javac probe of acceptance program G0000 confirms the actual boundary:

```
bin/achates extract --classpath /tmp/m5gen/probe-classes --compiler javac \
  --entry 'gen.G0000#tableSum()J' --entry 'gen.G0000#jdkMath(JJ)J' \
  --out /tmp/m5-t4-pipeline-probe.json
```

It writes two refused methods. `tableSum` has `UNSUPPORTED_INSN:getstatic` at offsets 5 and 13; `jdkMath` has `UNKNOWN_EXTERNAL` for Math.abs(J)J, min(JJ)J and max(JJ)J (abs has two sites). The constants and JDK-call pipeline belong to the trusted builders; this branch does not change them.

The seed switch is deliberately still pending. After both activations are merged into this branch by the authorized operator/session:

1. Apply the repository's post-merge STATUS cleanup and foreground Gradle warming rules.
2. Set `DiffUnits.SEED_SET_FEATURES` to `Generator.FEATURES_M5`, retain inclusion of the Obj methods in `generatedIds` for m5, and update `SeedSetTest` to pin m5.
3. Extend `GeneratedObjectsTest` to lift/check m5 under all three compilers, including every new entry. Resolve any recipe refusal in the generator; a required pipeline fix goes to its trusted owner. Do not filter refused methods.
4. Update the matching quick differential row of `docs/testing.md` section 7 and the seed-selection words of `docs/generator.md` to m5. Preserve 50 programs, seed, chunking, compiler set and budgets.
5. Run the named acceptance commands, then one gate on that final seed selection. Record its full table in `docs/runs/M5.md`, move M5-T4 to Done only when the m5 differential passes, and commit after passing T0.

The current gate can validate the generator addition and the existing m4 differential; it cannot serve as the final m5 differential acceptance. Runs and timings are in `docs/runs/M5.md`, M5-T4.
