# M5-T10a: the gate's own bookkeeping

Builder, 2026-10-09, branch `M5-T10a`, base `d6656346`. Implements M5-T10a
from `git show M5-T7d:plan/M5-tasks.md`, decision "M5-T7d and M5-T10, the
redesign" and `docs/notes/m5-t7d-t10-redesign.md` on that branch. No keys,
declaration grammar, comparison, cap, probe, share, budget or limit change.

## Changes and API observations

`MEMO_FILES` is the immutable path/content snapshot of a tier. Its paths,
including `gone` entries, are indexed once by exact file, file-or-directory,
and dot prefix. The prefix query is the parser's golden stem followed by a
dot; an unrelated stem suffix is not a match. Ordinary path validation uses
Bash associative arrays. An escaped selector still passes through `awk -v`
to retain the original escape interpretation and warnings, then uses the
table. A NUL cannot occur in a checkout filename and is rejected by that query.

`reads_prepare` runs in the calling shell and retains entries, error text and
status for each set. Command substitutions inherit that result, so validation
and hashing cannot parse twice. The cache resets with each tier and each changed
snapshot or working directory. `install_prepare` computes the existing install
key in the caller before any client reads it; synthetic calls outside a tier
still compute the original function normally.

Bash `read -t 0.2` on a read/write FIFO with no supplied data blocks until its
timeout without EOF. The queue lazily opens one descriptor, uses builtins to
inspect slots and dependencies, and closes it during cleanup. Slot hashes are
computed on first use, outside subsequent polls. All failure and dependency
checks remain in those loops.

Key selection also indexes exact selections, traverses each file's ancestors,
and looks up prefixes at the declared prefix lengths. It preserves input order
and emits each matching line once, without scanning every selection for each file.

Linux `/proc/<pid>/stat` fields 14/15 are user/system clock ticks, fields 16/17
are waited-for child CPU (the Gradle test workers), and field 22
is the start time. The supervisor identifies an adopted daemon by the exact
NUL-separated argument `org.gradle.launcher.daemon.bootstrap.GradleDaemon` and
keys its readings by PID and start time. It retains the maximum ticks through
exit, takes another reading before cleanup reaps it, and converts ticks with
libc `sysconf(_SC_CLK_TCK)` (Linux selector 2). These processes are outside the
step clients' waited-for child CPU. The pre-existing-process and detached-child
checks still use the original cleanup and judgement. Missing accounting does
not fail a tier.

The shell row is a residual, not an independent shell timer: whole-container C
less the unrounded reported step CPU and adopted-daemon CPU. It includes the
supervisor and other unreported work, and excludes completed probes just as C
does. Neither accounting row is read by a judgement or a memo.

## Baseline and acceptance

The redesign's measurement of M5-T3's merge gate is 178 CPU seconds for review
bookkeeping: 111.7 for `review_tree` and 66.3 for the duplicate `reads_parse`.
That is the comparison target, not a new budget. Its total C was 2,594.3 CPU s,
and 465.5 CPU s were outside the old rows.

The equality self-test uses the actual functions read from `main` at invocation,
on one common path/content snapshot. It compares every set's key, entries,
diagnostics and status byte for byte and covers every parser branch with
planted declarations outside the fixture tree. Instrumentation checks one parse
per declaration, one path table and one install key. Bash `time` measures the
old and new bookkeeping on that same snapshot.

The first fixed equality run passed on 69 real sets, 56 planted declarations
and absent reads, against `d6656346264c76a26f6aedfbac811a22d9bc6449`:
before W 547.358 s, U 161.263 s, S 47.073 s (208.336 CPU s);
after W 122.032 s, U 56.574 s, S 12.197 s (68.771 CPU s).
This exposed the remaining quadratic selection scan, subsequently indexed.
Final equality, after indexing selections: 69 real sets, 56 planted declarations
and absent reads all equal `main` `c6e77bcefa453486833df1b68276172fa9ffdba1`
byte for byte, with counters confirming one parse per declaration, one path table
and one install key. Before W 370.718 s, U 161.588 s, S 47.535 s (209.123 CPU s);
after W 177.162 s, U 59.900 s, S 12.031 s (71.931 CPU s): 137.192 CPU s less.
This is a measured 65.6% reduction, rather than the redesign's estimated
175-second saving. The benchmark includes planted declarations and legacy
undeclared-set keys. The gate self-test also passes, including the unchanged
concurrency assertion and every supervisor check.

The gate table and measured shell residual follow below, with T1 output in
`docs/runs/M5.md`.

The single foreground gate on `a640915d` reached its unchanged wall limit:
W 1806.2 s against L 1800 s, exit 2. Host load 36.05 at start, peak 105.91,
60.13 at end; saved probe factors 1.000–1.114. All completed checks passed,
no completed review exceeded its cap, and snapshots show reviews advancing.
The busy-host wall-limit run is retained under AGENTS.md, without a rerun.
Completion files, cancellations, memo hits and unstarted steps are recorded
in `docs/runs/M5.md`, "M5-T10a — single foreground gate".

The supervisor ended Bash before a final table; C and both accounting rows
are unavailable in this full gate. Consequently the requested gate residual's
comparison with 178 CPU seconds is still unmeasured. No estimate is substituted.
The final-source T0 table has both rows: daemon 0.0 s and shell residual 5.9 s
(C 11.8 s); the implementation commit hook reports 0.0 s and 5.4 s (C 11.3 s).
The integrated supervisor self-test also verifies nonzero adopted-daemon CPU
using raw readings. Reviewer/merge validation should retain a completed gate's
two rows for the full-tier comparison.
