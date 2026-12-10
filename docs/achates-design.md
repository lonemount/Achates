# Achates: design, testing, organisation and state

**As of 2026-11-20.** Describes the repository's `main` branch at commit `51c76abf1` ("C2: models: the builder on Codex gpt-6.2-sol").

Every fact below comes from the repository: `PLAN.md` (revision 2, 2026-09-28, with the person's later edits), `CLAUDE.md`/`AGENTS.md`, the promise package under `docs/promise/`, the specifications under `docs/`, `docs/decisions.md` and its archives, `plan/`, `STATUS.md`, `RUNBOOK.md`, `agents/` and the git history. "The person" is the project's human owner, the project's own term. "The operator" is a Claude Code or Codex session the person runs on the host to drive the runbook. Where a source gives exact numbers, names or rules, they are kept.

---

## 1. Summary

**What Achates is.** Achates is a generic, deterministic compiler. It turns a supported subset of JVM bytecode (class files from `javac`, ECJ and `kotlinc`) into Lean 4 models that can both run and be reasoned about. Each model comes with a machine-readable *assumption manifest* that says exactly when the model is faithful to the JVM. The name comes from Aeneas's companion in the *Aeneid*. Its design follows Aeneas, the tool that turns safe Rust into pure Lean functions.

**Why it needs an ownership checker.** Aeneas can model a Rust mutable borrow as a value that goes in and comes back updated, because Rust's borrow checker guarantees there is no aliased mutable state. The JVM guarantees nothing of the kind. Achates supplies the missing piece itself: an *ownership checker* that accepts only methods whose heap use is tree-shaped under stated assumptions. For each accepted method it emits pure Lean functions in the Aeneas style. A written parameter, `this` included, comes back as an updated value.

**Purpose.** Achates is independent of any benchmark or downstream project. PLAN names one consumer: a Java-to-Rust translation-verification pipeline, which integrates Achates and evaluates it on its own code. A planned bridge (M9, after v1) relates Achates models to Lean models of Rust extracted by Aeneas, or by "Anchises", a tool the person is considering that would take Charon's LLBC (Rust's intermediate form) to Lean in the Achates pattern. With that bridge, a consumer could state "the Rust matches the Java" in Lean.

**What it outputs.** For a class path and a set of entry methods:
- an *IR document*: JSON, schema `achates-ir/0.1`, a typed, stack-free form of each method with every check that can throw written as an explicit statement;
- a *manifest*: schema `achates-manifest/0.1`, with each method's verdict (`ACCEPTED` or `REJECTED` with reason codes), its read and write summary, and its `assumes` list;
- a *Lean package* of seven modules (`Types`, `Consts`, `Funs`, `Ir`, `Tv`, `Bridge`, `Main`). It builds against the trusted Lean library `AchatesExec`, runs as a native executable, and since M12 holds a per-method *translation-validation theorem* `<fn>.tv`;
- a *readiness report* (`achates scan`) that tells the owners of the code which methods are accepted and why the others are not.

**What it promises.** Take an accepted method `m` with manifest assumptions `A`, and a JVM state satisfying `A`. Then JVM execution of `m` and the generated Lean function agree: a normal return if and only if `ok` with equal abstracted values; a throw of class `C` if and only if `throw C`; divergence if and only if `div` (section 6). The claim is not a theorem as a whole. It rests on a stated *trusted base*. Since M12, for a method whose theorem `<fn>.tv` passes the validation check, the ownership checker and the emitter are no longer part of that base.

**Soundness over coverage.** When the tool is unsure, it rejects with a reason code. It never emits a model that is only "usually" right.

**Version state.**
- v0.1 is checkpoint **C2**, the release candidate. It is in progress.
- v1 is checkpoint **C3**, after milestones M10, M11, M14 (Android Dex) and M13.
- Milestones M0 to M8, M12 and checkpoint C1 are closed.
- The promise package is at "m12", Version 7, approved by the person on 2026-11-14.

---

## 2. Scope

### 2.1 The supported subset

PLAN §3.1 defines the v0.1 bytecode subset. Later milestones widened it as recorded in `docs/ir-spec.md` (the M1 to M6 subsets).

| Group | Instructions / features |
|---|---|
| Constants | `iconst_*`, `lconst_*`, `bipush`, `sipush`, `ldc`/`ldc2_w` (int/long; String only as an exception-constructor argument), `aconst_null` |
| Locals | `iload`/`lload`/`aload`/`istore`/`lstore`/`astore` (+ `_n`, `wide`), `iinc` |
| Int/long arithmetic | `iadd isub imul idiv irem ineg`, `ladd lsub lmul ldiv lrem lneg` |
| Bitwise / shifts | `iand ior ixor ishl ishr iushr`, `land lor lxor lshl lshr lushr` |
| Conversions | `i2l l2i i2b i2c i2s` |
| Comparison / branch | `lcmp`, `if<cond>`, `if_icmp<cond>`, `ifnull`, `ifnonnull`, `goto`, `tableswitch`, `lookupswitch` |
| Arrays | `newarray`, `multianewarray` (all dimensions given, primitive leaf type), `arraylength`, `[ilbcsa]aload`, `[ilbcsa]astore`. `anewarray` is rejected (`NULL_ELEMENTS`). |
| Objects | `new`, `getfield`, `putfield`, `getstatic` (constants only), `putstatic` (only in `<clinit>`); `instanceof`/`checkcast` only for closed hierarchies |
| Calls | `invokestatic`, `invokespecial` (including `Object.<init>` and JDK exception constructors), `invokevirtual` resolved to one target |
| Exit | `ireturn lreturn areturn return`, `athrow` of a freshly constructed exception (no handlers) |
| Stack | `pop pop2 dup dup_x1 dup_x2 dup2 dup2_x1 dup2_x2 swap` (removed by lifting) |
| Types | `boolean byte short char int long`; primitive arrays, nested; final classes and *leaf classes* (not final, not abstract, superclass `Object`, extended by no analysed class) under `closed_world` (M4); application exception classes (M4); Kotlin nullable references as `Option`, unsigned types, data classes, sealed classes (M6) |

What each milestone added:
- **M4:** objects of final and leaf classes, fields, constructors, instance methods, calls with summaries, and dispatch resolved by class-hierarchy analysis.
- **M5:** static constants read by reflection after class initialization, under a closed `<clinit>` grammar. JDK models for an exact list of descriptors (29 admitted JDK models, beside 87 Java operations). `UNKNOWN_EXTERNAL` for callees that have no model.
- **M6:** Kotlin. Metadata gives the `nullable` and `unsigned` flags, the unsigned rows, data classes, companion objects, default-argument marker methods and closed hierarchies (a sealed class closed by `PermittedSubclasses` and final leaves).

**Compilers.** Every Java fixture is compiled with `javac` and ECJ, and every Kotlin fixture with `kotlinc`. Each program must extract under every compiler that can produce it, and every variant must agree with the JVM. Some fixtures are `.asm` listings that no compiler produces.

**Pinned versions** (`versions.toml`, `lean/lean-toolchain`):

| Component | Pinned version |
|---|---|
| JDK | Temurin 21.0.12.1+1, with an image hash. The same JDK produces the ground truth. |
| Gradle | 8.10 |
| Lean | `leanprover/lean4:v4.34.1`, Lean core only, no Mathlib |
| ASM | 9.10.1 |
| ECJ | 3.46.100 |
| Kotlin | `kotlinc` 2.4.20, `kotlin-metadata-jvm` 2.4.20 |
| SPDX License List | 3.29.0 |
| SV-Benchmarks | a pinned commit, the sets `jbmc-regression`, `jpf-regression` and `algorithms` |
| Aeneas | deferred to M9 |

The agent image (`ops/image/Dockerfile`) pins Claude Code 2.1.330 and Codex CLI 0.171.0.

### 2.2 What is rejected, and how

