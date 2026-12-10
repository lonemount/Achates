Round 2 evidence. `run.py` runs one foreground command on cores 12–15,
logging output and resource accounting under `build/m12-t5d-r2/`.

Lean 4.34.1 API inspection:

- `Lean/Meta/Closure.lean:434–451`: `mkAuxDefinitionFor`, with compilation
  disabled, adds a kernel-checked closed data definition without a source
  range. `Lean/Meta/Tactic/AuxLemma.lean:43–80` checks auxiliary lemmas.
- `Init/Data/List/Find.lean:239–265`: first-match selection, retained by the
  position lemma and the exact exclusion over `take k`. `Init/GetElem.lean:100–116`
  exports `getElem?`; `List.all` takes its list before its predicate.
- `Lean/Meta/StringLitProof.lean:32–110` uses `String.ofList_injective` to
  avoid String equality's repeated UTF-8 encoding. The retained id index
  names character spellings. A kernel-checked map equation and per-target
  spelling equation, plus `ofList_bne`, derive exactly the original String
  exclusion. Unicode, prefix and duplicate-id units check the representation.
- `Sem/Words.lean:15` defines `ordinaryParams`; `Sem/Exec.lean:180,218`
  binds calls through it. The scalar walk now uses the same definition.
- `Lean/Elab/Tactic/Basic.lean:95` runs a tactic action in term elaboration.
  The helper command uses the existing call prover and never sets or resets
  heartbeat accounting. A fresh scalar-helper unit verifies no declaration
  is added; native indexing and checked index naming are separate.
- `Lean/Util/Trace.lean:175–190`: nested wall-time profiles. No heartbeat
  option was used. Profiles identified the remaining signature, model
  application and constructor-provenance conversions. Each now uses the
  named method selection. `sigOkMethod` factors the old Boolean body verbatim;
  unfolding it recovers the prior `sigOk` definition.

Read indices retain their original equations. `selectRows_nonempty` proves
empty-value rows contribute nothing for every active set; they are removed
once before the per-active-set filter's ordinary `rfl` equation. No document
prefix, suffix or tail literal enters a selection proof.

CPU accounting covers waited child processes. Persistent Gradle daemons are
outside that accounting, so Gradle runs use wall time and test summaries.
The whole-run adapter preserves round 1's per-theorem timer verbatim and
adds a separate helper-command timer. Complete package costs include both.
`compare.py` retains every raw increase under build/ without a tolerance.


The selector is `rg -l 'Tv\.lean|tv-covered|achates_tv'
tests/fixtures/review`, grouped by set directory: 19 sets including M12-T5d.
All 18 others ran sequentially through `reviews.py`. `runs.json` holds the
exact commands, summaries, timings and raw-log hashes. `profiles.json` holds
the two large intermediate trace logs' sizes, checksums, commands and finding;
the small `Profile*.lean` sources are retained here, never the raw traces.

To prepare fresh probe inputs on a clean checkout, use a new directory under
build/. Generate the base IR with the review's `tools/gen.py <base-ir>`;
`tools/pad.py <repo> <base-ir> <out> 300 rv.Ctl#pad` and the identical command
with `rv.Z#pad` each emit a package. `tools/mini.py <package> <four-dir>
"rv.Ctl#rdK(I)I" "rv.Ctl#rdT(I)I" "rv.Ctl#absI(I)I" "rv.Ctl#areaNew(I)I"`
selects the four statements and adds the axiom queries. Instrument both
four-directories with `instrument.py`; these are `four-before` and
`four-after`, the input names used by `final-probes.py`. All tools named here
are under `tests/fixtures/review/M12-T5d/` and remain unchanged.

`tools/markers.py <repo> <markers-dir>` writes the six-caller IR, manifest and
package before its old form pin exits 1. `prepare-audit.py <markers-dir>/pkg`
adds only axiom queries. `marker-variant.py <six-caller-ir> <23-caller-ir>`
constructs the exact 23-method variant; run the usual `achates check` and
`achates lean` on it into `marker23/pkg`, then `prepare-audit.py` there.
`final-probes.py <fresh-tag>` copies these inputs without `.lake`, performs
the builds sequentially and checks both acceptances. Copy either retained
`Profile*.lean` into the before-padding package to rerun the corresponding
trace command from `profiles.json`; on the repaired source the repeated
conversions recorded in those intermediate traces are gone.


Resume checkpoint (source commit `40b498613`, digest `8b845bc395…`): all
acceptances, required review-set invocations and proofs are recorded; the
whole attempt is incomplete. `whole-interrupted.json` records its successful
1,712-package prefix. The full whole-run acceptance and whole comparison are
pending. Use fresh directories and run alone in the foreground:

```sh
python3 docs/notes/m12-t5d-round2/run.py whole-continuation env \
  TV_LAKE="$PWD/docs/notes/m12-t5d-round2/timed-lake.sh" \
  TV_CACHE="$PWD/build/m12-t5d-r2/continuation/whole-cache" \
  TV_OUT="$PWD/build/m12-t5d-r2/continuation/whole-packages" \
  TV_REPORTS="$PWD/build/m12-t5d-r2/continuation/whole-reports" \
  scripts/tv-build.sh --fixtures '*'
python3 docs/notes/m12-t5d-round2/compare.py \
  build/m12-t5d-r2/continuation/whole-packages \
  build/m12-t5d-r2/continuation/whole-reports \
  build/m12-t5d-r2/continuation/whole-costs
```

Inspect all reported increases; include helper commands in complete package
costs. Record every run's summary/command and the whole comparison in the
review response and `docs/notes/m12-t5d.md`, update the current STATUS line,
then t0 and normal commit. The review first line belongs to the gate session.
Reviewer-owned failures remain exactly those in `outside-failures.json`.

Final-runs completion, 2026-11-10: the resume command above ran once, first,
alone in the foreground with fresh continuation directories on the unchanged
repair. It passes: 2192 packages / 12622 accepted / 12571 audited theorems /
0 failures / 0 memoized. The required updated M12-T5d normal/deep, M12-T4,
proofs and t0 all pass; the old outside failures are historical, resolved by
the reviewer's `195872e00`. The review's first line remains unchanged.

After `compare.py`, run `inspect-costs.py` on its output directory. It checks
every source product and retains every positive method/package difference,
including helper costs, without a tolerance. `paired-costs.py` runs the fixed
eight-package diagnostics against archived round-1 source and the repair,
two pairs in reversed source order, with every theorem retained. It requires
a fresh paired directory. `profile-costs.py` profiles the complete largest
repeatable static-package increase, with default heartbeats and no detailed
trace formatting. These are diagnostics on generated copies only.

Each final run uses `run.py <label> <command>`; the labels and exact argument
vectors, summaries, timings and raw-evidence sizes/hashes are in
`continuation.json`. After all runs, `record-continuation.py` verifies the
unchanged source and generates that record, `whole-comparison.json` and
`cost-inspection.json`. Full reports and the 5.5 MB increase ledger stay
under `build/`; the review response records the paired costs and the
repeatable small static-package increases explicitly. All five affected
marker packages are cheaper including their commands. Gate session next.
