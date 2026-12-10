# Review set M5-diffmemo

Reviewer checks for M5-diffmemo (`085bfdec`, builder, untrusted; decision "M4-S3", item 6: a key is a guard, attacked with crafted inputs).
The verdict is `docs/reviews/M5-diffmemo.md`.

**Round 2** (`85759e38`, `diff-result/5`). A method whose parameters, with the receiver that `MethodId` adds for an instance shape, have an
object type generates its inputs before the lookup, in the worker, and the key hashes the lines too. Other methods keep the recipe key. Checks
1 to 4 run unchanged and pass. Check 5 is new: the object input of `rd.V#r(I)I` is its receiver alone, so the check keeps that split caught.

**The change.** `Diff.runMethod` (`frontend/diff`) now makes its memo key (`diff-result/4`) before it generates the method's inputs. The key
names the recipe of the inputs: the method, the run shape, the ordered pins, the bounds, the array options, the profile, the seed, the
classpath's contents and the code of the generator, the worker and the codec. Before the change the key hashed the input lines themselves,
after they were generated. A hit now skips the generation, which for an object parameter runs the class's `gen(int)` hook (or its default
builder) in the worker JVM (`docs/fixture-format.md` 9.1).

**The property.** A memoized result is returned only when a fresh comparison of the same method, run now, would compare the same inputs
(PLAN §10.3 item 1, D8: "a content hash of everything it depends on"; `docs/testing.md` 2.2: "an unreadable dependency makes a miss or an
error, never a hit"). In particular, the object inputs must be a function of what the key names.

**How the checks see it.** `tools/Memo.java` runs `Diff` as `achates diff` does: `Sides.Real` from the install's jars, so the worker JVMs and
the object input builder are the product's. The Lean model is replaced by an in-process model that answers the JVM's `x`. Its `oddbug` form
answers `x + 1` for an odd `x`: a model defect that only some inputs show, which is what the differential exists to find. A hit computed over
other inputs then shows as a PASS where a fresh run of the same state fails. The classes of `java/rd` are helper programs, not judged
fixtures: no marker, no header. `achates extract --closure` and `achates check` accept every method of `rd.M` (5 accepted, 0 rejected at
`085bfdec`), and `rd.V#r(I)I` with them (6 of 6 at `85759e38`). The hooks are not lifted, so fixtures of this shape reach the differential.

| check | what | on `085bfdec` (round 1) | with `085bfdec^`'s `Diff` (`--power`) |
|---|---|---|---|
| 1 (a) | history, F1: `P.gen` and `Q.gen` read `H1.K` and `H2.V`, two `static final` ints initialized in a cycle (JLS 12.4.2). `K` is 2 when the worker initializes `H1` first and 1 when it initializes `H2` first. The worker is shared by the methods of a unit. Steps: `b` alone (`x = 2·seed`, PASS, stored), then `a+b` on the same store, against `a+b` on an empty store (`x = seed`) | FAIL: `b` is a cached PASS; a fresh run gives FAIL, 30 mismatches; the input lines differ (`36e36710eb4c`, `186e7f2b8893`) | ok: FAIL = FAIL (the line key misses) |
| 1 (b) | history, F1, through state that no class loader holds: `U.gen` calls `TimeZone.setDefault(Asia/Tokyo)`, and `T.gen` reads the default zone. Steps: `t` alone, then `u+t` on the same store, against `u+t` on an empty store | FAIL: cached PASS against fresh FAIL, 60 mismatches | ok |
| 2 | environment, F2: `T.gen` reads the worker JVM's default time zone. The worker inherits the caller's environment, and `Fingerprints.jdkIdentity` names only version strings. Steps: `TZ=UTC` (PASS, stored), then `TZ=Asia/Tokyo` on the same store, then `_JAVA_OPTIONS=-Duser.timezone=Asia/Tokyo` on the same store, each against an empty store in the same environment | FAIL twice: cached PASS against fresh FAIL, 60 mismatches | ok (twice) |
| 3 | guard: `java/variant/rd/T.class` (a changed hook, every `x` odd) copied over `T.class` at the same class path misses | ok | not run |
| 4 | guard: an entry added to the jar of each module the comparison runs (`diff`, `conformance`, `jvmrun`, `verify`, `value`) misses for the scalar method `s`, and the unchanged jars hit again | ok | not run |
| 5 | receiver (round 2): check 2's time zone through `V.gen`, for the instance method `rd.V#r(I)I`, whose only object input is its receiver (its `int` parameter is scalar). Steps: `TZ=UTC` (PASS, stored), then `TZ=Asia/Tokyo` on the same store, against an empty store | FAIL: cached PASS against fresh FAIL, 60 mismatches | ok |

On `85759e38` (round 2) every check passes. The check of 1, 2 and 5: the stored answer must equal a fresh run's answer in the same state, unless the fresh run gives no result (`ERROR`,
which is never stored). Any repair passes them if it makes the stored answer agree with a fresh run's: inputs that no longer depend on the
worker's history or environment, or a key that sees them.

**Power of the guards** (by hand, 2026-10-09, not in `run.sh`). Two copies of `Diff.java` were put ahead of the install. One drops
`Verdict.class` from the tool hash: check 4's `conformance` change then hits. The other puts a constant in place of the classpath hash: check
3's changed hook then hits. Round 2 (by hand, 2026-10-09): with `085bfdec`'s `Diff` ahead, checks 1, 2 and 5 fail (5 checks). With round
2's `Diff`, planted so that its split leaves out the receiver (`id.params().subList(1, ...)` for an instance shape), check 5 alone fails.

**Cost.** About 13 CPU s in all (14.3 CPU s and 13.9 s of wall with the host's load at 4, round 2): 19 driver JVMs, one at a time, C1 only,
`-XX:ActiveProcessorCount=1`; their worker JVMs keep the product's flags. Calls get 60 s timeouts, so a loaded gate cannot turn a check into
a timeout: it is not a timed set. `reads` declares `cli`. `--power` reads `085bfdec^` through `git show` and is not run by the gate or by
`make deep`.

| file | what |
|---|---|
| `run.sh` | the checks; `run.sh [--power] [<repo root>]` |
| `reads` | `cli` |
| `tools/Memo.java` | the driver (package `achates.diff`): `compile <out> <src dir>`; `run <spec>...` with the spec `<classes>,<cache>,<methods>,<exact\|oddbug>` or `cp,<from>,<to>` |
| `java/rd/{M,P,Q,H1,H2,T,U,V}.java` | `rd.M#a(Lrd/Q;)I`, `#b(Lrd/P;)I`, `#t(Lrd/T;)I`, `#u(Lrd/U;)I`, `#s(I)I`, `rd.V#r(I)I` (round 2) and the hook classes |
| `java/variant/rd/T.java` | check 3's changed hook |
