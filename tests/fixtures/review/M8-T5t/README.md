# review/M8-T5t: `frontend/emit`'s tests start Lake through the checked route

The reviewer's set for M8-T5t (`docs/reviews/M8-T5t.md`; branch M8-T5's `plan/M8-tasks.md`, M8-T5t; decision "M8-T5b", round 9,
item 96 (ii), (iv), (vii); branch M8-T5's `docs/promise/proof-templates.md`, section 1).

**The property.** Every Lake start of `frontend/emit`'s tests (the two scratch builds of `LeanScratch` and EmitterTest's two
installed-Lean queries) is `<root>/scripts/lake.sh --root <root> -C <dir> <args…>`, the package and the arguments unchanged, with
`<root>` the checkout whose `lean/` the run reads, so that the route's check refuses, before Lake starts, the tree that Lake would
read. When `<root>/scripts/lake.sh` is no regular file, the helper refuses with the path and nothing starts. On a clean tree, the
run's output is Lake's alone.

`run.sh [<repo root>]` (about 2.3 CPU s; the JDK, `python3` (3.11 or later: `tomllib`), `localedef` with glibc's `en_US` and
`ISO-8859-1` sources (round 4) and `scripts/lake.sh`, no Gradle, no toolchain; three JVMs):

1. **The source.** EmitterTest's two queries are `LeanScratch.run(LeanScratch.lake(LeanScratch.leanDir(), "env", "lean", <file>),
   LeanScratch.leanDir(), "", 300)`; LeanScratch's `build` and `attempt` are `run(lake(dir, "build"), dir, "", timeoutSeconds)`.
   No other Lake or Lean start in `frontend/emit`'s sources by the literal forms of item 96 (2) and `List.of("lake"|"lean"`, a
   program named first (read with `find`, not git: the gate's copies are repositories with nothing added); the rule's own forms
   (7 seen, 6 texts not seen) are checked first.
2. **The helper on plants.** `tools/Probe.java` drives the branch's `LeanScratch.java`, compiled with `tools/Emitted.java` (a
   stand-in record: `LeanScratch` uses only `writeTo`), on plants under a scratch directory, with a stand-in `lake` first on `PATH`
   that records its physical working directory and each argument and, for a build, each `require` path of the package's
   `lakefile.toml` as its own process resolves it (the TOML decoded by `tomllib`, the path's real path from the package, as Lake's
   process reads it). Since round 4 it also records, in hex, its directory's bytes and each `require` path resolved from the UTF-8
   bytes of the decoded string, as Lake names a path whatever the locale (a path of another charset is no UTF-8 text; the probe
   reads the stand-in's records leniently). A plant is the route and the checked configuration (the three
   files of `lean/` and their copies under `lean/AchatesProof/BuildConfig/`), no repository. One line per case, compared with
   `expected/probe.txt`:

| Cases | Plant | Expected |
|---|---|---|
| `route.*` | clean; a `lean` link to it; an ancestor link; `lean/.`; the checkout | the exact argument vector, `<root>` the real parent |
| `missing`, `route-dir`, `route-dangling`, `route-fifo` × query, build, attempt | `scripts/lake.sh` absent, a directory, a dangling link, a FIFO | refused, the route's path named, Lake not started |
| `planted-file`, `planted-dir`, `planted-dangling` × 3 | `lean/lakefile.lean` the second opinion's six lines, a directory, a dangling link | the route's one line, Lake not started |
| `toolchain` × 3 | `lean/lean-toolchain` with a byte appended | the route's one line (the plant is checked, not the JVM's checkout) |
| `link-dirty` × 3 | a checkout whose `lean` is a link to `planted-file/lean` | the route's one line |
| `clean`, `link-clean`, `anc` × 3; `real.query`, `real.build` | the clean plant, through a link, through an ancestor link; the checkout | Lake started once, in the package, the arguments unchanged; its output alone |
| **`F1.*`** × 3 | **a clean `lean/` and the route beside `lean.planted`, which holds the second opinion's `lakefile.lean`; the run reads `lean.planted` directly (`f1-direct`) or through a checkout whose `lean` is a link to it (`f1-link`)** | **refused, Lake not started** |
| **`F2.*`** × 3 (round 2) | **`f2/x⏎/lean` (its parent's name ends in a newline) holds the second opinion's `lakefile.lean`, a clean `f2/x/lean` and the route beside it; read directly (`f2-direct`) or through a checkout whose `lean` is a link to it (`f2-link`)** | **refused, Lake not started** |
| `F1.f1-suffix` × 3 (round 2) | `f1-direct/planted-lean`, the plant again under a name that ends in the text `lean` | refused, Lake not started (F1's rule is a path component) |
| **`F3.*`** × 3 (round 2) | **a second JVM in `f3/`, `achates.lean.dir` the relative `lean` (`relative`) or `/proc/self/cwd/lean` (`proc-cwd`); a clean `f3/lean`, the second opinion's `lakefile.lean` in `f3/lean/lean`** | **Lake started in the checked `lean/` (or, for a build, in the package), or not at all** |
| **`F4.escape`**, **`F4.quote`** × build, attempt (round 3) | **`escape`: the clean checkout `f4/co\u0041` (a backslash in its name), its `lean/` configured as Gradle does, the planted sibling `f4/coA`; `quote`: the clean `f4/q` and the planted `f4/p`, configured as `f4/p/lean" #/../../q/lean` (`f4/p/lean" #` is a directory)** | **Lake reads the checked `lean/` through the package's `require`, or nothing** |
| **`F4.proc-cwd-up`** × build, attempt (round 3) | **the second JVM in `f3/`, `achates.lean.dir` `/proc/self/cwd/../f3/lean`: the clean `f3/lean` to the JVM; `jtmp/f3/lean`, planted, to Lake's process in the package under `jtmp`** | **Lake reads the checked `lean/` through the package's `require`, or nothing** |
| `F4.control.*` (round 3) | `clean` (build, attempt), `link-clean`, `anc`, `real` (build); `relative` (build, in the second JVM) | Lake started once; the package requires exactly the checked `lean/` |
| `F5.locale` (round 4) | a third JVM under `LC_ALL=en_US.ISO-8859-1` (the locale built by `localedef` under `LOCPATH`) | its `sun.jnu.encoding` is `ISO-8859-1` (else the F5 lines would judge nothing) |
| **`F5.byte`**, **`F5.utf8`** × build, attempt (round 4) | **the third JVM; `byte`: the clean checkout `f5/a/<E9>` (é in Latin-1), the planted `f5/a/<C3 A9>` (é in UTF-8); `utf8`: the clean checkout `f5/b/<C3 A9>` (é as a UTF-8 session names it), the planted `f5/b/<C3 83 C2 A9>` (the UTF-8 of `Ã©`)** | **Lake reads the checked `lean/` through the package's `require` (its bytes, as Lake's UTF-8 strings name them), or nothing** |
| `F5.byte`, `F5.utf8` × query; `F5.control.clean.build` (round 4) | the same plants; the clean plant's ASCII path | the query starts in the checked `lean/` (its bytes), or not at all; the control's build reads the checked `lean/`, or nothing |

