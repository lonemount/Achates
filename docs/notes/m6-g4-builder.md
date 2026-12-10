# M6-G4: builder step 3

2026-10-20, builder, lane S1 (cores 12–15), from `e6b5cdfb6` after the
trusted step. Step 0 round 3 is approved at `c22db4574`. This session takes
only section 7 step 3 of `m6-g4.md`; no gate, fixture, golden, catalog or
trusted-path change. The test writer follows on this branch.

## Reader boundary and representation

`DocumentInput.read` in the CLI is DF2's one reader: `IrReader.read`, the
closed construct restriction, package checks, `FunctionNames.of` over all
methods, and input/writer JSON equality. `JsonTree.Node` equality is
structural and ignores object-member order; its numbers are integers, so
there is no second JSON number normalization rule here. Equality failures
are `document-mismatch`, including invalid JSON from a writer. No JSON
parser or trusted-module dependency is added to `frontend/fixture`.

`FixtureBuild` receives a reader callback from the CLI. Its older overloads
remain for executable-fixture callers and refuse a document without a
reader. The build strips initial comment lines from the source bytes,
validates once, writes the exact remaining bytes as `document.json`, and
writes `methods.tsv` in document order. The index's lines are
`lifted<TAB><id><LF>` or `refused<TAB><id><LF>`. Selector resolution reads
only that index. A selector failure removes that document's output; no
failed document enters the suite. The Resolver's class-file and witness
entry points refuse documents. Index entries have inert `static: true`.

The index preserves the IR reader's method names, including unselected
Unicode-letter and punctuation names permitted by IR 2.2 and naming.md.
It splits an id at `#` and `(`; it does not parse that id as a header
selector. The initial reuse of `Selector.parse` there rejected those
valid documents, found at final review and covered by the `gø`/`z!`
regression. Only selectors use section 4's narrower grammar, unchanged.
Header line-ending lint likewise stops at the header for `.ir`; CR/LF
whitespace in its JSON body is valid under V-SYN-1 and survives the build
copy byte for byte. Header CRLF remains an error. Both cases have tests.

The extraction unit reads the copy and invokes the same reader within
`GoldenIr.unit`, compares the writer's value again, and checks the writer's
bytes with `OwnChecker.check`. It has no lift, rewrite or Lean emission.
Its ordinary content key includes both build files, selected entries and
each class it reads. Failures are not stored. `DocumentInput` joins
`OWN_CLASSES` and `mutation/nests.txt`; a code anchor hashes the entire
fixture module, including its index reader and Resolver. The new CLI
reader is also under `Affected.GENERATION`. An isolated resource loader
changes one byte of each CLI class's resource in turn; the existing
module-identity test changes each anchored module's bytes. Both move the
key. The tests also change each build file independently and demonstrate
a memo hit without another read.

The mutation key checker (`ClassFiles.NestReader`) requires the original
direct `List.of` of class constants in `OWN_CLASSES`, at most ten entries,
and recognizes the fixed `identity` loop's direct `nestHash` call. Its
declared CLI nests must equal `mutation/nests.txt`. The first broader test
run caught an overlong list and an indirect hash seam; this implementation
keeps the recognized form (seven CLI classes), adds only the new declared
CLI nest, and hashes fixture code through its whole-module anchor. No key
comparison or reader rule was relaxed. The synthetic selection plant was
also corrected to supply executable packs alongside the document: the
cover itself requires both pack sizes, even though document kinds belong
in that cover. These were failures in this task, corrected before the
final acceptance.

There is no user-facing reader switch. Package-private injection in the
unit and the golden/dump/evidence command objects supplies DP3/DP4's reader
seams. The refusing seam records every caller; with a control-built index,
listing invokes none, and golden, dump and evidence invoke it only inside
`GoldenIr.unit`. Its dump errors are `manifest-failed`; evidence's closing
judgment is `fail` with no result dependency, rather than a harness error.

`fixtures dump --generated 0` now bypasses the generator, as its existing
nonnegative-count option validation promises. Previously it called the
generator, which refused zero. This makes the scratch-root dump plant
independent of generated programs; defaults and every tier count stay as
before.

