# M5-mutdeep-f2, the nineteenth note: a rebuild from the same sources whose bytes differ from the install's

Architect, 2026-10-15, on `8fa6052d`. The answer to the builder's stop in item 18's MC2 measurement (`docs/notes/m5-mutdeep-f2-mc2-key-stop.md`; `docs/notes/m5-mutdeep-f2-domain-data/xi-checkpoint/measurements/`). The plan's text is the nineteenth note of 2026-10-15 to the fourth amendment (`plan/M5-tasks.md`); the decision is "M5-mutdeep-f2, step 1, a rebuild whose bytes differ from the install's".

## 1. The stop, read

- The stock java-patch MC2 call rebuilt `lift` with no patch, ran its smoke differential from an empty store, and compared the rows with MC1's: equal. Then `compareStandin` (`RunCatalog.java`:2143) found an entry of the stand-in's store that the checkout's store lacked after MC1, `extract/63/631de18f…`, and stopped with exit 2. That is MC2's own check doing what it is for.
- The key is the extraction's. Its `code` field (`ExtractionMemo.identity`) hashes the entries of each jar that `CODE_ANCHORS` were loaded from, `achates.lift.Lifter`'s among them: each entry's name and uncompressed bytes. The sources were the same (the builder's `diff -qr`), and 111 of the jar's 116 class entries were not.
- `plant`'s javac list is `--release 21 -encoding UTF-8 -Xlint:all -Werror -proc:none` (`compileMemory`, :1959). Its comment says "with the Gradle build's options (`JavaModulePlugin`)". The plugin sets the release, the encoding and the two lint words. Gradle adds `-g` on its own: `CompileOptions.debug` is true by default, and Gradle 8.10's `JavaCompilerArgumentsBuilder` then passes `-g` (the probe, A: its words). `plant`'s list restated the plugin and left out Gradle's default.
- `main`'s `plant` has the same list without `-g` (`git show main:mutation/RunCatalog.java`, :1213, a file-based javac). So the class is older than f2. On `main` nothing checks it: every java-patch mutant's module there differs from the install in nearly every entry. No verdict is wrong for it (a key that moves misses, and its result is computed), but MC1's sentence "the unpatched module, built by the same path, is the checkout's code" was never true byte for byte. f2's MC2 is the first check that reads it.

## 2. The class, and its neighbour

**The class:** a stand-in or rebuild made from the same sources as the install, whose bytes differ from the install's (compiler options, debug tables, `-parameters`, ordering, time stamps). A key that hashes code bytes then moves although no source did.

**Its neighbour, not a member:** a rebuild whose bytes differ only where no key reads them. That is the jar file's own bytes (entry times, entry order, compression), the copy's place on disk, and the other files of the install copy, which `copySafe` copies byte for byte. Keys read tool code by entries:
- `Hashes.code` and `jarContents` (the differential's `tool`, conformance's `harness`, evidence's `tool`): the jar's name, and each non-directory entry's name and uncompressed bytes, sorted;
- `ExtractionMemo.codeHash` and `contentHash`: each non-directory entry's name and uncompressed bytes;
- `HeapMonitor.codeHash`: each class entry's name and bytes.

They read jars by their file's bytes only on an input class path (`ExtractionMemo.jarFileHash`, `JvmRunner.classpathHash`): the fixtures' classes and the copied Kotlin standard library, never a rebuilt module. No key field holds a code location's path (the fields of `Diff`, `JvmRunner`, `Harness`, `EvidenceJudge` and `ExtractionMemo`, read at `8fa6052d`).

## 3. The probe

`run.sh` in this directory ran once in the exact environment its usage line gives (`env -i`: `PATH`, `JAVA_HOME`, `LANG`, `LC_ALL`), in a new scratch beneath `build/`. It took 3 min 17 s (9 min 31 s of user CPU). Output: `probe.out`; part C's rows: `patches.tsv`. It starts no Gradle, and its only achates command is part D's `fixtures build`, with `--no-cache` and the scratch's own empty store (still empty after).

- **A. Gradle's javac words.** From `gradle-language-java-8.10.jar` in the Gradle user home, `JavaCompilerArgumentsBuilder`'s string constants: `-g`, `-g:`, `-g:none`, `-proc:none`, `-XDuseUnsharedTable=true`, `--release`, `-encoding`, `-sourcepath`, `-s`, `-d`, `-classpath`, and others the build does not set. There is no `-parameters` among them: Gradle passes it only when a build adds it to `compilerArgs`, and this one does not.
- **B. Unpatched rebuilds by RunCatalog's route** (`compileMemory` at `8fa6052d`, the list a parameter; the install's other jars as `plant` takes them), each class entry compared with the installed jar's:

  | component | entries | typed list: equal | with `-g`: equal | Gradle's list: equal | with `-g -parameters`: equal |
  |---|---|---|---|---|---|
  | lift | 116 | 5 | 116 | 116 | 6 |
  | structure | 11 | 0 | 11 | 11 | 0 |
  | own | 48 | 4 | 48 | 48 | 6 |
  | emit | 58 | 5 | 58 | 58 | 7 |
  | ir | 111 | 9 | 111 | 111 | 11 |

  Lift's 111 are the builder's count. "Gradle's list" adds `-XDuseUnsharedTable=true` to the typed list with `-g`, and its bytes are the same. `kotlin` has no module (`plant` refuses it, as it does today). No entry is in only one jar under any list.
