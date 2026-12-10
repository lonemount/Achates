# M4-T8e round 5: canonical SOURCE.md

The person's 2026-10-06 ~18:25 answer authorizes this continuation after
F13/F14 (records r69–r77). Main was merged first in `dac97547`; merge T0
passed in 41.9 s and its normal hook in 11.7 s. No fixture, reading, promise,
trusted or governance file was edited by this repair.

Inspection of `Adapter.sourceMd` and `Rewriter.Param` established the writer's
actual variable fields. Parameters are named `nondet0`, `nondet1`, etc., in
source order; their primitive type determines the `Verifier.nondet<Type>()`
call, and the source line is positive. The optional rename item holds the
rewriter's count; the other adaptation counts are nonnegative. Task/set and
verdict references are assembled by the adapter, not arbitrary prose.

`SourceDocument` in `frontend/license` now owns the complete value and writer.
The adapter constructs that value from its existing data. The check extracts
those fields, validates them, calls that same writer, and compares with the
original UTF-8 document byte for byte. Parsing patterns extract fields only;
they cannot authorize a line, because equality with the writer is mandatory.
There is no second envelope renderer and no shape-only acceptance predicate.
Copied paths come from the parsed value rather than a search across Markdown.

Paths use nonempty ASCII segments, without `.` or `..`; underscores occur only
between alphanumerics. The rule covers source paths, license names and paths,
sidecars, verdict references and every rule-3 reference. License names have one
segment. Identifiers, counts, primitive types, calls and verdict values have
closed alphabets. The writer validates before the adapter compiles or writes a
program; an unrepresentable value becomes `LICENSE_UNCLEAR`. `ReadLicenses`
uses the same path predicate. A header-comment diagnostic includes a comment
position, so it is not treated as a recorded path; its source path was already
validated among the copied paths.

JSON record strings now encode Markdown metacharacters (`<`, `>`, `&`, backtick,
`*`, `_`, `[` and `]`) with Unicode escapes. The decoded statement still goes
through the independent reviewed-reading/by-path checks. This closes comments,
processing instructions, entities, emphasis, code spans and links in recorded
text without interpreting prose or maintaining a list of dangerous shapes.
Known descriptions and list sentences remain the writer's literals.

The equality check deliberately accepts only the writer's LF output: CRLF,
extra blank lines, alternate JSON escaping and zero-padded counts fail. The
pin's dep5 entry contains underscores, now written as `\u005f`; its decoded
text and all copied programs are unchanged. `SourceMd` stops at the header's blank line and reads only its
`- SPDX:` and `- Taken:` lines in a complete document; a hidden or visible
adapted subitem cannot choose a license. Standalone licensing-line inputs
remain supported as a contiguous header, with their existing label forms.

Unit and gate self-test setup now uses actual canonical adaptation items.
New tests exercise byte differences, Markdown-bearing values, noncanonical
paths, hidden/visible Taken items and safe encoding of record strings. The
reviewer's set is unedited. Acceptance and the foreground gate are recorded in
`docs/runs/M4.md`, “M4-T8e round 5”.
