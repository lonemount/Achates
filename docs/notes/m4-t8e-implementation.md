# M4-T8e implementation notes

Builder, 2026-10-06. Implements decision M4-T8e, items 3 to 9.

The table is `frontend/license/src/main/java/achates/license/ReviewedReadings.java`.
It contains eight readings from SV-Benchmarks commit
`4722a2aeea224f89669edb1d4eba8a9bb8324f4c`. The copies, original SPDX lines,
NASA notice and upstream Apache license are under `resources/readings/`.
The source provenance of all three comments is
`java/jpf-regression/ExSymExe1_false/Main.java`, at lines 1, 8 and 26.
Hashes of the complete README and LicenseRef copies agree with the fetched pin.

JavaLex supplies comment spans as character offsets. Upstream's strict UTF-8
decoder and re-encoding preserve the exact bytes of those spans, delimiters
included. A Unicode escape anywhere before the first type declaration is rejected
before comment extraction. The pin's line-comment reading excludes the LF after
the comment; the two block comments exclude the LF after their closing delimiters.

Debian field values exclude field syntax and its separator whitespace; continuation
lines are kept verbatim. Thus the pin's Copyright value hashes exactly `unknown`,
without LF. REUSE free-text values retain their written string or array syntax,
including quotes and continuations. No such value at the pin needs a reading.
REUSE strings deliberately support a closed subset (single-line literal/basic
strings without basic-string escapes); unsupported TOML forms are unclear.
Choices, SPDX exceptions and case 2 are also deliberately unsupported.
The by-path expression grammar accepts only the seven listed identifiers and
LicenseRefs; other identifiers make the entire file unclear. Patterns with dot
components or repeated slash are also unclear. Wildcard directory components
can cover zero directories, including a single star; that deliberately overmatches
and prevents missing a globstar match at the root or in the immediate directory.

Upstream keeps only the branch's commit-tree file listing needed to notice missing
sparse-checkout files, grouped by immediate directory. It carries no case-2 path
resolver or by-name index. The fetch includes .reuse and debian and self-tests both.
Discovery includes symbolic links even when dangling; a missing target cannot
silently make a rule-3 text absent in a stand-in checkout.
Prose filename suffixes include line breaks during discovery; a suffix cannot
hide a text. Paths containing record delimiters (backtick, LF or CR) are unclear
rather than written as a malformed verbatim record.
The same suffix discovery applies to covering license filenames; a license file
cannot be hidden by a line break in its extension. Matching remains rule 1's
existing name rule. Every copied path and read by-path path must also fit the
unchanged record/provenance syntax.

The adapter's ReadLicenses applies readings. The independent Rule3Record check
shares the table and record format, but uses its own validation code. It reads
no upstream and permits no arbitrary prose. The old diagnostic phrases needed
by crafted reviewer records are only rejection messages. In the first reviewer-set
run, two already-rejected records failed their expected diagnostic substring;
messages were repaired without changing acceptance or any fixture.

Main's unchanged Mentions is called only for code after the header. It can add a
skip, and cannot create a choice or admit a prose text. The M4-T8d prose grammar,
license-name data and rule-3 parser were not carried.

The existing untrusted adapter unit tests now expect unreviewed plain prose and
headers to be unclear, as decision M4-T8e requires. Positive controls use the pin's
reviewed comments/README bytes. The public-license and CLI test helpers now provide
the mandatory record; separate tests assert that a missing record fails.
No fixture or promise text was edited.