- **C. Every java patch of the catalog** (103: emit 12, ir 6, lift 48, own 37), applied to a copy of its component's sources as `plant` applies it. The copy sits outside any repository by `GIT_CEILING_DIRECTORIES`, and the sources are required to change. A first attempt without that ceiling applied nothing, silently, from inside the checkout. This is the reason `plant` checks `PATCH_EFFECT`.
  - Each patch compiles the same under the typed list and with `-g` (103 of 103 compile).
  - With `-g`, the entries that differ from the install's are, for every patch, only classes of the files the patch names (a top-level class and its nested ones): 1 entry for 75 patches, 2 for 10, 3 for 4, 4 for 10, 5 for 2, 6 for 1 and 9 for 1. No patch moves no entry.
  - Under the typed list, even the unpatched rebuild of lift differs from the install in 111 of its 116 entries (B).
- **D. The fixture build at two roots.** `fixtures build --no-cache` at the checkout's root and at a copy's (`tests/fixtures`, `versions.toml`, `STATUS.md`): 1,884 built at each, exit 0; 3,591 files, 3,138 of them class files, equal byte for byte (`diff -r` empty); 72.3 s and 67.8 s.
- **The first run of the probe** (`probe-nolocale.out`) left `LANG` and `LC_ALL` out of `env -i`. The JVM then named files in ASCII, and ECJ could not write the fixtures' non-ASCII class names: each build exited 1 with 2 errors, a different class failing at each root (`diff -r`: 2 lines). That is the probe's own environment, not the fixture build. Table L gives the runner's commands `LANG` and each `LC_*` as the CLI has them, and the usage line now does too. A fixture build that fails is a failure, never a pass: the run stops at it (phase B, `fixtures build failed`).

## 4. Decision

- **Δ1. An unpatched rebuild is the install's module only when it is shown to be.** Every `plant` with no patch (phase B's shared plant of each selected component, MC2's java-patch stand-in) reads back the jar it wrote, the way the keys read a jar: each non-directory entry's name and uncompressed bytes, as `ZipFile` reads them. It compares them with the installed jar of `shared/cli`, read the same way.
  - Any difference stops the run with exit 2, as MC2's other stops do, before any command runs on the rebuild: an entry in one jar only, bytes that differ, or a name twice in either. The stop prints the component, the count and the first entry by name.
  - MC2's checks stay exactly as approved and run after it: its suites, its rows, its key-presence check and (b)'s dump.
  - This is the check that MC1's "the unpatched module, built by the same path, is the checkout's code" needs. It holds by the install's own bytes, the only statement of what the build made.
- **Δ2. The route's list is the build's.** `plant`'s javac list gains `-g`, the one word of Gradle's list for these modules that moves a byte and that `plant` lacked. Of Gradle's other words, `-proc:none` is already there, `-XDuseUnsharedTable=true` moves no byte (B), and `-sourcepath`, `-s`, `-d` and `-classpath` are places that the in-memory file manager replaces. MC7's C12 stands: the runtime image is javac's only file-system input.
  - The list is restated once, in `plant`, with its source named. It is not what soundness rests on: Δ1 is. A build that changes its options, or a run whose JDK or class path differs from the build's, stops at its first rebuild, never moves a key, and never gives a verdict.
  - Table C's C12 row gains `-g`.
- **Δ3. What MC2 then shows, and what a patched rebuild moves.**
  - (a) An unpatched rebuild's keys are the control's. Its module's entries are the install's (Δ1). Every other file of its install is a copy. No key reads a code location's path or a tool jar's file bytes (section 2). So MC2's key-presence check, unchanged, passes exactly when the stand-in's suites computed and kept what MC1's did.
  - (b) A patched rebuild moves exactly what its patch reaches. It is made by the same function, in the same JVM, over the same class path and list as Δ1's rebuild, and its sources differ from that rebuild's only by the patch (`PATCH_EFFECT`). So the entries that differ from the install's are the classes javac makes differently from the patched sources: what the patch reaches, and only that. C measured it for all 103 patches. The keys that move are those that read the module's entries (today the extraction's `code`), and they move only when an entry differs.
- **Rejected.**
  - *The options read from the build:* the one word that differs, `-g`, is written in no file the runner can read. It is Gradle's default, not in `JavaModulePlugin`. `previous-compilation-data.bin` holds no options, and the jar's manifest holds only `Manifest-Version`. Reading it takes Gradle itself (its debug log's "Compiler arguments" line, or its internal builder over the task's spec). No runner command starts Gradle (MC5's environments, MC7's C12), and f2's paths hold no build file. A list read that way would still need Δ1: javac's output also depends on the JDK that runs it, the class path's content and the sources, and only the output covers them all.
  - *The stand-in built by the same Gradle task as the install:* Gradle in every java-patch mutant's root (its daemon, its user home and dependency cache, the plugin's compile), outside MC5's environments and the tracer's tables. That is a design round. And a Gradle build in another root is a rebuild too, so Δ1 would still be needed.
  - *The control also built by the stand-in's route:* not needed, because exact reproduction is attained (B). It would also be weaker: MC1's java-patch control would be another command than the tier's, its extraction computed under new keys, and "the checkout's code" would rest on equal results alone.

