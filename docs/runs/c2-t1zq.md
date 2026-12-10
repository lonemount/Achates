# C2-T1zq: the release run's translation-validation failures

Triage of the `lake build Types Consts Funs Ir Tv` failures in C2-T1l's line 3, the generated `tv` covering row
(`JOBS=10 bash scripts/generated-tv-cover.sh`, `docs/notes/c2-t1zn.md`). Branch `C2-T1zq` from `bd7e9262d`, the
release run's head. Cores 18 and 19, container 6 GB, one Lean process at a time. Every package built here holds 1
to 5 methods. Each Tv build took 2 to 17 s, with a peak RSS of 2.2 GB at most.

## Verdict

- **No soundness bug.** In every failing method the model means what the bytecode means. The local the validation
  stops on is dead at that statement in the bytecode, in the IR and in the model, and the model's join does not
  take it. The release run's own differential (`generated-sem-diff`, C2-T1l's `exits.txt`, rc 0) passed all
  1,726,515 generated methods in 6,000 units, these among them: 344,199,288 rows, 0 mismatches.
- **Both messages are completeness gaps of the TV library**, `lean/AchatesProof/Tv/Walk.lean`. It cannot prove a
  true correspondence. **Owner: builder-trusted** (`agents/paths.toml`, `lean/AchatesProof/**`).
- **Class J** (`join local "<x>" differs from the simulated state`). The walk's state at a model join holds a local
  that is dead there, with the value it had where the join was defined, and it requires that value on every entry.
  An entry that rebinds the dead local fails the check. There are two shapes:
  - **J1:** a local `jp` join after a loop whose model is a `mutual` block, with a later loop in the join's
    continuation.
  - **J2:** a helper join of a recursive method's block, entered from another helper join.
- **Class C** (`callee has no checked model association`) **is class J in another callee, under a misleading
  name.** The named callee (`gen.G0672#pa(II)J`) is ACCEPTED, is in the package and has a theorem that passes. The
  caller also calls `gen.G0672#h0(IJ)J`, which fails class J backward. The caller's stop is the right outcome,
  because a caller of a callee with no theorem gets no theorem. The callee it names is the wrong one.
- **The covering command assembled nothing wrongly.** Each of the 16 distinct failing methods, built alone from
  the generator step's own class files with the stock `extract`, `check` and `lean`, stops with the same message
  at the same statement. **The generator is not at fault either:** the programs are its ordinary output, and they
  compile, pass the checker and agree with the JVM.
