# C2-T1zm: the generated `tv` row's redundancy, and its units at once, measured

Architect, 2026-11-26, branch `C2-T1zm` from `01183337a` (`Merge C2-T1zl`), lane S1 (cores 12 to 15), this container 16 GB. The record of decision "C2-T1zm". Scans, emission with no Lean build, and one memory measurement; no gate and no timed run. Raw outputs stay under `build/` (CLAUDE.md, raw evidence): each has its command, size and SHA-256 here. The programs are in `docs/notes/c2-t1zm/`.

## 1. The scan: the generator step's 6,000 units, emitted and not built

- **The code.** The install of this branch's head (`bin/achates --version`, which builds it), with one class replaced: `TvEmitter` compiled from `git show C2-T1n:frontend/emit/src/main/java/achates/emit/TvEmitter.java` (C2-T1n's head `06d18f4a9`) and put first on the class path. Under `frontend/`, `generator/` and `scripts/`, `git diff --stat main C2-T1n` names only `TvEmitter.java` and its test, so this is C2-T1n's emission.
  - *Checked on 50 programs* (seed 20261116, C2-T1n's): for ecj `c0000`, ecj `c0005` and javac `c0006`, the IR document, `Ir.lean`, `Funs.lean` and `Tv.lean` are byte-equal to C2-T1n's own packages (`wt/C2-T1n/build/gen/s20261116-n50/lean`, read only). For kotlinc `c0000` and `c0009` the IR document, `Ir.lean` and `Funs.lean` are equal and `Tv.lean` is not: C2-T1n's packages date from 2026-11-25 19:11 UTC, before its emitter commit `c541070da` (26th, 12:01 UTC), whose two command kinds (`achates_tv_callee_read_entry`, `achates_tv_callee_read_scope`) are in this scan's files and not in those.
- **The driver** (`docs/notes/c2-t1zm/ShapeScan.java`, in package `achates.cli`, compiled against the install's jars; not product code). It calls the differential's own route for generated programs and stops before any Lean build: `GenRun.run` with `DiffUnits.SEED_SET_FEATURES`, then `DiffUnits.generated(units, err, dir, compiler, entries)`, which compiles the sources under one compiler and writes each chunk's package and its artifact files (`.achates-ir.json`, `.achates-manifest.json`, `.achates-generated-unit`). `LeanBuild.prepare` is a deferred call there and is never made. So the packages are the ones `scripts/gen-step.sh --seed 20261116` writes with its defaults (count 9,999, chunk 5).
- **The command** (`docs/notes/c2-t1zm/run-scan.sh <root> 20261116 9999`): the sources once, then one JVM a compiler (`java -Xmx4g -cp <emitter classes>:<driver classes>:<install>/lib/* achates.cli.ShapeScan <root> 20261116 9999 5 <compiler> <cache>`).
- **The result.** Each compiler: exit 0, 2,000 units (1,999 of five programs and one of four). Not a cost record: ecj 1,183 s and javac 1,313 s wall beside each other; kotlinc 5,274 s, most of it the Kotlin compiler on 9,999 sources.
- **The seed.** C2-T1l's run takes the seed of its day, so its programs are others. Programs are drawn by seed and index, and the curve below is a straight line from the first hundred units on, so another seed gives other shapes at the same rate.

## 2. The shape rows

`docs/notes/c2-t1zm/shapes.py <lean-root> <out.tsv> <compiler>` writes one row for each method record of each unit. For a method `m` of program `G<dddd>`:

| Column | What it hashes (SHA-256, 16 hex digits) |
|---|---|
| **E**, the exact shape | the compiler; `m`'s IR record and manifest record; the IR and manifest records of every method, class and constant record `m` reaches by name, transitively, in name order. Source `line` fields are dropped, and `G<dddd>` is replaced by `G`. Nothing else is changed. |
| **O**, its own commands | the lines of `Tv.lean` whose subject is `m`: the id inside the line's `"active:<id>:<n>"` name if it has one, else the line's first quoted method id. These are `m`'s preparation commands, its `tv-kinds` and `tv-covered` lines and its theorem. |
| T | every line of `Tv.lean` that names `m` (so also its callers' commands) |
| S | as E, with every constant's value replaced by its type |
| A | as S, with `m`'s locals and parameters renamed by first occurrence |
| K, the kinds | the compiler, the emitter's `tv-kinds` line and the theorem's assumption lists |

- *Why `line` may be dropped:* `Ir.lean`'s term of a method has `id`, `params`, `ret`, `locals`, `body` and `outlines`, and no line number (read in the emitted files). The proof never sees one.
- *The compiler:* `Ir.lean`, `Types.lean` and `Tv.lean` do not name the compiler; `Funs.lean` names it in one comment a method. On the 50 programs, 2,589 of the 3,013 method records are byte-equal between ecj and javac but for that field (`gen.G0034#m1(IJ)I` is one of the 424 that differ). E keeps the compilers apart all the same.

Raw rows (not committed):

| File | Bytes | SHA-256 |
|---|---:|---|
| `build/C2-T1zm/scan/shapes-ecj.tsv` (601,947 rows) | 96,773,194 | `37d254fbae7c2fd1e804f2bdc4bbf0db15ae869e588dca643237debea1144087` |
| `build/C2-T1zm/scan/shapes-javac.tsv` (601,947 rows) | 97,979,528 | `3f042bde2fc6edfe26189d0aded077dbc3ec1827d5a0b500be31a6dbc85788c3` |
| `build/C2-T1zm/scan/shapes-kotlinc.tsv` (621,945 rows) | 104,305,107 | `4718739ce03705da24aa79543afd58a84772d19d3f83caf2f05b28ec53a68a40` |

## 3. The redundancy (`docs/notes/c2-t1zm/curve.py`, `cover.py`)

| | ecj | javac | kotlinc |
|---|---:|---:|---:|
| Units | 2,000 | 2,000 | 2,000 |
| Method records | 601,947 | 601,947 | 621,945 |
| With a theorem | 601,944 | 601,944 | 591,934 |
| With `tv-covered: no` (a record and no theorem) | 3 | 3 | 14; and 29,997 `REJECTED` records with no record in `Tv.lean` (three a program: kotlinc's `$default` functions and marker constructor) |
| Exact shapes (E) | 122,875 (20.4%) | 123,149 (20.5%) | 129,543 (21.9%) |
| Shapes seen once | 119,073 | 119,398 | 124,408 |
| Repeated shapes, and the theorems they hold | 3,802; 482,871 (80.2%) | 3,751; 482,546 (80.2%) | 5,135; 467,526 (79.0%) |
| Shapes seen 100 times or more; the unit where the last of them first appears | 278; unit 31 | 278; unit 31 | 247; unit 31 |
| Shapes seen 10 times or more; the same | 840; unit 707 | 828; unit 707 | 677; unit 923 |
| New shapes a unit over the last 200 units: mean (least, most) | 59.6 (51, 67) | 59.8 (51, 67) | 63.1 (53, 71) |
| Units with no new shape | 0 | 0 | 0 |
| E with more than one O | 0 | 0 | 0 |
| E with more than one T | 104 | 82 | 81 |
| Constants as types (S): classes; new a unit at the end | 87,843 (14.6%); 41.7 | 88,078 (14.6%); 41.9 | 90,115 (15.2%); 42.8 |
| Kinds (K): classes; new a unit at the end | 53,486 (8.9%); 25.5 | 53,541 (8.9%); 25.4 | 53,506 (9.0%); 25.4 |

**The curve: exact shapes seen after the first N units.**

| N | 1 | 10 | 50 | 100 | 200 | 300 | 500 | 750 | 1,000 | 1,250 | 1,500 | 1,750 | 2,000 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| ecj | 177 | 960 | 3,752 | 7,027 | 13,412 | 19,718 | 32,169 | 47,544 | 62,844 | 77,990 | 93,050 | 107,962 | 122,875 |
| javac | 177 | 960 | 3,752 | 7,030 | 13,418 | 19,732 | 32,212 | 47,626 | 62,955 | 78,133 | 93,236 | 108,191 | 123,149 |
| kotlinc | 172 | 929 | 3,779 | 7,216 | 13,950 | 20,611 | 33,758 | 49,981 | 66,136 | 82,113 | 98,013 | 113,768 | 129,543 |

- **Two populations.** The generator writes each program as fixed text with a few drawn constants (`M6Programs`: the `nullable*`, `uint*`, `ulong*`, `jdk*`, `sealed*`, data and default-value methods, and the classes' constructors and accessors) and as drawn code (`m0` to `m3`, `h0` to `h2`, `a0` to `a2`, `r0`, `pa`, `pb`, `make`, `use`, `gridSum`, `tableSum`). The fixed text gives few shapes, each thousands of times: `nullableBang` one shape in 9,999 methods, `nullableSafe` 31 in 9,999, `uintDivide` one. The drawn code gives a new shape nearly every time: in the second half of ecj's units, 4,981 of `m1`'s about 5,000 methods are new, and 2,833 of `a1`'s.
- **So the curve never flattens.** After the first 31 units every common shape has appeared, and from there each unit adds about 60 shapes that no other unit holds: 62,844 at 1,000 units, 122,875 at 2,000.
- **E decides O** (0 exceptions in 1,795,822 theorems): a method's own commands and theorem are the same wherever its records are the same. The 104 shapes with more than one T are small helpers (`h0`, `h1`, `r0`) with different callers; the lines that differ are the callers' commands.
- **The coarser summaries merge different shapes and still do not flatten.** Under javac, 2,692 kinds classes hold more than one exact shape (383,641 theorems), and 2,069 of the S classes do.

**What the first N units of a compiler hold** (ecj; javac within 0.1 point; kotlinc 5.6%, 10.8%, 15.9%, 26.1% and 51.1%): 100 units 5.7% of the shapes, 200 units 10.9%, 300 units 16.0%, 500 units 26.2%, 1,000 units 51.1%.

**A set that holds every shape k times** (`cover.py`: in generator order, a method is chosen when its shape has been chosen fewer than k times; the methods it reaches come with it; documents of at most 300 methods are filled program by program):

| | ecj | javac | kotlinc |
|---|---:|---:|---:|
| k = 1: chosen; with the callees they bring; share of the theorems; of the IR body bytes; documents | 122,875; 148,225; 24.6%; 63.5%; 507 | 123,149; 148,417; 24.7%; 64.9%; 507 | 129,543; 154,810; 26.2%; 63.0%; 530 |
| k = 2 | 126,677; 151,985; 25.3%; 64.3%; 520 | 126,900; 152,149; 25.3%; 65.6%; 520 | 134,678; 159,927; 27.0%; 63.7%; 548 |
| k = 3 | 128,733; 154,039; 25.6%; 64.6%; 527 | 128,931; 154,192; 25.6%; 65.9%; 527 | 136,819; 162,080; 27.4%; 64.0%; 556 |
| Shapes held fewer than min(k, times seen) times | 0 | 0 | 0 |

**With the first 100 units of a compiler whole** (their theorems count toward k and are in no document), k = 2: ecj 150,272 theorems in 514 documents and 30,108 in the whole units, together 180,380 (30.0% of the theorems, 69.0% of the IR body bytes), 421,564 not built; javac 150,446 in 515 and 30,108, together 180,554 (30.0%, 70.3%), 421,390 not built; kotlinc 158,408 in 543 and 29,608, together 188,016 (31.8%, 68.5%), 403,918 not built. All three: 548,950 of 1,795,822 theorems (30.6%). With k = 1 the shares of the theorems are 28.2%, 28.3% and 29.7%; with k = 3, 30.3%, 30.3% and 32.1%.

The two shares bracket the work: a theorem's time is not measured, so the set costs between its share of the theorems and its share of the IR body bytes (the drawn methods are the long ones: `m1`'s body is about 8,500 bytes of JSON, a constructor's 390).

## 4. C2-T1n's failures against the shapes

- **Nullable arguments** (kotlinc, 64 errors in a unit of eight programs): fixed text. `nullableBang` is one shape in all 9,999 programs, `nullableSafe` and `nullableLet` 31 each (their drawn constant). Any unit holds them.
- **The scalar join** (`gen.G0029#h0(I)J`, `gen.G0030#m0(IJI)J`, `gen.G0035#m0(ZJ)J` under ecj; `gen.G0034#m1(IJ)I` under javac): drawn code. Each is alone in its class under E, under S and under K, among the 601,944 theorems of its compiler. ecj's record of `G0034#m1` differs from javac's, and ecj's unit passed on the head where javac's failed.
- So no summary of a shape that this scan can compute would have named another method to stand for one of the four. What found them was the number of drawn methods run: the four lie in programs 29 to 35 of the first 50.

## 5. Memory: what a unit holds alone, and two at once

**C2-T1n's samples** (`wt/C2-T1n/build/C2-T1n/nullable-direction/generated-30-final/tv.memory.tsv`, 709,202 bytes, SHA-256 `47be9b69f1536723158fc4af19309bf0a6e44b9bf5862f34c936ba6b63bb6d4b`: the clean replay's 30 units, one worker, alone, every five seconds). The file has a column decision "C2-T1zl" did not read: `cgroup_anon_bytes`, the cgroup's anonymous memory.

| Reading over the 30 units | Value |
|---|---|
| Largest Lean RSS of a unit | 5.96 to 6.15 GiB |
| The cgroup's anonymous memory at that sample | 4.37 to 4.55 GiB (29 of 30 units within 0.03 GiB of 4.54); the largest of all samples is 4,890,570,752 bytes |
| Lean RSS less the cgroup's anonymous memory at that sample | 1.58 to 1.60 GiB |
| The cgroup's count less its anonymous memory | grows from 0.25 to 4.41 GiB over the run (the file cache) |
| Where a unit's top is | its last Lean process, in the unit's last sample (29 of 30 units) |
| Two Lean processes in one sample (the validation check), 2,146 samples | RSS sum up to 5.65 GiB while the cgroup's anonymous memory is 2.70 GiB |

**Two units at once** (this lane, 20:01 to 20:22 UTC, beside the scan's Kotlin compile). Units ecj `c0000` and javac `c0001` of seed 20261116, as emitted in section 1. Each unit's `Types`, `Consts`, `Funs`, `Ir` and `Tv` were built by the command its build trace in C2-T1n's package records (`LEAN_PATH=<library>:<unit> <toolchain's lean> <module>.lean -o … -i … -c … --setup <module>.setup.json --json`), with the setup files' paths rewritten to a copy of C2-T1n's library build (447 `.olean` files, 565 MB, last written 2026-11-26 12:00 UTC) and to the unit's own output directory. A sampler (`docs/notes/c2-t1zm/sample.py`) read each second the cgroup's `memory.current` and `memory.stat`, and `VmRSS`, `RssAnon` and `RssFile` of every process named `lean`.

| Reading | Value |
|---|---|
| Both `Tv` builds | exit 0, no error message (306 and 301 theorems) |
| Each `Tv` process at its top | RSS 4.29 and 4.60 GiB: anonymous 2.64 and 2.95, mapped files 1.65 and 1.65 |
| At the largest sum of the two | RSS 4,500,104 + 4,170,704 KiB = 8.27 GiB; anonymous 2,772,480 + 2,445,744 KiB = 4.98 GiB; mapped files 1,727,624 + 1,724,960 KiB = 3.29 GiB |
| The cgroup at that sample | anonymous 6.08 GiB, of which 1.11 to 1.12 GiB is the other processes' (the reading after both units ended); `file_mapped` 0.23 GiB (0.24 at most over the run) |

- So the two processes cost the cgroup 4.97 GiB of anonymous memory, the sum of their own, and 0.23 GiB of mapped files, where their RSS sums to 8.27 GiB. The 1.65 GiB of files each maps are the same files (the toolchain's and the library's `.olean` files), counted once, and most of them are charged to whichever container first read them.
- Raw samples: `build/C2-T1zm/e/two.tsv`, 1,308 lines, 160,070 bytes, SHA-256 `15203890ee90931d7dedbaff98eea0de016cc92033d917de6b2d3791aa4d028d`.
- *Not measured:* the unit's last step. The statement listing refuses to run outside a checkout (`check_statements: REFUSED, ACHATES_LISTING_CHECKOUT is absent …`), so the two units' tops are their builds' and not the 4.55 GiB of a whole unit, which C2-T1n's samples give. A unit's time beside nine others is not measured either (the person's rule on cost).
