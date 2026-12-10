# M12-T7i review set: the listing program's start

Review: `docs/reviews/M12-T7i.md`. Driver: `run.sh [--deep] [<repo root>]` (no fixture marker; the plants are directories it builds under
`build/m12-t7i-review.*`, on the real Lake and the real pinned toolchain). `tools/mark.c` is the source of one plant's library.

## The property

At every start of `scripts/check_statements.lean` through `scripts/lake.sh`, before the program's own checks:

- **P1.** Every module root that the pinned toolchain's `lib/lean` or the checkout library's build holds is taken from that library. An
  input build or inherited `LEAN_PATH` entry holding such a root in any form is refused before the program starts: one line
  `lake: REFUSED, … holds the reserved module root <root> …`, exit 1, nothing on stdout. The roots are read from the two directories at
  each start.
- **P2.** An input holding no such root is listed as it was.
- **P3.** Nothing of the package decides which program starts or which libraries its process loads (round 1, F1).
- **P4** (round 2). The same holds at the start of the gate's fixpoint check (`scripts/build-generated.sh`, `fixpoint_check`), the second
  start the builder repaired with F1: a package the check must refuse is refused by the toolchain's `lean`, whatever the package's
  `.lake/build/bin`, `.lake/build/lib` or `lean-toolchain` hold, and a good package is accepted.

## The cases

`gate` cases run in the gate (23 starts, about 37 CPU s alone); `--deep` adds the rest (53 starts, about 63 CPU s). `CASES="a b"` runs only
those. Every refused case has its honest form: `base` (the same package without the plant), or the admitted case named beside it.

