# M5-mutdeep-f2: S6 meets the Codex session's home state

Builder, 2026-10-15. STOPPED; not Done. No gate or review request.

## Passing work

Δ1/Δ2 is cff47102, changing RunCatalog.java alone. Every unpatched plant
reads back its module jar through ZipFile and compares names/uncompressed
bytes with shared/cli's module; duplicate names also stop it. The javac
list gains only -g. Private-jar self-test cases cover equality, a byte
difference, an entry in one jar only, and duplicate names in either jar.
No MC2 comparison, key, guard, catalog, trusted byte or fixture changed.

Forced I6 on 05f5b123 passes 474 fast and 17 gate tests, no failure,
error or skip. Install W2.246, forced tests W263.306; combined container
CPU258.473412. Standalone self-test passes W16.787/C44.884947.

The retained PhaseCosts helper listed only names and types. The current
brief explicitly requires sizes and times too. Its output-only repair
is isolated at d7103325, with one line under Tasks in progress, under
the operator's standing clarification. It adds size and last-modified
time to the same sorted, no-follow listing, keeping the same exclusions.
All calls, options, initialization, stores and checks stay unchanged.
The older helper and its 8fa6052d records remain untouched.

The whole helper runs at d7103325 in new scratch
/var/tmp/m5-f2-delta-costs.TpSeMayO, with its own new store. Snapshot,
jar read, every cold root, C8, fixture build and plant preparation pass.
Both stock MC2 calls pass every row and key-presence check:

| call | wall s | container CPU s |
|---|---:|---:|
| runtime/rewrite | 979.762557 | 3619.677712 |
| Java-patch | 532.550216 | 1970.146352 |

The former extraction-key stop is resolved. Whole helper W1614.146,
user4594.790/system1265.997, container CPU5870.265907. Its printed
`item 18 measurements PASS` is the helper's outcome; S6's separately
required listing equality below does not pass.

## The S6 difference

Round 6's form, item 5(b), requires the passwd-home listing's names,
sizes and times equal before and after MC2. Round 7's N36 excludes the
session's .claude.json and .claude/, or measures where no session runs.
The current brief repeats those exclusions. No text excludes .codex.

The same six entries, types and sizes occur in both lists. Only the
4096-byte .codex directory's last-modified time differs:

| before | after |
|---|---|
| 2026-10-15T06:22:25.968592762Z | 2026-10-15T06:47:26.055371964Z |

The measurement ends at 06:47:58 UTC. A later read-only stat records
the same directory's time moving after the helper ended. The active
Codex runtime is the likely writer (inference); no trace establishes
the writer. No file-content change is claimed from directory metadata.
The exact comparison fails irrespective of that attribution.

An exclusion of .codex would change this comparison. None was added.
No JVM argument, account/home change, rerun or new measurement was used
to evade it. The requested disposition is under Needs a human in STATUS:
the permitted S6 procedure for the active Codex session's own state.

## The prematurely started short check

After the helper returned, the builder retained the home diff but started
the short table-C patch check before reading S6's equality requirement
again. That was a sequencing mistake. The selector was the first Java
patch of each component, derived from the catalog: lift-drop-check-index,
own-off-alias-store-params-borrowed, emit-tuple-drop-this and
ir-reader-long-const-wraps-32. It used a new /var/tmp scratch and store.

On recognizing the requirement, the builder stopped its whole process
group with SIGTERM. The tool reports shell exit 143; no final CLI exit
or completed patch result is claimed. The group was confirmed gone
before T0. Its words, partial streams, start/cancellation readings and
reason remain records. The check is incomplete, not a passing run.

No new T/S series ran. Temporary T sources were prepared outside the
checkout but never installed or executed; none is committed. K(a)--(d),
the overlay/mutation acceptance, gate, route comparison and review request
remain pending. Ψ4 is unchanged and informational. Earlier records stand.

## Retained evidence and case kinds

domain-data/delta-checkpoint/ holds the native I6 reports/XML, self-test,
whole helper's output/timings/source digests, exact home lists/diff,
stand-in environment listing and incomplete short-check record. Digests
are checked. No private store, patched source or mutant jar is committed.
Five native closing-record streams keep their required empty final TSV
field in gzip files; decompression is checked against their raw SHA-256.
No protocol byte is trimmed to satisfy whitespace checking.

The new Δ cases are self-test stand-ins over private jars, as the
nineteenth note requests. They add no undeclared checkout input. The
helper is item 18's external measurement, outside Gradle and the CLI jar.
The S6 comparison is an external before/after measurement, with no new
exception or decision made by the builder.

The final source tree still has cff47102's production bytes. T0 and the
ordinary hook run on this actual tree plus records; no source is hidden,
reverted for a hook, or restored after a check. The session's ACHATES_CACHE
stays /cache/achates. No host-load wait or push.

Final foreground T0 passes W4.7/C5.6/f1/Q4/S240, all steps ok. Its whole
printed table is retained in docs/runs/M5.md. The normal hook follows.
The cancelled short check's observed span is W108.115977/C311.259264,
from its start through confirmed termination, not a completed measurement.
