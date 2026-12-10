# Reviewer set: M12-T2b, the launch frame check

Review of `frontend/lift`'s `JvmVerifier` launch frame check (`docs/reviews/M12-T2b.md`): after the input-argument loop and before
the link-name measurement, the self-check reads **R1** (every boot-layer module's packages exported and opened to the lifter's
unnamed module exactly as its descriptor declares) and **R2** (the process maps no `libinstrument.so`), and refuses a mismatch with
a decided problem, a thrown read with an internal one. The design is `docs/notes/m12-t2.md`, judged against its round-6 threat model
(section 1): the launch is `bin/achates`'s on the pinned, unmodified JDK, started with a class path and a main class; a modified
environment, locale, launcher, `java` executable or JDK, and an agent that changed the tool's classes or state or loaded native
code, are outside the claim.

## The property, as this set tests it through `bin/achates`

`run.sh` compiles the one declared fixture with the pinned `javac` and runs `extract` on it under seven launches. Since M12-T2d
`bin/achates` builds `extract`'s environment from nothing (`LANG`, `TZ`, `JAVA_HOME` and no other), so a plant in `JAVA_OPTS` has two
legs: **the launcher** (`bin/achates extract`: the plant must not arrive) and **the JVM** (the install's start script,
`frontend/cli/build/install/achates/bin/achates extract`, which reads `JAVA_OPTS` as `bin/achates`'s launch did before M12-T2d and
as its other commands' launch still does: the plant arrives and must be refused, the comparison this set made through `bin/achates`
before M12-T2d, unchanged).

| Check | Launch | Expected |
|---|---|---|
| A1 | the tool's own class-path launch (`bin/achates extract`) | exit 0, a document; R1/R2 hold, no launch-frame problem (the readings do not refuse the tool's own launch) |
| A2, the launcher | `JAVA_OPTS=--add-exports=java.base/sun.security.util=ALL-UNNAMED bin/achates extract` | exit 0, nothing on stderr, stdout and the document byte for byte A1's, no refusal (the plant does not reach the tool's JVM) |
| A2, the JVM | the same `JAVA_OPTS`, the start script | refused as an input argument, no document (the export route a main jar's `Add-Exports` would smuggle is an input argument the loop refuses before R1) |
| A3, the launcher and the JVM | `JAVA_OPTS=--add-opens=java.base/java.lang=ALL-UNNAMED` | as A2's two rows, for `Add-Opens` |
| A4, the launcher | `JAVA_OPTS=-jar <main jar> bin/achates extract` | as A2's launcher row (no main-jar launch) |
| A4, the JVM | the same `JAVA_OPTS`, the start script | refused by the CLI (picocli, exit 2), no document (a main-jar launch — the one route to a manifest reaching R1/R2, and to O6's native-code agent — enters neither through the real launcher nor through its start script) |

Against `main`'s `bin/achates` of before M12-T2d (which hands `JAVA_OPTS` to the JVM) the three launcher rows fail, each by name.

R1 and R2 **firing** on a main jar (the O8 gap this task closes) is shown by hand, outside the gate, by
`tests/fixtures/review/M6-T2d-f1/tools/byhand/o8.sh` (its second line is now R1's refusal) and by `frontend/lift`'s own process
tests. A main jar cannot be launched through `bin/achates` (A4), so this gate set does not raw-launch one.

## Files

| File | What it is |
|---|---|
| `run.sh` | the seven checks above; exit 0 when all pass. The gate runs it (`scripts/gate.sh`, `review_runs`). |
| `tools/mainjar.py` | a manifest-only main jar (`Main-Class: achates.cli.Main`, `Class-Path` the install's jars) for A4; run with `python3 -I`. |
| `reads` | `cli` and the one declared fixture. |

No judged `.java` fixture, so no `// achates-fixture` marker: the set is a `run.sh` driving the CLI.
