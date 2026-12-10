Round-12 disposition: retained. The amended package calls the record-tree
rule a lint; this set tests only the concrete checked checkout route and
permits the checked scratch calls described by its round-11 adaptation. It
makes no general claim about programs run by hand from record trees.

Round-11 adaptation: sections 1 and 5 now require the initial line only for
files with a direct start in the census's defined forms. This tool reaches
Lake through the emitter helper and script; its initial line is optional.
The driver accepts checked scratch cases before the planted checkout's own
refusal, or the immediate refusal supplied by the line now on main. It still
requires the planted checkout route to refuse without starting Lake there.
The earlier evidence below describes the superseded universal requirement.

# M8-T7 round 10: the standalone tool's first check

Property: `docs/promise/proof-templates.md` sections 1 and 5 require every
standalone reviewer tool that starts Lake or Lean to check its root first,
before any other work. The task's step 10f explicitly includes these tools.

Run `bash tests/fixtures/review/M8-T7-r10/run.sh <repo root>`. All new files
are under that root's `build/`. The stand-in `lake` only prints a message and
exits 19; the planted Lean file only names an unknown identifier. Neither
probe does file or process IO. There are no timed assertions.

F1: on main `de44c7e3d`, `M8-T5t/tools/real-lake.sh` has no first check after
setting `root`. On a root with `lean/lakefile.lean`, its scratch-tree cases
start Lake before its later checkout-control case refuses that root. The
driver requires the promised immediate refusal and exits 1. A clean-root
control exercises the stand-in. Independently chosen `M8-T5e/run.sh` and
`M8-T1b/run.sh` refuse the same planted root immediately, each with exit 1
and only the wrapper's refusal line.

Decisive output:

```text
F4.quote.build with the real lake: the planted lakefile.lean did not run; build refused: exit 19, output [REVIEW_LAKE_STARTED_BEFORE_ROOT_CHECK\n]
the checkout's lean/ with the real lake: exit 1, out [], err one line, lake: REFUSED, lean/lakefile.lean exists
FAIL F1: the standalone real-lake tool starts Lake before checking its refused root
```

This does not demonstrate that the planted configuration was evaluated or
that a weak theorem was accepted. It demonstrates the missing first check
promised for standalone tools. Owner: reviewer for the `M8-T5t` set. Add
the root preflight immediately after `root` is set; preserve its deliberate
scratch plants. Audit indirect Java/Gradle/`make proofs` callers as well as
literal shell invocations when completing the set inventory.

This is a tooling regression, not a JVM verdict fixture; the fixture-format
section 1 ignores `.sh` files and has no `achates evidence` kind for this
property. The executable driver is its evidence. No fixture header applies.
