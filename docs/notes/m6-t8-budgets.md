# M6-T8: the budgets and caps on NEW (architect, 2026-10-15)

The evidence for decision "M6-T8". Decision "C1-host", item 3, kept every budget and cap through the host move and left "whether the budgets and caps should follow the faster machine" to M6, "with NEW's cold-gate numbers in hand". This note measures how much less CPU the same work takes on NEW, and what each option would cost. Nothing here changes a script, a budget, a cap, a limit or a committed value.

Every number below is printed by `docs/notes/m6-t8-budgets/read.py`. It reads committed tables at pinned commits, runs nothing and writes nothing. Its output is `docs/notes/m6-t8-budgets/read.out` (run from the repository root as `env -i PATH=/usr/bin:/bin HOME=/tmp python3 docs/notes/m6-t8-budgets/read.py`, exit 0, 0.5 s). "Section n" below means section n of that output.

## 1. What was read

**OLD** (`wy-home-linux`): the nine counted gates of 2026-10-12 whose product trees are NEW's: M5-F3b-f2's round-2 repair, C1-S2-f1, C1-S2-f2 twice, and C1-S2-f4's five rounds. Their tables are in `docs/runs/M5.md`.

**NEW** (`wy-home-dual`, lane T: `--cpus=4 --cpuset-cpus=0,2,4,6`): the seven counted gates committed on trees whose product is `main`'s:
- C1-host-probe's two (`docs/notes/host-move.md`, section 9);
- M6-T1a's repaired text, M6-T2a, M6-T3a and M6-T4a (texts);
- M6-T5 (a note).

Every probe reading in them is 0.8 or 0.9 CPU s, so all ran on the fast cores.

**The product is the same on both sides** (section 1). `frontend`, `lean`, `bin`, `mutation`, `conformance` and the fixtures (`java`, `kotlin`, `expected`, `public`) have the same git trees in all sixteen gates. Only `scripts/` differs: C1-S2-f1's and f2's gate checks, C1-host-sup's supervisor, the probe's line. A review set is compared only where its own directory has the same tree on both sides.

**How the rows are read:**
- **Raw CPU, never the judged CPU.** The factor depends on the committed quiet CPU, which is 1906 on OLD and was 1906 or 847 on NEW. Raw CPU is the work.
- **A row counts when it ran.** Its result is `ok`, it was not memoized, and it used at least 2 CPU s. Readings under that are kept results or near-empty runs.
- **Two kinds of review set:**
  - Most sets are judged by `gate.sh` on their own row, which shows the factor and judged columns.
  - A set that declares `cli loaded` runs through `scripts/review-loaded.sh`. It runs the set once or twice (a cut, a whole, a trace) and judges each run alone against the cap. Its gate row holds the wrapper's work and every run. So such a set is read run by run, from the `reads run:` lines of the logs that are committed: OLD `9b2a25e5`'s; NEW M6-T1a's, M6-T2a's and M6-T3a's.
  - An example: review/M6-T1a's row reads 37.1 CPU s. That is two runs, 18.0 and 17.9, each judged alone.

**Contention.** M6-T3a's record says another builder used the same cores between its own timed steps on 2026-10-13. C1-host-probe's two gates of 2026-10-15 had nothing else of the project beside them, and they read the same rows within the others' spread. For example, the quick differential read 59.7 and 60.7 CPU s there, against 58.3 to 61.4 in the others. OLD's spreads are as narrow (the same row read 139.6 to 144.7).

**Not read:**
- **The merge gates on NEW** (C1-host-sup, C1-host-note, M6-plan, C1-codecache, C1-host-probe). `ops/gate` keeps their tables in the operator's log directory on the host, outside the repository. They ran on trees that change no product path, so they would only add readings of rows that are already read.
- **Report (a)'s per-set rows.** Report (a) was the operator's one gate on an empty store, with every set run fresh on NEW. It came to the architect as a summary (decision "C1-host-note"), and the full table is on the host. It is not needed for the ratio. It is needed before option (b) or (c) lands (section 6).
- **Branches whose product differs** (M6-P1-f1, C1-codecache-f1). They are read only for what such gates cost (section 4), never for the ratio.

No run was made for this note.

## 2. The ratio: the same work on NEW over OLD

| What (read.out section) | OLD | NEW | NEW/OLD |
|---|---:|---:|---:|
| The gate on a docs-change tree, whole tier C (3): C1-S2-f4 round 5 against the four text gates | 1,465.4 | 686.4 to 698.4 | 0.468 to 0.477 |
| The same, the 36 rows that ran in both | 1,128.2 | 509.1 to 524.8 | 0.451 to 0.465 |
| The same, wall | 476.0 | 194.7 to 232.7 | 0.409 to 0.489 |
| t0 with every step kept, C, medians of 8 and 4 (4) | 10.7 | 4.8 | 0.449 |
| The same, wall | 9.1 | 4.2 | 0.464 |
| The gate's steps, 10 rows (2) | | | 0.37 to 0.52, median 0.45 |
| Sets judged on their rows, 18 (2) | | | 0.41 to 0.53, median 0.49 |
| Loaded sets, cut runs: M2-S1 17.6 against 9.3; M3-T3c 23.6 against 12.0 (2) | | | 0.53, 0.51 |
| All 30 rows (2) | | | 0.37 to 0.53, median 0.48; weighted 0.462 |
| Wall, 28 rows (2) | | | 0.29 to 0.78, median 0.42 |
| The probe's committed quiet CPU, ms (5) | 1,906 | 847 | 0.444 |

