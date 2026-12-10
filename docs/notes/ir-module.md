# `frontend/ir` and `bin/achates` (M1-T1b)

## What is where

- `achates.ir.Ir`: the records (sealed `Method`, `Stmt`, `Expr`; enums `Type`, `BinOp`, `UnOp`, `ConvOp` carry the operand and result types of `docs/ir-spec.md` 3.2.1 once, and the validator reads them). A record is only ever built from a document that passed the validator, so `IrReader.read` throws `IrException` (with every error) for anything else.
- `JsonTree`: the JSON text as a tree, read with Jackson's *streaming* parser (`jackson-core`, version pinned in `gradle/libs.versions.toml`; `jackson-databind` is test-only). Not the object mapper, because V-SYN-1 needs the raw token.
- `IrValidator`: V-SYN-1 to V-RSN-3, all 27 rules, one pass that reports every violation with `<rule> <method id> <pointer>: <text>`. A document of another schema string stops at V-DOC-1; text that is not JSON gives one V-SYN-1.
- `IrWriter`: the canonical bytes of section 9. `IrReader` and `IrWriter` round-trip the ten examples of section 11 to identical bytes.
- `achates-ir-0.1.schema.json` (resource): the shape rules for other tools.
- `achates validate-ir <ir.json>`: exit 0 valid (one line on stdout), 1 invalid (every error on stderr), 2 unreadable file.
- `bin/achates`: launcher (see below).

## Decisions

- **The schema is not what the validator runs.** PLAN/M1-T1b say "the schema plus the semantic rules". A JSON Schema library is not among the D0 pins, and a schema failure carries no rule id or method id. So the shape rules are coded in `IrValidator` next to the semantic ones, and the schema is a published statement of them. `InvalidDocumentsTest.theSchemaRejectsEveryViolationOfTheShapeRules` ties the two: every invalid file of a shape rule (V-SYN-2, -3, V-KIND-1, V-DOC-1, V-CMP-1, V-METH-1, V-TYP-1, V-FLAG-1, V-ID-1, V-RSN-1, V-RSN-3) is rejected by the schema, through `MiniSchema` (test code: only the keywords the schema uses; an unknown keyword is an error), and `SpecExamplesTest` has the schema accept all ten examples.
- **Test files follow from the spec.** `src/test/resources/ir/valid/*.json` are the `<!-- example: valid/NAME -->` blocks of section 11. `invalid/<rule>--<example>--<n>.json` is the n-th patch of the rule in the table of section 10, applied to its example, plus the byte-level V-SYN-1 cases and a few shape cases built in `SpecDoc`. The tests read the spec and fail when a file differs; `./gradlew :frontend:ir:test -Pregenerate` rewrites the files (review the diff). 44 patches, 27 rules, each rule has at least one file.
- **Independent check.** `ReviewedDocumentsTest` reads the eight documents the M1-T1a reviewer wrote (`tests/fixtures/review/M1-T1a/expected/*.ir.json`, from javac output, with temporaries, slot reuse, odd names and refusals): all valid and canonical under this code.

## What Jackson does that V-SYN-1 forbids (checked, handled in `JsonTree`)

- Reading bytes, it detects UTF-16/UTF-32 and skips a UTF-8 byte-order mark. `JsonTree` decodes the bytes itself (strict UTF-8, BOM refused) and gives Jackson a `String`.
- `-0` is an integer token. Refused by text.
- `\ud800` alone in a string is accepted. Refused (a lone surrogate cannot be written in UTF-8, and a method id must be scalar values). `IrWriter` refuses it too since M3-R2 (finding 3): `IllegalArgumentException`, not `?`.
- Not a problem with the defaults: duplicate members (`STRICT_DUPLICATE_DETECTION` on), leading zeros, `NaN`, trailing commas, comments, trailing tokens (checked with one more `nextToken()`).

## Points where the spec was silent, and what the code does (for the next edit of `docs/ir-spec.md`)

- Empty class-name parts (`p..A`) are refused (2.2 says only that a part contains no banned character); the descriptor's array depth is capped at 255 (JVMS §4.3.3).
- `line` without `at` in a reason is accepted (section 7 says it is absent then; no rule of section 10 checks it).
- A reason without `at` and with `line` is not a V-RSN rule either. Both could be a rule in the next schema version.
- `V-DOC-2` ordering errors name the method whose id is out of order, not `-`.
- A `conv` with a reserved `op` (`i2b`, `i2s`, `i2c`) is V-KIND-1; any other unknown `op` is V-TYPE-1 ("not an operation of its class").
- A method with `refused` and also some lifted members is V-METH-1, and only its `refused` part is checked further.

## `bin/achates`

