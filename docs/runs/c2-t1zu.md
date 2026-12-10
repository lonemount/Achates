# C2-T1zu: the release run's third translation-validation failure class (class D)

Triage of the `lake build Types Consts Funs Ir Tv` failure in C2-T1l's line 3, the generated `tv` covering row, in the
release run's second run on `main` at `d5fbea74e`, after C2-T1zr's repair of classes J and C
(`docs/runs/c2-t1zq.md`, `docs/notes/c2-t1zr.md`). Branch `C2-T1zu` from `d5fbea74e`. Cores 18 and 19, container
6 GB, one Lean process at a time. Every package built here holds 1 or 2 methods. Each Tv build took 2 to 10 s, with a
peak RSS of 2.1 GB at most. The release run's tree was only read.

## Verdict

- **No soundness bug.** At the failing statement, the bytecode, the IR and the model compute the same condition from
  the same two quotients. The release run's differential passed both methods under all three compilers with
  0 mismatches (first run, `generated-sem-diff`, rc 0). `gen.G9122#h0(I)J` passed 387 rows and `gen.G9122#m1(IIJ)J`
  passed 160 rows under each compiler (the unit `c1824`'s reports in C2-T1l's `build/generated-sem-diff-reports`). Between that run's head, `bd7e9262d`, and `d5fbea74e`, only `frontend/cli/build.gradle.kts`
  changed under `frontend/`, `generator/` and `lean/AchatesExec*`.
- **Class D is a completeness gap of the TV library, in `lean/AchatesProof/Tv/Walk.lean` 486 to 497 (the IR
  division lookup in `expression`).** The walk cannot prove a true correspondence. **Owner: builder-trusted**
  (`lean/AchatesProof/**`).
