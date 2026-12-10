# C2-T1zj: C2-T1n's stop at the expected-word schedule's count, and every command kind against the bounds (measurements for decision "C2-T1zj")

Read on `7ba1117a6` (`Merge C2-T1zh`). C2-T1n was read at `cc0811538` (branch `C2-T1n`, not merged; `main` through
C2-T1zh merged into it), its files under `wt/C2-T1n/` read only. Measured on lane L (cores 8 to 11, this container 16 GB).
Nothing was built: two scans of class files and IR, and counts of a saved module. No generated unit's `Tv` and no guava
`Tv` was built.

## 1. The question

C2-T1n's note, "C2-T1zh resumption and command-count stop", subsections "Command inventory and bound check" and
"Reproduced stop at expected-word queue multiplicity": `WordSchedule.search` follows the queue of `Sem.wordsNamesLeaf.go`
and `Sem.wordsNamesNode.go`, duplicates kept, and writes a `word_seen` command for every prior point at each point. One
class with F fields of one type gives (F + 1)(F + 2) `word_seen` commands. Its table, `build/C2-T1n/t1zh-design/commands.tsv`
on its worktree, SHA-256 `18c0ccc4e6454d0527a7555a104496e04ab67ac75b0c7f1d8631a51776cde698` (checked here, 132 bytes):

| fields | head | seen | advance | close |
|---:|---:|---:|---:|---:|
| 1 | 16 | 6 | 6 | 6 |
| 5 | 56 | 42 | 14 | 14 |
| 10 | 106 | 132 | 24 | 24 |

The decision asks which quantities such a count grows with at real shapes, and how the class list's parts are counted.

## 2. The semantics the search follows (`lean/AchatesExec/Sem/Words.lean`, lines 269 to 299; trusted, unchanged)

- `go fuel queue seen` takes the queue's head. A name in `seen` is skipped. In the leaf search a leaf (`wordsIsLeaf`: a
  record of kind `class` whose super is `java.lang.Object` and that no record extends) ends the search `true`; in the node
  search a record with a permitted list does. A name with no record joins `seen`. A record's name joins `seen` and its
  permitted names (the leaf search only) and the object types of its fields (`wordsTypeNames`: an array type gives none)
  join the queue's end, each field once, duplicates kept.
- So each name is expanded at most once (it then lies in `seen`), and the result depends only on which names the search
  reaches, not on how often the queue holds them.
- The fuel `wordsClosureFuel doc seeds` is the seeds, plus the records, plus every record's fields and permitted names,
  plus 1. The queue's entries over the whole search are at most the seeds plus, for each name expanded once, its record's
  permitted names and object fields; each step removes one entry, so the steps are fewer than the fuel for every document.
- The seeds (`wordsMethodScan`) are the object types of a method's ordinary parameters, locals and result, and the class
  of each `new`: classes of the class set by IR spec 2.6, rule 1, so class records.

## 3. Real shapes: the instance fields of the four libraries and guava

`docs/notes/c2-t1zj/fields.py` reads the class files of each jar (no class is loaded); a class record lists the instance
fields its class declares (IR spec 2.6, the `fields` row: static fields are not listed). The jars: the four libraries of
`docs/notes/c2-t1zb.md`, section 1, from the install's `lib/` under `/cache/achates/gate/install/317b069f…/lib/`, and
guava 32.1.2 from the read-only Gradle distribution's `lib/` (SHA-256 prefixes: coroutines `9860906a1937490b`, ecj
`74c93172475fee0c`, kotlin-stdlib `2226de463d309d4a`, kotlin-compiler-embeddable `cf97161430683fb9`, guava
`bc65dea7cfd9e4da`, the jar `docs/notes/c2-t1zf.md` names).

```sh
python3 -I docs/notes/c2-t1zj/fields.py <the five jars>
```

| Jar | Classes | Instance fields (most in a class) | Object fields (most in a class) | Most of one type in a class | Object fields of its 2,048 heaviest classes | Over 255 fields | With `PermittedSubclasses` |
|---|---:|---:|---:|---:|---:|---:|---:|
| kotlinx-coroutines-core-jvm 1.8.0 | 866 | 1,606 (12) | 1,183 (9) | 6 | 1,183 | 0 | 0 |
| ecj 3.46.100 | 811 | 2,857 (99) | 1,177 (32) | 5 | 1,177 | 0 | 4 (at most 5 names) |
| kotlin-stdlib 2.4.20 | 994 | 785 (14) | 431 (13) | 12 | 431 | 0 | 0 |
| kotlin-compiler-embeddable 2.4.20 | 26,015 | 34,943 (219) | 27,588 (218) | 200 | 15,052 | 0 | 0 |
| guava 32.1.2 | 2,005 | 2,364 (22) | 1,760 (14) | 6 | 1,760 | 0 | 0 |