## DF6 site census and retained APIs

Computed again at this base with `rg` over `frontend/*/src/main`,
`mutation/*.java` and `scripts/*.sh`, using the note's rule: Resolver,
`GoldenIr.extract`, `Compilers`, `Ir.Compiler.valueOf`,
`FixtureBuild.build/classDir/wired`, `PackagePlan.plan`, `DiffUnits.fixtures`,
`FixtureList`, and readers of fixture-list JSON and expected paths. The
121 matching lines were inspected (`build/m6-g4-reader-sites.txt`, scratch).
No reader absent from DF6's table was found. Adapter/SourceSet/CompileCache,
the generated-program extraction sites, image routes, review-read and
determinism scripts, mutation K/row/listing readers, and generated-code
builds retain the readings already described in that table.

The execution readers select `Fixture.executable(set)` before extraction
(`diff`, and therefore affected, and `fixtures lean`); the differential's
unit loop also skips the kind. PackagePlan sees no Lean from a document.
Evidence's Resolver reads the index; its existing verdict/reason comparison
runs with no evidence kinds, class classification, monitor or run. It
writes no evidence file. Both full and explicitly selected comparisons
recognize stale document Lean/evidence files. Coverage skips documents
before resolution. Compilers rejects every unknown compiler at every
compiler-taking entry point. FixtureSelection counts no document pack,
while its kind cover still selects `ir`/`document`.

Computed the keep list by reading review-tool references and imports, not
only the note's named sets: HeaderParser.parse; Resolver's constructor,
Entry's constructor and id, Resolved and primary; Part's constructor;
GoldenIr's generated overloads, Generated accessors, Outcome.todo and
Outcome accessors, UnitExtraction, unit, collect and pack; PartFailures;
DiffUnits' constructors/fixtures and PackagePlan's members and helpers.
All existing signatures remain. No review-tool source or plant text was
edited. DF8 and the four review sets' 76 ownership-source plant texts are
unchanged by this step. The next reviewer step still takes the note's
listed sets. The test writer adds its catalog section after the existing
sections, preserving the titles of 3.14 and 3.15 (round 3 O6).

## Plants and acceptance

DP1 is in the fixture module's DocumentFixtureTest: extension, source,
compiler, forbidden fields, absent method parts, locations (including an
unmarked review document), stem collision, and compiler/Resolver refusal.
DP2 and DP3 are in the CLI's DocumentFixtureTest: five invalid IR families;
valid-but-forbidden constructs; flags/compilers/package and naming failures
including refused and overloaded methods; copy/index and selectors;
dropped-member, refusal, limit, internal and I/O seams; content keys and
memo reuse. DP4 exercises two documents and an executable Java refusal,
listing, goldens, dump, evidence's summary/rows, no runs/packs, failed units
excluded from diff/Lean, stale results, and caller recording. Coverage's
plant keeps the document-only rejection unmet; affected's plant changes
each reader path, input and golden. DP5 extends the mutation self-test and
FixtureSelection's self-test, including the manifest oracle, `.error`
parts, reader refusals, and a document as the only apparent pack of one.

The focused document tests pass. The final acceptance results follow below.

Final acceptance of the implementation:

- `./gradlew -q :frontend:fixture:test :frontend:cli:test :frontend:coverage:test :frontend:affected:test`: exit 0, 450.354 s wall. The first runs caught this task's key-reader integration and selection-plant errors described above; the final run is green. The two existing module tests' exact nest declarations also gained `DocumentInput`.
- Additional positive scratch-root CLI assertions (`lint`, `list --json`, `ir`, and golden update/comparison with both documents and the Java refusal) passed in the focused document test after that run. The subsequent index-name repair above has its own regression and final checks below.
- `bin/achates fixtures lint && bin/achates fixtures build --out build/fixtures && bin/achates fixtures golden`: exit 0, 15.336 s wall; 1,260 valid headers, 0 errors; 1,921 built units, 10 waiting parts; compile memo 1,842 hits and 0 compiles. IR 1,921/1,921 equal, manifests 1,921/1,921 equal, Lean 9,932/9,932 equal; none missing or changed.
- `bin/achates mutate --self-test`: exit 0, 34.897 s wall, `RunCatalog self-test: all checks pass`, including DP5's document cases.
- `bin/achates fixtures list --json > build/m6-g4-listing.json` and `java mutation/FixtureSelection.java frontend/cli/build/install/achates/lib build/m6-g4-listing.json --self-test`: exit 0; closed fields accepted, 140 kinds, the document-pack and document-kind plants pass.
- The installed CLI's shared nest reader also passes with exactly `DocumentDerivation DocumentInput ExtractionMemo GoldenIr Lifting NearMissCommand NodeFailures PackagePlan`.

