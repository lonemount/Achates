# M5-mutdeep-f2: Ψ under the sixteenth note

Builder, 2026-10-14, resumed 244fea9b. The earlier attempt and its failed
checkpoint remain records. This component starts from the committed head
and implements the fifteenth note as the sixteenth note reads it.

NativeTrace keeps canonical's existing final stat in Walk, carried by
Pending. An absent or unknown walk, and openat2 with a resolve, retain no
object. At a successful open's end, link reads the descriptor's stat and
string, including Y1's comparison where applicable, before record reads
its second stat. Both stats must reach one object D. On the tracer's
procfs D is tied to the entry by its Π1 name, walked with Π1's rules.
Elsewhere it is tied by device and inode to the retained entry object,
or to the object at the walk's path at the end when none was retained.
The string walk names the row; an absent rest in it never means that
the descriptor is gone. No diagnostic or new row format is introduced.

When identity is not established the row keeps the call's argument,
entry walk's path, flags and result. ENOENT from a descriptor stat or
readlink gives unknown while its fd directory exists; other disagreement
gives unnamed, as does a gone descriptor whose walk was unnamed. Π2's
rowType reads the fallback path even when the entry used a literal.
EACCES and a missing held task's fd directory still stop. The directory
check applies only to an established descriptor. TraceKinds and TestReads
count unknown separately, without adding a comparison field or changing
their classification rules or rule order.

The existing Y checks change only where the sixteenth note names them:
y13 requires one successful O_TMPFILE row at its directory, unnamed,
and a complete record. Each successful unnamed open of y10, y11, y12
and y14 requires exactly /proc/<row pid>/fd/<result>. The other assertions,
including p2 and the refused, exec and listing rows, remain unchanged.

Cases and their kinds (third note, item 6): ψ1, ψ2, ψ3 and ψ5 are module
stand-ins under the built tracer, using only private files and declared
mutation sources. ψ4 is a module judge-row stand-in. ψ1's observer closes
the just-returned marker number; ψ2 substitutes another file and a pipe.
Both use the approved 200 opens, a readiness handshake and -Xint, with
the descriptor printed by the stand-in and checked against every row.
ψ2 and ψ5 start nothing under an outer tracer, by TracerPid. ψ3 covers
created, literal, procfs, directory, ptmx and no-follow opens, with no
unknown row. ψ5 covers successful RESOLVE_BENEATH and RESOLVE_IN_ROOT
opens. ψ4 checks the existing least-favourable rules, including the
handle table with and without directories, and separate unknown counts.
Every compile has absolute class/source/output paths and every process
start names its working directory (Θ1/Θ2).

The required component T0 runs before its own commit. Forced I6 and the
standalone self-test follow that commit. No T series is repeated here.
P37 resumes from its start in a fresh /var/tmp scratch afterwards; the
earlier P27, R/A selection, K0 and T-series records stand. Ψ4 remains
the person's question and no helper change is built for it.

The first development T0 failed two assertions of this change: the exact
descriptor check accidentally covered execveat and getdents64, whose
results are not open descriptors. Its log and XML are retained, never
called a tracer failure or a module measurement. The check is restricted
to successful opens, and the prior y11 exec check is preserved verbatim.
A final code review also made the fallback's Π2 rowType unconditional
with respect to the entry walk's literal flag. The final tree is checked
again before the component commit; neither development run substitutes
for that check.

Final-tree foreground T0 PASS W129.4/C201.8/f1.00/Q4/S240.0, every step
ok. The two earlier development T0 failures are W130.5/C202.2 and
W128.5/C200.1: the first applied the exact check to exec/listing results;
the second had not yet restored y11's original exec branch. These are
T0 checks, not reported module measurements. Complete logs and tables
are in domain-data/psi16/ and docs/runs/M5.md. The normal hook follows,
with this container's ACHATES_CACHE unchanged; no load wait or bypass.

Component committed as ab7f31de. Forced I6 then passes on that commit:
454 fast tests and 16 gate-tagged tests, zero failures/errors/skips.
Install W2.205 s; forced tests W159.909 s; combined container CPU
244.025133 s. These are measurements, with a fresh scratch store and
the lower layer unset, never a tier-budget claim. The exact invocations,
logs, bash timings, cgroup readings and XML are retained under psi16/.
Standalone self-test PASS W16.620 s, user/sys42.196/2.241 s, container
CPU44.495622 s, on its own fresh scratch store with no lower. Its final
line is all checks pass. No T series was repeated.
