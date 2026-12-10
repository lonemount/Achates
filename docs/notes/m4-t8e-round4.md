# M4-T8e round 4: whole SOURCE.md and EOF record

The person authorized this continuation on 2026-10-06 at about 17:20 after
round 3's rejection. Scope is F10–F12 (records r59–r68); `main` was merged
first, in `c355bd9a`. The fix follows the reviewer's two plants in R3.6 of
`docs/reviews/M4-T8e.md`.

Inspection of `Adapter.sourceMd` confirms the envelope it writes: title,
fixed sentence, header fields, adapted numbered list and parameter subitems,
then `Rule3Record.render`. The independent check now consumes that envelope
under a closed grammar. Every required header field is present once; only
the writer's three optional fields are allowed. License-file provenance is
a complete comma-separated list of backtick names and upstream paths, so
an inline HTML comment cannot add an invisible copied path. The exact
record heading follows the list directly. This is a wire-format grammar,
with no Markdown interpreter or heading/hiding-place blacklist.

The record parser consumes every remaining line to EOF. No later heading
can terminate checking, whether its text resembles the record heading or
not. CRLF is normalized to LF; any CR left anywhere in the document fails
before parsing. Record content and reviewed statement checks are unchanged.

Existing unit and gate self-test controls previously supplied abbreviated
SOURCE.md documents. Their setup now supplies the whole envelope. A regression
checks hidden paths, hidden records, later sections, inline provenance comments
and a lone CR, with CRLF as a positive control. The review set is unedited;
the adapter, readings, fixtures, promise and trusted components are unchanged.

Acceptance and gate results: `docs/runs/M4.md`, “M4-T8e round 4”.
