# Review set C1-codecache-f1

Reviewer step 2 of C1-codecache-f1 (`plan/C1-tasks.md`; decision "C1-codecache"); the verdict is
`docs/reviews/C1-codecache-f1.md`.

**The property** (step 1, items 1 to 4): kotlinc runs in the compile server's JVM and in no tool JVM. Each reply is kotlinc's
exit code and messages as `K2JVMCompiler.exec` printed them, and the class files are the ones kotlinc writes in process. The
server's environment and flags are its own constants; the tool JVM's guard-form class-load argument is the one thing it takes.
A server failure is the tool's (exit 2), never a compile problem, and nothing of it is kept. The server ends with its tool JVM.

`run.sh [<repo root>]` runs six checks, all on `--no-cache` or a scratch store (never `$ACHATES_CACHE`). It needs the CLI's install,
`java`, `javac` and `python3`. No file here carries the fixture marker; the Kotlin sources of checks 1 and 2 are written at run time
into the scratch directory, so their invalid UTF-8 and non-ASCII names never enter another set's scan.

| Check | What breaks it |
|---|---|
| 1. For nine sources, the server's reply (exit code, message text) and output tree against `K2JVMCompiler.exec` in process, with `Compilers.compileKotlin`'s arguments. The sources: a 240 KB error reply (1,500 errors), a 70 KB single message line, non-ASCII class, facade and file names, supplementary characters in constants and messages, lambdas, nested, local and anonymous classes, sealed/data/value classes, `suspend`, `sequence`, `by lazy`, reified inline, an empty file, a BOM with CRLF, invalid UTF-8 in a literal. | A changed byte of a class file, a lost or reordered message, a truncated or mis-framed reply, the server's locale or environment reaching kotlinc's output. |
| 2. `Compilers.compile` (lock, server field, reply reading; on check 1's warm server, planted the way the module's tests plant one) on the three error sources gives the problems the in-process text gives under the same reading. | A reply read differently from kotlinc's text. |
| 3. A cold `fixtures build --no-cache` of six Kotlin fixtures with the guard-form class-load log: `K2JVMCompiler` is loaded in exactly one JVM, the server's; the CLI's JVM loads nothing of kotlinc's jar but `KotlinCompilerVersion`, and no `org.jetbrains.kotlin.cli` class. | kotlinc, or any part of its CLI, loaded in the tool JVM again. |
| 4. With `JAVA_TOOL_OPTIONS`, `JDK_JAVA_OPTIONS`, `_JAVA_OPTIONS`, `ACHATES_OPTS` and a canary set, the live server's `/proc` environment is exactly `EvidenceJvm`'s map, `LANG=C.UTF-8` and `TZ=UTC` (`docs/fixture-format.md` 6.3; before M6-P1-f1's O1 the server built its own map with `LC_ALL` too, which no design text names: with the environment cleared no `LC_*` variable can reach the child, and the JVM's defaults under the two maps are the same). Its command line is `java.home`'s java, the five flags of item 2 (sizes free), the CLI's own `-Xlog` argument, `-cp` (the fixture jar, then Kotlin's jars only: `plan/C1-tasks.md`, C1-codecache-f1 step 1 item 2) and the server class. | An injected variable or option that reaches the server; a java found elsewhere; a class path that takes the tool's other jars (the `verify` jar among them: the product child loads no class of it; M6-P1-f1's merge-window round, F1). |
| 5. The CLI killed with SIGKILL mid-build: the server ends (gone or a zombie). | A server left running after its tool. The 60 s bound only detects a hang; it is not a timing check (measured: 9 to 50 ms). |
| 6. The server killed with SIGKILL at its start, on a scratch store: the CLI exits 2 with the server's failure and prints no compile problem. A second build on that store exits 0, and its class files equal check 3's cold build byte for byte. | A server failure read as a compile problem, a wrong exit code, a compile kept from a failed server. |

| File | What it is |
|---|---|
| `run.sh` | the driver; `reads` its declaration (`cli`, `status milestone`, the six fixtures) |
| `tools/SameReply.java` | checks 1 and 2 (package `achates.fixture`, against the install's jars; uses the package-private `KotlinServer` and `Compilers.onBigStack`) |
| `tools/cli.py` | checks 3 to 6 |

`run.sh --deep` (`make deep`) runs the plants instead and requires each to fail: `REVIEW_PLANT=flags` (one more kotlinc flag in
process only: check 1 fails on `Shapes.kt`'s tree), `=text` (one changed message in process: checks 1 and 2 fail), `=tree` (one
changed byte in check 6's second build: check 6 fails, and only it), `=env` and `=cp` (one more variable, one more jar, in what
check 4 observes: its environment line, its class-path line, fails, and only it). Run once by hand, not in the set (it needs `main`'s
in-process install): `cli.py` against `main`'s install fails checks 3 (both), 4 and 6.

Cost, alone at load 2 to 4 on four cores: about 30 CPU s (SameReply 15, cli.py 13.5, javac 1.5); `--deep` about 45.