- **Grouping (d), at 2026-11-30 07:59 UTC:** 16 failing units, all ecj, hold 33 errors. **J has 31** (16 J1 and 15
  J2; 18 are the theorem's own method, 13 are a caller stopping inside such a callee). **C has 2.** No error fits
  neither class. javac and kotlinc have no failing unit because the run has not reached them: ecj has finished 192
  of its 569 units. Every shrunk case fails the same way under javac as under ecj, so javac's units are expected
  to fail the same way. kotlinc was not tried.
- The brief's count of 24 errors in the first 10 units is off by one: those 10 logs hold 23 (21 + 2). With d0048,
  which failed right after them, the count is 24 (22 + 2).

## Where this record lives

The brief asked for `docs/notes/c2-t1zq.md` and `docs/notes/c2-t1zq/`. Triage's allowlist in `agents/paths.toml`
has no `docs/notes/**`, and the pre-commit hook's `scripts/check-role-paths.sh --staged triage` refused every such
path ("path not allowed"). The record is therefore at `docs/runs/c2-t1zq.md` and `docs/runs/c2-t1zq/`, which triage
owns. Nothing else changed: no product code, fixture, review set or pin.

## Tools (all under `docs/runs/c2-t1zq/`; they read C2-T1l's tree and write only under `build/c2-t1zq/`)

- **`repro.sh SRC.java ID OUT [ecj|javac]`.** Compiles with the fixture builder's flags
  (`frontend/fixture/.../Compilers.java:84-85`). Then it runs `achates extract --closure --entry=ID`,
  `achates check` and `achates lean`, and finally `tvbuild.py`.
- **`tvbuild.py PKG`.** Runs `lake build` on Types, Consts, Funs, Ir and Tv, one module at a time, under
  `taskset -c 18,19`. It prints each module's exit code, wall time and peak RSS, plus the `achates_tv` errors.
- **`reduce_tv.py SRC ID WORK REGEX FIRST LAST`.** A greedy line and block reducer whose test is "the Tv log matches
  REGEX". It saves `best.java` after every kept step and stops itself after 540 s, so each round can run in the
  foreground and resume from its best. `achates reduce` shrinks only a differential failure, which these are not.
- **`run-cases.sh`.** Builds every shrunk case and control under ecj and javac. Its output is `run-cases.out`:
  18 of 18 as expected.
- **`group.py RUN STOCK_LEAN [DETAIL.tsv]`.** The grouping (d), with mechanical checks for each error. Its outputs
  are `group-summary.txt` and `group-detail.tsv`.
- **`stock-replay.py STOCK_CLASSES ecj WORK DETAIL.tsv`.** The covering command's part of (b). Its output is
  `stock-replay.out`.

The Lean library was not rebuilt. C2-T1l's `lean/.lake/build`, at the same head, was copied into this worktree's
`lean/.lake/` (847 MB, not committed). `lake build --no-build AchatesProof AchatesExec` then reported
`All targets up-to-date (401 jobs)`.

## Class J, shape J1: a local join after a loop block

**Shrunk case: `cases/j1-loop-block/t/X.java`** (12 statements, 3 locals):

```java
public static int m(int b) {
    int k0 = 0;
    int c = 0;
    do {
        k0 += 1;
        if (k0 > b) { c = 1; }
    } while (k0 < 14);
    if (b > 0) { b = 1; }          // the join after this if: b is dead from here on
    int k1 = 0;
    do { k1 += 1; } while (k1 < 2);
    return k0 + k1;
}
```

Under ecj, `achates_tv: t.X#m(I)I: stuck at statement /body/3 (assign), forward` / `join local "b" differs from
the simulated state`. javac stops the same way, at `/body/4` because javac keeps `c = 0`.
`cases/j1-loop-block-backward` is the same shape with a `boolean` assignment in the loop (`a = k0 >= b`). It
stops backward under both compilers.

**What disagrees, at `/body/3`, on the entry from the `then` arm:**

- **Bytecode (ecj).** Slot 0 is `b`. `istore_0` at pc 21 is `b = 1`. After pc 22, the join's entry, slot 0 is never
  loaded again (`iconst_0; istore_2; …; iload_1; iload_2; iadd; ireturn`), so `b` is dead there.
- **IR.** `/body/1` is loop 0, whose body holds an `if`. `/body/2` is `if (b > 0) [b = 1]`. `/body/3` is `k1 = 0`,
  `/body/4` is loop 1 and `/body/5` is `return k0 + k1`. No read of `b` follows `/body/2`.
- **Model.** `loop0` and `join1` form one `mutual` block (`loop0 b k0` and `join1 b k0`, with `b` fixed). The rest
  is a local join that takes no locals:

  ```lean
  let k0 ← t.X.m.loop0 b k0
  let jp1 : Unit → JResult JInt := fun _ => do
    let k1 := 0#32; let k1 ← t.X.m.loop1 k1; .ok (Java.iadd k0 k1)
  if Java.icmpgt b 0#32 then let b := 1#32; jp1 () else jp1 ()
  ```

  This is right: `jp1` reads neither `b` nor anything derived from it.
- **The TV step's state.** The join's proof is stated over the names `(b ↦ int b₀, k0 ↦ …)`, where `b₀` is the
  parameter, because `b` is in the join's incoming names and is required. The simulated state on the `then` entry
  has `b ↦ int 1#32`. `projectSim` checks `lookup "b" = some (int b₀)` (`Walk.lean:511-520`), and that check fails.

**Deciding lines (`lean/AchatesProof/Tv/Walk.lean` at `bd7e9262d`):**

1. **`b` is incoming.** `withJoin`'s `initProof` takes the incoming names from `joinInputNames rest (joinContinuation
   …)` (1708-1709). `joinInputNames` has no case for a `loop` statement, which falls to `| _ => return lexicalNames`
   (400). The later loop at `/body/4` therefore makes every bound name incoming, although the IR never reads `b`
   again.
2. **`b` is required.** `joinContext` keeps an incoming binding when it is captured or required (1693-1696), with
   `required := repeatNames k ∪ c.joinNeeds` (958). The step of a `mutual` loop block's helper sets
   `joinNeeds := every bound name`: forward at 1333, backward at 1429. That step then walks the rest of the method
   after the loop exit in the same context (1341 forward; 1441-1442 backward). So after a loop block, every name
   is required at every later local join.
3. **The join's value of `b` is the one at its definition.** Jumps reach the join through `useJoin` and
   `projectSim` (536-553, 511-520). An entry that rebinds the dead `b` fails the check.

**Controls.** Each one removes a single condition, and each passes under both compilers (`run-cases.out`):

| Control | What it removes | Result |
|---|---|---|
| `j1-control-live-after` | `b` is live after the join (`return … + b`), so the model's join takes `b` | ok |
| `j1-control-no-later-loop` | No loop after the join, so `joinInputNames` is exact and `b` is not incoming | ok |
| `j1-control-plain-loop` | The first loop is a single function (no `mutual` block), so `joinNeeds` is not widened | ok |
| `b = b;` instead of `b = 1;` (build/ only) | Both entries carry the same value | ok |

`joinInputNames`, the liveness projection, came with C2-T1n (`2f7e11e0d`, on `main` at `9a30ae3e4`, 2026-11-27).
The widened `joinNeeds` came with M12-T5b (`83d38c969`, `eac084a45`, on `main` at `325b04657`, 2026-11-01).

**Shrink path, from `gen.G0468#m0(ZI)I`** (stock unit `gen/ecj/s20261129/c0093`, 85 lines; the release error is
`/body/6/body/5 (assign), backward`, `join local "b"`):