Out of scope for v0.1, each rejected with a reason code:
- `float`/`double`;
- `invokedynamic` (lambdas, string concatenation, a record's `equals`/`hashCode`/`toString`);
- `invokeinterface` unless it resolves to a single target;
- exception handlers, monitors, reflection;
- `java.util` collections, and `String` beyond constants passed to exception constructors;
- threads, `jsr`/`ret`;
- object arrays and `new int[n][]` (`NULL_ELEMENTS`);
- Kotlin coroutines and lambdas;
- class files of major version 50, and the classes that extend or implement one (`VERIFIER_CHOICE`).

A rejection is a reason record `{"code", "detail"?, "at"?, "line"?}`. A method is never accepted in part.

Some limits refuse the whole document instead of a method, and then no manifest is written:
- the analysis gives up after judging 1,000,000 statements;
- it gives up at a nesting depth of 100,000;
- it gives up when a path outgrows the bound set by the deepest type.

No reason code means "too large". IR expressions are at most 64 deep. Within a method, nesting is limited to 32 levels (Lean takes 65).

**Why rejection is always safe.** A `REJECTED` method promises nothing. A wrong rejection loses coverage, never correctness. Rules that are deliberately cautious (`AMBIGUOUS_PATH`, `NULLABLE_FIELD`, `VERIFIER_CHOICE`, `UNRESOLVED_DISPATCH`, `CLINIT_SIDE_EFFECT`, `OBJECT_METHOD`, `CTOR_EARLY_STORE`) need no evidence, for that reason. The full code list is in section 4.4.

### 2.3 Measured coverage on real code (M7)

Seven pinned libraries: commons-codec 1.23.0, commons-lang3 3.21.0, joda-time 2.15.0, commons-numbers-core 1.3, commons-numbers-fraction 1.3, lets-plot commons 4.11.0 and lets-plot datamodel 4.11.0.

The deep pass, at seed 20260930:

| Measure | Result |
|---|---|
| Methods scanned | 15,744 |
| Accepted | 617 (3.9%) |
| Differential: pass | 507 |
| Differential: mismatch | 2 (3 across both runs). All are huge `new T[n]` allocations where the JVM runs out of memory, which `no_oom` places outside the claim. |
| Monitor violations | 0 |
| Timeouts | 0 |
| Harness failures | 107, almost all library classes that have no no-argument constructor for the input builder |

The five top blockers, each out of scope:
1. strings (about 4,000 methods);
2. callees without a model (10,722);
3. reference types outside the plain-class forms (9,917);
4. open dispatch (1,919);
5. floating point (1,112).

### 2.4 Android Dex (M14, planned)

The person asked for Android Dex support in v1, after M11 (2026-10-26; plan change 7, decision "M8-S1", item 6). M14 will add a second lifter, from Dex into the same IR. It shares the IR, the structurer, the checker, the emitter, `AchatesExec`, `AchatesProof`, the Kotlin reader and the testing. Its parts:
- register code with type inference, because Dex has no stack maps;
- D8 and R8 output as further compilers;
- an oracle on ART;
- the Android library's differences in the JDK models;
- no unchecked converter such as dex2jar in the trusted base.

M12 kept a constraint for it (decision "M12-plan", item 4). The IR semantics is written over the IR document alone. Its types mention no JVM stack, class-file notion or bytecode offset. So a Dex lifter's output is judged by the same `Sem.tv` and the same tactic, and M14 adds only its lifter to the trusted base. M14's plan is not yet written.

---

## 3. Architecture

### 3.1 The pipeline

```
 .class files (javac, ECJ or kotlinc, compiled with -g)
        │  achates extract   (ASM → lifted, typed, explicit-check IR; CFG structuring; Kotlin metadata → IR flags)
        ▼
 Achates IR (JSON, achates-ir/0.1)
        │  achates check     (ownership / nullness / effects; summaries; reject with reason codes)
        │  achates scan      (check over a whole class path → readiness report)
        ▼
 IR + assumption manifest (achates-manifest/0.1)
        │  achates lean      (functionalization; loops → recursive functions; constants; Ir term; Tv theorems)
        ▼
 Lean package: Types · Consts · Funs · Ir · Tv · Bridge · Main
        │  built against AchatesExec (Java semantics on Lean-core BitVec; definitions only)
        ▼
 executable models (differentially tested against the JVM) + theorems (AchatesProof, ProofRegression, Tv)
```

How Achates maps onto Aeneas and Charon:

| Aeneas / Charon | Achates |
|---|---|
| Charon: rustc driver → LLBC (JSON) | `achates extract`: ASM → Achates IR (JSON) |
| Control-flow reconstruction (ULLBC → LLBC) | the structuring pass inside `extract` |
| Borrow checking guaranteed by rustc | `achates check`, built here |
| Mutable borrows → updated values | written parameters, `this` included, returned as updated values |
| `Result`: `ok` / `fail` / `div` | `JResult`: `ok` / `throw` / `div` |
| Loops → recursive functions | loops → recursive functions returning a tagged exit |
| `FunsExternal_Template.lean` | `JdkExternal_Template.lean` |
| Rust std models in Aeneas's library | JDK models in `AchatesExec` |
| Constants evaluated by rustc | `<clinit>` values read from a real JVM by reflection, guarded |

### 3.2 Components

Two implementation languages: Java 21 (Gradle; records, sealed interfaces, exhaustive `switch`) and Lean 4. Shell and Make are glue only. There is no Python in the tool, and the tool makes no LLM calls: the same input gives byte-identical output, and `achates extract` run twice must produce identical bytes. A component is *trusted* when a mistake in it can make the promise false and nothing proves it makes none. Trusted code is written by the trusted builder and reviewed adversarially before merge.

| Component | Directory | Job | Trusted? |
|---|---|---|---|
| IR records, JSON reader/writer, validator; from M12 the Lean-term writer | `frontend/ir` | the IR every stage hands to the next. Validator rules V-*: well-typedness, statements as the only heap operations, etc. Canonical bytes (`docs/ir-spec.md` §9). The writer cuts any list of the document longer than 256 entries into named parts (C2-T1s). | trusted (from the person's governance change `946b110`; reviewed in full by M3-R2) |
| Lifter | `frontend/lift` | ASM → unstructured typed IR. Inserts the explicit checks, resolves dispatch, reads class records and closed hierarchies, extracts constants, writes the lifter's reason codes. Types of locals come from ASM's `Analyzer` with `SimpleVerifier`, cross-checked against the StackMapTable. Rules L1 to L53 of `docs/ir-spec.md` §6. | trusted |
| Structurer | `frontend/structure` | CFG → structured IR: `loop`, `block`, `break`/`continue` with targets, `if`, `switch`, outlined blocks; `IRREDUCIBLE_CFG` otherwise (`docs/ir-spec.md` §13) | trusted |
| Ownership checker | `frontend/own` | ownership, nullness and effects; call-site summaries per strongly connected component; the manifest; the "resolution" the emitter reads (`docs/ownership.md`) | trusted for methods without a validated theorem |
| Kotlin metadata reader | `frontend/kotlin` | `kotlin.Metadata` → `nullable`/`unsigned` flags in the IR (D12), through the pinned `kotlin-metadata-jvm` | trusted |
| Emitter | `frontend/emit` | IR + manifest → the Lean package; writes the `Tv` theorems for covered methods (`docs/naming.md`) | trusted for methods without a validated theorem |
| JVM runner, monitor, evidence | `frontend/jvmrun`, `frontend/evidence` | warm NDJSON JVM server (Objenesis + reflection), heap-shape monitor, input objects, evidence witnesses | untrusted |
| Differential, conformance, verify | `frontend/diff`, `frontend/conformance`, `frontend/verify`, `frontend/value` | `achates diff`, `achates conformance`, profiles, memo cache, input generator, value format (D9) | untrusted |
| Scan | `frontend/scan` | readiness report | untrusted |
| Fixtures, coverage, affected | `frontend/fixture`, `frontend/coverage`, `frontend/affected` | header parsing and lint, the milestone token, the coverage rule, golden-driven selection | untrusted |
| Adapter, licenses | `frontend/adapter`, `frontend/license` | `achates adapt` (SV-COMP `main`-with-assertions programs → methods with parameters); the license matcher and its reviewed readings | untrusted |
| JDK closure | `frontend/jdkclosure` | `achates jdk-closure`: renders the listing of 42 JDK and 7 Kotlin model candidates (`docs/jdk-model-closure.txt`), evidence only | untrusted |
| Deep verdict | `frontend/deepverdict` | judges the deep Gradle step from per-module selection and worker records | untrusted |
| CLI | `frontend/cli`, `bin/achates` | all commands (picocli). On the path between class files and model, but built as untrusted code. | untrusted ("on the path") |
| Generator | `generator/` | `achates gen` (Java and Kotlin source, feature sets `m1`..`m6`, `--near-miss`), and `achates reduce` | untrusted |
| Mutation harness | `mutation/` | `achates mutate` (`RunCatalog.java`), the catalog and its patches | untrusted |
| `AchatesExec` | `lean/AchatesExec.lean`, `lean/AchatesExec/**` (`Java/`, `Jdk/`, `Bridge/`, `Sem/`) | Java semantics in Lean (definitions only), JDK models, value-format bridge; from M12 the IR semantics | trusted. No `sorry`, `axiom`, `@[implemented_by]` or `unsafe`. |
| `AchatesProof` | `lean/AchatesProof.lean`, `lean/AchatesProof/**` | lemmas, equations of sealed operations, `jstep`, sealing and fixpoint checks, statement templates, the `Tv` automation (`achates_tv`), the validation check `TvCheck` | trusted (reviewed). `TvCheck` is in PLAN §13's list from M12. |
| Proof regression suite | `lean/ProofRegression/**` | template theorems about models, plus the models' `Tv` theorems | prover's; kernel-checked |
| Conformance runner | `lean/Conformance/` | runs each operation on case inputs | untrusted |

### 3.3 The CLI

Top-level commands, from `frontend/cli`:

```
achates extract      --classpath <dirs|jars> --entry '<Class#method(desc)>'... [--closure] [--compiler ...] --out ir.json
achates validate-ir  ir.json
achates check        ir.json --out manifest.json
achates scan         --classpath <...> (--all | --entry <ID>...) [--report R.md] [--json S.json]
achates lean         ir.json --manifest manifest.json --out <leanDir>
achates jvm-run      --classpath <...> --method <id> --inputs in.ndjson [--heap-check] [--timeout ms]   # ground truth
achates run          --lean-exe <exe> --method <id> --inputs in.ndjson                                # the model
achates diff         --method <id|all|--affected> --profile smoke|quick|deep   [--sem: the IR semantics against the JVM]
achates conformance  --ops all|<op>|--affected --profile smoke|quick|deep
achates evidence     <fixture>|--all
achates fixtures     build | golden [--update] | ir | lean | dump | lint | list
achates coverage     --milestone <token>
achates affected     --since <git-rev>
achates gen          --seed <n> --count <k> [--features m1..m6] [--lang java|kotlin|both] [--near-miss] --out <dir>
achates reduce       <failing-program> --out <dir>
achates near-miss    ...
achates mutate       --targets runtime|jdk|lift|structure|own|emit|ir|kotlin|tvcheck|all --tier quick|deep [--check-patches|--check-planting|--check-tv] --report <md>
achates eval-corpus  --libs realworld/libs.toml --profile quick|deep --report <md>
achates adapt | licenses (jar|match) | jdk-closure | counterexample
```

- Every result of `diff`, `conformance`, `evidence`, `gen` and `eval-corpus` is memoized under a content hash of everything it depends on (D8).
- Class-path options refuse an empty element with exit 2 (C2-T4a).
- `achates scan` writes no Lean. It reports a per-method verdict, reasons with source lines, a reason-code histogram, near-misses (methods blocked by one issue), and hazard flags (shifts, `idiv`/`irem`, narrowing conversions, byte-array loads, unsigned comparisons).

### 3.4 Contracts between stages (PLAN §6)

**IR (`docs/ir-spec.md`, about 680 KB, the authority).**
- *Types:* JVM descriptors (`Z B S C I J`, `[<t>`, `L<class>;`) plus `V`. Parameters, fields and returns carry `nullable` and `unsigned` flags (D12).
- *Places:* `local`, `field`, `static`, `elem`.
- *Expressions:* `const`, `load`, unary and binary operations named by their JVM mnemonics, `conv`, `cmp`, `alen`, `new`, `newarray`, `multianewarray`, `call`.
- *Statements:* `assign`, `store`, `call`, `if`, `switch`, `loop(id)`, `block`, `break`/`continue` naming a target, `outlined`, `return`, `throw`.
- *Explicit checks*, each its own statement: `check.nonnull` (NullPointerException), `check.index` (ArrayIndexOutOfBoundsException), `check.divisor` (ArithmeticException), `check.newsize` (NegativeArraySizeException).
- *Nodes* are JSON objects with a `k` member. A document has a `methods` array; method ids look like `pkg.Class#name(desc)`. A refused method is a record with its reasons. Optional members `classes` (M4) and `constants` (M5).
- *Meaning:* §4, over a state and a heap.
- *Order of effects:* §5.
- *What a lifter must guarantee:* §6, rules L1 to L53.
- *Kotlin flags:* §6a.
- *Refusal:* §7.
- *Canonical bytes:* §9, used to bind the Lean term to the document by hash.
- *Validator rules:* §10 to §10g.
- *Structuring:* §13.
- *Versioning:* a change that makes a valid document invalid or changes its meaning bumps the schema version. Every milestone so far has kept `achates-ir/0.1`.

**Manifest** (`docs/ownership.md` §8). One entry per method, in document order. Example:

```json
{"id": "ex.Limbs#add(Lex/Limbs;)V", "lean": "ex.Limbs.add", "status": "ACCEPTED",
 "reads": ["y"], "writes": ["this"], "returns": {"kind": "void", "updated": ["this"]},
 "assumes": ["nonnull(this)", "nonnull(y)", "unshared(this)", "unshared(y)", "disjoint(this, y)", "clinit_ok", "closed_world", "no_stack_overflow", "no_oom"],
 "externals": [], "callees": ["ex.Limbs#norm()J"], "hazards": ["shift", "narrowing"]}
```

The manifest's `ir_sha256` names the IR file it was computed from, and `achates lean` refuses a manifest whose digest does not match. `assumes` uses only the promise's vocabulary. Adding a word is a promise change.

**Lean output** (`docs/naming.md`, about 220 KB).
- *Modules:* `Types` (one structure and zero object per class taken as a type), `Consts` (extracted constants), `Funs` (one function per callable method of S*, plus one per loop, outlined block and join point in a cycle), `Ir` (the validated IR term `Ir.doc`, `Ir.sha256`, `Ir.entries`), `Tv` (coverage records and theorems), `Bridge` (registry entries and codecs), `Main` (registry, `--sem print/run`, `main`).
- *Imports:* executable modules import only `AchatesExec` and their own package, and never `Tv`. They hold no theorem, no `decide`/`simp` obligation, and none of the words `sorry`, `axiom`, `implemented_by`, `unsafe`. The emitter checks the final text for these.
- *Global names:* every one is written from the root (`_root_.Java.idiv`), so that a program's class names cannot capture them.
- *Function names:* a method is `Class.method`. Overloads get a descriptor-derived suffix. A loop is `Class.method.loop<id>`.
- *Signatures:* parameters follow JVM order with `this` first. A method returns `JResult (ret × this' × p₁' × …)`, updated values for written parameters only. A loop returns `JResult (written params × live locals × exit tag)`.
- *Style:* monadic `do`, with `←` only for fallible steps.
- *Options:* `Funs` sets `maxRecDepth 16384`.
- *Package build:* `compiler.reuse = false` and `moreLeancArgs = ["-fno-inline-functions"]`, about a fifth faster to build (decision "M4-decide"). The build must print no warning.

**Value format** (`docs/value-format.md`, D9). JSON lines `{"v":"achates-value/0.1","args":[...]}` and outcomes `ok` / `throw` / `timeout` / `div` / `fail`. Only `ok` against `ok` (same value) and `throw` against `throw` (same class) are equal.

**Fixture format** (`docs/fixture-format.md`): section 7.

### 3.5 The Lean side

**`AchatesExec`.** Definitions only (D7). It depends on Lean core alone.

| Module | Holds |
|---|---|
| `Java.Prim` | `JInt := BitVec 32`, `JLong := BitVec 64`, `JByte := BitVec 8`, `JShort`/`JChar := BitVec 16` (the operation decides sign or zero extension), and the int/long operations |
| `Java.Bool` | `JBool := Bool`, used at descriptor boundaries only |
| `Java.Conv`, `Java.Cmp` | conversions and comparisons |
| `Java.Array` | arrays (D4) |
| `Java.Field` | field operations |
| `Java.Exn` | exceptions (D11) |
| `Java.Result` | `JResult` and its instances (D2) |
| `Java.Sealed` | the sealing mechanism |
| `Jdk/*` | `System`, `Math`, `Integer`, `Long`, `Arrays`, `Kotlin` |
| `Bridge/*` | value-format reader and writer, model executable server |
| `Sem/*` | the IR semantics, from M12 |

**The sealed-operation rule** (decision "D2 sealed"). Every operation is a `sealed def`. `Java.f` is the projection of an `opaque` holder whose value is `Java.f.real`, the definition word for word. A `@[csimp]` theorem makes compiled code run `Java.f.real`. The equation `Java.f_def` lives in `AchatesProof` (`seal_equations`). The kernel can never unfold `Java.f`. `AchatesProof.Sealed` checks four things: every definition directly under `Java` has the four companions; the equations depend on no new assumption; the compiler's replacement table holds each pair; and kernel probes do not reduce through a holder. The count is 116: 87 Java operations and 29 JDK models.

**Emitted models.** Every loop and recursive method is a `partial_fixpoint` definition over `JResult`, with `div` at the bottom of a flat order. Functions in a call cycle, and join points of a function in such a cycle, go into one `mutual … end` block. Their joint fixed point is `<root>.mutual`. Lean silently picks some other bottom when a result type hides `JResult`, so the build of generated code runs `AchatesProof.FixpointCheck` on every package: `#assert_all_jresult_fixpoints_in Types Consts Funs Bridge Main`. It requires the count of `partial_fixpoint` functions to equal the count in the text.

**The IR semantics** (`lean/AchatesExec/Sem/**`: `Abs`, `Canonical`, `Eval`, `Exec`, `Ir`, `Jdk`, `Run`, `State`, `Text`, `Tv`, `Words`). From M12 this is an executable, heap-based reading of `docs/ir-spec.md` §4 and §5.
- It is total, with a `stuck` outcome for a term outside the validator's rules.
- It is one mutual `partial_fixpoint` block over the document.
- It reuses the sealed `Java.*` operations, so conformance covers them.
- `Sem.Abs` is the abstraction, the rows of `same-behavior.md` §2 written as a Lean definition.
- `Sem.read` is each word's reading as a hypothesis.
- `Sem.expectedWords` is the word list that `assumptions.md` §4 gives a method.
- `Sem.tv doc id model writes words` is the per-method statement.
- `Main --sem run <id>` serves value-format lines through the semantics, which is how `achates diff --sem` ("sem-diff") compares the semantics with the JVM.

**Translation validation ("tv").**
- *The theorem.* For each accepted method whose constructs, and those of every lifted method it calls, are all in the *covered set* (`frontend/emit/src/main/resources/achates/emit/tv-covered.txt`), the emitter writes `<fn>.tv : Sem.tv Ir.doc "<id>" <fn> <writes> <words>` in `Tv.lean`. The `achates_tv` automation in `lean/AchatesProof/Tv/**` proves it. Other methods get a coverage record naming their uncovered construct kinds. Coverage is a set of construct kinds, never a list of methods. A covered method whose proof fails is a bug to fix, never an exclusion by name.
- *The validation check* (`lean/AchatesProof/TvCheck/`, started by `scripts/tv-check.sh`) is trusted code. It rebuilds the statement from the manifest and the document and finds it to be the theorem's type. It confirms that the interpreting instances are the library's, has the kernel check the theorem again with every package declaration it rests on (`Lean.Replay`), and requires the theorem to depend on no axiom beyond `propext`, `Classical.choice` and `Quot.sound`. It refuses a package in which an accepted method has neither a validated theorem nor an uncovered record.
- *M12's record*, on the fixtures: 12,301 theorems of 12,352 accepted fixture methods in 1,548 packages, 0 failures. The 51 uncovered methods all carry `call.overlap`, a call two of whose owned-type reference arguments share a root. `sem-diff` ran 11,986 methods and 50,093,139 rows with 0 mismatches. The audit of covered kinds holds all 99 active kinds.

**`AchatesProof` and the proof regression suite.**
- `jstep`/`jstep*` is the stepping tactic (D3), modeled on Aeneas's `step`, with spec lemmas in an attribute database.
- `bv_decide` handles bit-level goals after `simp only [Java.f_def …]`.
- Statements of the suite come only from four locked templates (`docs/promise/proof-templates.md`): `exnFree`, `loopInv`, `funCorrect` and `equivModel`. Each is bound by the command `achates_theorem`, a SHA-256 fingerprint of the schema bytes, and a witness input checked by `decide` (`achates_witness`).
- The axiom audit (`scripts/audit-axioms.sh`) admits the three standard axioms, and `bv_decide`'s native certificate axioms by name and type, listed apart.
- At M8 the suite held twelve theorems (M8-T3a to M8-T3c) over models such as GCD, popcount, a CRC step and Adler-32.
- `make proofs` builds `AchatesProof` and `ProofRegression` and validates the suite models' `Tv` theorems: 54 of 54 at M12.

**The assumption manifest** is the checker's output (section 4.5), and the theorem consumes it as the `<writes>` and `<words>` arguments.

---

## 4. The ownership discipline and the checker

`docs/ownership.md`, about 300 KB, is the checker's specification. It is written by the trusted builder; the test writer's fixtures and the checker are both written from it. Where code or a fixture disagrees with it, the file is right and the other is a finding.

### 4.1 The model

**Three type classes** (§3):
- **Immutable value classes:** final or leaf classes whose fields are all final and of primitive or immutable types, recursively. Their instances are Lean values; sharing them is harmless. Java records qualify, but calling a record's generated `equals`/`hashCode`/`toString` is `INVOKEDYNAMIC`.
- **Owned mutable types:** primitive arrays, nested primitive arrays, and final or leaf classes with mutable fields. The heap they form must be a *forest*: every object has at most one owner, which is a local root, a parameter, or exactly one field or array slot of another owned object.
- **Everything else** is `UNSUPPORTED_TYPE:<desc>`.

**Footprint.** The footprint of a parameter p, fp(p), is the owned objects reachable from it.

**Access paths** (§4). Each reference-typed local is bound to a static path rooted at a parameter or at a fresh allocation site. Symbolic indices are captured when the reference is loaded, so locals behave like Rust reborrows. Two different paths meeting at a join and then used give `AMBIGUOUS_PATH`.

**The rules** (§6). Each rule has a `rule:` token and accept and reject fixtures with evidence.

| Token | Accepts | Rejects (code) |
|---|---|---|
| `params-borrowed` | reading and writing a parameter's tree in place | a reference rooted at a parameter stored into a slot or field (`ALIAS_STORE`), or returned (`ALIAS_RETURN`) |
| `fresh-allocations` | a fresh array or object moved once into a slot (the local rebinds to the slot), or returned | moved twice or partly stored (`ALIAS_STORE`), returned after a move (`ALIAS_RETURN`) |
| `access-paths`, `merge-paths` | reborrows; paths equal where they meet | a path that may not be the object it holds, used (`AMBIGUOUS_PATH`) |
| `null-elements` | fresh arrays of every dimension; tested maybe-null values | partial allocations, null stored in a row or returned (`NULL_ELEMENTS`) |
| `nonnull-params` | unflagged parameters under `nonnull(p)` | maybe-null uses outside the tests (`NULL_ELEMENTS`) |
| `callee-models` | calls of methods in S* (the largest callable subset) | a call outside it (`UNKNOWN_EXTERNAL`) |
| `type-classes` | arrays, value and owned classes, final or leaf | open classes, flows between two classes (`UNSUPPORTED_TYPE`) |
| `field-nonnull` | constructors that assign every unflagged reference field non-null before any read | otherwise `NULLABLE_FIELD` |
| `call-sites` | overlapping arguments when the callee writes none of the overlap | otherwise `ALIAS_ARGS`, for example `x.mul(x)` when `mul` writes `this`; a null argument (`NULL_ELEMENTS`) |
| `summaries` | recursion and mutual recursion whose writes the arguments do not meet | otherwise `ALIAS_ARGS` |
| `dispatch` | exact calls, or calls resolved by class-hierarchy analysis (`closed_world`) | no single target (`UNRESOLVED_DISPATCH`, the lifter's) |
| `identity` | comparison with `null` | reference comparison, identity hash (`IDENTITY`, the lifter's) |
| `monitors` | none | `MONITOR` (the lifter's) |
| `statics` | reads of extracted constants, and read-only helpers | `putstatic` outside `<clinit>` (`MUTABLE_STATIC`), writes through a static path (`STATIC_ARRAY_WRITE`), static-derived references stored or returned |
| `exceptions` | `throw` of a fresh exception of a modeled class | anything else (the lifter's) |
| `records` | records as values | their generated methods (`INVOKEDYNAMIC`) |
| `object-methods` | static methods and other signatures | lifted instance `equals(Object)Z`, `hashCode()I`, `toString()` (`OBJECT_METHOD`, M6 KD4) |

**Nullness.**
- Reference parameters are *assumed* non-null, and the manifest records `nonnull(p)`.
- Fields must be definitely non-null: assigned on every constructor path before any read, and never assigned null elsewhere. Otherwise `NULLABLE_FIELD`.
- Kotlin's `Intrinsics.checkNotNullParameter`, `checkNotNull` and `checkNotNullExpressionValue` are no-ops on values already known non-null.
- Kotlin `T?` becomes `Option`.

**Dispatch.** `invokestatic` and `invokespecial` are exact. `invokevirtual` is exact if the method is private or final or its class is final. Otherwise class-hierarchy analysis over the closed world must find a single target, and the manifest then lists `closed_world`.

**Summaries** are computed bottom-up over the call graph's strongly connected components, each iterated to a fixpoint.

**Constants.** A static final array or object that the closed world never writes becomes a Lean constant, read by reflection after class initialization. This requires that `<clinit>` writes only its own class's static finals and calls only modeled methods; otherwise `CLINIT_SIDE_EFFECT`.

**Class files of major version 50** (`VERIFIER_CHOICE`; the person's decision of 2026-10-10). For version 50 the JVMS lets a JVM fall back to type inference when type checking fails, and the pinned JVM does so at every minor version of 50. Whether such a class links is therefore the JVM's choice. The lifter verifies no major-50 class and refuses methods, `new`, `getfield`/`putfield` and constant reads whose linking would verify one.

### 4.2 What an `ACCEPTED` entry means

For every execution that satisfies `A`:
1. **The model is the JVM.** The two end the same way and agree, including the *shape rule*: the arguments and the result are trees, pairwise disjoint, and the result shares nothing with an argument.
2. **The summary is true.** `writes` holds every parameter whose footprint can be written, and no unwritten parameter changes.
3. **The manifest is complete.** `assumes` holds exactly the words of `assumptions.md` §4.

### 4.3 Who reports what

| Reporter | Codes |
|---|---|
| The checker | `ALIAS_STORE`, `ALIAS_RETURN`, `ALIAS_ARGS`, `AMBIGUOUS_PATH`, `NULL_ELEMENTS`, `NULLABLE_FIELD`, `UNKNOWN_EXTERNAL`, `UNSUPPORTED_TYPE`, `OBJECT_METHOD`, `STATIC_ARRAY_WRITE` (from M5) |
| The lifter | `UNSUPPORTED_INSN`, `FLOAT`, `INVOKEDYNAMIC`, `EXCEPTION_HANDLER`, `MONITOR`, `IRREDUCIBLE_CFG` (structurer), `UNSUPPORTED_TYPE`, `UNKNOWN_EXTERNAL`, `NULL_ELEMENTS`, `IDENTITY`, `MUTABLE_STATIC`, `STATIC_ARRAY_WRITE`, `UNRESOLVED_DISPATCH`, `CLINIT_SIDE_EFFECT`, `VERIFIER_CHOICE`, `CTOR_EARLY_STORE` |

The checker copies the lifter's reasons into the manifest and does not look inside a refused method.

### 4.4 The full list of reason codes

`docs/fixture-format.md` §6.1 is the exhaustive table: a code not in it is an error in a fixture's `reason`. The evidence column is the evidence a REJECT fixture must carry (section 7.2).

| Code | Detail | Evidence | One line |
|---|---|---|---|
| `ALIAS_STORE` | none | `monitor` | a reference into a parameter's tree (or a fresh object a second time, or a static-derived reference) stored into a slot or field |
| `ALIAS_RETURN` | none | `monitor` | a reference into a parameter's tree, a moved fresh object or a static-derived reference returned |
| `ALIAS_ARGS` | none | `monitor` | arguments that may overlap where the callee writes through one of them |
| `MUTABLE_STATIC` | none | `static-write` or `static-read` | `putstatic` outside `<clinit>`, or a read of a mutable static |
| `STATIC_ARRAY_WRITE` | none | `static-write` | a write through a path rooted in a static |
| `IDENTITY` | none | `shared-vs-copied` | `if_acmp<cond>` without `null`, `System.identityHashCode`, `Object.hashCode()` |
| `FLOAT` | required | `none` | float or double types or instructions |
| `INVOKEDYNAMIC` | none | `none` | `invokedynamic`, a record's generated methods |
| `UNSUPPORTED_INSN` | the opcode | `none` | an instruction outside the subset |
| `IRREDUCIBLE_CFG` | none | `none` | control flow the structurer cannot structure |
| `EXCEPTION_HANDLER` | none | `none` | a non-empty exception table |
| `NULL_ELEMENTS` | none | `none` | `anewarray`, a partial `multianewarray`, null into a row or a non-null slot |
| `MONITOR` | none | `none` | `synchronized`, `monitorenter`/`monitorexit` |
| `UNSUPPORTED_TYPE` | the descriptor | `none` | a type outside the type classes; a marker method's own entry |
| `UNKNOWN_EXTERNAL` | the callee id | `none` | a callee with neither a lifted model nor a JDK or Kotlin model (also gives a template entry) |
| `CLINIT_SIDE_EFFECT` | none | `none` (cautious) | a `<clinit>` outside the extraction grammar |
| `VERIFIER_CHOICE` | none | `none` (cautious) | linking would verify a class of major version 50 |
| `UNRESOLVED_DISPATCH` | none | `none` (cautious) | a virtual or interface call without exactly one target |
| `AMBIGUOUS_PATH` | none | `none` (cautious) | a local whose path is not fixed where it is used |
| `NULLABLE_FIELD` | none | `none` (cautious) | a reference field not definitely non-null |
| `OBJECT_METHOD` | none | `none` (cautious) | a lifted instance `equals`/`hashCode`/`toString` override (M6) |
| `CTOR_EARLY_STORE` | the storing constructor's id | `none` (cautious) | every constructor of a class one of whose constructors stores an array- or class-typed field of its own class before calling `C.<init>` (L33, M12) |

**Planned, not yet on `main`:** `FIXPOINT_BLOCK`, added by task C2-T1w (section 4.6).

The tv construct kind `call.overlap` marks a method as uncovered by translation validation. C2 also names `call.component` for oversized call cycles and `document.size` for documents above the validation bounds approved for C2-T1n.

### 4.5 Which words a manifest lists

For an `ACCEPTED` method, `assumes` holds exactly:
- `nonnull(p)` for every reference parameter (its first part waived where the IR marks p `nullable`);
- `unshared(p)` for every reference parameter;
- `disjoint(p, q)` for every two distinct reference parameters;
- `in_range(p)` for every parameter of type `Z`, `B`, `S` or `C`;
- `extracted_constants` when the activation can read a static field (M5);
- `closed_world` when the activation has a call resolved by class-hierarchy analysis, names a leaf class, or names a node of a closed hierarchy;
- `clinit_ok`, `no_stack_overflow` and `no_oom`, always.

The list follows mechanically from the signature and four computed facts, so two correct implementations write the same list.

### 4.6 The bound of a `mutual` block (C2's current work)

**Why a bound.** C2's step 1 showed that the validation check could not handle the generator's large documents. The first theorem of a document of more than about 220 methods, or of a call cycle of thirty methods, reached Lean's default heartbeat limit; C2-T1c's generated units have 1,502 to 1,569 methods. The operator wanted that capacity back without narrowing anything (decision "C2-T1m"). The route:

| Decision | What it decided |
|---|---|
| C2-T1m | Restore the capacity *by construction*: every fact computed over a whole document or call cycle is precomputed by bounded commands, under their own default count (task C2-T1n) |
| C2-T1r | The IR's Lean-term writer cuts long lists into parts of at most 256 (task C2-T1s, merged) |
| C2-T1u | A recursive component of at most 256 methods is one part |
| C2-T1v | Found that a cold 256-method model does not build at all: at 128 members it builds, at 192 it stops at the default 200,000 heartbeats. So the bound must be the *model's*. Its unit is the emitter's `mutual` block. A method of a block above the bound is `REJECTED` with the new checker code `FIXPOINT_BLOCK`, and its callers follow by the existing rule (`UNKNOWN_EXTERNAL`). Each constant is measured on the package build, cold, at **half the default count** (100,000). |
| C2-T1y | Replaced C2-T1v's measure S by three measures J, N and Q, with no weight per kind |
| C2-T1z | The current form, below |

**The current bound (decision "C2-T1z", 2026-11-20).** For a block B with n functions and R references among them (each occurrence of a name of a block function in the block's text, counted once):

- **J** = n × R, the joint part (references among the functions).
- **N** = the block's nodes, each step and each expression node once. N = Σ N_f over its functions.
- **Q** = Σ s_f² over its functions, where s_f is a function's steps. Its constant is now set by pure steps.
- **P** = Σ b_f × N_f, where b_f is a function's steps that are *not* pure `let`s. A step is pure when the emitter writes it as `let x := e` with no `←`. Binds, checks written as statements, `if` heads, calls and terminals count in b_f.

B is within the bound when

> J / J_MAX + N / N_MAX + Q / Q_MAX + P / P_MAX ≤ 1

computed exactly in integers over the product of the four constants. The constants are powers of two:

| Constant | Value |
|---|---|
| J_MAX | 16,384 |
| N_MAX | 16,384 |
| Q_MAX | 8,388,608 (2²³) |
| P_MAX | 1,048,576 (2²⁰) |

Each was measured at its own end with the costliest measured kind:
- *J:* the cycle builder counts 76,468 at 16,384, and 179,739 at 32,761.
- *N:* every kind builds at 16,384, at most 48,697 (cycle) or 45,264 (one function); at 32,768 one function fails at the emitter's `maxRecDepth`.
- *Q:* pure chains count 67,939; at 2²⁴ the next fails or counts 100,677.
- *P:* 79,410; at 2²¹, 156,879.

**Why P was added.** C2-T1w's census ran over 19,845 block occurrences. Only one block lay above C2-T1y's candidates: `review/M12-T7k`'s `honest mixed mixed` input. It builds at 13,519, far below the 100,000 target, and 80% of its steps are pure `let`s. A constant set by the costliest kind (divisor checks) charged each cheap pure step 49 times its real cost.

**The margin.** Every census block lies at most 0.669 (an upper bound; the stopping block 0.400), and at most 0.956 after one step down of any one constant.

**Mechanics.**
- The checker computes n, R, N, Q, b_f and N_f from the IR alone, by the emitter's rule exactly or by an upper bound the note proves.
- The emitter checks each block it writes against the checker's counts. A larger count of its own is an internal `EmitException`, never a model.
- Taking a method out removes functions and never grows a block, so the rule needs no second round.
- A lone function that is no block is not judged here.
- The promise lists no reason codes, so no promise file changes.
- The rule only refuses: no count, heartbeat, timeout, comparison or input count is loosened.
- Deferred to after v0.1 (C2 "Deferred", rows 11 and 12): models and validation of blocks above the bound, and a function's own length past Lean's limits.

---

## 5. Java semantics in Lean

PLAN §8. The definitions must match the JVMS exactly. Their trust comes from conformance testing against the JVM (check 1).

| Aspect | Model |
|---|---|
| Scalars (D1) | Lean-core `BitVec`: `JInt := BitVec 32`, `JLong := BitVec 64`, `JByte := BitVec 8`, `JShort`/`JChar := BitVec 16`, `JBool := Bool` at boundaries. Operations are total functions with exact JVMS semantics, so `bv_decide` applies directly. No Aeneas or Mathlib dependency. |
| Arithmetic | `add`, `sub`, `mul`, `neg` wrap. `idiv`/`ldiv`: divisor 0 throws ArithmeticException; otherwise truncate toward zero, `MIN / -1 = MIN`. `irem`/`lrem`: divisor 0 throws; the result has the dividend's sign, `MIN % -1 = 0`. |
| Shifts | counts masked to 5 bits (int) or 6 bits (long); `>>` arithmetic, `>>>` logical. Every shift count is an `int`. |
| Conversions | `i2l` sign-extends; `l2i` truncates; `i2b`/`i2s` truncate then sign-extend; `i2c` truncates then zero-extends |
| Comparisons | `lcmp` returns −1, 0 or 1; int comparisons are signed |
| Booleans (D10) | inside a body a boolean is a `JInt` holding 0 or 1. At descriptor boundaries (parameters, returns, fields, `boolean[]` elements) it is `Bool`. `Java.ofBool` gives 0/1; `Java.toBool` keeps the low bit (`& 1`), as `bastore` does. `putfield` of a boolean narrows `& 1`. For byte/short/char fields the pinned HotSpot keeps the low-order bits (a standing condition of the promise). |
| Arrays (D4) | `JArray α := { l : List α // l.length ≤ 2147483647 }`. A reference is `Option (JArray α)` (`JArrayRef α`), with `none` as `null`. New arrays are zero-initialized. A negative length throws NegativeArraySizeException. `multianewarray` builds every inner array and nothing below a count of 0. A bad index throws ArrayIndexOutOfBoundsException; the index test is the single comparison `i.toNat < length`, proved equivalent to `0 ≤ i < n`. `baload` sign-extends; `boolean[]` holds `Bool`; `bastore` truncates to 8 bits; `caload` zero-extends, `saload` sign-extends. An array is a value without identity; that is sound only because the checker forbids observable aliasing. |
| Fields | defaults are zero, false and null. Access through null throws NPE, modeled even though `nonnull` makes it unreachable. |
| Objects | one Lean `structure` per class taken as a type, in `Types`, with a zero object. Closed hierarchies (M6) are values of the node's type, one per variant. |
| Exceptions (D11) | `JExn` holds the class name and its superclass chain. Predefined classes: NPE, ArrayIndexOutOfBounds, IndexOutOfBounds, Arithmetic, NegativeArraySize, ArrayStore, IllegalArgument, IllegalState, UnsupportedOperation, RuntimeException, Exception, Throwable. Their `<init>()` and `<init>(String)` drop the message. `Object.<init>` is a no-op. Application exception classes are accepted when their constructors only call a superclass constructor and set no fields, and `java.lang.Error` is not in their chain. Exceptions compare by exact class name, never by message. |
| Outcome (D2) | `inductive JResult (α) \| ok (a : α) \| throw (e : JExn) \| div`. A lawful monad; a flat order with `div` at the bottom; `PartialOrder`, `CCPO`, `MonoBind` instances. After `throw` the post-state is unspecified, which is sound because handlers are rejected. |
| Statics (M5) | extracted constants become `Consts` values, read by reflection after class initialization |
| Calls | a direct call of the callee's Lean function. A written argument comes back in the result tuple and is rebound. |
| Loops and recursion | `partial_fixpoint` definitions. A loop with more than one exit returns an exit tag; multi-level `break`/`return` are supported. Call cycles and the join points in them form `mutual` blocks. |
| JDK models (M5, M6) | `System.arraycopy` including the overlapping same-array case; `Math.abs`/`min`/`max` for int and long (`abs(MIN) = MIN`); `Integer`/`Long` `numberOfLeadingZeros`, `numberOfTrailingZeros`, `bitCount`, `rotateLeft`, `rotateRight`; `Arrays.fill`, `Arrays.copyOf`; for Kotlin unsigned types, `divideUnsigned`, `remainderUnsigned`, `compareUnsigned`, `toUnsignedLong`. Each model stands for the pinned JDK's method. |

**Decision D2 (2026-09-30, `partial_fixpoint`).** The M0 spike (`lean/Spikes/D2.lean`, Lean v4.34.1) showed that `JResult` takes `partial_fixpoint` with about 25 lines of instances. The test cases covered loops with structure updates, multiple exits and exit tags, nested loops, non-tail and mutual recursion, and a non-terminating loop proved `div` (`spin_div`). There were 30 `#guard` checks against JDK-computed values, and fixpoint-induction proofs. Compiled code runs a loop as a `goto` at about 370 ns per iteration. Learned along the way:
- A missing `CCPO` instance is silently replaced by an inhabitant bottom, hence the fixpoint check.
- `Classical.choice` appears in every loop's axiom closure.
- `Init.Internal.Order` is an internal namespace, so the spike must be rerun when the toolchain moves.

**Decision "D2 sealed" (2026-10-03, the person's option A).** In M2, Lean's kernel failed to build some valid `partial_fixpoint` models. Checking such a definition makes the kernel reduce the first step of each bind, and it opened runtime operations on large constants one unit at a time. Sealing every operation removed this. The spike's results: 7 of 7 minimal failures fixed; 12 of 12 full-range documents; a 52-method document in 28 s where it had failed after 74 s.
- `partial_fixpoint` stays the form, and PLAN §13's claim keeps no fuel bound.
- *Fuel* (every loop takes `fuel : Nat` and returns `div` when it runs out) remains an emitter option, `Recursion.FUEL`, and the named fallback. `achates lean` does not offer it. Taking it would add a fuel bound to the claim, which is a promise change.
- Fuel comes back only on one event: a valid program whose package the kernel cannot build with the sealed runtime for a reason sealing does not remove, and which builds with fuel. The person decides.

**Decision D4 (`JArray` as a list) stands.** Decision "M3-T2": `JArray` is D4 as written, and the `Array α` fallback was not taken. M7 measured speed and needed no switch. A switch to `Array` would be a `@[csimp]` change behind the same names.

**D3 (proofs).** Spec lemmas of each operation are proved once from `Java.f_def`. A proof rewrites with equations and never unfolds an operation. M8-S1 answered PLAN §16 questions 1 and 2:
- The ergonomics are acceptable. Straight-line and bit-level code closes with `unfold`, `simp only` with the operations' equations, then `bv_decide`.
- Loops use `<f>.eq_1` and `fixpoint_induct`.
- Termination needs a measure chosen by hand.
- `jstep` plus `bv_decide` is enough for straight-line code and constant-bound loops, but not alone for unbounded loops and recursion.

**D6 and D7.** The core depends on Lean core only. Proofs stay off the executable path: generated `Funs`, `Bridge` and `Main` import only `AchatesExec`.

---

## 6. The promise package and soundness

### 6.1 What it is

`docs/promise/` holds the decisions about *what Achates promises*. These are choices, not facts an AI can check, so a person approves them. It is the project's one routine human approval.

| File | Version | Holds |
|---|---|---|
| `soundness.md` | 7 | the claim, how it reads, what it does not cover, calls and externals, the trusted base, counterexamples |
| `assumptions.md` | 7 | the `assumes` vocabulary, standing conditions, which words a manifest lists |
| `same-behavior.md` | 7 | how outcomes, values, updated objects, exceptions, timeouts and divergence are compared |
| `evidence-assumptions.md` | 7 | the evidence table, what each check does not show, the tools of the evidence (not trusted for the claim), how the harness meets the words, the tool's own JVM and launch frame |
| `proof-templates.md` | 7 | the four locked statement templates, holes, witness rule, fingerprints |
| `licenses.md` | 3 | the license allowlist for copied public programs and corpora |
| `APPROVED.lock` | — | SHA-256 of each of the six files, `Approved-By`, `Approved-On` (2026-11-15 on `main`) |

**Approval history** (commits to `APPROVED.lock`):

| Version | Date | Milestone and content |
|---|---|---|
| v1 | 2026-10-03 | M3 |
| v2 | 2026-10-05 | M4, leaf classes |
| v3 | 2026-10-05 | M4, license rule 3 |
| v4 | 2026-10-14 | M6, rounds 4 to 22 |
| v5 | 2026-10-24 | M7, layout only |
| v6, "final" | 2026-10-29 | M8, after sixteen review rounds |
| m12, Version 7 | 2026-11-14 | M12, trusted base in two cases, four rounds |

### 6.2 The claim (PLAN §13, quoted word for word in `soundness.md` §2)

> **Claim.** Take any accepted method `m` with manifest assumptions `A`, and any JVM state that satisfies `A`: the arguments are non-null; the arguments' owned footprints are pairwise disjoint and unshared; any statics `m` touches are the extracted constants; the closed-world dispatch assumption holds; no StackOverflowError or OutOfMemoryError occurs. On such a state, JVM execution of `m` and the generated Lean function agree:
> - `m` returns normally with result `r` and updated written parameters **if and only if** the Lean function returns `ok (r, …)` with equal abstracted values;
> - `m` throws class `C` **if and only if** the Lean function returns `throw C` (post-state unspecified);
> - `m` diverges **if and only if** the Lean function returns `div`.

**Key readings** (`soundness.md` §1 to §5):
- *Accepted method:* a method of an IR document that `achates extract` wrote on the pinned JDK, launched as `bin/achates` starts it, with a manifest from that same document and status `ACCEPTED`. An edited document, or a manifest paired with another document, is outside the claim.
- *Per execution:* the JVMS allows several executions from one state, and the claim speaks of each one that satisfies A.
- *No bound:* `div` means the computation never ends. A model built in the fuel form is outside the claim. Recursion that never ends overflows the stack, which is outside A, so the divergence bullet in effect speaks of loops.
- *The footprint is borrowed whole:* a caller that keeps a reference into an argument's interior across the call gets no promise about it.
- *Two links* (from M12). First, the execution has the outcome the IR's meaning gives. This rests on the lifter, the structurer, the validator and the rest of the base. Second, the IR's meaning agrees with the function. For a method with a validated theorem the second link is a theorem.
- *Not covered:* `REJECTED` methods; methods Achates did not read; executions outside A; runs cut short; the arguments after a throw; effects other than arguments and result; time and memory; the compiled program beyond the function it computes; packages built against another `AchatesExec` revision; `JdkExternal_Template.lean` contents; fuel-form models.
- *Externals:* every name in an accepted method's `externals` has a JDK model (or a model of the pinned Kotlin standard library) that stands for the pinned version's method.
- *A counterexample* is an accepted method and an execution satisfying A on which the two disagree. It is a bug of the trusted base, or a gap in the words or the comparison rules. A model is never made to pass by narrowing A or loosening a comparison without the person's approval.

### 6.3 The words and standing conditions (`assumptions.md`)

| Word | Kind | Holds when |
|---|---|---|
| `nonnull(p)` | entry | p is not null (unless `nullable`), and nothing reachable from p is null (except `nullable` fields) |
| `unshared(p)` | entry and run | fp(p) is a tree; no read static reaches it; every outside write to it is ordered with the activation (happens-before) |
| `disjoint(p, q)` | entry | fp(p) and fp(q) share no object. In v0.1 every pair is assumed disjoint. |
| `in_range(p)` | entry | a `Z`/`B`/`S`/`C` parameter holds a value in its type's range |
| `clinit_ok` | run | every needed class initialization completes normally and writes nothing reachable from an argument |
| `extracted_constants` | run | each static read holds, at its anchor, the extracted constant; no later initializer writes it |
| `closed_world` | run | no class outside the analysed classes overrides a CHA-resolved target, extends a named leaf class, or extends a named node of a closed hierarchy |
| `no_stack_overflow` | run | no StackOverflowError during the activation |
| `no_oom` | run | no OutOfMemoryError during the activation |

Three *standing conditions* belong to every A without being listed:
1. *The JVM and the classes:* the pinned JVM build implementing the JVMS for SE 21, the analysed classes' bytes, linking, platform classes. A careful "another JVM" extension admits other JVMs by two ways.
2. *Code that Achates did not read:* externals behave as in the pinned version.
3. *No other virtual machine error.*

From M6 there is also a condition on the pinned Kotlin standard library's packages.

From M12 each word has a *reading*, a Lean hypothesis on the semantics' entry. Parts that read as `True` are point 3 of `unshared` and parts 2 and 3 of `extracted_constants`.

### 6.4 Same behavior (`same-behavior.md`)

**Values.**
- `int`/`long`: same bits.
- Narrow types: same integer in range (`char` unsigned).
- Unsigned (Kotlin): same bits at width.
- `boolean`: 0 = false, 1 = true.
- Arrays: same length, elements equal pairwise.
- Final-class objects: every field equal.
- Leaf-class objects: the class is exactly C, and every field of C is equal.
- Closed-hierarchy nodes: the variant and its fields.
- `T?`: `null` = `none`.
- Exceptions: binary class name only.

Equality is exact and identity is never compared. Outside a `T?`, a JVM `null` equals no model value.

**A return agrees when** four things hold: the result equals; written parameters equal; unwritten ones are unchanged; and the shape rule holds (trees, disjoint, the result shares nothing with an argument or a read static). Throws agree by class. Divergence agrees with divergence. Every other pair disagrees. A timeout is never a pass.

### 6.5 The trusted base (`soundness.md` §6, PLAN §13)

> **Trusted:** ASM, the lifter, the structurer, the ownership checker, the Kotlin metadata reader and the emitter; the IR's records, reader, writer and validator (`frontend/ir`), with Jackson's streaming parser (`jackson-core`) under the reader; `AchatesExec` and the JDK models; JVM reflection, used for constants; the Lean kernel, plus compiled `bv_decide` where it is used; from M12, the check that validates a method's theorem against the IR semantics (`lean/AchatesProof/TvCheck/`). **On the path, and built as untrusted code or Lean's:** the CLI, Lean's elaborator and Lean's core library.

**Two cases** (from M12, option G):
- **A method whose theorem `<fn>.tv` is validated:** the ownership checker and the emitter are *not* trusted for it. The validation check is.
- **Any other method:** PLAN's list without the validation check.

**Other trusted elements:**
- Libraries a trusted part reads through are trusted with it: ASM, `jackson-core`, `kotlin-metadata-jvm`, and the toolchain's own `Lean` modules for the check.
- On the path: the CLI (untrusted code, not reviewed), Lean's elaborator, Lean's core library (`BitVec`, `List`, `Lean.Order`'s `CCPO` and `fix`). From M12 also Lake, Lean's interpreter, `sha256sum` and the scripts `tv-check.sh` and `lake.sh`.
- Sealing adds nothing to the base: the holders are `opaque` with values, and the equations are kernel theorems.
- Two facts rest on the lifter alone: class-set completeness ("rule 4") and closed-hierarchy nodes.

### 6.6 Evidence (`evidence-assumptions.md` §1)

| Evidence | Covers | Runs | Does not show |
|---|---|---|---|
| Per-operation conformance (check 1) | runtime operations, JDK models, Kotlin library models | quick continuously, deep at C1/C2 | only the rows tried |
| Differential (check 2) | fixtures, generated programs (all compilers), corpora | quick continuously, deep at C1/C2 | only inputs tried and runs that end; only the code shapes of the compilers used. **No test confirms a divergence.** |
| IR semantics against the JVM (`sem-diff`, from M12) | the IR semantics | the deep tier | fixtures only; the value format writes trees, so no aliasing entries |
| Heap-shape monitor and verdict evidence (checks 3, 4) | assumptions, summaries, verdicts | every differential run and verdict fixture | the state after a call only; walks the method's own class's statics |
| Mutation analysis (check 7) | strength of the tests | C1/C2 | only the planted kinds |
| Proof regression (check 6) | proof-friendliness | the gate's `proofs` step and `make proofs` | nothing about the JVM |
| Translation validation (from M12) | each accepted method's theorem or uncovered record | `make proofs` for the suite, the deep tier's `tv` step for all fixtures, a user's run | nothing about the JVM |

What no run exercises is listed explicitly: outside writes, second loaders, other JVMs, erroneous classes, subclasses of leaf classes from outside, and so on. The divergence bullet rests on the construction (the `div` bottom, the fixpoint check), on D2's spike, and on an argument that the emitted functionals are continuous. For validated methods it also rests on the semantics' theorem.

### 6.7 How a meaning change is approved (PLAN §11.6, §11.7)

**The approval path.**
- Agents may draft under `docs/promise/` (marked `DRAFT`). The gate (`scripts/check-promise.sh`, `make check-promise`) fails when any file's hash differs from `APPROVED.lock`.
- Only a person runs `make approve-promise` (`scripts/approve-promise.sh`), which rewrites the lock. No agent may edit the lock.
- Each draft gets two reviews before the person reads it: the reviewer's (`docs/reviews/promise-<v>.md`), and a *second opinion* from a separate session with the reviewer prompt on another model (`docs/reviews/promise-<v>-second.md`), which must not read the first review.
- A change waits on its branch, and other work continues.

**What counts as a promise change:**
- adding or removing a word or changing its meaning or listing rule;
- changing the claim or its reading;
- changing the trusted base;
- changing a template;
- changing a comparison rule.

**Rules decided mechanically, not by people** (§11.6):

| Decision | Automatic rule |
|---|---|
| Accepting a verdict fixture | the evidence rules |
| Treating a surviving planted bug as harmless | only in the Lean definitions, and only with a Lean proof of equivalence |
| Relaxing an ownership rule or a comparison | new accept fixtures pass the monitor; the planted-bug analysis for the rule catches its mutants; a focused deep run passes; the reviewer approves; `docs/ownership.md` and `docs/decisions.md` change in the same commit |
| Accepting a proof statement | its locked template and fingerprint; a witness checked by `decide`; the axiom audit |
| Copying a public program | its license is on the allowlist |
| Updating a golden | the reviewer (trusted paths) or triage (untrusted paths) confirms the change was intended |

**The license allowlist** (`licenses.md`): `MIT`, `BSD-2-Clause`, `BSD-3-Clause`, `Apache-2.0`, `ISC`, `CC0-1.0`, `Unlicense`. Everything else is skipped, including `MIT-0`, `0BSD`, `WITH` exceptions and unlicensed code. Rule 3 reads README, `COPYRIGHT` and `NOTICE` texts only through reviewed readings of their exact bytes.

---

## 7. Testing

Achates is tested against independent references, mostly the real JVM, and the strength of the tests is measured by planting bugs (`docs/testing.md`, PLAN §9).

### 7.1 The seven checks

| # | Check | Question | Compared against |
|---|---|---|---|
| 1 | Operation conformance | Is each Java operation right in Lean? | the JVM, one operation at a time (`conformance/cases/`, 138 case files) |
| 2 | Method differential | Does each model behave like its method? | the JVM, one method at a time |
| 3 | Heap-shape monitor | Did the checker let sharing through? | the objects inside the JVM after each call |
| 4 | Verdict fixtures | Does the checker accept and reject exactly the right code? | verdicts known in advance, each with evidence |
| 5 | Build and snapshots | Is the Lean well formed, deterministic, unchanged unless intended? | the Lean compiler and golden files |
| 6 | Proof regression (M8) | Are models still easy to reason about? | the Lean kernel |
| 7 | Planted bugs | Are checks 1 to 6 strong enough? | deliberately broken copies of Achates |

**Conformance inputs:**
- curated edge values: 0, ±1, ±2, powers of two and their neighbours, MIN/MAX and their neighbours, 31/32/33/63/64;
- exhaustive small domains: every `byte`; every `short`/`char` for unary operations; shift counts 0 to 63 plus negative and oversized;
- random values per profile.

**Differential inputs** are built from the parameter types, edge values first. Arrays have lengths 0, 1, a few small sizes and one larger size. Inputs always satisfy the manifest's entry conditions, and the method's pinned regression inputs are always included. The per-call timeout is 2 s on each side (D13). A timeout is a mismatch to investigate; a JVM timeout against a model `div` is "both diverge", also investigated.

**The heap-shape monitor** checks, after each call:
1. the graph reachable from the arguments and the result is a forest;
2. nothing reachable from the arguments became reachable from a static;
3. a returned reference was not reachable from the arguments, or from a static, before the call;
4. unwritten parameters are deep-equal before and after;
5. (from M4) at each call inside an activation, for `ALIAS_ARGS`.

It exists because the differential run alone misses latent aliasing. In `void f(Box a, Box b) { a.arr = b.arr; }` the post-states are equal as values, but a later write through `b` changes `a` on the JVM and not in the model.

### 7.2 Fixtures

**Format** (`docs/fixture-format.md`, format v2). A fixture is one source file whose header begins `// achates-fixture`. Fields:

| Field | Values |
|---|---|
| `source` | `jvm-spec`, `ownership-rule`, `tricky-source`, `pitfall`, `public:<set>`, `promoted:<origin>-<id>` (origins `gen`, `real`, `review`, `mutant`), `ir-document` |
| `feature` | the catalog name |
| `compilers` | the set that must produce it |
| `milestone` | the token of the first milestone whose gate runs it |
| `verdict` | `ACCEPT` or `REJECT` |
| `reason` | reason codes, for rejects |
| `evidence` | see below |
| `witness` | `Class#method` |
| `covers` | `rule:` tokens and construct tokens |
| `bound` | input bounds for the differential, ACCEPT only; never an assumption |
| `method` | per-method parts |
| `stop`, `entry` | stop fixtures |

A fixture is compiled and keyed alone. Its key is its path under `tests/fixtures/`. A judged method's key is `<path>::<id>`.

**Evidence kinds.** Behaviour needs no confirmation, because the JVM computes it. Verdicts do:

| Verdict | Required evidence | Why it is enough |
|---|---|---|
| ACCEPT | `diff+monitor`: passes the differential and the monitor reports nothing | hidden sharing shows when the code runs |
| REJECT for sharing (`ALIAS_*`) | `monitor`: the witness driver, run under the monitor, produces a violation in an activation of that method | proves the pattern really shares |
| REJECT `MUTABLE_STATIC` | `static-write` (a static's deep snapshot differs across the witness call) or `static-read` (read facts from the class files by ASM, independent of the lifter) | proves the hidden state is real |
| REJECT `IDENTITY` | `shared-vs-copied`: the witness gives different results for the same object twice versus a deep copy | proves identity matters |
| REJECT for an unsupported feature, or by a cautious rule | `none` | a mechanical policy check; a wrong rejection loses only coverage |

A fixture without its evidence does not enter the suite. The test writer fixes or drops it and **never edits a verdict to match the tool**. A disagreement between tool and fixture is a finding for the trusted builder and the reviewer.

**Sources:**

| Source | Where | Writer |
|---|---|---|
| JVMS corner cases (`MIN / -1`, shift by 33, byte-array loads) | `tests/fixtures/{java,kotlin}/spec/` | test writer |
| Ownership rules, an accept and a reject per rule | `ownership/` | test writer |
| Tricky source (Java: `b += 1` on a byte, ternaries, short-circuit, labeled `break`, `return` in nested loops, dense and sparse `switch`, do-while; Kotlin: `when`, ranges, `?:`, `!!`, default arguments, companions, `let`/`apply`, unsigned arithmetic, data-class `copy`, sealed `when`) | `tricky/` | test writer |
| Java-to-Rust pitfalls (signed bytes, overflow, shift masking, division rounding, `%` with negatives, `char` width, bounds checks, null) | `pitfall/` | test writer |
| Checker documents | `java/document/*.ir` | test writer |
| Public programs (SV-COMP `jpf-regression`), with LICENSE files | `tests/fixtures/public/` | test writer, through `achates adapt` |
| Promoted failures | `promoted/<origin>/` | triage |
| Reviewer's sets (202 directories), each with a `run.sh` the gate runs | `tests/fixtures/review/<task>/` | reviewer |
| Shrunk failures pinned by triage | `tests/fixtures/regression/` | triage (PLAN's `corpora/` directory does not exist on `main`) |

On `main` there are 1,361 fixture files under `java`, `kotlin` and `public`. `bin/achates fixtures build` builds 2,280 units with 0 errors. `bin/achates coverage --milestone M12` reports 802 of 802 requirements met and 6,922 active judged parts.

**Coverage rule** (checked by the gate):
- every instruction group and operand type has a fixture under each compiler that can produce it;
- every ownership rule has an accept and a reject fixture;
- every tricky-source and pitfall construct has a fixture;
- every reason code is triggered by at least one reject fixture.

**Goldens** (`tests/fixtures/expected/{ir,lean,manifest,evidence}/`). These are the committed IR, Lean modules and manifests of every fixture under each compiler, and the evidence results. `achates fixtures golden` compares bytes. `--update` is for triage, or for a trusted change whose diff the reviewer confirms. A golden change is not automatically a bug.

**Waiting lines.** A fixture part listed under "Waiting fixtures" in `STATUS.md` is judged only once the tasks it names are done. Only the architect or the person adds such lines.

### 7.3 Generated programs, compilers, corpora

- **Generator** (`achates gen`, `docs/generator.md`, schema `achates-gen/0.1`). It builds abstract programs from supported features and writes them as Java and Kotlin source. Loops have fixed bounds and recursion carries a depth counter, so every program terminates. The feature histogram must have no zero bins. Feature sets are `m1` to `m6`, with up to 9,999 programs per run. `--near-miss` breaks exactly one ownership rule and records the intended reason code. Seeds are fixed in the gate (50 programs, seed 1) and fresh in the deep run (about 10k). Failures are shrunk by `achates reduce` and pinned.
- **Compiler diversity:** every fixture and generated program is built with every applicable compiler.
- **Real-world corpora** (M7): seven pinned libraries in `realworld/libs.toml`, measured by `achates eval-corpus` (section 2.3).

### 7.4 Mutation testing (check 7)

`achates mutate` (`docs/mutation.md`) makes a copy of Achates with one planted bug from `mutation/catalog.toml`, then runs the suites the entry's `caught_by` names. Each mutant has its own frozen snapshot, tree, build, install and result-store upper layer. A control (the unmutated build) must pass the same suites first.

**The catalog** on `main` has 302 entries:

| By component | Count |
|---|---|
| runtime | 131 |
| lift | 52 |
| own | 40 |
| jdk | 28 |
| tvcheck | 19 |
| emit | 14 |
| ir | 6 |
| kotlin | 6 |
| structure | 6 |

| Kind | Count | What it does |
|---|---|---|
| `replace-def` | 159 | replaces a Lean definition, preserving `sealed` |
| `java-patch` | 116 | a source patch of a trusted Java module, built in a scratch copy (decision "M3-mutkinds"; the test writer writes the bug, a builder the patch, the reviewer checks one against the other) |
| `lean-patch` | 19 | patches under `mutation/patches/tvcheck/` |
| `ir-rewrite` | 6 | rewrites an IR document |
| `lean-rewrite` | 2 | rewrites generated Lean |

**Verdicts:** `caught`, `survived`, `equivalent` (a surviving `replace-def` proved equal by a Lean proof term in `mutation/equivalent/<id>.lean`, which uses only the three standard axioms), `stale`, `does not compile`, `not applicable`, `harness error`. **Kill rate** = caught / (selected − equivalent). Stale, uncompilable, not-applicable and harness-error entries stay in the denominator. A verdict needs the judging command's single final `mutation-close` record.

**Failure classes for Java patches F1 to F4** (decision "M5-F3b-guards"):

| Class | What it is | Counts as |
|---|---|---|
| F1 | a reason-coded pipeline failure | a catch |
| F2 | a root runtime exception whose innermost Achates frame belongs to *another* trusted component: the unchanged component stops the planted bug | a catch, detection `error` |
| F3 | a root exception of the planted component itself | harness error, never a catch |
| F4 | a machine or harness failure (an `Error` root, a non-trusted frame, a pack's L2, an invalid suite judgement) | harness error, never a catch |

**Lake failure forms.** L1 is a genuine Lean refusal: exit 1, each failed job with its own positioned error. L2 is every other failure. Only L1 gives "does not compile" or a `proofs:` catch.

**Modes:**
- `--check-patches [--with-waiting]` applies and compiles patches and counts changed fixture parts, without running suites.
- `--check-planting` is the preflight before a deep run.
- `--check-tv` is M12's criterion. It plants `emit`, `own` and `Sem` entries into the proof-suite fixtures and classifies survivors as `checker over-listing (sound)`, `unreached construct` or `gap`.
- The `tvcheck` component (C2-T2b) plants bugs in the validation check. Its suites are `tvcheck:self-test`, `tvcheck:models` and certain review sets.

**Targets** (PLAN §9.5): the gate catches at least 90%; the deep run catches every mutant except Lean-definition mutants proved equivalent. Any other survivor is a test gap, closed by a targeted case and never by raising input counts. C1's final record: 242 entries selected; quick 226 caught (93.39%); deep 225 (92.98%). No survivor; 11 not applicable and 5 to 6 harness errors, each an open gap with an owner. The fixtures alone carried the rate: no catch needed the gate's generated set (PLAN §16 question 5's answer, "0 generated programs").

### 7.5 Tiers, budgets and the CPU-time rule (PLAN §10, CLAUDE.md)

| Tier | When | Budget | Contents |
|---|---|---|---|
| **T0** (`make t0`) | while coding; the pre-commit hook runs it | ≤ 60 s | unit tests of touched modules (JUnit tag `fast`), goldens for affected fixtures, `lake build` of changed `AchatesExec` modules, `achates diff --affected --profile smoke` |
| **T1 gate** (`make gate`) | end of each trusted task and milestone; before merge | ≤ 10 min; a second run in a row ≤ 30 s plus the Gradle tests, which always rerun (decision "M7-rerun") | all fast tests and goldens, determinism, `conformance --profile quick`, `diff --profile quick` over all fixtures plus about 50 generated programs (all compilers, monitor on), `evidence --all`, coverage, role paths, promise check, review sets, `proofs`, build of `AchatesExec` and generated code |
| **T2 deep** (`make deep`) | C1, C2, and focused runs `make deep AFFECTED=1` after trusted changes | hours, no budget | `conformance --profile deep`, the generator at scale (about 10k programs, fresh seeds), the near-miss suite, corpora, mutation analysis, proof regression, from M12 the fixtures' `tv` and `sem-diff` steps, from C2 the generated programs' `sem-diff` row and `tv` line, full builds |

**Profiles:**
- *smoke:* edge values plus pinned regressions, about 60 inputs.
- *quick:* adds exhaustive small domains and 200 random inputs per operation and 100 per method, with a fixed seed.
- *deep:* adds 100k per operation and at least 5k per method, with varied seeds.

**Cost reducers:**
- memoized results keyed by a content hash (except the Gradle tests in the gate);
- cached JVM ground truth;
- golden-driven selection (`achates affected --since <rev>`);
- edge-first inputs;
- proofs off the executable path;
- native executables, batching, one warm JVM server;
- fail fast, then pin.

**The CPU-time judging rule** (PLAN §10.3 item 8). A tier is over budget only when its CPU seconds, divided by the *probe's load factor*, exceed its *share*.
- *The share* is the budget times the cores of its container's cgroup. With 4 cores that is 240 CPU s for t0 and 2,400 for the gate.
- *The probe* (`scripts/gate-probe.sh`) is a fixed small workload: `javac`, a JVM run and a Lean elaboration. Its *quiet CPU* is committed in `scripts/gate-costs.tsv`: 847 ms on `main`, re-measured on the new host (OLD's value was 1,906 ms). It may be changed only by re-measuring as `docs/notes/probe.md` describes.
- *The load factor* is the lowest probe reading during the tier over the quiet CPU, never below 1. Readings at the start and end are taken with none of the tier's processes running.
- *The budget ends nothing.* A tier ends early only at the wall-clock limit, three times the budget from its first line: 180 s for t0 and 1,800 s for the gate.

How a result is judged:
- A gate that fails *only* over budget (every step finished and ok, no set over its cap, nothing ended by the limit) **counts**: its table is recorded and it is not rerun.
- So does a gate whose limit ended a step that was still making progress on a busy host.
- A step that had stopped making progress is a failure.
- The merge gate counts the same way, except that a step the limit stopped before it finished fails it.
- Over budget means less work (trimming, memoizing, moving checks to T2), never raising a budget, share or limit (decision "M6-T8, the person's answer (a)").

**Stress tests and size findings.** Reviews record size and cost observations as "within real sizes" or "beyond real sizes". For example, M12-T5a's review noted that a method of 800 divisions stops in Lean's compiler, while real code reaches 64 divisions in a method. A finding counts when it occurs at sizes real inputs reach. C2's acceptance for the validation check's capacity is measured at "the real size": the generator step's units of 1,502 to 1,561 methods.

### 7.6 When a test fails

Triage stops at the first failure in T0/T1. It shrinks the input (and the program, for generated ones), classifies the failure, pins the shrunk case, and reruns only what the fix affects.

| What failed | Most likely cause |
|---|---|
| Conformance | the Lean definition of that operation |
| Differential, conformance passing | lifter, structurer or emitter |
| Heap-shape monitor | a checker rule or summary |
| An accepted near-miss | a missing or weak ownership rule |
| A surviving planted bug | a test gap |
| The JVM itself seems wrong | almost always our reading of the JVMS |

Never relax a rule or loosen a comparison to make a failure go away.

---

## 8. How the work is organised

### 8.1 Roles

AI agents build, test and review Achates. Every session runs in exactly one role, with its prompt (`agents/<role>.md`), its model (`agents/models.toml`) and its allowed paths (`agents/paths.toml`). The pre-commit hook and `ops/merge` enforce the paths through the commit's `Role:` trailer.

| Role | Does | May edit (`agents/paths.toml`) | Must not |
|---|---|---|---|
| **Architect** | splits a milestone into tasks (`plan/Mn-tasks.md`, each `[trusted]`/`[untrusted]` with role, acceptance command, dependencies); records decisions; drafts the promise package; writes reports; makes the M12 decision | `plan/**`, `docs/decisions.md`, `docs/promise/*.md` (drafts), `docs/m7_corpus.md`, `docs/release-0.1.md`, `docs/bridge.md`, `STATUS.md`, `agents/models.toml`, `agents/README.md`, `versions.toml`, `docs/notes/**`, `realworld/**`; never `APPROVED.lock` | write product code or tests; give the test writer expected verdicts |
| **Builder (trusted)** | lifter, structurer, checker, emitter, Kotlin reader, IR, `AchatesExec`, `AchatesProof`, `docs/ownership.md`, `docs/ir-spec.md`, `docs/naming.md`; requests review | `frontend/{ir,lift,structure,own,emit,kotlin}/**`, `lean/AchatesExec*`, `lean/AchatesProof*`, `lean/Spikes/**`, those docs, `docs/notes/**`, `docs/decisions.md`, `STATUS.md`, `tests/fixtures/expected/**`, `docs/reviews/**` | write verdict fixtures; edit `docs/promise/**` |
| **Builder** | runners, cache, CLI, scan, generator, mutation harness, scripts, Makefile, other docs | everything except the trusted paths, fixtures, conformance cases, `docs/promise/**`, `lean/ProofRegression/**`, `PLAN.md`, `plan/**`, `RUNBOOK.md`, governance files | change trusted code (it writes the need into `STATUS.md`) |
| **Test writer** | fixtures with verdicts and evidence, conformance cases, near-miss programs, public-program inputs, mutant catalog entries | `tests/fixtures/{java,kotlin,public}/**`, `CATALOG.md`, `conformance/cases/**`, `mutation/catalog.toml`, `tests/fixtures/proof-targets.md`, `STATUS.md` | read `frontend/{ir,lift,structure,own,emit,kotlin}`, `lean/**` sources, `mutation/patches/**`, or notes that quote product code; edit a verdict to match the tool |
| **Reviewer** | adversarial review of each trusted diff: writes programs the change would get wrong, files them as failing fixtures, approves or rejects | `tests/fixtures/review/**`, `docs/reviews/**`, `STATUS.md` | see the builder's session, notes or reasoning (it sees the spec and the diff) |
| **Triage** | runs tiers, shrinks and classifies failures, pins regressions, updates goldens when intended, writes `docs/runs/*.md` and `verified/` | `corpora/**`, `tests/fixtures/regression/**`, `tests/fixtures/expected/**`, `docs/runs/**`, `verified/**`, `mutation/equivalent/**`, `docs/reviews/**`, `STATUS.md` | change rules, comparisons or product code |
| **Prover** (M8+) | Lean proofs from locked templates; equivalence proofs of mutants | `lean/ProofRegression/**`, `bridges/aeneas/**`, `mutation/equivalent/**`, `docs/notes/**`, `docs/reviews/**`, `STATUS.md` | edit a statement or a template; add axioms or `sorry` |
| **Promise second opinion** | a second, independent review of each promise draft (reviewer prompt) | as reviewer | read the first review |
| **Operator** | a session the person opens on the host, in the main checkout, to drive `RUNBOOK.md`: proposes each step, runs it on the person's go, reports | nothing itself; governance commits only with the person's OK, trailer `Role: human` | push; `--no-verify`; edit `wt/` or product code; approve the promise |
| **Human** | approves the promise package, decides "Needs a human" items, edits governance files and `PLAN.md` | everything (`[human]`) | — |

A session with no role acts as `builder`.

### 8.2 Models (`agents/models.toml` on `main`)

| Role | Vendor | Model | Effort |
|---|---|---|---|
| architect | claude | `opus` | xhigh |
| test-writer | claude | `sonnet` | high |
| reviewer | claude | `opus` in the file; **runs on Fable 5.2 (`claude-fable-5-2`)** by the operator's standing override | xhigh in the file; high in use |
| builder-trusted | codex | `gpt-6.2-sol` | xhigh |
| builder | codex | `gpt-6.2-sol` | xhigh |
| triage | claude | `sonnet` | medium |
| prover | claude | `opus` | xhigh |
| promise-second-opinion | codex | `gpt-6.2-astra` (prompt `reviewer`) | high |

**The independence rule** (PLAN §11.1, §11.2; the person, 2026-10-06). The builders run on Codex, so the reviewer, which checks trusted work, and the test writer run on models that wrote none of the code. The reviewer shares `opus` with the architect, whose promise drafts it reviews. That is why the second opinion runs on another vendor, in a separate session that does not read the first review. The test writer's independence rests on what it reads: docs and the JVMS, never code.

The reviewer, builder-trusted, prover and second opinion have **no fallback model**, because a fallback could put a checker on the builder's model. If a model is unavailable, a role moves up a tier, never down for trusted work, and never onto the model of the role it checks.

`ops/agent` honours a one-launch override, `ACHATES_MODEL_OVERRIDE="vendor:model[:effort]"`, and refuses one that puts the reviewer or the second opinion on a builder's model.

**Models in use (2026-11-20).** The operator keeps standing overrides in `~/achates-operator/model-override/<role>` (outside the repository), applied to every launch of that role: the reviewer on `claude:claude-fable-5-2:high` (Fable 5.2, the person's choice) and the architect on `claude:opus:xhigh` (the file's own value). So in practice: architect Opus 5.5 xhigh; reviewer Fable 5.2 high; prover Opus 5.5 xhigh; test writer Sonnet 5.5 high; triage Sonnet 5.5 medium; both builders Codex gpt-6.2-sol xhigh; promise second opinion Codex gpt-6.2-astra high. The agent image runs Claude Code 2.1.330 and Codex CLI 0.171.0 (`ops/image/Dockerfile`). When the Codex weekly limit runs out, the operator moves the builders to Claude for the gap (builder-trusted to Opus, builder to Sonnet, never onto the reviewer's model) and back when it resets.

**Model choice principle:** strong models where output must be *judged*, mid or weak where a machine *checks* it. Never let cost push trusted code down a tier.

PLAN §11.3 and `agents/README.md` still describe the earlier all-Claude assignment (reviewer on Fable, builders on Sonnet). `models.toml` is what `ops/agent` reads. Each role has its own home volume (`achates-home-<role>`, shared `achates-home-codex` for Codex roles), so no role can read another's sessions.

### 8.3 Sessions, worktrees and merging

**`ops/agent [-d] [-i] <role> <task> <keyword or instruction>`** does five things:
1. creates `wt/<task>` on branch `<task>` from `main`;
2. reads the role's prompt and model from `main`;
3. starts the agent image with the repository mounted, the role's home volume and the shared `achates-cache` volume;
4. sets the git author `agent-<role>`;
5. runs `claude -p … --append-system-prompt <role prompt> --dangerously-skip-permissions` or `codex exec … --dangerously-bypass-approvals-and-sandbox`.

The container is the sandbox. It can reach the repository, its home volume, the cache, the API credentials and the open network, but not the host's home or a push credential. Role paths are enforced at commit and at merge, not while a session runs.

Keywords: `plan`, `start`, `continue`, `review`, `fix`, `repair`, `triage`, `runs`.

**Other ops tools:**

| Tool | What it does |
|---|---|
| `ops/finish [-d] [-r] [-y] [-f <role>] <task>` | takes a finished task to `main`. It refuses unfinished work. For a branch that touches `REVIEW_RE` paths it runs up to three review rounds (reviewer, then the fixer, then the reviewer), then `ops/merge`. `-r` stops after the review. |
| `ops/merge <task>` | merges `main` into the branch, checks role paths with main's rules, checks review and promise rules, runs the gate, merges into `main`, removes the worktree. One branch at a time. |
| `ops/status`, `ops/logs`, `ops/wait`, `ops/stop`, `ops/sh`, `ops/gate`, `ops/build-image` | monitoring and running commands in containers |

`REVIEW_RE` (`ops/lib.sh`) lists the paths that need review: `frontend/{ir,lift,structure,own,emit,kotlin}/`, `lean/AchatesExec*`, `lean/AchatesProof*`, the proof suite's build configuration, `tests/fixtures/expected/`, `lean/ProofRegression/` and `bridges/aeneas/`.

**Review files.** `docs/reviews/<task>.md`. The first line is `status: requested`, `status: approved (round n)`, `status: rejected (round n)` or `status: rejected (three rounds)`. Three rounds without agreement reject the change, and the current version stays. The reviewer must find everything in one round: a later round checks the repairs.

**Lanes on the current host** (C2's plan):

| Lane | Cores | Use |
|---|---|---|
| T | 0, 2, 4, 6 (four fast cores, one thread each) | the one timed run at a time |
| L | 8 to 11 | sessions |
| S1 | 12 to 15 | sessions |
| S2 | 16 to 19 | sessions |

Deep runs use cores 0 to 17, 44 GB and `JOBS=6`. Sessions in C2 get 16 GB containers. The host moved on 2026-10-13 (decision "C1-host") from OLD `wy-home-linux` (Intel i5-7600K, 4 cores) to NEW `wy-home-dual` (Intel i5-13600K: 6 fast cores with two threads each, logical CPUs 0 to 11, and 8 slower cores, 12 to 19). Long runs are the operator's detached `ops/sh -t <task> -d <name>` runs, followed by a triage session.

**Hooks.** `make bootstrap` installs `scripts/hooks/pre-commit`, which runs `make t0` and the role-path check, and `commit-msg`, which adds `Role: <role>` from the agent's git author and rejects a wrong trailer. A commit may pass the hook only by making `make t0` pass.

**Commit format:** `M<n>: <component>: <change>`, with the trailer `Role: <role>`. In C2 commits read `C2: <component>: …`.

**State files:**
- **`STATUS.md`** has a head (latest checkpoint, last gate, last deep run, the milestone token, the promise version, closed milestones), the task list, "Tasks in progress", "Done this milestone", "Waiting fixtures", "Blockers", "Findings", "Failures under triage", "Lemma requests" and "Needs a human". Closed lines move byte for byte to `plan/archive/*-status-archive.md` at each hand-off, to save tokens.
- **`docs/decisions.md`** holds every decision with its evidence and date (79 on `main`; older ones in `plan/archive/decisions-M0-M7.md`, `-M8.md`, `-M12.md`).
- **`docs/notes/`** records what was learned by inspecting an API or a spec.
- **`docs/runs/<milestone>.md`** holds tier outputs and timings.
- **`verified/trusted.toml`** holds deep-run pass records keyed by each trusted component's git tree, with tags `c1-trusted`, `c1-trusted-b` and `c2-trusted`.

**Raw evidence** over 1 MB is not committed. Its size, sha256, the command and the deciding lines are.

### 8.4 Rules every agent follows (CLAUDE.md / AGENTS.md)

**Never:**
- call an LLM from inside the tool;
- put `sorry`, `axiom`, `@[implemented_by]` or `unsafe` in `lean/AchatesExec*`;
- relax a rule or loosen a comparison to pass a test (PLAN §11.6 is the only route);
- edit `APPROVED.lock`, or merge a meaning change of the promise without the person's `make approve-promise`;
- edit a fixture's verdict to match the tool (test writer), or a fixture at all (builders);
- edit outside the role's allowlist;
- raise a time budget, its CPU share or its wall-clock limit; change the probe's quiet CPU except by measurement; raise an input count "to gain confidence";
- push, create or remove worktrees, merge into `main`, or commit with `--no-verify`;
- get past the pre-commit hook any way but by making `make t0` pass;
- change governance files (`agents/`, `.claude/`, `ops/`, `scripts/check-*.sh`, `scripts/approve-promise.sh`, `scripts/hooks/`, `CLAUDE.md`, `AGENTS.md`). Ask under "Needs a human" instead.

**Always:**
- reject with a reason code when unsure;
- run `make t0` before committing, and `make gate` once before a merge or a review request, judged by the CPU rule (section 7.5);
- run long commands in the foreground and commit before finishing;
- use the commit format;
- take the fallback the plan names when blocked (D2 fuel, D4 `Array`) and record it; with no named fallback, write the blocker in `STATUS.md` and take the next task;
- write T1/T2 output to `docs/runs/`;
- keep raw evidence out of git.

**Session protocol:**
1. Read `STATUS.md`, the current plan and tasks files, and `git log --oneline -20`. Read large files by heading and range.
2. Claim the task in `STATUS.md`.
3. Work in `wt/<task>`.
4. Before leaving, update `STATUS.md`, write notes and commit. The operator merges.

**Safe defaults** so work never waits for a person (PLAN §11.8):

| Situation | What happens |
|---|---|
| Builder and reviewer disagree after three rounds | the change is rejected |
| A license is unclear | the program is skipped |
| A fixture lacks evidence | it is dropped, with a note in `CATALOG.md` |
| A change would alter the promise | it waits on its branch |
| A technical choice is blocked | take the named fallback |
| A model is unavailable | move up a tier |

---

## 9. Milestones and roadmap

Each milestone is a vertical slice that widens the lifter, checker, emitter and runtime, and extends the fixtures and the generator. A milestone's tasks are in `plan/Mn-tasks.md`; closed milestones' files are under `plan/archive/`. Task ids, from `RUNBOOK.md`:

| Id form | Meaning |
|---|---|
| `Mn-plan` | the architect's planning branch |
| `Mn-T<k>[a,b…]` | task k, split by letter |
| `Mn-F<k>` | test-writer item k |
| `Mn-S<k>` | checkpoint or hand-off step k |
| `Mn-runs` | the acceptance record |
| `Mn-R<k>` | a review task |
| `Mn-G<k>` | a gap carried from a checkpoint |
| suffixes `-f1`, `-r` | follow-ups and reruns |
| `C2-T<k><letter>` | step k of `plan/C2.md` split in run order. A task opened by a triage classification takes the next free letter (`C2-T1e`, …). |

| Milestone | Scope and outcome | State |
|---|---|---|
| **M0** | bootstrap; spikes D1 to D3 (D2: `partial_fixpoint` works; D0 pinned versions); verification skeleton; promise-package skeleton; role tooling (`ops/`, hooks, models, paths) | closed |
| **M1** | walking skeleton: static int/long methods end to end (arithmetic including division and its exceptions, bitwise, shifts, `i2l`/`l2i`, booleans), conformance harness, caching, generator v0 | closed |
| **M2** | control flow, `switch`, loops of every shape, recursion; structured IR; ECJ and kotlinc; the fixpoint check; the `.asm` assembler; "D2 sealed" came out of M2's kernel failures | closed |
| **M3** | primitive arrays and narrow types; ownership v1; heap-shape monitor; evidence runner (`achates evidence`); `frontend/ir` became trusted (governance change, reviewed by M3-R2); mutation kinds decided; **promise v1 approved** | closed |
| **M4** | objects of final and leaf classes, fields, constructors, instance methods, calls with summaries, CHA dispatch, application exceptions; the full checker; near-miss generation; `achates scan`; public programs adapter and license rule 3 (reviewed readings); promise v2 and v3 | closed |
| **M5** | constants (`<clinit>` extraction by a closed grammar, run by the JVM); JDK models (exact descriptors, an `Error` check over the pinned JDK's bytes); externals and `JdkExternal_Template.lean`; mutation harness (`achates mutate`); `VERIFIER_CHOICE` | closed |
| **C1** | first deep run and planted-bug analysis (242 entries; quick 93.39%, deep 92.98%); the move to the new host; **M12 decision**: at least 31 structural real bugs against 1 Lean-definition bug, and 16 planted bugs uncaught at deep on the structural side against none on the Lean side, so M12 moved to directly after M8 (decision "C1-S7"). Closed without `verified/`'s deep-run record, by the person's answer (1). | closed 2026-10-18 |
| **M6** | Kotlin: metadata (nullable → `Option`), unsigned types, data classes and companions, default-argument markers, sealed hierarchies as inductives, the intrinsics catalog; promise v4 | closed |
| **M7** | real-world evaluation: seven libraries, 617 of 15,744 methods accepted, the five blockers (section 2.3); M12 rule applied again (at least 48 structural against 1 Lean-definition, so M12 stayed after M8; decision "M7-T6"); promise v5 (layout only); `docs/m7_corpus.md` | closed |
| **M8** | proof support: spec lemmas, `jstep`, bit-level automation, four locked templates, twelve suite theorems, axiom audit; **final promise v6 approved** after sixteen rounds; Android Dex drafted as plan change 7 | closed 2026-10-29 |
| **M12** | deep IR semantics and translation validation (option G): `lean/AchatesExec/Sem/**`, the IR's Lean-term writer, the `Ir`/`Tv` modules, `achates_tv`, the validation check `TvCheck`, `sem-diff`, the launch-frame check; 12,301 of 12,352 fixture methods validated; **m12 promise (Version 7) approved**, removing the checker and the emitter from the trusted base for validated methods | closed 2026-11-16 (M12-S1), with one "Done when" item unmet: the `--check-tv` mutation record, now planned in C2-T2d |
| **C2** | **release candidate v0.1**: re-verify since C1 (whole deep run, mutation at both tiers on every trusted component changed since C1, `make proofs`, corpus at deep, promise words), release notes `docs/release-0.1.md`, tag `v0.1` | **in progress** |
| **M10** | exceptions with handlers: `JResult.throw` carries the post-state; try/catch structured from exception tables with catch by class hierarchy; duplicated `finally` blocks recognised | after C2 (plan not yet written) |
| **M11** | closed hierarchies in Java: sealed interfaces and abstract classes with a closed set of subclasses as a match on a class tag (Lean inductives); object arrays with definite element initialization (`NULL_ELEMENTS` lifted for that case) | planned |
| **M14** | Android Dex (section 2.4) | planned, after M11 (the person, 2026-10-26) |
| **M13** | further extensions: alias-tolerant summaries so that `x.mul(x)` is accepted; immutable `String`; floats (research; in v1 only if a verifiable design is found); an optional Java IR evaluator; whether more library models belong in v1 | planned |
| **C3** | **release v1**: v0.1 plus M10, M11, M14, M13; the person approves the v1 promise package, which covers Dex (the Dex lifter in the trusted base, D8 and R8 as compilers, ART as an oracle) | planned |
| **M9** | Aeneas interop bridge (`bridges/aeneas/`, a separate Lake package at Aeneas's toolchain): relate `BitVec` scalars, `JArray` and `JResult` to Aeneas's types by a simulation relation; one Java-and-Rust demo theorem; `docs/bridge.md`. Its planning decides whether the Rust side is Aeneas or Anchises. | after v1 (the person, 2026-10-31) |

**The road** (PLAN §14): M12, C2, M10, M11, M14, M13, C3, then M9. The tools order milestone *tokens* by this road (C2-T7a): M0 to M8, M12, M10, M11, M14, M13, M9. Checkpoints carry no token.

**The lifter's verification**, a bytecode semantics plus per-method proofs that would take the lifter and the structurer out of the trusted base, was weighed at M12-plan. Its default is "after v1, a milestone of its own planned at C3's hand-off", unless the person places it earlier.

---

## 10. Current state (as of 2026-11-20)

**Milestone token:** `M12`. It stays through C2; C2-S1 switches to `M10`.

**Head state:**
- *Promise:* m12 (Version 7); `make check-promise` exit 0.
- *Last gate on record* (M12-S1, 2026-11-16): failed only over its budget, so it counts. Wall 1,072.5 s of 600; judged 2,645.3 of 2,400 CPU s; all 220 rows ok.
- *Last deep run on record:* M12-S7's ninth affected deep, 2026-11-15.
- *Last whole deep run:* C1-S6's, 2026-10-18.

### 10.1 C2's plan

`plan/C2.md` and `plan/C2-tasks.md` set the steps:
1. `make deep`, whole;
2. mutation, quick and deep, on `--targets all`, plus `--check-patches` and the `--check-tv` line;
3. `make proofs`;
4. the corpus at deep;
5. `make check-promise` and every emitted `assumes` word in `assumptions.md`;
6. release notes;
7. the tag.

Binding rules for C2:
- *The measured tree:* every product change merges before step 1's run, so v0.1's tree is the tree steps 1 to 5 measure. After that, only records merge.
- *Nothing is loosened.*
- *One gate per build task, on lane T.*

### 10.2 What has happened in C2 (all on `main`)

Preparation:
- **C2-T1a**: pre-run of the review part.
- **C2-T1b, C2-T1p, C2-T1t**: review-set repairs, including wrappers that lost a driver's exit status in seven sets.
- **C2-T1c**: a new deep row for the generated programs' `tv` and `sem-diff`.
- **C2-T1e to C2-T1h**: flaky child-JVM tests now run alone; logs name their failing tests; t0's Gradle key follows sourced scripts.
- **C2-T2a**: mutation at two jobs, control counts and caught-check names.
- **C2-T2b**: the `tvcheck` component.
- **C2-F1**: 19 catalog entries for the validation check.
- **C2-T2c**: their 19 patches and the stale ones refreshed.
- **C2-T2e**: the patch check judged by `review/M3-T18`'s judge.
- **C2-T4a**: empty class-path elements refused.
- **C2-T7a**: tokens ordered by the road.

Step 1 and the capacity work:
- **C2-T1d**, step 1 (`DEEP_MUTATION=later JOBS=6 make deep`, wall 12,374 s): **red** at the fixtures' `tv` step, 4 of 2,193 packages. The validation check's id rule refused method ids that had been sanitized to U+FFFD in `REJECTED` rows.
- **C2-T1i** decided the fix, and **C2-T1k** (trusted) moved the id test behind the skip of `REJECTED` rows.
- **C2-T1j** ran the unrun rows. The generator row was red by timeouts only, with 0 value mismatches in 344,342,633 rows. **C2-T1q**'s quiet-host rerun passed: 1,726,479 methods, 0 fail, 0 mismatch.
- **C2-T1c** had measured that all six generated units of 1,502 to 1,561 methods hit the heartbeat limit in `Tv`. **C2-T1m** decided to restore the capacity by construction (task C2-T1n). Then came the bound work: C2-T1r and C2-T1s (lists cut at 256, merged), C2-T1u, C2-T1v (`FIXPOINT_BLOCK`), C2-T1y and **C2-T1z** (the four-measure bound, section 4.6), all architect decisions merged on 2026-11-20.

### 10.3 In progress, and what remains

- **C2-T1w** (trusted; builder-trusted, then a builder for the fixture-format row, then the reviewer) implements `FIXPOINT_BLOCK` and the J/N/Q/P bound in `frontend/own`, `LeanEmitter`'s check, `docs/ownership.md`, `docs/naming.md` and `docs/fixture-format.md`. Its acceptance requires no golden to move. Its branch (not yet on `main`) has resumed under C2-T1z with the design and the build committed. By its latest commit subjects it is in review: the reviewer reports that set `review/M3-T18` stays red, finding F1, where the checker's count ends three of its own plants as F3.
- **C2-T1n** (trusted; builder-trusted, then the prover and the reviewer) restores the validation check's capacity by construction. It waits for C2-T1w for measurements at the bound and at the real size.
- **C2-T1x** (test writer, then triage for the goldens): fixtures at the bound. It starts after C2-T1w and merges after C2-T1n.
- **C2-T1l**: step 1 again, the whole `make deep` on the repaired tree, then the generated `tv` line. Then the operator tags `c2-trusted`.
- **C2-T2d** (step 2: mutation quick and deep, `--check-patches`, `--check-tv`), **C2-T3** (`make proofs`), **C2-T4** (the corpus at deep) and **C2-T5** (the promise words), beside each other.
- **C2-T6**: `docs/release-0.1.md`, covering the approved claim word for word, the trusted base, the evidence table with C1 and C2 numbers, the known limitations (including `FIXPOINT_BLOCK`) and the M12 decision.
- **C2-T7b**: the person tags `v0.1`.
- **C2-S1**: the hand-off, switching the token to `M10`.

### 10.4 "Needs a human" (open entries on `main`)

- **Patch-check exit:** `bin/achates mutate --targets all --check-patches --with-waiting` exits 1 on `main` because of six lines that `review/M3-T18` pins.
  - `lift-cf2-name-only` was decided not catchable.
  - Five entries change 0 fixture parts, because their fixtures are unwritten: `kotlin-fact-wrong-overload`, `kotlin-arity-guard-dropped`, `lift-kd2-marker-ctor-body-unchecked`, `lift-kd3-marker-slot-read-allowed`, `lift-ks1-final-check-dropped`.
  - Decision "C2-T2e" judges the line by `review/M3-T18`'s judge. The five fixtures are deferred to M10-plan.
- **The tag `v0.1`** (C2-T7b): after reading `docs/release-0.1.md` and `docs/runs/C2.md`, the person runs `git tag -a v0.1` at `Merge C2-T6`.
- **Optional:** `verified/`'s record for `own` and `ir` if C1's (c2) harness-error rows recur. The default: the record waits, and the release notes say so.
- **Optional governance:** RUNBOOK §4's C2 lines differ from `plan/C2-tasks.md`. Similar optional entries exist for M6, M7 and M8, and for PLAN §12's plan-file paths, which moved to `plan/archive/`.
- **The `--check-tv` mutation record** (operator): answered. It is planned as C2-T2d's last line, `bin/achates mutate --check-tv --tier quick --jobs 2 --report build/mutation-tv.md`.
- **Capacity:** answered. The operator wants it back, through C2-T1n.
- **Older optional items:**
  - whether kotlinc's default-argument marker methods may be entries (two promise sentences, deferred to C3's v1 promise round), and KD4's breadth (default (a), as designed);
  - a correction to an example in `assumptions.md` about Kotlin runtime versions;
  - task M5-T7c deferred by the person;
  - adding `frontend/license` readings to `REVIEW_RE`;
  - the long generator step in the deep tier;
  - PLAN §3.1/§7 wording ("final classes" could name leaf classes);
  - promoting `review/M2-T2a/IrreducibleCallee.asm` to a product fixture;
  - the agent container's limits;
  - optional PLAN edits from M3.

**Open findings on `main`:**
- *M12-F2:* two planted semantics bugs (`sem-abstract-array-short`, `sem-word-inrange-unchecked`) survive every `AchatesProof.SemTest.*` module.
- *Field-count refusal:* the validation check refuses an honest package whose document has a class of 31 or more fields (`type.head` fuel or universe error at `noConfusion`/`inj`). Found by the reviewer in C2-T1s; for the operator to route.

**Failures under triage** are mostly load-dependent review-set or tooling flakes, each classified with an owner. No limit was raised for any of them.

---

## 11. Key decisions

| Decision | Date | One line |
|---|---|---|
| D0 | M0 | pinned versions (section 2.1) |
| D1 | M0 | scalars are Lean-core `BitVec`; operations total and exact; no Aeneas or Mathlib dependency |
| D2 | 2026-09-30 | `JResult` (`ok`/`throw`/`div`) and loops as `partial_fixpoint`, `div` the bottom; fuel the named fallback, not taken |
| D2 sealed | 2026-10-03 | every runtime operation is a `sealed def` so the kernel never unfolds it; `partial_fixpoint` stays; the claim has no fuel bound; fuel returns only on a defined event, decided by the person |
| D3 | M0 | own `jstep` tactic plus `bv_decide`; proofs rewrite with `Java.f_def` |
| D4 / M3-T2 | 2026-10-03 | `JArray` is a length-bounded `List`; references are `Option`; the `Array` fallback not taken |
| D5 | M0 | ASM rather than SootUp: a small auditable lifter |
| D6, D7 | M0 | Lean-core only; proofs off the executable path |
| D8, D9 | M0 | memoized verification by content hash; own JSON value format |
| D10 | M0 | booleans are `JInt` 0/1 inside a body, `Bool` at boundaries |
| D11 | M0 | exceptions are a class name plus chain; messages dropped; compared by class only |
| D12 | M0 | Kotlin `nullable`/`unsigned` flags in the IR from M0 |
| D13 | M0 | 2 s per-call timeout; a timeout is never a pass |
| D14 | M0 | `achates scan` readiness report; new checker patterns only through the relaxation rule |
| M0-decide | 2026-09-29 | models and default role (`builder`); session limit |
| M3-mutkinds | 2026-10-04 | a planted bug in trusted Java is a source patch built in scratch (`java-patch`), never a switch in the product |
| M3-T9d/e | 2026-10-03 | `frontend/ir` built as trusted code; `jackson-core` named in the base |
| M4-leaf | 2026-10-05 | non-final classes that no analysed class extends are types under `closed_world`; inheritance, abstract classes and `super` calls stay refused |
| M4-decide | 2026-10-05 | generated packages build with `compiler.reuse=false` and `-fno-inline-functions` |
| M5-T1-f1 | 2026-10-10 | `VERIFIER_CHOICE`: the lifter verifies no class of major version 50 |
| C1-host | 2026-10-13 | move to the new host; the timed tier shape `--cpus=4 --cpuset-cpus=0,2,4,6`; nothing loosened |
| M6-T8, person's answer (a) | 2026-10-15 | every budget, share, cap and limit stays as it is on the new host |
| C1-S7 | 2026-10-18 | M12 moves to directly after M8, by PLAN §13's rule |
| C1-close | 2026-10-18 | C1 closes without `verified/`'s deep record by the person's answer |
| M6-plan | 2026-10-13 | Kotlin's five closed forms (KN, KU, KD, KS, KI); `typeSwitch` stays refused |
| M7-T4 / M7-T6 | 2026-10-24 | the five blockers carried to M11 and M13; M12's place confirmed |
| M7-rerun | 2026-10-24 | the gate always reruns every Gradle test task |
| M8-T5 / M8-T5b | 2026-10-25 | final promise v6: four locked templates, binding by fingerprint and witness |
| M8-S1 item 6 | 2026-10-29 | Android Dex in v1 after M11 (plan change 7); the lifter's verification carried to M12-plan |
| M12-plan | 2026-10-29 | the semantics under `lean/AchatesExec/Sem/**`; the per-method statement a library definition (`Sem.tv`), not a template; the trusted base in two sentences; Dex's source-format constraint; the lifter's verification recommended after v1 |
| M12-T1 | 2026-10-29 | the semantics' design: total with `stuck`, one mutual `partial_fixpoint` block, words as entry predicates, `Sem.tv` as two conjuncts |
| M12-T7 | 2026-11-11 | the m12 promise: the trusted base in two cases, the claim's two links, the readings, the abstraction named |
| M12-S1 | 2026-11-16 | hand-off to C2; the token stays `M12`; the lifter's verification takes its default |
| C2-plan | 2026-11-16 | the measured tree; step 1 a whole detached deep run; the deferred table |
| C2-T2e | 2026-11-17 | the patch check judged by `review/M3-T18`'s judge and pins, never by exit alone |
| C2-T1i | 2026-11-18 | the validation check's id rule applies only to rows it does not skip as `REJECTED` |
| C2-T1m | 2026-11-19 | the validation check's capacity restored by construction, never by raising a limit |
| C2-T1r | 2026-11-19 | the IR term writer cuts lists longer than 256 into parts, byte-equal below the bound |
| C2-T1u | 2026-11-20 | a recursive component of at most 256 methods is one part (superseded) |
| C2-T1v | 2026-11-20 | the bound is the model's, unit the `mutual` block; above it `REJECTED` with `FIXPOINT_BLOCK`; constants at half the default count |
| C2-T1y | 2026-11-20 | the bound counts J, N, Q with no weight per kind |
| C2-T1z | 2026-11-20 | the bound adds P; J_MAX 16,384, N_MAX 16,384, Q_MAX 8,388,608, P_MAX 1,048,576; the census within 0.669 |

---

## 12. Risks, open questions, known limits, deferred items

### 12.1 Risks and mitigations (PLAN §15)

| Risk | Mitigation |
|---|---|
| Generator blind spots | compiler diversity, public programs, corpora, the feature histogram, promoted failures |
| The heap monitor sees only post-states | static reject fixtures with evidence, near-miss generation, mutation of checker rules |
| Shared blind spots of AI roles | checking roles on other models and vendors, separate sessions and home volumes, a second-opinion promise review, evidence rules that rely on the JVM and Lean, planted bugs. The builders moved to Codex for this reason. |
| Lean's kernel does not build a valid `partial_fixpoint` model | sealed operations checked by `AchatesProof`; the reviewer's sets pin failing shapes; a build failure fails the gate; fuel stays the fallback |
| Verification cost creep | enforced budgets judged by CPU over the load factor, wall limits, memoization, golden-driven selection |
| Bugs only large runs find | edge-first profiles, pinned regressions, focused deep runs, checkpoints, kill rates |
| The checker is too strict for real code | M7 measurement, the relaxation rule, `achates scan`, M13's alias-tolerant summaries |
| `BitVec` proof ergonomics | `jstep` plus `bv_decide`; answered at M8 |
| Kotlin metadata or intrinsics drift | pinned `kotlinc`, `docs/notes/kotlin-intrinsics.md` |
| Lean version split with Aeneas, and Mathlib build time | separate bridge package, Mathlib cache |
| Slow models | native executables, `@[csimp]` fast paths, the `Array` fallback |
| Lost session context | `STATUS.md`, plan files, notes, the session protocol |
| JVMS corner cases | exhaustive small domains, pinned mismatches |

### 12.2 Open questions (PLAN §16) and their answers

| # | Question | Answer |
|---|---|---|
| 1 | Do `BitVec` operations with `partial_fixpoint` loops, sealed, give acceptable proof ergonomics? | yes, with the hand steps named (M8-S1) |
| 2 | Is `jstep` plus `bv_decide` enough? | for straight-line and constant-bound code; not alone for unbounded loops and recursion (M8-S1) |
| 3 | Which rejection reasons dominate on real code? | strings, missing callee models, reference types, open dispatch, floats (M7) |
| 4 | How much does the monitor catch that the differential misses? | not answered by C1's records; needs a "how" column or a monitor-only form of the entries |
| 5 | How large must the quick generated set be for 90%? | 0 programs; the fixtures alone reach it (C1) |
| 6 | Where do real bugs cluster? | in the structural rules, the lifter above all: at least 31 structural against 1 Lean-definition at C1, at least 48 against 1 at M7. Of 56 structural bugs, 41 were the lifter's, 9 the emitter's, 5 the checker's, 1 the structurer's (M12-plan). |
| 7 | How many Kotlin ownership rejections disappear on their own? | essentially none; `NULLABLE_FIELD` is 2 of 10,531 Java refusals (M7) |
| 8 | Which Kotlin intrinsics appear, and which can be no-ops? | 10 of 46 appear; the three modeled null checks are 92.2% of sites; `areEqual` (5.5%) stays refused (M7) |

### 12.3 Known limits and deferred items

**Known limits:**
- *Out of scope for v0.1* (section 2.2): floats, handlers, strings, collections, lambdas, open dispatch, object arrays, threads, reflection, major version 50.
- *Aliasing:* all reference parameters must be disjoint.
- *After a throw:* no post-state is promised.
- *Validation coverage:* methods with `call.overlap` have no tv theorem and rely on the full trusted base.
- *Block size:* `mutual` blocks above the bound will be refused (`FIXPOINT_BLOCK`), and functions past Lean's per-function limits fail the build without a reason code.
- *Divergence:* no test confirms it.
- *The command line* is on the path but unreviewed.
- *A user's package:* only the validator runs on a user's method (no golden, fixpoint check or differential), unless the user runs the checks by hand.

**Deferred** (C2's "Deferred" table):
1. the lifter's verification, after v1;
2. M12's deferred rows 19 and 20 (to M13-plan) and others;
3. the validation check's capacity (being restored in C2);
4. a framed-reply type for stored results (M10-plan);
5. a `_pack-` name collision (at its first occurrence);
6. M7-T7's two findings (the next corpus milestone);
7. M6-G6's sharper form, which needs checker offsets in the IR (M10-plan);
8. Kotlin coroutines' state-machine form (M13-plan);
9. the open triage entries;
10. the five `not applicable` patch entries (M10-plan);
11. models and validation of blocks above the bound (after v0.1, the person's call);
12. one function's length past Lean's limits (after v0.1, the person's call);
13. a mutation catalog entry for `FIXPOINT_BLOCK` (M10-plan).

**Other:**
- `achates lean --split-files` is not built.
- The `JdkExternal_Template.lean` contents are outside the promise.

---

## 13. Glossary

| Term | Meaning |
|---|---|
| **A** | a method's manifest assumptions: its `assumes` words plus the standing conditions |
| **Accepted / `REJECTED`** | the checker's verdict on a method. A rejected method promises nothing. |
| **Activation** | the outermost active call of a method, including everything it calls |
| **Aeneas, Charon, LLBC** | the Rust-to-Lean tool Achates imitates; its front end; Charon's JSON intermediate form |
| **Anchises** | a possible tool, in the Achates pattern, taking Charon's LLBC to Lean; M9's planning chooses between it and Aeneas |
| **Analysed classes** | the class files on the run's class path, other than platform classes |
| **Architect, builder, builder-trusted, reviewer, test writer, triage, prover, second opinion, operator** | the roles (section 8.1) |
| **`assumes` words** | `nonnull`, `unshared`, `disjoint`, `in_range`, `clinit_ok`, `extracted_constants`, `closed_world`, `no_stack_overflow`, `no_oom` |
| **Census** | C2-T1w's count of every `mutual` block in every measured input (19,845 occurrences) |
| **Checks 1 to 7** | the seven kinds of test (section 7.1) |
| **Closed world** | the assumption that no class outside the analysed classes overrides, extends or joins what the method relies on |
| **Covered set** | the construct kinds for which the emitter writes a tv theorem (`tv-covered.txt`) |
| **`call.overlap`, `call.component`** | tv construct kinds: an uncovered call with overlapping owned arguments; the named fallback for oversized cycles |
| **D0 to D14** | PLAN §4's key decisions |
| **Deep, gate, t0 (T2, T1, T0)** | the verification tiers |
| **`div`** | the `JResult` outcome "never ends"; the bottom of the flat order |
| **Evidence kinds** | `diff+monitor`, `monitor`, `static-write`, `static-read`, `shared-vs-copied`, `none` |
| **Externals** | callees whose code Achates does not read, modeled in `AchatesExec` (JDK or Kotlin standard library) |
| **F1 to F4** | failure classes of a Java-patch mutant (section 7.4) |
| **Fixture, part, judged method** | a header-annotated source file; a per-method section of it; a method whose verdict is checked |
| **`FIXPOINT_BLOCK`** | the reason code (from C2-T1w) for a method in a `mutual` block above the bound |
| **Footprint fp(p)** | the owned objects reachable from parameter p |
| **Fuel** | D2's fallback: a step counter in each loop; outside the claim |
| **Golden** | a committed expected IR, Lean, manifest or evidence output |
| **Harness error** | a failure of the test machinery, never counted as a catch, kept in the kill-rate denominator. C1's "(c1)" and "(c2)" rows were kinds of harness-error rows that held `verified/`'s per-component record. |
| **Hazard flags** | manifest and scan markers for translation-error-prone operations (shifts, division, narrowing, byte-array loads, unsigned comparisons) |
| **IR** | the Achates intermediate representation, `achates-ir/0.1` |
| **J, N, Q, P** | the four measures of a `mutual` block (section 4.6) |
| **`JResult`, `JExn`, `JInt`, `JArray`** | the Lean outcome, exception, scalar and array types |
| **Kill rate** | caught / (selected − equivalent) |
| **KN, KU, KD, KS, KI** | M6's design forms: nullable, unsigned, data classes and defaults, sealed hierarchies, the intrinsics catalog |
| **L1/L2** | genuine Lean refusal / any other Lake failure |
| **L1 to L53** | the lifter's rules in `docs/ir-spec.md` §6 (a different use of "L1") |
| **Lanes T, L, S1, S2** | core sets on the host (section 8.3) |
| **Leaf class** | a non-final, non-abstract class with superclass `Object` that no analysed class extends |
| **Load factor, quiet CPU, share, Q, S** | the CPU-judging terms (section 7.5). Q is the container's cores; S is the share in CPU seconds. |
| **Manifest** | `achates check`'s output per method |
| **Measured tree** | C2's rule that all product changes merge before the measuring runs |
| **Milestone token** | the `**Milestone:**` value in `STATUS.md` that the tools read (currently `M12`) |
| **Monitor** | the heap-shape monitor (check 3) |
| **`mutual` block** | the emitter's `mutual … end` of the functions in one cycle; their joint fixed point is `<root>.mutual` |
| **Near-miss** | a program that breaks exactly one ownership rule, or a rejected method blocked by one issue (in the scan) |
| **NEW / OLD** | the current host (`wy-home-dual`) and the previous one (`wy-home-linux`) |
| **Option G** | M12's reduction of the trusted base by translation validation |
| **"Over budget only", "counts"** | a gate whose only failure is the budget; it is recorded and not rerun |
| **Profiles** | `smoke`, `quick`, `deep` input sets |
| **Promise package, `APPROVED.lock`, `DRAFT`** | the human-approved guarantee documents, their hash lock, the marking of an unapproved draft |
| **Reason code** | the machine code of a rejection (section 4.4) |
| **Review set** | a reviewer's directory `tests/fixtures/review/<task>/` with fixtures and a `run.sh` the gate runs |
| **`REVIEW_RE`** | the regex of paths whose changes need an approved review |
| **Rounds** | review iterations; three without agreement reject |
| **S, S\*** | the methods the checker can accept on their own rules; the largest callable subset, in which every lifted callee has a callable model |
| **Sealed def** | an operation hidden from the kernel behind an `opaque` holder, run through `@[csimp]` |
| **`Sem`, `Sem.tv`, `sem-diff`** | the IR semantics; the per-method statement; the comparison of the semantics with the JVM |
| **Standing conditions** | three conditions in every A: the JVM and classes, unread code, no other VM error |
| **Step 0** | a design review before any build |
| **Structural bug** | a bug in the lifter, structurer, checker or emitter, as opposed to a Lean definition |
| **Trusted / untrusted** | whether a mistake in a component can make the claim false; trusted code gets the trusted builder and an adversarial review |
| **tv, validation check, `TvCheck`** | translation validation; the trusted Lean program that accepts a method's `<fn>.tv` theorem |
| **`verified/`** | committed deep-run pass records per trusted component tree |
| **Waiting line** | a `STATUS.md` line that holds fixture parts until named tasks are done |
| **Words, readings** | the `assumes` vocabulary; each word's Lean hypothesis on the semantics' entry |

---

## 14. Where things are

| Path | Holds |
|---|---|
| `PLAN.md`, `PLAN.rev1.md` | the plan (revision 2) and revision 1 |
| `CLAUDE.md`, `AGENTS.md` | the short rules, loaded automatically by Claude Code and Codex |
| `RUNBOOK.md` | the day-by-day operator procedure (tools, daily loop, Day 0 setup, per-milestone schedule, what to do when something goes wrong, sandbox limits) |
| `STATUS.md` | where things stand: head, task list, done, findings, failures, "Needs a human" |
| `versions.toml`, `Makefile`, `build.gradle.kts`, `settings.gradle.kts`, `gradle/`, `build-logic/` | pinned versions, targets, the Gradle build |
| `ops/` | operator tools: `agent`, `finish`, `merge`, `gate`, `sh`, `status`, `logs`, `wait`, `stop`, `build-image`, `lib.sh`, `image/Dockerfile` |
| `agents/` | role prompts, `models.toml`, `paths.toml`, `README.md`; `.claude/agents/` holds subagent definitions |
| `bin/achates` | the CLI launcher |
| `plan/` | `C2.md`, `C2-tasks.md` (current), `C1.md` and `M5-tasks.md` (kept: a review set reads them), `M9.md`, `coverage.toml`; `plan/archive/` holds closed milestones' plans, status archives and old decisions |
| `docs/decisions.md` | the decision log |
| `docs/ir-spec.md` | the IR specification |
| `docs/ownership.md` | the checker's rules |
| `docs/naming.md` | Lean names and generated code |
| `docs/fixture-format.md` | the fixture format |
| `docs/testing.md` | how each check runs |
| `docs/mutation.md` | the mutation harness |
| `docs/value-format.md` | runner input and output format |
| `docs/conformance-format.md` | conformance case format |
| `docs/scan.md` | `achates scan` |
| `docs/generator.md` | `achates gen` |
| `docs/proof-regression.md` | the proof suite |
| `docs/m7_corpus.md` | the corpus report |
| `docs/licenses.md` | license tooling |
| `docs/promise/` | the promise package and `APPROVED.lock` |
| `docs/runs/` | tier outputs and timings per milestone |
| `docs/reviews/` | review verdicts, one file per reviewed task (316 files) |
| `docs/notes/` | what was learned (about 1,100 files) |
| `frontend/` | Java modules: trusted `ir`, `lift`, `structure`, `own`, `emit`, `kotlin`; untrusted `cli`, `jvmrun`, `evidence`, `diff`, `conformance`, `verify`, `value`, `scan`, `fixture`, `coverage`, `affected`, `adapter`, `license`, `jdkclosure`, `deepverdict` |
| `generator/` | the random program generator and reducer |
| `mutation/` | `catalog.toml` (302 entries), `patches/`, `equivalent/`, `RunCatalog.java` and harness tooling |
| `lean/AchatesExec.lean`, `lean/AchatesExec/` | trusted runtime: `Java/` (`Prim`, `Conv`, `Bool`, `Cmp`, `Array`, `Field`, `Exn`, `Result`, `Sealed`), `Jdk/` (`System`, `Math`, `Integer`, `Long`, `Arrays`, `Kotlin`), `Bridge/`, `Sem/` (IR semantics) |
| `lean/AchatesProof.lean`, `lean/AchatesProof/` | lemmas, sealed equations, `jstep`, fixpoint and sealing checks, templates, `Tv/` (automation), `TvCheck/` (validation check), `SemTest/`, `BuildConfig/` (pins of the proof suite's build configuration) |
| `lean/ProofRegression/` | template theorems and `Models/` with their `Tv` theorems |
| `lean/Conformance/`, `lean/Spikes/` | the Lean conformance runner; the D1 to D3 spikes |
| `lean/lakefile.toml`, `lake-manifest.json`, `lean-toolchain` | the Lake package `Achates` (`lean/lakefile.lean` must not exist) |
| `conformance/cases/` | per-operation conformance cases (138) |
| `tests/fixtures/java`, `kotlin`, `public` | the test writer's fixtures |
| `tests/fixtures/review/` | reviewer sets (202) |
| `tests/fixtures/regression/` | triage's pins |
| `tests/fixtures/expected/` | goldens (`ir`, `lean`, `manifest`, `evidence`) |
| `tests/fixtures/CATALOG.md`, `proof-targets.md` | the planned entries; proof targets |
| `realworld/` | `libs.toml`: the seven pinned libraries |
| `verified/` | `trusted.toml`, deep-run records per trusted tree |
| `scripts/` | `gate.sh`, `gate-probe.sh`, `gate-budget.sh`, `gate-costs.tsv`, `gate-supervise.sh`, `check-promise.sh`, `approve-promise.sh`, `check-role-paths.sh`, `check-proof-statements.sh`, `audit-axioms.sh`, `exec-keywords.sh`, `tv-build.sh`, `tv-check.sh`, `lake.sh`, `proofs.sh`, `gen-step.sh`, `determinism.sh`, `build-generated.sh`, `hooks/` (`pre-commit`, `commit-msg`) |
| `containers/` | AppArmor and seccomp profiles prepared for the person's trial (M5-T7a) |
| `demo/java-to-lean/` | an end-to-end demo as of M3: six Java methods, JVM-against-model runs, easy theorems and three counterexamples |
| `build/`, `.achates-cache/` | untracked build output and memoized results |
| `wt/` | other sessions' worktrees (not part of `main`) |
| `bridges/aeneas/` | planned for M9; not present yet |
