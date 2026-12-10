# M6-P1-f1: the CodeCache-full failure of the cold `achates diff` step (triage)

Failure: `second-t0-2.log` (`docs/notes/m6-p1-f1-data/`): `achates diff --method all --affected --profile smoke`,
22.4 s into the JVM, "CodeCache is full. Compiler has been disabled", final `size=49152Kb used=49151Kb
nmethods=19017 adapters=938 full_count=1`, then kotlinc `VirtualMachineError: Out of space in CodeCache for adapters`
on generated G0015.kt and G0023.kt. The unchanged retry passed (memoized). Untimed; no judgment on time.

## Which JVM runs that kotlinc
The `achates` tool JVM itself (`bin/achates` -> `achates.cli.Main`), in process: `Compilers.compileKotlin` calls
`new K2JVMCompiler().exec(...)` (`frontend/fixture/.../Compilers.java:242`), serialized, from the `diff` command's
generated-program units. It is not a Gradle test JVM, so the new branch tests (JdkImageTest etc.) share nothing with
it. Its flags come from the gate's `short_jvm` (`JAVA_OPTS=-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData`),
so the code cache is 48 MiB (C1 only: the 240 MiB default is cut to 48 MiB). Same flags on main and on the branch
(`scripts/gate.sh:2446`; the branch changes neither it nor `bin/achates`' flags, only the staleness `find`).

## Measurement
The tool cannot be given `-XX:+PrintCodeCache` / `-Xlog:codecache` through `JAVA_OPTS`: the lifter's JVM-verifier guard
(`JvmVerifier.java:392`, `ConstantExtraction.permitted`, on main too) refuses any extra JVM input argument, with
`ir-extract-failed ... refuses this JVM input argument` on every generated unit (seen on the branch, first two attempts;
the run then ends with 13.7 MiB used). So the cache was read from outside with `jcmd <pid> Compiler.codecache` every
2-3 s (`max_used` is cumulative). Scratch caches `--cache build/cc/store-*`; `build/gen` moved aside for the branch rerun
so generated programs were compiled again; main was `git archive main` in `build/main-scratch` (fresh `build/`, copied
`lean/.lake`). Same step each time, cold: `achates diff --method all --profile smoke` (fixtures + 50 generated, no `--affected`,
which on a clean tree would do nothing). Logs: `build/cc/*.samples` (not committed, scratch).

| tree | run | diff JVM peak `max_used` of 49,152 KiB | full_count | result |
|---|---|---:|---:|---|
| branch | cold store, old `build/gen` | 44,272 KiB (90 %) | 0 | 14,157 pass, 0 mismatches |
| branch | cold store, `build/gen` removed | 44,315 KiB (90 %) | 0 | same |
| main (`4927fbcd`) | cold store, fresh build | **47,988 KiB (97.6 %)** | 0 | same |
| main, fixtures-build JVM (separate) | cold | 44,488 KiB | 0 | |
| branch, original T0 #2 (partly memoized) | 49,151 KiB (full) | 1 | FAILED, kotlinc VirtualMachineError |

## Classification (PLAN 9.6)
**Environmental / resource-limit flake of the tool JVM's fixed 48 MiB C1 code cache, not a defect of the branch's change.**
- Main does not fail in my one cold run, but it comes within 1.1 MiB of the limit (97.6 %); the branch peaked lower (90 %) in
  both of its cold runs. So the branch's change does not add to the cache: no new code runs in this JVM beyond one
  `JdkImage.checked()` call, and no flag changed.
- The headroom on both trees is small (1-5 MiB) while kotlinc's compile of ~50 generated programs, in a JVM that also
  holds javac, ECJ, the extractor and the diff engine, uses C1 code up to the whole cache. Whether the cache fills depends
  on timing (what had been compiled when, what the sweeper had freed, the order of generated units and which were already
  memoized: T0 #2 followed a wall-limit kill and had 1,497 compiler results reused, a different mix).
  The failing run hit full_count=1 with 19,017 nmethods while the sampled healthy runs hold 5-13 k.
- Main therefore has the same latent failure; one passing run on each tree does not prove either is safe.

## Owner
Not the M6-P1-f1 builder. A follow-up on main (Triage/operator -> builder of the tool launcher and build files):
class `achates.fixture.Compilers` (`compileKotlin`, in-process `K2JVMCompiler` in the shared tool JVM) and the
`short_jvm`/`JAVA_OPTS` flags in `scripts/gate.sh:2446`. Options for whoever owns them (not done here): give the `diff`
tool JVM a larger `-XX:ReservedCodeCacheSize` (note the lifter's guard permits only fixed arguments, so this must go where the
guard allows, or the guard must be adjusted by its owner), or run kotlinc in a tool JVM of its own. Same family as
`docs/notes/m5-t8-codecache.md` / decision M4-S3 item 12.
Until then a T0/gate that fails exactly this way is a retry-class failure with the cache numbers recorded, not a branch
regression; the M6-P1-f1 builder can continue.
