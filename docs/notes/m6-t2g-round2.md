# M6-T2g: round 1 repairs, lane S2

2026-10-21, builder-trusted, nproc 4, cpuset `16-19`, CPU quota
`400000 100000`. Continued from reviewer record `f1280ff72` and the
rejection in `f408184bb`. The rule text is main's `docs/ir-spec.md`
2.6 (CP1–CP4, "One reading", "Held and not claimed", P2k and
"Stops and their order"), unchanged from this branch's copy at main
`068797b70`. Implements PLAN sections 3 and 6. The person's continuation
brief runs no gate on S2: lane T's gate precedes round 2.

## APIs and the two repairs

Re-read [JVMS 21, 4.2.1 and 4.2.2](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.2.1):
internal names use `/` between nonempty unqualified names; those names
exclude `.`, `;`, `[` and `/`. A backslash remains literal. Therefore
mapping a path to a binary name by replacing `/` with `.` is injective
only for valid lookup paths. In particular, `p/q.A.class` cannot be
looked up as `p.q.A`: that request names `p/q/A.class`.

**F2:** `PathIndex.add` retains every inspected entry for P2k, but adds
one to the first-hit map only if the existing `classPath` predicate
establishes a binary lookup path. A descriptor or non-magic file at a
path containing a dotted or empty component claims no binary name.
A descriptor at exactly `p/q/A.class` still blocks later hits for
`p.q.A`, as the JVM does. The descriptor exception to CP4 is retained.
No parse or CP/P2k check is skipped or reordered.