## 5. The sweep

Every rebuild and stand-in of the section, read at `8fa6052d`:

| site | member? | why |
|---|---|---|
| MC2's java-patch stand-in (`standins`, `plant(c, null, …)`) | member, fixed | the stop; Δ1 and Δ2 |
| phase B's unpatched plant of each selected component (`patchControl`; its dump is the java-patch mutants' dump control, MC2 (b)), in a run, in `--check-patches` (table C's short patch run) and in `--check-planting` | member, fixed | the same function; B: every component of today's catalog equal with `-g` |
| the other components' rebuilds (structure, own, emit, ir) | members, fixed | B: typed 0 of 11, 4 of 48, 5 of 58, 9 of 111 equal; with `-g`, all |
| every java-patch mutant's rebuild (`onePatch`, `checkPatch`, `checkPatches`, the self-test's two parallel plants of `own`) | members, fixed | the same function; Δ3 (b), measured by C. Their keys moved before too (any patch moves `code`). What changes is that each now differs from the install only by its patch |
| the runtime-or-rewrite stand-in, and every runtime and rewrite mutant | not members | no code is rebuilt: the CLI is the install's, and the root's Lean tree is copied and built cold; keys read the Lean sources (`lean-sources`, `lean`), not build products. Measured: the builder's runtime-or-rewrite MC2 call passed its key-presence check (W 999.4 s) |
| the shared fixture build (`fixtures build --root <root> --out <built>`) | not a member | D: the same bytes at the checkout's root and at a copy's; with the memo, it reads the checkout's compile entries, keyed by content. The overlay pass ("every result shown read, none computed") and K2 read it on every acceptance line |
| the dumps (shared, MC2's, mutants') | not members | documents, compared byte for byte (MC2 (b), `changedParts`); no key reads them as code |
| the overlay passes (item 17) | not members | C1: they run the listing's `control` and `shared` rows with the run's CLI; no rebuild |
| K (d)'s lines | not members | `KSteps` fills `<cli>` with A's or B's installed CLI for every row, `mc2` and `mc2-dump` included; no row runs a rebuild. A and B are each Gradle's `installDist` in its own tree, the build's own route on both sides, and K (a) compares their entries: that is the pair's check |
| the install copy and the jar file's own bytes | the neighbour | no key reads them (section 2) |
| the equivalence root and the proof builds (MC5 (b), MC6) | not members | Lean builds that keep nothing |
| the T series and the S rows | not members | they compare test reads and Gradle's outcomes, not code keys |
| the self-test's own javac uses (`RunCatalog.java`:4540, MC7's input family) and the CLI tests' stand-in compiles (`MutationCommandListingTest`, `SnapshotFifoTest`, the `-g` fixtures of five command tests) | not members | they compile their own sources, never a module of the install, and nothing compares them with an install |

## 6. Rows

| row | what | bound by | status | plant |
|---|---|---|---|---|
| Δ1 | an unpatched rebuild whose entries differ from the install's | the written jar, read back as the keys read a jar, equal to `shared/cli`'s; else exit 2 before any command on it | HELD | (δ1) `-g` removed, in a private copy of `mutation/`: phase B stops at lift's `achates/lift/BlockForm$Block.class`, exit 2, before any stand-in; (δ2) one byte of one class entry changed in a private copy of the install's jar: the stop names that entry; (δ3) a resource entry added there: the stop names it; (δ4) Δ1's check removed: MC2's key-presence check stops as at `8fa6052d` |
| Δ2 | the route's list | the build's list for these modules (Gradle 8.10's builder over `JavaModulePlugin`), restated once with its source; Δ1 bounds it | HELD by Δ1 | (δ5) `-parameters` added: Δ1 stops (B: lift 6 of 116 equal) |
| Δ3 (a) | an unpatched rebuild's keys | Δ1; the install's other files copied; no key reads a location's path or a tool jar's file bytes | HELD | MC2's key-presence check passes on the java-patch stand-in (the builder's next run); (δ4) |
| Δ3 (b) | a patched rebuild that moves more than its patch reaches | the same function, JVM, class path and list as Δ1's rebuild; `PATCH_EFFECT` | HELD | C: 103 of 103 patches move only classes of their patched files; (δ1) for the contrary: the typed list's unpatched lift already differs in 111 entries (B) |
| Δ4 | a rebuild by another javac, JDK, class path or list than the build's: a later module with options of its own, a JDK other than Gradle's, a stale install | none | REFUSED: Δ1 stops it, exit 2; never a key, never a verdict | (δ2) and (δ5): any input of javac that moves a byte stops alike |