| case | part | plant | wanted |
|---|---|---|---|
| `base` | gate | the honest package, `-C <package>` | listed (the 211-byte listing every `listed` case must equal) |
| `init-mark` | gate | the toolchain's `Init/` linked, plus `Init.M12T7iMark` (an initializer that prints a mark), imported by a recompiled `Init.olean` | refused, `Init`; no mark |
| `init-dir-empty`, `init-olean-only`, `init-file` | deep, gate, deep | `Init` as an empty directory, as `Init.olean` beside no directory, as a regular file | refused, `Init` |
| `std-link`, `std-olean-link` | gate, deep | `Std` and `Std.olean` as links to the toolchain's own | refused, `Std` |
| `lean-dangling`, `lean-olean-dangling` | gate, deep | `Lean` and `Lean.olean` as dangling links | refused, `Lean` |
| `lake-dir`, `leanir-olean`, `leanc-olean`, `leanchecker-dir`, `lakemain-olean-link` | deep, gate, deep, deep, deep | the toolchain's other roots, by directory and by file | refused, the root |
| `exec-dir`, `proof-olean` | gate, deep | `AchatesExec/`, `AchatesProof.olean` | refused, the root |
| `checkout-<root>` | first gate, others deep | each other root the checkout's build holds today (read from the directory: `Conformance`, `ProofRegression`) | refused, the root |
| `build-link-std` | deep | the package's build is a link to a directory holding `Std/` | refused, `Std` |
| `near-names` | gate | `init`, `STD`, `lean`, `Init2`, `Ini`, fullwidth, dotless, Cyrillic and zero-width look-alikes of `Init`, `INIT.olean`, `Std.OLEAN`, `Init.lean`, `Init.ilean`, `Init.olean.private`, `Init.ir`, `libInit_shared.so`, … | listed |
| `inh-std`, `-slash`, `-link`, `-dots`, `-twice`, `inh-own-then-std`, `inh-exec` | gate (`inh-std`), deep | an inherited `LEAN_PATH` entry holding the root, spelled each way, repeated, after an honest entry | refused, the root |
| `inh-reordered` | gate | `LEAN_PATH` = toolchain library, checkout build, an honest entry, then the entry holding `Std` | refused, `Std` |
| `inh-std-relative` | gate | a relative entry, read from the caller's directory | refused, `Std` |
| `inh-relative-not-package` | deep | a relative entry naming nothing from the caller, while the package's directory holds `Std` under that name | listed |
| `inh-libraries`, `inh-own` | gate, deep | the two libraries (plain, with `/`, by links), empty entries, an entry with its own root (twice), absent entries | listed |
| `route-lean-honest`, `route-lean-std` | gate | `-C <checkout>/lean` (`make proofs`, `scripts/check-proof-statements.sh`), the module in an inherited entry; the same entry with `Std.olean` | listed; refused, `Std` |
| `route-none-honest`, `route-none-init` | deep, gate | no `-C` (`scripts/proofs.sh` 252) | listed; refused, `Init` |
| `route-schemas-lean` | deep | the `--schemas` start with an inherited entry holding `Lean.olean` | refused, `Lean`; no schema written |
| `root-added` | gate | a scratch checkout (the build hard-linked): the package holds `M12T7iLater/`; listed; then that root is added to the scratch checkout's build | listed, then refused, `M12T7iLater` |
| `root-both` | deep | the scratch checkout's build gains `Std/` | every start refused (`holds Std, a module root of the toolchain's library`) |
| `bin-env` | gate | `<package>/.lake/build/bin/env`: prints a mark and a forged listing line, exit 0 | **P3**: no mark; the honest listing, or a refusal with nothing listed |
| `bin-lean` | deep | the same as `bin/lean` (the builder's plant 15) | P3 |
| `lib-libdl` | gate | `<package>/.lake/build/lib/libdl.so.2` built from `tools/mark.c` by the toolchain's `clang` (a file the loader cannot read when that fails) | P3 |
| `lib-libm` | deep | `<package>/.lake/build/lib/libm.so.6`, a file the loader cannot read | P3 |
| `toolchain-file` | gate | the package's `lean-toolchain` names another installed toolchain (the last sibling of the pinned one under elan's `toolchains/`; `SKIP` when there is none) | P3 |
| `fix-good` | gate | **P4.** A package shaped like `build-generated.sh`'s planted `good` (a loop over `JResult JInt`), its five modules compiled into its build by the checkout's toolchain (no Lake build in a package) | the check accepts it |
| `fix-forged-lean` | gate | the `trap` package (the loop's result type is a synonym of `JResult JInt`: the bottom is not `div`) plus `.lake/build/bin/lean`, a script that leaves a mark file and prints the line of a passed check | refused by the real check (`the bottom is Classical.ofNonempty, not div`); no mark |
| `fix-trap` | deep | the `trap` package alone (the honest form of the refusal) | refused |
| `fix-forged-env` | deep | `trap` plus the same script as `.lake/build/bin/env` | refused; no mark |
| `fix-lib-libdl` | deep | `good` plus `.lake/build/lib/libdl.so.2` from `tools/mark.c` | accepted; no mark |
| `fix-toolchain-file` | deep | `good` with a `lean-toolchain` naming another installed toolchain (`SKIP` when there is none) | accepted |
| `fix-inherited` | deep | `trap`, with an inherited `LEAN_PATH` entry holding the `good` package's modules | refused: the package's own modules are read |
| `fix-relative` | deep | `good` named by a relative path (the default mode's `<out>` is relative) | accepted |

The P4 cases read the function `fixpoint_check` from `scripts/build-generated.sh` (`M12T7I_FIX=<a build-generated.sh>` reads another: the
power check) and call it with `LAKE_SH` and `leandir` set as that script sets them.

## Round 1 (2026-11-14, head `20f3103d3`)

- The branch: every P1 and P2 case passes; **`bin-env`, `lib-libdl`, `lib-libm` and `toolchain-file` fail** (F1).
- With F1's two-line repair applied to a copy of `scripts/lake.sh` (`M12T7I_START=<the copy>`): 45 of 45 pass.
- The power check, `M12T7I_START=<main's scripts/lake.sh, git show main:scripts/lake.sh>`: 33 of 45 fail (`init-mark` prints the mark).

## Round 2 (2026-11-14, head `0dfe999f5`)

- The branch: 53 of 53 pass under `--deep` (the 45 of round 1, F1's four among them, and the eight P4 cases); the gate part, 23 of 23.
- The power check of P4, `M12T7I_FIX=<main's scripts/build-generated.sh>`: `fix-forged-lean` fails with **exit 0** (the forged `lean`
  ran and the trapped package passed the check), `fix-lib-libdl` fails (the mark), `fix-toolchain-file` fails (the other toolchain's
  code rejects the pinned `.olean`); the other five pass (main's start has no word `env`).
