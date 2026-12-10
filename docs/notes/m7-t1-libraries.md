# M7-T1 — choosing and pinning the libraries: the record

Architect, 2026-10-24, branch `M7-T1` from `90d0a0fc1` (`Merge M7-plan`), lane L1. Decision "M7-T1". The pins: `realworld/libs.toml`; the criteria and the pinned set: `realworld/README.md`; every jar measured: `docs/notes/m7-t1/candidates.md` (150 rows); the raw outputs: `docs/notes/m7-t1/census/<jar>.txt`, `pins.txt` (coordinate, URL, SHA-256, the repository's published checksum agreeing, size), `deps.txt` (each pom's declared dependencies and `<licenses>`), `match.txt` (`achates licenses match` per license file).

## 1. The commands (each run from the worktree root, `python3 -I`)

| Step | Command | Output |
|---|---|---|
| pin and fetch | `python3 -I docs/notes/m7-t1/fetch.py build/m7-t1/jars<n> <group:artifact[:version]>...` — the release version from `maven-metadata.xml` when none is given; the jar, its pom and the repository's `.sha256` (else `.sha1`) fetched; the local SHA-256 printed and compared | `pins.txt` (every line `ok` or `sha1-ok`; no `MISMATCH`) |
| dependencies | `python3 -I docs/notes/m7-t1/deps.py <pom>...` — `<dependencies>` with scope and `optional`, `<licenses>`, the parent | `deps.txt` |
| the counted rules | `python3 -I docs/notes/m7-t1/census.py frontend/cli/build/install/achates/lib/kotlin-stdlib-2.4.20.jar build/m7-t1/lic <jar>` — one section per rule (the docstring names each rule's reading); extracts the license files for the matcher | `census/<jar>.txt` |
| rule 2 | `bin/achates licenses match <extracted license file>` on every extracted file | `match.txt` |
| foreign references | `python3 -I docs/notes/m7-t1/foreign.py <stdlib jar> <jar> [dep jars]` — class names in constant-pool strings outside the jar, the JDK and the standard library | section 3 |
| the table | `python3 -I docs/notes/m7-t1/table.py docs/notes/m7-t1` | `candidates.md` |

The census reads a class file by its own parser (constant pool, access flags, `this_class`, member names, `SourceFile`, `kotlin.Metadata`'s `mv`); a class file is an entry at a `.class` path starting `CAFEBABE`, a module descriptor one with `ACC_MODULE` at major 53 or above (`docs/ir-spec.md` 2.6). The manifest is read as `java.util.jar` reads it: main section, continuation lines joined, names compared case-insensitively. Two lessons: `self.pos += 2 * self.u2()` reads `pos` before the call advances it (caught on the first jar: every class after the interfaces was misread); `grep` on class files needs `-a` (without it a search for `letsPlot/commons` in datamodel's 227 class files printed 0; with `-a`, 117; the parser found 15 packages).

## 2. The pinned seven

| Jar | Classes | Methods | Majors | Compiler (manifest; `kotlin.Metadata`) | License file (bytes) → match | Rule-3 texts |
|---|---:|---:|---|---|---|---|
| `commons-codec-1.23.0.jar` | 162 | 1,432 | 52 | Apache Maven Bundle Plugin 6.1.2, Build-Jdk-Spec 25 | `META-INF/LICENSE.txt` (11,359) → Apache-2.0 | `META-INF/NOTICE.txt` 175 B, `META-INF/MANIFEST.MF` 20,204 B, `META-INF/maven/commons-codec/commons-codec/pom.xml` 19,038 B |
| `commons-lang3-3.21.0.jar` | 439 | 5,186 | 52 | Apache Maven Bundle Plugin 6.1.2, Build-Jdk-Spec 25 | `META-INF/LICENSE.txt` (11,359) → Apache-2.0 | `NOTICE.txt` 174 B, `MANIFEST.MF` 3,756 B, `pom.xml` 35,594 B |
| `joda-time-2.15.0.jar` | 248 | 4,501 | 49 | Maven JAR Plugin 3.4.2, Build-Jdk-Spec 1.8 | `META-INF/LICENSE.txt` (11,358) → Apache-2.0 | `NOTICE.txt` 312 B, `MANIFEST.MF` 913 B, `pom.xml` 39,345 B |
| `commons-numbers-core-1.3.jar` | 18 | 200 | 52 | Apache Maven Bundle Plugin 5.1.9, Build-Jdk-Spec 11 | `META-INF/LICENSE` (11,357) → Apache-2.0 | `NOTICE` 177 B, `MANIFEST.MF` 1,164 B, `pom.xml` 2,782 B |
| `commons-numbers-fraction-1.3.jar` | 8 | 142 | 52 | as core | `META-INF/LICENSE` (11,357) → Apache-2.0 | `NOTICE` 177 B (the same bytes as core's), `MANIFEST.MF` 1,287 B, `pom.xml` 2,464 B |
| `commons-jvm-4.11.0.jar` (lets-plot commons) | 484 | 3,497 | 52 | kotlinc, `mv` 2.3.0 in all 484 classes; pom declares kotlin-stdlib 2.3.10 | `META-INF/LICENSE` (1,066) → MIT | `MANIFEST.MF` 25 B (`Manifest-Version: 1.0`) |
| `datamodel-jvm-4.11.0.jar` (lets-plot datamodel) | 227 | 1,491 | 52 | kotlinc, `mv` 2.3.0 in all 227 | `META-INF/LICENSE` (1,066, the same bytes) → MIT | `MANIFEST.MF` 25 B (the same bytes) |

Each module descriptor (`META-INF/versions/9/module-info.class` in the five Commons jars) is excluded from the class count; the Commons manifests say `Multi-Release: true` and hold no other versioned entry. Every counted rule is zero for the seven: CP1 to CP4, launch attributes, P2k, names outside the grammar or non-ASCII, optimizer entries, classes without `SourceFile`. lets-plot commons has 6 methods whose name starts with `_` (`docs/naming.md` rule 5 refuses them; information). The upstream license file at the pinned tag (`license_url`) has the jar's bytes for codec, lang3, joda-time and lets-plot; commons-numbers' repository `LICENSE` at `rel/commons-numbers-1.3` is another text (the bundle that its gamma and arrays jars carry) while the core and fraction jars carry the plain Apache-2.0 text: the jar's file is what rule 2 read.

## 3. Foreign class references (standing condition 1)

`foreign.py` over each pinned jar with its pinned dependencies. codec, numbers-core and numbers-fraction: none. lang3: none (two string literals, `z/OS` and `$Lambda`, match the pattern). joda-time: `org/joda/convert/FromString` and `ToString` in 24 class files, carried as `RuntimeVisibleAnnotations` (`javap -v org.joda.time.DateTimeZone`): joda-convert is an optional dependency of its pom; the JVM loads an annotation class only on reflection over annotations, never to link; the other matches are zone-id string literals. lets-plot commons: `kotlinx/datetime` (8 class files: `intern/datetime/Date`, `DateTime`, `Time` and their companions), `kotlinx/coroutines` (2: `DebounceKt`), `io/github/oshai/kotlinlogging` (2: `logging/PortableLogging`), none declared in its pom or Gradle module metadata, and `org/jetbrains/annotations` (302 class files) under `RuntimeInvisibleAnnotations` and `RuntimeInvisibleParameterAnnotations` (`javap -v …colorspace.HCL`). lets-plot datamodel: 15 packages of lets-plot commons in 117 class files, and the same invisible annotations; so commons is its dependency in `libs.toml` though its pom declares only `kotlin-stdlib` (the `.module` file's `jvmRuntimeElements-published` variant likewise). What this means for the runs is in `realworld/README.md`, "lets-plot commons' undeclared references".

## 4. The readings M7-T1b needs (15 distinct texts, by SHA-256 of exact bytes)

| # | Kind | Jar(s) | Path | Bytes | SHA-256 |
|---:|---|---|---|---:|---|
| 1 | METADATA | commons-codec | `META-INF/MANIFEST.MF` | 20,204 | `ae9d4268271cae34c6dc271d07e52313e41745a598cbe2ae8e98d213bdb4108c` |
| 2 | PROSE | commons-codec | `META-INF/NOTICE.txt` | 175 | `d82503df1b65173afe535a2f753d27c25377f7f6e9d0b19b4665af617df14750` |
| 3 | METADATA | commons-codec | `META-INF/maven/commons-codec/commons-codec/pom.xml` | 19,038 | `8c234370108606fee866044f5795124d941708ff4e70bfe7208e6b3d4d304031` |
| 4 | METADATA | commons-lang3 | `META-INF/MANIFEST.MF` | 3,756 | `bc15f2ae7d46b6fc7a2d216dc6a2c61344ed3d8d9aea878a1177ac59d5d9a3a1` |
| 5 | PROSE | commons-lang3 | `META-INF/NOTICE.txt` | 174 | `cf09f75076609b76308528f42dd3c1595643a9a1fc5c275600fd578c567f1821` |
| 6 | METADATA | commons-lang3 | `META-INF/maven/org.apache.commons/commons-lang3/pom.xml` | 35,594 | `9420ac3c5efb5bcf804552a7bec00a2d857120977fc12151f7606a67ba7a184d` |
| 7 | METADATA | joda-time | `META-INF/MANIFEST.MF` | 913 | `5553346a7ea8c0c8576d31b3e97aac56b50e2301296e558dc194f1cff667e3bd` |
| 8 | PROSE | joda-time | `META-INF/NOTICE.txt` | 312 | `9a84172635a8bb2ef10aa795b104ed7a44bdc8577b7d9d292c2eca48f034bd94` |
| 9 | METADATA | joda-time | `META-INF/maven/joda-time/joda-time/pom.xml` | 39,345 | `79f1a96fa968e6384ccad458c66881cafe9d6cd0710d0266da9981d1502ef3a5` |
| 10 | METADATA | commons-numbers-core | `META-INF/MANIFEST.MF` | 1,164 | `240dbce0360240084adf7e5ff03f716ba1b5a888bb825e497818c326d721363c` |
| 11 | PROSE | commons-numbers-core, -fraction | `META-INF/NOTICE` | 177 | `4433a818613bed8897391295e3ca83d093733d85cf1b4a37c4eaead08224727e` |
| 12 | METADATA | commons-numbers-core | `META-INF/maven/org.apache.commons/commons-numbers-core/pom.xml` | 2,782 | `a17bce9228ce371f6bcafc55b46a13aad157dbae0dfd5864e6f4b77385379d21` |
| 13 | METADATA | commons-numbers-fraction | `META-INF/MANIFEST.MF` | 1,287 | `c077205975671aeb1053631c343f4a3fac4a7374eef4848fe6d5568f7273bdc9` |
| 14 | METADATA | commons-numbers-fraction | `META-INF/maven/org.apache.commons/commons-numbers-fraction/pom.xml` | 2,464 | `bbbb17f013378fb5abcf204eb193fa00c820df8f84b26d313e1d293de5237aee` |
| 15 | METADATA | lets-plot commons, datamodel | `META-INF/MANIFEST.MF` | 25 | `566ad1a80220026d05099562645ce968ff0e7c36cde22634332605bb34cc3eff` |

The kinds follow `frontend/license`'s `ReviewedReadings.Kind`: a manifest and a pom are metadata (rule 3's fourth item: `Bundle-License`, `<licenses>`), a NOTICE is prose. No jar holds a README, COPYRIGHT, `*.license`, `.reuse/dep5`, `debian/copyright` or `REUSE.toml`. Bytes are the entry's exact bytes (`census.py` hashes `ZipFile.read`).

## 5. The skips, with the deciding file

`candidates.md` has every row; the counts: 79 jars by rule 1 (no license file in the jar; the deciding file is the jar's central directory, listed in its `census/<jar>.txt` `LICENSE files=0` line), 42 by rule 2 (the named license file matches nothing: the matcher's line in `match.txt`), 3 by rule 6 (a dependency's jar: guava's `jspecify-1.0.1.jar`, `error_prone_annotations-2.51.0.jar`, `j2objc-annotations-3.1.jar`; combinatorics' `commons-numbers-gamma-1.3.jar` `META-INF/LICENSE`; fory-kotlin's `fory-core-1.7.7.jar` `META-INF/LICENSE`), 7 with no class file, 12 passing but not chosen (the criterion in each row's outcome). Three readings of the rules decided classes of rows: a class file named `LICENSE.class` (Bouncy Castle, `org/bouncycastle/LICENSE.class`) is a license file by rule 2's name rule, and its bytes match nothing; a declared license in a pom (eddsa's CC0-1.0, xz's 0BSD) is not a license file; a jar of zero class files (kotlin-stdlib-jdk8 2.0.0: one module descriptor) is nothing to evaluate and nothing to load.

## 6. The deferred items M7-T1 answers (`plan/M7-tasks.md`, "Deferred")

- Item 6 (versioned entries, `Class-Path`): CP1 stopped 6 of 150 jars (`bcprov-jdk18on` 111, `fory-core` 15, `spring-core` 10, `xz` 6, `hash4j` 4, `RoaringBitmap` 1), each already skipped by rule 1 or 2; CP2 to CP4 stopped none; the chosen seven hold no such form. Fewer than five libraries are not lost to it: no trusted task; logged.
- Item 7 (`Add-Exports` and the link check's launch gap): no manifest of the 150 has `Add-Exports`, `Add-Opens` or `Launcher-Agent-Class`; nothing skipped for it; M8-plan keeps the item.
- Item 8 (non-ASCII selectors): 0 method or field names with a non-ASCII character and 0 outside `docs/naming.md` rule 3's set, over 150 jars (397,499 members: 294,010 methods and 103,489 fields, the census' `methods=` and `fields=` lines summed); the item moves on with this measurement.

## 7. What a later session should know

- `bin/achates licenses` has `match FILE...` and `check [--root]`; the entry's `bin/achates licenses --root .` is the `check` subcommand (picocli exits 2 on the bare form). M7-T1's acceptance ran `bin/achates licenses check --root .`: exit 0, 104 programs, 0 failing, with `realworld/` in the tree (it checks `tests/fixtures/public` only; nothing under `realworld/` is a public fixture).
- No jar was committed; `realworld/jars/` stays out of git. The pins are reproducible from `pins.txt` with `fetch.py` and explicit versions.
- Of the Kotlin ecosystem measured, only lets-plot's jars pack a license file the matcher decides. An M8 item for Kotlin coverage beyond it: a promise reading that takes a library's license from its upstream tree at the pinned release tag when the jar carries none (decision "M7-T1", item 6).