Re-read [Files, Java 21](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/nio/file/Files.html#readAllBytes(java.nio.file.Path)):
`readAllBytes` throws checked `IOException` on a read error and closes
the file on failure. `size` can also fail with checked I/O; file kind
alone establishes no successful read.

**F3:** the preliminary pin comparison reads candidate bytes through
`pinBytes`. A checked I/O failure supplies no matching bytes. Ordered
element inspection still reads that element and reports its failure
when reached, while an earlier stop wins. A later readable pin is still
recognized, so P2k applies to earlier elements. Loading/checking the
install's own pin remains outside this comparison's catch. Runtime and
VM errors are not caught here. The catch census gains exactly the
`PathIndex.java pinBytes IOException` site, classified as a closed
comparison answer followed by ordered inspection; its comparison and
all existing entries stay unchanged.

**F1:** already closed by round 1. Its repair is builder `bf70b0816`
(CF3's java-patch rebased onto `PathIndex.inspect` and the unchanged
`World` deferral), then reviewer `5b2ca76b2`, recorded in `c34acc536`
(the measured pins). This continuation changes neither the patch nor
its entry, review set, pin or comparison.

## Module tests

Four new `ClassPathRulesTest` tests pin the repairs:

- Dotted components at `p/q.A.class`, `p.q/A.class` and `p.q.A.class`,
  each as descriptor and empty non-magic file, in a directory, a jar
  and a preceding element. Index lookup and the isolated JVM retain
  `p/q/A.class` and its value. Jar entries with leading or repeated
  `/` components exercise paths that filesystem `Path` would normalize.
- A descriptor at the exact lookup path still wins: the index supplies
  its bytes, declares no class, and the JVM throws `NoClassDefFoundError`.
- A versioned dotted-path descriptor cannot hide an empty versioned
  class: the real lookup supplies the empty bytes and CF3 stops.
- Unreadable files of pin size and pin size plus one: an earlier CP4
  or P2k stop wins, while an unreadable first element remains an I/O
  failure. POSIX permissions are restored in `finally`; the test first
  establishes that the file read throws `AccessDeniedException` here.

The reviewer's independent set supplies the subclass/CHA/false-leaf
examples. No verdict fixture is missing for these findings.

## Validation and golden inventory

All commands ran in the foreground, sequentially, at the fixed lane
resources. No gate or affected deep ran on S2.

| Command | Result | Wall seconds |
|---|---|---:|
| `./gradlew -q :frontend:lift:test :frontend:cli:test` | PASS; lift 677 ordinary + 27 gate-tagged, CLI 535 ordinary + 43 gate-tagged; no failures/errors/skips | 603.444 |
| `bin/achates fixtures build --out build/fixtures` | PASS; 2,043 built, 89 waiting parts, 0 errors; 1,863 compile results from the store | 5.595 |
| `bin/achates fixtures golden` | PASS; 1,956 IR documents, 1,956 manifests, 10,108 Lean modules all equal; none missing | 14.555 |
| `git apply --check` on each `mutation/patches/*.patch` | PASS; all 103 patches, including F1's repaired CF3 patch | 0.140 |
| `bash tests/fixtures/review/M6-T2g/run.sh .` | PASS; 0 failures; every F2 form and both F3 sizes pass, neither skipped | 10.810 |

Native-trace passed 60/60 (80.354 s), with no additional M6-flake3
occurrence. The full module command also runs the deliberate timeout
tests; its intentional waits are not native-trace stops. The review
set's own CPU was 25.320 s; load at its start/end was 12.71/15.12
(1-minute). Every form keeps the subclass in the document and refuses
`call`/`get` as its base does, or retains the versioned CF3 stop;
both F3 sizes report the first element's CP4 line.

**Golden comparison with main `068797b70`:** all 15,976 tracked files
under `tests/fixtures/expected/` are identical, with no added or removed
file. `lean/ProofRegression/` has no tracked file and no difference.
No fixture golden needs or receives a change. The sole module snapshot
changed here is `frontend/lift/src/test/resources/catch-census.txt`:
one entry for the new `pinBytes` checked-I/O catch, named above; every
old entry and the complete-list comparison remain unchanged.
All earlier reviewer pins are retained as committed; neither
`tests/fixtures/review/` nor `mutation/patches/` differs from the
starting HEAD of this continuation.

Full command logs, wall/load records, XML counts, the main comparison
and all 103 named patch checks are under `build/m6-t2g-round2/`.
Gradle uses a daemon; the recorder's process-only CPU field excludes
that daemon and is not a tier CPU measurement. Wall timings above
are elapsed command times. The normal T0 hook supplies its own tier
measurement. The required root command and commit checks follow.

Before the repair commit, after the final STATUS edit, the required
foreground `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`
passed, exit 0, W317.883 s. No native-trace stop; 1-minute load
17.66 at the start, 11.12 at the end. No build file changed.

Explicit foreground `make t0` before the repair commit passed, exit 0,
`total ok`: W39.3/180 s, C65.4/f2.18 = 29.9/240 CPU s, Q4/1.
Smoke differential: 4,221/4,221 methods pass, 190,569 rows, zero
mismatches/timeouts/crashes. All fixture goldens remain equal. The
ordinary, unmodified commit hook enforces T0 again.

## Committed repair and round-2 handoff

Repair commit `e2d3bd73a` holds F2 and F3, their four module tests,
the new catch-census entry and these notes. Its normal hook's T0
passed: W22.9/180 s, C41.8/f1.97 = 21.1/240 CPU s, Q4/1.
No limit end, failed check or native-trace stop occurred.

The record-only follow-up changes STATUS and the review request,
retains round 1 verbatim after its former first two lines (the rejected
disposition is restated above it), and names each finding's repair
commit. STATUS stays in Tasks in progress with the person's exact
handoff line: `M6-T2g · round 1's findings repaired; the gate on lane T,
then round 2`. The previous gate predates the repair; it is not a gate
on this code. Lane T's gate, then round 2, then the planned affected
deep/merge handoff remain. No gate or affected deep is run here.

After the follow-up's STATUS edit, the required foreground root Gradle
command passed again, exit 0, W0.922 s (up to date), with no
native-trace stop. The follow-up uses the ordinary T0 hook again.
