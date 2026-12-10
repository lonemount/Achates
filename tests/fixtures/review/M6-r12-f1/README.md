# Review set M6-r12-f1

The reviewer's checks of M6-r12-f1 (builder, untrusted): the route tests' historical baselines as checked-in test resources, and
`memo_prepare` outside a tier. The verdict is `docs/reviews/M6-r12-f1.md`.

**The property** (PLAN §10.3 item 1; `docs/testing.md` section 7, the deep row; R12 of `plan/M6-tasks.md`; decision "C1-S2-f1"). Each
route test (`ImmutableRoutesTest`, `ImageRoutesTest`, `ToolImageRoutesTest`) compares the current code with the same historical source
tree as before the change, byte for byte, taken from its own test classpath and never from the repository's history. Those bytes are in
t0's Gradle key, so the history-free copy of `scripts/gate.sh --prove-t0-key` has them and a changed baseline runs the tests again.
`memo_prepare` outside a tier (`CONTROL` empty) hashes the same checkout to the same `MEMO_TREE` and writes no tier record; inside a tier
it writes the identity, START and ROW records it wrote before.

No file here is judged by the CLI: none carries the `// achates-fixture` marker. `run.sh` runs the checks.

| Check | Tool | What it reads | Fails when |
|---|---|---|---|
| 1 | `tools/baselines.py check` | the two `baselines/` directories (archive, README) | an archive's gzip bytes, decompressed tar, entry count or kinds, pinned paths, or pax commit id differ from `expected/baselines.tsv`; the README's SHA-256 or command differ from the pin |
| 2 | `tools/sources.py` | the three route tests; with `--deep` (`--walk`), every `.java` under `frontend/*/src/test/java` and `generator/src/test/java` | a reader's `getResourceAsStream` does not resolve, against its package, to its module's pinned resource; a route test has a `"git"` literal or a pinned revision; `ToolImageRoutesTest` does not call `ImageRoutesTest.setup()`; walk: any test statement has `"git"` and `"archive"` literals, or any literal is a 7+ digit prefix of a pinned revision |
| 3 | `tools/keys.sh fixed`; with `--deep` also `walk` | `fixed`: copies of `scripts/gate.sh`, what it sources, the init script, STATUS.md and the pinned files in a scratch root (R9's fixed list); `walk`: the checkout, where `gradle_left_out` greps the Java sources and build files | a baseline is under `gradle_left_out`, or flipping its hash leaves `gradle_tree` as it was; control: flipping a left-out note moves it, or a planted note, plan or script that no source names is in the key; the sets' rule: a planted set's `run.sh` is in the key (kept, or a change of it moves `gradle_tree`) where no code line names it or the directory, or is left out where one does (`fixed`: three planted source texts; `walk`: by this tool's own reading of the checkout's sources) |
| 4 | `tools/memo.sh` | `scripts/gate.sh` (sourced); a planted repository in a scratch directory | standalone: `step_identity` or `record` is called, stderr is not empty, or the rows are not one ok row; span and run_tier's own CONTROL: the identity is not the hashing shell's, the records are not START then ROW; any mode: `MEMO_FILES`/`MEMO_TREE` differ from `tree_files`/`tree_hash` of the checkout |
| 5 (`--derive`, by hand) | `tools/baselines.py derive` | the repository's history | `git archive <revision> <paths>` differs from the pinned tar (git's own gzip bytes are a note: they belong to git's version) |
| 6 (`--deep`, `--power`) | `tools/plants.sh`, `tools/plant_archive.py` | as checks 1 to 4 with the walks, on planted copies | any of the 29 plants below is not caught by its check |

**Plants** (each must fail its check; the unplanted planted root passes checks 1 and 2 first):
- B1 one gzip byte; B2 the same tar recompressed (gz pin); B3 the archive made from the working tree's sources (README: "Do not replace it
  with current product sources"); B4 one member's content (only the tar hash sees it); B5 the README's SHA-256; B6 the README's revision;
  B7 an entry outside the pinned paths; B8 a symbolic-link entry; B9 the pax commit id.
- S1 main's `ImmutableRoutesTest.java` (e63f2d49) byte for byte, with its `git archive cdf3e972` setup (the general scan and the reader
  check both fail); S2 a resource name that is not the pin; S3 the other module's baseline; S4 a `git archive` in another module's test,
  split over two lines, with a `"git"` in a comment; S5 a revision prefix as a literal in a generator test; S6 `ToolImageRoutesTest` without
  `ImageRoutesTest.setup()`.
- K1 `frontend/{jvmrun,cli}/src/test/resources/` added to `GRADLE_LEFT_OUT`; K2 only the CLI's `baselines` directory; each in `fixed`
  and in `walk`. K3 `_gradle_left_out` without its whole-directory line (a source that names `tests/fixtures/review` keeps no set), in
  `fixed` and in `walk`; K4 no set is ever left out; K5 a comment names the directory too (K4 and K5 in `fixed` only: in a checkout
  whose harness names the whole directory every set is kept, so the walk cannot tell them from the rule). Each is the real function's
  text with one part taken out; a plant that changes nothing is an error.
- M1 main's `memo_prepare` (no guard: the empty-CONTROL writes `/checkout-hash.identity` and `/records` the task fixed); M2 the guard
  inverted; M3 no START record; M4 no identity; M5 another directory hashed.

**Pins.** `expected/baselines.tsv` was derived from history on 2026-10-19 with git 2.43.0: `git archive <revision> <paths>` at the
repository root (the old setups' command; `ImmutableRoutesTest` ran it with the short revision `cdf3e972` from the checkout's root,
`ImageRoutesTest` with the full revision from `root`), and `git archive --format=tar.gz` for the README's bytes. Both decompressed
resources equal the plain archives byte for byte (`cmp`).

The gate portion reads a fixed list (R9; `reads`), about 1 CPU s (user and system; C2-T1h, with the three planted source texts of check 3): sourcing `scripts/gate.sh` twice, two archives, three sources.
`--deep` adds the walks (403 test sources today; `gradle_left_out` over the checkout) and the plants, about 11 CPU s (29 plants). Needs bash 5,
python 3, git, mawk. Check 5 reads history, so no tier runs it (a set's `--deep` that needs the commits would
fail in a history-free checkout, the very case the change makes work); it ran once at review time, all ok.

**C2-T1h (2026-11-18): the control of check 3 follows what the sources read.** Until then the control planted
`tests/fixtures/review/Planted-set/run.sh` and required it left out in both modes. Since C2-T2b (`cacd544c9`) `mutation/RunCatalog.java`
`tvReviewSets` lists `tests/fixtures/review` and reads every set's `run.sh`, and a Gradle test runs it on the checkout
(`MutateCommandTest.selfTestUsesTheSameRunnerAsTheGate`), so in the checkout every set is in t0's Gradle key and the walk's old control
was stale (red on `main` since that commit). Nothing is dropped: the three planted paths that no source names stay left out in both
modes; "a set no source names is left out" is held in `fixed` by the planted sources (a) and (b) and in `walk` whenever no code line
names the directory; "a set a source reads is in the key" is new, in `fixed` (b) and (c) and in `walk`; K3 to K5 show that each fails
when the rule is weakened.
