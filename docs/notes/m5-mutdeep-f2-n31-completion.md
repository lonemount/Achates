# M5-mutdeep-f2: ordered acceptance after the thirty-first note

Builder, 2026-10-17. Repair commit 4e89f7d23dec3f056bfd5cf0e05558078a6cf331,
from 16528b98; scope and cases in m5-mutdeep-f2-n31-repair.md. Builder
acceptance is complete and implementation review round 2 is requested for
main...M5-mutdeep-f2. No merge or push.

## Ordered validation on the repair

1. Forced I6, exactly installDist, then gateTest --rerun and test --rerun:
   exit 0, 496 fast tests in 69 suites and 17 gate-tagged tests in 8 suites;
   zero failures, errors, skipped tests or fill messages. W282.823/C271.630.
2. A new base T alone, with Z1's new empty series store and no lower:
   Gradle 0/T 0, equal task models, 9 worker roots, 0 red, T-fill 0;
   Z4 removed=0/added=0/expected=0. T-unknown 15 is informational by Ψ3.
   The whole trace ends with its end row; its compressed digest and all
   67 delegated copies verify. W267.160/C243.919. No plant series resumed.
3. First whole K(d), new scratch /var/tmp/m5-f2-n31-K.0COKBv4W:
   exit 0, K0 through K5d PASS. No --rerun or second A run.
   - F: 56 kinds, 12 fixtures. K0's first-step cases and all 24 listings
     pass; both trees' listings equal, freshness and families pass.
     Every one of the 28 retained listing SHA-256 values verifies.
   - Λ_W: 15 word lists. Λ_R: 58 rows, 14 non-mutant word lists,
     9 A-compatible word lists. Both fixture preparations have 3591
     equal files and empty stores.
   - K1 smoke/quick/deep differential: 4353 methods each, 197544/776261/
     18386544 rows, zero mismatches/timeouts/crashes. Both whole conformance
     profiles have 125 passing operations and zero timeouts/crashes.
   - K2: S_AB equals S_A, rows equal where compared. K3: every required
     result shown read, upper empty, lower unchanged. K4: rows/store equal
     to A, no second A needed.
   - K5a's formerly stopped unit report now passes the accounting: 4223
     methods, 16 units, 1 intended model timeout, 0 crashes; its unit's
     timeout is not counted as another result. K5a, K5b and K5c each show
     conformance fail/limit, diff fail/limit, evidence throw/limit. K5b's
     rows and store equal A's; K5c adds no entry.
   - All six K5d read-backs pass: W operation/method and throwing witness
     read, S operation/method and sleeping witness not read and limited
     again. Its upper walk is [], its lower unchanged.
   K envelope W8376.445/C10606.388; per-step table below and in M5.md.
4. G1 succeeds, directly followed in the foreground by the single make gate:
   exit 0, W540.8/C1317.8/f1.00/Q4/share2400. All 110 non-accounting
   table rows pass; no cancellation, cap failure or limit end. No fill
   message. The Gradle row executes; this tier is not another reported
   CLI module-test measurement.
5. One acceptance make t0 on the gate's tree: exit 0,
   W6.2/C7.0/f1.02/judged6.9/Q4/share240. All 9 non-accounting rows pass,
   Gradle memoized, no fill. RouteComparison reads these actual printed
   tables and main's docs/runs/C1-deep-3.log, after checking all K0 digests:

```text
route comparison	t0	real=9	listed=8	own=9	missing=0
route comparison	gate	real=110	listed=109	own=110	missing=0
route comparison	deep	real=295	listed=295	own=298	missing=0
```

All three missing-row files are empty. T0/gate use B's retained listings,
deep uses A's. C1's source commit and blob identity are retained. The
whole gate and T0 tables are copied as printed into docs/runs/M5.md.

The unchanged container has four cores, 24 GiB and session store
/cache/achates. K starts at load 2.00/2.07/2.04 and ends at
1.04/3.35/4.10. G1 starts at 0.88/3.24/4.06; the gate ends at
2.74/5.28/5.01. Tiers use their own CPU/probe tables, not these envelopes.
K has no fill record. The gate, acceptance T0 and I6 logs have zero fill
messages; base T's reader reports T-fill 0.

## Standing evidence and handoff

As the thirty-first note requires, these are not repeated: the self-test,
traced K(a–c), review reproducers and retained lift-report comparison on
d8380e45; T1–T8, W1 and every N0 S binding on 02c717da; step 4's runtime
line on 02c717da and its other four lines on b633dea5. Their records stand.
The stopped K(d) on d8380e45 remains a record and was not resumed; K5
was not run alone. Ю, Ш, Ч, N55, method, six, n55 and p35 are unchanged.
Ψ4 remains the person's question; nothing is built for it. No fixture,
hashed source, catalog, comparison, approved text or budget is changed.

The builder task is under Done this milestone. The implementation reviewer
round 2 and operator's ops/finish remain. The review request names the
approved section, its amendments/notes and the F40–F43 repairs, preserving
the reviewer's round-1 rejection as history. This completion commit changes
only documentation and retained evidence; the normal pre-commit T0 follows.

## Retained evidence

- domain-data/n31-completion/: original acceptance drivers, heads, cgroup
  counters/clocks/load, I6 log/XML, complete base-T trace and verified
  copies, G1 and gate/T0 logs, C1 table/blob, routes and digest verification.
- domain-data/K-d-m5-f2-n31-K.0COKBv4W/: all K raw streams/readings/rows,
  store walks, commands and timings, trace judgments, compressed traces,
  masked listings with SHA256SUMS, and K5's six outcomes/read-backs.

Six stderr streams above 10 MiB are kept losslessly as gzip. Decoded and
compressed SHA-256 values plus successful byte verification are beside
them; none of their content is discarded. All listings stay plain and all
28 listing digests still verify. Base T's full trace and 67 copies also
remain in their verified compressed artifacts. K's private scratch remains.

K-times.tsv, verbatim:

```text
K0	4589.682246	2713.477994
cold-A	3.223272	5.053098
cold-B	2.734236	5.066943
prepare-A	56.538942	86.239880
prepare-B	55.356840	86.636935
K1	972.779010	2570.445565
K2	365.992152	811.306492
K3	902.959026	993.504910
K4	889.055160	2599.298697
K5a	228.834455	308.205953
K5b	146.926911	301.990384
K5c	79.955827	51.301570
K5d	64.532130	51.790501
K5-whole	526.058232	719.400449
```