1. `cases/g0468-m0/gen/G0468.java` holds `m0` and its callee `h0`, copied from C2-T1l's
   `build/gen/s20261129-n9999/src/gen/G0468.java`, lines 137-140 and 17-101. Built alone, it stops the same way:
   2 theorems, 1 error, 6.7 s.
2. Three rounds of `reduce_tv.py` took the 81 body lines down to 16, in 81, 96 and 74 tries. The test regex was
   `gen\.G0468#m0\(ZI\)I: stuck at statement \S+ \(assign\), (forward|backward)\njoin local "[^"]+" differs from the simulated state`.
   The first two rounds used an earlier restart-from-the-largest-block order of the same script.
3. By hand: the call-made `v0` and the selector's division are not needed (both variants still fail). Dropping the
   leading loop's assignment makes it pass. A switch fall-through with an `if` in its place still fails, and the
   form above is the result.

In m0, the default arm rebinds `b` and falls into `case 3`'s do-while. That do-while is the later loop, and the
leading `while (true)` with `a = …` is the loop block. The model's join `jp3` takes only `v0`.

**Mechanical check over every J error** (`group.py`). A J error counts as J1 when three things hold:

- The local is in the join's incoming names, by a transcription of `joinInputNames` and `joinContinuation`.
- The local is dead at the path, by exact liveness over the IR with loops taken to their fixpoint.
- The method's model has a `mutual` block holding one of its loops.

All 16 J1 errors satisfy all three.

## Class J, shape J2: a helper join of a recursive method's block

**Shrunk case: `cases/j2-recursive/t/X.java`** (9 statements):

```java
static int r(int a, int b) {
    if (b <= 0) { return b; }
    int s1 = 3;
    if (b != 5) { s1 = a; }
    int s0 = 9057;
    if (b > s1) { s0 = a; }        // the second join: a is dead from here on
    return r(s0, b - 1) * b;
}
```

Under both compilers, `achates_tv: t.X#r(II)I: stuck at statement /body/5 (assign), forward` / `join local "a"
differs from the simulated state`.

**What disagrees, at `/body/5` (`t1 = r(s0, b - 1)`):**

- **Bytecode.** Slot 0 (`a`) is loaded at pc 13 and pc 24 only. From pc 26, the join, it is never loaded, so `a`
  is dead.
- **IR.** `a` is never assigned.
- **Model.** One `mutual` block of three functions:
  - `r a b` jumps to `join1 a b s1`.
  - `join1 (a b s1)` jumps to `join2 b s0`.
  - `join2 (b s0)` holds `let t1 ← r s0 (b - 1); .ok (t1 * b)`.

  This is right, and `join2` does not take `a`.
