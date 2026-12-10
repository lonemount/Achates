# PLAN.md — Achates: Aeneas-style functional extraction of JVM bytecode into Lean

**Working name:** Achates, after Aeneas's companion in the *Aeneid*. Rename freely.

**What it is:** a generic tool. It turns a supported subset of JVM bytecode into Lean models that are both executable and proof-friendly. Each model comes with a manifest stating exactly when it is faithful to the JVM.

**Scope of this plan:**
- Lean backend only.
- Java bytecode from `javac` and ECJ.
- Kotlin is a stretch milestone.

**Independence:** nothing in this plan depends on a particular benchmark or downstream project.
- Consumers, for example a Java→Rust translation-verification pipeline, integrate Achates and evaluate it on their own code.
- Interop with Aeneas is an optional bridge package (M8).

**Development principle:**
- Build a thin end-to-end pipeline first, then widen it one feature at a time.
- Verify cheaply and continuously. Verify deeply only rarely, and only what changed (§9).

---

## 0. What Achates is

Aeneas turns safe Rust into pure Lean functions. It can do this because Rust's borrow checker guarantees there is no aliased mutable state. A mutable borrow can therefore be modeled as a value that is passed in and returned updated. The JVM gives no such guarantee.

Achates adds the missing piece: an **ownership checker**.
- It accepts only methods whose heap use is tree-shaped under explicitly stated assumptions.
- For each accepted method, Achates emits pure Lean functions in the Aeneas style.
- It also emits a machine-readable **assumption manifest** stating when the model is faithful to the JVM.

```
 .class files (javac or ECJ, compiled with -g)
        │  achates extract      (ASM → lifted, typed, explicit-check IR; then CFG structuring)
        ▼
 Achates IR (JSON, versioned)
        │  achates check        (ownership / nullness / effects; summaries; reject with reason codes)
        ▼
 IR + assumption manifest
        │  achates lean         (functionalization; loops → recursive functions; constants)
        ▼
 Lean package: Types · Consts · Funs · JdkExternal_Template · Bridge · Main
        │  built against AchatesExec (Java semantics on Lean-core BitVec; definitions only)
        ▼
 executable models (differentially tested against the JVM) + proofs (AchatesProof)
        │  optional: AchatesAeneas bridge relates models to Aeneas-extracted Rust (M8)
```

### Mapping to Aeneas/Charon

