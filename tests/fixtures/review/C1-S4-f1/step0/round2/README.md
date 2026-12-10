# C1-S4-f1, step 0, round 2 — the resolution's item 1 (reviewer, 2026-10-20)

Probes of decision "C1-S4-f1, a call site whose owner names no class", item 1 (O3's third bullet replaced: a lookup of a call
owner through the weave's hierarchy loader that ends in `ClassNotFoundException` or a `LinkageError` opens no token and leaves
the site as `main`'s weave does; any other throwable refuses the weave), and of M6-G6 (O1's sharper form), on branch
`C1-S4-f1` with `main` merged (`68a4bea1`, `fc6385d0`). Not a gate set: no `run.sh`, and no file here carries the
`// achates-fixture` marker (`probe2.sh` adds it to the copy it makes in a scratch root). The verdict is
`docs/reviews/C1-S4-f1.md`, "Step 0, round 2": **rejected (round 2)**, F1 and F2.

| File | What |
|---|---|
| `variants.sh <repo> <scratch>` | four builds of `achates.evidence`: `main`'s weave; the branch's (round 1: an unresolved owner refuses); `item1` (the branch's, with the catch of `Weave.platformOwner` returning false: item 1); `layer` (item 1, and a boot or platform owner counts only in a module of the boot layer: one candidate repair of F1, a sketch to measure its cost, not a design) |
| `tools/Late.java` | class files written with ASM; `MonitorRun.run`, the call `EvidenceJudge` makes in the CLI's own process, run once or twice in one JVM. `lookup`: question 1's names through the hierarchy loader, the platform loader alone and the run's loader, before and after this JVM makes two proxies. `L0` to `L3r`, `V`: a site naming `jdk/proxy1/$Proxy0`. `P`: fixture code calling the tool's `Probe`. `M0` to `M2`: a site of `missing/Owner` beside an equal-path `System.arraycopy` |
| `tools/Sweep2.java` | question 4 on a fresh build of this tree: every call site the weave looks up, by item 1's outcome; the fixtures with sites of no token and whether they run a witness; hierarchy against platform loader; boot or platform owners outside the boot layer |
| `harness.sh <repo> <scratch>` | `variants.sh`, every `Late.java` case under every build, the fixture build (the shared store read below, written nowhere but the scratch), `Sweep2.java`; about 40 s of CPU |
| `probes/SameLine.java`, `probe2.sh <repo> <scratch>` | M6-G6: two JDK calls on one line, and a second method on the line a reason names, judged by the branch's installed `achates` on a scratch root (round 1's recipe), with the checker's manifests and `javap`'s line tables |
| `records/late.txt`, `records/sweep2.txt`, `records/sameline.txt` | the outputs |

**To run again:** `tests/fixtures/review/C1-S4-f1/step0/round2/harness.sh . build/<fresh dir>` and
`tests/fixtures/review/C1-S4-f1/step0/round2/probe2.sh . build/<fresh dir>` (the installed CLI; `rm -rf` is not needed, use a
fresh directory each time).

**What the records show** (javac and ECJ agree in `sameline.txt`):
- `L1`, `L2`: a witness makes `Proxy.newProxyInstance(null | platform, {BiConsumer}, H)`, whose class `jdk.proxy1.$Proxy0` is
  public, in an exported package, defined by the boot (or platform) loader, then calls `t`, whose site names that class. Item 1:
  run A no token (the weave ran before the class existed), the site enters the proxy and the fixture's handler, rules `[]`;
  run B, the same witness in the same JVM, a token and `rules [5]`. `main` and `layer`: `[]` both times. The branch: refused both
  times (its witness never runs, so it never makes the class).
- `L3`, `L3r`: two parts of one fixture, the same code, each its own run and key, one after the other as `EvidenceJudge` runs a
  fixture's `monitor` parts: under item 1 the part that runs second passes, whichever it is.
- `L0` (the class never made: the JVM's `NoClassDefFoundError` at the site), `V` (no `checkcast`: the verifier loads the owner
  at link time, before the witness: "could not run", as on `main`), `M0` to `M2` (no token at `missing/Owner`, the JDK call's own
  finding kept, a caught `NoClassDefFoundError` leaves the session balanced, an uncaught one ends the witness as on `main`).
- `P`: a fixture method that calls `achates.evidence.Probe.open/close` itself gets `checks [5]` on `main`, under item 1 and
  under `layer`; only the branch's refusal refuses it. Not a reading higher than `main`.
- `sweep2.txt`: 1,910 results (238 with a witness run), 3,189 classes, 5,958 sites the weave looks up (25 more in `<clinit>`):
  2,124 token, 27 no token (25 method-callee pairs in the 5 fixtures of the architect's sweep; only Refusals runs a witness),
  0 refusals, 0 disagreements, 0 boot or platform owners outside the boot layer.
- `sameline.txt`: `two` (`ALIAS_ARGS` at line 22, both copies at line 22) and `b` (`ALIAS_ARGS` at line 24, where `c`'s
  equal-path copy also is) pass `monitor` with `checks [5]` on witnesses that do not alias the rejected copy.