- **The shape:** one statement (an `if`'s condition, an assignment's value or a return's value) holds two divisions
  of the same operator. Their operands differ only by a copied local (`v0 = a` before the statement) and include a
  constant (`/ 0L`, `/ 3`, `3 /`). The model binds two quotients `q1` and `q2`. The walk gives both IR divisions
  `q2`, the later one. The condition or value it simulates is then `f(q2, q2)`, while the model's is `f(q1, q2)`.
  Depending on the statement, the stop has one of three messages:
  - `if`: `model condition differs`
  - `assign`: `assignment expression differs from the model binding`
  - `return`: `completion differs from the model result`

  The release run shows only the `if` message.
- **(b) Neither the covering command nor the generator is at fault.** `h0` and `m1`, each built alone from the
  generator step's own class files with the stock `extract --closure`, `check` and `lean`, fail with the same
  messages under ecj, javac and kotlinc. Their IR and model are byte-identical to the stock unit `c1824`'s and the
  covering document `d0430`'s. The program follows the generator's grammar: `docs/generator.md:43` allows a literal
  `0` divisor.
- **(c) Yes.** The caller's stop in `gen.G9122#m1(IIJ)J` is only `h0`'s own failure carried up. It has h0's point and
  message, followed by `in callee gen.G9122#h0(I)J`, which names the right callee (`Walk.lean` 1519 to 1521). With
  only `h0`'s condition changed, `h0` and `m1` both pass. Run 1, before C2-T1zr's repair, gave the same message.
- **(d) Grouping across both runs:** 114 failing units hold 240 errors:

  | Class | Errors |
  |---|---:|
  | J | 234 |
  | C | 2 |
  | D | 4 |
  | Other | 0 |

  All of run 2's errors (2) are class D. Run 1 had J 234, C 2 and D 2. No error fits none of J, C and D.
- **Where else class D occurs.** A scan of all 1,407 covering documents and 300 whole units of run 2's plan finds the
  shape in one statement per compiler: `gen.G9122#h0(I)J` in `d0430`. Under ecj, that is exactly the failure the
  row reported. javac's and kotlinc's `d0430` (not yet built by the row) are expected to fail the same way. The
  single-method stock replays under javac and kotlinc already do.

## Where this record lives

The record is `docs/runs/c2-t1zu.md` and `docs/runs/c2-t1zu/`, which triage owns. This task changed nothing else
except `STATUS.md`: no product code, fixture, review set or pin.

## Tools (all under `docs/runs/c2-t1zu/`; they read C2-T1l's tree and write only under `build/c2-t1zu/`)

- **`run-cases.sh`.** Builds the 12 shrunk cases and controls under `cases/` with ecj and javac, through C2-T1zq's
  `repro.sh` and `tvbuild.py`. Its output is `out/run-cases.out`: 24 of 24 as expected.
- **`dshape.py`.** The mechanical check of class D's shape on the IR. `group.py` and `scan.py` both use it.
- **`group.py`.** The grouping (d). It runs C2-T1zq's `group.py`, unchanged, on each run for classes J and C. It
  classifies that script's `other` rows itself: class D when the message is one of the three above and `dshape`
  holds, otherwise `other`. Its outputs are `out/group-summary.txt`, `out/group-detail.tsv` and the per-run outputs
  of C2-T1zq's script (`out/zq-*.txt`).
- **`scan.py`.**
  - It runs `dshape` on every `if`, `assign` and `return` statement of every covering document and whole unit (output
    `out/scan.txt`, `out/scan.tsv`).
  - With `--files`, it runs `dshape` on given `ir.json` files: the cases, in `out/cases-shape.out`.
- **`stock-replay.py`.** The covering command's part of (b). Output: `out/stock-replay.out`.
- **`trace.sh`.** Builds a copy of a package with `set_option trace.Meta.isDefEq true` on one theorem and prints the
  division lookups and the failing comparison. The full trace stays under `build/`. Outputs: `out/trace-h0.out` and
  `out/trace-d-if-int.out`.

The Lean library was not rebuilt. C2-T1l's `lean/.lake/build`, at the same head, with `Walk.olean` built after
`Walk.lean`'s last change, was copied into this worktree's `lean/.lake/` (not committed).
`lake build --no-build AchatesProof AchatesExec` then reported `All targets up-to-date (401 jobs)`. The CLI was
built with `./gradlew -q :frontend:cli:installDist` (35 s).

## Class D: two quotients of one statement, the later one taken twice

### The failure and the shrunk case (a)

Run 2's row, on `cover/ecj/s20261129-n9999/d0430` (report `d982665cca501551f113`, Tv build 744 s), gave:

```text
error: Tv.lean:19320:2: achates_tv: gen.G9122#h0(I)J: stuck at statement /body/3 (if), forward
model condition differs
error: Tv.lean:19332:2: achates_tv: gen.G9122#m1(IIJ)J: stuck at statement /body/3 (if), forward
model condition differs
in callee gen.G9122#h0(I)J
```

Run 1 (`run-5311416293597212283`) gave the same two errors in the same document, with the same report id and lines.

The generated method is `build/gen/s20261129-n9999/src/gen/G9122.java` lines 131 to 161 in C2-T1l's tree: 28 lines,
with a switch, two loops and four divisions. Its first statements are:

```java
    static long h0(int a) {
        int v0 = a;
        if ((((long) a) / 0L) >= (((long) v0) / 0L)) {
            a += -5;
            v0 = a;
        } else { /* switch (v0 & 15), two loops, ... */ }
        return ((-25L) - ((long) a));
    }
```

Built alone (`repro.sh` on that file, entry `gen.G9122#h0(I)J`), it stops with the same message. Removing everything
but the copy and the condition keeps the message. **Shrunk case: `cases/d-if/t/X.java`**, 6 IR statements (5 at the top level), 2
locals and 2 divisions:

```java
    static long h(int a) {
        int v0 = a;
        if ((((long) a) / 0L) >= (((long) v0) / 0L)) {
            a += -5;
        }
        return a;
    }
```

The stop, under ecj and javac, is `stuck at statement /body/3 (if), forward` / `model condition differs`.

### What disagrees at `/body/3` (for the generated `h0`, ecj)

- **Bytecode** (`javap -c`):

  ```text
  0: iload_0; 1: istore_1; 2: iload_0; 3: i2l; 4: lconst_0; 5: ldiv; 6: iload_1; 7: i2l; 8: lconst_0; 9: ldiv; 10: lcmp; 11: iflt 22
  ```

  The branch goes to 22 (Java's `else`) when `lcmp(a/0L, v0/0L) < 0`, with `v0 = a`.
- **IR** (`/body/0` to `/body/3`):

  ```text
  assign v0 := load a; checkDivisor (const J 0); checkDivisor (const J 0);
  ite (cmp icmplt (binop lcmp (binop ldiv (conv i2l (load a)) (const J 0))
                              (binop ldiv (conv i2l (load v0)) (const J 0))) (const I 0)) [switch arm] [a += -5; v0 = a]
  ```
- **Model** (`Funs.lean`):

  ```lean
  let v0 := a; checkDivisor 0#64; checkDivisor 0#64
  let q1 ← Java.ldiv (Java.i2l a) 0#64
  let q2 ← Java.ldiv (Java.i2l v0) 0#64
  if Java.icmplt (Java.lcmp q1 q2) 0#32 then <switch arm> else <a += -5>
  ```
- **The walk's simulated condition**, from the `isDefEq` trace (`out/trace-h0.out`):

  ```text
  [Meta.isDefEq] ✅️ Java.ldiv (Java.i2l v0) 0#64 =?= Java.ldiv (Java.i2l a) (BitVec.ofInt 64 (Int.ofNat 0))
  [Meta.isDefEq] ✅️ Java.ldiv (Java.i2l v0) 0#64 =?= Java.ldiv (Java.i2l v0) (BitVec.ofInt 64 (Int.ofNat 0))
  [Meta.isDefEq] ❌️ Java.icmplt (Java.lcmp q✝ q) 0#32 =?= Java.icmplt (Java.lcmp q q) (BitVec.ofInt 32 (Int.ofNat 0))
  ```

  The model's condition is `icmplt (lcmp q1 q2) 0` (`q✝` is the shadowed `q1`). The walk's is `icmplt (lcmp q2 q2) 0`.
  Both IR divisions were matched to the model's second quotient: its operation `ldiv (i2l v0) 0#64` is
  definitionally equal to the IR's `ldiv (i2l a) (BitVec.ofInt 64 0)` because `v0` is let-bound to `a`.

The shrunk int case gives the same picture (`out/trace-d-if-int.out`):
`Java.icmpge q✝ q =?= Java.icmpge q q`, after `Java.idiv v0 3#32 =?= Java.idiv a (BitVec.ofInt 32 …)` succeeded.
The trace logs (863,144 and 350,687 bytes here; the size moves with the paths they name) are not
committed; `trace.sh` makes them again, through `scripts/lake.sh`.

### The deciding lines (`lean/AchatesProof/Tv/Walk.lean` at `d5fbea74e`)

- **The model's quotients.** The walk binds each model division before the statement that holds it (998 to 1025):
  - It reuses an earlier quotient only for a syntactically equal operation (`prior == op`, 1004, `bind_repeat`).
    `ldiv (i2l v0) 0#64` is not `ldiv (i2l a) 0#64`.
  - Otherwise it introduces a new `q` with `hq` (1021 to 1025, `bind_known`).

  `c.divisions` therefore holds `(ldiv (i2l a) 0, q1, hq1)` and then `(ldiv (i2l v0) 0, q2, hq2)`.
- **The IR's constants.** An IR constant evaluates through `Sem.evalConst` (`lean/AchatesExec/Sem/Eval.lean:21`,
  `BitVec.ofInt 32 n`) to `BitVec.ofInt 64 (Int.ofNat 0)` (`expression`, 455 to 458). It is not the model's literal
  `0#64`.
- **The lookup** (`expression`, binop, 486 to 497):
  - It builds the IR operation `Java.ldiv <a's value> <the constant>` (487).
  - It looks for a syntactically equal entry first (489 to 491), and finds none because of the constant.
  - It then takes the **first definitionally equal entry of the reversed list** (492 to 497), the most recent
    quotient. For the IR's `a / 0L`, that is `q2`, whose operation is defeq through `v0 := a`. For `v0 / 0L` it is
    `q2` as well.
- **The `if`** (`statement`, 1131 to 1135): `condition` returns `icmplt (lcmp q2 q2) 0 = true`, and the check
  `isDefEq ma[1]! (b = true)` fails, so it throws `model condition differs`.
- **Assignment and return** compare the same way: `assignment expression differs from the model binding` (1046 to
  1048) and `completion differs from the model result` (1699).

The correspondence is true but not definitional. `hq1 : ldiv (i2l a) 0 = ok q1`, `hq2 : ldiv (i2l v0) 0 = ok q2`
and `v0 = a` give `q1 = q2`, but `q1` and `q2` are distinct local hypotheses, so `isDefEq` cannot equate them.

The repair is the builder-trusted task's to choose. Three directions are possible:
- take the quotient bound for this statement's division in evaluation order, rather than the newest defeq one;
- prefer a candidate whose operation matches without unfolding a let-bound local;
- bring an IR constant to the model's literal form, so that the exact match at 490 succeeds.

### Controls (`run-cases.sh`, `out/run-cases.out`, ecj and javac each; 24 of 24 as expected)

| Case | Change from `d-if` | Result |
|---|---|---|
| `d-if` | (the shrunk case) | `/body/3 (if)`: `model condition differs` |
| `d-if-int` | `int`, `a / 3 >= v0 / 3` | `/body/3 (if)`: `model condition differs` |
| `d-if-constant-dividend` | `3 / a >= 3 / v0` | `/body/3 (if)`: `model condition differs` |
| `d-assign` | `int r = a / 3 - v0 / 3; return r;` | `/body/3 (assign)`: `assignment expression differs from the model binding` |
| `d-return` | `return a / 3 - v0 / 3;` | `/body/3 (return)`: `completion differs from the model result` |
| `d-caller` | `m(x) { return h(x) + 1L; }`, entry `m` | `/body/3 (if)`: `model condition differs` / `in callee t.X#h(I)J` |
| `control-same-local` | `a / 3 >= a / 3` (the model binds one quotient, 1004) | ok |
| `control-not-a-copy` | `v0 = a + 1` | ok |
| `control-separate-statements` | `x = a / 3; y = v0 / 3; if (x >= y)` | ok |
| `control-locals-only` | `a / b >= v0 / b` (no constant: the exact match at 490 succeeds) | ok |
| `control-conversion-only` | `(long) a / b >= (long) v0 / b` | ok |
| `control-caller-after-repair` | `d-caller` with `a` in place of `v0` in `h` | ok |

`dshape` agrees with the walk on all 24 builds. It holds on the 12 failing builds and on none of the 12 controls
(`out/cases-shape.out`). In run 2's plan it also holds on no statement that passed (`scan.py`, below). An earlier
version without the constant condition held on two such statements, in ecj's `d0075` and `d0135`. Both have only
local operands, which `control-locals-only` covers.

## The covering command and the generator, (b)

`stock-replay.py` builds `h0` and `m1` from C2-T1l's `build/gen/s20261129-n9999/classes/<compiler>/gen/G9122*.class`
with the stock commands, under ecj, javac and kotlinc (44 s; `out/stock-replay.out`):

- `h0` alone stops at `/body/3 (if)` (ecj and javac) and at `/body/6 (if)` (kotlinc, whose IR has the copies
  `a = a0`, `v0 = a`), with `model condition differs`.
- `m1` alone (closure `m1` and `h0`) stops with `h0`'s error and with `m1`'s
  `… model condition differs / in callee gen.G9122#h0(I)J`.
- All 18 comparisons of IR and model, for `h0` and `m1` against the stock unit `c1824` and the covering document
  `d0430`, are byte-identical (IR: the method's object in `.achates-ir.json`; model: its blocks of `Funs.lean`).

The stock unit `c1824` lies past the row's whole prefix (`c0000` to `c0099`), so the row does not build it whole. Its
294 theorems were not built here. The single-method stock packages stand in for it, as in C2-T1zq. Their models are
the stock unit's, byte for byte.

**The generator.** `G9122` is ordinary output: `docs/generator.md:43` gives division "a variable divisor or a literal
(one time in five a literal `0`)". It compiles under all three compilers, and the checker accepts it (`h0` and `m1`
ACCEPTED). The differential passed it.

## The caller, (c)

- `m1`'s message is `h0`'s two lines with `in callee gen.G9122#h0(I)J` appended. `callStatement` rethrows a callee's
  failure as `"{message}\nin callee {targetId}"` (1519 to 1521). The walk keeps a nested `stuck at statement …`
  unchanged (1032 to 1035), so the point `/body/3 (if)` is `h0`'s, not `m1`'s. Three facts show this:
  - Under kotlinc both messages say `/body/6`, `h0`'s point.
  - In `d-caller`, `m` has no `/body/3`, and its message still says `/body/3 (if)`.
  - `m1`'s own `/body/3` happens to be an `if` as well, but it is a different one: `a * 1 != …`.
- With `G9122.java` line 133's `((long) v0) / 0L` changed to `((long) a) / 0L` (the same value, since `v0 = a`), and
  nothing else changed, `h0` and `m1` both pass (`build/c2-t1zu/h0f`, `m1f`: Tv exit 0). So `m1` has no failure of its
  own.
- The named callee is the failing one. C2-T1zr's class C repair is not needed here: run 1 named `h0` too, because
  `m1` reaches no unrecorded `partial_fixpoint` callee before `h0`.

## Grouping, (d)

```bash
R=/home/wenye/projects/codetrans/achates/wt/C2-T1l/build
python3 -I docs/runs/c2-t1zu/group.py $R/gen/s20261129-n9999/lean build/c2-t1zu/group \
  docs/runs/c2-t1zu/out/group-detail.tsv \
  $R/generated-tv-cover/run-5311416293597212283 $R/generated-tv-cover/run-14082072840659827256   # 8 s
```

At 2026-12-02 10:11 UTC, run 2 had finished ecj's 100 whole units and 469 covering documents and javac's first 80
whole units. Its only failing unit was `d0430`. Run 1 had stopped after javac's `c0009`. Logs with no result (units
in progress or abandoned) hold no `error:` line.