Scratch logs: `build/m6-g4-modules-final.{log,time}`, `build/m6-g4-document-final.log`, `build/m6-g4-fixtures.{log,time}`, `build/m6-g4-mutate-selftest-final.{log,time}`, `build/m6-g4-selection.log` and `build/m6-g4-nests.log`. These are module/acceptance checks on lane S, not T1/T2 records. No gate, deep, patch census, mutation-catalog run, review request or golden update of the repository's fixtures ran here. The test writer, triage and reviewer steps remain as planned. Round 3's later measurements remain four DF8-limit cases (O3) and two statics pins on main (O4); this step changes neither.

## Frozen-state verification and handoff

All code was frozen before the last two commands below. The Resolver's
bounds and object-input helpers also reject documents at their own entry
points, including reflective calls; their signatures remain unchanged.
The fixture-module tests exercise both helpers explicitly.

- Required root command `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`: **exit 0**, 322.818 s wall (`build/m6-g4-frozen-root.{log,time}`).
- Four-module acceptance `./gradlew -q :frontend:fixture:test :frontend:cli:test :frontend:coverage:test :frontend:affected:test`: **exit 0**, 175.958 s wall (`build/m6-g4-frozen-modules.{log,time}`). This includes the final Unicode/punctuation index, JSON-whitespace and reflective-guard regressions. Earlier green root runs took 310.773 and 328.931 s; they preceded the last small boundary repairs and are not the frozen-state record.
- Post-repair fixture/golden checks: **exit 0**, the same 1,260 valid fixtures and equal 1,921 IR, 1,921 manifests and 9,932 Lean modules (`build/m6-g4-fixtures-after-index.{log,time}`).
- Post-repair mutation self-test: **exit 0**, 33.145 s wall, all checks pass; fixture-list/selection self-test: **exit 0**, 140 kinds (`build/m6-g4-mutation-after-index.{log,time}`, `build/m6-g4-selection-after-index.log`).

No run stopped in MutationNativeTraceTest. There is no new occurrence of
the known stop. No trusted source, fixture, golden, promise, governance or
build file changed in this builder step. No module dependency was added.
The progress line is `M6-G4 · builder step done; the test writer's step next`.

Final `make t0` before committing: **PASS**, exit 0; wall 39.6 s,
C 58.9 CPU s, f 1.74, judged 33.8 against S 240.0 CPU s, Q4/1,
limit 180 s; every row ok, no timeouts, crashes or mismatches. Log:
`build/m6-g4-t0.log`. The ordinary pre-commit hook runs T0 again; no hook
or approval bypass is used.

## R1 replay on `main` (2026-10-21)

Task M6-G4-r replayed this builder change after M6-G3 and M6-T4b-f1. The
item (m) preflight found `main` already an ancestor of `HEAD`. The prescribed
34-file pathspec port left exactly the ten files predicted by decision
"M6-G4-merge" unmerged, with no extra path:

- `docs/fixture-format.md`: both formats are retained. Stop fixtures keep
  section 14; checker documents are section 15, and every document reference
  moves with the heading. The admission, command and evidence paragraphs for
  both kinds remain.
- `docs/testing.md`: the stop-fixture extraction judgment and the document
  fixture's no-coverage/no-verdict-evidence rules are adjacent and unchanged
  in meaning.
