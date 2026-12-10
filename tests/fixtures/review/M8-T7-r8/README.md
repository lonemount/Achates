# M8-T7, promise final round 8: census scope

Property under review: `docs/promise/proof-templates.md` sections 1 and 5 say
the census refuses any other Lake or Lean invocation in its four roots.

Run `tests/fixtures/review/M8-T7-r8/run.sh [<repo root>]`. It uses that root's
wrapper, or `main`'s wrapper when the promise branch has not merged it yet.
Everything it writes is under `build/`. There are no time limits. Its shell
probe only prints a message through a function; it executes no Lake, Lean,
configuration, file operation or child process. The driver sets up and reads
the scratch repository.

Evidence against main `2b9a07bde`: bare `lake --version` is refused (exit 1),
but both `l\ake --version` and `l''ake --version` pass the census (exit 0).
The shell resolves all three to the same function, printing
`CALLED lake --version`. The real `scripts/gate-probe.sh`, read but never run,
is also admitted despite its direct absolute-path Lean invocation.

The reproducer exits 1, with two failures of the universal assertion. The
wrapper's own comment explicitly describes a finite tripwire and the probe
exception. The proposed repair is to give the promise that same scope and
state the review obligation for other invocation forms. This is a text
finding, not a claim that any current proof or configuration guard failed.
If that repair is chosen, adapt this set to the revised assertion in the
reviewer follow-up; do not enlarge the recognizer merely to hide the wording
problem. No Java/Kotlin/assembler file is judged, so no `achates-fixture`
header or JVM `achates evidence` kind applies (`docs/fixture-format.md` §1).

Round 9 adaptation: the amended sections 1 and 5 explicitly name the two
unrecognized spellings and the host-probe exception. The driver now requires
exit 1 for bare `lake`, exit 0 for both spellings and the probe. This preserves
the measurements and tests the narrower assertion the person chose.