- The most of one type: `org/jetbrains/kotlin/ir/backend/js/BackendJsSymbols` (200 fields of one type); kotlin-stdlib's
  `kotlin/io/path/PathTreeWalk$dfsIterator$1` (12, a suspend lambda's spilled `java.lang.Object` slots).
- A document within the class bound holds at most 2,048 records, so its search reaches at most its heaviest 2,048
  classes' object fields: up to 15,052 occurrences on kotlin-compiler-embeddable's class path.
- guava's whole document (C2-T1n's IR, `wt/C2-T1n/build/C2-T1n/acceptance-20261123/guava/guava.ir.json`, SHA-256
  `3f4e7ebbb19b26b2401cea83949668712775ab9285dedadc7c21389c9518182b`), by `docs/notes/c2-t1zj/irfields.py`: 1,161 class
  records, 949 object field occurrences, at most 14 in a record, at most 5 of one type
  (`com.google.common.util.concurrent.ClosingFuture$Combiner5`), no permitted name.

**What the queue schedule would write at these shapes** (C2-T1n's form: (F + 1)(F + 2) for one class's F fields of one
type over the two searches; points × prior points in general):
- `BackendJsSymbols` alone: 201 × 202 = 40,602 `word_seen` for the two searches of one theorem that reaches it.
- A search reaching 15,052 occurrences: about 15,052² / 2 ≈ 1.1 × 10⁸ `word_seen`.
- A linear queue schedule (a constant per point) is still per (theorem, point): 512 × 2 × 15,052 ≈ 1.5 × 10⁷ at the
  theorem bound over those classes.
- So no bound on the occurrences that holds real documents makes a schedule over the queue's points fit; a bound low
  enough for one machine lies below real documents.

## 4. The class list's parts (`frontend/ir/src/main/java/achates/ir/IrLeanWriter.java`, `RecordWriter`, lines 253 to 372)

- A class record (`classRecord`) counts 1 + its fields when it holds at most 255 (`record` with `LIMIT` 256); with more,
  its fields list is defined apart (`«#fields<identity>part<n>»`) and the record counts 1.
- `records` packs the class list into leaves of at most 256 nodes; a leaf starts when the next record would pass 256, so
  every leaf holds at least one record. Past 256 leaves, the part names go into parent lists of at most 256.
- The methods and constants lists hold one node a record (a name), so 256 records a leaf: at most 64 leaves at 16,384.
- So the class list's leaves are at most its records: up to 2,048 at the class bound, not 8. guava's 1,161 records take 10
  (C2-T1n's count); a record of 255 fields fills a leaf alone. C2-T1n's `TvEmitter.classLeaves` (at `cc0811538`) follows
  the same rule.
- No class of the five jars holds more than 219 instance fields, so at real shapes every record's fields lie inline, in
  one part.

## 5. The lists' order (`docs/ir-spec.md`)

V-DOC-2: `methods` in ascending order of `id`, no id twice. V-CLS-1: `classes` in ascending order of `name`, no name
twice. V-CST-1: `constants` unique triples sorted by UTF-8 bytes. So each of the three lists is strictly ascending by the
key a lookup names.

## 6. The kinds of guava's saved module

C2-T1n's saved module `wt/C2-T1n/build/C2-T1n/acceptance-20261123/guava/pkg/Tv.lean` (103,618,897 bytes, SHA-256
`bc9dc5a72dc97bd110be585642bcfb0cf5d2e81bd2f74ae49fff51aa372c97d3`; written by C2-T1n's code before C2-T1zh's routes):

```sh
grep -oE '^achates_tv(_[a-z_]+)? ' Tv.lean | sort | uniq -c | sort -rn
grep '^achates_tv_select ' Tv.lean | awk '{print $NF}' | sort | uniq -c | awk '{print $1}' | sort -n | uniq -c
```

- 746,295 commands of 84 kinds and 384 theorems.
- The class cross product: `subclass` 315,639, `subclass_prefix` 179,000, `class_node_member` 75,945.
- Point selection: `select` 37,875, all over writer leaves: 1,245 needles × 11 lines (each class-side name over the class
  list's 10 leaves and its root) and 390 needles × 62 lines (each method id over the methods list's 61 leaves and its
  root). C2-T1n's `prepareWriterSources` at `cc0811538` writes one `select` per (lookup, method leaf).
- Per (theorem, part): `call_part_subset` 23,808 (384 × 62); `sparse_inactive` and `inactive` 23,005 each.
- Per theorem: `activation_root`, `activation_record`, `activation_complete`, `reads`, `words` 384 each. Activation roots
  are the methods with a theorem (`TvEmitter`'s `method(id, …)`, one root a theorem; its reach per (root, target), its
  edges once per (caller, target)).
- The word kinds at guava: `word_head` 2,400, `word_advance` and `word_close` 914, `word_seen` 582 (a search ends at its
  first leaf or node, so these depend on where the queue meets one, not on a bound).

## 7. Files

`docs/notes/c2-t1zj/` (committed):

| File | What |
|---|---|
| `fields.py` | the class-file scan of section 3 |
| `irfields.py` | the IR count of section 3 |
