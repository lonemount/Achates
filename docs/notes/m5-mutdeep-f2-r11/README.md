# M5-mutdeep-f2, round 11's probes (architect, 2026-10-12)

Decision "M5-mutdeep-f2, round 11's form" in `docs/decisions.md`. Each probe ran once, in the foreground, in the agent image, on this
branch's code (`6728c6ec`) and install, in a clean environment (`env -i`, the JDK's `bin` and `/usr/local/bin:/usr/bin:/bin`), at host
load 2.1 to 2.6. None writes `ACHATES_CACHE`'s store, starts Gradle or builds Lean; each writes only under a new temporary directory.

| probe | what it shows | how to run it (from the worktree's root) | time | record |
|---|---|---|---|---|
| P27 `p27.sh` | item 1 (a): the tier's own lines, read from `scripts/gate.sh`'s own functions (sourced as `scripts/measure-changes.sh` sources them; every called function found by rule and replaced by one that prints its line, one with no stand-in stops the listing; a scratch working directory whose `bin/achates` refuses every call), for t0, gate, deep and the affected deep route, each listed twice with two dates (the deep near-miss is fresh-seeded) | `bash docs/notes/m5-mutdeep-f2-r11/p27.sh .` | 0.3 s | `p27.out` (exit 0) |
| P28 `Kinds11.java` | items 1 (b) and (e), and 3: by RunCatalog's own `parse`, `select`, `suitesOf`, `controlKind` and `conformanceProfiles`, the control kinds and mutant suite forms of `--targets all` at quick and deep (with the first entry of each form), of the acceptance's proposed deep line (`--targets runtime,structure,lift --only rt-ishl-mask6,ir-swap-arms,lift-icmp-operands-swapped`) and of its quick lines together; both have every kind that keeps results | `d=$(mktemp -d); javac -nowarn -d "$d" mutation/RunCatalog.java; javac -cp "$d" -d "$d" docs/notes/m5-mutdeep-f2-r11/Kinds11.java; java -cp "$d" Kinds11 .` | 10 s | `p28.out` (exit 0) |
| P29 `select11.py` | item 1 (d): F by its rule from the CLI's listing (every field classed, unknown fields stop it; kinds by class; a computed cover with the pack and waiting rules), and the rule's self-test; round 10's `F` lacks 47 kinds | `ACHATES_CACHE=$(mktemp -d) ACHATES_NO_REBUILD=1 bin/achates fixtures list --json > <listing>; python3 docs/notes/m5-mutdeep-f2-r11/select11.py <listing>; ... --self-test; ... --check docs/notes/m5-mutdeep-f2-r10/selection.txt` | 1 s (and 1.5 s for the listing) | `p29.out`, `selection.txt` (24 fixtures) |
| P30 `p30.sh`, `KeepCode11.java` | item 2 (b): K (c)'s keep code, the set M found by rule in the CLI's bytecode (`EvidenceJudge`'s `run`, `read`, `write`), compared instruction by instruction: `main`'s sources against this branch's, compiled alike, the same; the install against itself, the same; round 10's B8 (a witness that did not finish kept) caught at `run`; a plant of a judgement's words outside M passes | `bash docs/notes/m5-mutdeep-f2-r11/p30.sh` | 41 s | `p30.out` (exit 0) |

None of these is K (d). K (d) is the builder's script (the decision, item 7), after round 11. P27's output names no tool of the
toolchain: lines that are not the CLI's or a script's are counted, not printed. P30 uses the reviewer's `Plant10.java`
(`tests/fixtures/review/M5-mutdeep-f2/tools/`) for its two plants.