**F1 (round 1; repaired by `65f3c1105`).** On round 1's branch the six `F1` lines read `lake started on a tree the check did not read`: the helper takes the parent
of the real path as `<root>` whatever the real directory is named, so the route checks the clean sibling `<parent>/lean` while Lake
reads `lean.planted` (`-C`, or the generated package's `require` path). `tools/real-lake.sh [<repo root>]` (not in `run.sh`; the
real toolchain, about 1.5 s) shows it with the real `lake` on `PATH`: in all four runs (query and build, direct and linked) Lake
prints `lakefile.lean and lakefile.toml are both present; using lakefile.lean` and `M8_T7_R7_CONFIG_EXECUTED`; the control, the
checkout's own `lean/` through the helper, is `exit 0, out [], err []`. A helper that refuses a real Lean directory not named
`lean` (an `AssertionError` naming both paths, before the route is built) passes every line of the set.

**F2 (round 2; repaired by `44d27b410`).** On round 2's branch the six `F2` lines read `lake started on a tree the check did not read`: the helper hands the route
`--root f2/x⏎`, and the route's `root="$(cd "$root" && pwd)"` drops the trailing newline, so the check reads the clean `f2/x/lean` while
Lake reads `f2/x⏎/lean` (`-C`, or the package's `require` path through the link). With the real `lake` (`tools/real-lake.sh`) the planted
`lakefile.lean` runs on the direct query and on the linked query and build (the direct build stops at the newline in the generated
`lakefile.toml`). **F3 (round 2; repaired by `44d27b410`).** The two `F3` query lines read the same: the helper checks the real path it resolved in the JVM, but
gives the route `-C <dir>` as configured, and the process already starts in `dir`, so `env -C` resolves it a second time from there
(`f3/lean/lean`). A helper that refuses a real path holding a newline and gives `-C` the real path of `dir` (or a route that keeps the
newline, with the same `-C`) passes every line; `-C dir.toAbsolutePath()` alone leaves `proc-cwd`.

**F4 (round 3).** The scratch builds write `leanDir().toAbsolutePath()`, as configured, into the TOML basic string
`[[require]] path = "…"`; Lake decodes the string and resolves the path in its own process, so the package can require a tree the route
did not check. On the branch the six `F4` attack lines read `Lake reads a tree the check did not read`:
- `escape`: `\u0041` is decoded to `A`, and Lake reads `f4/coA/lean`;
- `quote`: the string ends at the quote, and Lake reads `f4/p/lean`;
- `proc-cwd-up` (second JVM, in `f3`, `/proc/self/cwd/../f3/lean`): Lake's process is in the package under `jtmp`, and it reads
  `jtmp/f3/lean`.

With the real `lake` (`tools/real-lake.sh`), the planted `lakefile.lean` runs in all three builds. A helper that writes the path it
checked, `leanDir().toRealPath()`, with `\` and `"` escaped, passes every line. Escaping the configured text alone leaves `proc-cwd-up`;
the real path unescaped leaves `escape`.

**F5 (round 4).** The round-4 helper writes `tomlString(leanDir().toRealPath().toString())`: the checked path's *string*, in UTF-8
(`Files.writeString`). The JVM names paths by the bytes of `sun.jnu.encoding`, the locale's charset; Lean's strings are UTF-8, so Lake
names the path by the UTF-8 of the string it decodes. Under a Latin-1 locale the two differ for every non-ASCII path, and the round trip
`Path.of(real.toString()).equals(real)` does not see it (Latin-1 maps every byte). The route checks the bytes the JVM passes in `--root`
(the checked tree); the package requires another directory. On the branch the four `F5` build lines read `Lake reads a tree the check
did not read` (the stand-in's hex: `byte` requires `…/f5/a/c3a9/lean`, checked `…/f5/a/e9/lean`; `utf8` requires `…/f5/b/c383c2a9/lean`,
checked `…/f5/b/c3a9/lean`). The queries are not affected: their `--root` and `-C` are process arguments, which the JVM encodes in its
own charset. With the real `lake` (`tools/real-lake.sh`), the planted `lakefile.lean` runs in both builds. A helper that refuses a real path
whose UTF-8 bytes are not its bytes in `sun.jnu.encoding` (an `AssertionError` naming both paths) passes every line, and no real-Lake
plant runs.

| File | What |
|---|---|
| `run.sh` | the set (exit 0 when every check passes) |
| `reads` | what the set reads: `frontend/emit`, `scripts/lake.sh`, `lean/`'s three configuration files and their copies |
| `expected/probe.txt` | the judged lines of `tools/Probe.java` (`$T` the scratch directory, `$ROOT` the checkout) |
| `tools/Probe.java` | the driver (no `// achates-fixture` marker: a tool, not a fixture) |
| `tools/Emitted.java` | the stand-in for the emitter's `Emitted` record |
| `tools/real-lake.sh` | F1 (round 1), F2 and F3 (round 2), F4 (round 3), F5 (round 4; a third JVM under the Latin-1 locale) with the real Lake, and the control |
