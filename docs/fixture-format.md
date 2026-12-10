# Fixture format

The reference for the test writer and for the code that reads fixtures (`achates fixtures`, `achates evidence`, the coverage rule, the differential harness). PLAN §6.4 gives the idea; this file is the exact rule. Where the two differ, this file governs and PLAN §6.4 is out of date.

This is format v2 (M1-T10a; decision "Fixture format v2" in `docs/decisions.md`). It closes the 17 gaps the test writer found in v1 (M0-F2). v2 adds the fields `milestone`, `covers` and `bound`; lists for `evidence` and `witness`; the code-to-evidence table (section 6.1); the hooks for object inputs (section 9); and the admission stages (section 10). A v1 header that has `milestone` added is a valid v2 header.

A fixture is one source file with a header comment. The harness compiles it, extracts the methods the header names, and checks the verdict and the declared evidence (PLAN §9.4). A file whose header is malformed, or whose evidence fails, is an error and does not enter the suite. It is never skipped without a message.

**PLAN §9.4 is not weakened by anything here.** Every reason code whose kind needs evidence other than `none` needs that kind's passing evidence, attributed to the method it rejects (sections 6.1 and 6.2). Sections 10 and 6.1 say when that evidence is first checked.

## 1. Which files are fixtures

| Root | Holds | Extensions |
|---|---|---|
| `tests/fixtures/java/document/` | checker documents (section 15), only here | `.ir` |
| `tests/fixtures/java/{spec,ownership,tricky,pitfall}/`, `tests/fixtures/java/promoted/<origin>/` (`<origin>` is `gen`, `real`, `review` or `mutant`; section 3, `source`) | Java fixtures, and the assembler listings that no compiler can produce (section 7) | `.java`, `.asm` |
| `tests/fixtures/kotlin/…` (same subdirectories) | Kotlin fixtures | `.kt` |
| `tests/fixtures/public/<set>/<OrigClass>/` | mined public programs (`CATALOG.md` section 7) | `.java` |
| `tests/fixtures/review/<task>/` | the reviewer's fixtures | `.java`, `.kt`, `.asm` |

- Under `java`, `kotlin` and `public`, every `.java`, `.kt`, `.asm` and `.ir` file is a fixture, and its first line must be the marker (section 2). A file without the marker is an error. A `.ir` outside `java/document/<Name>.ir` is a location error, including a marked file under `review`. Other file types (`LICENSE`, `SOURCE.md`, `run.sh`, `.lean`) are ignored.
- Under `review`, only files that start with the marker are fixtures; the rest (such as `run.sh`) are the reviewer's own.
- The harness reads these roots and no others. `tests/fixtures/expected/` holds the recorded results (goldens and evidence), written by the tool; the test writer never edits it.
- **A fixture is one file, compiled and keyed alone.** The compile unit of a fixture is that file and nothing else; it may not name a class of another fixture. Each file is compiled into its own output directory per compiler, so two fixtures that declare `ownership.Box`, or a Java file and its Kotlin twin (same stem, same package), never meet on one classpath. The key of a fixture is its path relative to `tests/fixtures/`; the key of a judged method is `<path>::<id>` (section 8). The recorded results in `tests/fixtures/expected/` and the coverage rule use these keys, not the bare id. Helper classes need no naming rule (`Box`, `Node` are fine).

## 2. The header

The header is the first block of the file, before `package` and before any other text.

- Line 1 is exactly `// achates-fixture`.
- Every following line, up to the first line that does not start with `//`, is one of:
  - `// <key>: <value>`: a field. The key is one of the names in section 3, lower case. The value is the rest of the line, with leading and trailing spaces removed. It may not be empty. Nothing after the value is a comment: the parenthesised notes in PLAN §6.4's example are explanations there and are not part of the format.
  - `//` alone (nothing else on the line): ignored, for spacing.
- The header ends at the first line that does not start with `//` (usually a blank line). Prose about the fixture goes after that line, as ordinary comments.
- The syntax is the same in `.java`, `.kt` and `.asm` files. Line endings are `\n`. Tabs are not allowed in a header line.
- A key twice in one part (section 4) is an error; so is an unknown key, a missing required field, or a field the verdict forbids.

The harness parses headers itself, with no dependence on the compiler. It reports errors as `<file>:<line>: <rule>`.

## 3. Fields

Document fixtures use `source: ir-document`, with the catalog name in `feature`; `covers` is not required and is forbidden, as are `evidence`, `witness` and `bound` (section 15). No other extension takes this source.

| Key | Required | Value |
|---|---|---|
| `source` | always | `jvm-spec`, `ownership-rule`, `tricky-source`, `pitfall`, `public:<set>` or `promoted:<origin>-<id>`. `<set>` and `<id>` are single tokens of `[A-Za-z0-9._-]+`: `<set>` is the SV-COMP set (`jbmc-regression`); `<origin>` is `gen`, `real`, `review` or `mutant`, and `<id>` the seed, the library, the review id or the mutant id (`promoted:gen-1234`). **The file is `promoted/<origin>/<Origin><NNNN>.<ext>`: one directory per origin, not per seed** (`CATALOG.md` section 8; the lint takes `promoted:<origin>` without an id too). `feature` is the file's stem. |
| `feature` | always | One token, `[A-Za-z][A-Za-z0-9_.:]*`. For `jvm-spec`, `tricky-source`, `pitfall` and `ownership-rule` it is the catalog name of the entry (`Arith`, `ShiftConstCount`, `OwnStoreParamToField`), not the reason code. For `public:<set>` it is the original class name (`<OrigClass>`); for `promoted:<origin>-<id>` it is the file's stem. The catalog's spelling counts: the coverage rule counts fixtures per feature. |
| `compilers` | always | A comma-separated set of compilers (section 5). |
| `milestone` | always | A token on PLAN §14's road: the first milestone whose gate runs the entry (section 3.1). |
| `verdict` | for every entry | `ACCEPT` or `REJECT`. |
| `reason` | `REJECT` only | The reason codes the checker must report (section 3.2). Forbidden for `ACCEPT`. |
| `evidence` | for every entry | `diff+monitor` (accept), `none`, or a comma-separated set of `monitor`, `shared-vs-copied`, `static-write`, `static-read`. Which one each verdict needs is in section 6. `none` and `diff+monitor` are never combined with another kind. |
| `witness` | evidence has `monitor`, `shared-vs-copied` or `static-write` | `<Class>#<method>`, or a list of `<kind>=<Class>#<method>` (section 8), one per kind needing a witness. Forbidden with `diff+monitor`, `none` and `static-read` alone. |
| `covers` | `ownership-rule`, `tricky-source`, `pitfall`; optional otherwise | A comma-separated list of coverage tokens (section 3.3). |
| `bound` | optional, `ACCEPT` parts only | Input bounds for the differential run (section 9.2). |
| `method` | optional | Starts a per-method part (section 4). |
| `stop` | stop fixtures only | `<binary-class> <rule>`, where rule is `CF1`, `CF2` or `CF4`: the extraction must stop on this class and rule (section 14). |
| `entry` | required with `stop`, forbidden otherwise | Comma-separated full method ids, in extraction order (section 14). |

### 3.1 `milestone`

The catalog's `M` column is the prose form of this field; `CATALOG.md` and the header must agree.

