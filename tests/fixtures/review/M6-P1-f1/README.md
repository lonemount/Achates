# M6-P1-f1 — reviewer step (the evidence JVMs' environment, by construction)

Verdict: `docs/reviews/M6-P1-f1.md`. Diff `main...M6-P1-f1`. Task text:
`git show M6-P1:plan/M6-tasks.md`, section `M6-P1-f1` and its round-8 to
round-14 amendments; decisions `M6-P1, round 7` to `round 14`; promise v4
`assumptions.md` section 5, *The controlled launch*, and `soundness.md`
section 1, *The JVM that `achates extract` runs on*.

## The property

The runner starts every evidence JVM and the tool's own JVM from the pinned
JDK image, named by an absolute path, with an environment built from two
constants (`LANG=C.UTF-8`, `TZ=UTC`). The image is checked by its bytes
against `versions.toml` `[java].image`, and as one that no one but root can
change through the paths the rule judges (the rule by kind + the store rule
S1–S5). No caller variable, option file, `PATH`, `JAVA_HOME` or `-Djava.home`
reaches a started JVM or redirects which image runs. Every memo key that names
a JDK names the checked hash. Part 6 keeps one record of the check per store,
read only after the rule passes, and never under `--no-cache`.

## run.sh

`tests/fixtures/review/M6-P1-f1/run.sh [<repo root>]` (default `.`), exit 0
when every check passes. Every `achates` run uses a scratch `ACHATES_CACHE`
under a temp dir, never the shared store; JVMs run one at a time, one
processor each (≈20 CPU s). It uses the installed CLI (`bin/achates jvm-run`),
`java`/`javac`/`jlink`, and the installed `lib/*` for `achates.verify.*`.

| Check | What it pins | Red if the rule were removed |
|---|---|---|
| A | the committed pin reproduces from `JdkImage` over `/opt/java/openjdk` | the pin and the image disagree |
| B | a planted `jlink` image selected by `JAVA_HOME` is refused (`JDK_IMAGE_*`, exit 2) | the image runs; `ArrayIndexOutOfBoundsException` |
| C | `-Djava.home=<planted>` in each of `JAVA_TOOL_OPTIONS`, `JDK_JAVA_OPTIONS`, `_JAVA_OPTIONS`, `JAVA_OPTS`, `ACHATES_OPTS` is refused | the option redirects the image; AIOOBE |
| D | the three option variables set to `-XX:MaxJavaStackTraceDepth=4` do not reach the worker (`NullPointerException`, not `ArrayIndexOutOfBoundsException`) | the variable leaks into the worker; AIOOBE |
| E | the plain accepted method throws `NullPointerException` | — (the control) |
| F | one `jdk-image-check` record is written to the result store; none under `--no-cache` | part 6 writes a record even under `--no-cache` |
| G | `EvidenceJvm.command`/`process` name the absolute pinned `bin/java` and the child's whole environment is exactly `{LANG=C.UTF-8, TZ=UTC}` while the parent carries `JAVA_TOOL_OPTIONS` and a poison variable | a plain `ProcessBuilder` inherits the poison (shown separately) |
| H | the capped evidence path (`/bin/sh`) leaks only `PWD`, which the construction unsets | the child keeps `PWD` or other shell additions |

`tools/EnvObserver.java` is the child of an evidence launch; its environment is
cleared, so it is told where to write by an argument. `tools/LaunchProbe.java`
drives `EvidenceJvm` from a parent carrying the poison and asserts G.

Neither file carries the `// achates-fixture` marker: these are drivers, not
documents to be judged.

## What did not break, and one finding

- The launch, the image rule by kind, the store rule S1–S5, the eleven keys
  and part 6 all hold on the branch (checks above; the real image is accepted,
  every route to another `java` or to a changeable image is refused, `-Djava.home`
  on the tool is caught as `process-image-inconsistent`).
- **Finding (non-soundness):** the pin-recompute command in the comment of
  `versions.toml` `[java].image` —
  `java frontend/verify/.../JdkImage.java /opt/java/openjdk` — does not run:
  the single-file source launcher cannot resolve the same-package classes
  `MemoCache`, `CacheKey`, `EvidenceJvm`, so it fails to compile. The pin
  *value* is correct (check A reproduces it). The working command is
  `java -cp <verify classes+deps> achates.verify.JdkImage <home>` (check A).
  The round-8 plan asked for a comment with the command that recomputes the
  pin; this one does not. A builder can fix the comment on the untrusted
  branch; it touches no trusted path and no soundness.