- **The TV step's state.** `join2`'s state holds `a ↦ int a₀`, the root's parameter. The entry from inside
  `join1`'s proof, where `a` is `join1`'s own parameter `a₁`, has `a ↦ int a₁`. The two are different terms, so
  `projectSim` fails (reached from `applyRegion`, 556-587).

**Deciding line.** `helperContext` (609-631) starts a helper's state from
`c.bindings.filter fun b => !assigned.contains b.name` (614). Every outer binding that the block never assigns is
kept at the root's value, even for a name the helper does not take. That holds only where every jump into the
helper comes from the root body. The control `j2-control-one-join` (a single ternary, so its one helper join is
entered from the root body) passes under both compilers.

**Shrink path, from `gen.G0313#r0(II)I`** (stock unit `gen/ecj/s20261129/c0062`; error at
`/body/0/then/0/then/3 (assign), forward`, `join local "a"`):

1. Built alone from the stock classes, it stops the same way.
2. The source's base case was replaced by `return b` and its guard by `b <= 0`; it still fails.
3. Dropping the inner ternary `((b - 5) != b) ? a : 3` passes, so two chained joins are needed. Written as
   statements, this is the form above.

**Mechanical check** (`group.py`). A J error counts as J2 when the method's own model is in a `mutual` block, the
IR never assigns the local, and the local is dead at the path. All 15 J2 errors satisfy this; none of them is
`tv-live` or loop-block shaped. The methods are `G0313#r0` and the `pa`/`pb` cycles of `G0596` and `G1350`, plus
their callers.

## Class C: `callee has no checked model association`

**Shrunk case: `cases/c-after-failing-callee/t/X.java`.** `f(boolean, int)` is J1's backward case: it fails
backward and passes forward. `pa(int, int)` is self-recursive and passes. The caller is:

```java
public static int m(int x) { f(true, x); pa(x, 5); return x; }
```

`f`'s own theorem stops with `join local "b"` backward. `m`'s theorem, under both compilers, stops with
`stuck at statement /body/1 (call), forward` / `callee has no checked model association` /
`in callee t.X#pa(II)J`, although `pa`'s own theorem passes.

**Controls:**

- `c-control-after-passing-callee` (`f` returns `k0 + k1 + b`, so `f` passes) is ok.
- With `pa` called before `f` (`e4`, build/ only), `m` stops with `f`'s own message, `in callee t.X#f(ZI)I`.
- With `f` failing forward too (`e1`, `e2`), `m` stops with `f`'s message.

**Deciding lines (`Walk.lean`):**

- `buildTyped` (2451-2466) runs the backward walk first and catches its error (2457-2459). It then runs the forward
  walk with the same `associations` (2460), and only after that rethrows the backward error (2463).
- The backward walk records a callee's association when it starts that callee (`recordMethod`, 2374-2377 and
  2382; dependencies 2386-2391). A callee after the stop is never recorded.
- The forward walk of a `partial_fixpoint` callee (`pa`, recursive) reads that index (`forwardMethods`, 2400-2401;
  `Index.reached`, 2328, which throws at `MethodAssociations.lean:42` for a missing row). The message gets the
  callee's name from `callStatement` (1478-1482).

The forward error is thrown first, so the report names the unrecorded callee and not the failing one. The comment
at 2455-2456 ("retain forward-first diagnostics when both independent walks reject") assumes the walks are
independent. They are not: the forward walk reads what the backward walk recorded.

**The release cases.** Both errors are in `cover/ecj/s20261129-n9999/d0035`:

- `gen.G0672#m1(J)J` at `/body/0/body/3/then/0/then/3/cases/2/body/0`.
- `gen.G0672#m2(J)I` at `/body/1/then/4/default/0/cases/3/body/0`.

Both are call statements to `pa(II)J`. `pa` and `pb` form a call cycle, so their model is a `mutual` block.

**(c), answered:**

- **The callee is not failed, refused or left out.** `pa(II)J` and `pb(II)J` are ACCEPTED in d0035's manifest, have
  their theorems in d0035's `Tv.lean` (`tv-covered: yes`), and have no error of their own in the log or in the
  stock replay.
- **The caller's stop is the right outcome, with the wrong name.** Both callers also call `gen.G0672#h0(IJ)J`,
  which stops J1 backward (`join local "k0"`). A caller of a callee with no theorem cannot get a theorem. The fault
  lies with `h0`, not with `pa`.
