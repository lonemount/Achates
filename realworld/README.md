# realworld — the libraries M7 evaluates

Written at M7-T1 (architect, 2026-10-24; decision "M7-T1"; the record is `docs/notes/m7-t1-libraries.md`, the measurements `docs/notes/m7-t1/`). Task 1 of `plan/M7.md`: five to eight open-source Java and Kotlin libraries rich in the supported subset, at least two of them Kotlin, pinned in `libs.toml`.

## Files

- `jars/` — not committed (`.gitignore`); `scripts/fetch-corpus-jars.sh [NAME]...` fetches the jars by `libs.toml` and checks their hashes (M7-T2; RUNBOOK §4; `docs/scan.md` section 8).
- `jars/` — not committed; the operator's fetch (RUNBOOK §4).

## The class path of a library

The library's jar, then its dependencies' jars in `libs.toml` order, then the install's pinned Kotlin standard library when `platform` names `kotlin-stdlib` (`frontend/cli/build/install/achates/lib/kotlin-stdlib-2.4.20.jar`: P2k reads the install's bytes, `docs/ir-spec.md` 2.6). Never the module path (`plan/M7.md`, "Carried from M3-T9d"). The JDK and the Kotlin standard library are the platform and are never listed as dependencies (`docs/promise/licenses.md` section 2, item 6); the versions a pom declares for `kotlin-stdlib` (2.3.10 for lets-plot) are recorded in `compiler`, and the run loads the install's 2.4.20.

## Selection criteria, in the order applied