- `GoldenIr.java`: one unit dispatcher keeps M6-G3's stop judgment, stale-file
  check and decided-failure reading, and adds the document unit and its reader.
  `DocumentInput.Refusal` shares `manifest-failed`; `Mismatch` is classified
  inside the existing runtime catch, so M6-G3's one four-branch catch body is
  unchanged. Lean and diff retain stop units long enough to judge their stop,
  omit document units, and run neither kind.
- `PartFailures.java` and `mutation/RunCatalog.java`: the closed error lists are
  unions: `stop-mismatch` and `document-mismatch` are both retained beside the
  common extraction, manifest and internal forms.
- `Coverage.java`: the single executable-kind predicate excludes both stop and
  document fixtures before resolution.
- `Fixture.java`: M6-G3's kind decision is widened to the one classification
  `EXECUTABLE`, `STOP` or `DOCUMENT`; `stop()`, `document()` and the executable
  filter all read it. The extraction-only selector removes documents but keeps
  stops for their shared judgment.
- `FixtureBuild.java`: M6-G3's post-compile directory seam and stop-unit checks
  remain, and the document reader/copy/index path is added. Java rejects two
  overloads whose final arguments are unrelated functional interfaces under
  `-Werror`, so the new reader-bearing entry point is named `buildDocuments`;
  every older signature remains.
- `FixtureList.java`: stop fixtures still list their `stop` and `entry` fields
  without judged entries; document fixtures resolve their entries and primary
  class from the method index.
- `HeaderParser.java`: a stop header still takes M6-G3's closed early path; a
  non-stop `.ir` then requires one or more method parts.

The Resolver's clean port is the shared choke point: document selectors come
from `methods.tsv`, stop fixtures have no judged entries, and every class-file,
bound, object-input and witness entry point refuses either non-executable kind.
`Compilers.known("document")` remains false; `memoized`, `classPath`,
`compileClassPath` and `compile` now use the same refusal as `version` and
`flags`, with no document special case.

DF6's site rule was recomputed on this tree over `frontend/*/src/main`,
`mutation/*.java` and `scripts/*.sh`. An explicit call/path sweep for Resolver,
`GoldenIr.extract`, the compiler entries, `Ir.Compiler.valueOf`, the
`FixtureBuild` entries, `PackagePlan.plan`, `DiffUnits.fixtures`, `FixtureList`,
fixture-list readers and expected-path readers found 101 lines
(`build/m6-g4-r-reader-sites.txt`, scratch); a deliberately broad lexical sweep
found 175 and was read to discard imports, types and `frontend/emit`'s unrelated
`Doc.Resolver`. Every caller is still in DF6's rows. M6-G3 adds no missing row:
its stop judgment is inside `GoldenIr`, its list/build/evidence paths are the
same rows, and the run/coverage sites use the shared executable classification.
No unlisted reader was found.

The first four-module run exposed two integration regressions in M6-G3's own
plants: filtering stops before Lean/diff skipped their mismatch judgment, and a
fifth catch branch split the shared unit classifier. Both plants stayed
unchanged and now pass in the focused `StopFixtureTest` plus
`DocumentFixtureTest` run. Final acceptance is recorded in the R1 STATUS line.

R1's final checks, on lane S2 (four cores, cpuset 16–19), all passed:

- the focused stop/document CLI tests, then the required four-module command
  (543 CLI tests included), exit 0; the final four-module run took about 255 s;
- all 103 Java patches apply under `git apply --check -p1`, with nothing
  printed;
- `bin/achates mutate --self-test`, exit 0, `RunCatalog self-test: all checks
  pass` (DP5 included);
- `fixtures build --out build/fixtures`, 2,043 built, 89 waiting parts, no
  error; `fixtures golden`, all 1,956 IR documents, 1,956 manifests and 10,108
  Lean modules equal, nothing missing or failed;
- decision "M4-S3", item 11's root Gradle command, once before the commit,
  exit 0 in about 313 s.

The initial four-module run was red only on the two unchanged M6-G3 plants
described above (543 CLI tests, two failures); it was not accepted or hidden.
No fixture, golden, catalog, review set, trusted path, budget or gate changed.
R1 deliberately runs no gate; the replay remains in progress for R2.