| Run | Class | ecj | javac | kotlinc | Total |
|---|---|---:|---:|---:|---:|
| 1 (`run-5311416293597212283`, 113 failing units: ecj 112, javac 1) | J-own | 122 | 1 | 0 | 123 |
| | J-callee | 111 | 0 | 0 | 111 |
| | C | 2 | 0 | 0 | 2 |
| | D-own | 1 | 0 | 0 | 1 |
| | D-callee | 1 | 0 | 0 | 1 |
| | other | 0 | 0 | 0 | 0 |
| 2 (`run-14082072840659827256`, 1 failing unit: ecj 1) | J, C | 0 | 0 | 0 | 0 |
| | D-own | 1 | 0 | 0 | 1 |
| | D-callee | 1 | 0 | 0 | 1 |
| | other | 0 | 0 | 0 | 0 |
| Both (114 failing units, 240 errors) | J | 233 | 1 | 0 | 234 |
| | C | 2 | 0 | 0 | 2 |
| | D | 4 | 0 | 0 | 4 |
| | other | 0 | 0 | 0 | 0 |

- **J shapes.** C2-T1zq's checks split run 1's J errors into J1, 148 (99 own, 49 callee), and J2, 86 (24 own, 62
  callee), with no J? (`out/zq-run-5311416293597212283.txt`).
