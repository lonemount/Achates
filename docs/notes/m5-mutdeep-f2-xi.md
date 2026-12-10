# M5-mutdeep-f2: Ξ's forced observations and blocking stand-ins

Builder, 2026-10-15, from 2295453a. Implements the eighteenth note to the
fourth amendment, and decision "M5-mutdeep-f2, step 1, a pass that requires
a race to happen". This component changes only the cases named there.

`NativeTraceProbe.psi-held-open` predicts the lowest free descriptor using
a reserved `/dev/null` open, warms the observer's foreign calls and byte
comparison, reports pid/tid/address/descriptor, starts the observer, and
opens the case's FIFO after its go line. The observer reads the link until
it names the FIFO, closes or replaces that number, and reports its act.
The driver checks the opener's sleeping syscall, holds every tracer task,
supplies the FIFO reader, reads the act, checks the same syscall at `t`,
and resumes without killing. The nested form holds the owner of a
delegating tracer. Each module case requires the whole record, exit 0,
one FIFO row, flags 65 and result k, the FIFO's own path and real path,
and exactly unknown (gone) or unnamed (file/pipe). The nested case also
checks the owner's delegated record and equal row.

The free races keep all 200 rows and their existing checks, and print
`psi-race <mode> changed <n>` without asserting on the count. The held
forms start nothing under T, by TracerPid; the free gone case still runs.

The byte watchdog's work awaits an unbounded latch, until byteWork's
finally interrupts it. ExtractionMemoTest's first item to start waits
for a second item under its 60 s limit, with the same assertion message.
RunCommandTest and P44 exec sleep infinity. K5's sleeper uses
Long.MAX_VALUE, and S's bounded loop count is 4611686018427387904.
Every other assertion, rule, guard, comparison and count is unchanged.

Development stand-ins in /var/tmp/m5-f2-xi-dev.Q8GwC1Qh complete all four
forms with exit 0. The opener is at t in syscall 257 with the reported
address and flags 0x41 in each. These are stand-in checks, not reported
CLI module measurements. The new four module cases also pass in T0's
ordinary test step (58 native-trace cases, zero failures). Initial T0
passes W136.2/C212.0/f1/Q4/S240; a final T0 follows the observer's explicit
warm-up addition. Full forced I6 and standalone self-test follow the
separate component commit; K5 runs next only in acceptance step 3's full K(d).

The sweep was read against raceclass.md section 3 and the eighteenth
note's member/nonmember/limit lists. Ξ3's limits and all nonmembers stay
as recorded. No tracer or judge change, no hashed nest, trusted code,
fixture, promise, catalog, budget or gate-script change. The session's
ACHATES_CACHE remains /cache/achates; own CLI probes use scratch stores.

Final foreground T0 on the actual component bytes passes: W133.3,
C208.0/f1/Q4/S240, every step ok. Its native-trace cases: 58, no failures.
Native log and selected FIFO rows are in domain-data/xi/; no stand-in
plant source or class is committed. The ordinary commit hook follows.