**So the same work costs NEW 0.45 to 0.48 of OLD's CPU seconds per tier, and the wall time falls about as much.** Each budget and cap on NEW catches what 2.1 to 2.2 times the work would have caught on OLD. On a docs-change tree, the gate uses 29 % of its share on NEW, where it used 61 % on OLD. The probe moved by 0.444, inside the rows' spread and 1 to 7 % below the tiers' ratios.

## 3. Not a pair, read apart

**t0 when the Gradle step runs.** There is no such t0 of the same work on both machines' fast cores (section 4).
- OLD, C1-S2-f4's hooks (an IR-spec change): 243.7 to 258.4 CPU s and 87.8 to 124.7 s wall. Each was over its 240 share, budget-only, and the warm retry passed.
- NEW, the text branches' hooks of the same kind: 212.9 to 249.1 CPU s and 72.4 to 93.6 s wall. These ran on lane S, the slow cores (probe 1.4 s), where nothing is a record.

**The empty-store gate.** Report (a): 4,691.2 CPU s and 1,365.8 s wall on NEW. No OLD gate ran on an empty store, and no counted gate does.

## 4. What NEW costs today, against today's numbers (section 6, option (a))

- **The largest sets, by what the cap reads** (the largest run of each): M5-cpubudget 25.7 CPU s (43 % of 60), M3-T4a 23.6, M5-T10b 22.7, M3-D2spike 20.1, M3-T3b 19.6, M4-T4b 19.5, M6-T1a 18.0 and M4-T4a 17.8. Only 31 of the 86 sets have a reading on NEW. The other 55 were kept in every committed NEW gate.
- **Trees that move keys** (lane T, the product changed): M6-P1-f1's gates used 68 %, 84 % and 99 % of the 2,400 share. In the 99 % gate, review/M5-T2c read 127.7 CPU s and was over its cap even on NEW. C1-codecache-f1's gate used 54 %. The largest wall of a counted gate on NEW is 628.3 s, against the 1,800 s limit.
- **t0 when the Gradle step runs on lane T.** M5-mutdeep-f2's builder's t0s (30 distinct tables whose Gradle step ran 30 s or more) read 34.4 to 141.1 s wall (median 125.3) and 47.4 to 229.4 CPU s (median 195.8). That is up to 96 % of the 240 share.

## 5. The options, with their numbers (section 6)

| | (a) keep | (b) scale by the ratio | (c) scale by the probe |
|---|---|---|---|
| Rule | today's | constants × 0.48: the largest whole-tier ratio (0.477), rounded up | share and cap × min(1, q / 1906), with q the committed quiet CPU: 0.4444 today |
| t0 budget, share at Q 4 | 60 s, 240 CPU s | 29 s, 116 | 26.7 s, 106.7 |
| Gate budget, share | 600 s, 2,400 | 288 s, 1,152 | 266.6 s, 1,066.5 |
| Review cap | 60 CPU s | 28.8 | 26.7 |
| Wall-clock limits | 180 s, 1,800 s | kept at 180 s and 1,800 s (below) | kept at 180 s and 1,800 s |
| Docs-change gate, share used (OLD: 61 %) | 29 % | 60 to 61 % | 64 to 65 % |
| All-kept t0 (OLD: 4.5 %) | 2.0 % | 4.1 % | 4.5 % |
| M5-cpubudget, M3-T4a, M5-T10b against the cap | 43 %, 39 %, 38 % | 89 %, 82 %, 79 % | 96 %, 89 %, 85 % |
| M6-P1-f1's gates, share used | 68 %, 84 %, 99 % | 143 %, 174 %, 207 % | 154 %, 188 %, 223 % |
| Sets over the cap in them (directly judged sets and loaded runs, where a log exists) | 0, 0, 1 | 0, 0, 11 | 1, 1, 12 |
| Lane-T t0s with the Gradle step, over the t0 share (of 30) | 0 | 28 | 28 |

What follows from each column:
- **(a)** costs nothing and changes nothing. The gate catches cost creep about 2.1 times later in work than it did on OLD, and the two triggers of `plan/C1.md`, "Amended at M5-t0cost-f1, the reading", fire at that work too.
  - Work written on NEW can grow past what OLD's caps allowed and still pass. A set's run of 30 CPU s on NEW is about 63 OLD seconds.
  - OLD stays the fallback until C1's report (decision "C1-host", item 9). If work went back there, such a set would be over its cap on OLD at its next fresh run.
