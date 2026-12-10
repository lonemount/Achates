# PLAN.md — Achates: JVM bytecode → Lean models, in the style of Aeneas

**Revision 2 · 2026-09-28.** Supersedes revision 1 (2026-09-10, kept as `PLAN.rev1.md`). Aligned with the Achates build plan and its Test plan tab, and with the co-design doc. For execution, this file and `plan/*.md` win over those docs; when a decision changes, update both.

**Working name:** Achates, after Aeneas's companion in the *Aeneid*. Rename freely.

**What it is:** a generic, deterministic tool. It turns a supported subset of JVM bytecode into Lean models that are both executable and proof-friendly. Each model comes with a manifest stating exactly when it is faithful to the JVM.

**Scope:** Lean backend only. Java bytecode from `javac` and ECJ, Kotlin bytecode from `kotlinc`. Kotlin is designed in from M0 (the IR carries its facts) and completed in M6.

**Independence:** nothing here depends on a benchmark or a downstream project. A Java→Rust translation-verification pipeline is one consumer; it integrates Achates and evaluates it on its own code. Aeneas interop is a bridge (M9, after v1: the person, 2026-10-31) in a package of its own; the core does not depend on it.

**How to use this plan**

| File | Holds | Read when |
|---|---|---|
| `PLAN.md` (this file) | Rules, environment, scope, decisions, contracts, semantics, testing policy, roles and models, soundness | Once per session, the sections your task needs |
| `plan/M0.md` … `plan/C2.md` (a closed milestone's under `plan/archive/`) | Tasks, acceptance commands and done-when thresholds, one file per milestone | At the start of every task |
| `STATUS.md` | Current milestone, claimed and finished tasks, blockers | First thing in every session, last thing before leaving |
| `agents/*.md`, `agents/models.toml`, `agents/paths.toml` | Role prompts, model tiers, allowed paths per role | When starting a session in a role |
| `CLAUDE.md` / `AGENTS.md` | The short version of the ground rules, loaded automatically by Claude Code / Codex | Automatically |

**Development principle:** build a thin end-to-end pipeline first, then widen it one feature at a time. Verify cheaply and continuously; verify deeply only rarely, and only what changed (§10).

---

## 0. What Achates is

Aeneas turns safe Rust into pure Lean functions. It can do this because Rust's borrow checker guarantees there is no aliased mutable state, so a mutable borrow can be modeled as a value that is passed in and returned updated. The JVM gives no such guarantee.

Achates adds the missing piece: an **ownership checker**.
- It accepts only methods whose heap use is tree-shaped under explicitly stated assumptions.
- For each accepted method, it emits pure Lean functions in the Aeneas style.
- It also emits a machine-readable **assumption manifest** stating when the model is faithful to the JVM.

```
 .class files (javac, ECJ or kotlinc, compiled with -g)
        │  achates extract      (ASM → lifted, typed, explicit-check IR; CFG structuring; Kotlin metadata → IR flags)
        ▼
 Achates IR (JSON, versioned)
        │  achates check        (ownership / nullness / effects; summaries; reject with reason codes)
        │  achates scan         (check over a whole classpath → readiness report for code owners)
        ▼
 IR + assumption manifest
        │  achates lean         (functionalization; loops → recursive functions; constants)
        ▼
 Lean package: Types · Consts · Funs · JdkExternal_Template · Bridge · Main
        │  built against AchatesExec (Java semantics on Lean-core BitVec; definitions only)
        ▼
 executable models (differentially tested against the JVM) + proofs (AchatesProof)
        │  AchatesAeneas bridge (its own package) relates models to Aeneas-extracted Rust (M9)
```

### Mapping to Aeneas/Charon

| Aeneas / Charon | Achates |
|---|---|
| Charon: rustc driver → LLBC (JSON) | `achates extract`: ASM → Achates IR (JSON) |
| Control-flow reconstruction in Charon (ULLBC → LLBC) | Structuring pass inside `extract` |
| Borrow checking guaranteed by rustc | `achates check`: ownership/nullness/effects checker, **built here** |
| Mutable borrows → updated values / backward functions | Written parameters (incl. `this`) returned as updated values |
| `Result`: `ok` / `fail` / `div` | `JResult`: `ok` / `throw` / `div` |
| Loops → recursive functions | Loops → recursive functions returning a tagged exit (multi-level break/return supported) |
| `-split-files`, `FunsExternal_Template.lean` | `--split-files`, `JdkExternal_Template.lean` |
| Rust std models in Aeneas's Lean library | JDK models in `AchatesExec` |
| Constants evaluated by rustc | `<clinit>` values read from a real JVM via reflection (guarded) |

---

## 1. Ground rules for every agent

1. **Soundness over coverage.** If the checker or emitter is unsure, it **rejects** with a reason code. Never guess, and never emit a model that is only "usually" right.
2. **No LLM calls anywhere in the tool.** Achates is a deterministic compiler: the same input always produces byte-identical output. (`achates extract` run twice on the same class files must produce identical bytes; the gate checks this.)
3. **Two implementation languages.** Java 21 (Gradle; records, sealed interfaces, exhaustive `switch`) for the frontend, checker, emitter, runners, generator, mutation harness and CLI. Lean 4 for the runtime, JDK models, bridge, lemmas and tactics. Shell and Make for glue only. No Python in the tool.
4. **The Lean runtime is trusted.** `lean/AchatesExec/**` contains no `sorry`, `axiom`, `@[implemented_by]` or `unsafe`. Performance substitutions use `@[csimp]`, which requires a proof.
5. **Every rule gets a cheap test, and every verdict carries evidence** (§9.4). Every JVM instruction and JDK model has conformance cases. Every checker rule has an accept fixture and a reject fixture with declared evidence.
6. **Verification tiers (§10).** Run T0 while developing. Run the T1 gate at the end of each task that touches a trusted component, and at the end of every milestone; write its output and timings to `docs/runs/<milestone>.md`. Run T2 at checkpoints, its review line once before each, and as a focused run under §10.4 (§10.5). To gain confidence, add a targeted case instead of raising input counts.
7. **Inspect, don't assume.** Read the JVMS, the ASM docs, the Kotlin metadata docs and the Lean reference before relying on an API. Record what you learned in `docs/notes/<topic>.md`.
8. **One milestone at a time.** Record decisions in `docs/decisions.md` in the same commit that implements them.
9. **Roles and paths (§11).** Every session runs in one role. A role edits only the paths listed for it in `agents/paths.toml`; the gate checks this against the commit's `Role:` trailer.
10. **The promise package is human-approved (§11.7).** Never edit `docs/promise/**` in a way that changes its meaning, and never edit `docs/promise/APPROVED.lock`. A task that needs such a change stops and records the need in `STATUS.md`.
11. **Never relax a rule or loosen a comparison to make a test pass.** A relaxation goes through the rule in §11.6.
12. **When blocked,** take the fallback named in this plan, record the choice in `docs/decisions.md`, and continue. If no fallback is named, write the blocker into `STATUS.md` and take the next task.
13. **Commit format:** `M<n>: <component>: <change>`, with a trailer line `Role: <role>`.
14. **Velocity, without giving up soundness or quality** (the person, 2026-12-04). Among sound choices, take the one that finishes the milestone sooner. Speed comes from not repeating or overbuilding work, never from doing less of what finds faults: no rule relaxed, no required check or review skipped, no coverage given up.
    - (a) Run what a change affects. A tier runs whole once, to confirm a milestone at its end, not to debug a fix (§10.5).
    - (b) Measure real code before building a bound or a capacity, and choose the smartest fix: one that keeps soundness and quality and gets the milestone done soonest overall, counting the rework a quick fix would cause later. Sometimes that is a setting, a smaller unit or a sample, and sometimes a rebuild.
    - (c) Work the milestone's goal does not need is deferred to a named later task, not dropped.
    - (d) A task that stops twice on the same kind of question goes to the person as a choice (narrow, sample or defer), not to another round.
    - (e) Each milestone's record gives the days each step took, so a slowdown shows.

**Required reading before M0:** JVMS SE 21 chapters 2, 4.10 and 6; the ASM user guide (tree and analysis packages); the Lean reference on `partial_fixpoint`, `bv_decide` and Lake; the `kotlin-metadata-jvm` README. For design inspiration only: the Aeneas README, its Lean tutorial, and its `backends/lean` sources (scalars, `Result`, the stepping tactic).

---

## 2. Environment and pinned versions

Agents, gates and deep runs execute in the agent image (`ops/image/Dockerfile`, built by `ops/build-image` on the dev box `wy-home-linux`): Temurin JDK 21, Node 22, Claude Code 2.1.284 and Codex CLI 0.158.0, with Gradle, elan and Achates results in the shared `achates-cache` volume. `RUNBOOK.md` Day 0 sets it up; `make bootstrap` checks the versions below against `versions.toml` and that the git hooks are enabled.

| Component | Version policy | Recorded in |
|---|---|---|
| Java | 21 (Temurin or OpenJDK 21.0.x). The same JDK produces the ground truth. | `versions.toml` |
| Gradle | 8.10 via the wrapper; daemon, build cache and configuration cache on | `gradle/wrapper` |
| Lean 4 | The newest stable release at M0 that has `partial_fixpoint` (v4.17 or later) and `bv_decide`. Core only, no Mathlib. | `lean/lean-toolchain`, decision D0 |
| ASM | Newest 9.x | `versions.toml` |
| ECJ | Newest Eclipse compiler release, as a jar | `versions.toml` |
| Kotlin | Newest stable 2.x `kotlinc`, plus the matching `kotlin-metadata-jvm` | `versions.toml` |
| Test and CLI libraries | JUnit 5, picocli 4, Jackson 2, Objenesis 3 | Gradle version catalog |
| Aeneas (M9 only) | A pinned commit and its Lean toolchain; its Lean library depends on Mathlib, so use the Mathlib cache and expect a long first build | `bridges/aeneas/lakefile.toml` |

Network access is needed at bootstrap (Gradle dependencies, elan, the Mathlib cache for M9). At M0, record whether the agent sandbox has it; if not, pre-populate the Gradle and elan caches and commit the procedure to `docs/notes/env.md`.

Decision **D0** in `docs/decisions.md` records the exact versions chosen and the date.

---

## 3. Scope

### 3.1 v0.1 bytecode subset

| Group | Instructions / features |
|---|---|
| Constants | `iconst_*`, `lconst_*`, `bipush`, `sipush`, `ldc`/`ldc2_w` (int/long; String only as an exception-constructor argument), `aconst_null` |
| Locals | `iload`/`lload`/`aload`/`istore`/`lstore`/`astore` (+ `_n`, `wide`), `iinc` |
| Int/long arithmetic | `iadd isub imul idiv irem ineg`, `ladd lsub lmul ldiv lrem lneg` |
| Bitwise / shifts | `iand ior ixor ishl ishr iushr`, `land lor lxor lshl lshr lushr` |
| Conversions | `i2l l2i i2b i2c i2s` |
| Comparison / branch | `lcmp`, `if<cond>`, `if_icmp<cond>`, `ifnull`, `ifnonnull`, `goto`, `tableswitch`, `lookupswitch` |
| Arrays | `newarray`, `multianewarray` (all dimensions given, primitive leaf type), `arraylength`, `[ilbcsa]aload`, `[ilbcsa]astore`. `anewarray` is rejected (`NULL_ELEMENTS`, §7). |
| Objects | `new`, `getfield`, `putfield`, `getstatic` (constants only), `putstatic` (only in `<clinit>`); `instanceof`/`checkcast` only for sealed hierarchies (M6) |
| Calls | `invokestatic`, `invokespecial` (incl. `Object.<init>` and JDK exception constructors), `invokevirtual` resolved to one target (§7) |
| Exit | `ireturn lreturn areturn return`, `athrow` of a freshly constructed exception (no handlers) |
| Stack | `pop pop2 dup dup_x1 dup_x2 dup2 dup2_x1 dup2_x2 swap` (eliminated by lifting) |
| Types | `boolean byte short char int long`; primitive arrays, nested; final classes, and leaf classes (not final, not abstract, superclass `Object`, extended by no analysed class), under `closed_world` (M4, promise v2); application exception classes (M4); Kotlin nullable references as `Option`, unsigned types, data classes, sealed classes (M6) |

**Compilers:** pinned `javac`, ECJ and `kotlinc`. Every Java fixture is compiled with `javac` and ECJ; every Kotlin fixture with `kotlinc`. The generator emits both Java and Kotlin source from M2 (primitive subset) and the full subset from M6. Each program must extract under every compiler that can produce it, and every variant must agree with the JVM.

### 3.2 Out of scope for v0.1

Each of these is rejected with a reason code: `float`/`double`; `invokedynamic` (lambdas, string concatenation, the `equals`/`hashCode`/`toString` of records); `invokeinterface` unless it resolves to a single target; exception handlers; monitors; reflection; `java.util` collections; `String` beyond constants passed to exception constructors; threads; `jsr`/`ret`; object arrays and `new int[n][]` (`NULL_ELEMENTS`); Kotlin coroutines and lambdas; class files of major version 50, and the classes that extend or implement one (`VERIFIER_CHOICE`, §7).

### 3.3 Facts the design relies on

- **Constants:** `javac` and `kotlinc` inline `static final` primitive and String compile-time constants at their use sites (ConstantValue attribute). Only non-constant statics need `<clinit>` evaluation.
- **Debug names:** compile with `-g` so LocalVariableTable names are available and the generated Lean is readable.
- **Types:** the types of locals and stack slots at each instruction come from ASM's `Analyzer` with `SimpleVerifier`, cross-checked against the StackMapTable.
- **Booleans on the JVM** are ints in locals and on the stack; only descriptors (fields, parameters, returns, `boolean[]`) say "boolean". See D10.
- **Kotlin:** `kotlinc` emits `Intrinsics.checkNotNullParameter` for non-null reference parameters of public functions, and the `kotlin.Metadata` annotation carries nullability and unsigned-type facts that the descriptors lose.

---

## 4. Key decisions

D0–D3 are settled in M0 by short spikes; the evidence goes in `docs/decisions.md`.

- **D0 — Pinned versions** (§2), recorded with the date.
- **D1 — Scalars: Lean-core `BitVec`.** `JInt := BitVec 32`, `JLong := BitVec 64`, `JByte := BitVec 8`, `JShort := BitVec 16`, `JChar := BitVec 16`, `JBool := Bool` (boundary type only, see D10). Java operations are total functions with exact JVMS semantics, so `bv_decide` applies directly. The core has no Aeneas or Mathlib dependency.
- **D2 — Result monad and loops.** `inductive JResult (α) | ok (a : α) | throw (e : JExn) | div`. Loops are recursive definitions using `partial_fixpoint`, which needs the `Lean.Order` instances for `JResult` (`PartialOrder`, `CCPO`, `MonoBind`; names as of the pinned version) with `div` as bottom. The M0 spike must show this works with `#eval` and with an induction proof. **Every runtime operation is sealed** (`sealed def`, `docs/naming.md`): the kernel cannot unfold it, because checking a `partial_fixpoint` definition makes the kernel reduce the first step of each bind, and an operation it can open costs time and memory without bound (M2: an operation of a variable and a large or negative constant). Compiled code runs the definition through a `@[csimp]` theorem, and proofs rewrite with its equation (D3). `AchatesProof` checks that each operation is sealed (decision "D2 sealed"). **Fallback if it does not:** every loop function takes a `fuel : Nat` and returns `div` when it runs out, as older Aeneas backends did; record the choice. The emitter keeps this form as an option, and taking it adds a fuel bound to §13 (decision "D2 sealed", item 5). The post-state after a `throw` is unspecified in v0.1, which is sound because handlers are rejected.
- **D3 — Stepping tactic.** Achates has its own `jstep`/`jstep*`, modeled on Aeneas's `step`: spec lemmas are registered in an attribute database and the tactic steps through monadic binds. It lives in `AchatesProof`. A runtime operation is sealed (D2), so a proof never unfolds it: the spec lemma of each operation is proved once from its equation `Java.f_def` (in `AchatesProof`), and `bv_decide` runs after `simp only` with the equations of the operations in the goal.
- **D4 — Arrays.** `JArray α := { l : List α // l.length ≤ 2147483647 }`. Narrow element types are stored as-is; loads sign- or zero-extend per the JVMS. If M7 shows the models running too slowly, switch the representation to `Array α` behind the same API, with `@[csimp]` proofs.
- **D5 — Frontend.** ASM rather than SootUp: the frontend is part of what you trust, so prefer a small, auditable lifter over a large framework's transformations. No separate Java IR evaluator in v0.1.
- **D6 — Lean toolchain.** The core depends only on Lean core. The bridge is built at Aeneas's pinned toolchain; if the two differ, CI builds the core at both.
- **D7 — Proofs off the executable path.** `AchatesExec` holds definitions, and no lemma a proof would use: besides what Lean derives for its types and instances, its one kind of theorem is the `@[csimp]` theorem of each sealed operation (D2), which the compiler reads where a model is compiled and which is the holder's own equation. `AchatesProof` holds lemmas, the operations' equations and tactics. Generated `Funs`, `Bridge` and `Main` import only `AchatesExec` and contain no theorems and no expensive `decide`/`simp` obligations.
- **D8 — Memoized verification.** Every conformance and differential result is cached under a content hash of everything it depends on (§10.3).
- **D9 — Value format.** Achates defines its own JSON value format (`docs/value-format.md`) for runner inputs and outputs: primitives, arrays, objects, post-states and exception classes. Small and documented, so consumers can map their formats onto it.
- **D10 — Booleans.** Inside a method body a boolean is a `JInt` holding 0 or 1. At descriptor boundaries (parameters, returns, fields, `boolean[]` elements) it is `Bool`. The lifter inserts `Java.ofBool` and `Java.toBool` at those boundaries; `Java.toBool` keeps the low bit (`& 1`), which is what `bastore` does per the JVMS. The JVMS narrows a `boolean` on `putfield`/`putstatic` (`& 1`) and names no narrowing for `byte`, `short` or `char` fields; the pinned HotSpot keeps the low-order bits, which the promise assumes (`docs/promise/assumptions.md`, standing condition 1). A conformance case in M4 confirms all four and is recorded.
- **D11 — Exceptions.** `JExn` holds the class name and its superclass chain. The JDK exception classes Achates needs are predefined (NPE, ArrayIndexOutOfBounds, IndexOutOfBounds, Arithmetic, NegativeArraySize, ArrayStore, IllegalArgument, IllegalState, UnsupportedOperation, RuntimeException, Exception, Throwable). Their `<init>()` and `<init>(String)` constructors are modeled and drop the message. `Object.<init>` is a no-op. Application exception classes are accepted when their constructors only call a superclass constructor and set no fields (M4), and `java.lang.Error` is not in their superclass chain; no model throws an `Error` (`docs/promise/assumptions.md` section 5). The same-behavior rules compare exception classes only, never messages.
- **D12 — Kotlin facts live in the IR from M0.** Parameters, fields and returns carry `nullable` and `unsigned` flags (false for Java). M6 fills them from Kotlin metadata without changing the IR schema.
- **D13 — Timeouts.** Every runner applies a per-call timeout (2 s by default). A timeout on either side is a mismatch to investigate, never a pass. A JVM timeout paired with a model `div` is recorded as "both diverge", also to investigate.
- **D14 — Co-design hooks.** `achates scan` is `check` over a whole classpath plus a report for code owners: per-method verdict, reason codes with source lines, a reason-code histogram, near-misses (methods blocked by one issue), and hazard flags listing the translation-error-prone operations a method uses (shifts, `idiv`/`irem`, narrowing conversions, byte-array loads, unsigned comparisons). New checker patterns are proposed from reason-code counts and go through the relaxation rule (§11.6).

---

## 5. Repository layout

```
achates/
  PLAN.md  PLAN.rev1.md  RUNBOOK.md  STATUS.md  CLAUDE.md  AGENTS.md  versions.toml  Makefile  .gitattributes
  ops/                          # operator tools: agent, finish, merge, gate, sh, status, logs, wait, stop, build-image; image/
  bin/achates                   # CLI launcher (M1), on PATH inside the agent image
  plan/                         # M0.md … M9.md, C1.md, C2.md; Mn-tasks.md written by the architect
  agents/                       # role prompts, models.toml, paths.toml, README.md
  .claude/agents/               # Claude Code subagent definitions (model per role)
  .claude/commands/runbook.md   # /runbook: drive RUNBOOK.md from a Claude Code session (agents/operator.md)
  docs/
    decisions.md ir-spec.md ownership.md naming.md value-format.md testing.md fixture-format.md
    promise/                    # soundness.md assumptions.md same-behavior.md proof-templates.md licenses.md APPROVED.lock
    runs/                       # T1/T2 outputs with timings, one file per milestone
    reviews/                    # reviewer verdicts, one file per reviewed task
    notes/                      # what was learned from inspecting APIs and specs
  scripts/                      # gate.sh check-promise.sh check-role-paths.sh approve-promise.sh check-proof-statements.sh print_axioms.lean hooks/
  frontend/                     # Gradle multi-module, Java 21
    ir/         # IR records, JSON (Jackson), schema + version, validator  [trusted]
    lift/       # ASM → unstructured typed IR (explicit checks inserted)          [trusted]
    structure/  # CFG → structured IR (loops with tagged exits, switch, if)       [trusted]
    own/        # ownership / nullness / effect analysis, summaries, manifest     [trusted]
    emit/       # Lean emitter (Types/Consts/Funs/Bridge/Main/templates)          [trusted]
    kotlin/     # Kotlin metadata reader → IR flags (M6)                          [trusted]
    jvmrun/     # warm NDJSON JVM server (Objenesis + reflection) + heap-shape monitor + evidence runner
    verify/     # profiles, memo cache, golden-driven test selection, budgets
    scan/       # readiness report
    cli/        # `achates` CLI (picocli)
  generator/                    # random program generator (Java and Kotlin output) + reducer
  mutation/                     # catalog.toml of planted bugs + injection harness
  lean/                         # Lake package "Achates" (Lean core only)
    lean-toolchain  lakefile.toml
    Spikes/{D1,D2,D3}.lean
    AchatesExec/Java/{Prim,Conv,Array,Obj,Exn,Result,Bool}.lean               [trusted]
    AchatesExec/Jdk/{Object,System,Math,Integer,Long,Arrays,Exceptions,Kotlin}.lean   [trusted]
    AchatesExec/Bridge/Json.lean
    AchatesProof/{Spec,BV,Step}.lean
    Conformance/Main.lean
    ProofRegression/*.lean      # proof-friendliness suite (M8)
  bridges/aeneas/               # separate Lake package at Aeneas's pinned toolchain (M9)
  conformance/cases/            # per-operation cases: edge lists, exhaustive ranges, corner cases   [test writer]
  tests/fixtures/
    java/  kotlin/              # handwritten fixtures by source (spec/, ownership/, tricky/, pitfall/)   [test writer]
    public/                     # mined programs with their LICENSE files                          [test writer]
    review/                     # failing fixtures filed by the reviewer                           [reviewer]
    regression/                 # shrunk failures pinned by triage                                 [triage]
    expected/                   # golden IR, golden Lean, expected verdicts, evidence results
    CATALOG.md
  corpora/                      # pinned regression inputs + expected outputs
  realworld/                    # libs.toml: pinned open-source libraries (M7)
  verified/                     # committed deep-run (T2) pass records keyed by content hash
  .achates-cache/               # gitignored: memoized results, cached JVM ground truth
```

Paths marked `[trusted]` are edited only by the trusted builder and reviewed before merge (§11).

---

## 6. Contracts

### 6.1 IR (`docs/ir-spec.md`, schema `achates-ir/0.1`)

`docs/ir-spec.md`, written in M1, is the authority. The example below is illustrative.

**Types:** JVM descriptors (`Z B S C I J`, `[<t>`, `L<class>;`), plus `V` for results. Parameters, fields and returns carry `nullable` and `unsigned` flags (D12).

**Places:** `local(name)`, `field(place, name)`, `static(class, name)`, `elem(place, indexExpr)`.

**Expressions:** `const`, `load(place)`, `unop(op, width)`, `binop(op, width)`, `conv(op)`, `cmp(op)`, `alen(place)`, `new(class)`, `newarray(elemType, len)`, `multianewarray(type, lens)`, `call(target, args)`.

**Statements:** `assign(local, expr)`, `store(place, expr)`, `call`, `if`, `switch`, `loop(id, body)`, `break(loopId)`, `continue(loopId)`, `return(expr?)`, `throw(exnExpr)`.

**Explicit checks** are separate statements, so the emitter and proofs see them:

| Check | Throws |
|---|---|
| `check.nonnull(place)` | NullPointerException |
| `check.index(arrPlace, idx)` | ArrayIndexOutOfBoundsException |
| `check.divisor(expr)` | ArithmeticException |
| `check.newsize(expr)` | NegativeArraySizeException |

**Metadata:** source lines, debug names, the method id `pkg.Class#name(desc)`, the compiler that produced the class file.

```json
{"schema": "achates-ir/0.1", "id": "ex.Limbs#norm()J", "compiler": "javac",
 "params": [{"name": "this", "type": "Lex/Limbs;", "nullable": false, "unsigned": false}],
 "locals": [{"name": "carry", "type": "J"}, {"name": "i", "type": "I"}, {"name": "d", "type": "J"}],
 "body": {"seq": [
   {"assign": ["carry", {"const": {"J": "0"}}]},
   {"assign": ["i", {"const": {"I": "0"}}]},
   {"loop": {"id": 0, "body": {"seq": [
     {"if": {"cond": {"cmp": ["icmpge", {"load": {"local": "i"}}, {"const": {"I": "4"}}]}, "then": {"break": 0}}},
     {"check.index": [{"field": [{"local": "this"}, "w"]}, {"load": {"local": "i"}}]},
     {"assign": ["d", {"binop": ["add", "J",
        {"load": {"elem": [{"field": [{"local": "this"}, "w"]}, {"load": {"local": "i"}}]}},
        {"load": {"local": "carry"}}]}]}
   ]}}}
 ]}}
```

### 6.2 Assumption manifest (output of `achates check`)

```json
{"id": "ex.Limbs#add(Lex/Limbs;)V", "lean": "ex.Limbs.add", "status": "ACCEPTED",
 "reads": ["y"], "writes": ["this"], "returns": {"kind": "void", "updated": ["this"]},
 "assumes": ["nonnull(this)", "nonnull(y)", "unshared(this)", "unshared(y)", "disjoint(this, y)", "clinit_ok", "closed_world", "no_stack_overflow", "no_oom"],
 "externals": [], "callees": ["ex.Limbs#norm()J"],
 "hazards": ["shift", "narrowing"]}
```

- A rejected method carries `"status": "REJECTED", "reasons": [{"code": ..., "at": ..., "line": ..., "detail": ...}]`.
- `assumes` uses only the vocabulary in `docs/promise/assumptions.md`. Adding a word to that vocabulary changes the promise package (§11.7).

### 6.3 Lean output conventions (`docs/naming.md`)

**Modules** are split per package or class: `Types.lean` (one `structure` per accepted class), `Consts.lean`, `Funs.lean`, `JdkExternal_Template.lean` (never overwritten if a user copy exists), `Bridge.lean`, `Main.lean`.

**Names:** methods are `Class.method`; overloads get a descriptor-derived suffix; loops are `Class.method.loop<id>`.

**Signatures:**
- Parameters follow JVM order, with `this` first.
- A method returns `JResult (ret × this' × p₁' × …)`: the return value first, then updated values for **written** parameters only.
- A loop function returns `JResult (this' × p₁' × … × live locals × exit tag)`: written parameters first, then the locals live after the loop, then an exit tag when the loop has more than one exit.

**Style:** monadic `do`; `←` only for fallible steps and `let` for total ones; constants folded by the compiler appear as literals.

Illustrative target (the loop returns `(this', carry)`, the method returns `(ret, this')`):

```lean
def Limbs.norm.loop0 (this : Limbs) (carry : JLong) (i : JInt) : JResult (Limbs × JLong) := do
  if Java.icmplt i 4#32 then
    let wi ← Java.laload this.w i                     -- AIOOBE on a bad index
    let d  := Java.ladd wi carry                      -- 64-bit wrapping add (BitVec)
    let w' ← Java.lastore this.w i (Java.land d Limbs.MASK)
    Limbs.norm.loop0 { this with w := w' } (Java.lshr d Limbs.SHIFT) (Java.iadd i 1#32)
  else
    .ok (this, carry)
partial_fixpoint

def Limbs.norm (this : Limbs) : JResult (JLong × Limbs) := do
  let (this, carry) ← Limbs.norm.loop0 this 0#64 0#32
  ...
```

### 6.4 Fixture format (`docs/fixture-format.md`)

Every fixture is a Java or Kotlin file with a header comment the harness parses:

```java
// achates-fixture
// source: ownership-rule        (jvm-spec | ownership-rule | tricky-source | pitfall | public:<set> | promoted:<origin>)
// feature: ALIAS_STORE
// verdict: REJECT               (ACCEPT | REJECT)
// reason: ALIAS_STORE           (rejects only)
// evidence: monitor             (diff+monitor | monitor | shared-vs-copied | static-write | static-read | none)
// witness: Driver#run           (methods that exercise the sharing, for monitor / shared-vs-copied / static-write)
// compilers: javac, ecj         (which compilers must produce it)
```

`achates evidence` runs each fixture's declared evidence (§9.4) and writes the result to `tests/fixtures/expected/`. A fixture whose evidence fails does not enter the suite.

### 6.5 CLI

```
achates extract      --classpath <dirs|jars> --entry '<Class#method(desc)>'... [--closure] [--unstructured] --out ir.json
achates validate-ir  ir.json
achates check        ir.json --out manifest.json
achates scan         --classpath <...> [--entry ...|--all] --report report.md --json report.json      # readiness report
achates lean         ir.json --manifest manifest.json --out <leanDir> [--split-files]
achates jvm-run      --classpath <...> --method <id> --inputs in.ndjson [--heap-check] [--timeout ms]   # ground truth
achates run          --lean-exe <exe> --method <id> --inputs in.ndjson [--timeout ms]                  # extracted model
achates diff         --method <id|all|--affected> --profile smoke|quick|deep
achates conformance  --ops all|<op>|--affected [--jdk] --profile smoke|quick|deep
achates evidence     <fixture>|--all                                                                    # verdict evidence
achates affected     --since <git-rev>
achates gen          --seed <n> --count <k> [--features <set>] [--lang java|kotlin|both] [--near-miss] --out <dir>
achates reduce       <failing-program> --out <dir>                                                      # shrink a failure
achates mutate       --targets runtime|emitter|checker|structure|lift|all --tier quick|deep --report <md>
achates eval-corpus  --libs realworld/libs.toml --profile quick|deep --report <md>
```

Every result of `diff`, `conformance`, `evidence`, `gen` runs and `eval-corpus` is memoized (D8).

---

## 7. Ownership discipline

This section is a summary. The full spec, `docs/ownership.md`, is written in M3–M4 and names the accept and reject fixture for every rule.

**Type classes:**
- **Immutable value classes:** final or leaf, with all fields final and of primitive or immutable types, recursively. Instances are Lean values, and sharing them is harmless. Java records qualify, but calling their `equals`/`hashCode`/`toString` is rejected (`INVOKEDYNAMIC`).
- **Owned mutable types:** primitive arrays, nested primitive arrays, and final or leaf classes with mutable fields. The heap they form must be a forest: every object has at most one owner, which is a local root, a parameter, or exactly one field or array slot of another owned object.
- **Everything else** is rejected with `UNSUPPORTED_TYPE:<desc>`.

**Access paths:** each reference-typed local is bound to a static path rooted at a parameter or at a fresh allocation site. Symbolic indices are captured when the reference is loaded. Locals behave like Rust reborrows. If two different paths merge at a join point, the method is rejected with `AMBIGUOUS_PATH`.

**Rules** (each has an accept fixture and a reject fixture with evidence):
- **Parameters, including `this`, are borrowed.** A method may read and mutate them in place, but no reference to them or their interior may escape: storing one into a field, array slot or static is `ALIAS_STORE`; returning one is `ALIAS_RETURN`.
- **Fresh allocations may be moved** into a field or array slot, after which the local rebinds to the new path. A fresh allocation may also be returned.
- **Call sites use callee summaries** (reads and writes per parameter path). Arguments whose paths may overlap are allowed only if the callee writes none of them; otherwise `ALIAS_ARGS` (for example `x.mul(x)` when `mul` writes `this`).
- **Null elements.** `anewarray` and `multianewarray` with unspecified inner dimensions create null elements that the nullness discipline cannot track; both are rejected with `NULL_ELEMENTS` in v0.1.
- **Other rejects:**

  | Construct | Code |
  |---|---|
  | `if_acmpeq`/`if_acmpne`, identity `hashCode`, `System.identityHashCode` (comparison with `null` is fine) | `IDENTITY` |
  | monitors, `synchronized` | `MONITOR` |
  | `putstatic` outside `<clinit>` | `MUTABLE_STATIC` |
  | a write through a path rooted in a static | `STATIC_ARRAY_WRITE` |

- **Nullness:** reference parameters are *assumed* non-null and the manifest records `nonnull(p)`. Fields must be definitely non-null: assigned a non-null value on every constructor path before any read, and never assigned null or a possibly-null value elsewhere; otherwise `NULLABLE_FIELD`. Kotlin's `Intrinsics.checkNotNullParameter`, `checkNotNull` and `checkNotNullExpressionValue` are no-ops under the `nonnull` assumption (from M3). Kotlin `T?` becomes `Option` in M6.
- **Dispatch:** `invokestatic` and `invokespecial` are exact. `invokevirtual` is exact if the method is private or final, if its class is final, or if class-hierarchy analysis over the closed world finds a single target (the manifest then records `closed_world`). Otherwise `UNRESOLVED_DISPATCH`.
- **Summaries** are computed bottom-up over the call graph's strongly connected components, each iterated to a fixpoint.
- **Constants:** a static final array or object never written anywhere in the closed world becomes a Lean constant, read via reflection after class initialization. Allowed only if `<clinit>` writes nothing except its own class's static finals and calls only modeled methods; otherwise `CLINIT_SIDE_EFFECT`.

**Other reason codes:** `UNSUPPORTED_INSN:<op>`, `FLOAT`, `INVOKEDYNAMIC`, `EXCEPTION_HANDLER`, `IRREDUCIBLE_CFG`, `UNKNOWN_EXTERNAL:<method>` (also emits a template entry), `VERIFIER_CHOICE`.

**A class whose verification the JVMS leaves to the JVM** (`VERIFIER_CHOICE`; the person's decision of 2026-10-10, plan change 4). For a class file of major version 50 the JVMS lets a JVM verify again by type inference when type checking fails (JVMS §4.10.1, at 50.0), and the pinned JVM does so at every minor version of 50, also where the JVMS does not allow it (50.1 and above). So whether such a class links is the JVM's choice, not a function of its bytes and the JVMS. The lifter verifies no class of major version 50, at any minor version. The classes that linking a class verifies are the class itself and its superclasses and superinterfaces, direct or not, that linking takes from the class path. The lifter refuses with `VERIFIER_CHOICE`, which has no detail and is a deliberately cautious rule (§9.4):
- a method, when linking its class would verify a class of major version 50 (the reason has no instruction);
- a `new`, where the lifter would link its class, and a `getfield` or `putfield`, where it would link its owner, at the instruction, when that link would verify a class of major version 50;
- a read of an extracted constant, at the `getstatic`, when the constant's class has major version 50.

A class that the verifier only loads, to check that one class is assignable to another, is not verified, and its version does not matter.

Every reason code is triggered by at least one reject fixture, and `docs/ownership.md` lists which.

---

## 8. Java semantics in Lean

Definitions live in `AchatesExec` and are written over `BitVec`; each operation is a `sealed def` (D2). Lemmas live in `AchatesProof`. The definitions must match the JVMS exactly; their trust comes from conformance testing (§9).

**Int/long arithmetic:** `add`, `sub`, `mul`, `neg` wrap. `idiv`/`ldiv`: a divisor of 0 throws ArithmeticException; otherwise the result truncates toward zero, and `MIN / -1 = MIN`. `irem`/`lrem`: a divisor of 0 throws; otherwise the result has the dividend's sign, and `MIN % -1 = 0`.

**Shifts:** counts are masked to the low 5 bits for int and the low 6 bits for long. `>>` is arithmetic, `>>>` is logical.

**Conversions:** `i2l` sign-extends; `l2i` truncates; `i2b` and `i2s` truncate then sign-extend; `i2c` truncates then zero-extends.

**Comparisons:** `lcmp` returns −1, 0 or 1; all int comparisons are signed.

**Booleans (D10):** `Java.ofBool : Bool → JInt` gives 0 or 1; `Java.toBool : JInt → Bool` keeps the low bit.

**Arrays:** a negative length in `newarray`/`multianewarray` throws NegativeArraySizeException; `multianewarray` creates every inner array; new arrays are zero-initialized; a bad index throws ArrayIndexOutOfBoundsException; `baload` sign-extends for `byte[]` and a `boolean[]` holds 0/1; `bastore` truncates to 8 bits and masks with `& 1` for `boolean[]`; `caload` zero-extends and `saload` sign-extends.

**Fields:** defaults are zero, false and null. Access through null throws NPE, modeled even though the manifest assumptions make it unreachable.

**Exceptions (D11):** class name plus superclass chain; JDK exception constructors drop the message; `Object.<init>` is a no-op.

**JDK models (M5, M6):** `System.arraycopy` including the overlapping same-array case; `Math.abs`/`min`/`max` for int and long (`abs(MIN) = MIN`); `Integer`/`Long` `numberOfLeadingZeros`, `numberOfTrailingZeros`, `bitCount`, `rotateLeft`, `rotateRight`; `Arrays.fill`, `Arrays.copyOf`; for Kotlin unsigned types, `Integer`/`Long` `divideUnsigned`, `remainderUnsigned`, `compareUnsigned`, `toUnsignedLong`.

---

## 9. How Achates is tested (`docs/testing.md`)

Achates is tested by comparing it with independent references, mostly the real JVM. The strength of those tests is measured by planting bugs on purpose.

### 9.1 The seven checks

| # | Check | Question it answers | Compared against |
|---|---|---|---|
| 1 | Operation conformance | Is each Java operation defined correctly in Lean? | The JVM, one operation at a time |
| 2 | Method differential | Does each model behave like its method? | The JVM, one method at a time |
| 3 | Heap-shape monitor | Did the checker let through code that shares objects? | The objects inside the JVM after each call |
| 4 | Verdict fixtures | Does the checker accept and reject exactly the right code? | Verdicts known in advance, each with evidence |
| 5 | Build and snapshots | Is the generated Lean well formed, deterministic and unchanged unless intended? | The Lean compiler and golden files |
| 6 | Proof regression (M8) | Are the models still easy to reason about? | The Lean kernel |
| 7 | Planted bugs (C1, C2) | Are checks 1 to 6 strong enough? | Deliberately broken copies of Achates |

### 9.2 Oracles

- **Conformance (check 1):** a Java program computes each operation on a list of inputs on the real JVM and saves the answers; a Lean program computes the same with Achates's definition; the lists must be identical. Inputs: curated edge values (0, ±1, ±2, powers of two and their neighbors, MIN, MAX and their neighbors, 31/32/33/63/64), exhaustive small domains (every `byte`; every `short` and `char` for unary operations; shift counts 0–63 plus negative and oversized), and random values per profile.
- **Differential (check 2):** the model and the JVM run on the same inputs; compare the return value, every updated parameter, and the exception class, under the same-behavior rules in `docs/promise/same-behavior.md`. Inputs are built from parameter types (edge values first; arrays of length 0, 1, a few small sizes and one larger size), always satisfy the entry conditions of the manifest's assumptions (`docs/promise/assumptions.md` section 3), and always include the method's pinned regression inputs. Timeouts per D13.
- **Heap-shape monitor (check 3)** runs on the JVM side of every differential run of an accepted method. After each call it checks: (1) the object graph reachable from the arguments and the return value is a forest; (2) nothing reachable from the arguments became reachable from a static; (3) a returned reference was not reachable from the arguments, or from M5 from a static field, before the call; (4) parameters the summary marks as unwritten are deep-equal before and after. It uses identity-based reachability (`IdentityHashMap`) and deep copies of read-only arguments. Differential testing alone misses latent aliasing: for `void f(Box a, Box b) { a.arr = b.arr; }` the post-states are equal as values, but a later write through `b` changes `a` on the JVM and not in the model. The monitor flags the sharing directly.
- **Build and snapshots (check 5):** generated code builds with no `sorry`; `achates extract` twice yields identical bytes; golden IR and Lean for every fixture are committed. A golden change is not automatically a bug: the reviewer (trusted paths) or triage (untrusted) reads the diff; an intended change updates the golden in the same commit.

### 9.3 Test programs and where they come from

1. **Handwritten fixtures**, all written by the test writer (§11.2), one feature per file, with the header in §6.4:

   | Source | Contributes | Milestones |
   |---|---|---|
   | The JVMS | One fixture per supported instruction group and per documented corner case (`MIN / -1`, shift by 33, byte-array loads) | M1–M5 |
   | The ownership rules | An accept and a reject fixture for every rule, added in the same milestone as the rule | M3, M4 |
   | Tricky source | Java: `b += 1` on a `byte`, ternaries, short-circuit `&&`/`\|\|`, labeled `break`, `return` inside nested loops, dense and sparse `switch`, do-while. Kotlin: `when`, ranges (`until`, `downTo`, `step`), `?:`, `!!`, default arguments, companion objects, inlined `let`/`apply`, unsigned arithmetic, data-class `copy`, sealed `when` | M2–M6 |
   | Java-to-Rust pitfalls | Signed bytes, overflow, shift masking, division rounding, `%` with negatives, `char` width, bounds checks, null | M1–M6 |
   | Public programs | SV-COMP's Java tasks (`jbmc-regression`, `jpf-regression`, `algorithms`, …), each a `main` with assertions; an adapter turns them into methods with parameters; only licenses on the allowlist (`docs/promise/licenses.md`) are copied, with their LICENSE files | M4 onward |
   | Promoted failures | Every shrunk failure from the generator, the real libraries, the reviewer or a surviving planted bug | Throughout |

   **Coverage rule** (checked by the gate): every supported instruction group and operand type has a fixture under each compiler that can produce it; every ownership rule has an accept and a reject fixture; every construct in the tricky-source and pitfall lists has a fixture; every reason code is triggered by at least one reject fixture. Expect roughly 200 fixtures by v0.1.

2. **Generated programs (`achates gen`).** The generator builds an abstract program from supported features, then writes it out as Java and Kotlin source. Loops have a fixed iteration bound and recursion carries a depth counter, so every program terminates; array sizes and depths stay small. It reports a feature histogram, which must have no zero bins for supported features. `--near-miss` takes a valid program and breaks exactly one ownership rule, recording the intended reason code. Seeds are fixed in the gate and fresh in the deep run. Failures are shrunk by `achates reduce` and pinned by triage.

3. **Compiler diversity.** Every fixture and generated program is compiled with every compiler that can produce it (`javac` and ECJ for Java, `kotlinc` for Kotlin). Every variant must extract and agree with the JVM.

4. **Real-world libraries (M7).** Five to eight pinned open-source Java and Kotlin libraries rich in the supported subset (bit manipulation, checksums and hashing, codecs, integer arithmetic, crypto primitives), measured on acceptance rate, rejection reasons and differential agreement.

### 9.4 Verdict evidence

Behavior needs no confirmation, because the JVM computes it. Accept and reject verdicts do, so each fixture declares evidence that `achates evidence` can check:

| Verdict | Required evidence | Why it is enough |
|---|---|---|
| ACCEPT | `diff+monitor`: passes the differential run and the monitor reports nothing | Any hidden sharing shows up when the code runs |
| REJECT for sharing (`ALIAS_STORE`, `ALIAS_RETURN`, `ALIAS_ARGS`) | `monitor`: running the witness driver on the JVM under the monitor produces a violation | Proves the rejected pattern really shares |
| REJECT `MUTABLE_STATIC` | `static-write`: a static field's value differs before and after the witness call; or, for a method that only reads a mutable static, `static-read`: the read and the field's mutability, taken from the class files, with no witness | Proves the hidden state is real |
| REJECT `IDENTITY` | `shared-vs-copied`: the witness gives different results when the same object is passed twice versus a deep copy | Proves identity really matters |
| REJECT for an unsupported feature (`FLOAT`, `INVOKEDYNAMIC`, `NULL_ELEMENTS`, …) | `none`: the verdict follows from the feature's presence | A mechanical policy check |
| REJECT by a deliberately cautious rule (`AMBIGUOUS_PATH`, `NULLABLE_FIELD`) | `none` | A wrong rejection loses coverage, never correctness |

A fixture without its required evidence does not enter the suite. The test writer fixes it or drops it; it never edits a verdict to match the tool's output. When the tool and a fixture disagree, that is a finding for `STATUS.md`, resolved by the trusted builder and the reviewer.

### 9.5 Planted bugs (check 7)

`achates mutate` makes a copy of Achates with one small change from `mutation/catalog.toml` and runs a tier on it; if any test fails the mutant is caught. Planted bugs cover the Lean definitions (a 6-bit shift mask, a missing sign extension, `MIN / -1` throwing), the lifter (a dropped bounds check), the structurer (a `break` exiting the wrong loop), the emitter (swapped tuple order), the checker (`ALIAS_STORE` switched off) and summaries (a written argument marked read-only). Targets at C1: the gate catches at least 90%; the deep run catches every mutant except those in the Lean definitions that Lean proves equivalent to the original. Any other survivor is a test gap: the test writer adds a targeted case, or it stays unresolved and counts against the targets. Raising input counts alone never closes a survivor.

### 9.6 When a test fails

Triage (§11.2) stops at the first failure in T0/T1, shrinks the input (and the program, for generated ones), classifies it, pins the shrunk case, and reruns only what the fix affects.

| What failed | Most likely cause | Where to look |
|---|---|---|
| Conformance | The Lean definition of that operation | Its definition and the JVMS |
| Differential, conformance passing | Lifter, structurer or emitter | The shrunk case's IR and Lean |
| Heap-shape monitor | Checker rule or method summary | The rule that accepted the method |
| A near-miss was accepted | Missing or weak ownership rule | `docs/ownership.md` and that rule's fixtures |
| A planted bug survived | A test gap | Add a targeted case |
| The JVM itself seems wrong | Almost always our reading of the JVMS | The JVMS; record it in `docs/notes/` |

Never make a failure go away by relaxing a rule or loosening a comparison; see §11.6.

---

## 10. Verification tiers and cost policy

### 10.1 Tiers

| Tier | When | Budget | Contents |
|---|---|---|---|
| **T0** inner loop (`make t0`) | While coding; the pre-commit hook runs it | ≤ 60 s | Unit tests of the touched module (JUnit tag `fast`); goldens for affected fixtures; `lake build` of changed `AchatesExec` modules; `achates diff --affected --profile smoke` |
| **T1** gate (`make gate`) | End of each trusted task and of each milestone; before merging | ≤ 10 min, **enforced** | All `fast` tests and goldens; determinism check; `conformance --profile quick`; `diff --profile quick` over all fixtures plus a fixed set of about 50 generated programs, all compilers, monitor on; `evidence --all`; coverage rule; role-path check; promise-package check; build of `AchatesExec` and generated code |
| **T2** deep (`make deep`) | C1, C2, C3; its review line once before each (§10.5); focused runs under §10.4 | Hours, unattended | In lines (§10.5): `conformance --profile deep`; generator at scale (about 10k programs, all compilers, fresh seeds); near-miss suite; real-world corpora; mutation analysis; proof regression; full builds; translation validation of the fixtures and of the generated programs; the review sets' `--deep` parts and the key proofs |

### 10.2 Profiles

- **smoke:** curated edge values plus the pinned regression cases from `corpora/`, at most about 60 inputs per method or operation.
- **quick:** everything in smoke, plus exhaustive small domains (§9.2) and 200 random inputs per operation and 100 per method, with a fixed seed.
- **deep:** everything in quick, plus 100k random inputs per operation and at least 5k per method, with varied seeds.

### 10.3 Cost reducers (built in M0–M1)

1. **Memoized results,** cached under a hash of the class files and generated Lean, the runtime modules used, the input set and profile, and the JDK and Lean versions. The Gradle tests are the one exception: `make gate`, and so the merge gate, runs every one of them each time and never reuses a pass from an earlier run or another checkout (decision "M7-rerun"); `make t0` may reuse one. A second `make gate` in a row must finish in under 30 s, not counting the time its run of the tests takes.
2. **Cached ground truth.** JVM outputs are computed once per (class hash, method, inputs); after a Lean-side change only the Lean side reruns.
3. **Golden-driven selection.** Regenerate IR and Lean for all fixtures (seconds); re-diff only fixtures whose IR, Lean or runtime operations changed. `achates affected --since <rev>` prints the selection.
4. **Edge-first inputs.** Large random runs are reserved for T2.
5. **Proofs off the executable path (D7).** Proof builds run only through `make proofs`, incrementally.
6. **Fast execution:** native executables, never `#eval`; batched inputs; one warm JVM server; parallel across methods and operations.
7. **Fail fast, then pin.** T0 and T1 stop at their first failure. T2 does not: each of its lines runs to its end and lists every failing unit, so one run gives every repair (§10.5).
8. **Enforced budgets, judged by the work and not by the host's load.** A tier (t0, the gate) is over its budget only when its CPU seconds, divided by the probe's load factor, exceed its share: the budget's seconds times the cores that its container's own cgroup gives it. The CPU is the whole container's from the tier's first line to its end, daemons included and the probe's own excepted. The factor is the lowest of the probe's readings during the tier over the probe's quiet CPU, never below 1, as for a review set's cap (M3-T13c). The readings include one at the tier's start and one at its end, taken while none of its processes runs, so no load inside the container raises the factor, and on a host that is quiet at either end nothing is discounted. The tier's processes are every process it starts, whatever session it moves to, and all of them end before the tier's end. The budget ends nothing: the tier runs to its end, or to a wall-clock limit of three times the budget from its first line, which ends whatever of it still runs and so catches a step or a reading that has stopped making progress; a tier that reaches the limit has failed and is not over budget only. Where the container's CPU cannot be read, the budget is wall-clock time from the tier's first line. The budgets, the share's rule, the limit, and the probe's programs, environment and view of the machine are constants of `scripts/gate.sh` and `scripts/gate-probe.sh`, and no program that judges a tier is found through `PATH`. Over budget means less work (trimming, memoizing, moving checks to T2), never raising a budget, its share or its limit.

### 10.4 Focused deep runs after C1

A change to a trusted component (`ir`, `lift`, `structure`, `own`, `emit`, `kotlin`, `AchatesExec`, JDK models) triggers `make deep AFFECTED=1` for that component before merge. Memoization skips everything else.

### 10.5 Deep runs in lines

`make deep` runs in lines, each to its end whatever another gives: first the Lean libraries, built alone; then the gate's rows, translation validation of the fixtures, the review line, the deep checks, the generator at scale with its generated sem-diff, the generated covering row, and mutation. A line can be run alone. After each line, the Lean build directory is compared with what the first line left, and a line that wrote it is red and named. Every unit of a line (a step, a fixture package, a review set's part, a key proof, a generator unit, a generated document, a mutation entry) has a key that holds the bytes it reads (§10.3, item 1), looked up before the unit is prepared. The table says which units ran and which were read back, with the seconds and the commit of the run each pass comes from. A repair reruns only the units whose keys it moves, never the whole run again. A checkpoint closes when every unit of every line has a pass under its key on one tree. The review line also runs once before each checkpoint, beside the hand-off of the last milestone before it, so the review sets, pins, plants and key proofs that the cycle's changes left behind are repaired before the checkpoint starts; the checkpoint reads back each of its units whose key has not moved since.

---

## 11. Who does the work: roles, models, sessions

AI agents build, test and review Achates. A person approves one short document, the promise package (§11.7), and nothing else routinely.

### 11.1 The principle for choosing a model

Match model strength to how much of a task's output must be *judged* rather than *checked*.

- Output a machine checks (the JVM, the Lean kernel, a golden file, a linter, the evidence runner): a weak or mid model is safe, because its mistakes are caught. Fixtures, conformance cases, generator features, CLI plumbing, golden updates, triage.
- Output that becomes trusted code nobody checks mechanically: strong model only. `AchatesExec` definitions, checker rules, the structurer, the emitter core, `docs/promise/**`, proof statements.
- Everything in between: a mid model.

Roughly 80% of tokens then go to mid and weak models, while the strong model touches only the components that matter. Never let cost push trusted code down a tier: a bug there costs a deep run and a week.

### 11.2 Roles

| Role | Does | Tier (model) | May edit (`agents/paths.toml`) | Must not read |
|---|---|---|---|---|
| **Architect** | Splits a milestone into tasks (`plan/Mn-tasks.md`) with tags and acceptance commands; records decisions; drafts the promise package; writes milestone reports | Strong (`opus`) | `plan/`, `docs/decisions.md`, `docs/promise/*.md` drafts, `docs/m7_corpus.md`, `STATUS.md` | — |
| **Builder (trusted)** | Lifter, structurer, checker, emitter, Kotlin metadata reader, the IR's records, reader, writer and validator, `AchatesExec`, JDK models, `docs/ownership.md`, `docs/ir-spec.md`, module unit tests | Mid (`sonnet`, xhigh effort; decision M0-decide) | `frontend/{ir,lift,structure,own,emit,kotlin}`, `lean/AchatesExec.lean`, `lean/AchatesExec`, those docs | — |
| **Builder** | Runners, cache, CLI, scan, generator, mutation harness, scripts, Makefile, other docs | Mid (`sonnet`) | Everything except trusted paths, `tests/fixtures/**`, `conformance/cases/**`, `docs/promise/**` | — |
| **Test writer** | Fixtures with verdicts and evidence, conformance cases, near-miss programs, the public-program adapter's inputs, mutant catalog entries | Mid (`sonnet`) | `tests/fixtures/**` except `review/` and `regression/`, `conformance/cases/**`, `mutation/catalog.toml`, `tests/fixtures/CATALOG.md` | `frontend/{ir,lift,structure,own,emit,kotlin}`, `lean/AchatesExec` sources, `mutation/patches/**`, and the planted-fault and prototype files under `docs/notes/` that quote product code. It works from `docs/`, the JVMS and the fixture format only |
| **Reviewer** | Tries to break each trusted change: writes programs and inputs the change would get wrong, files them as failing fixtures, approves or rejects | Strong (`fable`) | `tests/fixtures/review/**`, `docs/reviews/**` | The builder's session, notes and reasoning; it sees the spec and the diff |
| **Triage** | Runs tiers, shrinks and classifies failures, pins regressions, updates goldens when the task intended the change, writes `docs/runs/*.md` | Mid (`sonnet`) | `corpora/**`, `tests/fixtures/regression/**`, `tests/fixtures/expected/**`, `docs/runs/**`, `verified/**`, `STATUS.md` | — |
| **Prover** (M8+) | Proofs in `ProofRegression/` and the bridge; proposes lemmas for `AchatesProof` | Strong (`opus`) | `lean/ProofRegression/**`, `bridges/aeneas/**` proofs; `lean/AchatesProof` via the trusted builder | May never edit a statement or a template |

Separate roles matter: if one agent wrote the rules, the checker and the tests, a single misunderstanding could pass every check. The test writer and the reviewer therefore run in their own sessions, with their own home volumes, and the reviewer on a model other than the trusted builder's.

**One vendor, one independent model.** Every role runs on Claude Code. The reviewer, which checks trusted work, runs on Fable, a model no builder uses; the trusted builder, the builder, the test writer and triage run on Sonnet, and the architect, the prover and the promise second opinion on Opus (decision M0-decide). The test writer therefore shares a model with the builders, and its independence rests on what it reads: the docs and the JVMS, never the code. The promise second opinion shares a model with the architect, and its independence rests on its separate session, which does not read the first review. If C1's planted-bug results show blind spots the models share, move the builders to a second vendor: Codex is in the image, and the change is one line per role in `agents/models.toml`.

The architect writes neither product code nor tests, so the split stays intact provided two rules hold. The specs that fixtures are written from (`docs/ownership.md`, `docs/ir-spec.md`) stay with the trusted builder, so the test writer never works from the architect's reading of the rules. And the architect's test-writer tasks name the features and rules to cover, never expected verdicts. Each promise-package draft also gets a second opinion, in a session that does not read the first review, before approval (§11.7). The kernel checks every proof, so the prover's model matters for speed, not for soundness.

### 11.3 Model tiers (`agents/models.toml`)

| Tier | Model (Claude Code alias) | Roles |
|---|---|---|
| Strong | Claude Fable 5.1 (`fable`) | Reviewer |
| Strong | Claude Opus 5.5 (`opus`) | Architect (xhigh effort), prover (xhigh), promise second opinion (xhigh) |
| Mid | Claude Sonnet 5.5 (`sonnet`) | Builder (trusted, xhigh), builder, test writer, triage |
| Weak | Claude Haiku 4.5 (`haiku`) | — |

Model names change. `agents/models.toml` holds the model and effort per role, as Claude Code 2.1.284 aliases that resolve to the newest model of each family (checked 2026-09-29); re-check them at M0 and at each checkpoint. Its `[tiers]` table keeps the Codex slugs for moving a role back. Whatever changes, keep the reviewer off every model the builders use.

### 11.4 Session protocol (every role)

1. Read `CLAUDE.md`/`AGENTS.md`, `STATUS.md`, the current `plan/Mn.md` and `plan/Mn-tasks.md`, and `git log --oneline -20`.
2. Claim a task by adding your role and a start line under it in `STATUS.md`; commit that.
3. Work in the git worktree named after the task (`wt/<task-id>`), on a branch of the same name. `ops/agent` creates it and starts the session there.
4. Run `make t0` before every commit (the hook enforces it). Commit small, with the format in §1.13.
5. Before leaving: update `STATUS.md` (done, or blocked with the blocker), write any `docs/notes/` learned, and commit everything. Agents never push; the operator merges with `ops/finish` (RUNBOOK.md).
6. A trusted-path branch merges only after `make gate` is green **and** `docs/reviews/<task>.md` says approved. An untrusted branch merges when the gate is green. `ops/merge` enforces both, checks role paths with main's rules, and merges one branch at a time.

### 11.5 The loop for each milestone

1. **Architect** reads `plan/Mn.md` and `STATUS.md`, writes `plan/Mn-tasks.md`: tasks with `[trusted]`/`[untrusted]` tags, role, acceptance command, and which can run in parallel.
2. **Builders** take tasks, one worktree each. Independent tracks run at the same time (in M1: the Java frontend, the Lean runtime, the conformance harness); later milestones are mostly sequential, so two or three sessions at once is the realistic ceiling.
3. **Test writer** starts at the same time from the docs alone, so fixtures are ready before the builder finishes; its fixtures land on `main` through their own branch once `achates evidence` passes.
4. **Gate** runs mechanically (`make gate`), including the coverage, role-path and promise checks.
5. **Reviewer** takes each trusted diff with the spec, files failing fixtures under `tests/fixtures/review/<task>/`, and writes a verdict. Three rounds without agreement means the change is rejected and the current version stays.
6. **Triage** shrinks and pins every failure and hands fixes to the right builder tier.
7. **Human:** reads `docs/runs/Mn.md` at the milestone gate (optional), and approves the promise package at M3 and M8 (§11.7).

### 11.6 Decisions made by rules, not people

| Decision | Automatic rule |
|---|---|
| Accepting a verdict fixture | The evidence rules in §9.4 |
| Treating a surviving planted bug as harmless | Allowed only in the Lean definitions, and only when Lean proves the changed definition equals the original. Any other survivor is a test gap |
| Relaxing an ownership rule or a comparison | New accept fixtures pass the monitor; the planted-bug analysis for that rule catches its mutants; a focused deep run passes; the reviewer approves; `docs/ownership.md` and `docs/decisions.md` change in the same commit |
| Accepting a proof statement (M8+) | It comes from a locked template in `docs/promise/proof-templates.md` and matches that template's fingerprint; the file declares a witness input satisfying its preconditions, checked by `decide`; the axiom audit passes |
| Copying a public program | Its license is on the allowlist; anything unclear is skipped |
| Updating a golden | Trusted path: the reviewer confirms the diff is intended. Untrusted path: triage confirms it matches the task's stated change |

### 11.7 The promise package: the one human approval

`docs/promise/` holds five files: `soundness.md` (what Achates promises, §13), `assumptions.md` (the `assumes` vocabulary), `same-behavior.md` (how results, updated objects, exceptions, timeouts and divergence are compared), `proof-templates.md` (from M8) and `licenses.md` (the allowlist). These are decisions about what we want, not facts an AI can check, so a person approves them.

- `docs/promise/APPROVED.lock` records the SHA-256 of each file, the approver and the date. `scripts/check-promise.sh` fails the gate when any file's hash differs from the lock. Only a person runs `make approve-promise`, which rewrites the lock.
- Before M3 the lock is absent and the gate only warns. At the end of M3 the human approves v1 (one to two hours). At M8 the human approves the final version by reading the diff since v1 (about an hour). When §13's rule places M12 before v0.1, its change of the trusted base is one more approval, at M12's end, of the diff since M8. Any other change waits.
- Each draft gets two reviews before the human reads it: the reviewer's (`docs/reviews/promise-<v>.md`) and a second opinion from one session with the reviewer prompt on another model (`docs/reviews/promise-<v>-second.md`), because the architect and the reviewer run on the same model. The second opinion does not read the first review. `<v>` is `v1` at M3, `final` at M8 and `m12` at M12. The human reads both reviews with the draft.
- Agents may draft under `docs/promise/` (marked `DRAFT` in the file) but the gate blocks merging a changed promise file to `main` without a matching lock.

### 11.8 Safe defaults, so work never waits for a person

| Situation | What happens |
|---|---|
| Builder and reviewer still disagree after three rounds | The change is rejected; the current version stays; `STATUS.md` records the disagreement |
| A license is unclear | The program is skipped |
| A fixture lacks its evidence | The fixture is dropped, with a note in `CATALOG.md` |
| A change would alter the promise package | It waits for approval on its branch; other work continues |
| A technical choice is blocked | Take the fallback named in this plan (D2 fuel, D4 `Array`), record it, continue |
| A model tier is unavailable | Use the next tier up, never down, for trusted work |

### 11.9 Running roles with Claude Code

The operator runs every session through `ops/agent` (see `RUNBOOK.md`): it creates the task's worktree, picks the role's model from `agents/models.toml`, and starts the CLI in a container with permission prompts bypassed (`--dangerously-skip-permissions` for Claude Code, `--dangerously-bypass-approvals-and-sandbox` for Codex). The container is the sandbox: it sees the repository, its role's home volume, the shared cache volume and the API credentials, nothing else. `ops/finish` runs review rounds and merges. The commands below are what `ops/agent` runs; flag names were checked against Claude Code 2.1.284 and Codex CLI 0.158.0 on 2026-09-28.

- **Interactive** (`ops/agent -i`): from the role's worktree, `claude --model <model> --append-system-prompt "$(cat agents/<role>.md)"`, with the model and effort from `agents/models.toml`. `CLAUDE.md` is loaded automatically and defaults an unnamed session to the test-writer role.
- **Headless** (the default): `claude -p "<task>" --model <model> --append-system-prompt "$(cat agents/<role>.md)"`, for everything from "write the conformance cases for these twelve opcodes" to a review, which gets the reviewer prompt and the branch name in the task.
- **Subagents:** `.claude/agents/<role>.md` defines every role with its `model`, so a Claude Code session can delegate (for example, an architect session handing a milestone's fixture tasks to a test-writer subagent, or a reviewer session spawning one to turn its finds into fixtures). Subagents get a fresh context; they cannot be prevented from reading a path, so the prompt says what not to read and the role-path check catches writes.
- **Codex (optional):** a role whose line in `agents/models.toml` says `vendor = "codex"` runs `codex exec -m <model>` with its role prompt, and `AGENTS.md` is loaded automatically. Codex roles share one home volume, where the Codex login lives.
- **Deep runs:** `make deep` and `achates mutate` run unattended (a scheduled job or an overnight session); a triage session picks up `docs/runs/` afterward.
- **Operator:** the person can drive `RUNBOOK.md` from a Claude Code or Codex session on the host (`agents/operator.md`; `/runbook` in Claude Code). The session proposes each step, runs it on the person's go, reports, and stops for the person's decisions (promise approvals, "Needs a human", governance changes).
- **Hooks:** `make bootstrap` installs `scripts/hooks/pre-commit`, which runs `make t0` and `scripts/check-role-paths.sh`.

---

## 12. Milestones

Each milestone is a vertical slice that widens every layer (lifter, checker, emitter, runtime) and extends both the fixtures and the generator to the features it adds. Tasks, acceptance commands and thresholds are in `plan/`.

| Milestone | Scope | Estimate | Human |
|---|---|---|---|
| [M0](plan/archive/M0.md) | Bootstrap, spikes D1–D3, verification skeleton, promise-package skeleton, role tooling | 4 days | — |
| [M1](plan/archive/M1.md) | Walking skeleton: straight-line int/long end to end, conformance harness, generator v0 | 1.5 weeks | — |
| [M2](plan/archive/M2.md) | Control flow, loops, recursion; ECJ and kotlinc | 2 weeks | — |
| [M3](plan/archive/M3.md) | Arrays, narrow types, ownership v1, heap-shape monitor, evidence runner | 2 weeks | Approve promise package v1 |
| [M4](plan/archive/M4.md) | Objects, calls, full ownership checker, near-miss generation, `achates scan` | 3 weeks | — |
| [M5](plan/archive/M5.md) | Constants, JDK models, externals, mutation harness | 1.5 weeks | — |
| [C1](plan/C1.md) | First deep run and planted-bug analysis; decide when to reduce the trusted base | 3 days, mostly unattended | — |
| [M6](plan/archive/M6.md) | Kotlin: metadata, nullable types, unsigned, data classes, sealed classes | 2 weeks | — |
| [M7](plan/archive/M7.md) | Real-world library evaluation, readiness reports | 1.5 weeks | — |
| [M8](plan/archive/M8.md) | Proof support, proof regression suite, proof templates | 1.5 weeks | Approve final promise package (diff) |
| [M12](plan/M12.md) | Deep IR semantics and translation validation (option G): per-method proofs that each model equals an IR semantics under the manifest's assumptions; the emitter and the checker leave the trusted base. Placed here by §13's rule at C1 | about 4 weeks (set at M12-plan) | Approve the promise package's change of the trusted base (diff since M8) |
| [C2](plan/C2.md) | Release candidate v0.1 | 1–2 days | — |
| M10 | Exceptions with handlers (§14) | set at M10's planning | — |
| M11 | Closed hierarchies in Java; object arrays with definite element initialization (§14) | set at M11's planning | — |
| M14 | Android Dex (§14): a second lifter, from Dex into the IR, sharing the IR, the structurer, the checker, the emitter, `AchatesExec`, `AchatesProof`, the Kotlin reader and the testing | set at M14's planning | — |
| M13 | Further extensions (§14) | set at M13's planning | — |
| C3 | Release v1 | 1–2 days | Approve the v1 promise package |
| [M9](plan/M9.md) | Aeneas interop bridge (after v1: the person, 2026-10-31) | 1 week | — |

Total: about 17 weeks before M12, which §13's rule placed after M8 at C1; its planning sets its estimate. Then M10, M11, M14, M13 and C3 for v1; their plans set their estimates. M9 follows v1.

---

## 13. Soundness statement and trusted base (`docs/promise/soundness.md`)

**Claim.** Take any accepted method `m` with manifest assumptions `A`, and any JVM state that satisfies `A`: the arguments are non-null; the arguments' owned footprints are pairwise disjoint and unshared; any statics `m` touches are the extracted constants; the closed-world dispatch assumption holds; no StackOverflowError or OutOfMemoryError occurs. On such a state, JVM execution of `m` and the generated Lean function agree:
- `m` returns normally with result `r` and updated written parameters **if and only if** the Lean function returns `ok (r, …)` with equal abstracted values;
- `m` throws class `C` **if and only if** the Lean function returns `throw C` (post-state unspecified);
- `m` diverges **if and only if** the Lean function returns `div`.

**Trusted:** ASM, the lifter, the structurer, the ownership checker, the Kotlin metadata reader and the emitter; the IR's records, reader, writer and validator (`frontend/ir`), with Jackson's streaming parser (`jackson-core`) under the reader; `AchatesExec` and the JDK models; JVM reflection, used for constants; the Lean kernel, plus compiled `bv_decide` where it is used; from M12, the check that validates a method's theorem against the IR semantics (`lean/AchatesProof/TvCheck/`). **On the path, and built as untrusted code or Lean's:** the CLI, Lean's elaborator and Lean's core library (`docs/promise/soundness.md` 6.4).

**Evidence:**

| Evidence | What it covers | When it runs |
|---|---|---|
| Per-operation conformance | Runtime operations | Quick continuously, deep at C1/C2 |
| Differential testing | Fixtures, generated programs (all compilers), real-world corpora | Quick continuously, deep at C1/C2 |
| Heap-shape monitor and verdict evidence | Assumptions, summaries, checker verdicts | On every differential run and every fixture |
| Mutation analysis | Strength of the tests | C1/C2 |
| Proof regression suite | Proof-friendliness | M8 onward |

**Reducing the trusted base (option G, M12):** a deep IR semantics in Lean, with per-method proofs that each model matches it, removes the emitter and checker from the trusted base. **Decision rule, applied at C1 and again at M7:** classify every real bug found since M1 and every surviving planted bug by component. If structural bugs (lifter, structurer, checker, emitter) are at least as many as Lean-definition bugs, or if any structural bug escaped the gate and was caught only by the deep run or a real library, schedule M12 directly after M8 instead of after v0.1. Record the decision either way.

---

## 14. After v0.1: the road to v1

v1 is v0.1 plus M10, M11, M14 and M13, checked at C3. The road is M12, C2, M10, M11, M14, M13, C3, then M9 (M12 stays before v0.1 by §13's rule; M14 after M11 by the person, 2026-10-26, decision "M8-S1", item 6; M9 after v1 by the person, 2026-10-31). Each one's plan (`plan/Mn.md` and its tasks) is written at its own planning session, after the hand-off before it, and sets its estimate. M13's floats are in v1 only if its plan finds a design the checks can verify; otherwise they stay rejected with a reason code, as in v0.1. M13's plan also decides whether more library models (M7's "callees without a model") belong in v1. The person approves the v1 promise package at C3; it covers Dex (M14): the Dex lifter in the trusted base, D8 and R8 as compilers, ART as an oracle.

- **M10 — Exceptions with handlers.** `JResult.throw` carries the post-state; try/catch structured from exception tables with catch by class hierarchy; duplicated `finally` blocks recognized.
- **M11 — Closed hierarchies in Java.** Sealed interfaces and abstract classes with a closed set of subclasses become a match on a class tag (Lean inductives), extending the Kotlin sealed-class support from M6. Also object arrays with definite element initialization (`NULL_ELEMENTS` lifted for that case).
- **M14 — Android Dex.** A second lifter, from Dex into Achates' IR, sharing the IR, the structurer, the checker, the emitter, `AchatesExec`, `AchatesProof`, the Kotlin reader and the testing; register code with type inference, as Dex has no stack maps; D8 and R8 output as further compilers; an oracle on ART; the Android library's differences in the JDK models; no unchecked converter such as dex2jar in the trusted base. The IR's semantics (M12) is independent of the source format. Placed after M11 by the person (2026-10-26); its plan is written at its own planning session.
- **M12 — Deep IR semantics and translation validation (option G).** An executable heap-based IR semantics in Lean; per-method automated proofs that the extracted model equals that semantics under `A`. Removes the emitter and checker from the trusted base. Scheduled by the rule in §13: at C1 (decision "C1-S7", 2026-10-18), directly after M8, before M9 and v0.1; M7 applies the rule again.
- **M13 — Further extensions.** Alias-tolerant summaries so that `x.mul(x)` is accepted; immutable `String`; floats (research); an optional Java IR evaluator if bugs become hard to localize.

---

## 15. Risks and mitigations

| Risk | Mitigation |
|---|---|
| Generator blind spots: it only produces programs in its own style | Compiler diversity; public programs; real-world corpora; the feature histogram; shrunk real-world failures become fixtures |
| The heap monitor only checks post-state shape | Static reject fixtures with evidence; the near-miss generator; mutation analysis on checker rules |
| All AI roles share one blind spot (every role runs on Claude) | The checking roles run on other models than the roles they check, in separate sessions and home volumes; a second-model review of each promise-package draft; evidence rules that rely on the JVM and Lean rather than judgment; planted bugs measure what the tests really catch, and if C1 shows shared blind spots, the builders move to Codex (one line per role in `agents/models.toml`) |
| Lean's kernel does not build a valid `partial_fixpoint` model (M2: it reduced the runtime's operations one unit at a time) | The runtime's operations are sealed and `AchatesProof` checks it (D2); the reviewer's sets pin the shapes that failed; a build failure of generated code fails the gate, and one that sealing does not explain is a finding that goes to the person; fuel stays an emitter option, the recorded fallback (decision "D2 sealed") |
| Verification cost creeps up until T1 is slow | Enforced budgets, judged by CPU over the probe's load factor, so that the work fails a tier and the host's load does not (§10.3 item 8), with a wall-clock limit of three times the budget for a tier, or a step of it, that hangs; every table keeps the wall seconds, and the checkpoints read the merge gates' wall time (decision "M3-plan", item 4); memoization; golden-driven selection; second-run speed is part of M1 acceptance |
| Bugs that only large runs find slip through between checkpoints | Edge-first profiles; pinned regressions; focused deep runs (§10.4); C1/C2; mutation kill rates show whether T1 is strong enough |
| The checker is too strict for real code | M7 drives the fixes through the relaxation rule; `achates scan` shows owners what to change; alias-tolerant summaries in M13 |
| `BitVec` ergonomics for proofs | D1/D3 spikes; `jstep` plus `bv_decide`; revisit at M8 with the proof regression suite as evidence |
| Kotlin metadata or intrinsics change between compiler versions | Pinned `kotlinc`; the intrinsics catalog in `docs/notes/kotlin-intrinsics.md`; kotlinc in the gate from M2 |
| Lean versions differ between the core and the Aeneas bridge; Mathlib build time | Core stays Lean-core-only; the bridge is a separate package; use the Mathlib cache |
| Extracted models execute too slowly | Native executables; batching; `@[csimp]`-proved fast paths; `Array`-backed `JArray` (D4 fallback) |
| Agent sessions lose context | `STATUS.md`, `plan/Mn-tasks.md` and `docs/notes/` carry the state; the session protocol in §11.4 |
| JVMS corner cases | Exhaustive small domains and curated edge values in every profile; every mismatch becomes a pinned case |

---

## 16. Open questions (answer in `docs/decisions.md` as they are resolved)

1. Do `BitVec`-based operations with `partial_fixpoint` loops give acceptable proof ergonomics, with the operations sealed so that proofs rewrite with their equations? (D1–D3; revisit at M8.)
2. Is `jstep` plus `bv_decide` enough automation for the proof regression suite?
3. Which rejection reasons dominate on real-world code, and are any of them fundamental? (M7)
4. How much does the heap monitor catch that differential testing misses? (Report at C1.)
5. How large must the quick generated set be to kill at least 90% of mutants? (C1)
6. Where do real bugs cluster, Lean definitions or structural rules? This decides when M12 runs. (C1, M7) At C1: in the structural rules, the lifter above all; at least 31 structural against 1 Lean-definition (decision "C1-S7").
7. How many Kotlin ownership rejections disappear on their own thanks to `val`, data classes and non-null types? (M6)
8. Which Kotlin intrinsics appear in real code, and which can be no-ops under the manifest assumptions? (M6, M7)

---

## 17. Changes from revision 1

- Milestones renumbered to match the build plan: Kotlin is M6 (was stretch M12), corpus M7, proofs M8, bridge M9; about 18 weeks.
- New §2 (environment and pinned versions), §11 (roles, model tiers, session protocol, milestone loop, decision rules, promise package, safe defaults, Claude Code and Codex mechanics), and per-milestone files under `plan/`.
- Testing rewritten around the seven checks; fixture sources, coverage rule, verdict evidence, planted-bug rules and failure triage added.
- Technical gaps closed: `multianewarray` added; `anewarray` rejected (`NULL_ELEMENTS`); booleans (D10); exception constructors and `Object.<init>` (D11); Kotlin flags in the IR from M0 (D12); timeouts (D13); `achates scan` (D14); `partial_fixpoint` fallback; `JArray` fallback; records note; Kotlin intrinsics as no-ops from M3.
- Consistency fixes: IR example matches §6.1; loop and method tuple orders stated; spikes moved under `lean/Spikes/`.
- Option G (M12) now has a decision rule at C1/M7 instead of a fixed place in the schedule.
- At C1 (2026-10-18, decision "C1-S7") that rule placed M12 directly after M8.
- Android Dex (M14) joined the road to v1, after M11 (the person, 2026-10-26; decision "M8-S1", item 6; plan change 7).
- Models: every role runs on Claude Code (changed on 2026-09-29 from a Claude Code and Codex split). The checking roles run on other models than the roles they check, each role has its own home volume, and each promise-package draft gets a second opinion on another model (`docs/reviews/promise-<v>-second.md`).
- Operations: `ops/` and `RUNBOOK.md` run every session in a container with permission prompts bypassed; `ops/finish` and `ops/merge` enforce the review, role-path and promise-package rules at merge time; hooks add role trailers and block out-of-role commits; `make deep --affected` corrected to `make deep AFFECTED=1`. Later: `ops/status` shows whether each task is done and `ops/finish` refuses unfinished work; the plain builder may not change `PLAN.md`, `plan/` or `RUNBOOK.md`; `lean/AchatesExec.lean` counts as trusted, reviewed code.
