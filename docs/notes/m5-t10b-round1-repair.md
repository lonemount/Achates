# M5-T10b: round-1 repair

Builder, 2026-10-10, branch `M5-T10b`, starting at `bbfdd5e2`.
Reviewer findings F1 and F2: `docs/reviews/M5-T10b.md`.
All review sets, declarations and the review report remain unchanged.

## F1: a pass and its exact cut world

`reads_loaded_key` is the shared key function for gate, deep and the
standalone declaration proof. It applies the gate's short-JVM prefix exactly
once, preserving additional caller options, and initializes tool versions
when the caller has not done so. Loaded runs and proofs use the same JVM
context. Other deep work retains its existing JVM defaults.

`reads_loaded_match_hint` recomputes each candidate's key against the current
inventory and declared files. Its result names the selector stored under
that key's pass. Both R6 and the declaration proof use this lookup before
falling back to the newest unproven hint. No pass is recorded by either
proof or comparison, and stdout/stderr equality remains byte for byte.
Fresh deep gate runs use the same selection too: running the newest hint
instead could create a second reusable cut pass and mask the older cut's
difference before R6 runs. The new self-test and unchanged reviewer fixture
exposed this during the repair; the shared selector closes it.

Each cut pass stores both the trace produced by the run and the selector
that built its world, atomically beside its pass. These can differ: a
successful run may load fewer classes than its input hint retained. R6
must compare the world whose pass is reusable, so it reads the latter.
The reducer-code hash invalidates passes from the previous implementation.

## F2: the JVM's class-name encoding

HotSpot's class-loading log contains modified UTF-8 class names. The pinned
JDK's `DataOutputStream.writeUTF` and `DataInputStream.readUTF` encode and
decode that format, with a two-byte unsigned byte-count prefix. A class
file's UTF8 constant has at most 65,535 bytes. The collector preserves log
bytes with ISO-8859-1, locates the ASCII record delimiters, and feeds the
class-name bytes with that length prefix to `readUTF`. File URIs are decoded
separately as UTF-8. Unrelated dynamically defined names cannot make the
log reader throw a UTF-8 decoding exception.

The permanent self-test exercises the JDK API with NUL, a lone surrogate,
a supplementary character, a space, a control character and non-ASCII BMP
text. It also collects real inventory entries named with supplementary,
BMP and space characters. A malformed, overlength or unrecognized project
name retains every class entry of that project jar, so uncertainty grows
the hint rather than shrinking it or failing the passing run. Hidden JVM
classes remain excluded because they have no jar entry.

## Validation

The first task self-test exposed a compatibility-harness error after the
reviewer's migration: main's parser predates `cli loaded`, so comparing its
rejection of the new form with this branch's acceptance is not a legacy
equality check. The harness now validates real loaded declarations with the
new parser and checks loaded-world behavior in its dedicated suite. Every
legacy declaration still gets the original byte-for-byte comparison with
main, including its keys and diagnostics. No fixture was changed.

Commands and the single gate's table are recorded in `docs/runs/M5.md`,
under "M5-T10b — round-1 repair". The unchanged reviewer set checks F1 in
gate, fresh-deep and standalone-proof contexts and F2 with a passing JVM
run that defines a class whose name includes a lone surrogate.
