# M12-T7h review set

Review: `docs/reviews/M12-T7h.md`. Run: `tests/fixtures/review/M12-T7h/run.sh [--deep] [<repo root>]`. No file here is an achates-fixture: the set is a driver, its tools and their expected lines.

**The property.** The replay's choice of a module's file, and so its refusals `not the package's file` and `not a module of the library` (`lean/AchatesProof/TvCheck/Replay.lean`; `Check.lean`'s root rule), give one verdict for one package whatever the checkout's build holds beside the library's modules and whatever order or extra entries the search path has. A module under a root of the library (`AchatesExec`, `AchatesProof`, `ProofRegression`) or of the toolchain is never taken from the package's build.

**What a state is.** A state changes one thing that the property says must not matter: the suite's root absent from the checkout's build, there as an empty directory, as a file beside no directory, or built; the package's own roots there (as files that are no module file, as directories, as the honest file of a forged package's module); a toolchain root's name there; a file under a library root that is no module of the library; the search path reordered, with a decoy before or between the trusted entries, or a decoy alone; an entry reached through a symbolic link. One state changes what does matter and is the control: a library root missing from the build.

| part | what runs | judged against |
| --- | --- | --- |
| 0. `roots` | the product's `checkoutRoot` on the name of each `[[lean_lib]]` of `lean/lakefile.toml` and on the root of its `[[lean_exe]]` | `expected/roots.txt`: the three libraries are roots of the checkout, `Conformance.Main` is not. A library added to the configuration and not to the rule (or the reverse) changes the lines |
| 1. `resolve` | `tools/Own.lean resolve`: the product's `ReplayConfig.resolveModule` (a package, a model of the suite, the suite mode with and without a replay directory), `baseModuleFile` (a base import's header) and the suite mode's command-line rule, on trees of empty files: 59 cases in 13 states. No file is read: the entry chosen is the subject. The toolchain's entry of the trees has a root that is a file beside no directory (`LeanChecker`, as the pinned toolchain has) and one that is a directory beside no file | `expected/resolve.txt`: each case's result in the first state, and a line for every state where it is another. Every such line is a file that is, or is not, at its owner's entry (a model built or not, a module of the replay directory's root found in the checkout when no directory is given, the library's root missing); none is a change of owner |
| 2. `replay` | hand-made packages (`tools/Mk.lean`: the toolchain's `saveModuleData`; no kernel saw a declaration) under state roots, a root whose `lean/.lake/build/lib/lean` holds the library's own files (hard links) and what the state adds; the library imported once, then the product's `layout` and the steps of `replayPackage` (`tools/Own.lean shared`) | `expected/replay.txt`, 27 lines |
| 3. `real` | the product's `layout` and `replayPackage` themselves, the library imported from the state root: the honest package where the checkout's build holds its roots; the control (the library's root not built). With `--deep`: the honest package in every state, the forged and the wider package where the build holds their roots | `expected/real.txt`, `expected/real-deep.txt` |
| 4. `suite` | the suite mode (`replayModules`) with a replay directory | `expected/suite.txt` |
| 5. `full` (`--deep`) | `scripts/tv-check.sh`, the whole check, in a copy of the checkout, on a real package (the CLI's, from `inputs/plant.ir.json`; Lake's build), a forged one (the kernel variant) and one with a source `ProofRegression/Shadow.lean`: the copy as built; the package's roots in the copy's build (the honest `Funs.olean` and `Tv.olean` among them); the suite's root absent, an empty directory, a file beside no directory; a caller's `LEAN_PATH` that names a decoy (the package's roots, the suite's root, directories of the library's roots; no module file) | the honest package's output and exit status are the same bytes in every state; the forged one is refused by `kernel` in its three; the third by `ProofRegression.Shadow: not the package's file` in all six. M12-T7g (the script builds the check before each start, the build's output on its stderr): the output compared is the script's stdout, where the script sends the program's stdout and stderr, and the script's stderr, read apart, is in every one of the starts the copy's build output and nothing else (the build run once more by the script's command line is the reference, Lake's job counter out, lines sorted) |

**The packages of parts 2 and 3** (five modules each, one theorem `True` in each, `Tv` importing `AchatesExec.Sem`, `Funs` and `Ir`):

| package | what it has more | wanted, in every state it runs in |
| --- | --- | --- |
| `honest` | nothing | `ok`, 5 added |
| `forged` | `Tv`'s theorem is `False` by `True.intro` | `rv.tv: (kernel) declaration type mismatch`, also where the checkout's build holds the honest `Tv.olean` |
| `own` | modules `Own` and `Own.Mod` | `ok`, 7 added, also where the checkout's build holds `Own/`, `Own.olean` and `Own/Mod.olean` (files that are no module file) |
| `shadow`, `suiteroot` | a source `ProofRegression/Shadow.lean`, `ProofRegression.lean` | `…: not the package's file`, with the suite's root absent, an empty directory, or built with a file at that name |
| `shadow-import` | `Tv` imports `ProofRegression.Shadow`; the file is in the package's build, with no source | `Tv: import ProofRegression.Shadow: ProofRegression.Shadow: not a module of the library` |
| `libfile` | the package's build holds files that are no module file at `AchatesExec/Sem.olean`, `AchatesExec.olean`, `AchatesProof.olean`, `Init.olean`, `Init/Core.olean`, `Lean.olean`; `Tv` imports those modules | `ok`, 5 added: none of them is read |
| `libevil`, `execevil` | `Tv` imports `AchatesProof.Evil`, `AchatesExec.Evil` (a theorem of `False`), a file of the package's build | `…: not a module of the library`, also where the checkout's build holds a file at that name |
| `toolevil` | `Tv` imports `Init.Evil`, a file of the package's build | `Tv: import Init.Evil: Init.Evil: no module file` |
| `toolroot` | a source `LeanChecker/Sub.lean` (a toolchain root that is a file beside no directory) | `package.root`: `toolchain module root LeanChecker` |
| `compare-import` | `Tv` imports `AchatesProof.Compare` | `…: not a module of the library`, whether the checkout's build holds the file or not |

**What the set catches, measured.** Parts 2 to 4 were run against `main`'s rule (the first entry of the search path that holds the name's root): a copy of the checkout with `main`'s `Replay.lean`, `Check.lean` and `ReplaySelfTest.lean`, the library built, and this set with its driver written for the old interface (`docs/reviews/M12-T7h.md`, "The set against `main`'s rule"). All three parts fail there: 13 of `replay`'s 27 lines, 1 of `real`'s 2 and 2 of `suite`'s 8 are other. `fresh/shadow` and `fresh/suiteroot` are accepted (`ok 6 0 0 6`: the request's condition); `pkg-roots/honest` and `pkg-roots/own` are refused (`Funs: not the package's file`), and `pkg-roots/forged` is refused by those words, not by the kernel; `shadow-import`, `libevil`, `execevil` and `compare-import` read `no module file` or `not a module of the library` by the state; `pkg-roots/Sx with a replay directory` reads the checkout's file (`Sx: short header`) and `fresh/ProofRegression.Plant with a replay directory` is decoded from the replay directory. Parts 0 and 1 call functions that `main` does not have.

| file | what it is |
| --- | --- |
| `run.sh` | the driver; `--deep` adds part 3's other pairs and part 5 |
| `tools/Own.lean` | calls the product's functions; prints, judges nothing |
| `tools/Mk.lean` | writes a module file by the toolchain's `saveModuleData` (`thm`, `bad`, `none`) or a file that is no module file (`garbage`) |
| `expected/*.txt` | the lines wanted |
| `inputs/plant.ir.json` | the IR document of part 5's package (the one of `review/M12-T9`) |
| `reads` | what the set reads of the checkout |
