# Review set M12-F1: the `rule:` tokens of the translation-validation fixtures

Reviewer set for M12-F1 (`plan/M12-tasks.md`, "M12-F1"). Verdict and rounds: `docs/reviews/M12-F1.md`.

## The property

`docs/fixture-format.md` 3.3: "`rule:<name>` is a token from the rule list of `docs/ownership.md`"; "an `ownership-rule` accept names the
rule it exercises ...; a reject names the rule its reason code breaks, or the rule whose refusal gives the code by its paragraph in
`docs/ownership.md` 6". The coverage rule counts a token as `rule:<name>@accept` or `@reject` by the verdict of the part that carries it
(`docs/testing.md` section 9). So, for every `rule:` token of the forty `Tv*` fixtures (`tests/fixtures/java/spec/Tv*.java`, javac and
ECJ; `tests/fixtures/kotlin/spec/Tv*.kt`, kotlinc):

| Check | What it requires | Read from |
|---|---|---|
| (a) | the name is a token of the rule table of `docs/ownership.md` section 6 | the document, at run time |
| (b) | on a `REJECT` part, the rule's reject codes (its "Rejects (code)" cell and its paragraphs in section 6) include a reason code of the part | the document and the header |
| (c) | on the `ACCEPT` parts, for each compiler of the header, a judged method of those parts shows the shape of the rule's "Accepts" cell | the goldens: IR, manifest, evidence result |

The shapes of (c), for the rules whose accept is a fact of the IR or the manifest (others are checked by (a) only):

| Rule | "Accepts" (the table) | What a judged method must show |
|---|---|---|
| `type-classes` | arrays, value classes and owned classes, final or leaf, as the type of a parameter, `this`, a result, a local or a field | a parameter (not a default-argument marker), result or local of an array or class type |
| `call-sites` | arguments that may overlap ...; arguments of a value class; a fresh array and a parameter in one call | a `call` with a reference argument (as `tests/fixtures/review/M8-F1`) |
| `dispatch` | a call resolved exactly, or by class-hierarchy analysis | a `call` with `dispatch` `exact` or `cha` |
| `statics` | a scalar or table read of an extracted constant | a `static` place |
| `params-borrowed` | a parameter's arrays and objects, `this` included, read and written in place | a reference parameter in the manifest's `reads` or `writes` |
| `fresh-allocations` | a fresh array or object ... | a `new`, `newarray` or `multianewarray` |
| `nonnull-params` | an unflagged parameter under `nonnull(p)`; null/`M` at a flagged parameter boundary | a reference parameter |
| `null-elements` | a fresh array of every dimension; one-path `M` tested/refined, or null/`M` at a nullable boundary | a `multianewarray`, a `nullcmp` or a nullable parameter |

(c) is judged per fixture, not per part: a file part's token is inherited by every method part, and the older fixtures (and M8-F1's set)
count it so. (a) and (b) are judged per part.

Twelve controls (older fixtures whose every token passes; between them every shape of (c) under javac, ECJ and kotlinc, and (b) for five
rules) must pass, and five plants (a control's `covers:` replaced by `rule:merge-points`, `rule:call-sites` on an `UNKNOWN_EXTERNAL` reject,
and `rule:type-classes`, `rule:statics`, `rule:dispatch` where the goldens have no such shape) must be caught, so the check can neither pass
nor fail everything.

## Round 1 (on `d776488e5`): seven failing lines, six findings

| Finding | Line | Token | Check | Repair (test writer) |
|---|---|---|---|---|
| F1 | `java/spec/TvConstants.java:8`, `kotlin/spec/TvConstants.kt:8` | `rule:constants-clinit` | (a) | `rule:statics` (its accept: "a scalar or table read of an extracted constant") |
| F2 | `java/spec/TvNearAliasPair.java:8` | `rule:disjoint` (an assumption word) | (a) | `rule:params-borrowed`, or drop it |
| F3 | `java/spec/TvNearAmbiguousPath.java:9` | `rule:merge-points` | (a) | `rule:merge-paths` (its reject: two paths where they meet, used after the join, `AMBIGUOUS_PATH`) |
| F4 | `kotlin/spec/TvKtNullable.kt:8` | `rule:nullness` | (a) | `rule:nonnull-params` (null/`M` at a flagged parameter boundary; `M` tested by `nullcmp`) |
| F5 | `java/spec/TvNearExternal.java:9` | `rule:call-sites` on `REJECT UNKNOWN_EXTERNAL` | (b) | `rule:callee-models` (`call-sites` rejects `ALIAS_ARGS`, `NULL_ELEMENTS`) |
| F6 | `kotlin/spec/TvKtUnsigned.kt:8` | `rule:type-classes` | (c) | drop it: the 17 judged functions take and return `I`, `J`, `B`, `S`, `Z` only, and the unsigned flag "changes no type-class rule" (`docs/ownership.md` section 3, KU4) |

With the six repairs applied to a copy of the fixtures (`build/`, not committed), the set passes: `ok: 0 failing`, exit 0. The goldens do
not carry `covers`, so the repair changes no golden.

## Round 2 (on `811b3adc8`): the six findings resolved

The test writer's seven header lines are the repairs of the table above; the set passes on the branch (`ok: 0 failing`, exit 0) and no
golden changed. Approved.

## Files

| File | What it is |
|---|---|
| `run.sh` | the gate's entry; no compiler, no JVM; well under a second (0.04 s) |
| `tools/covers.py` | reads `docs/ownership.md` section 6 and, per subject, control and plant, the header and the goldens under `tests/fixtures/expected` (IR, manifest, evidence result); prints one line per checked token |
| `reads` | the declaration (`scripts/review-reads.sh`): `docs/ownership.md` and those goldens; `scripts/gate.sh --prove-reads M12-F1` gave the same 67 lines as the whole tree |