- **The experiments:**
  - `reduce_tv.py` cut m2 to 10 lines, still calling `h0` and then `pa`.
  - m2 calling `h0` then `pa` fails with this message (`d1`).
  - `pa` alone passes (`d2`).
  - `h1` then `pa` passes (`d4`).
  - `pa` then `h0` fails with `h0`'s join message in callee `h0` (`d5`).
  - m1 with its one `h0` call replaced by `h1` passes whole (`f2`).

  m1 calls `pa` earlier in statement order: in case 1 of the switch inside block 1, at
  `/body/0/body/3/then/0/then/0`. But case 0 (`[assign; break 1]`) leaves block 1 first. The walk proves a join's
  continuation at its first jump (`useJoin`, 540-548), and the continuation after block 1 holds `h0`'s call
  (`then/3/cases/0`). So `h0` is reached before case 1's `pa`.
- Repairing J removes these two C errors. The diagnostic should report the backward error, the failing callee,
  when the forward walk depends on a backward walk that stopped.

## The covering command and the generator, (b)

`stock-replay.py` builds each J-own and C method alone, from C2-T1l's `build/gen/s20261129-n9999/classes/ecj`, with
the stock `extract --closure`, `check` and `lean`. All 16 distinct methods stop with the same first line and message
(`stock-replay.out`: 16 of 16 `same stop: yes`).

Some methods failed both in a whole stock unit and in a covering document that repeats them (the covering set
takes every shape twice): G0468#m0 in c0093 and d0023, G0061#m0 in c0012 and d0003, G0400#m2 in c0080 and d0020,
and G0313#r0 in c0062 and d0015. The other documents' programs (G0596, G0672, G0680, G0684, G0932, G1318, G1350,
G1542, G1619 and G1845) lie in stock units past the whole prefix, which the row does not build whole. Their single-method
stock packages stand in for those units.

## Grouping, (d)

```bash
R=/home/wenye/projects/codetrans/achates/wt/C2-T1l
python3 -I docs/runs/c2-t1zq/group.py $R/build/generated-tv-cover/run-5311416293597212283 \
  $R/build/gen/s20261129-n9999/lean docs/runs/c2-t1zq/group-detail.tsv
```

At 2026-11-30 07:59 UTC, ecj had finished 192 of 569 units: the row log (201 lines) had 176 ok and 15 FAIL lines,
and d0094's report had failed before its row line was written. javac and kotlinc had started none. The script
reads the reports, so it counts 16 failing units:

| Class | ecj | javac | kotlinc | Total |
|---|---:|---:|---:|---:|
| J-own, J1 | 14 | 0 | 0 | 14 |
| J-own, J2 | 4 | 0 | 0 | 4 |
| J-callee, J1 (a caller stopped inside a J1 callee) | 2 | 0 | 0 | 2 |
| J-callee, J2 | 11 | 0 | 0 | 11 |
| C (behind a J1 backward callee) | 2 | 0 | 0 | 2 |
| Other | 0 | 0 | 0 | 0 |
| **Total** | **33** | 0 | 0 | **33** |

No other error line appears in any failing log. Every failing log's last lines are `Some required targets logged
failures: - Tv` and `error: build failed`. The script reports any other `error:` line, and any failing unit with no
`achates_tv` error, as `other`. Units that fail later in the run can be grouped by running the same command again;
`group-summary.txt` is its output at commit time.

## Reproduce

```bash
bash docs/runs/c2-t1zq/run-cases.sh                       # 9 cases x {ecj, javac}, about 2 min
python3 -I docs/runs/c2-t1zq/stock-replay.py $R/build/gen/s20261129-n9999/classes ecj build/c2-t1zq/stock \
  docs/runs/c2-t1zq/group-detail.tsv                       # about 4 min
# one method alone:
bash docs/runs/c2-t1zq/repro.sh docs/runs/c2-t1zq/cases/g0468-m0/gen/G0468.java 'gen.G0468#m0(ZI)I' build/c2-t1zq/g0468
```

All inputs are within the envelope (`plan/C2-tasks.md`, "Sizes within the envelope"). The shrunk cases have 9 to
14 statements and at most 4 locals. The two generated originals are single methods of 85 and 76 lines.
