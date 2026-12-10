# `achates scan`: the readiness report

PLAN §6.5 and D14; M4-T7. `achates scan` tells the owners of a class path what Achates would do with it: for each method, whether the pipeline accepts it, and if not, why and on which source line. It is analysis only. It lifts, structures and checks, as `achates extract --closure` and `achates check` do, and writes no Lean. Nothing in it calls a model, reads a clock or depends on the host: two scans of the same class path write the same bytes.

```
achates scan --classpath <DIR|JAR>[:...] (--all | --entry <ID>...) [--compiler javac|ecj|kotlinc|assembler]
             [--report REPORT.MD] [--json SCAN.JSON]
```

The option may be repeated. Each element must be nonempty: a leading, middle or trailing empty element is malformed CLI usage, refused with exit 2 and its 1-based position. It is never silently removed or read as the working directory.

## 1. What is scanned

- `--all`: every method that has code (not an abstract or a native one), of every class of the class path. `<init>` and `<clinit>` are methods like the others, and the checker answers for them as it does for any method.
- `--entry <Class>#<name><descriptor>` (repeat the option): those methods, and, as `extract --closure` does (`docs/ir-spec.md` 7.1), every method they call. The entries are the methods the report counts; the methods that are only in a closure are listed under Methods with `entry: false` and are counted nowhere else (a refusal of a closure method shows in the entry that calls it, as `UNKNOWN_EXTERNAL`).
- Without `--report` and without `--json` the Markdown goes to standard output.

The verdicts are those of the manifest (`docs/ownership.md` section 8): the report holds what `achates lean` would be given, and has no verdict of its own. As the pipeline grows (M4 brings objects and calls), the same command gives richer answers with no change to this document's format.

## 2. Units

The class path is cut into *units*; each unit is lifted against its own search path with its own compiler, and a report row belongs to one unit.

