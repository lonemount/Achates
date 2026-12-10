# M8-T7 second opinion, round 2: executable scenarios

These are promise/template/checker probes, not JVM verdict fixtures. Under
`docs/fixture-format.md` section 1, `.lean` files and drivers have no
`// achates-fixture` header and are not inputs to `achates evidence`.

Run from the repository, on lane L1:

```
taskset -c 8,10 python3 tests/fixtures/review/M8-T7-r2/reproduce.py
```

The driver creates a source snapshot under `build/`, using main's Lean and
statement-check code, the three prover branches' `lean/ProofRegression/`, and
this branch's template document. It reads no notes or reviews and touches no
other worktree. `--snapshot build/<directory>` can reuse an assembled snapshot.
It builds the baseline, runs each negative probe separately, checks positive
and negative controls, and generates the Java program for the naming scenario.
Exit 1 means findings remain; logs and imported-declaration listings stay under
the snapshot's `build/review-r2/`. No timer or input-count setting is changed.

Observed against main `38b38fd0c`, package `05916ac4b`, and prover branches
`9d034924e` (T3a), `132a3b71e` (T3b), `c8f261e6e` (T3c):

| Finding | Probe | Required behavior | Observed |
|---|---|---|---|
| F1 | `ReviewHidden.lean` | Refuse handwritten statements and a false-precondition theorem without a witness | Check passes; internal-looking names disappear from its listing |
| F2 | `ReviewWitness.lean`, each witness separately | Refuse a witness reaching the model; refuse an inserted coercion | Both pass |
| F3 | `ReviewFakeModel.lean`, `ReviewFakeClaim.lean` | Refuse a handwritten definition used as the suite's generated model | Check passes after changing `achates.modelModules` |
| F4 | generated `Names.java`, `NameBad.lean` | The text's assertion that the emitter refuses such a method must be true, or be corrected | Extraction, checking and emission succeed; the template command refuses `Names.loop1` |

`Controls.lean` succeeds. `BinderBad.lean` fails with `binders type rule`,
`PreBad.lean` with `hole reach rule`, and `FalseBad.lean` at `decide`.
Thus F1 is not evidence that `decide` proves False: the check never asks for
that witness. F2 does not invalidate a kernel proof; it violates the advertised
restrictions on witness terms. F3 is a provenance gap, not a false equality.

The driver is explicit rather than a new gate `run.sh`: these probes read
unmerged prover branches and main's new commands, which this promise branch
does not itself contain. Owners should carry the individual cases into their
normal test suites with their repairs. No fixture verdict or product code is
changed here.
