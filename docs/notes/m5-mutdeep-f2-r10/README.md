# M5-mutdeep-f2, round 10's probes (architect, 2026-10-12)

Decision "M5-mutdeep-f2, round 10's form" in `docs/decisions.md`. Each probe ran once, in the foreground, in the agent image, on this branch's
install (`46ee6d91`'s code), at host load 1.6 to 2.5. Neither writes `ACHATES_CACHE`'s store, starts Gradle or builds Lean.

| probe | what it shows | how to run it (from the worktree's root) | time | record |
|---|---|---|---|---|
| P25 `Provenance10.java` | item 3: the install's own, unchanged `Diff` gives every method whose error is its pack's `prepare` failure that failure's own message object (the first method of the unit, a later method, a unit of the same pack), and another object to an error made before the model (a malformed id, an array method with no shape) and to another failure with equal text; `LeanBuild.Failure` overrides no `getMessage`; no side is called | `java --class-path 'frontend/cli/build/install/achates/lib/*' docs/notes/m5-mutdeep-f2-r10/Provenance10.java` | 1 s | `p25.out` (exit 0) |
| P26 `p26.sh` | item 1 (c) and (d): K (d)'s selection `F` (`selection.txt`) meets its rule (`select10.py`, computed from `bin/achates fixtures list --json`: every compiler and evidence kind of the listing, a witness, ACCEPT and REJECT parts, a part of the listing's milestone, receivers, object, array and no parameters, bounds, a pack of two, every waiting fixture); K (d)'s light commands D1, D2 and D6 run on this install into a new private store and write `compile/`, `extract/`, `near-miss/` and the top | `bash docs/notes/m5-mutdeep-f2-r10/p26.sh` | 19 s | `p26.out` (exit 0) |

P26 is not K (d): it runs one install on one tree and compares nothing. K (d) is the builder's script (the decision, item 1 (g)).

The rule found an evidence kind that a search of the fixtures' headers had missed, `static-read`, which the listing derives; the public fixture
`ExSymExeTestClassFieldsTrue` joined `F` for it. `selection.txt` lists `F`, one path a line.
