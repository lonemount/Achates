# C2-T1zf: real documents, what a generated unit covers, and the memory of a document's validation (measurements for decision "C2-T1zf")

Architect, 2026-11-23, branch `C2-T1zf` from `e70ea719b` (`Merge C2-T1ze`), lane L, cores 8 to 11, this container 16 GB.
What ran here: the tool's own `scan` and `extract` over five real jars (section 2) and two readings of files C2-T1n saved
(sections 3 and 4). No package was built, nothing was timed beside the scans' own wall, no generated unit was built.
C2-T1n's records are read on its branch at `2d13f7b6a` (not merged) and in `wt/C2-T1n/build/C2-T1n/acceptance-20261123/`
(read only).

## 1. The question

C2-T1n's first generated ECJ unit (1,511 methods with a theorem) ends with exit 137 in `Tv`'s serialization after its
declarations are checked: Lean's peak about 18 GB, the 16 GB container at its limit (`docs/notes/c2-t1n.md` on branch
`C2-T1n`, "Architect stop at `Tv.olean` serialization"). The validation check takes every theorem from the one `Tv` module
(`lean/AchatesProof/TvCheck/Check.lean`, lines 137 to 140 and 157 to 158 on `main`: a `Sem.tv` theorem in any other module
is refused). So one process builds every theorem of a document. The question is how large real documents are, what a
generated unit covers, and how a process's peak grows.

## 2. Real documents, by the tool's own route

A real run's document is its entries and their call closure (`achates extract --closure`, `docs/ir-spec.md` 7.1). It
was measured with the tool on the jars of the operator's scan:
- commons-io 2.15.1 (`a58af12ee1b68cfd…`);
- guava 32.1.2-jre (`bc65dea7cfd9e4da…`);
- jackson-core and jackson-databind 2.22.3, with jackson-annotations 2.22 on the class path (`8a501126a385b258…`,
  `556db5439e206114…`, `21ddb598807d3a51…`);
- kotlin-stdlib 1.9.24 (`858b902696da9cf5…`).

They were copied from the read-only Gradle cache under `/cache/gradle` into `build/realdocs/`. The full SHA-256 values
are in `build/realdocs/`, and section 6 repeats them.

**What the tool refuses.**
- kotlin-stdlib 1.9.24 makes no document: the class-path index stops on it (`P2k: … class file in a package of the pinned
  Kotlin standard library`).
- The two jackson jars as published stop the index too (`CP1: … META-INF/versions/11/… versioned class file`). So they were
  measured as copies without `META-INF/versions/` (37 and 3 entries dropped). These copies are what a user would have to
  pass. Their SHA-256 values are `b7b602cf…` and `0cb84a3a…`.

**The commands** (in `build/realdocs/`, cores 8 to 11):

```sh
taskset -c 8-11 bin/achates scan --classpath <class path> --all --compiler javac --json <n>.scan.json --report <n>.scan.md
# every ACCEPTED id of the scan as `"--entry=<id>"`, one a line, in <n>.acc.args (picocli's @file; quoted for the '#')
taskset -c 8-11 bin/achates extract --classpath <class path> --compiler javac --closure @<n>.acc.args --out <n>.acc.ir.json
python3 -I docs/notes/c2-t1zf/real-documents.py <n> <n>.scan.json <n>.acc.ir.json
```

**Walls.** The scans took 2.9 s (commons-io), 14.6 s (jackson-core), 9 min 23 s (jackson, all three jars as one unit) and
10 min 12 s (guava). Each extract took about 1 to 2 s.

**The scans' JSON** (not committed, over 1 MB, each the command above):

| Scan | Bytes | SHA-256 |
|---|---:|---|
| commons-io | 2,307,389 | `2516fedc1d0b76d7c0290d62bf93797a1cdf9686c076de2e1a887246a9c9c714` |
| jackson-core | 1,724,440 | `d77205ea2a0ce76e72bdd4785ee4e52a2ce803135a43528c09daa22590721f8e` |
| jackson, all three jars | 11,287,196 | `47f30fb58ef9914efd728416bda3078e796c78a5369e38886b2368a5ef678bb2` |
| guava | 10,574,863 | `565c334bbd9a46447a7f93a35840d83f36acfa9e1f45e59e7657f3d205d944b5` |

The printed result is `docs/notes/c2-t1zf/real-documents.txt`:

