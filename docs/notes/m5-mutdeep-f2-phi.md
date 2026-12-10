# M5-mutdeep-f2: Φ1–Φ4 implementation

Builder, 2026-10-14, resumed aad9d3a1. This component implements the
fourteenth note to the fourth amendment of the consolidated step-1 section.
It does not repeat item 14's T series at b2e7968c.

TraceRecord.handle is the shared register-flags rule: open or openat with
O_PATH; never openat2. TraceKinds reads it at the directory rule, after
process, evidence, unnamed, endpoint and shared-cache. The source-attempt
rule remains unchanged. Its output prints handles separately. TestReads
uses the same rule for N2-handle.

TraceRecord.read is removed. The scanner validates the same header, helper,
row fields, membership markers and closing row, with strict UTF-8 decoding.
Its Summary counts rows, lines and bytes, retains the end row and computes
the full record's SHA-256 from that read. Delegations and copies each scan
once. Verification scans the owner once, maintaining per-tree row counts
and SHA-256 in order. Each copy is scanned once, including its whole-byte
measurement. A row-count or digest difference starts a second streaming
comparison of owner membership-filtered rows against copy rows, reporting
the first differing position and both rows. A malformed copy alone needs
an extra byte pass to preserve V1's earlier byte-count/digest error; existing
V1/V2 assertions are retained.

TestReads streams its record in two passes: listing identities, then row
judgements. Both judges emit red rows immediately to their caller's sink
and retain only their count. Module cases collect their own emitted rows
where existing assertions need them; production readers do not. The
NativeTrace delegation poll reads its header and helper, then seeks to the
last line in a bounded tail. A partial line never acknowledges completion.

K0 writes each trace's red rows, per-kind distinct-path counts, separate
handle count, line count, end row and SHA-256 in its record directory, from
the judgement's one scan. A successful listing removes that trace only
after its listing, store walk and scratch scan have succeeded and their
records exist. A stopped listing compresses its trace. There is one live
trace at a time. No table, allowed kind or source-attempt assertion changes.

Cases and their kinds (third note, item 6):
- φ1/φ2/φ4: judged-row module stand-ins, including the external regular
  file, openat2, every earlier red place and the source-attempt rule.
- φ3: a module case under the built tracer, private stand-in files,
  handles and reopens through proc/self/fd, openat beneath a directory
  handle and execveat through a binary handle. Reopens retain the actual
  object's path and are judged at that place.
- φ5: a fixed-count module stand-in larger than a child JVM's 24 MiB heap
  (1,025 long-command rows), both judges with passing and red-row sinks,
  owner and nested verification, marker/copy scans and the delegation's
  shared acknowledgement reader. It changes no tier input count or budget.

Compile: the helper set compiles with Java 21 preview, an explicit absolute
empty class path and source path. Every new ProcessBuilder names its working
directory. Forced I6 and standalone self-test follow the component commit;
K0 then starts again in a new directory beneath /var/tmp. Remaining item 15,
items 16–19 and ordered acceptance are pending.

The φ5 case also starts real nested NativeTrace processes with 24 MiB
heaps and a long-command emitter. Its delegated trace exceeds that heap,
NativeTrace.delegate acknowledges it, and the small child streams and
verifies the result. Under T, the same case reads nested records while
present and leaves copy verification to T, following O2.

Component foreground T0 PASS twice, the second after adding the real
oversized delegation: W124.7/C193.5/S240.0 and W126.8/C196.7/S240.0,
Q4/f1.00. The second includes every named case. These are T0 checks, not
reported module measurements. Complete logs/tables are in phi/ and M5.md.
No gate, host-load wait, budget change or push. The normal hook follows.

On component commit 9bd16e6f, forced I6 PASS: 443 fast + 16 gate-tagged,
zero failures/errors/skips. Install W2.226 s, forced tests W156.658 s;
combined measured W158.884 s, container CPU237.169 s. The bash child
user/sys timings exclude Gradle daemon CPU; the cgroup envelope includes
it. The two invocations use a fresh /var/tmp scratch store with the lower
unset; no tier-budget claim. Raw logs, timings, cgroup readings and XML
are retained in phi/. The attempted /usr/bin/time wrapper was absent
(exit 127, before Gradle started), retained as measurement-launch/;
Bash's time records the actual canonical forced invocation.

Standalone self-test PASS W16.561 s, user/sys42.065/2.236 s, container
CPU44.386842 s, another fresh scratch store and no lower. Every traced
check judges zero differences and the final line is all checks pass.
K0 has restarted from its beginning on 9bd16e6f in new scratch;
its full record is tracked separately in k0-phi/. No new T series,
ordered acceptance, gate or review request is claimed by these runs.