- **A plain unit.** Every jar, and every directory whose class files lie directly under it (the path of a class below the directory is its name), together make one unit that searches all of them. Its name is the elements joined by `:`, as they were written.
- **A build directory.** A directory that holds class files rooted deeper than itself, as the output of `achates fixtures build` does (`<out>/<compiler>/<set>/<fixture>/<package>/<Class>.class`), is cut at the places the classes are rooted at: the root of a class is its file's path minus the path of the name the class declares. Each root is a unit that searches only itself, because one fixture's `p.A` is not another's. Its name is the root's path, below the element as it was written.
- **The compiler** is `--compiler`, or the one a unit's place names (`<out>/<compiler>/...`, as for `achates extract`); with neither the command exits 1. A unit of `kotlinc` searches the pinned `kotlin-stdlib` too, whose classes are not scanned.
- **The index chooses the classes.** A unit's classes are the index's (`docs/ir-spec.md` 2.6), and a class path that the index stops on stops the unit. Discovery of a build directory chooses the unit's roots, never its class inventory. A module descriptor is excluded by its class-file flag and version; a class called `module-info` is included. Jar entries beneath `META-INF/` are read as the index reads them. The pinned Kotlin library supplies platform classes, which are searched but not scanned.
- **Discovery failures.** A file called `*.class` that is not a class file, or that is not at the place its name says, is a *failure* (section 6). Discovery does not remove that file from the unit's index: if parsing it fails, the whole unit stops too. Other units continue.
- **An unreadable class stops its unit.** Every class file of a selected unit is parsed, including classes with no selected method. A file with a class-file header that cannot be parsed stops analysis of that whole unit: its methods get no verdict and it contributes no `closed_world` facts. This includes an unsupported class-file version or a truncated class file. It is distinct from an unrelated file without a class-file header, which is the failure in the preceding bullet. Other units continue.
- **Other pipeline failures** (a class that the JVM's verifier rejects, a lifter or checker failure after the class files were parsed) are retried class by class; only the classes that fail again are failures. Each retry searches the same whole unit; it never hides an unselected class from hierarchy analysis.

## 3. The Markdown report

The sections, in this order:

| Section | Content |
|---|---|
| Summary | the entries, accepted and rejected; the near-misses; the closure methods; the failures |
| Reason codes | the histogram: each code with the entries that have it and the number of reasons, and under it the details (`UNSUPPORTED_INSN` has the instruction, `UNSUPPORTED_TYPE` the descriptor), most frequent first; at most 20 details for each code, the JSON has all |
| Near-misses | the rejected entries that one change would unblock, grouped by their reason, the largest group first, each with its source lines |
| Hazard flags | the flags of the accepted entries (PLAN D14; `docs/ownership.md` section 8: `shift`, `division`, `narrowing`, `narrow-array`) and how many methods carry each |
| closed_world | outside constraints for accepted entries, then the class-file cross-check (section 7) |
| Failures | what the scan could not analyse |
| Units | each unit, its compiler and the number of its classes |
| Methods | one line for each method: unit, id, verdict, the reasons with their source lines, the hazard flags |

**Near-miss.** A *near-miss* is a rejected entry whose reasons all have one code and one detail: the checker names one construct (every occurrence of it), so a change of that construct, or a new pattern for it, is the one thing that stands between the method and a verdict of ACCEPTED *as far as the checker has looked*: a later step may find reasons that an earlier one hid. Two codes, or one code with two details, is two issues and no near-miss. A method that is blocked by a callee is a near-miss with the reason `UNKNOWN_EXTERNAL` and the callee as its detail, and is counted again when the callee's own reasons are fixed. The histogram of the near-misses is the list to propose new checker patterns from: such a proposal goes through the relaxation rule (PLAN §11.6).

**Hazards.** The manifest writes `hazards` for an accepted method only (they come from the IR with no analysis), so a rejected method has none.

## 4. The JSON

Schema `achates-scan/0.2` (M4-T7b). The earlier `0.1` array of overriders is replaced by an object containing two lists; the reader refuses the earlier schema, so old reports must be regenerated. UTF-8, `\n` line ends, one `\n` after the closing brace. A string is escaped as `docs/ir-spec.md` section 9, rule 3 (`"`, `\` and the controls below U+0020). The members come in this order, each on its own line, and an array of objects has one object to a line; there is no other member, and none is `null`.

| Member | Type | Meaning |
|---|---|---|
| `schema` | string | `"achates-scan/0.2"` |
| `mode` | string | `"all"` or `"entries"` |
| `classpath` | strings | the class path as given |
| `entries` | strings | the entries as given; `[]` for `all` |
| `units` | `{name, compiler, classes}` | `classes` is the number of classes in the unit; ascending `name` (UTF-8 bytes) |
| `summary` | `{methods, accepted, rejected, near_misses, closure_methods, failures}` | `methods` counts the entries |
| `reasons` | `{code, methods, occurrences, details}` | the histogram over the entries; `details` is `[{detail, methods, occurrences}]` for the reasons that have a detail. Most `methods` first, then `occurrences`, then code |
| `hazards` | `{flag, methods}` | the accepted entries that carry each flag; most first, then name |
| `near_misses` | `{unit, id, code, detail?, lines}` | section 3; `lines` ascending, each once |
| `closed_world` | `{outside, cross_check}` | `outside` is `[{unit, id, leaf_classes, cha_targets}]`, ascending unit then entry id; `leaf_classes` and `cha_targets` are sorted strings, each once. `cross_check` is `[{unit, target, overrider}]`, sorted by those three strings, each once. Section 7 |
| `failures` | `{unit, subject, message}` | `subject` is a class name or a file, `""` for the unit |
| `methods` | `{unit, id, entry, verdict, reasons, hazards}` | ascending `unit`, then `id`. `verdict` is `"ACCEPTED"` or `"REJECTED"`. `reasons` is `[{code, detail?, at?, line?}]` in the manifest's order (`at` a bytecode offset, `line` a source line, both only when the IR has them), empty exactly when `ACCEPTED`; `hazards` is empty when `REJECTED` |

Everything outside `methods`, `units`, `closed_world`, `failures`, `classpath`, `entries` and `mode` is computed from `methods`. `ScanReport.read` (`frontend/scan`) refuses a file whose computed members differ from what its methods give, as it refuses a schema string it does not know, an unknown or missing member and a verdict that does not fit its reasons: an edited report does not read.

## 5. `achates coverage --scan`

`achates coverage --scan SCAN.JSON` reads a report and adds notes to the coverage report (`docs/testing.md` section 9):

```
  scan scan.json: 8651 method(s) in 992 unit(s), 1724 rejected, 12 reason code(s) seen
  note: scan: 2 reason code(s) that the scan saw and no table lists (a reject fixture for each is the test writer's): MONITOR UNSUPPORTED_TYPE
  note: scan: 1 reason code(s) that a table lists and the scan did not see: NULL_ELEMENTS
```

The first note says which reason codes the tool gives on this class path that no table of `plan/coverage.toml` (up to the milestone) asks a reject fixture for; the second says which codes the tables ask for that the tool never gave. They are notes: a scan neither meets a requirement (a requirement is met by a fixture with a verdict and a reason that someone wrote down, never by what the tool does) nor fails the run. A file that does not read, or is not there, stops the check with exit 2.

## 6. Exit codes

- 0: the report is written.
- 1: the request cannot be answered as given: neither or both of `--all` and `--entry`, a class path element that does not exist, an entry that is not a method of a class of the class path, no compiler. Nothing is written.
- 2: the class path has an empty element (named by its 1-based position), the report is written and some class could not be analysed (the Failures section, `summary.failures`), or the report cannot be written. A failure is a failure of the tool or of the class file and is never a verdict: PLAN §7 has no reason code for it.

## 7. `closed_world`

From M4, every non-platform class on a unit's search path is an analysed class, whatever the selected entries (`docs/promise/assumptions.md` section 1, "Analysed classes"). Selecting methods does not remove classes from hierarchy analysis or the search for subclasses. Outside classes come from elsewhere: another jar the run was not given, a mock, a proxy, or a hidden class. The report's two lists have different meanings.

**Outside constraints (`outside`).** For each accepted entry whose manifest lists `closed_world`, report the leaf classes named by its activation and its CHA targets. The activation includes the entry and its transitive callees, including calls in unreachable code and outlines. Class seeds are the class types of parameters, locals and results, the class of an instance method or constructor, and `new` class names. Follow fields of class type transitively; a class-typed null constant alone is not a seed (`docs/ownership.md` section 8, item 7). A leaf is a record of kind `class`, with superclass `Object`, that no record names as `super` (IR 2.6, rule 4). Accepted entries and the presence of the word come from the checker; the scan does not classify types or change a verdict. CHA targets come only from calls with `dispatch: cha`, never from all `callees` indiscriminately. Objects met by the activation must be of each leaf class itself, and each CHA call's receiver must have an analysed runtime class. Meeting an object of an outside subclass, or an outside class that overrides a CHA target, puts that run outside A. Merely loading an unrelated mock elsewhere in the JVM does not.

**Class-file cross-check (`cross_check`).** Check every class of the unit, including classes with selected methods, against the reported leaves and CHA targets. A class that extends a reported leaf, directly or indirectly, is a pair of class names `(target, overrider)`. A class that overrides a reported CHA target is a pair of method ids: resolve the target in its class, superclasses and interfaces, then find subtypes that declare its name and descriptor with neither static, private nor abstract access. A target that is static, private or final, a constructor, or not found has no overrider. Both kinds are sorted and deduplicated in the report. When the lifter follows its text, this list is empty. A line is a finding against the lifter to record under Findings in `STATUS.md`; it is never another verdict, nor a class excused by an outside assumption. A read error stops the unit (section 2).

Before M4-T2a activates class records and instance calls in the lifter, the class-file pipeline cannot supply these facts. The report consumer is tested with valid hand-written IR checked by `OwnChecker`, against independently compiled class files, including a deliberately incomplete document that omits subclass records. The same consumer reads the lifter's documents on activation.

## 8. `achates eval-corpus`: a library, its scan, its counts and its differential

PLAN M7 task 2 (`plan/M7-tasks.md`, M7-T2). `achates eval-corpus` runs the scan of this document, three counts and the differential with the heap-shape monitor over the libraries that `realworld/libs.toml` pins (M7-T1), and writes one report.

```
achates eval-corpus --libs realworld/libs.toml --profile quick|deep|smoke --report REPORT.MD
                    [--only NAME]... [--jars DIR] [--scan-dir DIR] [--out DIR] [--chunk N] [--no-diff]
                    [--seed N] [--timeout-ms N] [--jobs N] [--cache DIR] [--cache-below DIR] [--root DIR]
```

`make corpus` runs it at the quick profile with `--report build/corpus.md`. RUNBOOK §4 gives the operator's two runs (`docs/runs/M7-quick.md`, `M7-deep.md`).

**The jars.** The command downloads nothing. `scripts/fetch-corpus-jars.sh [NAME]...` fetches the jars of the named libraries (all, with no name) and their dependencies into `realworld/jars/` (`--jars`; not committed) by the `url` of the file and checks each SHA-256. Before it reads a byte of any chosen library, `eval-corpus` checks every jar of its class path against the `sha256` of the file: a jar that is missing or differs is exit 2 with nothing written.

**The class path** of a library is its own jar, then the jars of its `[[library.dependencies]]` in the file's order, and for a Kotlin library the pinned standard library: the class path, never the module path (`docs/promise/assumptions.md` standing condition 1: one loader, one module). The compiler is `javac` for a `java` library and `kotlinc` for a `kotlin` one.

**The scan** is `achates scan --all` over that class path (sections 1 to 7), kept in the memo under the class files, the compiler and the code of the scan. The report written for the library holds the rows, failures and constraints of the library's own jar only: a dependency is searched and analysed, as any class of the class path is, and counted in its own library's report. Files, in `--scan-dir` (default `docs/runs/M7-scan/`): `<library>.md` and `<library>.json` (sections 3 and 4, schema `achates-scan/0.2`, byte for byte what `achates scan` writes for the same rows), and `intrinsics-<library>.txt`.

**The three counts**, in the report of each library:

- **(a) `typeSwitch` sites.** The `invokedynamic` instructions of the library's class files whose bootstrap is `java/lang/runtime/SwitchBootstraps.typeSwitch` (KS5's (C), `plan/M7.md` "Carried from M6"), with the sites of every other bootstrap beside them. Class files under `META-INF/` and module descriptors are not classes of the library.
- **(b) `kotlin/jvm/internal/Intrinsics` call sites** (KI2, `docs/notes/kotlin-intrinsics.md` section 3). The file `intrinsics-<library>.txt` has a tab-separated line for each of the methods that `Intrinsics` declares in the pinned standard library, in the class file's order, with the number of invocation instructions whose symbolic owner is `Intrinsics`, in every method of every class (constructors, generated methods and dead code included: bytecode sites, not executed calls), then a line for each descriptor met that the pinned class does not declare, marked `(not declared)`, then `total`. The command, with its libraries, is the note's column.
- **(c) Refusals of reducible code** (`plan/M7.md` "Carried from M2-S3"). Dead code: a rejected method whose one reason is an `UNSUPPORTED_INSN` at the first instruction that no path from the method's first instruction reaches (ASM's analysis of the class file; the mnemonic and the source line of the reason must agree). `kotlinc`'s `Unit`: `UNSUPPORTED_INSN:getstatic` reasons whose source line holds a `getstatic kotlin/Unit.INSTANCE`. These supersede the earlier proxy, a mnemonic "the subset translates", which since M4 also gives refusals of live code.

**The differential.** The accepted methods of the library's scan, but for the static initializers (a class runs one with no input; the report says how many), are sorted by id and cut into chunks of `--chunk` (25). Each chunk is lifted with its callee closure from the library's class path, checked, emitted and written as a Lake package under `--out` (default `build/eval-corpus/<library>/cNNNN`; never `build/fixtures-lean`, whose pack names two runs would share, `docs/notes/m6-flake9.md`, "Not changed, seen"). The unit is the one `achates diff` makes of a chunk of generated programs (`DiffUnits`), so each method's result is memoized under the same key as any differential result (`docs/testing.md` section 8), and is run at the profile with the monitor on. A chunk that the pipeline stops on is tried again method by method; a method that stops there is a failure line (`ir-extract-failed`, `structure-failed`, `lean-emit-failed`, `manifest-failed`, `internal-failure` or `internal-error`), a method that the chunk's checker does not accept although the scan did is a `verdict-differs` failure, and the run goes on. A result is classified as:

| Class | When |
|---|---|
| `pass` | every row equal and no violation |
| `violation` | a row whose outcomes are equal and whose JVM call the monitor flags (`heap-violation`) |
| `mismatch` | a row of two outcomes that differ (or that do not read) |
| `timeout` | a timeout on either side, or both sides timing out or diverging (never a pass, D13) |
| `failure` | the run of the method could not be made: a failure before the differential, a build that Lean refused, the model has no function for it, an input the harness cannot build (a class whose static initialiser fails in the harness JVM, or one that cannot be allocated), or a crash with no row to show |

**Inputs of a library method** (M7-T7; decision "M7-T4", item 5). Two things differ from a fixture's inputs (`docs/fixture-format.md` section 9), both options of this command, neither a change of the fixture rules:

- **Per-method bounds.** A library method has no header to carry a `bound`, so `realworld/libs.toml` carries it: under the library's `[[library]]` table, `[[library.bounds]]` tables with `method` (the scan's id, `<binary name>#<name><descriptor>`) and `bound` (one entry of 9.2's grammar, `<target> in <lo>..<hi>`, the parameter as `#<i>` or, when the class file has debug names, by name; `len(...)` and `elem(...)` as in a header). The command applies it to that method's inputs as the harness applies a header's `bound`: the edge values folded into the range, random values folded into it, the same build checks (the target exists and is of the kind its form needs; the range lies inside the type and holds two values at least; `Resolver.checkBound`). A `method` that the jar's class files or the scan do not list, or a target or range the method does not have, is exit 2 naming the libs file's line, with nothing written (the class files are read before any scan). The values: a parameter that reaches an array count gets `-65536..65536` when its type is signed, `0..65536` otherwise, and a narrower range only when a pin shows a reason. A bound is not an assumption of the verdict and not a loosened comparison (9.2, "What a bound is not"); pinned inputs stay unbounded. The bounds applied are listed in the report (Markdown, and JSON under `differential.bounds`), and they are part of each result's memo key (`Diff`'s `ranges` and `lengths`).
- **Objects without a constructor.** 9.1's rule 2 calls a class's no-argument constructor and then overwrites every field from the generator; a library class often has neither that constructor nor a `gen(int)` hook (M7-T3: 106 of 107 failures). Under `eval-corpus` such a class is allocated without running any constructor of its own, and its fields are then set as rule 2 sets them (`docs/ir-spec.md` 2.6 lists every instance field a class declares, so every one is overwritten). The facility is `sun.reflect.ReflectionFactory.newConstructorForSerialization` of the JDK's `jdk.unsupported` module with `Object`'s constructor as the one to run (`docs/notes/m7-t7-allocation.md` gives the reason). `validate`, the heap monitor's input checks and the root and footprint checks run unchanged afterwards, so an input that cannot satisfy `nonnull` is skipped as today. The option is part of each shape's wire (`RunShape`), so of each memo key. A class whose static initialiser fails in the harness JVM stays a failure line. A fixture class without a no-argument constructor stays a fixture error.

For each mismatch, violation or timeout with rows to show, the command writes the failing input rows beside the packages as a pin file in the format of `corpora/regression/` (`achates.diff.Pins`) and a `.txt` with both outcomes of each row, under `<out>/<library>/cases/`, and names the path in the report. The case is the rows the differential found, not a reduced one; M7-T3 classifies, reduces and pins.

**The report** (`--report`, Markdown; the JSON beside it, `.json` for `.md`, schema `achates-eval-corpus/0.1`, one object, integers and strings only). A summary row for each library; then for each: its jar and class path, the scan (methods, accepted, rejected, near-misses, failures), a table of its packages (methods, accepted, rejected, rate, near-misses, the differential's classes), the reason-code histogram with the details of `UNSUPPORTED_INSN` and `UNKNOWN_EXTERNAL` (the 100 most frequent in the Markdown, all in the JSON), the near-misses grouped by reason, the hazard flags, the callee-closure sizes (the methods a unit holds for each accepted method, itself not counted: 0, 1, 2 to 4, 5 to 9, 10 to 19, 20 to 49, 50 or more), the three counts, the differential's totals and every result that is not a pass; last, the times (scan, counts, units, Lean builds, differential), the only part that depends on the host. Everything else is a function of the class files, the code and the memo's contents.

**Exit codes.** 0: the reports are written and no accepted method has a mismatch, a violation or a timeout (failures of single methods and units are lines of the report). 1: the reports are written and one has. 2: the request cannot be answered as given (an unreadable or wrong libs file, an unknown `--only`, a profile that does not exist, a jar that is missing or differs, no `lean/` for the differential): nothing is written.