| Library (class path) | Methods with code | ACCEPTED | Largest one-entry document | Most ACCEPTED in a class | Most ACCEPTED in a package |
|---|---:|---:|---:|---:|---:|
| commons-io | 3,100 | 80 | 3 | 12 | 34 |
| jackson-core | 2,236 | 140 | 9 | 32 | 58 |
| jackson (core, databind, annotations) | 10,650 | 189 | 9 | 32 | 58 |
| guava | 15,456 | 384 | 5 | 16 | 133 |

How to read it:
- **One entry.** An ACCEPTED method's calls all have lifted, ACCEPTED callees, so its document is its closure over the
  `call` targets of the lifted bodies. That is exactly its run set. Of the 653 ACCEPTED entries of the three class paths
  (commons-io, jackson's three jars, guava; the jackson-core row is inside the jackson row), 508 hold one method, 137 two
  to four, 8 five to nine, and none more.
- **Earlier measurements agree.** M7's corpus measured the same over seven other libraries (`docs/m7_corpus.md`, section 6):
  the largest closure is 14 callees, so 15 methods. M7's differential units (`docs/scan.md`, section 8, "The differential")
  are chunks of 25 ACCEPTED methods with their closures. The largest fixture document holds 68 methods.
- **A run naming every method of a class path** is the largest document a class path makes.
  - Its methods are the scan's count. guava's 15,456 is the most.
  - Its methods that can get a theorem are at most its ACCEPTED methods. guava's 384 is the most. A theorem needs ACCEPTED.
  - No document of these class paths, whatever its entries, holds more than the class path's ACCEPTED methods with a
    theorem. A document with a refused entry included: its R is within the class path.
- **The operator's counts are not documents.** Five of 4,368 classes with 220 methods or more, and 45 of 118 packages,
  count methods, not documents. By the documents, a class holds at most 32 ACCEPTED methods and a package at most 133.

## 3. What a generated unit covers

C2-T1n saved the `Tv` sources of the six units of `bash scripts/gen-step.sh --count 50 --seed 20261116` (chunk 25), each
method's record a line `-- tv-kinds: …`. `python3 -I docs/notes/c2-t1zf/kind-sets.py <that directory>` prints
`docs/notes/c2-t1zf/kind-sets.txt`:

| Unit | Methods with a record | Distinct kind sets | Distinct kinds |
|---|---:|---:|---:|
| ecj c0000, c0001 | 1,511, 1,502 | 283, 276 | 93, 93 |
| javac c0000, c0001 | 1,511, 1,502 | 285, 276 | 93, 93 |
| kotlinc c0000, c0001 | 1,486, 1,477 | 288, 281 | 97, 97 |

- **Kinds saturate at once.** Every unit holds its compiler's every kind (93, or 97 for kotlinc), and the second unit of
  each compiler adds no kind.
- **Kind combinations do not saturate.** The second unit adds 193 to 195 kind sets the first lacks, and the six units
  together hold 674.
- **So fewer programs cover fewer shapes.** A share of the programs keeps every kind and compiler. It does not keep the
  combinations the row covers.
- **Theorems per unit.** Every method with a record has a theorem: 1,511 `theorem` lines in ecj c0000. That is about 60
  theorems a program.

## 4. How a process's peak grows (C2-T1n's records)

**One process builds all of `Tv`.** The ecj c0000 source is 20,704,018 bytes and 351,631 lines. Its 1,511 theorems begin
at line 342,194. Before them are the library's commands that prepare each fact by part, about 226 lines a method (C2-T1m,
item 1 (a)). Lean's RSS rises evenly through that unit's build:

| UTC | Lean RSS (KiB) | Threads |
|---|---:|---:|
| 17:47:51 | 2,038,836 | 6 |
| 18:04:31 | 5,879,744 | 7 |
| 18:21:11 | 9,495,244 | 7 |
| 18:37:52 | 13,029,364 | 21 |
| 18:54:32 | 15,490,692 | 21 |

The rows are every 40th sample of `eight-join-full-generated-memory.tsv` (68,216 bytes,
`c6ca8580cc71b7518eb319b24acca5466543cf04bb796c16410311af7772a327`). The serialization then takes it past the
container's 16 GB, at a Lean peak of 18,052,060 KiB. The build had used 4,346.88 CPU s and 4,303.392 s of wall. The
cgroup's anonymous memory runs 1.43 to 1.49 GB below the tree's RSS through the build: the library's mapped files,
which processes share.