- **C.** Both C errors are C2-T1zq's `d0035` pair.
- **D.** All four D errors are `d0430`'s pair, once per run. Each has `divisions=2 ops=ldiv copy-equal=yes
  with-constant=yes copies=v0=a`.
- **No other error.** No error, `error:` line or result fits none of J, C and D.

**Where class D lies in the rest of run 2** (`scan.py`, 371 s, `out/scan.txt`):

| Compiler | Whole units scanned | Covering documents scanned | Statements with the shape |
|---|---:|---:|---|
| ecj | 100 | 469 | 1: `d0430` `gen.G9122#h0(I)J` `/body/3` |
| javac | 100 | 469 | 1: `d0430` `gen.G9122#h0(I)J` `/body/3` |
| kotlinc | 100 | 469 | 1: `d0430` `gen.G9122#h0(I)J` `/body/6` |

ecj's prediction matches what the row reported. javac's and kotlinc's `d0430` are expected to fail with `h0`'s error
and `m1`'s `in callee` error. The stock replay already shows those errors under both compilers.

## Reproduce

```bash
R=/home/wenye/projects/codetrans/achates/wt/C2-T1l/build
bash docs/runs/c2-t1zu/run-cases.sh                                   # 12 cases x {ecj, javac}, 171 s
python3 -I docs/runs/c2-t1zu/scan.py --files build/c2-t1zu/cases/*-ecj/ir.json build/c2-t1zu/cases/*-javac/ir.json \
  | sed 's#^build/c2-t1zu/cases/##'                                   # out/cases-shape.out
python3 -I docs/runs/c2-t1zu/stock-replay.py $R/gen/s20261129-n9999 $R/generated-tv-cover/run-14082072840659827256 \
  build/c2-t1zu/stock ecj,javac,kotlinc 'gen.G9122#h0(I)J' 'gen.G9122#m1(IIJ)J'   # 44 s
bash docs/runs/c2-t1zu/trace.sh build/c2-t1zu/stock/ecj/gen_G9122_h0_I_J/pkg gen.G9122.h0.tv build/c2-t1zu/trace-h0
bash docs/runs/c2-t1zu/trace.sh build/c2-t1zu/cases/d-if-int-ecj/pkg t.X.h.tv build/c2-t1zu/trace-d-if-int
python3 -I docs/runs/c2-t1zu/scan.py $R/generated-tv-cover/run-14082072840659827256 $R/gen/s20261129-n9999/lean 100 \
  docs/runs/c2-t1zu/out/scan.tsv                                      # 371 s
# (c): h0 and m1 with only h0's condition changed (v0 -> a), both pass:
mkdir -p build/c2-t1zu/src-fixed/gen && sed '133s/(((long) v0) \/ 0L)/(((long) a) \/ 0L)/' \
  $R/gen/s20261129-n9999/src/gen/G9122.java > build/c2-t1zu/src-fixed/gen/G9122.java
ACHATES_NO_REBUILD=1 bash docs/runs/c2-t1zq/repro.sh build/c2-t1zu/src-fixed/gen/G9122.java 'gen.G9122#m1(IIJ)J' build/c2-t1zu/m1f
# one method alone, from a source:
ACHATES_NO_REBUILD=1 bash docs/runs/c2-t1zq/repro.sh docs/runs/c2-t1zu/cases/d-if/t/X.java 't.X#h(I)J' build/c2-t1zu/one
```

All inputs are within the envelope (`plan/C2-tasks.md`, decision "C2-T1zb"). The shrunk cases and controls have
3 to 8 IR statements, at most 4 locals and at most 2 divisions. The generated original is a single method of 28 lines.
