# M4-T8e round 3: complete recorded entries

The round-2 rejection (F5–F9 in `docs/reviews/M4-T8e.md`) exposed bytes and
fields that neither the adapter's closed grammar nor the independent record
check consumed. `ByPath` now rejects TOML comments wherever they occur outside
strings: before tables, after values and inside arrays. Hash signs inside a
supported quoted string remain data; their prose values still need readings.

`RecordedByPath` independently validates each recorded entry's patterns and
matches the source and kept-license paths, including ancestor directories,
wildcards across slash, empty wildcard directory components and paths relative
to a nested TOML file. It preserves field continuations and raw TOML values for
exact `BY_PATH_VALUE` readings. The check currently accepts those values only
when their reading lists no statements, a deliberate conservative subset. No
comment or nonempty recorded context can authorize a LicenseRef entry.

Exactly one source-path line and one kept-license line must supply the copied
paths; duplicates anywhere in SOURCE.md supply none. The record's section ends
only at an unindented heading of level 1 or 2, or at EOF. Deeper and indented
headings must be consumed as section content, so the closed format rejects them.
The section heading itself no longer accepts code-block indentation (review
note N4). This uses a closed record grammar without introducing a Markdown or
prose interpreter. The wire format and eight reviewed readings are unchanged.
