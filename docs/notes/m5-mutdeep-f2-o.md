# M5-mutdeep-f2: O1–O4 (builder, 2026-10-14)

Continued from the architect's fifth note to the fourth amendment, after
`f1acd332`. Changes stay in mutation/ and frontend/cli/src/test.

O1: TestReads takes its record's real parent as the owner's scratch. Every
worker descendant's real path at or beneath it is `red-T-own`, before
handle, directory, declared-input, store or host classification. The shell
driver resolves its parent and refuses a parent outside `/var/tmp/` before
creating anything or discovering/running Java or Lean.

O2: NativeTrace writes retained-copy metadata only to its owner record.
TraceRecord has two explicit entry points: verifyDelegations for an owner,
using measured copies, and verifyNested for a delegated record, using each
nested record's live path. Both compare complete ordered rows, including
repetitions, and require the nested record's end. A delegated record with
a copy row stops and names that record. The three-level case chooses by
its own TracerPid: only top.trace at zero uses owner reading and checks
its copies against originals. Its other records, and every record under
T, use nested reading. The acknowledged case under T uses it too.

O3: Membership goes to the owner and Delegation.enclosing alone. The
reader requires a preceding marker for the tree in the same record;
an unmarked membership names its record and row and stops.

O4: The self-test creates traces/ beside owner/. Check commands receive
no path to it through their working directory or environment. The
missing-input TraceKinds case receives an absent stand-in for --traces.
Only the untraced judge receives the evidence directory as --traces.
TraceKinds decides `trace-evidence` before every other kind and always
reds it. The self-test removes its directory only after judgments.

The six added cases are exactly the fifth note's named module cases:
owner scratch and same-named outside files; /tmp parent refusal with no
file made; trace evidence under every check's table; copy metadata in a
delegated stand-in; a live nested record missing one row; membership of
an unmarked tree. Existing three-level and acknowledgment cases exercise
the changed reader selection; original assertions remain.

Measurements are in m5-mutdeep-f2-domain-data/j10-O/. I6 is installDist
followed by gateTest --rerun and test --rerun, with a new private store
and no lower environment. It passes 371 fast + 16 gate-tagged tests with
zero failures/errors/skips: install W2.240 s, forced run W146.815 s;
whole-container CPU envelope 212.130954 s. The final delegated-copy
reader assertion was added during the gate-tagged portion before the
fast reader cases. Standalone self-test passes W16.062/U40.322/S2.181 s.

Development base T: Gradle exit 0, T exit 1, W164.627/U213.734/S22.410 s;
41 delegations and 41 verified copies (4,435,237 bytes). No worker open
reaches T's scratch. Its only red rows are 3,706 store rows and 166
checkout probes: 164 bin/ probes and two Kotlin working-directory
probes. This records T5/T6's halves before R2. There is no red-other or
red-T-own. Both models agree. The retained record, model and copies have
SHA-256s in base-T-artifacts.sha256; the scratch remains in place.

A final crash-table argument correction was made during that development
T run: its --traces stand-in must not give a check the evidence path.
The next base T will be on the committed final bytes, before T1 and the
two other plants. No R2 byte, plant, changed build file, trusted/fixture/
hashed/M/governance/gate-script change, acceptance, gate or review request.

## Final base T: mandatory stop before T1/R2

O1–O4 were committed at `83367aae`; component T0 PASS W91.1/180 s,
C/f135.2/240 CPU s, Q4/f1.00, and ordinary hook T0 PASS W4.3/C5.0.
The tree was clean before the next command. No plant has been made.

The one final base T on that committed tree used a new private store
and parent, retained at `/var/tmp/m5-f2-o-plants.vYQOy9tk/`:

- parent: `base/`; T's own new scratch: `base/T.z4h5ZVPy`;
- W48.305/U5.957/S3.838 s; raw whole-container CPU 68.512420 s (the
  existing Gradle daemon is included by the cgroup measurement);
- installDist and compileTestJava are up to date, then gateTest starts;
- `STOP: native trace: java.nio.file.AccessDeniedException: /proc/66365/fd/3`;
- T rejects the incomplete record: `STOP: T: java.io.IOException: trace
  has no end row`; command exit 2, T exit 2. No module result is claimed.

The 125,773-line owner record and its Gradle log are kept compressed in
`m5-mutdeep-f2-domain-data/j10-O/final-base/`, with SHA-256s. Its exact
output, timing and cgroup samples are uncompressed; the original scratch
is retained. Last complete rows for PID 66365 and its decoded command
are kept separately. It is worker 55460's descendant:
`bash /tmp/junit-18415790864151426601/main ex.Q#q(II)I`.
The last complete open is that script, flags 0, returned descriptor 3,
regular-file. The command is RunCommandTest's stand-in; that gate-tagged
class exercises 100 ms and 300 ms timeouts and subprocess termination.
The failed event is not a completed row, so its target cannot be read
from this record. A relation to termination is an inference, not proved.

The fourth note's V4 requires event-time attributes through a successful
call's returned descriptor and stops on a read failure. The task's required
final base T must finish with only J8's pre-R2 red classes. It does not,
so the user's stop rule applies. The exact question is under STATUS's
Needs a human, to the architect: how does V4 handle a denied proc-descriptor
attributes read while judging timed/terminated worker descendants?

No retry, post-run stat, omitted row, invented type, longer timeout,
changed test or weaker comparison was chosen. T1, V2's append plant,
O1's copy-read plant, R2, J3/S10/post-R2 plants, item 14's completion,
items 15–19 and every ordered acceptance/gate/review step remain pending.
No Done or review request, and no push. Required final T0 and the ordinary
hook follow on the whole recorded checkpoint.

Final foreground T0 PASS W4.2/180 s, C/f4.9/240 CPU s, Q4/f1.00.
Its printed output is retained whole in final-base/checkpoint-t0.log and
in docs/runs/M5.md. Its memoized Gradle row is not a module measurement.
Artifact SHA-256 checks pass. The ordinary commit hook follows; no host
load wait or bypass.