`bin/achates` finds the checkout from its own path (symlinks resolved), so it works from any directory. It runs `frontend/cli/build/install/achates/bin/achates`. Before that it checks whether any `src/`, `*.kts`, `*.toml` or `*.properties` file under `frontend/`, `generator/`, `build-logic/`, `gradle/` or the root build files is newer than `frontend/cli/build/install/achates/.built`; if so (or if nothing is built) it runs `./gradlew -q :frontend:cli:installDist` with its output on stderr, under a `flock` on `build/.achates-launcher.lock`, and touches `.built`. `ACHATES_NO_REBUILD=1` skips the check. Cost: about 0.2 s when up to date, 3 to 13 s after a change.

## M2-T1b: control flow, calls and outlines (branch `M2-T1a`, builder)

`frontend/ir` now reads, writes and validates everything `docs/ir-spec.md` has for M2 (sections 3.2.2, 3.3, 3.5, 9, 10, 10a, 11).

### The model, and why `Stmt` is not the whole statement type

- `Ir.Code` is a statement of a body: `Stmt` (assign, check.divisor, return: M1's three) and `CallStmt`, `AssignCall`, `If`, `Switch`, `Loop`, `Block`, `Break`, `Continue`, `Outlined`. `Ir.Cond`/`Ir.Cmp` (the `cond` of an `If`, not an expression), `Ir.Call` (a call node, not an expression), `Ir.Case`, `Ir.Outline`, `Ir.CmpOp` (with `negate()`), and `lcmp` as a `BinOp` constant.
- **`Ir.Stmt` stays a sealed interface of the three M1 records, on purpose.** The emitter (`LeanEmitter.statement`) and the lifter's tests switch over `Ir.Stmt` and `Ir.Expr` without a `default`, and `frontend/emit` and `frontend/lift` are trusted paths. A fourth `Stmt` or `Expr` would not compile there, so the new statements are `Code` but not `Stmt`, a call is not an `Expr` and a condition is not an `Expr`. `Lifted` has `code()` (every statement) and `outlines()`, a six-argument constructor for a straight-line body (what M1 code calls), and `body()`, which returns `List<Stmt>` and throws `IllegalStateException` (naming `code()`) for a method that has anything else: a trusted component that has not been taught control flow fails loudly instead of ignoring it. M2-T3b moves the emitter to `code()`; then `Stmt` can be folded into `Code` by a builder session (nothing outside `frontend/ir` needs to change but the switches themselves).
- `BinOp.lcmp` is a new constant, which breaks four exhaustive `switch`es outside `frontend/ir`: `IrInterp.binop` in the tests of `frontend/lift` and of `frontend/emit`, `Lift.symbol` in the tests of `frontend/lift`, and `Drive.java` of the M1-T2 reviewer's set (`symbol` and the evaluator). The lines to add are in `docs/notes/ir-lcmp-switches.diff` (`git apply` it; the paths belong to the trusted builder and the reviewer). With them `make t0` is green and `make gate` fails only at `review fixtures: M1-T1a`.

### Reader, writer, schema

- `IrReader` reads statements recursively (at most 32 levels for a document that passed V-NEST-1, and 256 levels of text). `Lifted.outlines` is empty when the member is absent.
- `IrWriter`: section 9, rule 5. An `if`, `switch`, `loop` or `block` is an expanded object with its non-empty statement arrays expanded, each `case` an expanded object, an outline an expanded object; every other statement, a `cond`, a `selector`, a `keys` array and a call are compact. Expressions, conditions and call nodes are written without recursion, as before (a tree of any depth in memory); statements are written recursively (a tree of statements that was not validated can overflow the stack; the lifter and the structurer produce at most 32 levels).
- `achates-ir-0.1.schema.json` has the new statements, `cond`, `callNode`, `case`, `outline`, `lcmp`, and the reasons `UNKNOWN_EXTERNAL` and `IRREDUCIBLE_CFG`; `MiniSchema` (test) accepts every example and rejects every violation of a shape rule (`V-RSN-4` joined `SHAPE_RULES`).

### Validator

- Two passes over a lifted method. **The first** walks `body` and then each outline, in the order of the text (the order of V-LBL-1 and V-LOC-1), once, and checks everything that does not depend on the path: members (V-SYN-2, V-SYN-3), kinds, types, V-COND-1, V-SWITCH-1, V-CALL-1, V-CALL-2, V-LBL-1, V-NEST-1, V-OUT-1 (the list, the ids, how often an outline is run), V-LOC-1, V-DIV-1 (the check is an earlier statement of the same array; "writes" follows blocks and outlines and is memoized per statement), V-BOOL-1, V-SYN-4 (a). **The second (`Flow`)** runs `body` in the order of execution, an `outlined` statement as its outline's body in its place and once: the set of locals assigned on every path (V-USE-2), the labels in scope (V-LBL-2), a statement after one that cannot complete and a body that can (V-BODY-1), an outline that `body` does not reach (V-OUT-1). `null` is the `⊤` of section 4.
- **Bounds.** The first pass recurses to the nesting of the statements of one body or outline (the text is at most 256 levels, so at most 128 levels of statements), once per outline. The second pass (`Flow`) and the walk of "writes" follow a chain of outlines, which no nesting bounds: V-SYN-3 allows 65,536 outlines of up to 32 levels, 2,031,616 levels of statements, so both keep their items on a stack of their own (`Work` in `Flow`, `Writing` in `LiftedCheck.writes`) and the validator runs on the caller's thread, with no thread of its own and no catch of `StackOverflowError` (M3-R2, finding 1: the first version ran on a 256 MiB thread and reported V-NEST-1 for a valid chain of 1.0 million levels). Expressions are not walked recursively until their depth has been counted (V-SYN-4 (a)), as in M1. The tests run the validator on a 256 KiB stack (`OutlineChainTest`, `DepthTest`); `docs/notes/ir-m3-r2-fix.md` has the design and the costs.
- Reasons: `UNKNOWN_EXTERNAL` and `IRREDUCIBLE_CFG` (V-RSN-3), and V-RSN-4 for their `at` and the `detail` of the first being a method id.
- Where the spec was silent or two places of it differ, and what the code does (for the next edit of `docs/ir-spec.md`):
  - **V-SYN-4 and a call.** The table says "each argument of a call has depth at most 64"; 3.4 says a call is 1 plus the deepest argument and that a statement is at most 64 deep, and 3.5 builds the deepest document from an argument of depth 63. The code follows 3.4: the error is at the call node (`/body/i` for a call statement, `/body/i/value` for an assign) when the call is deeper than 64, i.e. an argument deeper than 63.
  - **V-ID-1 or V-CALL-1 for a `target` that is not a method id**: V-CALL-1 (the requirement of V-CALL-1 says "a `target` that is a method id").
  - **An outline with an empty `body`** (3.5 says non-empty, no rule says which): V-OUT-1.
  - **V-NEST-1** is reported once for a nest, at the first statement of level 33 (not at every statement under it).
  - **V-BOOL-1 (c)** applies to the first statements of `body` only: the copy statement of a `Z` parameter anywhere else, or a statement at one of those positions that is not an `assign` (an `if`, say), is V-BOOL-1.
  - A reason of a refused method may carry `line` without `at` (unchanged from M1).
  - A cascade is not suppressed except for a too deep expression: an unresolvable `outlined` target also makes the outline's `assign`s look unreached (V-USE-2 follows V-OUT-1). Tests match on the rule.

### Tests

- `SpecDoc` reads the examples `[a-z0-9-]+` (the `m2-…` ones) and the rules of 10 and 10a (the second table of 10a repeats rule ids of 10; the patches of one rule are numbered across both). 82 patches (44 + 38), 38 rules (28 + 10); V-SYN-1, V-SYN-4 and V-NEST-1 have files made by the test. `-Pregenerate` rewrites `src/test/resources/ir/{valid,invalid}`.
- `ControlFlowTest`: depth of `cmp`, selector and call at the bound; 31 and 32 levels of `if`, in `body` and in an outline, and of `switch` cases; the deepest valid document (197 levels of JSON, built from records and written); chains of outlines (up to 65,536); one `outlined` per outline, cycles and detached outlines; what holds on every path (`if`, `switch`, `break` out of a loop and a block); labels, also across an outline; V-DIV-1 across arrays and through outlines; `Z` parameters under control flow; a `cmp` and a call where an expression stands; recursion; a call of a refused method; keys at the extremes; the reasons of M2; the model (`body()` fails loudly, `negate`, every node kind written and read back).
- `GoldenDocumentsTest`: the 68 goldens under `tests/fixtures/expected/ir` validate and write back to the same bytes.
- `achates validate-ir` is the validator; two tests in `ValidateIrCommandTest`.
- **Differential run** (not in the build; scratch, `/tmp`): the validator of `docs/notes/ir-spec-check-m2/` (a literal reading of 10 and 10a over JSON maps) and this one on 300,000 documents made by mutating the 18 examples (four seeds) (a value replaced by another subtree or a word of a pool, a member or element deleted, an element duplicated or swapped, one or two mutations each), on the 124,000 of them where neither reports a shape or declaration error (V-SYN-2, V-KIND-1, V-SIG-1, V-USE-1, …): 99.98% give the same set of semantic rules (V-USE-2, V-LBL-1/2, V-BODY-1, V-OUT-1, V-DIV-1, V-SWITCH-1, V-CALL-1/2, V-COND-1, V-TYPE-1/2, V-ASG-1, V-RET-1, V-BOOL-1, V-LOC-1); the few others are the empty outline body (this one reports it) and cascades of one mutated outline.
