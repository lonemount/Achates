# Texts of the seven pinned jars (the reviewer's extraction)

Read by the reviewer of M7-T1b (round 1, 2026-10-24) from the jars that `realworld/libs.toml` pins, fetched from their Maven Central
URLs, each checked against its `sha256` there before a byte was read; each file below is the entry's bytes as Python's `zipfile` reads
them, unchanged (a manifest keeps its CR LF line ends). The `.entries` files list each jar's entries in the order of its central
directory: `d` a directory, `c` a class file (a `.class` entry whose bytes start `CAFEBABE`), `f` any other file.

| Files | Jar (entry) | License |
|---|---|---|
| `codec.*` | commons-codec 1.23.0 (`META-INF/MANIFEST.MF`, `META-INF/NOTICE.txt`, `META-INF/maven/commons-codec/commons-codec/pom.xml`, `META-INF/LICENSE.txt`) | Apache-2.0 (`codec.LICENSE.txt`; the NOTICE is `codec.NOTICE.txt`) |
| `lang3.*` | commons-lang3 3.21.0 (the same entries; `META-INF/maven/org.apache.commons/commons-lang3/pom.xml`; its `META-INF/LICENSE.txt` is the bytes of `codec.LICENSE.txt`) | Apache-2.0 |
| `joda.*` | joda-time 2.15.0 (the same entries; `META-INF/maven/joda-time/joda-time/pom.xml`) | Apache-2.0 (`joda.LICENSE.txt`, `joda.NOTICE.txt`) |
| `numbers-core.*` | commons-numbers-core 1.3 (`META-INF/MANIFEST.MF`, `META-INF/NOTICE`, `META-INF/maven/org.apache.commons/commons-numbers-core/pom.xml`, `META-INF/LICENSE`) | Apache-2.0 (`numbers-core.LICENSE`, `numbers-core.NOTICE`) |
| `numbers-fraction.*` | commons-numbers-fraction 1.3 (its manifest and pom; its NOTICE and LICENSE are the bytes of core's) | Apache-2.0 |
| `lets-plot-commons.*` | lets-plot commons-jvm 4.11.0 (`META-INF/MANIFEST.MF`, `META-INF/LICENSE`; datamodel-jvm 4.11.0 holds the same bytes) | MIT (`lets-plot-commons.LICENSE`) |

The NOTICE files are kept with the copies of the Apache-2.0 texts, as `docs/promise/licenses.md` section 3 asks.
