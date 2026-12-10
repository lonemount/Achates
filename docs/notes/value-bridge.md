# The Lean side of the value format, checked (M1-T4b)

What was inspected before `lean/AchatesExec/Bridge/Json.lean` was written, and what was run against it afterwards. Everything ran in the agent image: Lean v4.34.1 (D0), JDK Temurin 21.0.12.1+1. The scratch programs are committed next to this file, in `docs/notes/value-bridge/`, and run outside the repository and the gate:

| File | What it is |
|---|---|
| `vecrun/Main.lean`, `vecrun/lakefile.toml` | a Lake package that `require`s `Achates` by path (set the path in the lakefile) and builds `vecrun`: the vector check, the fuzz verdicts, the integer and outcome round trips, a stdin probe |
| `Fuzz.java` | generates fuzz cases and gives the verdict of the **Java codec** (`achates.value.ValueCodec`, from `frontend/value/build/classes/java/main`) on a case file |
| `mutate.py` | the 84 one-line mutants of `Json.lean`: each is built in a scratch copy of `lean/` with `lake build AchatesProof.Bridge` |

## What was read

- `docs/value-format.md` in full (sections 1, 3, 6–9, 11), the Java codec (`ValueCodec`, `Json`, `Outcome`, `ErrorCode`) and its `VectorTest`, and all 183 lines of `tests/values/achates-value-0.1.ndjson`. The Lean reader follows the Java codec's *order* of checks where the format leaves it open (the vectors pin several): a JSON error is found left to right and a duplicate member at the second occurrence once its value has been read; then `version`, `unknown-member`, `missing-member`, the outcome kind, the arity, then the values from left to right. One point the format's prose leaves open: section 9 lists `arity` among the value errors and the Java codec checks it before any value. The vectors do not tell the two apart (no vector has a wrong arity and a bad value together); the reader follows the codec, and `AchatesProof/Bridge.lean` pins it (`args:["x",2147483648]` for `(I)` is `arity`).
- `docs/decisions.md` D1, D7, D9, D10, D11 and `M1-plan` item 1; `AchatesExec/Java/{Exn,Result,Prim,Bool}.lean`.

## Lean facts found while writing it

- **`String.toNat?` is not a digit parser.** `"1_000".toNat?` is `some 1000` (underscore separators), so a reader built on it would read the long `"1_000"` as 1000. The reader converts from the digits itself (`natOfDigits`) after its own canonical-form test: `"1_000"` is `number-format`, and `1_000` as a JSON number is `syntax` (not the JSON grammar).
- **`BitVec.ofInt` wraps.** `(BitVec.ofInt 32 2147483648).toInt` is `-2147483648`. `intOfInteger` and `longOfInteger` test the range first; `AchatesProof/Bridge.lean` proves `v.toInt = i` for every value they return (`intOfInteger_toInt`, `longOfInteger_toInt`: `BitVec.toInt_ofInt` and `Int.bmod` unfolded, then `omega`; axioms `propext`, `Quot.sound`) and that every in-range integer is read.
- **`Char.ofNat` of a surrogate is NUL**, not U+FFFD (`Char.ofNat 0xD800` is `'\x00'`), so `\ud800` needs its own case (`escapeChar`).
- **Mutual structural recursion on a `Nat` fuel** works (`value`, `members`, `items` decrease the fuel at each call), and the functions are total with no `partial`. The fuel is 4 per character of the line: a call chain consumes at least one character per two calls, so it is never what ends a parse.
- **`Except` has no `BEq`** (the guards compare `OK <line>` or `ERR <id>` strings), and `syntax` is a keyword (the error constructor is `syntaxError`; a helper named `show` failed the same way in a probe).
- **Lean raw strings** (`r#"…"#`) hold the JSON of the guards without escaping the quotes.
- **`IO.FS.Stream.getLine`** (stdin) keeps the `\n`, and a `\r` before it; a last line with no `\n` is returned without one; end of input is the empty string (so a blank line, which is `"\n"`, is distinguishable). **Invalid UTF-8 is replaced**: the bytes `ff` and `c3 28` arrive as U+FFFD (`ef bf bd`), and a NUL byte arrives as a NUL. The replacement can only make a line less valid: outside a string U+FFFD is an unexpected character (`syntax`), and inside one it is a non-ASCII character, which no valid line has in any string (a class name, a long, a member name, the version). Probe: `vecrun echo` on a file of otherwise valid `(I)I` lines with those bytes in an argument, and a blank line. So the generated `Main` (M1-T6) strips the `\n` itself and gets `syntax`, never a value, for a byte string that is not UTF-8.
- **`Lean.Json` is not used** by the bridge, and the vector runner reads the vector file with it on purpose, so that the file is not read by the reader it tests.

