# Review set M8-F1: the `rule:` tokens of the theorem-target fixtures

Reviewer set for M8-F1 (`plan/M8-tasks.md`, "M8-F1"). Verdict and rounds: `docs/reviews/M8-F1.md`.

## The property

A `rule:<name>` token in a part's `covers:` line counts toward the coverage table's `rule:<name>@accept` when the part is an
`ACCEPT` (`docs/fixture-format.md` 3.3; `plan/coverage.toml`, `[M4]` and `[M4.kotlin]`). For the ten `Algo…` fixtures of M8-F1
(Java and Kotlin), each `rule:exceptions`, `rule:summaries` and `rule:call-sites` token must name a rule whose accept, as
`docs/ownership.md`'s rule table lists it, the part's goldens show for each compiler of its header:

| Token | The rule table's "Accepts" | What the goldens must show |
|---|---|---|
| `rule:exceptions` | a `throw` of a fresh exception of a modeled class | a `throw` statement in the IR |
| `rule:summaries` | a method that calls itself, and methods that call each other | a cycle among the IR's `call` targets |
| `rule:call-sites` | arguments that may overlap; arguments of a value class; a fresh array and a parameter in one call | a `call` with a reference argument |

Three controls that do exercise each rule (`OwnExnThrowFresh`, `RecursionArray`, `CallVoid`, javac and ECJ) must be recognised,
so the check cannot pass by finding nothing anywhere.

## Files

| File | What it is |
|---|---|
| `run.sh` | the gate's entry; no compiler, no JVM; well under a second |
| `tools/covers.py` | reads the headers and the goldens under `tests/fixtures/expected` (IR, manifest) and prints one line per control and per token |