| Aeneas / Charon | Achates |
|---|---|
| Charon: rustc driver → LLBC (JSON) | `achates extract`: ASM → Achates IR (JSON) |
| Control-flow reconstruction in Charon (ULLBC → LLBC) | Structuring pass inside `extract` |
| Borrow checking guaranteed by rustc (and Aeneas's symbolic execution) | `achates check`: ownership/nullness/effects checker **built here** |
| Mutable borrows → updated values / backward functions | Written parameters (incl. `this`) returned as updated values |
| `Result`: `ok` / `fail` / `div` | `JResult`: `ok` / `throw` / `div` |
| Loops → recursive functions (some nested-loop exits unsupported) | Loops → recursive functions returning a tagged exit (multi-level break/return supported) |
| `-split-files`, `FunsExternal_Template.lean` | `--split-files`, `JdkExternal_Template.lean` |
| Rust std models in Aeneas's Lean library | JDK models in `AchatesExec` |
| Constants evaluated by rustc | `<clinit>` values read from a real JVM via reflection (guarded) |

---

## 1. Ground rules for the agent

- **Soundness over coverage.** If the checker or emitter is unsure, it **rejects** with a reason code. Never guess, and never emit a model that is only "usually" right.
- **No LLM calls anywhere in the tool.** Achates is a deterministic compiler: the same input always produces byte-identical output.
- **Two implementation languages.**
  - **Java 21** (Gradle; records, sealed interfaces, exhaustive `switch`) for the frontend, checker, emitter, generator and CLI.
  - **Lean 4** for the runtime, JDK models, bridge, lemmas and tactics.
  - No Python in the tool.
- **The Lean runtime is trusted.** `lean/**` must contain no `sorry`, `axiom`, `@[implemented_by]` or `unsafe`. Performance substitutions must use `@[csimp]`, which requires a proof.
- **Every rule gets a cheap test (§8).**
  - Every JVM instruction and JDK model has conformance cases.
  - Every checker rule has accept and reject fixtures.
  - Day-to-day confidence comes from well-chosen cases, not large volumes.
- **Verification tiers (§9).**
  - Run T0 while developing.
  - Run T1 at the end of each milestone, and paste the output with timings.
  - Run T2 only at checkpoints C1/C2, or as a focused run under §9.4. Never run it "just to be safe".
  - To gain confidence, add a targeted case instead of raising input counts.
- **Inspect, don't assume.** Read the JVMS, the ASM docs and the Lean docs before relying on an API. Record findings in `docs/notes/`.
- **One milestone at a time.** Record decisions in `docs/decisions.md` in the same commit that implements them.
- **Commit format:** `M<n>: <component>: <change>`.

**Required reading before M0:**
- JVMS SE 21, chapters 2, 4.10 and 6.
- The ASM user guide (tree and analysis packages).
- The Lean reference on `partial_fixpoint`, `bv_decide` and Lake.
- For design inspiration only: the Aeneas README, its Lean tutorial, and its `backends/lean` sources (scalars, `Result`, the stepping tactic).

---

## 2. Scope

### 2.1 MVP bytecode subset

| Group | Instructions / features |
|---|---|
| Constants | `iconst_*`, `lconst_*`, `bipush`, `sipush`, `ldc`/`ldc2_w` (int/long), `aconst_null` |
| Locals | `iload`/`lload`/`aload`/`istore`/`lstore`/`astore` (+ `_n`, `wide`), `iinc` |
| Int/long arithmetic | `iadd isub imul idiv irem ineg`, `ladd lsub lmul ldiv lrem lneg` |
| Bitwise / shifts | `iand ior ixor ishl ishr iushr`, `land lor lxor lshl lshr lushr` |
| Conversions | `i2l l2i i2b i2c i2s` |
| Comparison / branch | `lcmp`, `if<cond>`, `if_icmp<cond>`, `ifnull`, `ifnonnull`, `goto`, `tableswitch`, `lookupswitch` |
| Arrays | `newarray`, `anewarray` (elements of owned/immutable types), `arraylength`, `[ilbcsa]aload`, `[ilbcsa]astore` |
| Objects | `new`, `getfield`, `putfield`, `getstatic` (constants only), `putstatic` (only in `<clinit>`) |
| Calls | `invokestatic`, `invokespecial`, `invokevirtual` (resolved to one target, §6) |
| Exit | `ireturn lreturn areturn return`, `athrow` (uncaught only in MVP) |
| Stack | `pop pop2 dup dup_x1 dup_x2 dup2 dup2_x1 dup2_x2 swap` (eliminated by lifting) |
| Types | `boolean byte short char int long`, arrays (nested allowed), final classes |

**Compilers:** pinned versions of `javac` and ECJ. Both are supported, and every test program is compiled with both.

### 2.2 Out of scope for the MVP

Each of the following is rejected with a reason code:
- `float` and `double`
- `invokedynamic` (lambdas, string concatenation)
- `invokeinterface`, unless it resolves to a single target
- exception handlers
- monitors
- reflection
- `java.util` collections
- `String` operations beyond compile-time constants
- threads
- `jsr`/`ret`

### 2.3 Facts the design relies on

- **Constants:** `javac` inlines `static final` primitive and String compile-time constants at their use sites (the ConstantValue attribute). Only non-constant statics need `<clinit>` evaluation.
- **Debug names:** compile with `-g` so LocalVariableTable names are available and the generated Lean is readable.
- **Types:** the types of locals and stack slots at each instruction come from ASM's `Analyzer` with `SimpleVerifier`, cross-checked against the StackMapTable.

---

## 3. Key decisions

Decisions D1–D3 are settled in M0 by short spikes, and the evidence is recorded in `docs/decisions.md`.

- **D1 — Scalars: Lean-core `BitVec`.**
  - Types: `JInt := BitVec 32`, `JLong := BitVec 64`, `JByte := BitVec 8`, `JShort := BitVec 16`, `JChar := BitVec 16`, `JBool := Bool`.
  - Java operations are total functions with exact JVMS semantics, so `bv_decide` applies directly.
  - The core has **no Aeneas or Mathlib dependency**. That keeps the tool generic and its builds fast.
  - Interop with Aeneas scalars lives only in the optional bridge (M8).
- **D2 — Result monad and loops.**
  - `inductive JResult (α) | ok (a : α) | throw (e : JExn) | div`.
  - Loops are emitted as recursive definitions using Lean's `partial_fixpoint`, with an order instance on `JResult` where `div` is bottom.
  - The post-state after a `throw` is **unspecified** in the MVP. This is sound because exception handlers are rejected.
- **D3 — Stepping tactic.**
  - Achates has its own `jstep`/`jstep*`, modeled on Aeneas's `step`: spec lemmas are registered in an attribute database, and the tactic steps through monadic binds.
  - It lives in `AchatesProof`.
- **D4 — Arrays.**
  - `JArray α := { l : List α // l.length ≤ 2147483647 }`.
  - Narrow element types are stored as-is. Loads sign- or zero-extend according to the JVMS.
- **D5 — Frontend.**
  - Use **ASM** rather than SootUp. The frontend is part of what you trust, so prefer a small, auditable lifter over a large framework's transformations.
  - No separate Java IR evaluator in the MVP.
- **D6 — Lean toolchain.**
  - Pin a recent stable Lean release. The core depends only on Lean core.
  - The optional bridge is built at Aeneas's pinned toolchain. If the two differ, CI builds the core at both versions.
- **D7 — Keep proofs off the executable path.** The Lean package is split into two libraries:
  - `AchatesExec`: definitions only.
  - `AchatesProof`: lemmas and tactics.
  - Generated `Funs`, `Bridge` and `Main` import only `AchatesExec`. Generated code contains no theorems and no expensive `decide`/`simp` obligations.
- **D8 — Memoized verification.** Every conformance and differential result is cached under a content hash of everything it depends on (§9.3).
- **D9 — Value format.**
  - Achates defines its own JSON value format (`docs/value-format.md`) for runner inputs and outputs: primitives, arrays, objects, post-states and exception classes.
  - Keep it small and documented, so downstream tools can map their formats onto it.

---

## 4. Repository layout

```
achates/
  PLAN.md
  Makefile                        # t0, quick (T1), deep (T2), proofs, mutate, corpus
  docs/
    decisions.md ir-spec.md ownership.md soundness.md naming.md value-format.md testing.md
    notes/
  frontend/                       # Gradle multi-module, Java 21 (daemon, build cache, config cache)
    ir/         # IR records, JSON (Jackson), schema + version, validator
    lift/       # ASM → unstructured typed IR (explicit checks inserted)
    structure/  # CFG → structured IR (loops with tagged exits, switch, if)
    own/        # ownership / nullness / effect analysis, summaries, manifest
    emit/       # Lean emitter (Types/Consts/Funs/Bridge/Main/templates)
    jvmrun/     # warm NDJSON JVM server (Objenesis + reflection) + heap-shape monitor (§8.1)
    verify/     # profiles, memo cache, golden-driven test selection, budgets
    cli/        # `achates` CLI (picocli)
  generator/                      # random program generator for the supported subset + reducer (§8.2)
  mutation/                       # fault injection into Achates itself (§8.3)
  lean/                           # Lake package "Achates" (Lean core only)
    lean-toolchain  lakefile.toml
    AchatesExec/Java/{Prim,Conv,Array,Obj,Exn,Result}.lean
    AchatesExec/Jdk/{System,Math,Integer,Long,Arrays}.lean
    AchatesExec/Bridge/Json.lean
    AchatesProof/{Spec,BV,Step}.lean
    Conformance/Main.lean
    ProofRegression/*.lean        # proof-friendliness suite (M7)
  bridges/aeneas/                 # optional Lake package at Aeneas's pinned toolchain (M8)
  conformance/                    # Java generators producing JVM ground truth per op
  corpora/                        # committed: pinned regression inputs + expected outputs, shrunk generator finds
  realworld/                      # pinned list of open-source libraries used for evaluation (M6)
  tests/fixtures/java/            # handwritten feature fixtures
  tests/fixtures/expected/        # golden IR + golden Lean + expected accept/reject codes
  verified/                       # committed deep-run (T2) pass records keyed by content hash
  .achates-cache/                 # gitignored: memoized results, cached JVM ground truth
```

---

## 5. Contracts

### 5.1 IR (`docs/ir-spec.md`, schema `achates-ir/0.1`)

**Types:** JVM descriptors (`Z B S C I J`, `[<t>`, `L<class>;`), plus `V` for results.

**Places:**
- `local(name)`
- `field(place, name)`
- `static(class, name)`
- `elem(place, indexExpr)`

**Expressions:**
- `const`, `load(place)`
- `unop`, `binop(op, width)`, `conv(op)`, `cmp(op)`
- `alen(place)`, `new(class)`, `newarray(elemType, len)`
- `call(target, args)`

**Statements:**
- `assign(local, expr)`, `store(place, expr)`, `call`
- `if`, `switch`
- `loop(id, body)`, `break(loopId)`, `continue(loopId)`
- `return(expr?)`, `throw(class)`

**Explicit checks** are separate statements, so the emitter and proofs see them:

| Check | Throws |
|---|---|
| `check.nonnull(place)` | NPE |
| `check.index(arrPlace, idx)` | ArrayIndexOutOfBoundsException |
| `check.divisor(expr)` | ArithmeticException |
| `check.newsize(expr)` | NegativeArraySizeException |

**Metadata:** source lines, debug names, and the method id `pkg.Class#name(desc)`.

```json
{"schema": "achates-ir/0.1", "id": "ex.Limbs#norm()J",
 "params": [{"name": "this", "type": "Lex/Limbs;"}],
 "locals": [{"name": "carry", "type": "J"}, {"name": "i", "type": "I"}, {"name": "d", "type": "J"}],
 "body": {"seq": [
   {"assign": ["carry", {"const": {"J": "0"}}]},
   {"assign": ["i", {"const": {"I": "0"}}]},
   {"loop": {"id": 0, "body": {"seq": [
     {"if": {"cond": {"icmp": ["ge", {"local": "i"}, {"const": {"I": "4"}}]}, "then": {"break": 0}}},
     {"check.index": [{"field": [{"local": "this"}, "w"]}, {"local": "i"}]},
     {"assign": ["d", {"binop": ["ladd", {"load": {"elem": [{"field": [{"local": "this"}, "w"]}, {"local": "i"}]}}, {"local": "carry"}]}]}
   ]}}}
 ]}}
```

### 5.2 Assumption manifest (output of `achates check`)

```json
{"id": "ex.Limbs#add(Lex/Limbs;)V", "lean": "ex.Limbs.add", "status": "ACCEPTED",
 "reads": ["y"], "writes": ["this"], "returns": {"kind": "void", "updated": ["this"]},
 "assumes": ["nonnull(this)", "nonnull(y)", "disjoint(this, y)", "closed_world", "no_stack_overflow", "no_oom"],
 "externals": [], "callees": ["ex.Limbs#norm()J"]}
```

- A rejected method carries `"status": "REJECTED", "reasons": [{"code": ..., "at": ..., "detail": ...}]`.
- `assumes` lists the exact conditions under which the Lean model equals JVM behavior (§11).

### 5.3 Lean output conventions (`docs/naming.md`)

**Modules** are split per package or class:
- `Types.lean` (one `structure` per accepted class)
- `Consts.lean`
- `Funs.lean`
- `JdkExternal_Template.lean` (never overwritten if a user copy exists)
- `Bridge.lean`
- `Main.lean`

**Names:**
- Methods are `Class.method`. Overloads get a descriptor-derived suffix.
- Loops are `Class.method.loop<id>`.

**Signatures:**
- Parameters follow JVM order, with `this` first.
- The return type is `JResult (ret × this' × p₁' × …)`, containing updated values only for **written** parameters.

**Style:**
- Monadic `do`.
- `←` only for fallible steps; `let` for total ones.
- Constants folded by javac appear as literals.

Illustrative target:

```lean
def Limbs.norm.loop0 (this : Limbs) (carry : JLong) (i : JInt) : JResult (Limbs × JLong) := do
  if Java.icmplt i 4#32 then
    let wi ← Java.laload this.w i                     -- AIOOBE on a bad index
    let d  := Java.ladd wi carry                      -- 64-bit wrapping add (BitVec)
    let w' ← Java.lastore this.w i (Java.land d MASK)
    Limbs.norm.loop0 { this with w := w' } (Java.lshr d SHIFT) (Java.iadd i 1#32)
  else
    .ok (this, carry)
partial_fixpoint

def Limbs.norm (this : Limbs) : JResult (JLong × Limbs) := do
  let (this, carry) ← Limbs.norm.loop0 this 0#64 0#32
  ...
```

### 5.4 CLI

```
achates extract      --classpath <dirs|jars> --entry '<Class#method(desc)>'... [--closure] [--unstructured] --out ir.json
achates validate-ir  ir.json
achates check        ir.json --out manifest.json
achates lean         ir.json --manifest manifest.json --out <leanDir> [--split-files]
achates jvm-run      --classpath <...> --method <id> --inputs in.ndjson [--heap-check]   # ground truth
achates run          --lean-exe <exe> --method <id> --inputs in.ndjson                  # extracted model
achates diff         --method <id|all|--affected> --profile smoke|quick|deep
achates conformance  --ops all|<op>|--affected [--jdk] --profile smoke|quick|deep
achates affected     --since <git-rev>
achates gen          --seed <n> --count <k> [--features <set>] [--near-miss] --out <dir>
achates reduce       <failing-program> --out <dir>                                      # shrink a failure
achates mutate       --targets runtime|emitter|checker|all --tier quick|deep --report <md>
achates eval-corpus  --libs realworld/libs.toml --profile quick|deep --report <md>
```

Every result of `diff`, `conformance`, `gen` runs and `eval-corpus` is memoized (D8).

---

## 6. Ownership discipline

This section is a summary. The full spec is written in M3–M4 as `docs/ownership.md`.

**Type classes:**
- **Immutable value classes:** final, with all fields final and of primitive or immutable types, recursively. Instances are Lean values, and sharing them is harmless.
- **Owned mutable types:** arrays, and final classes with mutable fields. The heap they form must be a forest: every object has at most one owner, which is either a local root, a parameter, or exactly one field or array slot of another owned object.
- **Everything else** is rejected with `UNSUPPORTED_TYPE`.

**Access paths:**
- Each reference-typed local is bound to a static path, rooted at a parameter or at a fresh allocation site.
- Symbolic indices are captured when the reference is loaded.
- Locals behave like Rust reborrows.
- If two different paths merge at a join point, the method is rejected with `AMBIGUOUS_PATH`.

**Rules** (each has fixtures):
- **Parameters, including `this`, are borrowed.** A method may read them and mutate them in place, but no reference to them or their interior may escape:
  - storing such a reference into a field, array slot or static is rejected with `ALIAS_STORE`;
  - returning one is rejected with `ALIAS_RETURN`.
- **Fresh allocations may be moved** into a field or array slot, after which the local rebinds to the new path. A fresh allocation may also be returned.
- **Call sites use callee summaries** (reads and writes per parameter path). Arguments whose paths may overlap are allowed only if the callee writes none of them. Otherwise the call is rejected with `ALIAS_ARGS`; for example, `x.mul(x)` is rejected when `mul` writes `this`.
- **Other rejects:**

  | Construct | Code |
  |---|---|
  | `if_acmpeq`/`if_acmpne`, identity `hashCode`, `System.identityHashCode` (comparison with `null` is fine) | `IDENTITY` |
  | monitors, `synchronized` | `MONITOR` |
  | `putstatic` outside `<clinit>` | `MUTABLE_STATIC` |
  | a write through a path rooted in a static | `STATIC_ARRAY_WRITE` |

- **Nullness:**
  - Reference parameters are *assumed* non-null; the manifest records `nonnull(p)`.
  - Fields must be definitely non-null: assigned a non-null value on every constructor path before any read, and never assigned null or a possibly-null value elsewhere.
  - Otherwise the method is rejected with `NULLABLE_FIELD`.
- **Dispatch:**
  - `invokestatic` and `invokespecial` are exact.
  - `invokevirtual` is exact if the method is private or final, if its class is final, or if class-hierarchy analysis over the closed world finds a single target (the manifest then records `closed_world`).
  - Otherwise the call is rejected with `UNRESOLVED_DISPATCH`.
- **Summaries** are computed bottom-up over the call graph's strongly connected components, each iterated to a fixpoint.
- **Constants:** a static final array or object that is never written anywhere in the closed world becomes a Lean constant.
  - Its value is read via reflection after class initialization.
  - This is only allowed if `<clinit>` writes nothing except its own class's static finals; otherwise the method is rejected with `CLINIT_SIDE_EFFECT`.

**Other reason codes:**
- `UNSUPPORTED_INSN:<op>`
- `FLOAT`
- `INVOKEDYNAMIC`
- `EXCEPTION_HANDLER`
- `IRREDUCIBLE_CFG`
- `UNKNOWN_EXTERNAL:<method>` (this also emits a template entry)

---

## 7. Java semantics in Lean

Definitions live in `AchatesExec` and are written over `BitVec`. Lemmas live in `AchatesProof`. The definitions must match the JVMS exactly, and their trust comes from conformance testing (§8).

**Int/long arithmetic:**
- `add`, `sub`, `mul` and `neg` wrap.
- `idiv`/`ldiv`: a divisor of 0 throws ArithmeticException. Otherwise the result truncates toward zero, and `MIN / -1 = MIN`.
- `irem`/`lrem`: a divisor of 0 throws. Otherwise the result has the dividend's sign, and `MIN % -1 = 0`.

**Shifts:**
- Shift counts are masked: the low 5 bits for int, the low 6 bits for long.
- `>>` is arithmetic and `>>>` is logical.

**Conversions:**
- `i2l` sign-extends; `l2i` truncates.
- `i2b` and `i2s` truncate, then sign-extend.
- `i2c` truncates, then zero-extends.

**Comparisons:**
- `lcmp` returns −1, 0 or 1.
- All int comparisons are signed.

**Arrays:**
- A negative length in `newarray` throws NegativeArraySizeException.
- New arrays are zero-initialized.
- A bad index throws ArrayIndexOutOfBoundsException.
- `baload` sign-extends for `byte[]`; a `boolean[]` holds 0/1.
- `bastore` truncates to 8 bits, and masks with `& 1` for `boolean[]`.
- `caload` zero-extends and `saload` sign-extends.

**Fields:**
- Defaults are zero, false and null.
- Access through null throws NPE. This is modeled even though the manifest assumptions make it unreachable.

**Exceptions:**
- `JExn` holds the class name and its superclass chain.
- The JDK exception classes needed are predefined. Application exception classes are taken from class files.

---

## 8. How Achates is tested (`docs/testing.md`)

### 8.1 Oracles: what tells us Achates is wrong

| Property | Oracle |
|---|---|
| Runtime operations match the JVMS | **The JVM, per operation** (conformance): the same operands through the JVM and the Lean definition |
| Extracted model equals the JVM for accepted methods, under manifest assumptions | **The JVM, per method** (differential): the same inputs through the JVM and the compiled Lean model; compare return value, updated parameters and exception class |
| Manifest assumptions and effect summaries are right | **Heap-shape monitor** on the JVM side (below) |
| Generated code is well-formed | **The Lean kernel**: generated code builds, with no `sorry` |
| Models stay proof-friendly | **Proof regression suite** (M7) |
| No unintended output changes | **Golden snapshots** of IR and Lean for fixtures |

**The heap-shape monitor** (`jvm-run --heap-check`) runs on the JVM side of every differential run of an accepted method. After each call it checks four things:
1. The object graph reachable from the arguments and the return value is a forest: no object is reachable by two paths.
2. Nothing reachable from the arguments became reachable from a static.
3. A returned reference is fresh, meaning it was not reachable from the arguments before the call.
4. Parameters that the summary marks as unwritten are deep-equal before and after the call.

Differential testing alone misses latent aliasing. Consider `void f(Obj a, Obj b) { a.arr = b.arr; }`:
- The post-states are equal *as values*, so the differential test passes.
- But a later write through `b` changes `a` on the JVM, and does not change it in the model.
- The monitor flags the sharing directly, so a checker that wrongly accepts `f` is caught.

### 8.2 Test programs

1. **Feature fixtures.**
   - Handwritten, with one feature per file.
   - They grow with every milestone.
   - Every checker rule has an accept fixture and a reject fixture.
2. **Generated programs (`achates gen`).**
   - Random Java programs restricted to the supported subset, in the style of Csmith, with a type-directed input generator for each method.
   - Loops are bounded by construction, so every program terminates.
   - `--near-miss` generates programs that break exactly one ownership rule. Each must be rejected with the right code.
   - A failing program is shrunk by `achates reduce` and pinned as a fixture.
   - The generator reports a histogram of the features it exercised.
3. **Compiler diversity.**
   - Every fixture and generated program is compiled with both javac and ECJ.
   - Both bytecode variants must extract, and both must agree with the JVM.
   - This exercises bytecode shapes that one compiler alone would never produce.
4. **Real-world libraries (M6).**
   - A pinned list of open-source Java libraries rich in the supported subset: bit manipulation, checksums and hashing, codecs, integer arithmetic, crypto primitives.
   - Measured on acceptance rate, rejection reasons and differential agreement.

### 8.3 Test adequacy: are the cheap tests strong enough?

- **Mutation testing of Achates itself (`achates mutate`).**
  - Inject faults into the runtime: a wrong shift mask, missing sign extension, `MIN / -1` handling.
  - Inject faults into the emitter: a dropped bounds check, a swapped tuple order.
  - Inject faults into the checker: a disabled alias rule, a wrong summary merge.
  - Every mutant must be killed. The quick tier should kill nearly all of them; that measurement is what justifies running deep verification rarely.
  - Each surviving mutant becomes a targeted case, unless it is shown to be equivalent to the original.
- **Coverage.**
  - Every supported opcode × operand type appears in at least one fixture.
  - Every reason code is triggered by at least one reject fixture.
  - The generator's feature histogram has no zero bins for supported features.

---

## 9. Verification cost policy

### 9.1 Tiers

| Tier | When | Budget | Contents |
|---|---|---|---|
| **T0** inner loop | While coding | ≤ 60 s | Unit tests of the touched module (tag `fast`); golden snapshots for affected fixtures; `lake build` of changed `AchatesExec` modules; `achates diff --affected --profile smoke` |
| **T1** quick gate | End of each milestone; before merging | ≤ 10 min, **enforced** | All `fast` tests and goldens; `conformance --profile quick`; `diff --profile quick` over all fixtures plus a fixed set of about 50 generated programs, both compilers, heap monitor on; build of `AchatesExec` and generated code |
| **T2** deep | Checkpoints C1/C2, plus focused runs under §9.4 | Hours, unattended | `conformance --profile deep`; generator at scale (about 10k programs, both compilers); near-miss suite; real-world corpora; mutation analysis; proof regression; full builds |

### 9.2 Profiles

- **smoke:** curated edge values plus the pinned regression cases from `corpora/`, at most about 60 inputs per method or operation.
- **quick:** everything in smoke, plus:
  - exhaustive small domains: all `byte`/`short`/`char` operands for unary operations, and shift counts 0–63;
  - 200 random inputs per operation and 100 per method, with a fixed seed.
- **deep:** everything in quick, plus 100k random inputs per operation and at least 5k per method, with varied seeds.

### 9.3 Cost reducers (built in M0–M1)

1. **Memoized results.** Each result is cached under a hash of everything it depends on:
   - class files and generated Lean;
   - the runtime modules used;
   - the input set and profile;
   - the JDK and Lean versions.

   Unchanged work is skipped. A second `make quick` in a row must finish in under 30 s.
2. **Cached ground truth.** JVM outputs are computed once per (class hash, method, inputs). After a Lean-side change, only the Lean side re-runs.
3. **Golden-driven selection.**
   - Regenerate IR and Lean for all fixtures; this takes seconds.
   - Re-diff only the fixtures whose IR or Lean changed, or whose runtime operations changed.
   - `achates affected --since <rev>` prints the selection.
4. **Edge-first inputs.** Large random runs are reserved for T2.
5. **Proofs off the executable path (D7).** Proof builds run only through `make proofs`, and Lake rebuilds them incrementally.
6. **Fast execution:**
   - native executables, never `#eval`;
   - batched inputs;
   - one warm JVM server;
   - parallel across methods and operations.
7. **Fail fast, then pin.** Stop at the first mismatch, shrink the failing case, and add it to `corpora/` or as a fixture.
8. **Enforced budgets.** Over budget means trimming or parallelizing, never raising the budget.

### 9.4 Focused deep runs after C1

A change to a trusted component (the `AchatesExec` runtime, JDK models, checker rules or emitter) triggers `make deep --affected` for that component before merge. Memoization skips everything else.

---

## 10. Milestones

The milestones are vertical slices. Each one widens every layer (lifter, checker, emitter, runtime), and extends both the fixtures **and the generator** to the features it adds.

| Milestone | Scope | Estimate |
|---|---|---|
| M0 | Bootstrap, spikes, test infrastructure | 4 days |
| M1 | Walking skeleton: straight-line int/long, end to end, plus generator v0 | 1.5 weeks |
| M2 | Control flow, loops, recursion, plus ECJ | 2 weeks |
| M3 | Arrays, narrow types, ownership v1, plus heap-shape monitor | 2 weeks |
| M4 | Objects, calls, full ownership checker, plus near-miss generation | 3 weeks |
| M5 | Constants, JDK models, externals | 1.5 weeks |
| **C1** | Checkpoint: first deep verification and mutation analysis | 3 days (mostly unattended) |
| M6 | Real-world corpus evaluation | 1.5 weeks |
| M7 | Proof support and proof regression suite | 1.5 weeks |
| M8 | *Optional:* Aeneas interop bridge | 1 week |
| **C2** | Checkpoint: release candidate v0.1 | 1–2 days |

Total: about 15 weeks, or 14 without M8.

### M0 — Bootstrap, spikes and test infrastructure (4 days)

**Tasks**
1. Create the layout in §4.
   - Gradle with daemon, build cache and configuration cache; JUnit tags `fast`/`deep`.
   - A Lake package with libraries `AchatesExec` and `AchatesProof`, depending on Lean core only.
2. **D1 spike:** implement `iadd`, `ladd`, `ishl`, `lshr`, `lushr`, `i2b`, `l2i` and `idiv` over `BitVec`, with `#eval` checks on edge values and one `bv_decide` proof.
3. **D2 spike:** define `JResult`; define one loop with `partial_fixpoint`; `#eval` it; prove a property by induction.
4. **D3 spike:** write a prototype `jstep` for two hand-written models.
5. **Verification skeleton:** profiles, memo cache, and `make t0`/`quick`/`deep` with timings and budget checks.

**Acceptance (T1, ≤ 5 min)**
```
./gradlew build
cd lean && lake build AchatesExec && lake env lean Spikes/D1.lean
cd .. && make quick          # runs (mostly empty), prints timings, within budget
```

### M1 — Walking skeleton: straight-line int/long, end to end (1.5 weeks)

**Scope:** static methods over `int`/`long`:
- constants and arithmetic, including `idiv`/`irem`/`ldiv`/`lrem` and their exceptions;
- bitwise operations and shifts;
- `i2l`/`l2i`.

No branches yet.

**Tasks**
1. IR subset, JSON, validator.
2. ASM lifter: stack elimination, types from frames, explicit `check.divisor`. Golden IR.
3. `AchatesExec` operations and `JResult`.
4. Value format and bridge for ints.
5. Conformance harness: JVM generator, cached ground truth, profiles.
6. Emitter for straight-line code, the `Main` registry, and golden Lean.
7. `jvm-run` as a warm NDJSON server; `achates run` (batched, native); memoized `achates diff`; `achates affected`.
8. **Generator v0:** random straight-line expressions over int/long parameters and constants, including division.

**Acceptance (T1, ≤ 5 min)**
```
make quick                   # conformance quick + diff quick (fixtures + generated seed set): 0 mismatches
make quick                   # immediately again: ≤ 30 s (memoization works)
achates affected --since HEAD~1
```

### M2 — Control flow, loops and recursion (2 weeks)

**Tasks**
1. **Lifter:** `if<cond>`, `if_icmp<cond>`, `lcmp`, `goto`, `tableswitch`, `lookupswitch`.
2. **Structuring:**
   - dominators and the loop-nesting forest;
   - tagged exits (multi-level break and return);
   - javac and ECJ patterns: short-circuit booleans, ternaries;
   - `IRREDUCIBLE_CFG` rejects.
3. **Emitter:** `if`/`switch`; loop functions (D2); recursion across strongly connected components.
4. **ECJ:** compile fixtures and generated programs with both compilers from now on.
5. **Generator:** branches, bounded loops of every shape, bounded recursion.

**Acceptance (T1, ≤ 8 min):** `make quick` is green for both compilers, and the generated code contains no `sorry`.

### M3 — Arrays, narrow types, ownership v1 (2 weeks)

**Tasks**
1. **IR/lifter:** arrays, including nested and typed loads/stores, and checks `index`/`newsize`/`nonnull`.
2. **`AchatesExec`:** `JArray` and narrow-type semantics, including `boolean[]`. Conformance is exhaustive over `byte`/`short`/`char` operands.
3. **Checker v1 (arrays):**
   - access paths;
   - borrowed parameters with read/write summaries;
   - fresh allocations and moves;
   - `ALIAS_STORE`, `ALIAS_RETURN`, `AMBIGUOUS_PATH`;
   - manifest emission.
4. **Emitter:** written array parameters are returned as updated values.
5. **Heap-shape monitor** (§8.1), enabled in every differential run.
6. **Generator:** arrays as parameters, locals and results.

**Acceptance (T1, ≤ 8 min):** `make quick` is green, including the `own` fast tests, with zero monitor violations.

### M4 — Objects, calls and the full ownership checker (3 weeks)

**Tasks**
1. **Objects:**
   - classes become structures; immutable classes become values;
   - `<init>` becomes `C.new`;
   - fields and field nullness;
   - instance methods.
2. **Calls:**
   - summaries computed per strongly connected component;
   - `ALIAS_ARGS`;
   - dispatch resolution with `closed_world`;
   - `IDENTITY`, `MONITOR`, `MUTABLE_STATIC` and `STATIC_ARRAY_WRITE` rejects.
3. **`docs/ownership.md`** complete, and an accept/reject suite of at least 50 fixtures, covering at least:
   - `x.add(x)`;
   - storing a parameter's array into a field;
   - returning an internal array;
   - a ternary over two parameter paths;
   - `tab[i] = tab[j]`;
   - static array writes;
   - identity comparisons;
   - nullable fields;
   - mutual recursion.
4. **Emitter and bridge** for structures, including tuple returns that contain `this`.
5. **Generator:**
   - final classes, fields, constructors, instance methods and calls;
   - the `--near-miss` mode.

**Acceptance (T1, ≤ 10 min):** `make quick` is green, and every near-miss program in the quick set is rejected with its intended code.

### M5 — Constants, JDK models and externals (1.5 weeks)

**Tasks**
1. `<clinit>` constants via reflection, under the §6 guard, emitted to `Consts.lean` with cheap `decide` length bounds.
2. **JDK models with quick conformance:**
   - `System.arraycopy`, including the overlapping same-array case;
   - `Math.abs`/`min`/`max` for int and long;
   - `Integer`/`Long` `numberOfLeadingZeros`, `bitCount`, `rotateLeft`, `rotateRight`;
   - `Arrays.fill`, `Arrays.copyOf`.

   Unknown calls go to `JdkExternal_Template.lean`, and their callers are rejected.
3. **Generator:** static constant tables and calls to the modeled JDK methods.

**Acceptance (T1, ≤ 10 min):** `make quick` is green.

### C1 — Checkpoint: first deep verification and mutation analysis (3 days, mostly unattended)

1. Tag the trusted components: runtime, JDK models, checker and emitter.
2. `make deep`: deep conformance, the generator at scale with both compilers, the near-miss suite, and a full build.
3. `achates mutate --targets all`: report the kill rate per tier.
   - Target: every mutant killed by T2, and at least 90% by T1.
   - Each survivor is either shown equivalent to the original or turned into a targeted case.
4. For every mismatch or violation: fix it, shrink it, pin it, and re-run. Memoization re-verifies only what changed.

**Exit criteria:**
- `verified/` holds a passing record for every trusted component at its tagged hash.
- The mutation report is committed.

### M6 — Real-world corpus evaluation (1.5 weeks)

**Tasks**
1. Choose three to five open-source Java libraries with substantial code inside the supported subset, pin their versions in `realworld/libs.toml`, and document the selection criteria.
2. Run `achates eval-corpus`. Iterate with the quick profile; results are memoized per method.
3. Run one overnight deep differential pass over all accepted methods.
4. Write `docs/m6_corpus.md`, covering:
   - acceptance rate per library and per package;
   - a reason-code histogram;
   - callee-closure sizes;
   - build times;
   - differential results;
   - a fix-now or out-of-scope decision for each of the top five blockers.

**Acceptance:**
- 0 differential mismatches and 0 monitor violations on accepted methods.
- The report is committed.
- The top blocker is either fixed or documented as out of scope.

### M7 — Proof support and proof regression suite (1.5 weeks)

**Tasks**
1. `AchatesProof`: spec lemmas for every runtime and JDK operation, `jstep`/`jstep*` (D3), and `BitVec` automation hooks.
2. `ProofRegression/`: at least 10 theorems about extracted methods drawn from fixtures, generated programs and the real-world corpus, covering:
   - freedom from exceptions under stated preconditions;
   - loop invariants;
   - functional correctness of small algorithms, such as sum, gcd, popcount and a checksum.
3. `docs/soundness.md` (§11).

Proof builds run through `make proofs` and are excluded from T1 unless proof files or their imports changed.

**Acceptance**
```
make proofs                                   # AchatesProof + ProofRegression, incremental
lake env lean scripts/print_axioms.lean       # only standard axioms (+ bv_decide's, listed separately)
```

### M8 — Optional: Aeneas interop bridge (1 week)

**Tasks**
1. `bridges/aeneas/`: a separate Lake package at Aeneas's pinned toolchain, with lemmas relating:
   - `BitVec` Java scalars to Aeneas scalars;
   - `JArray` to Aeneas `Array`/`Slice`;
   - `JResult` to Aeneas `Result`, via a simulation relation.
2. Demo: one small algorithm written in both Java and Rust inside the bridge's own test fixtures, extracted by Achates and by Aeneas, with one simulation theorem proved.

**Acceptance:** `cd bridges/aeneas && lake build` succeeds with no `sorry`, and the axioms check is clean.

### C2 — Checkpoint: release candidate v0.1 (1–2 days)

1. `make deep`: memoization re-verifies only what changed since C1.
2. Mutation analysis on the changed components.
3. `make proofs`.
4. A deep re-run of real-world methods whose callee closure changed.
5. Tag v0.1.

---

## 11. Soundness statement and trusted base (`docs/soundness.md`)

**Claim.** Take any accepted method `m` with manifest assumptions `A`, and any JVM state that satisfies `A`:
- the arguments are non-null;
- the arguments' owned footprints are pairwise disjoint and unshared;
- any statics that `m` touches are the extracted constants;
- the closed-world dispatch assumption holds;
- no StackOverflowError or OutOfMemoryError occurs.

On such a state, JVM execution of `m` and the generated Lean function agree:
- `m` returns normally with result `r` and updated written parameters **if and only if** the Lean function returns `ok (r, …)` with equal abstracted values.
- `m` throws class `C` **if and only if** the Lean function returns `throw C`. The post-state in this case is unspecified.
- `m` diverges **if and only if** the Lean function returns `div`.

**Trusted:**
- ASM, the lifter, the structurer, the ownership checker and the emitter;
- `AchatesExec` and the JDK models;
- JVM reflection, used for constants;
- the Lean kernel, plus compiled `bv_decide` if it is used.

**Evidence:**

| Evidence | What it covers | When it runs |
|---|---|---|
| Per-operation conformance | Runtime operations | Quick continuously, deep at C1/C2 |
| Differential testing | Fixtures, generated programs (javac and ECJ), real-world corpora | Quick continuously, deep at C1/C2 |
| Heap-shape monitor | Assumptions and summaries | On every differential run |
| Mutation analysis | Strength of the tests | C1/C2 |
| Proof regression suite | Proof-friendliness | M7 onward |

**Planned reduction of the trusted base:** translation validation against a deep IR semantics (M13).

---

## 12. Stretch milestones (after v0.1)

- **M10 — Exceptions with handlers.**
  - `JResult.throw` carries the post-state.
  - try/catch is structured from exception tables, with catch by class hierarchy.
  - Duplicated `finally` blocks are recognized.
- **M11 — Dispatch over closed hierarchies.** Sealed or closed hierarchies become a match on a class tag, emitted as Lean inductives.
- **M12 — Kotlin.**
  - `Intrinsics.checkNotNull*` calls become non-null assumptions.
  - Metadata nullability: `T?` maps to `Option`.
  - `UInt`/`ULong`, data classes and sealed classes are supported.
  - `kotlinc` becomes a third bytecode source in testing.
  - Coroutines stay excluded.
- **M13 — Deep IR semantics and translation validation.**
  - An executable heap-based IR semantics in Lean.
  - Per-method automated proofs that the extracted model equals that semantics under `A`.
  - This removes the emitter and checker from the trusted base.
- **M14 — Further extensions.**
  - Alias-tolerant summaries, so that `x.mul(x)` is accepted.
  - Immutable `String`.
  - Floats (research).
  - An optional Java IR evaluator, if bugs become hard to localize.

---

## 13. Risks and mitigations

| Risk | Mitigation |
|---|---|
| Generator blind spots: it only produces programs in its own style | Compiler diversity; real-world corpora; the generator's feature histogram; shrunk real-world failures become fixtures |
| The heap monitor only checks post-state shape | Combine it with static reject fixtures and the near-miss generator; mutation analysis on checker rules measures what gets through |
| Verification cost creeps up until T1 is slow | Enforced budgets; memoization; golden-driven selection. Second-run speed is part of M1 acceptance |
| Bugs that only large runs find slip through between checkpoints | Edge-first profiles; pinned regressions; focused deep runs (§9.4); C1/C2; mutation kill rates show whether T1 is strong enough |
| The checker is too strict for real code | M6 drives the fixes; alias-tolerant summaries come in M14. Never relax a rule without a fixture and a `docs/ownership.md` update |
| `BitVec` ergonomics for proofs | D1/D3 spikes; `jstep` plus `bv_decide`; revisit at M7 using the proof regression suite as evidence |
| Lean versions differ between the core and the Aeneas bridge | Keep the core Lean-core-only so it builds on both; the bridge is a separate package |
| Extracted models execute too slowly | Native executables; batching; `@[csimp]`-proved fast paths |
| JVMS corner cases | Exhaustive small domains and curated edge values in every profile; every mismatch becomes a pinned case |

---

## 14. Open questions (answer in `docs/decisions.md` as they are resolved)

1. Do `BitVec`-based operations with `partial_fixpoint` loops give acceptable proof ergonomics? (D1–D3; revisit at M7.)
2. Is `jstep` plus `bv_decide` enough automation for the proof regression suite?
3. Which rejection reasons dominate on real-world code, and are any of them fundamental? (M6)
4. How much does the heap monitor catch that differential testing misses? (Report at C1.)
5. How large must the quick generated set be to kill at least 90% of mutants? (C1)
