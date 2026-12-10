# M5-mutdeep-f2: P3 bound setup repair

Builder, 2026-10-15, after 6f7da5ca.

Restored the archived KSteps/K5/K5Cases for development and connected
K5's fixture build to the repaired vector. New scratch, both installs
rebuilt by C13, sources restored before the case. The --out defect is
closed: fixture build starts and compiles P3, then rejects my P3 header:
`bound-range: bound '#1' holds one value; it needs at least two`.

The conformance command completes: W has 20 mismatches/60 rows and no
timeout, S has one model timeout/one row. The next differential command
exits 1 on the same invalid fixture, with no report; KRows correctly stops
on the incomplete report. An inspection-only Java 21 probe rereads the
complete retained conformance report successfully using unchanged KRows.
There is no reader defect and no comparison was changed.

Own setup repair: change the builder's P3 bound from 32..32 to 32..33.
Both shift counts exercise the unchanged rt-ishl-mask6 W. This completes
the plant's input syntax; it changes no approved row, rule, assertion,
guard, catalog, W or expected outcome. The approved K5 rule explicitly
repairs a plant that does not do its job, never its check. The operator's
standing clarification authorizes own setup repairs in a separate commit.

The failed setup run stays a record, not a base or a six-outcome pass.
Its script, checked source digests, commands, outputs, timings and the
report probe are in m5-mutdeep-f2-domain-data/k5-out-resume/.
The restored driver remains visible during T0 and the hook; no source
is moved, hidden or replaced for either. Only this small repair and its
record are staged for the repair commit. Next: the same named K5 case in
new /var/tmp scratch. Session ACHATES_CACHE unchanged, no host-load wait,
push, new T series or Ψ4 work.

Resolver.resolveBounds (frontend/fixture/.../Resolver.java:228) supplies the
single-value refusal. No fixture producer changes. Foreground T0 PASS
W126.4/C197.7/f1/Q4/S240, every step ok; the restored untracked driver
remained visible throughout. Complete output/table retained in
k5-out-resume/t0-bound-repair.log and docs/runs/M5.md.