- **The road and the current milestone.** The tokens are ordered `M0`, `M1`, `M2`, `M3`, `M4`, `M5`, `M6`, `M7`, `M8`, `M12`, `M10`, `M11`, `M14`, `M13`, `M9`, PLAN §14's road (C1, C2 and C3 have no token). A token outside this list is malformed. The current milestone is the first token after `**Milestone:**` in `STATUS.md`. The gate and `achates fixtures` read it there and nowhere else. `--milestone M<n>` overrides it for one run.
- **Active.** A part (section 4) is active when its milestone is at or before the current one on that road and no task holds its fixture back (**waiting**, below). A fixture is active when one of its parts is. The gate runs, builds and checks active parts only. One function decides it (`Fixture.active` in `frontend/fixture`), and every reader of the active set calls it: `fixtures lint|build|list|golden|ir|lean`, `diff` (the fixtures), `coverage` and `affected`.
- **Listed, never dropped.** Every part that is not active is printed by the lint, the build and the gate as `deferred <path>::<selector> (M<n>)` when its milestone is later than the current one, and as `waiting <path>::<selector> (<task ids>)` when only a task holds it back (deferred wins when both apply), each with a count. A milestone may be given in the file part (the default) and in a method part (an override), like every field that may appear in both.
- **Waiting** (M2-T12, decision "M2-replan"). A fixture that tests work not yet merged waits for it. `STATUS.md` has a section `## Waiting fixtures` (from that line to the next line that starts with `## `). Each line in it that starts with `- ` is an entry: a path between backticks (relative to the repository root and under `tests/fixtures/`; a file, or a directory when it ends in `/`), then ` · `, then task ids separated by `, `, then optionally ` · ` and free text:
  ```
  - `tests/fixtures/review/M2-T1a/` · M2-T2c, M2-T3b, M2-T3c · architect, 2026-10-01
  ```
  A task id is `M<n>-<name>`, with `<name>` one or more runs of `[A-Za-z0-9]+` joined by single `-`, for example `M5-T1` and `M5-T1-f1`. Comments and blank lines are ignored; no section means nothing waits; a line that starts with `- ` and does not parse is lint error `waiting-syntax`, at `STATUS.md:<line>`.
  - A task is **done** when a line of `## Done this milestone` begins with `- <id> · ` (exactly: `- M2-T2c review · ...` is not the line of M2-T2c, and the task list's lines are in another section), or when its milestone is before the current milestone on the road.
  - A part **waits** when its milestone is at or before the current one on the road and some task named by some entry that matches the fixture's file is not done: the ids of several entries add up. A fixture is the unit: every part of it waits.
  - `--with-waiting` (on `fixtures`, `diff`, `affected`, `coverage`) treats waiting parts as active. It is for the builder of an awaited task, before its Done line: when the Done line is written, the fixtures that wait for the task (and no other) become active on its branch.
  - An entry that matches no fixture is printed as `waiting entry matches no fixture: <path>`; it is not an error, since entries go in before the fixtures merge. `fixtures list --json` gives each part a `waiting` field, the ids it waits for.
  - Guards (lint errors at line 0 of the fixture): `waiting-active`, when a part would wait and the fixture has a golden IR or Lean module under some compiler (`tests/fixtures/expected/`), or the part is of an earlier milestone than the current one; `waiting-later`, when an entry that matches the fixture names a task of a later milestone than one of its parts. A waiting entry holds back new work; it never switches off a check that runs.
  - The gate's memo keys of the reviewer's sets carry the entries and which of the tasks they name are done (`docs/testing.md` section 7).
- The coverage rule reads the same field: a part counts toward a milestone's requirements only when it is active at that milestone (section 3.3).
- A fixture of an earlier milestone with no goldens fails the gate; one of the current milestone may lack them until that milestone's S1 step (decision M1-plan, item 7).

### 3.2 `reason`

- The value is one or more entries separated by `, `. An entry is `CODE` or `CODE:detail`. `CODE` matches `[A-Z][A-Z0-9_]*` and must be a code in the table of section 6.1; any other code is an error. `detail` is any text without `,`.
- The checker's manifest for the method has a list of reasons, each with a code and a `detail` that may be empty. They are compared as follows:
  1. The set of codes in the manifest equals the set of codes in `reason` (order is irrelevant).
  2. For a code that `reason` lists only as a bare `CODE`, any number of manifest reasons with that code is fine, with any details.
  3. For a code that `reason` lists with details (`UNSUPPORTED_INSN:jsr, UNSUPPORTED_INSN:ret`), every listed detail must occur in a manifest reason of that code, and the manifest has no reason of that code with another detail.
  4. The same code bare and with a detail in one `reason`, or the same `CODE:detail` twice, is an error.
- **The spelling of a detail** is the checker's, compared byte for byte, and each document that writes a code says it. The lifter's codes (`UNSUPPORTED_INSN:<mnemonic>`, `FLOAT:<F|D|mnemonic>`, `UNSUPPORTED_TYPE:<descriptor>`) are spelled in `docs/ir-spec.md` section 7 (the mnemonic is ASM's opcode name in lower case, `jsr` and `ret`; the type is the JVM descriptor, `B`, `[I`, `Lp/C;`). From M3 the ownership checker's codes (`UNKNOWN_EXTERNAL:<method>` and the rest) are spelled in `docs/ownership.md`. A fixture that does not need the detail writes the bare code.
- A fixture is meant to break exactly one rule, so a second, unlisted code is a finding for `STATUS.md`: never add the code to `reason` to make the fixture pass. The same code twice in the manifest (two `dadd`/`ddiv` giving two `FLOAT` reasons, two `checkcast`s) is one code: `reason: FLOAT` is correct.

### 3.3 `covers`

`covers` links an entry to the coverage rule (PLAN §9.3, `plan/coverage.toml`, checked by `achates coverage`, M1-T10c).

- A token is `<kind>:<name>` or `<kind>:<name>@<width>`. `kind` is `pitfall` or `corner` (`plan/coverage.toml`'s construct kinds), `tricky` (M2) or `rule` (M3). `name` matches `[a-z][a-z0-9-]*`. `width` is one of `int`, `long`, `byte`, `short`, `char`, `boolean`, `ref`.
- **Spelling.** The tokens are the ones `plan/coverage.toml` uses; the coverage table, not the test writer, decides what a milestone requires. The lint checks the syntax only. A token that `plan/coverage.toml` never lists is accepted (it is harmless), so the test writer may add tokens that a later milestone will require.
- **`rule:<name>`** is a token from the rule list of `docs/ownership.md` (written in M3–M4; until then the lint checks the syntax). An `ownership-rule` accept names the rule it exercises (`OwnParamWriteInPlace` covers `rule:params-borrowed`); a reject names the rule its reason code breaks, or the rule whose refusal gives the code by its paragraph in `docs/ownership.md` 6. The coverage rule counts accept and reject separately per `rule:` token. The table asks for it as `rule:<name>@accept` and `rule:<name>@reject`, met by a part that carries `rule:<name>` and has that verdict (`docs/testing.md` section 9); the header always writes `rule:<name>` alone.
- **What counts.** A token counts once per compiler for each *active judged* part that carries it (section 3.1) and whose compilers include that compiler. A requirement without a verdict is met by an `ACCEPT` or a `REJECT` part. `bound` (section 9.2) does not remove coverage, but the test writer must still cover the widths the token names.
- **Derived, not declared.** Instruction groups, opcodes and descriptor types are read from the compiled class file of each judged method, never from the header.

## 4. One verdict or several

A header has a **file part** and zero or more **method parts**.

- The file part is everything before the first `// method:` line. `source`, `feature` and `compilers` belong there, and only there (a `feature` or `source` or `compilers` line in a method part is a `misplaced-key` error). The other fields may be in either place.
- Each `// method: <selector>` line starts a method part, which runs to the next `// method:` line or the end of the header. A method part may contain `milestone`, `verdict`, `reason`, `evidence`, `witness`, `covers` and `bound`. Where a field is missing in a part it is taken from the file part. After that merge, each part must satisfy section 3 and section 6 on its own.
- The selector, in a `method:` line, is:
  - `name(desc)`, with a JVM descriptor (`add(II)I`, `<init>([I)V`), for a method of the primary class (section 8); or
  - `name`, only when the primary class has exactly one method of that name (otherwise an error); or
  - `Class#name(desc)` or `Class#name`, for a method of another class of the file (`Class` as in section 8).
- **Names are exact, with one wildcard.** A name in a selector must equal the method's name in the class file, with one exception: its last part may be `-*` or `$*` (`add-*(II)I`, `f$*`). `*` then stands for the rest of the name after the first `-` or `$` that follows the written prefix. This covers Kotlin's mangled names: inline-class parameters add a compiler-version hash (`add-WZ4Q5Ns`), and `internal` members add `$<module>`. The wildcard must match exactly one method under each compiler of the fixture, or the selector is an error. Each compiler's real name is what the recorded results use.
- **Synthetic and bridge methods.** The implicit entry excludes them (below). An explicit selector may name one: `f$default(…)` (Kotlin default arguments) is selected as `f$default(desc)`, exact, and judged like any method.
- **Kotlin companions.** `@JvmStatic` in a companion object gives two methods: a static forwarder in `<Name>` and the companion's method in `<Name>$Companion`. They have two ids and two verdicts, and each is judged only when a part selects it (`f(I)I` and `Name$Companion#f(I)I`). The implicit entry reaches the forwarder only.
- **`<clinit>` is not selectable.** A selector that names `<clinit>` is an error. The checker evaluates `<clinit>` when a method reads a static (PLAN §3.3, §7), so a rejected or accepted class initialiser is judged on the *reader*: `OwnClinitCallsUnmodeled` is a `REJECT CLINIT_SIDE_EFFECT` on the method that reads the static, `StaticTableRead#sum` is an `ACCEPT`. A fixture for a bad `<clinit>` must contain such a reader, and its part selects the reader.
- **No method part:** the header describes one entry that covers every method of the primary class, except constructors (`<init>`), `<clinit>`, synthetic or bridge methods, any method that a `witness` names, and the input hook `static C gen(int seed)` of the primary class `C` (section 9.1: it builds inputs and is no entry; a fixture that wants it judged selects it in a method part). At least one method must remain. All of them get the file part's verdict, reason and evidence.
- **With method parts:** exactly the listed methods are judged. Other methods in the file (helpers, a driver's `run`) carry no expectation; the checker may still extract them as callees.
- Each method is judged on its own, so one file can hold an accepted and a rejected method. Its evidence runs per method (section 6.2).

Example, an accept method and a reject method in one file:

```java
// achates-fixture
// source: ownership-rule
// feature: OwnStoreParamToField
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed
// method: fill([II)V
// method: keep([I)V
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: OwnStoreParamToFieldDriver#run
// covers: rule:params-borrowed

package ownership;

public final class OwnStoreParamToField {
    int[] w = new int[4];
    void fill(int[] a, int x) { … }
    void keep(int[] a)        { this.w = a; }
}

final class OwnStoreParamToFieldDriver {
    static void run() { … }
}
```

Here `fill` inherits `ACCEPT` and `diff+monitor` from the file part; `keep` overrides `verdict` and `evidence` and adds `reason` and `witness`.

## 5. `compilers`

A comma-separated, non-empty set with no duplicates; order does not matter (`javac, ecj` equals `ecj, javac`).

| File | Allowed values | First wired in |
|---|---|---|
| `.java` | `javac` | M1 |
| `.java` | `ecj` | M2 |
| `.kt` | `kotlinc` | M2 |
| `.asm` | `assembler` (only) | M2 |
| `.ir` | `document` (only; a unit kind, no compiler) | M6 |

How it is read:

- The harness compiles the fixture with each listed compiler that is wired, and only those, with that compiler's own artifact at the pin in `versions.toml` (M2-T4). Each runs in the build's own process, never one JVM per file. A listed compiler that is wired and fails or produces no class for the primary class is a failure of the fixture. The flags, apart from the output directory (`-d`) and the source file:

  | Compiler | Artifact | Flags |
  |---|---|---|
  | `javac` | the JDK's own (`javax.tools`, Temurin 21) | `--release 21 -g -proc:none -encoding UTF-8` |
  | `ecj` | `org.eclipse.jdt:ecj` 3.46.100 (`BatchCompiler`) | `--release 21 -g -proc:none -encoding UTF-8 -nowarn -Xemacs` (`-Xemacs` only for the one-line error messages) |
  | `kotlinc` | `org.jetbrains.kotlin:kotlin-compiler-embeddable` 2.4.20 (`K2JVMCompiler`) | `-jvm-target 21 -no-stdlib -no-reflect -nowarn -module-name fixture -cp <kotlin-stdlib jar>` |

  `kotlinc` has no `-g`: it writes the line number and local variable tables itself (the bound of a parameter, section 9.2, reads the table). `-module-name fixture` fixes the module name that Kotlin puts into the names of `internal` members, so a class file does not depend on the build's directory.
- **The pinned library.** Kotlin classes call `kotlin-stdlib` (`kotlin.jvm.internal.Intrinsics`, the collection and range helpers). The jar of `org.jetbrains.kotlin:kotlin-stdlib` 2.4.20 (the one the CLI itself runs with; `Compilers.kotlinStdlib()`) is on the compile class path of every Kotlin fixture, and is added to the class path of `achates extract` (`--compiler kotlinc`), of `achates jvm-run` (when a class path element is in a `kotlinc` build directory, section 12), of the differential run and of the witnesses. A Java fixture sees nothing but the JDK.
- **Each compile is memoized per file** (PLAN §10.3), under `$ACHATES_CACHE/compile/` (`--cache DIR`, `--no-cache`): the key is the SHA-256 of the file's name and bytes, the compiler and its version, its flags, and its class path (for `kotlinc` the hash of the library jar). Only a compile that succeeded is stored. The compiles of a build run side by side (`kotlinc` one at a time, since its compiler keeps global state), and the report, the errors and the order of the output do not depend on which compile finished first.
- **A compiler that is not wired yet is listed, not dropped.** The build prints `skipped <compiler> (M<n>)` for every fixture and compiler it leaves out, with a count, where `M<n>` is the "First wired in" column. Such a fixture enters the suite on the compilers that are wired. A fixture that lists only compilers that are not wired has no built variant and is reported `skipped` as a whole; it still passes the header lint.
- Every variant gets the same checks: extraction, the same verdict and the same reason set, the same evidence. A verdict that differs between compilers is a finding (`STATUS.md`), not a reason to split the fixture.
- Use both `javac` and `ecj` for a Java fixture unless one of them cannot compile the construct. Then list only the one, and say why in a comment after the header. The coverage rule reads this field: an instruction group covered only under `javac` counts as covered only under `javac`.
- A Kotlin twin of a Java fixture has the same stem and its own header (`compilers: kotlinc`). The two files carry their own verdicts; they normally agree. They are two fixtures (section 1).

## 6. What each verdict and evidence kind requires

### 6.1 The code-to-evidence table

This table is exhaustive for the reason codes of PLAN §7. **A code not in it is an error** in `reason`. Until `docs/ownership.md` (M3–M4) holds the checker's list of codes, this table is the list; `docs/ownership.md` then takes the table over or points here, and adding a code means adding a row. Changing a row's evidence from another kind to `none` is a weakening of PLAN §9.4 and needs the route of PLAN §11.6. The header parser reads this table: keep its three columns and one row per code.

| Code | Evidence | Why |
|---|---|---|
| `ALIAS_STORE` | `monitor` | sharing: the monitor checks (1) or (2) of PLAN §9.2 |
| `ALIAS_RETURN` | `monitor` | sharing: check (3), or (1) |
| `ALIAS_ARGS` | `monitor` | sharing: check (5), at a call |
| `MUTABLE_STATIC` | `static-write` or `static-read` | a witnessed static change, or the byte-only read facts of L38.2 (6.2) |
| `STATIC_ARRAY_WRITE` | `static-write` | hidden state (`CATALOG.md` section 3.7; `docs/ownership.md` settles it in M4) |
| `IDENTITY` | `shared-vs-copied` | identity matters |
| `FLOAT` | `none` | unsupported feature |
| `INVOKEDYNAMIC` | `none` | unsupported feature |
| `UNSUPPORTED_INSN` | `none` | unsupported feature (`UNSUPPORTED_INSN:<op>`) |
| `IRREDUCIBLE_CFG` | `none` | unsupported feature |
| `EXCEPTION_HANDLER` | `none` | unsupported feature |
| `NULL_ELEMENTS` | `none` | unsupported feature |
| `MONITOR` | `none` | unsupported feature: `synchronized` and monitors; a held lock is not witnessed (PLAN §9.4) |
| `UNSUPPORTED_TYPE` | `none` | unsupported feature (`UNSUPPORTED_TYPE:<desc>`) |
| `UNKNOWN_EXTERNAL` | `none` | unsupported feature (`UNKNOWN_EXTERNAL:<method>`, also a template entry) |
| `CLINIT_SIDE_EFFECT` | `none` | cautious rule; judged on the reader (section 4) |
| `VERIFIER_CHOICE` | `none` | cautious rule |
| `UNRESOLVED_DISPATCH` | `none` | cautious rule |
| `AMBIGUOUS_PATH` | `none` | cautious rule |
| `NULLABLE_FIELD` | `none` | cautious rule |
| `OBJECT_METHOD` | `none` | cautious rule: an instance method with an Object-method signature (`docs/ownership.md` section 6) |
| `CTOR_EARLY_STORE` | `none` | cautious rule: every constructor of a class `C` one of whose constructors holds a `putfield` whose field reference names `C` and a field of array or class type and an `invokespecial` of `C.<init>` (`docs/ir-spec.md` L33, M12); `CTOR_EARLY_STORE:<id>`, `<id>` the storing constructor's id |
| `FIXPOINT_BLOCK` | `none` | cautious rule: a method with a function in a `mutual` block above the model-size bound (`docs/ownership.md` section 7) |

For a `REJECT` with `MUTABLE_STATIC`, the declared evidence set must equal the set derived with `static-write` for that code, or the set derived with `static-read`. No other row has a choice. `none`, neither kind, or both when no other code supplies `static-write` is `evidence-mismatch`. Beside `STATIC_ARRAY_WRITE`, both `static-write` and `static-read, static-write` derive. `MUTABLE_STATIC` stays off the `none` rows.

The two kinds of `none` rows are the two last rows of PLAN §9.4's table ("unsupported feature", "deliberately cautious"); a code is on the first or the second, never both, and neither needs evidence.

### 6.2 Verdict, evidence and witness per entry

| Entry | `verdict` | `reason` | `evidence` | `witness` |
|---|---|---|---|---|
| Accepted method | `ACCEPT` | absent | `diff+monitor` | absent |
| Reject | `REJECT` | one or more codes of 6.1 | the set of kinds 6.1 gives for those codes, with its choice rule (`none` if every code is `none`) | one per kind needing a witness: `monitor`, `static-write`, `shared-vs-copied` |

- **A reason set may mix kinds.** `OwnMutableStaticStore` (`cache = a` on a static `int[]`) is `MUTABLE_STATIC` and `ALIAS_STORE`: `evidence: static-write, monitor`. The value must equal the derived set exactly: a missing kind is a fixture without its evidence, an extra one is an error. Each kind is checked on its own (below), and every one must pass.
- A fixture without the evidence its row requires does not enter the suite. The test writer fixes it or drops it; a verdict is never edited to match the tool's output (PLAN §9.4).

**Attribution.** Every evidence kind is checked for one *judged method* at a time, and only the activations of that method count. An *activation* of method M is the outermost active call of M: a call of M made while no frame of M is on the stack. Calls of M by the witness, directly or from any helper the witness calls, are activations; calls inside an activation (callees of M, recursive calls of M) belong to it. A violation or a change is attributed to M if it happens during an activation of M, including in M's callees. A part's witness is run for that part's method; evidence for a method passes only when the witness ran at least one activation of that method and the kind's condition below holds for it. With no method parts (the implicit entry) each method of the entry is checked separately with the same witness, so the witness must exercise all of them; otherwise use method parts with one witness each.

What `achates evidence` runs for each kind (the JVM side; the results go to `tests/fixtures/expected/`):

- **`diff+monitor`:** the method runs on the JVM and in its Lean model over generated inputs (PLAN §9.2, profile chosen by the caller, inputs as in section 9), in a fresh loader per input (section 6.3). Return values, updated parameters and exception classes must agree under `docs/promise/same-behavior.md`, and the monitor on the JVM side reports nothing. It needs no witness. For a constructor the constructed object is the result (section 9.1).
- **`monitor`:** the witness runs on the JVM with the monitor (PLAN §9.2, check 3) attached to every activation. For every sharing code in the method's `reason`, the monitor must report at least one violation of a check that 6.1 names for that code, in an activation of that method. A violation in an activation of another method does not count. `achates evidence` attaches the monitor by wrapping the judged methods when their class is loaded (`frontend/evidence`, `Weave`; `docs/notes/evidence.md`); the wrapper includes instance methods and constructors and connects check (5) (M4-T6). A rejected method has no summary, so rule (4), which needs the set of written parameters, is off for it: every reference parameter counts as written. `ALIAS_ARGS` is shown by check (5), opened at each fixture call within the activation, recursive calls included, and at each `invokestatic`, `invokevirtual` or `invokeinterface` whose named owner is a class of the JDK's image (below): an object reachable from two or more reference arguments (the receiver included), excluding value-class objects, whose own fields or elements differ at return from their entry values. A named owner is a class of the JDK's image when it, or an array owner's element type, is a primitive type, or a class whose class file is in the content of a module of the boot layer that the boot or the platform loader defines, in a package that the module does not open to every module. The weave decides it from the boot layer and the image alone and loads no class to decide it, so a class that a run defines, such as a proxy, is never one, whatever ran before; an image that cannot be read refuses the weave. The finding is credited to the activation, rather than a particular rejected call site, and requires its tracked inputs to form a forest at activation entry. Primitive cells are compared by value, reference cells by identity. A throw closes the check too; each nested call has its own token. The differential of an accepted method uses only checks (1) to (4).
- **`static-write`** (M4-T6): in a fresh loader the harness first initialises every class of the fixture (`Class.forName(name, true, loader)`: the primary class first, then the others in order of their binary names), so that every `<clinit>` has run and its writes are part of the starting state. It then takes a deep snapshot of every static field of every class of the fixture (primitives, `String` and boxed values by value, arrays by element, objects of fixture classes by field, with shared references tracked so that cycles terminate), and again immediately before and after each activation of the judged method during the witness. Passes when the snapshot after differs from the snapshot before for some activation. The writes of `<clinit>` are not evidence: that is why `CLINIT_SIDE_EFFECT` has none (6.1).
- **`static-read`** (M5-T1d-d3): no witness; nothing is loaded or run. ASM's `ClassReader` reads the class files of the fixture's build output under the compiler under test, independently of the lifter and its IR. Passes when both hold over every instruction, reachable or not:
  - **SR1:** the judged method M holds a `getstatic` naming a class D of the build output, indexed by its class-file name. D itself declares F with the instruction's name and descriptor; no superclass or interface search. Either (a) F lacks `ACC_STATIC` or `ACC_FINAL`, or (b) a method of D whose name is not `<clinit>` holds a `putstatic` with F's name and descriptor, whatever class that instruction names (L38.2).
  - **SR2:** M holds no `putstatic`.
  The detail names the first qualifying `getstatic` in code order (byte offset, owner/name/descriptor, (a) before (b)), or the failed clause. Access and L38.2's earlier clauses are left to the reason comparison (12.1 item 1). This is evidence of the text's read facts, not a witnessed change of JVM state. `static-read` alone forbids `witness`; combined with one witness kind it takes one plain `<Class>#<method>`.
- **`shared-vs-copied`** (M4-T6): the harness runs the witness with `true` and with `false` (section 8), each in its own fresh loader; both runs must complete, and the two results must differ. The witness must run at least one activation of the judged method in each run.
- **`none`:** nothing is run; the verdict and reason come from the checker alone.

### 6.3 Isolation

Every evidence run uses a fresh class loader whose parent is the platform loader and which loads the fixture's classes from the build output of the compiler under test. A *run* is: one differential input, one witness run (and for `shared-vs-copied` each of its two runs), one compiler. No static state survives from one run to the next: `<clinit>` runs again and mutable statics start from their initial values. An implementation may reuse a loader only when the results are identical to those of a fresh loader for every fixture that has no non-final static field.

**Whole child replies (M6-P1-f1, parts 7 and 7b).** Worker and conformance JVM replies are numbered, sized frames on a private socket with a startup secret check: ASCII `<serial> <length>` plus LF, exactly that many UTF-8 payload bytes (at most 64 MiB), then LF. A reply names its request. Invalid headers/serials/lengths, cuts, missing closing LF, unsolicited replies and bytes after a batch's last reply end the worker request with JvmRunException, or give the current batch row a counted crash, including the last row. No such worker result, differential result or cut JVM ground truth is stored; later worker calls and batch rows restart under the unchanged cap. A fresh 0700 directory holds the socket, whose path and 128-bit secret go over stdin; after checking the secret the runner removes the path and directory and closes stdin. Stdout/stderr are diagnostic drains. This frames and separates replies without identifying their writer; code inside the JVM and a same-user process during startup retain the routes detailed beside the census. Lean batches still require their LF, while whole-output records require their terminating newline and status: lake --version exits 0; vectors exit 0 or 1 with last line `vectors: <n> read, <b> failed`, and exit 0 exactly when `<b>` is zero. Otherwise the identity stops before any key is formed, or vectors report an error and store nothing. R1–R4 and FR1–FR4 are stated in git show M6-P1:plan/M6-tasks.md, rounds 16–18; [Part 7](notes/m6-p1-f1-launchers.md#part-7) and [Part 7b](notes/m6-p1-f1-launchers.md#part-7b) give the census and plants.

**The JVM's environment (from M6-P1-f1).** The worker and conformance batches use `EvidenceJvm` (`frontend/verify`): it names the pinned JDK's `java` by an absolute path, keeps the caller's fixed command-line arguments, and clears the process environment before installing exactly `LANG=C.UTF-8` and `TZ=UTC`. No variable of the runner's caller is inherited. These values give the pinned Linux JDK the defaults below, observed in both launch paths; the time zone is initialized before observing `user.timezone`.

| Property | Default |
|---|---|
| `user.language` | `en` |
| `user.country` | unset |
| `user.timezone` | `UTC` |
| `file.encoding`, `native.encoding`, `sun.jnu.encoding`, `stdout.encoding` | `UTF-8` |
| `line.separator` | LF (`U+000A`) |

**The evidence JDK's image (M6-P1-f1, parts 2 and 3; rounds 10 and 11).** Before reading an evidence cache entry or starting a JVM, the construction binds the selected home to its real path and checks it against `[java] image` in `versions.toml`. The worker selects the tool JVM's `java.home`; conformance selects `--jdk` or that default. Every subsequent launch uses the bound real home, including after the selection's link is replaced. One walk judges entries without following them first, resolves links step by step, and reads only the files it judged. Relative paths in UTF-8 byte order and each file's SHA-256 determine the same tree hash; only `*.jsa` bytes are omitted. Their permissions are still checked.

The permission rule is stated once in `plan/M6-tasks.md`, **M6-P1-f1, amended at round 10**, *The rule, by kind*. Each directory from `/` to the real home, each directory and regular file inside it, and every component of a link's resolution must belong to root. Directories and regular files have no group or other write bit; a sticky directory gets no exception, and a hard link grants no exception. A symbolic link is judged by its owner, the directory holding it, and its resolution through every directory and link to a directory or regular file; its own mode bits judge nothing (part 6 retains them in the record key). Missing ends, loops, too many links, fifos, sockets and devices are refused. The effective uid is nonzero and `CapEff` is zero. `/proc/self/uid_map` and `/proc/self/gid_map` each contain exactly the single identity range `0 0 4294967295`.

The store rule is stated once in **M6-P1-f1, amended at round 11**, *One store, the system's own* (on branch `M6-P1` until merged). In the same pass, one read of `/proc/self/mountinfo` must parse (S1), show exactly one mount at `/` (S2), and show no other mount at any path the entry rule judges (S3). The root's type is exactly `ext4`, `xfs`, `btrfs`, `tmpfs` or `overlay` (S4); no mount with its `major:minor` has `idmapped` among its own options (S5). The mount root and point have their octal escapes decoded. `FileStore.type()` is not read. A failed rule stops with `JDK_IMAGE_WRITABLE`, naming the entry and row, map, or `store=` and S1–S5. A different hash or unreadable content stops with `JDK_IMAGE_MISMATCH`. Both are tool failures: exit 2, one diagnostic line, no evidence JVM, no result returned from the store, no output or new stored result, no fallback. A successful check is held for the process's life.

**The tool's own image (part 4).** Before any command reads classes, compiles, starts evidence or reads a stored result, `Main` checks the real executable from `/proc/self/exe` and the mapped `libjvm.so` from `/proc/self/maps`. They must belong to one home, and `java.home` must resolve to it. That home passes the same bytes and permission checks against the same pin. Evidence keys, both extraction keys, and each of the javac, ECJ and kotlinc compile keys name the checked hash. The assembler is not memoized. This checks the tool's image; its arguments remain those allowed by L38.4, and the tool may use the image's default archive.

**The bytes once for each image state (part 6, round 13).** The statement is **M6-P1-f1, amended at round 13: part 6** in `plan/M6-tasks.md` (on branch `M6-P1` until merged). Every process still judges the full rule, including rights, maps and S1–S5. That pass captures every judged path's complete `unix:*` attributes without following links, retaining link text and the mount table. Before reading image bytes it forms a `jdk-image-check/1` key: the checking jar or class directory's hash, pin, real home, paths in unsigned UTF-8 byte order with every captured attribute except `lastAccessTime`, mountinfo as read, and boot id. Unordered permission sets have a canonical encoding. Only a record whose entire value equals the pin replaces hashing; another or malformed value hashes, and a mismatch is never stored. An equal full hash is written atomically through `MemoCache` in its own `jdk-image-check/` namespace in the command's selected store (`--cache`, then `ACHATES_CACHE`, then the default); commands without results use the default. `--no-cache` and stores that cannot be opened and written read and write no record and hash instead. This is the sole record read before the bytes check passes; no result is read before the full check. A successful tool check may leave this record even if a later evidence-home check refuses. No result key, pin, rule, stop, environment or evidence command line changes. The record has the store's existing standing: a record the runner did not write can make it take as pinned an image root installed that is not pinned; a document written that way is outside the claim described by the round-13 text. Plants and probes are in [the round 13 census record](notes/m6-p1-f1-launchers.md#round-13-the-bytes-once-for-each-image-state).

The worker's options are exactly `-Xmx512m -Xss1m -XX:+UseSerialGC -XX:TieredStopAtLevel=1 -Xshare:off -XX:+DisableAttachMechanism -cp …`. A conformance batch uses `-Xmx512m -XX:+UseSerialGC -Xshare:off -XX:+DisableAttachMechanism -cp …`; for a JDK model's row it also uses either `-Xint` or `-XX:-TieredCompilation -XX:CompileThreshold=1000 -Xbatch -XX:CompileCommand=quiet -XX:CompileCommand=dontinline,Conf.run` before the class path. Evidence JVMs do not open class-data-sharing archives, and `jcmd` cannot attach. Neither launch adds a `-D` property. The harness's evidence code writes no system property, names no `jdk.jfr` class and loads no native library. A capped JVM batch runs through absolute `/bin/sh`, with the same fixed environment and with the shell's computed `PWD` removed before `exec`. Lean programs and build tools retain their existing environment. The runner does not close what root does during a run, the administrator's grants beyond the owners, modes and mounts checked, what the root's store rests on, or the system's C library and dynamic linker outside the home. Turning attach off keeps out `jcmd`, not `ptrace`; tracing restricted to descendants still lets the caller or a debugger that started the runner trace evidence. An execution during whose activation a debugger writes a frame or the heap is outside A by *Nothing outside the JVMS*. The launcher census and this container's measurements of all five routes, with the store table and plants' red/green results, are in [the round 11 section of the census note](notes/m6-p1-f1-launchers.md#round-11-one-store-the-systems-own).

## 7. Files with no compiler: `.asm`

`UnsupJsrRet` (`jsr`/`ret` need a class file older than version 51) and `UnsupIrreducible` (a two-entry loop) cannot come from `javac`, ECJ or `kotlinc`; nor can the stack operations a compiler never emits (`swap`, `dup2_x1`, `dup2_x2` on long fields, `pop2`). Their fixtures are **assembler listings**, not `.class` files: a binary file cannot carry a header comment, cannot be reviewed in a diff, and cannot be checked against its intent. A test-only assembler, built on ASM (`plan/M2.md` task 7), turns the listing into a class file; it is not part of the tool's trusted code and does no verification of its own.

`tests/fixtures/java/<dir>/<Name>.asm`, beside the Java fixtures, with the header of section 2 and `compilers: assembler` (decision "M2-plan", item 7: `agents/paths.toml` lets the test writer write `tests/fixtures/java/**`; there is no `tests/fixtures/asm/` root, and files there are not read). A `<Name>.java` and a `<Name>.asm` in one directory are an error (`stem`): they would share one golden path.

**Verdicts.** An `.asm` fixture may be:

- `REJECT` with `evidence: none` (`UnsupJsrRet`, `UnsupIrreducible`), or a `REJECT` with any evidence of section 6 and the witnesses its kinds require;
- `ACCEPT` with `evidence: diff+monitor`, for a sequence of instructions that no compiler emits. The assembled class must load and pass the JDK 21 verifier (class-file version 50 or later, with stack map frames computed), because the differential run executes it. A listing that has no `ACCEPT` part need not verify.
- A witness may be a static method of the same listing: `.method public static run ()V` (or the signature of the evidence kind, section 8), in the primary class or in another class of the listing.
- Coverage: an `.asm` fixture counts only under compiler `assembler`; it adds instruction coverage, and it is not a stand-in for a compiler variant.

After the header and a blank line the listing is line-oriented. Blank lines are ignored. A `;` that starts a token begins a comment that runs to the end of the line; a `;` inside a token (`Ljava/lang/String;`) or inside a string constant is part of it.

```
.class spec/UnsupJsrRet 49             ; [flags] internal name, class-file major version (49 = Java 5)
.method public static f (I)I           ; flags (zero or more of public private protected static final abstract synchronized), name, descriptor
  iload_0
  jsr L1
  ireturn
L1:
  astore_1
  iinc 0 1
  ret 1
.end
```

- **`.class [flags] <internal-name> <major>`**: one or more, and the first is the primary class. `flags` are zero or more of `final`, `abstract`, `interface` (the class is `public` and has `ACC_SUPER` set unless `interface`). Directives that follow a `.class` belong to it until the next `.class`:
  - `.super <internal-name>`: zero or one; the default is `java/lang/Object` (`java/lang/Object` for an interface);
  - `.implements <internal-name>`: zero or more.
  The assembler adds no constructor: write `.method public <init> ()V` with its own body when one is needed. An `abstract` or interface method has no body: `.method public abstract f ()V` followed directly by `.end`.
- **`.field <flags> <name> <descriptor>`**: zero or more, before the first method of its class. Flags are those of methods, plus `volatile` and `transient`.
- **`.method <flags> <name> <descriptor>` … `.end`**: a method. Everything between holds labels and instructions, and directives:
  - `<label>:` alone on a line defines a label (`[A-Za-z_][A-Za-z0-9_]*`); it names the next instruction. Labels are local to the method.
  - `.catch <class|any> <startLabel> <endLabel> <handlerLabel>` adds an exception table entry.
- **Instructions**: the lower-case JVMS mnemonic, then operands separated by spaces:

| Form | Operands |
|---|---|
| no operand | every instruction not listed below |
| `bipush`, `sipush` | a decimal integer |
| `newarray` | `boolean`, `char`, `float`, `double`, `byte`, `short`, `int` or `long` |
| `iload`, `lload`, `aload`, `istore`, `lstore`, `astore`, `ret` | a variable index (the `wide` form is chosen when the index is above 255) |
| `iinc` | variable index, then decimal delta |
| `ldc` | a constant: a decimal int (`42`); a decimal long with the suffix `L` (`42L`); a float with the suffix `F` (`1.5F`, `NaNF`, `InfF`, `-InfF`); a double with the suffix `D` (`1.5D`, `NaND`, `InfD`, `-InfD`); a string in double quotes with the escapes `\\`, `\"`, `\n`, `\t` and `\uXXXX`; or `class <internal-name>` |
| `getstatic`, `putstatic`, `getfield`, `putfield` | owner, name, descriptor |
| `invokestatic`, `invokespecial` | owner, name, descriptor, optionally `itf` |
| `invokevirtual`, `invokeinterface` | owner, name, descriptor |
| `invokedynamic` | name, descriptor, bootstrap owner, bootstrap name, bootstrap descriptor (a static bootstrap method), then zero or more bootstrap arguments, each an `ldc` constant |
| `new`, `checkcast`, `instanceof`, `anewarray` | internal class name |
| `multianewarray` | array descriptor, dimensions |
| `goto`, `jsr`, `if…` | a label |
| `tableswitch` | `<low>: <label> <label> … default: <label>` |
| `lookupswitch` | `<key>:<label> <key>:<label> … default:<label>` |

- `invokestatic` and `invokespecial` accept the optional fourth operand `itf`, which makes the constant a `CONSTANT_InterfaceMethodref` ([JVMS §4.4.2](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.4.2)), even when the owner names a class. It is allowed only in a class of major version 52 or later ([JVMS §4.9.1](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.9.1), the static constraints of both instructions); below 52, or as an extra operand on another instruction, `itf` is a listing error.
- The assembler computes max stack and max locals, and, for major version 50 or later, the stack map frames (ASM `COMPUTE_FRAMES`; the common superclass of two types is found in the listing's own classes and the JDK's, never by loading a fixture class). Below 50 there are no frames, which is where `jsr` and `ret` live: in a class of major version 50 or later they are an error (ASM cannot compute frames over a subroutine). It writes no debug attributes; `.asm` fixtures are rejected on their bytecode, not on source lines.
- A listing with an unknown mnemonic, an undefined or duplicate label, a missing `.end`, or a `.class` with no name is an error, not a partial class. So are an operand of the wrong count, kind or range, a malformed descriptor, a major version outside 45..65, a `.field` after a method, a method with no instruction that is not `abstract`, and an `abstract` method with a body. The error names the line (`compile` error of `achates fixtures build`, with the line of the listing); no class file is written for any class of the listing.
- Mnemonics are those of the JVMS in lower case (`iload_0` too). `wide` is the assembler's choice, not the listing's, and so is the choice between `ldc`, `ldc_w` and `ldc2_w` (the last two are accepted as spellings of `ldc`); there is no `goto_w` or `jsr_w`.
- The assembler checks no more than the syntax: it does not sort the keys of a `lookupswitch`, and an unverifiable body (stack underflow, a jump into the middle of nothing) is written as it stands when the class has no frames to compute (major below 50).
- An `.asm` fixture goes under `tests/fixtures/java/<dir>/`, with the `<dir>` and package the catalog gives for its entry (`spec` for `UnsupJsrRet` and `UnsupIrreducible`). Its output directory is `<out>/assembler/java/<dir>/<Name>/`, and the assembler is not memoized (it takes milliseconds; a key would have to cover the assembler's own code).

### 7.1 Raw class files: `.rawclass`

A `.rawclass <internal-name>` block ends with `.endclass`. It serializes JVMS §4.1 directly, without ASM, alongside ordinary `.class` blocks. Every listing still has at least one `.class` block; its primary class is the first such block. Ordinary blocks keep their existing bytes. Raw blocks use the following items, in order:

```
.rawclass spec/Bad
  version 0 49
  pool
    name utf8 "spec/Bad"
    self class name
    object utf8 "java/lang/Object"
    parent class object
    fieldName utf8 "x"
    fieldType utf8 "I"
  access 0x0031
  this self
  super parent
  field 0x0009 fieldName fieldType
.endclass
```

`version` gives minor then major, both u2. Pool entries have a unique label followed by their kind and operands, in index order. `utf8 "text"` writes standard modified UTF-8; `utf8 bytes <hex>` writes exactly those bytes, including an empty byte string (`""`). The other kinds are `integer`, `float`, `long`, `double` (raw unsigned bit patterns of 32 or 64 bits), `class`, `string`, `fieldref`, `methodref`, `interfaceMethodref`, `nameAndType`, `methodHandle`, `methodType`, `dynamic`, `invokeDynamic`, `module`, `package`. Reference operands are labels. `methodHandle` takes a u1 kind and a label; `dynamic` and `invokeDynamic` take a u2 bootstrap index and a label. Two-reference kinds take two labels; single-reference kinds take one. Long and double occupy two indices. Numeric values are unsigned decimal or `0x` hexadecimal.

After the pool come `access <u2>`, `this <label>`, `super <label|0>`, optional repeated `interface <label>`, repeated `field <u2> <name-label> <descriptor-label>`, repeated `method <u2> <name-label> <descriptor-label>`, then class attributes. Attributes immediately after a field or method belong to that member; class attributes follow an `attributes { ... }` table. An attribute is `attribute <name-label> { <payload> }`. Payload items are `u1`, `u2`, `u4` followed by an unsigned value, `ref <label>` (u2), `bytes <hex>` (or `bytes ""`), and `attributes { attribute ... }`. Braces may span lines. String escapes are the ordinary assembler's `\\`, `\"`, `\n`, `\t`, `\uXXXX`.

The writer computes only pool/UTF lengths, interface/member/attribute counts, and attribute payload lengths. Every other byte, including a Code attribute's `max_stack`, `max_locals`, `code_length`, exception table and nested tables, is written by the listing. Entries and members are neither merged nor reordered; no attribute, frame or code is inferred. The writer checks syntax, label definitions and references, item ranges, the pool limit (65,534 indices, long/double taking two), other table limits (65,535), and payload lengths (less than 2^32). It checks no encoding, member name or version rule. Errors name the listing line and write no class file. Block names are internal binary names: nonempty slash-separated unqualified names, with no `.`, `;` or `[`; duplicate names across either kind of block are errors. Names cannot escape the output directory.

A raw class may also occur in a fixture with verdicts, but the primary class and every class named by a selector or witness must be ordinary `.class` blocks. Such a fixture holds only valid class files, including attribute payload structure; its evidence run checks that every reader can read them. Module descriptor names are refused by build (section 12).

## 8. Classes, drivers and witnesses

A document fixture's method ids and constant holders all belong to package `document`; the primary class is the class of its first method, read from the build's method index. It has no driver or witness (section 15).

**Package.** The `package` of a fixture in `java/` or `kotlin/` is the last component of its `<dir>` (`spec`, `ownership`, `tricky`, `pitfall`), or `promoted` for `promoted/<origin>` (`gen`, `real`, `review`, `mutant`). A different package is an error. Files under `public/` and `review/` may use any package.

**Classes in one file.** A file may hold several top-level classes.

- Java: at most one is `public`, and it is named after the file. Helper classes (a `Box` for the ownership fixtures) and the driver are package-private.
- Kotlin: any number, any visibility.
- The **primary class** is the class the unqualified selectors and the implicit entry refer to. Java: the class named after the file, `<Name>`. Kotlin: `<Name>` if the file declares a class of that name; otherwise the file's facade class `<Name>Kt` (the top-level functions). `.asm`: the class of the first `.class` directive.
- A method id is `<package>.<Class>#<name>(<descriptor>)`. Nested classes have `$` in their names (`spec.Outer$Inner`), as in the class file. The id is unique within a fixture; across fixtures it is made unique by the path (section 1).
- Raw blocks do not become the primary class; it remains the first `.class` block. Every class of a stop fixture must be in that primary class's package. This is a rule for its writer, not a package lint on each block.
- In a `Class#…` selector or a `witness`, `Class` is a simple name of a class in the file's package (`Box`, `Outer$Inner`), or a fully qualified name if it contains a `.`.

**The witness.** `witness` names *static* methods by class and name, without a descriptor. The name must be unique among the static methods of that class. By convention the class is `<Name>Driver` and the method `run`, in the same file, package-private:

- Java: `final class <Name>Driver { static void run() { … } }`.
- Kotlin: `object <Name>Driver { @JvmStatic fun run() { … } }`. A top-level `fun run()` named as `<Name>Kt#run` is allowed too; when `<Name>Kt` is the primary class, the implicit entry skips every method a `witness` names (section 4), so the witness is not judged. The same holds for a Java witness in the primary class.

**Syntax.** A part names its witnesses in one of two forms:

- `witness: <Class>#<method>` when the part's evidence has exactly one kind that needs a witness.
- `witness: <kind>=<Class>#<method>, <kind>=<Class>#<method>` otherwise, one entry per such kind and no kind twice. Two kinds may name the same witness method when one run shows both (`static-write=D#run, monitor=D#run`); the harness then runs it once per kind, each time with that kind's instrumentation.

A witness may exercise several judged methods: each part that needs it names it. A key `witness` twice in one part is still an error (section 2).

The signature depends on the evidence kind:

| Evidence | Signature | What the witness does |
|---|---|---|
| `monitor` | `static void run()` | Builds its own arguments, calls the fixture's method(s) so that the sharing shows (for `void f(Box a, Box b) { a.arr = b.arr; }`: call `f`, then write through `b` and read through `a`), and returns normally. It may call the method more than once. |
| `static-write` | `static void run()` | Calls the method so that the static state changes, and returns normally. |
| `shared-vs-copied` | `static int run(boolean shared)`, or `long`, `boolean`, or a one-dimensional array of one of those (`int[]`, `long[]`, `byte[]`, …) | Calls the method with one object passed for two parameters when `shared` is `true`, and with a deep copy for the second when it is `false`, then returns something that depends on the outcome (a value read afterwards, or a checksum). Two results are equal if their values (arrays: their elements) are equal. |

Rules for every witness:

- It takes exactly the parameters in the table, is `static`, and is deterministic. No clock, random source, threads or I/O.
- It must return or complete normally. An exception escaping the witness fails the evidence. To probe a method that throws, catch the exception inside the witness.
- It is not extracted and not judged; it exists to run on the JVM only. Its class may use anything (`try`, collections, `Arrays`) since no extraction is attempted for methods with no expectation.
- The witness must run under the same compiler as the fixture: the harness compiles the whole file with each compiler in `compilers` and runs the witness from that build.

## 9. Inputs of the differential run

The differential run (PLAN §9.2) builds inputs from the parameter types: edge values first, arrays of length 0, 1, a few small sizes and one larger size, and the method's pinned regression inputs. They always satisfy the manifest's assumptions (`docs/promise/assumptions.md`: for example `nonnull(p)`, `disjoint(p, q)`, `no_stack_overflow`). The rules below say how, for the parts of a fixture the assumptions do not reach.

### 9.1 Object inputs, `this` and constructors

- **A fixture class needs a way to be built.** An object of a fixture class `C`, for a parameter of type `C` or for the `this` of an instance method, is built in this order:
  1. **Hook.** If `C` declares `static C gen(int seed)` (Kotlin: `companion object { @JvmStatic fun gen(seed: Int): C }`), the harness calls it with `seed` = 0, 1, 2, … in the profile's order. It must be deterministic in `seed` and return a fresh, non-null object each time, sharing no mutable state with any earlier result. It may be package-private. Use it when the constructor is not enough or the object needs a usable array length: `gen` is how a fixture says "the `int[] w` of `this` has length 4".
  2. **Default builder.** Otherwise `C` must have a constructor with no parameters (any visibility), which the harness calls, and then fills the fields by reflection, without calling any other code: primitive fields from the edge values of their type, array fields non-null with a length from {1, 2, 4, 8} and elements from the edge values, fields of a fixture class built by the same rule to depth 3 and non-null, and every object distinct (no two fields share a referent, so the heap is a forest and parameters are disjoint). From M6 a field the IR marks `nullable` alternates null and populated values by its field seed (root seed plus declaration index); a nullable field may be null at the depth bound. An unsigned primitive field uses the unsigned boundary edges (docs/value-format.md 14). Fields without flags keep the rules above. Fields of other types are left as the constructor made them.
  3. **Neither.** A fixture with an object parameter or an instance method under `diff+monitor`, where `C` has neither, is an error. (`achates eval-corpus` builds the inputs of library methods and, for a library class with neither, allocates it without running a constructor and sets its fields as rule 2 does: `docs/scan.md` section 8. That is an option of that command; the fixture rules are as written here.)
- **A node of a closed class tree** (M6-T4e; `docs/value-format.md` section 15) is abstract and has no constructor to call. A parameter, `this` or field of a node's type is built as a *variant*: the node's own `static N gen(int seed)` hook first, when it declares one, and otherwise the variant that the seed picks, `seed mod n` over the node's variants in the order of its permitted lists (each intermediate node in place), so successive seeds build every variant in turn; the chosen variant is then built by rules 1 and 2 above (its own hook, else its no-argument constructor and fields). A node-typed field takes its variant from its field seed, with the same alternation for a `nullable` field. A variant whose build cannot satisfy `nonnull` or fit the depth is skipped for that seed, and the next seed takes the next variant.
- **Exact runtime classes.** A hook's root must have `getClass() == C.class`, and each object reached through a field must have the field's declared class itself. For a node `N` it is exactly one of `N`'s variants (never `N`, an intermediate node, a subclass of a variant, or a class outside the tree), for a hook of the node or of a variant, a root or a field. This is checked before the method runs, including anonymous and hidden subclasses. A violation is a fixture error. A null field not marked `nullable` in the IR leaves the input outside `nonnull`; that input is skipped, with all remaining fields still checked for subclasses. An input that cannot satisfy the manifest's words is never run.
- Two owned parameters of the same class are different objects, and every two reference parameters have disjoint footprints: `docs/promise/assumptions.md` (`disjoint(p, q)`) assumes it for every pair, and the word is never absent. Hook inputs are checked for cycles, repeated owned objects, shared mutable state with earlier generated inputs and mutable state reachable from their class's statics before serialization erases identity. Immutable value objects may be shared. The supported classes and owned/value distinction come from `OwnChecker.classify` on every class record of the validated document, including subclass records; an OPEN or absent class is unsupported.
- **Constructors.** A `<init>` part is legal under `diff+monitor`. Its input contains only its declared parameters; `this` is not an input or an entry of `writes`/`post`. The constructed object is the result: the JVM side calls the constructor, and the model side runs its body on a default-initialised `this` (all fields zero or null) and returns the updated `this`. The comparison is over the object's fields, deep, exactly as for an updated `this` of an instance method, plus the exception class. The constructed object also passes the monitor. A written declared reference parameter still appears in `post`, indexed among the declared inputs. For an ordinary instance method, the receiver is `args[0]`, followed by declared parameters; a written receiver is `post` like any other written parameter.
- The assumption words are those of `docs/promise/assumptions.md` (section 4), and what the constructed object is, and what is compared, is `docs/promise/same-behavior.md` 3.4. The rules above say only how the harness builds the inputs; they are not assumptions of the verdict.

### 9.2 Bounds: `bound`

Some fixtures are correct but not total on arbitrary ints: `RecursionMutualParity(n)`, a loop that counts to `n`, a recursion that runs `n` deep. A generated `n = 2^31 - 1` makes the JVM run for seconds or overflow the stack, and a timeout is a mismatch (D13, never a pass). A bound restricts the inputs without changing the bytecode under test.

- `// bound: <target> in <lo>..<hi>` with one or more entries separated by `, `, in an `ACCEPT` part (or the file part of an all-`ACCEPT` file). `<target>` is one of:
  - a parameter: its name (from the debug names; `-g` gives them), or `#<i>`, the 0-based position in the parameter list without `this`, where a `long` counts as one parameter (an `.asm` fixture has no debug names and uses `#<i>` only);
  - `len(<parameter>)`: the length of an array parameter, or of the innermost array;
  - `elem(<parameter>)`: every element of the innermost arrays of an array parameter whose innermost element type is `byte`, `short`, `char`, `int` or `long`. The parameter is named as above (for example, `elem(a)` or `elem(#0)`); a scalar, an object array or `boolean` elements is a `bound-target` error.
  `<lo>` and `<hi>` are decimal integers with `lo <= hi`, in the range of the type (for `len`, from 0).
- **What the harness does.** Every generated value of the target lies in `lo..hi`. The edge values of the type (0, ±1, `MIN`, `MAX` and their neighbours) are replaced by those of them that lie inside the range, plus `lo`, `hi` and the values next to them; random values are folded into the range. For `elem`, this applies to every element in every innermost array, at every profile. When two parts select one method, a parameter's scalar or element ranges take their hull, or no range if either part leaves it unbounded. Nothing else changes: the method still runs on the JVM and in the model, the comparison is the same, the profile draws the same number of rows, and a timeout is still a mismatch. The bound is part of the evidence record.
- **What a bound is not.** It is not an assumption of the verdict, not a precondition the model checks, and not a way to hide a failure: the model stays total. It is for inputs whose cost, not whose meaning, is the problem; a bound that hides a behaviour a pitfall is about (a counter run to `MAX`) is wrong, and the test writer expresses that pitfall with a different parameter (an iteration count, a start value near `MAX`) instead. A bound on a `no_stack_overflow`-class parameter is what the assumption says in the header.
- **Checks.** Lint checks the target's syntax and forbids `bound` with `REJECT`. Build checks that the target exists in the selected method, that `lo..hi` lies inside the target's type (the innermost element type for `elem`), and that the range holds at least two values.
- Pinned regression inputs (`corpora/`, `tests/fixtures/regression/`, triage) are not bounded by a header: they are inputs that once failed.
- A library method has no header: `achates eval-corpus` reads the same grammar from `realworld/libs.toml`'s `[[library.bounds]]` tables and applies it, with these checks, to that method's inputs (`docs/scan.md` section 8).

## 10. What lets a fixture into the suite

A stop fixture is admitted when its lint and assembly pass and its extraction passes section 14's judgment. It has no judged method, verdict, golden or evidence result.
A document part enters at M6 when its lint, the document checks of section 15, and evidence's comparison of its verdict and reasons pass. It carries no verdict evidence and is outside the JVM-to-model claim; the stages for executable fixtures below continue to apply to those fixtures.

A fixture's parts enter the suite in stages, as the tool grows. Every stage includes the ones before it. Each part is judged under each wired compiler (section 5), and what is not yet checked is listed, not dropped.

| Stage | Tool | A part is admitted when |
|---|---|---|
| M1 | fixtures lint, build (javac), extraction, goldens, differential run | **Every part:** the header lint passes (sections 2–5, 6.1, 6.2's derived-evidence rule, 8, 9.2); every wired compiler builds the file; every selector resolves (`achates fixtures build`). **`ACCEPT`:** extraction produces IR and the golden IR and Lean (M1-T2b, M1-T6b) and the differential run (M1-T7b) reports no mismatch. **`REJECT`:** extraction produces a refusal record whose codes equal `reason` when they are lifter codes (`UNSUPPORTED_INSN`, `FLOAT`, `INVOKEDYNAMIC`, `EXCEPTION_HANDLER`, `IRREDUCIBLE_CFG`); the other codes are checked when the checker exists (M3). |
| M2 | + ecj, kotlinc, assembler; structurer | As M1 for every wired compiler. `IRREDUCIBLE_CFG` and the structurer's refusals are checked. The `.asm` assembler builds `.asm` fixtures. |
| M3 | + heap-shape monitor (M3-T5), checker, `achates evidence` (M3-T6) | Every part is rechecked by `achates evidence` under format v2: the verdict and reasons of each judged method equal the manifest's (3.2), `diff+monitor` has a passing differential result (the monitor reported nothing on any row), `monitor` has its witness's violations attributed to activations of the method (6.2), isolation (6.3: a fresh loader per run), inputs (9). A part that fails here leaves the suite and is a finding. `static-write` and `shared-vs-copied` stay `pending` until M4-T6, and so does the differential of an instance method (M4). |

- Until M3-T6 a `REJECT` part whose evidence is `monitor`, `static-write` or `shared-vs-copied` was admitted on the lint, the build and the extraction or refusal alone, printed as `evidence pending`. From M3-T6 `monitor` is checked by `achates evidence`; `static-write` and `shared-vs-copied` are still printed as `evidence pending (M4-T6)` with their kinds, counted, and never counted as a pass. A failure is a finding for `STATUS.md`, and the verdict is not edited to match the tool. This does not weaken PLAN §9.4: the evidence is required, and a part is not counted as verified until it has run.
- The witness class, its method and its signature are part of the build check in M1: the witness must exist, be static, have the signature of its kind and run to completion on the JVM. That check does not attribute anything to a method.
- Fixtures of a later milestone are `deferred` and fixtures that wait for a task are `waiting` (section 3.1); a listed compiler that is not wired is `skipped` (section 5).

## 11. Not covered by the format

The format has no way to give a fixture its own expected outputs or to pin a regression input; the pins live in `corpora/` and `tests/fixtures/regression/` (triage). If a fixture needs either, or needs a field or a construct this file does not cover, file the gap in `STATUS.md` under "Findings" as `<task-id>: <field or kind>: <what is missing>`.

## 12. The commands (M1-T10b)

For document fixtures, `lint` checks the header and location; `build` validates the document and writes its copy and method index; `list --json` resolves entries from that index; `ir`, `golden` and `dump` read the document inside its extraction unit. `lean` and `diff` select executable fixtures before extraction; coverage counts no document part. `affected` selects document fixtures by source, either golden, and generation code, as for other fixtures. The document's two goldens are compared by `golden`; it has no Lean golden (section 15).

`achates fixtures lint|build|list` (module `frontend/fixture`). All three take `--root <repo>` (default: the nearest parent with `versions.toml`), `--milestone M<n>` (default: `STATUS.md`, section 3.1) and `--with-waiting` (section 3.1) and optional paths that restrict them to some files or directories. Errors print as `<file>:<line>: <rule>: <message>`; line 0 is the file as a whole. Exit 0 when there is no error, 1 otherwise, 2 for a bad option.

| Command | Checks | Needs a compiler |
|---|---|---|
| `lint` | Discovery (section 1) and location (`java`/`kotlin`: `<dir>/<File>` or `promoted/<origin>/<File>`; `public`: `<set>/<OrigClass>/<File>`); extension against root; the marker; header syntax and every rule of sections 2–4, 6.1, 6.2 and the syntax of 9.2; `compilers` against the extension (5); the `package` against the directory (8: `.asm` by its first `.class` line); `source` against the directory (`spec` is `jvm-spec`, …, `promoted/<d>` is `promoted:<d>` or `promoted:<d>-<id>`, `public/<set>` is `public:<set>`). Prints `deferred <path>::<selector> (M<n>)` for every part of a later milestone and `waiting <path>::<selector> (<ids>)` for every part that waits (section 3.1), with a count each, and the entries that match no fixture; the guards `waiting-active` and `waiting-later`, and `waiting-syntax` for a bad line of the section. | no |
| `build --out DIR` | Lint first (nothing is built when it fails). Then, for every active fixture and every wired compiler (`javac` only in M1; `javac`, `ecj` and `kotlinc` from M2): compiles into `DIR/<compiler>/<path without extension>/` (that compiler's own artifact and flags, section 5; each compile memoized per file; the directory is rebuilt from scratch); the primary class exists (a Kotlin file's is `<Name>` if the build has that class, else the facade class `<Name>Kt`, section 8); the primary class exists; every selector of an active part resolves to exactly one method (section 4: a bare name needs one method of that name, a wildcard one match, the implicit entry at least one method after its exclusions); every `bound` target exists and is a primitive integer, an array for `len`, or an array with innermost elements of type `byte`, `short`, `char`, `int` or `long` for `elem` (other targets and `boolean` elements are `bound-target` errors); its range lies inside the target's type and holds at least two values (`bound-range` otherwise, 9.2); every witness exists as one static method of the right descriptor (8) and runs to completion on the JVM, `shared-vs-copied` with `true` and with `false` (10), 20 s at most; every object parameter and instance method of an `ACCEPT` part has a `gen(int)` hook or a no-argument constructor (9.1). Prints `deferred …`, `waiting …` and `skipped <compiler> (M<n>) <path>` lines with counts; a fixture whose compilers are all unwired prints `skipped <path> (no listed compiler is wired)`. | `javac`, and from M2 `ecj` and `kotlinc` |
| `list --json [--built DIR]` | The fixtures, their parts (every header field) and, per wired compiler whose build output is in `DIR` (default `build/fixtures`), the judged methods of each part: `id` (`<pkg>.<Class>#<name><descriptor>`), class, name, descriptor, `static`. A compiler that is not built has `"built": false` and no entries. Schema `achates-fixtures/0.1`. Deterministic. | no (reads the build) |

`build` also takes `--cache DIR` and `--no-cache` (the memo store of the compiles, default `$ACHATES_CACHE`, else `<root>/.achates-cache`) and `--affected [--since REV]` (only the fixtures that `achates affected` selects, docs/testing.md section 8; t0 uses it). `build` with paths, or with `--affected`, rebuilds only those fixtures' directories.

For every fixture and compiler, build refuses a unit whose class directory contains, at any depth (following links), a regular file named `module-info.class` or ending in `.module-info.class`: `module-descriptor` at line 0. It examines file paths before any class reader. A stop unit is assembled and checked only for the presence of its stop class and entry classes; no selector, witness, bound or input check reads its classes. `list --json` carries `stop` and `entry` on its part and lists no judged methods for it. Golden, IR, Lean, dump and diff commands all use section 14's single extraction judgment.

### 12.1 `achates evidence` (M3-T6, extended by M4-T6)

A stop unit uses section 14's judgment, runs no evidence and writes no result, even with `--update`; stale files at its golden or evidence paths fail. Passing stops are counted immediately after `fail` in the summary, only when that count is positive. Under `--mutation-rows` a passing stop emits `stop|assembler/<stem>` with status `pass`.
A document fixture runs only item 1 below: no evidence kind, JVM run, differential result or evidence result file. Each judged method still counts in the summary and in `--mutation-rows`, with identity `document/<stem>|<id>`; its unit record uses no stored run result. A file at its evidence-result path is stale. A failing document unit is a decided failure by the classification in section 15, before any run.

`achates evidence --all` or `achates evidence <fixture file or directory>...`, with `--root`, `--milestone`, `--with-waiting` and `--built` as above. For every active fixture and every wired compiler it takes the checker's manifest (the one `fixtures golden` compares) and, for each judged method of each active part (section 4):

1. compares the part's verdict with the manifest's status, and for a `REJECT` its `reason` with the manifest's reasons by the rules of 3.2;
2. checks each evidence kind of the part: `diff+monitor` reads the differential's result for the method, including instance methods and constructors (below); `monitor` runs the part's witness under the monitor; `static-write` snapshots initialized fixture statics around activations; `static-read` reads SR1/SR2 from the fixture's class-file bytes without a witness, loading or execution; `shared-vs-copied` compares the two isolated boolean-witness runs (6.2); `none` runs nothing. Every kind passes or fails; none is pending.

`diff+monitor` never runs a second differential: it builds the same units and the same configuration as `achates diff` (`--profile`, `--seed`, `--timeout-ms`, `--jobs`) and asks for each method's result under its memo key, so a result that `achates diff` stored is read, and one it did not is computed once and stored for it. The gate runs `evidence --all` after `diff`. The witness runs are memoized too, under `$ACHATES_CACHE/evidence`, keyed by the code of the run, the classes, the witness and the methods.

The result of each fixture and compiler is `tests/fixtures/expected/evidence/<compiler>/<stem>.evidence.json` (`achates-evidence/0.1`: the method id, the header's verdict, the manifest's status and reasons, and each evidence kind with `pass`; nothing that depends on the profile, the seed, a count of rows or the machine). A run without `--update` compares: a result that differs, or a stale one (with `--all`), fails; a missing one fails for a fixture of an earlier milestone and is listed for one of the current milestone, as the goldens are. `--update` writes the results of the fixtures whose parts all pass, and removes the stale ones with `--all`. A fixture with a failing part has no result file: the failure is printed, `<fixture> [<compiler>] <method id>: <what is wrong>`, and the exit code is 1. `--verbose` prints the details of the checks that have some (a witness's activations and the checks that reported). A fixture that fails is a finding for the test writer: no fixture and no verdict is edited to make it pass.

### 12.2 `extract`, and bounds

`achates extract` needs the compiler (M2-T4): `--compiler javac|ecj|kotlinc`, or a class path element in a build directory `.../fixtures/<compiler>/...`, which names it; with neither it fails, and a class path whose elements name two compilers fails too. Decision "M1-T2b", item 3.

Bounds are checked by `build`, not `lint`: a parameter name comes from the class file's debug info. The class-file reader of the module reads only the constant pool, the method table and the `LocalVariableTable`; ASM is not needed before M2 (the assembler).

## 13. Public programs (M4-T8b)

`tests/fixtures/public/<set>/<OrigClass>/` holds an SV-COMP program, adapted (`CATALOG.md` section 7). `achates adapt` makes the directory; the test writer (M4-F2) adds the verdict and commits it. Section 1 says which files of it are fixtures: the one `.java`. The licenses are `docs/licenses.md`.

### 13.1 The source, and the command

- **The pin.** `versions.toml`, table `[sv_benchmarks]`: the repository (`https://gitlab.com/sosy-lab/benchmarking/sv-benchmarks`), the commit every copy is taken at, and the sets M4 mines. A new commit is a new decision entry. `scripts/fetch-sv-benchmarks.sh [DIR]` makes the checkout (default `build/upstream/sv-benchmarks`: the commit, with `java/`, `LICENSES/` and the files of the root); it needs the network once, and `achates adapt` does not.
- **`achates adapt [--upstream DIR] [--set S]... [--task T]... [--out DIR] [--all-reasons]`** reads `java/<set>/<Task>/` for each set (default: the sets of the pin) and writes `<out>/<set>/<OrigClass>/` (default `build/adapted`), with `SKIPPED.md` and `ADAPTED.md` beside the sets. The checkout's `HEAD` must be the pin's commit (exit 2 if not). The output is a function of the checkout, the pin and the pinned license list: the programs in the order of their names, no date, no path of this machine. `--all-reasons` lists, for a skipped program, every reason of every rule and not the first only (a diagnostic; `SKIPPED.md` is then not the one to commit).
- **`<OrigClass>`** is the task's directory name with every run of characters that are not letters or digits cut out and each part capitalised (`BellmanFord-FunSat01` is `BellmanFordFunSat01`, `ExSymExe3_false` is `ExSymExe3False`; a leading digit gets a `T`). The class every SV-COMP task names `Main` takes it, so that the `feature` of the header (section 3) is unique; two tasks that take one name are not both written (`NAME_COLLISION`). The package is the set's name with every other character an underscore (`jbmc_regression`): one component.
- **The directory.** `<OrigClass>.java`, the upstream license files that cover the program as upstream has them (a link is copied as the file it resolves to), for Apache-2.0 the upstream `NOTICE` beside them, and `SOURCE.md` (`docs/licenses.md` section 3: the upstream URL, the commit, the path, the SPDX line, the `Taken` line of a choice, the upstream verdicts of the task's `.yml`, and a numbered list of what was adapted, with the line of every call that became a parameter).
- **The file** starts with the lines of a header that the adapter knows (`source: public:<set>`, `feature`, `compilers: javac, ecj`, `milestone: M4`), a note that says what it is, and `package`; then the upstream text with its edits. It has no `verdict` and no `evidence`, so `achates fixtures lint` fails it until the test writer writes them: the verdict is Achates's (PLAN §9.4; section 6), never the adapter's. Every copyright and license notice of the upstream file stays where it was.
- **`SKIPPED.md`** is the table of "Skipped public programs" of `CATALOG.md` section 7 (name, set, reason, the file that decided it); `ADAPTED.md` lists what was written.

### 13.2 What is adapted

An SV-COMP task is a `Main` with a `main(String[] args)` whose assertions are the property and whose `Verifier.nondet<T>()` calls are its inputs. Each of the three becomes something a method can have. The adapter edits the text at the positions of the JDK's parser, so every comment and line stays.

| Upstream | Adapted | Why it is the same program |
|---|---|---|
| `public static void main(String[] args)` | `public static void entry(<parameters>)`, the same modifiers, `throws` and body | `args` may not be read (`ARGS_USED`): an SV-COMP `main` has no arguments of its own |
| `Verifier.nondetBoolean()`, `…Byte`, `…Char`, `…Short`, `…Int`, `…Long`, `…Float`, `…Double` | a parameter `nondet0`, `nondet1`, … of that type, in source order; the call is the parameter | a call that runs at most once (in the straight-line body of `main`: no loop, no lambda, no local or anonymous class, no other method) is a value chosen once; the runs of the new method over all its arguments are the runs of `main` over all the choices. A call that can run twice is skipped (`NONDET_REPEATED`) |
| `assert c;`, `assert c : m;` (anywhere in the file) | `{ if (!(c)) throw new AssertionError(m); }` (no `m` when there is none) | `javac` compiles `assert` to a test of the class's `$assertionsDisabled` flag, which is not the program's behaviour and which the model does not have; the new form fails whatever the flags of the run |
| `Verifier.assume(c);` in the body of `main` | `{ if (!(c)) return; }` | the semantics of `assume` is that a run which does not satisfy it cannot go on; `Verifier.assume` itself halts the process. Not allowed in another method, a lambda, a local class or a `try` with a `finally` (`ASSUME_CONTEXT`) |
| the class `Main` | the class `<OrigClass>` | every use of the name in code is renamed, none in a comment or a string |
| `import org.sosy_lab.sv_benchmarks.Verifier;` | removed | nothing of `Verifier` is left (`UNSUPPORTED_VERIFIER_API` otherwise: `nondetString`, `nondetObject`, anything else of the class) |

**How an assertion's failure shows.** As an `AssertionError`, thrown by the `throw` the assertion became and leaving `entry` unless the program catches it (`catch (Throwable)` and `catch (AssertionError)` catch it, as they would have caught the upstream error under `-ea`). So a run of `entry` that violates the property ends with the exception class `java.lang.AssertionError`, and a run that does not ends normally. That is what `docs/promise/same-behavior.md` compares (the exception class, with the result and the written parameters): the model has to throw the same class on the same inputs. A program whose property holds has no argument vector that ends in `AssertionError`; the `.yml` verdict `valid-assert = true` of the upstream task says that, `false` says some vector does. SV-COMP's verdict is recorded in `SOURCE.md`; it is a hint for the test writer, and the evidence of section 6 decides, not the `.yml`.

**What the test writer decides.** Every method of the primary class but the constructors gets the one verdict of the file part (section 4), the helper methods of the program with `entry`: write a method part for each method that is judged on its own. The parameters of `entry` are scalars, so the inputs of section 9 need no hook.

**What is not adapted, and why each skip says so.** The reason is one code and a detail; the file that decided it is named beside it in `SKIPPED.md`.

| Code | The program |
|---|---|
| `LICENSE_MISSING`, `LICENSE_UNCLEAR`, `LICENSE_CONTRADICTION`, `LICENSE_EXPRESSION` | is not covered by a license that the matcher decides, or something names another license (`docs/licenses.md` section 4) |
| `MULTI_FILE`, `NO_JAVA`, `NOT_UTF8`, `PARSE_ERROR` | is not one `.java` file that parses: a fixture is one file (section 1) |
| `HAS_PACKAGE`, `EXTERNAL_IMPORT` | has a `package` line, or imports from outside `java.*` and `javax.*`, other than `Verifier` |
| `NO_MAIN`, `AMBIGUOUS_MAIN` | has no `public static void main(String[])` in a top-level class, or more than one |
| `ARGS_USED`, `NONDET_REPEATED`, `ASSUME_CONTEXT`, `UNSUPPORTED_VERIFIER_API` | does what the table above does not carry |
| `NAME_CLASH`, `NAME_COLLISION` | uses `entry`, `nondet<N>` or the new class name already, or takes another task's class name |
| `COMPILE_ERROR` | the adapted file does not compile under `javac` and `ecj` (the two compilers of the header; `--release 21`) |

These codes say why a program was not adapted. They are not the reason codes of the checker (section 6.1), and no `reason` line uses them. A program is skipped, never adapted by a guess (PLAN §11.6).

### 13.3 The record of what rule 3 read

`SOURCE.md` ends with the section `## What rule 3 read` (format from M4-T8d; applied by M4-T8e; `docs/promise/licenses.md` section 3). It is written by `achates adapt` and read back by `achates licenses check` (`frontend/license`, `Rule3Record`), so the lines are of one form:

```
- Rule 3 read: `<upstream path>`
- Rule 3 statement: `<upstream path>`, line <n>, <case>: "<statement>" (read with ["<heading>", ...])
```
- A *read* line names each text rule 3 read for the program, by upstream path, once: the README, `COPYRIGHT` and `NOTICE` files and the metadata files on the way from the root, the by-path files (`.reuse/dep5`, `debian/copyright`, `REUSE.toml`, `<name>.license`) and the text of each `LicenseRef` read. When there are none the section says so in a sentence.
- A *statement* line is for each statement or entry that names a license no covering license file states and that rule 3 let through. `<case>` is one of three, each with what the line shows of it:
  - `share of the tree, at its root`: a root README, COPYRIGHT or NOTICE path, an exact line and statement from a reviewed reading, with each recorded context in that reading;
  - `paths that hold none of the files ["<path>", ...]`: the paths as upstream has them; preserved in the wire format, but unsupported by M4-T8e and always refused;
  - `LicenseRef that adds nothing "<text>"`: the exact text of a reviewed LicenseRef reading that adds nothing, from a by-path file of the copied files; the statement is the entry (the paragraph of `.reuse/dep5`, the annotation of `REUSE.toml`, or the `.license` fields). The check requires exactly one `- Path:` and one `- License files:` line, and binds ancestor `REUSE.toml` and sidecar paths to those copied paths. Each pattern must fit the closed grammar, and at least one must match a copied path or its ancestor, relative to the by-path file's directory for TOML. The entry must name the reviewed identifier; every other identifier must be covering or have its own recorded reviewed LicenseRef text. Every other value, including continuation lines, must exactly match a by-path value reading with no statements. Context must be empty, and TOML comments outside strings fail.
- The statement and the headings, labels and cells it is read with are as upstream has them, written as JSON strings (the escapes `\"`, `\\`, `\n`, `\t` and `\uXXXX`), so that a line break of upstream's is `\n` and each record line is one line. The line number is where the statement begins in its text.
- `achates licenses check` fails a `SOURCE.md` with no such section, with a statement line that names none of the three cases or does not read back, and with a line that fails what the check can re-apply (`docs/licenses.md` section 3, item 6). It reads no upstream. The record is a function of the checkout, the pin and the license list, like the rest of the output (13.1).
- The check parses the whole `SOURCE.md` into `SourceDocument` fields, renders them with the same writer the adapter calls, and requires byte-for-byte equality with the file. The writer fixes the title and sentence, header order, adapted list sentences and numbering, parameter subitems and the final rule-3 section. Required header keys are `Upstream`, `Commit`, `Path`, `SPDX`, `License files` and `Task`; `Taken`, `License file of the program` and `Upstream verdicts` are optional. License lines are read only from the header. A hidden `Taken` inside an adapted item cannot supply a choice.
- Source paths, license names and paths, verdict references and rule-3 references use relative slash-separated segments of ASCII letters, digits, `.`, `+`, `-` and `_`; each underscore must be between letters or digits, and empty, `.` and `..` segments fail. License names have one segment. The adapted list's variables are typed counts, identifiers and the rewriter's primitive parameter types and nondeterministic calls. Values outside the writer's alphabets make the adapter skip with `LICENSE_UNCLEAR`.
- The record runs to EOF. Its explanatory text, blank lines, read lines and statement lines must round-trip exactly. JSON strings encode `<`, `>`, `&`, backticks, asterisks, underscores and square brackets as `\uXXXX`, so upstream text cannot introduce Markdown comments, entities, emphasis, code spans or links. The canonical writer emits LF; CRLF, a lone CR, alternate escaping, extra blank lines and later sections fail the byte comparison. The pin's dep5 entry has underscores, now encoded as `\u005f`; its decoded text and the copied programs are unchanged.

`LICENSE_UNCLEAR` also reports the path and SHA-256 of a text with no reviewed reading,
any Unicode escape in the header, and a by-path file outside the closed grammar.
The source's `<name>.license` is kept beside its adapted copy as `<OrigClass>.java.license`.

## 14. Stop fixtures

A stop fixture expects extraction to stop before it makes a document, under `docs/ir-spec.md` 2.6. Its `.asm` header has `compilers: assembler`, `stop: <binary-class> <rule>` (CF1, CF2 or CF4), and `entry: <id>, ...`. CF3 is the scope of those rules, not a value. There are no method parts and no verdict, reason, evidence, witness, covers or bound fields. `entry` without `stop` is an error. The ordinary source, feature and milestone fields are still required.

The stop class and every entry class are blocks in the listing. Each entry names a declared method with code. In an ordinary block it has a body. In a raw block its name and descriptor labels are literal `utf8 "..."` items matching the id, its flags contain neither ACC_ABSTRACT nor ACC_NATIVE, and it has exactly one attribute named by a literal `utf8 "Code"` item. That payload starts with `u2 max_stack u2 max_locals u4 code_length`, with code_length from 1 to 65,535. Lint reads listing text and decodes no `bytes` entry. The remaining code structure belongs to the writer's rule below.

The writer breaks exactly one of CF1, CF2 and CF4, in exactly the header's class. Every other byte is a class file by JVMS §4, and every attribute payload has its section's structure. Every class is in the primary class's package, outside the JDK image. No unit holds a module descriptor or a descriptor candidate name (section 12). A fixture with verdicts never holds a broken raw class.

For an active stop unit, the extraction is exactly `Lifting.document(ClassPath.of(Compilers.classPath("assembler", D)), entries, Ir.Compiler.assembler, true)`, with D the unit's build directory and entries in header order. It bypasses the Resolver and extraction memo. All readers use this one judgment, inside the same failure handling as ordinary units.

It passes only when extraction throws a decided LiftFailure, its `methodId()` is the header's class or a header entry of that class, and its entire message is `<methodId>: the class file cannot be read: <rule>: <nonempty detail>`, with the header's rule. This is the judge's reading of the lifter's message; detail is one string, including any line breaks. A document, an EntryException or any other decided failure is `stop-mismatch`, with `assembler: expected the stop <class> <rule>; got <outcome>` (line separators replaced with spaces and clipped). Internal failures and runtime failures keep ordinary units' `internal-failure` and `internal-error` kinds and payloads. Machine failures still end the command. A decided LiftFailure may carry a LinkageError only when all Errors in its cause chain are LinkageErrors and no VirtualMachineError occurs in its chain or suppressed exceptions at any depth; I/O failures, interruptions, cause loops and other Errors remain fatal.

A stop fixture has no IR, manifest or Lean golden and no evidence result. No stop unit is memoized; `--update` writes nothing for it. A file at any of those paths is stale and fails. A passing dump writes nothing; a mismatch writes the unit's error, so a mutation's changed count moves when the judgment does. Coverage counts no part. No stop class reaches the evidence readers, monitor or static-read reader. Earlier-milestone missing-golden rules do not apply to stop fixtures.

## 15. Checker document fixtures (M6)

A document fixture is `tests/fixtures/java/document/<Name>.ir`, only there. A `.java` or `.asm` beside it with the same stem is a `stem` error. It tests the ownership checker independently of the lifter. The document is written by the test writer from `docs/ir-spec.md`; its expected verdict and reasons come from `docs/ownership.md`. It is outside the JVM-to-model claim. PLAN §9.4 and promise `soundness.md` section 7's verdict-evidence requirements refer to verdict fixtures with class files (decision "M6-G4-r1", the person's standing answer (a)); this kind carries no verdict evidence and counts for no coverage. Promise v5 will clarify that wording.

The header has `source: ir-document`, `feature`, `compilers: document` and `milestone`, then one or more `method:` parts with `verdict` and, for `REJECT`, `reason`. Parts inherit the file defaults as in section 4, and reasons compare by section 3.2. There is no implicit entry. `evidence`, `witness`, `covers` and `bound` are forbidden everywhere in the header. `document` is wired at M6 and names no compiler. No other extension accepts either `document` or `ir-document`.

The first line not starting with `//`, and every byte after it, is the document text. Whitespace around the JSON value is allowed. The header's line endings remain LF-only; carriage returns in the document text are governed by the IR reader's JSON whitespace rule, and the build copy preserves them. `fixtures build` checks all of the following before admitting the fixture:

- The IR reader accepts it under sections 9, 9a, 10 and 10a–10f of `docs/ir-spec.md`.
- There is no `classes` member, call node (statement or assignment value), throw statement, or parameter `kind` member. Every method's `compiler` is `javac`. These restrictions exclude constructs whose meaning depends on the lifter; the list is closed.
- Every method id's class and every constant holder is in package `document`.
- Each selector names exactly one lifted or refused method, using section 4's grammar; `<clinit>` is unselectable. The primary class is the first method's class, in document order.
- The IR writer's bytes and the input are the same JSON value: object-member order and whitespace do not matter. No member may disappear or change.
- `FunctionNames.of` gives distinct, permitted names to every method, including refused records, under `docs/naming.md`. A naming refusal is a build error carrying that function's message; rename the method. This also ensures naming succeeds for any accepted subset.

A part depending on ownership text whose implementation has not merged waits by section 3.1, including the corresponding waiting line in `STATUS.md`.

The build writes `<out>/document/<stem>/document.json`, an exact byte copy of the document text, and `methods.tsv` beside it: one line per method in document order, `lifted<TAB><id><LF>` or `refused<TAB><id><LF>`. The Resolver reads only that index; no class-file entry point accepts a document fixture. Both files are required for a built unit. The IR reader runs only during the build and inside the extraction unit's catch. In mutation runs the control CLI alone builds fixtures; mutants read that output with `--built`.

The unit reads the copy with the same reader, writes it with the IR writer, compares the JSON values, and gives the writer's bytes to the ownership checker. Every step is inside the unit's catch. It runs no lifter, emitter, IR rewrite or Lean rewrite. The unit is memoized under the build files' names and bytes, selected entries, and all code it reads, as other extraction units are; failures are not stored.

Its records are `expected/ir/document/<stem>.ir.json` and `expected/manifest/document/<stem>.manifest.json`. `golden --update` writes these; `golden` compares them byte for byte. Triage reads the first IR against the input and the manifest against the header. Later changes follow PLAN §11.6. Missing and stale rules are the ordinary golden rules. There is no Lean golden or evidence result; a file at either path is stale, including when that fixture is selected explicitly.

A document refusal or checker limit is `manifest-failed`; a changed JSON value is `document-mismatch`. Both fail the unit. A reported internal failure is `internal-failure`; a runtime exception is `internal-error` with the existing root type and innermost Achates frame. Machine failures, including an `IOException` anywhere in the cause chain, stop the command. `dump` writes `document/<stem>.error` for a failed unit and still completes its dump; evidence emits the existing mutation failure classification. An internal failure is a harness error; a timeout is never a catch. A reader that attempts to compile or run a document gets an exception from `Compilers` or the Resolver, never a silent skip.
