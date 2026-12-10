# ExDarkoFalse

An SV-COMP task, adapted by `achates adapt` (M4-T8b; `docs/fixture-format.md` section 13).

- Upstream: https://gitlab.com/sosy-lab/benchmarking/sv-benchmarks
- Commit: 4722a2aeea224f89669edb1d4eba8a9bb8324f4c
- Path: java/jpf-regression/ExDarko_false/Main.java
- SPDX: Apache-2.0
- License files: `LICENSE.Apache-2.0.txt` (upstream `java/jpf-regression/LICENSE.Apache-2.0.txt`)
- Upstream verdicts (`java/jpf-regression/ExDarko_false.yml`): valid-assert = false, no-runtime-exception = true
- Task: `ExDarko_false`, in the set `jpf-regression`; the class is `ExDarkoFalse` in the package `jpf_regression`.

## What was adapted

1. A header of the fixture (`source`, `feature`, `compilers`, `milestone`), a note and the line `package jpf_regression;` were added at the top.
2. The class that holds `main` is named `ExDarkoFalse` (4 use(s) of its name, in code).
3. The import of `org.sosy_lab.sv_benchmarks.Verifier` was removed.
4. `main(String[] args)` is `entry(int nondet0, int nondet1, int nondet2)`. Each parameter stands for one call, in source order:
   - `nondet0` (int): `Verifier.nondetInt()`, line 32 of the upstream file.
   - `nondet1` (int): `Verifier.nondetInt()`, line 33 of the upstream file.
   - `nondet2` (int): `Verifier.nondetInt()`, line 34 of the upstream file.
5. 1 `assert` statement(s) became `{ if (!(c)) throw new AssertionError(m); }`: a failed assertion is an `AssertionError` that leaves `entry`.
6. 0 `Verifier.assume(c);` call(s) became `{ if (!(c)) return; }`.

## What rule 3 read

`licenses.md` rule 3: the texts read for the copied files, and each statement or entry in them that names a license no covering license file states, with the case that let it through.

- Rule 3 read: `README.md`
- Rule 3 read: `java/README.md`
- Rule 3 read: `java/jpf-regression/README.txt`
- Rule 3 read: `.reuse/dep5`
- Rule 3 read: `LICENSES/LicenseRef-in-text-file.txt`
- Rule 3 statement: `README.md`, line 51, share of the tree, at its root: "Most of the programs are under an open-source license such as Apache 2.0 or GPL." (read with ["# Collection of Verification Tasks", "## Repository Description", "### License"])
- Rule 3 statement: `.reuse/dep5`, line 167, LicenseRef that adds nothing "The license can be found in a file named License.txt (or similar) in the respective directory.\n": "Files:\n c/array-cav19/\n c/array-crafted/\n c/array-examples/\n c/array-fpi/\n c/array-industry-pattern/\n c/array-lopstr16/\n c/array-memsafety/\n c/array-memsafety-realloc/\n c/array-multidimensional/\n c/array-patterns/\n c/array-programs/\n c/array-tiling/\n c/aws-c-common/\n c/bitvector-loops/\n c/bitvector-regression/\n c/busybox-1.22.0/\n c/busybox-1.22.0-todo/\n c/eca-programs/\n c/eca-rers2018/\n c/float-benchs/\n c/float-newlib/\n c/floats-cbmc-regression/\n c/floats-esbmc-regression/\n c/forester-heap/\n c/heap-data/\n c/heap-manipulation/\n c/ldv-challenges/\n c/ldv-challenges-todo/\n c/ldv-commit-tester/\n c/ldv-commit-tester-todo/\n c/ldv-consumption/\n c/ldv-linux-3.0/\n c/ldv-linux-3.0-todo/\n c/ldv-linux-3.12-rc1/\n c/ldv-linux-3.12-rc1-todo/\n c/ldv-linux-3.14/\n c/ldv-linux-3.14-todo/\n c/ldv-linux-3.14-races/\n c/ldv-linux-3.16-rc1/\n c/ldv-linux-3.16-rc1-todo/\n c/ldv-linux-3.4-simple/\n c/ldv-linux-3.7.3/\n c/ldv-linux-4.0-rc1-mav/\n c/ldv-linux-4.0-rc1-mav-todo/\n c/ldv-linux-4.2-rc1/\n c/ldv-linux-4.2-rc1-todo/\n c/ldv-memsafety-bitfields/\n c/ldv-multiproperty/\n c/ldv-multiproperty-todo/\n c/ldv-races/\n c/ldv-sets/\n c/ldv-validator-v0.6/\n c/ldv-validator-v0.6-todo/\n c/ldv-validator-v0.8/\n c/ldv-validator-v0.8-todo/\n c/list-ext-properties/\n c/list-ext2-properties/\n c/list-ext3-properties/\n c/list-simple/\n c/loop-acceleration/\n c/loop-crafted/\n c/loop-floats-scientific-comp/\n c/loop-industry-pattern/\n c/loop-invgen/\n c/loop-lit/\n c/loop-new/\n c/loop-zilu/\n c/loops-crafted-1/\n c/memory-alloca/\n c/memsafety/\n c/memsafety-bftpd/\n c/memsafety-ext/\n c/memsafety-ext2/\n c/memsafety-ext3/\n c/nla-digbench/\n c/nla-digbench-scaling/\n c/openbsd-6.2/\n c/psyco/\n c/pthread-C-DAC/\n c/pthread-atomic/\n c/pthread-complex/\n c/pthread-divine/\n c/pthread-driver-races/\n c/pthread-lit/\n c/pthread-memsafety/\n c/pthread-nondet/\n c/pthread-wmm/\n c/recursified\u005floop-crafted/\n c/recursified\u005floop-invariants/\n c/recursified\u005floop-simple/\n c/recursified\u005fnla-digbench/\n c/recursive/\n c/recursive-simple/\n c/recursive-with-pointer/\n c/reducercommutativity/\n c/regression/\n c/signedintegeroverflow-regression/\n c/sqlite/\n c/termination-15/\n c/termination-15-todo/\n c/termination-crafted/\n c/termination-crafted-todo/\n c/termination-crafted-lit/\n c/termination-crafted-lit-todo/\n c/termination-dietlibc/\n c/termination-memory-alloca/\n c/termination-memory-alloca-todo/\n c/termination-memory-linkedlists/\n c/termination-memory-linkedlists-todo/\n c/termination-numeric/\n c/termination-recursive-malloc/\n c/termination-restricted-15/\n c/termination-restricted-15-todo/\n c/uthash-2.0.2/\n c/verifythis/\n java/algorithms/\n java/java-ranger-regression/\n java/java-ranger-regression/\n java/jayhorn-recursive/\n java/jbmc-regression/\n java/jdart-regression/\n java/jdart-regression/\n java/jdart-regression/\n java/jpf-regression/\n \u005f\nCopyright: unknown\nLicense: LicenseRef-in-text-file" (read with [])