## Runs

### The vectors

`vecrun vectors tests/values/achates-value-0.1.ndjson`: 183 lines, 0 mismatches (every valid line written back as its `canonical` or as itself, every invalid line refused with its `error` id; `unsupported-type` while the signature is read).

### Differential fuzz against the Java codec: 1,100,000 lines

`Fuzz.java gen` mutates lines (delete, insert, replace, swap, truncate, duplicate a slice, inject a token from a list of hard cases such as `-0`, `01`, `1e3`, `"\ud800"`, `"\uFF11"`, wrap in whitespace) from two pools: the 183 vector lines and lines generated from random signatures and values (edge-biased, all outcome kinds); a fifth are left unmutated. `gen2` respells *valid* lines (random whitespace, member order shuffled, every ASCII string character randomly written as `\u00xx` in either case, `\/`) and mutates a quarter of them, so the accept path and the canonical output are the bulk of the run (62 % of its lines are accepted). Both codecs print `OK <canonical line>` or `ERR <id>` per line.

| Set | Lines | Accepted | Differences (as committed) | Differences (Java codec's hex digits made ASCII, below) |
|---|---|---|---|---|
| `gen`, seed 1 | 200,000 | 39,722 | 0 | 0 |
| `gen2`, seeds 11, 12, 13 | 3 × 300,000 | 184,901, 184,809, 185,176 | 132, 127, 129 | 0, 0, 0 |

The Lean side reads 200,000 lines in 1.5 s. Every one of the 388 differences of `gen2` is a line whose `\u` escape has a non-ASCII digit in it (`\u００３１` with fullwidth digits, `\u٠٠31` with Arabic-Indic ones): **the Java codec accepts them and the Lean reader refuses them**. `Json.string()` tests the digits with `Character.digit(c, 16)`, which accepts any Unicode decimal digit, so `{"v":"achates-value/0.1","args":["\u００３１"]}` is a valid line for `(J)J` whose value is `"1"`, although it is not JSON (RFC 8259: `HEXDIG` is ASCII) and section 9 says "numbers have the JSON grammar and no more" and strings are read "as JSON says". It is a bug of `frontend/value`, which is not a path of this role, and it is filed under "Findings" in `STATUS.md`; it cannot change a verdict on a line the harness writes (they are canonical). To check that it is the *only* difference, a scratch copy of `Json.java` with an ASCII hex test (a patched copy under a temporary directory, not the repository) gives 0 differences on all four sets.

Hand-picked cases (`edge.tsv`, `edge2.tsv`; 18 and 33 lines), in both codecs:

- surrogate escapes as member names: `{"\ud800":1,"\ud801":2,…}` is `duplicate-member` here and `unknown-member` in Java (both reject), as is the same with two different emoji pairs. **The second known difference**: a Lean `Char` cannot be a surrogate, so the reader reads every surrogate escape as U+FFFD and two different ones are equal. No string of a valid line holds a non-ASCII character, so this only changes which id a line that is refused anyway gets. It is in the module documentation and in decision M1-T4b item 6.
- whitespace outside strings other than space, tab and carriage return (`\n`, `\x0b`, `\x0c`, `\u0085`, no-break space): `syntax` in both. Raw controls in a string (`\x00`, `\x01`, `\x1f`, tab): `syntax` in both. `\x7f` is allowed.
- the nesting boundary: 32 arrays inside `args` are read, the 33rd is `syntax`, in both.
- `1.`, `1e`, `1e+`, `.5`, `[-]`, `trux`, `[1:2]`, `[1/2]`: `syntax` in both; a duplicate member followed by a syntax error in its value is `syntax`, and a duplicate followed by junk is `duplicate-member`, in both.
- `\b \f \n \r \t \/ \" \\` in a class name are decoded (a class name holding one is `bad-class-name`); `\u0041b\u0063` is `Abc` and is written back as `Abc`.

### Round trips at scale (Lean only, from first principles)

- `vecrun ints 2000000 7`: 4,656,313 values (every int within 2^17 of 0, of `MIN` and of `MAX`; ±2^e + {−2…2} for every e, as int where it fits and as long; two million random ints and two million random longs). Each is written by `encodeInput`, compared with a **decimal text produced by repeated division, not by `toString`** (so `Int.repr` is not trusted), read back, and compared. 0 failures, 17 s.
- `vecrun outcomes 2000000 9`: 2,000,000 random outcomes (every kind, random signature types, class names of one to three random segments over `abcXYZ_$019`): `decodeOutcome (encodeOutcome o) = o` and the bytes of the second writing equal the first. 0 failures, 13 s. (The first run failed on a generator bug of mine: the no-leading-digit rule landed on the last character of a reversed segment. The bridge was right to refuse those names.)

### Very long and malformed lines

`vecrun echo`, on lines of 1,000,000 elements, characters or nesting levels: a flat array of 1,000,000 ints is read (and refused for its arity) in 175 ms with no stack problem; a 1,000,000-character string in 42 ms; 1,000,000 nested `[` are `syntax` at depth 33 in 45 ms. **A 1,000,000-digit number took minutes**: `natOfDigits` on a growing `Nat` is quadratic (100,000 digits: 2.9 s). It was found here, before any caller saw it, and fixed in the reader: a canonical integer of more than 20 characters is `range` without being converted (`maxIntegerChars`; `-9223372036854775808`, the longest spelling of any `int` or `long`, has 20, and a longer canonical integer has at least 20 digits and a magnitude of at least 10^19, which is more than 2^63). The same line is now 109 ms, and `AchatesProof/Bridge.lean` has guards with 100,000 digits (converted, each would take seconds; a first version had 1,000,000, which made every build of the mutants slow, since `#guard` runs in the interpreter) and at the 20-character boundary (`-9223372036854775809`, `10000000000000000000`, and a 21-character string of zeros and ones).

## The mutants

84 one-line mutants of `Json.lean` (`mutate.py`; the list is in the script). Each was built alone in a scratch copy of `lean/` with `lake build AchatesProof.Bridge`. "Killed" means the build fails on a guard or theorem of `AchatesProof/Bridge.lean`. The first version of the guards let 15 of the first 70 survive; each survivor was either a hole in the guards (closed by a guard) or an equivalent mutant (below). The table is of the final guards.

**82 killed, 2 survived, 0 do not compile** (the run of the final files: `AchatesProof/Bridge.lean` and `Json.lean` as committed).

Killed (in the order of `mutate.py`): `ws-accepts-newline`, `ws-rejects-tab`, `isDigit-excludes-9`, `isDigit-includes-colon`, `maxDepth-33`, `maxDepth-31`, `depth-le`, `no-dup-check`, `int-upper-2^31`, `int-lower-minus1`, `int-upper-excl`, `int-lower-excl`, `int-no-range-check`, `long-upper+1`, `long-lower-1`, `long-no-range-check`, `canon-leading-zero`, `canon-minus-zero`, `canon-empty-digits`, `canon-plus`, `write-long-unquoted`, `write-int-unsigned`, `write-long-unsigned`, `write-bool-swapped`, `version-any-string`, `version-not-required`, `members-unchecked`, `int-from-string`, `long-from-number`, `bool-from-number`, `timeout-false-ok`, `post-beside-non-ok-allowed`, `class-allow-slash`, `class-digit-start`, `class-lower-only`, `class-allow-empty-seg`, `surrogate-to-nul`, `hex-lower-only`, `hex-upper-only`, `hex-g`, `string-allows-control`, `escape-slash-missing`, `escape-b-wrong`, `escape-unknown-ok`, `encode-throw-unchecked`, `encode-div-false`, `encode-timeout-as-div`, `ofResult-div-as-throw`, `ofResult-throw-as-div`, `ofResult-ok-drops-value`, `arity-precheck-off`, `number-frac-empty-ok`, `number-leading-zeros`, `literal-prefix-any`, `trailing-junk-ok`, `input-ignores-version`, `outcome-ignores-version`, `codec-int-ty-long`, `params-order-reversed`, `version-string`, `errorid-range-typo`, `errorid-all-missing`, `failcode-unknown-crash`, `void-ok-any`, `ok-before-post-missing`, `kinds-two-ok`, `kinds-none-ok`, `throw-not-string-ok`, `fail-not-string-ok`, `post-not-array-ok`, `post-read-before-ok-value`, `args-not-array-ok`, `args-missing-ok`, `ofDescriptors-skips-bad`, `encodeInput-no-version`, `writeVals-no-comma`, `ok-post-nonempty`, `mismatch-isnt-error`, `numberformat-is-range`, `dup-check-on-value-before`, `items-not-reversed`, `string-not-reversed`.

Survived: `number-leading-plus`, `members-not-reversed` (equivalent, below).

**Equivalent mutants** (they change no verdict, so no guard can kill them):

- `number-leading-plus`: `Json.number` accepts a leading `+`, but `value` only calls it for `-` or a digit, so the branch is unreachable.
- `members-not-reversed`: the members of an object are kept in reverse text order. Only which unknown member the *message* names (the first in text order) changes; the verdict and the id do not.

Mutants that found holes in the first guards, for the record: `isDigit` accepting `:` (with it `[1:2]` was read as 202, a value out of no input), the nesting boundary (`maxDepth` 31, 33, `≤`), hex letters in escapes (lower and upper case, and `g`), a raw control character in a string, each escape letter (`\b`, `\/` and the others are observable only through a class name: `a\bc` read as `abc` would be a valid `throw`), `1.`, `trux` (a literal read as a prefix), the order of the parameters in the typed layer (homogeneous parameter lists could not see it), and a duplicate detected before the value that follows is read.

## What `lake build AchatesProof` and the gate do with it

- `AchatesExec` imports `Init` only with the new module (`AchatesProof/ExecImports.lean` walks the imports in the build); `scripts/exec-keywords.sh` is clean (also in comments); `tests/fixtures/review/M0-T3b/run.sh .` (root imports every module) passes with six modules.
- `AchatesProof/Bridge.lean` builds in about 1.5 s. The build of `AchatesProof` is not a gate step until M1-T6b; M1-T5b puts the vector file in the gate through the same functions.

## Left for other tasks

- **Java codec** (`frontend/value`): ASCII-only hex digits in `\u` escapes, a vector for it (`STATUS.md` "Findings"). `docs/value-format.md` could say in section 9 that the digits of a `\u` escape are `[0-9a-fA-F]` and that arity is found before the values.
- **M1-T6** (the registry): strip the `\n` from `getLine`; report the `Except` error of `respond` on stderr and exit non-zero (there is no `fail` code for a bad input line); write `Bridge.respond` with the parameter product type for the method's descriptor.
- **M1-T5b**: the vector mode uses `Ty.ofDescriptors` for the `sig` and `post` members, and reads `out` lines with `decodeOutcome`. `vecrun/Main.lean` has a 30-line version of it.
