# M5-T8-f1 builder: worker records and a verdict outside Gradle

Implementation follows `plan/M5-tasks.md`, M5-T8-f1 R1–R7 and step-0 round 3 at `8ee5a93d`.
The new `frontend/deepverdict` artifact is built from Java sources. Only `deepTest` adds it to its runtime class path;
ordinary `test` and `gateTest` keep their class paths. `deepSelection` reads the deep task's actual class directories,
classpath and JUnit engine/tag filters, then uses the pinned launcher in a separate JVM. Every discovery issue is red.
The selector records roots separately from leaves and counts the class files read. Empty engine roots are never entries.

The service-loaded recorder reads no display name, skip reason or throwable. It copies starts, registrations and ends,
under a lock with one flushed write per line. A failed write permanently disables that instance's output. Its caller
check uses the pinned Gradle 8.10 worker package, as inspected in the architect's and reviewer's bytecode notes.
JVM identity is pid plus the process start instant: the judge rejects a second file with that identity (R3-N1),
including a listener in a namespace the caller walk skips. A normal nested launcher leaves no worker file.

The judge uses whole unique-id segments, per module and per record file. It implements R4(a)–(h), including complete
entry and ancestor ends and a test below every container beneath an entry. It reports the first failed rule and counts.
The step deletes both outputs and executes Gradle while holding one checkout lock (R3-N7). A temporary module list
written before execution drives deletion, task names and judging (R3-N4). An empty affected module list skips execution;
a nonempty list with no selected entry still fails (h), as required by R3-N5.

Jupiter is the sole engine on the production deep classpath. Its identifiers are tests or containers (R3-N2).
The selector fails `DEEP_UNSUPPORTED_KIND` for an identifier that is both, and the recorder preserves that third kind
so the judge rejects it too. Adding an engine with that kind requires a design for it, never an implicit test count.
These records show that the platform reported a test passing, not what its body verified: empty bodies and
`InvocationInterceptor.invocation.skip()` can report successful tests, as the reviewer measured in R3-N3.
The test JVM is not an adversarial security boundary; writing forged files is outside this design.

T0 and gate Gradle test verdicts retain the same gap. Extending the judge there would add a discovery JVM per module,
the recorder artifact to those task classpaths, and strict skip handling, changing their keys and policy. The deep-only
measurements in `docs/runs/M5.md` provide the bounded cost for this task; no budget, input count, tag or JVM flag was changed.

The one-module ownership command (selection, recording, judging, Gradle and three tests together) consumed 17.300 raw
container CPU seconds and 194.604 wall seconds. This is a conservative upper bound on its added overhead, not an isolated
selector measurement. Structure consumed 1676.435 raw CPU seconds with 23 selected entries and 61 passing tests, under
severe host contention. The pure judge passed 23 checks in both the full self-test and gate; the gate's table-at-limit bug
lost its isolated timing. Extending this to the 21 included modules' normal tests would add up to 21 discovery JVMs and
one judge invocation, plus their event writes. No trustworthy normal-tier total or isolated per-discovery estimate was
measured here; the deep totals must not be multiplied into a new budget. That extension needs its own bounded measurement.

Acceptance and recovered gate output: `docs/runs/M5.md`, M5-T8-f1 builder completion. Implementation, proof and real deep
acceptances pass; completion is pending the existing concurrency check of the full self-test on a quieter host.
