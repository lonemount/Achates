# M5-mutdeep-f7 — defer the whole deep route's mutation row

2026-10-11, builder, base `ef648c1a`. The specification is the follow-up
M5-mutdeep-f7 in `git show M5-mutdeep-f2:plan/M5-tasks.md` and decision
"M5-mutdeep-f2, round 6's form", item 10, on that branch. The follow-up
explicitly allows empty as well as unset, and leaves the affected route
unchanged whatever the switch says.

`tier_deep` resolves the affected selection first. On the whole route it
rejects any nonempty setting other than `later` with exit 2 before calling
`tier_gate`. A failed affected-base lookup falls back to that whole-route
validation. The mutation row alone becomes `skipped (LATER)` for `later`.
The gate portion, review proofs, suites, counts, profiles and commands stay
the same. No trusted component, fixture, budget, cap or result key changes.

Acceptance: `bash scripts/gate.sh --self-test` exits 0, **261/261 checks**,
including six route checks: unset whole and affected, whole `later`, empty
whole, invalid whole (exact diagnostic only, exit 2), and equality of the
entire affected output with empty, `later` and invalid settings. The whole
`later` comparison checks every line with a fixed stand-in seed; the gate
portion and review step have markers so their unexpected execution is visible.
Bash timing: W113.986 s, U70.222 s, S23.072 s. An initial timing wrapper could
not start because `/usr/bin/time` is absent (exit 127); it ran no self-test.
The recorded run uses Bash's `time`.

There is no separate deep dry-list CLI. Sourcing `scripts/gate.sh` and replacing
`tier_gate`, `review_deep`, `step`, `skip` and `date` with printing stand-ins
lists the real `tier_deep` function without running a tier:

```text
gate portion (listed only)
review deep (listed only)
gradle deepTest (tag deep) step deep_all_modules
conformance --profile deep step bin/achates conformance --ops all --profile deep
diff --profile deep, fixtures + generated step bin/achates diff --method all --profile deep
generator at scale (9999 programs, fresh seed) step bash scripts/gen-step.sh
near-miss suite (50 programs, fresh seed) step bin/achates near-miss --seed 1234567890 --count 50 --out build/near-miss-deep
mutation analysis skipped (LATER)
real-world corpora skipped (M7)
proof regression (make proofs) skipped (M8)
```

`bash -n scripts/gate.sh`, `git diff --check` and `make help` pass.
No `make deep` invocation. On implementation `b6775ff5`, the single foreground
gate passes with exit 0: all 105 checks and 83 review sets ok, W612.7/1800 s,
C/f1483.0/2400 CPU s, Q4/1, f1.00. No cap failure, cancellation or limit end;
no rerun. The full table, probes, suite output and timings are in
`docs/runs/M5.md`, "M5-mutdeep-f7 — defer the whole deep mutation row".