1. **License, as the tool stands** (`docs/promise/licenses.md` section 2; `plan/M7-tasks.md`, M7-T1). A library is evaluated from its released jar, so upstream is that jar: every class file must be covered by a license file in the jar (rule 1: at its root or below `META-INF/`), each such file must match a listed license under `bin/achates licenses match` (rule 2), and every runtime dependency must pass the same (rule 6). Rule 3's texts (every jar's `META-INF/MANIFEST.MF`, its `NOTICE`, each `pom.xml` under `META-INF/maven/`) need a reviewed reading in `frontend/license`; no jar has one today (the table holds SV-Benchmarks' texts only), so **no candidate is clear as the tool stands** and M7-T1b writes the fifteen readings the seven chosen jars need. The chosen set is pinned, not cleared, until M7-T1b merges.
2. **The class-path rules** (`docs/ir-spec.md` 2.6): no class file beneath `META-INF/versions/` other than a module descriptor (CP1), no manifest `Class-Path` (CP2), no entry name twice (CP3), no class file its path does not name (CP4), in the jar or any dependency; no manifest `Add-Exports`, `Add-Opens` or `Launcher-Agent-Class`; no class file in a package of the pinned standard library (P2k).
3. **Richness in the subset**: bit manipulation, checksums and hashing, codecs, integer arithmetic, crypto primitives. `F` and `D` are refused (`docs/ir-spec.md`, `FLOAT`), so a library of doubles ranks low whatever its size.
4. **Size**: at most about 5,000 methods per library, so M7-T3's one-night deep pass holds the whole set (16,449 methods over the seven jars).
5. **The reading set**: a library whose runtime dependencies lie outside the set adds their manifests, notices and poms to M7-T1b; when a library of equal richness has none, the one without is taken (commons-compress and bcel were passed over for this).
6. **At least two Kotlin libraries** (`plan/M7.md`, task 1).

## The pinned set (7 libraries, 5 Java, 2 Kotlin)

| Library | Language | Classes | Methods | What it holds of the subset | Runtime dependencies |
|---|---|---:|---:|---|---|
| commons-codec 1.23.0 | Java | 162 | 1,432 | Base64/32/16 and binary codecs, hex, MurmurHash2/3, XXHash32, pure-Java CRC32 and CRC32C, Fletcher, language codecs | none |
| commons-lang3 3.21.0 | Java | 439 | 5,186 | `Conversion` (bit, byte and hex conversions), `ArrayUtils`, `NumberUtils`, `BooleanUtils`, `CharUtils`, `Fraction`, mutable numbers | none |
| joda-time 2.15.0 | Java | 248 | 4,501 | `long` millisecond arithmetic with overflow checks (`FieldUtils`), chronology field arithmetic, period and duration conversions | none (it references `org.joda.convert` annotations, visible at run time, in 24 class files: an optional dependency that linking never loads) |
| commons-numbers-core 1.3 | Java | 18 | 200 | `ArithmeticUtils` (gcd, lcm, pow with overflow), `Precision`, `Sum`, `Norm` | none |
| commons-numbers-fraction 1.3 | Java | 8 | 142 | `Fraction` and `BigFraction` (integer arithmetic, continued fractions) | commons-numbers-core 1.3 |
| lets-plot commons 4.11.0 | Kotlin | 484 | 3,497 | `encoding` (Base64, PNG writer with CRC32 and zlib), `colorspace` and `values.Color` (integer channels), `formatting.number`, `intern.datetime` (date arithmetic), `intern.json`, `intern.math`, geometry | none declared; see below |
| lets-plot datamodel 4.11.0 | Kotlin | 227 | 1,491 | SVG document model over commons' values and geometry, `SvgPathDataBuilder`, mapping framework | lets-plot commons 4.11.0 (measured from the class files; the pom and the Gradle module metadata declare only `kotlin-stdlib`) |

**What the two Kotlin libraries are.** Of 90 Kotlin jars measured (JetBrains' kotlinx, Ktor, Okio, Korlibs, KotlinCrypto, ionspin, appmattus, Arrow, Apache Tuweni and the rest: `docs/notes/m7-t1/candidates.md`), only JetBrains' lets-plot family packs a license file whose text the matcher decides (MIT, `META-INF/LICENSE`, 1,066 bytes). Every other Kotlin jar carries no license file (rule 1) or a bundle text that matches nothing (Tuweni's `META-INF/LICENSE`, 31,221 bytes, Apache-2.0 with appended third-party texts). The lets-plot family is moderately rich in the subset (commons) and little (datamodel); the corpus numbers of `docs/m7_corpus.md` will say how much.

**lets-plot commons' undeclared references.** Twelve of its 484 class files reference classes of three libraries its pom does not declare: `kotlinx.datetime` (8 class files, `intern/datetime`), `kotlinx.coroutines` (2, `DebounceKt`), `io.github.oshai.kotlinlogging` (2, `logging/PortableLogging`). Their jars carry no license file, so they cannot be dependencies under rule 6, and they are not on the class path. The checker refuses a method that calls into them (`UNKNOWN_EXTERNAL`: only JDK models exist, `docs/promise/soundness.md` section 5), so no accepted method runs them; a run that still makes the JVM look for one of those classes (a verifier load while running an accepted method of one of the twelve classes) is a failure line for that method, which M7-T3 classifies, and is outside A for that run (standing condition 1), never a wrong verdict. The 302 class files that name `org.jetbrains.annotations.NotNull`/`Nullable` carry them as `RuntimeInvisible*Annotations` (measured with `javap -v`): the JVM never loads them.

## Candidates considered

150 jars were fetched from Maven Central and measured by the same commands (`docs/notes/m7-t1/candidates.md`, one row each; the commands in `docs/notes/m7-t1-libraries.md` section 1). By outcome:

| Outcome | Jars | Examples (the deciding file in parentheses) |
|---|---:|---|
| chosen | 7 | above |
| rule 1: no license file in the jar | 79 | jzlib, eddsa (CC0 in its pom only), zxing core, hash4j, zero-allocation-hashing, lz4-java, RoaringBitmap, bytes, xz (0BSD, unlisted anyway), okio, bignum, cryptohash, every KotlinCrypto jar, kotlinx-*, Ktor, Korlibs, agrona, hppc, commons-numbers-primes (the only Commons jar without one) |
| rule 2: the license file matches nothing | 42 | Bouncy Castle (`org/bouncycastle/LICENSE.class`, a class file named like a license file, and jdk18on's `META-INF/LICENSE.md`), the 30 Apache Tuweni jars (`META-INF/LICENSE`, a bundle), commons-rng-core/-client-api/-simple, commons-numbers-arrays/-gamma, commons-math3, commons-imaging, spring-core, jooq-kotlin, fory-core (`META-INF/LICENSE`; its two BSD-3 files apply with it, rule 4) |
| rule 6: a dependency fails | 3 | guava (jspecify, error_prone_annotations, j2objc-annotations have no license file), commons-numbers-combinatorics (gamma), fory-kotlin (fory-core) |
| passes rules 1 and 2, not chosen | 12 | commons-compress (three dependencies, 12 texts), bcel (two dependencies), commons-io (streams), jackson-module-kotlin (jackson-core is a CP1 stop, M6-T2a-r2), lets-plot plot-base, plot-stem, canvas, lets-plot-kotlin (doubles and rendering), failureaccess, and the older commons-codec 1.19.0, commons-io 2.20.0, commons-lang3 3.18.0 fetched as compress's dependencies |
| no class file | 7 | kotlin-stdlib-jdk7/jdk8/common 2.0.0 (bignum's declared dependencies: the platform's own empty artifacts), listenablefuture 9999.0, kotlin-math, nanoid, quarkus-kotlin |

CP1 stopped six jars (bcprov-jdk18on 111 versioned class files, fory-core 15, spring-core 10, xz 6, hash4j 4, RoaringBitmap 1), each also skipped by rule 1 or 2. No jar of the 150 holds a `Class-Path`, `Add-Exports`, `Add-Opens` or `Launcher-Agent-Class`, a duplicate entry name, a misnamed class file, a class in a standard-library package, or a method or field name with a non-ASCII character. No jar holds a ProGuard or R8 entry that marks rewriting; `META-INF/proguard/` consumer rules ship in guava, kotlinx-coroutines-core, kotlinx-datetime and ktor-utils, and Bouncy Castle's class files carry no `SourceFile` attribute (a build setting, not an optimizer mark).

## What changes this set

A reading of M7-T1b that finds a contradiction in a chosen jar's manifest, notice or pom removes that library (the architect amends `libs.toml` and this file; decision entry). A later milestone that wants Kotlin libraries beyond the lets-plot family needs a promise reading of a library's license from its upstream tree at the pinned release when the jar carries none: an M8-plan item, recorded in decision "M7-T1".
