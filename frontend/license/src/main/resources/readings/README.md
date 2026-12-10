# Reviewed text copies

These eight exact-byte texts come from SV-Benchmarks, commit
`4722a2aeea224f89669edb1d4eba8a9bb8324f4c`, under Apache-2.0.
The two Markdown files retain their upstream SPDX lines. The origin, NASA and
package comments are exact spans, without the newline after the delimiter.
`copyright.txt` is the exact value `unknown` of the matching dep5 paragraph.
The upstream paths and lines, fixed SHA-256 hashes and readings are in
`achates.license.ReviewedReadings`. The NASA notice is retained in full.

Changes require a decision entry for the new pin and a reviewer step that
checks each reading against its complete text and promise rule 3.

## The M7 libraries' texts (M7-T1b)

Fifteen more exact-byte texts, each read from the released jar that
`realworld/libs.toml` pins (the jar's Maven Central URL and SHA-256 are in the
reading's `upstream` and `commit`; `docs/notes/m7-t1-libraries.md` section 4
has the table; `docs/notes/m7-t1b-readings.md` has what each text says).
Each file is the jar entry's bytes, unchanged: a manifest keeps its CR LF line
ends.

| Files | From | License |
|---|---|---|
| `commons-codec-1.23.0.*` | commons-codec 1.23.0 | Apache-2.0; its `META-INF/LICENSE.txt` is `LICENSE.Apache-2.0.commons-codec-lang3.txt` |
| `commons-lang3-3.21.0.*` | commons-lang3 3.21.0 | Apache-2.0; the same file |
| `joda-time-2.15.0.*` | joda-time 2.15.0 | Apache-2.0; its `META-INF/LICENSE.txt` is `LICENSE.Apache-2.0.txt` (the bytes of SV-Benchmarks' copy) |
| `commons-numbers-1.3.NOTICE`, `commons-numbers-core-1.3.*`, `commons-numbers-fraction-1.3.*` | commons-numbers-core and -fraction 1.3 (the NOTICE is the same bytes in both jars) | Apache-2.0; their `META-INF/LICENSE` is `LICENSE.Apache-2.0.commons-numbers.txt` |
| `lets-plot-4.11.0.MANIFEST.MF` | lets-plot commons-jvm and datamodel-jvm 4.11.0 (the same 25 bytes in both: `Manifest-Version: 1.0`) | MIT; their `META-INF/LICENSE` is `LICENSE.MIT-lets-plot.txt` |

The four `NOTICE` files are the jars' own, kept as the promise's section 3
asks for Apache-2.0. The license files are the jars' own, unchanged.

Changes require a decision entry for the new pin and a reviewer step that
checks each reading against its complete text and promise rule 3.
