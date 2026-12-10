# M4-T8e round 2: reviewed statements and recorded entries

The round-1 rejection identifies four failures (`docs/reviews/M4-T8e.md`, F1–F4).
The NASA notice defines “the License” as Apache-2.0, so its sentences at local
lines 12 and 15 name that license too. Both are now statements of the existing
exact-byte reading. Its resource and hash are unchanged.

`Rule3Record` checks the recorded upstream paths of the source and kept license
files. A nested `REUSE.toml` must be in one of their ancestor directories; a
`.license` path must be an exact sidecar of one of those files. Root dep5,
`debian/copyright` and `REUSE.toml` remain applicable.

`RecordedByPath` reads license fields from the recorded entry using its own
code, independently of the adapter's `ByPath`. It accepts the closed field and
string forms the adapter records, including conjunctions, TOML literal strings
and multiline string arrays. It interprets no prose. A LicenseRef attestation
must correspond to an identifier actually named by the entry and listed among
the texts read. Every named identifier must be a covering license or have its
own recorded, reviewed LicenseRef text for that entry. The check needs no
upstream checkout.

The section parser consumes every line. Only its fixed sentences and canonical
read/statement lines are accepted between headings. An ATX heading has one to
six hash signs followed by whitespace or the end of the line, with at most
three leading spaces; a line such as `#2019` therefore cannot hide later
statements. The existing choice-license unit setup now places `Taken` before
the rule-3 section, and the adapter unit supplies its source path and SPDX
context when testing the complete record check. No fixture changes.
