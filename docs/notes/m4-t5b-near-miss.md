# M4-T5b: near-miss generation and checker APIs

2026-10-08, builder. Implements PLAN 9.3 item 2 and 10.3, plan/M4.md task 5,
plan/M4-tasks.md M4-T5b, and docs/ownership.md sections 3, 6 and 7.

The ownership rule table supplies the intended codes; these are fixed recipe
expectations, never derived from checker output. Eleven recipes extend valid
m4 programs. For each recipe the valid and mutated source differ by one
ownership change. The leaf case adds one dormant subclass; it must change the
probe's parameter classification even though no entry calls the subclass.
Synchronized methods give MONITOR alone; synchronized blocks have an exception
handler too. Static scalar writes give MUTABLE_STATIC alone; a static-array
write needs a getstatic and also gives UNSUPPORTED_INSN. Those compound refusals
do not belong to an exact-singleton-code suite.

API inspection:

- `SourceSet.compile` compiles each source independently under the fixture's
  compiler flags and caches by compiler inputs. It publishes only class files;
  combining Kotlin sources directly would conflict on their top-level names.
- `Compilers.classPath` supplies the appropriate platform paths, Kotlin's
  standard library included. The two source trees compile into separate fresh
  directories; no mutated subclass can contaminate a valid control.
- `DiffUnits.generatedIds` selects static owner methods and the m4 object's
  constructor and instance methods, omitting incidental outer constructors and
  class initializers. The probes and the ALIAS_ARGS helper are static owner
  methods and therefore included. `Lifting.document(..., true)` resolves their
  closure and reads the whole analysed class set, including dormant subclasses.
- `OwnChecker.check` returns typed `Manifest.Accepted`/`Rejected` entries. The
  runner requires all target ids to appear, controls to accept, and each
  mutated target's reason-code set to equal its intended singleton. Unchanged
  selected/closure methods must accept. Neither extraction nor checking needs
  Lean.
- `ExtractionMemo.classPathHash` hashes every file of each classpath directory
  and each dependency jar. `ExtractionMemo.identity` includes IR, lift,
  structure, own, emitter, ASM/JSON dependencies, CLI extraction code and JDK
  identity. Together with the comparison class's nested-class hash, compiler,
  mode, entries and expectations these cover each saved check result. Only
  passing comparisons are saved. GenRun's existing generator-code hash includes
  the new recipes; its key now explicitly distinguishes the near-miss flag.

The base method metadata and feature histograms intentionally retain the m4
base's meaning. `near_misses` records the separate target ids and verdicts; both
trees appear in the manifest file list and are replaced by normal GenRun reuse.
The eleven-program quick set covers the recipe rotation under all compilers.
Deep uses fifty programs and a new UTC epoch-seconds seed. Bounds, profiles,
the existing differential seed set and its input counts stay as planned.

Focused verification: generator and CLI near-miss tests pass (28 s Gradle wall;
the all-compiler control/mutant, cache-reuse and source-change test takes 24.003 s).
The initial CLI probe gives 33 exact-code rejections and 1,143 accepted
control/support checks with zero failures. Final acceptance and gate output and
timings are recorded in docs/runs/M4.md.

Final exact quick command on implementation `7d00dcea`: 33 intended rejections,
1,143 accepted control/support checks, zero failures, 4.713 s wall and 8.133 s
process CPU. It runs once alone after the gate reaches its budget before
starting this step. The single gate is budget-only, 604.5/600 s; every completed
check passes, no review set is over its CPU cap, and it is not rerun. The final
full task acceptance passes 312 tests in 119.287 s. Implementation T0 and normal
hook pass in 25.7 and 23.8 s, with every existing golden equal and all 2,571
generated smoke methods passing. Complete table and cancelled/unreported checks
are in docs/runs/M4.md; the operator's merge gate must be green.

Final completion T0 passes in 8.9/60 s; check-roles and diff whitespace checks
pass. M4-T5b's Done line records the cost, acceptance and budget-only gate.
