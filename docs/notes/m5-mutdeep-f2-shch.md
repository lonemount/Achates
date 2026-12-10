# M5-mutdeep-f2: the seed's own fixture preparation

Builder, 2026-10-16, continuing `46020a87` and the twenty-fifth note.
Only `mutation/KPass.java` changes beside records. No test or case changes.

The seed selector stays as built. On selecting its first line, after the
listing and precheck, it prepares the whole set using the listing's sole
shared fixtures-build row, resolved on the control root and frozen CLI.
Only that build's output changes to `prepared/fixtures`; `--no-cache` is
appended. The owner is `seed-build`, the new private store `prepared/store`,
with no lower layer. NativeDomain denies the session store for reads and
writes and permits scratch writes and tmp, exactly as KSteps.prepare.
The store walk must be empty. `seed-build.files` lists relative file names
and SHA-256 using KSteps.prepare's file/hash rule. Streams are retained by
the overlay script's existing seed-* owner collection.

Every selected seed reads this preparation. Pass rows still build from
empty in `shared/fixtures` and use the existing hit/upper checks. A computed
smoke-result failure also retains `pass-build.files`. No file comparison
is added. A pass without a seed makes its previous calls.

No new class is named outside the two existing compile lists; no nested,
local or anonymous class is introduced. No jar or hashed nest changes.
The forced I6 measurement and remaining acceptance follow this component
commit; prior results stand under the note's conditions (i) to (iv).

Component foreground T0 passes: W144.0 s, C/f230.1 s, f1.00,
Q4/1, share 240.0 s. Every row is ok; wall over 60 s is not over
budget by PLAN 10.3.8. Raw table: `shch-checkpoint/component-t0.log`.
The ordinary commit hook follows.

On this component commit the forced I6 measurement and all four remaining
step-4 overlays/acceptance lines pass, including the exact lift jobs
comparison. The single guarded gate then fails M3-T13a's existing script
scanner on the negative family case's `scripts/other.sh` literal. No retry
or repair: see `m5-mutdeep-f2-shch-gate-stop.md`. Step 6 and the review
request remain pending; not Done.