- **(b)** catches on NEW what OLD caught, and is never stricter than OLD on any tier measured.
  - Its costs: a t0 that runs the Gradle step goes over its share, budget-only, and passes on the warm retry, as on OLD (C1-S2-f4's hooks). A tree that moves keys is over the gate's share, which is budget-only and counted, as M5-F3b-f3's gate was on OLD.
  - Sets near the new cap go to their reviewers first: M5-cpubudget at 89 % and any set that report (a)'s rows show over or near it.
  - The constants belong to NEW. A move to another machine, OLD included, needs this reading again and new constants. On OLD, most gates would be over budget under them, and many sets over their caps.
- **(c)** is (b)'s aim by construction (section 7). It is stricter than (b) by 7 %: M5-cpubudget would sit at 96 % of its cap. It follows any machine through the probe's value, which a move already measures (decision "C1-host", item 2), and it can never raise a budget.

**The wall-clock limits under (b) and (c).** Kept at 180 s and 1,800 s, not scaled with the budgets.
- If they kept "three times the budget", t0's limit would be 87 s under (b) and 80 s under (c). 28 of the 30 lane-T t0s whose Gradle step ran passed that wall (section 6). The limit would end them, which `CLAUDE.md` counts only on a busy host.
- The limit is a hang detector, not a cost meter, and wall time also reads NEW's slower disk.
- Keeping them changes the words "three times the budget" in PLAN §10.3 item 8, `CLAUDE.md` ("Always") and PLAN's risk table to the two numbers. Those edits are the person's.

**What no option touches:**
- the timed calls' 2,000 ms (D13);
- the timed review sets' own ms limits;
- the mutation harness's command limits;
- `PROBE_PERIOD_S`;
- `scripts/gate-costs.tsv`'s step lines, which only order the steps.

The first three decide an outcome (a timeout is never a pass): scaling them would change what a check decides, not what the gate catches about cost. The deep tier has no budget.

## 6. If the person chooses (b) or (c): what must come first

1. **Every set read against the new cap.** After C1-codecache-f1 has merged (decision "C1-codecache", item 3), the operator copies report (a)'s full table, with every set fresh on NEW, and its log (for the loaded sets' `reads run:` lines) into `docs/notes/m6-t8-budgets/`. The architect reads each set against the new cap. No new run. Report (a) ran with kotlinc in the tool's JVM, so a set whose work that merge changes is read from its first fresh run after it.
2. **Sets over the cap or within 10 % of it go to their reviewers** before the change merges: M5-cpubudget today, and whatever step 1 shows. Each set's gate portion is bounded as R9 says, with the whole walk behind `--deep`, and the set alone is run as a record on lane T. Never a raised cap.
3. **The person's edits:** PLAN §10.3 item 8 (under (c), the share's rule; under both, the limits in seconds), `CLAUDE.md` ("Always"), and PLAN's risk table. The architect drafts them as a numbered plan change.
4. **The builder** (M6-T8-f1): `scripts/gate-budget.sh` and `scripts/gate.sh`. That covers the constants, or (c)'s rule and its reference line in `scripts/gate-costs.tsv`. With them go the self-test's checks that pin today's numbers (`--budgets`, the cap's line) and `docs/testing.md` §7's rows; then `--self-test` and one gate on lane T.
5. **The reviewer's step:** the sets that pin today's numbers or calibrations (review/M5-cpubudget's expected outputs, `run.sh` and `tools/limit.sh`; review/M5-T10b's plant that gives `runs` the cap's value, README line 138), plus plants of the new rule.
6. **The merge** after C1's close, in a merge window, nothing beside its merge gate.

## 7. Option (c)'s rule, stated

Let q be the committed quiet CPU, p the probe's reading while the tier runs, and R = 1906 ms, OLD's committed quiet CPU for the same probe files (hash `b70e669c16374321`). Today a tier is over its budget when C / f > B × Q, with f = max(1, p / q). Under (c) it is over when C / f > B × Q × m, with m = min(1, q / R). The caps follow the same rule: a set's judged CPU is compared with 60 × m.

For q ≤ R and p ≥ q, this is C × R / p > B × Q: a tier's CPU counted in OLD's seconds, by the probe's reading while it ran.
- **On NEW at rest** (p about q = 847), C × 2.25 is compared with OLD's share.
- **On OLD** (p about 1906), it is today's rule on OLD, whichever of the two quiet values is committed, as long as p ≥ q.
- **On a slower machine** (q > R), m is 1, and today's rule applies unchanged. Nothing can be raised.
- **When the probe's files change** (a new hash), R moves with them. Both probes are measured on one machine, and R' = R × q' / q. The reference line carries the probe files' hash, and the gate refuses it for other files, as it refuses the quiet line.
- **The measured basis:** the probe moved by 0.444 where the tiers moved by 0.449 to 0.477 and the rows by 0.37 to 0.53 (section 2). On the fast cores, the probe's kind of work tracks the sets' across the two machines. Whether it tracks them across core kinds (the slow cores) is not shown (decision "C1-host-note", item 5), and the slow cores stay untimed under every option.