**Peaks by the theorems a module holds** (each the package's `Tv` build):

| Document | Theorems | Peak (KiB) | CPU s | Wall s | Source in C2-T1n's note or files |
|---|---:|---:|---:|---:|---|
| `gen.G0002`, one generated program | 62 | 3,556,460 | 126.283 | 163.757 | `proof-info/ProofInfo.time` |
| M12-T5d's 470 methods | 452 | 4,649,624 | | 895.851 | "Bounded batches of public theorems", the 470-method build |
| generated ecj c0000 | 1,511 | 18,052,060 (stopped) | 4,346.88 | 4,303.392 | "Architect stop at `Tv.olean` serialization" |

**Reading.**
- **The peak grows with the theorems one process holds.** It runs from a base of about 3 GiB (the library's import, about
  3.4 GiB at 62 theorems) by about 10 MB for each generated theorem and its prepared facts (the 1,511-theorem curve). The
  plants of the 470-method document are smaller methods, at about 3 MB each.
- **The work per theorem is about 2 CPU s.** At one generated program it is 2.0 CPU s (126.3 for 62, the module's import
  included). At 1,511 it is at least 2.9, up to the serialization.
- **Every declaration's own count is bounded.** It is at most 74,315 heartbeats on the family, and the 470-method document
  passes (C2-T1n, "Final-head bounded checks").
- **So by construction, what remains is how many theorems and parts one process holds.**

## 5. The generated row, by arithmetic on these records (no measurement)

- **The generator step.** 9,999 programs at three compilers hold 1,726,479 methods (C2-T1j, Red 2). That is about 1.7
  million theorems, at about 60 a program a compiler.
- **Decision "C2-T1m"'s plan.** 1,200 units of about 1,500 theorems at about 4,300 CPU s each is about 1,430 CPU h. At
  18 GB a unit, ⌊40 / 18⌋ = 2 run at once (C2-T1l's line 3), so about 720 h of wall. No unit ends in a 16 GB container.
- **Units of five programs** (about 300 theorems). The theorems are the same 1.7 million, so the row is about 950 to 1,200
  CPU h: 2.0 to 2.5 CPU s a theorem, plus the other modules, the check, the listing and the audits of 6,000 units. None of
  that is measured.
  - The peak per unit, by section 4, is about 5 to 6 GiB: 3 GiB plus 300 times about 10 MB. That allows ⌊40 / P⌋ = 6 to 8
    at once in C2-T1l's 44 GB.
  - Each unit's Lean uses about one core: CPU over wall is 1.01 at 1,511 and 0.77 at 62.
  - So the row's wall is about 120 to 200 h (5 to 8 days) on cores 0 to 17.
- **Units of one program** (about 60 theorems). The peak is about 3.4 GiB, so 10 run at once. 30,000 units add their
  per-unit modules, check and audits about five times over. That is the same order of wall, with more of its CPU spent on
  per-unit work.

These are estimates. C2-T1n's acceptance measures the rate and the peak on the units of decision "C2-T1zf", item 2, and its
note gives the projection.

## 6. Files

- `docs/notes/c2-t1zf/real-documents.py`: section 2's reading. `docs/notes/c2-t1zf/real-documents.txt` is its output.
- `docs/notes/c2-t1zf/kind-sets.py`: section 3's reading. `docs/notes/c2-t1zf/kind-sets.txt` is its output.
- The jars' SHA-256: commons-io `a58af12ee1b68cfd2ebb0c27caef164f084381a00ec81a48cc275fd7ea54e154`, guava
  `bc65dea7cfd9e4dacf8419d8af0e741655857d27885bb35d943d7187fc3a8fce`, jackson-core
  `8a501126a385b25841915d839508f8a66e2a0dbc8a6709d055ef3b3e852b094c`, jackson-databind
  `556db5439e206114346043f68d200497dc96a0bca62a360a81784092ebd0e0a9`, jackson-annotations
  `21ddb598807d3a51a876704eb979d9296e1c6a6f47ab1826ff88c6d6a127a2d0`, kotlin-stdlib 1.9.24
  `858b902696da9cf585ab9d98ffc1c2712269828354dfe9107e3711b084a36468`; the two copies without `META-INF/versions/`
  `b7b602cfd2a5d88b19cbf312788b19381cee3106543c24a0ec3e4a2c17049c8a` (core) and
  `0cb84a3abe763d72c0e2bdb5de2d3169f31d7c5f74e48c984c27ea59a26f3519` (databind).
