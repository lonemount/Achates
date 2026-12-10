# Review set M6-T2g: rounds 1 to 3 (the class-path index)

The reviewer's fixtures for rounds 1 to 3 of M6-T2g (`docs/reviews/M6-T2g.md`, "Round 1", "Round 2", "Round 3"): the class-path index of
`docs/ir-spec.md` 2.6 (CP1 to CP4, "One reading", P2k, "Stops and their order") as `frontend/lift`'s `PathIndex` builds it,
against the pinned JVM, through `bin/achates extract` and `bin/achates check`. No file carries the fixture marker. The checks
are of the index, judged by the JVM and by the same run without the planted file. No golden; no pinned product message but
F3's and F4's CP4 line, which is the index's own stop form.

**The property.** Every class file of every element of the parsed class path is read through the shared reader in 2.6's order,
and the first stop is the run's tool failure. A class that the JVM defines from that class path is an analysed class and is
counted (2.6's words, "One reading": leaving one out can make `p.Base` a false leaf, and the accepted model can then be wrong).
A module descriptor "declares no class" and claims no class name that the JVM does not look it up under.

| File | What it is |
|---|---|
| `java/p/q/Base.java` | `p.q.Base`, of kind `class`, with a field `x` and `f() = 1` |
| `java/p/q/A.java` | `p.q.A extends Base` at `p/q/A.class`, the path the JVM looks `p.q.A` up at; `f() = 2` |
| `java/p/q/Use.java` | the entries: `call(Base b) = b.f()` (an `invokevirtual` that L34 resolves over the analysed classes) and `get(Base b) = b.x` (lifted, so the class set holds `Base` and, by rule 4, `A`) |
| `java/Witness2g.java` | the JVM's answer on a class path (`java -cp`): where `p.q.A` is defined from, `call(new A())` and `call(new Base())`, or the error that loading `p.q.A` ends with |
| `tools/review2g.py` | builds the forms (directories, jars with `zipfile`), a module descriptor compiled by `javac` from `module review.m6t2g {}`, runs the witness and `bin/achates extract --closure` / `check` on each, and judges |
| `run.sh` | compiles and runs `tools/review2g.py`; exit 0 when every check is ok. About 31 CPU s, no wall-clock limit |

## F2: a module descriptor at a path that no binary name has takes a class's name

`PathIndex.add` keys each entry by `binaryName(relative)`, its path with `/` read as `.`. A module descriptor is exempt from CP4,
so one at `p/q.A.class`, `p.q/A.class` or `p.q.A.class` is kept, and it takes the name `p.q.A` when it comes first (so does a
file without the magic there): in one
element, `.` (0x2E) sorts before `/` (0x2F), so `p/q.A.class` precedes `p/q/A.class`. A descriptor's name is no analysed class,
so `classes()` leaves `p.q.A` out, while the JVM, which looks `p.q.A` up at `p/q/A.class` only, defines it. On `main`, the index
counted it (`ClassPath.of`: names `[p.q.A, p.q.Base, p.q.Use]`; the branch's: `[p.q.Base, p.q.Use]`).

Checks (each form is a base class path plus the descriptor; the JVM's answer and the run's outcome must equal the base's):

| Form | The descriptor | On the branch at round 1 (`f408184bb`; ok since the repair `e2d3bd73a`) |
|---|---|---|
| `dotfile-dir` | `p/q.A.class` in the directory beside `p/q/A.class` | no record of `p.q.A`; `call`, `get` and `Base.f` ACCEPTED, `call` lifted as `cha` to `p.q.Base#f()I` (1) where the JVM returns 2 on `new A()`; the base refuses `call` (`UNRESOLVED_DISPATCH`) and `get` (`UNSUPPORTED_TYPE`) |
| `dotdir-jar` | `p.q/A.class` in the jar | as above |
| `own-element` | a first element holding only `p.q.A.class` | as above |
| `empty-dotfile` | not a descriptor: an empty file (no magic, "defines no class") at `p/q.A.class` beside `p/q/A.class` | the run stops: `p.q.A: the class file cannot be read: a structure is cut short ...`, the empty file's CF3 failure under the name it took; the JVM defines `p.q.A` from `p/q/A.class`, and `main`'s index read `p/q/A.class` for that name. A stop the text does not make (the sound direction): the same cause, the same repair |
| `mr-empty` | `META-INF/versions/9/p/q.A.class` in a multi-release jar whose versioned `p/q/A.class` is empty | the base stops (CF3, the empty file under its name `META-INF.versions.9.p.q.A`); the form writes a document: the descriptor took that name and the file's own rule no longer applies. The JVM throws `ClassFormatError` on both |

The anchors: on `base-dir` and `base-jar`, the document holds `p.q.A` with super `p.q.Base` and `call` is not accepted.

**Repair (the builder's):** an entry claims a class name only at the path the JVM looks that name up at (`n.replace('.', '/') +
".class"` equal to its path); an entry at a path that no binary name has (a `.` inside a segment, an empty segment) claims none.
A module descriptor at exactly `p/q/A.class` keeps blocking `p.q.A`, as the JVM's first hit. A stop of such a descriptor would be
a rule the text does not have: CP4 excepts module descriptors.

## F3: the pin's byte comparison reads later elements before the earlier ones are inspected

`PathIndex.create` first reads every element whose size equals the pinned jar's, to compare bytes, and only then inspects the
elements in order. A first element with a CP4 stop and a later file of exactly the pinned jar's size that cannot be read: the
run ends with that file's `AccessDeniedException` (exit 1, a stack trace), not the first element's CP4 stop, which "Stops and
their order" makes the diagnostic. With a file of another size the order holds (`other-size`, the control).

**Repair (the builder's):** an I/O failure of the comparison does not end the run there; the element is then not the pin, and its
own inspection, in its order, fails.

When the user can read a file of mode 000 (root), F3 cannot be shown and the set says `skip F3`.

## F4 (round 2): a failure of reading a directory flat overtakes an earlier class path's stop

`PathIndex.directory` walks the whole directory (`Files.walk`, links followed) and sorts its files before it inspects any, so a
failure of the walk anywhere in the element ends the run before a class file at an earlier path in ascending UTF-8 order is
read. 2.6, "Stops and their order": "Inspect class paths in ascending UTF-8 order ... A read failure stops there as CF3 does.
The first failure under that order is the diagnostic"; "Held and not claimed": "A directory is read flat, with links followed
as the pinned JVM follows them; ... a link that loops stops". Every path beneath the link or the subdirectory sorts after
`a/Wrong.class`, so its CP4 stop is the first failure under that order. A jar's entries and a directory's files that cannot be
read are already in their turn (F3's repair; `aReadFailureIsCf3sStopAndTheFirstFailureInOrderWins`); the walk's own failures
are not. Element `e1`, then the classes (`[e1, cls]`), entry `call`:

| Form | `e1` beside `a/Wrong.class` (says `p/q/Base`: CP4) | Want | On the branch |
|---|---|---|---|
| `loop-after` | a link `zloop -> .` (the element itself, as `review/M6-T2a`'s `symlink-loop`) | exit 2, the CP4 line | exit 1, `pipeline aborted`, `FileSystemLoopException: <form>/e1/zloop` |
| `unlisted-after` | a subdirectory `z` of mode 000 (holding `z/w/X.class`) | exit 2, the CP4 line | exit 1, `pipeline aborted`, `AccessDeniedException: <form>/e1/z` |
| `loop-before` (control) | the link at `0loop` | that failure is the diagnostic (not CP4) | as wanted |
| `unlisted-before` (control) | the subdirectory at `0` | that failure is the diagnostic (not CP4) | as wanted |

Both stop the run and write no document (the sound direction either way): the defect is the diagnostic, as F3's was. The
controls make the checks see the order rather than whether a walk failure stops. When the user lists a directory of mode 000
(root), the `unlisted` and `unsearchable` forms say `skip F4`.

Round 3 adds three forms that hold on the repair (`9b9b99ab1`) and keep its two parts caught: the third kind of failure that it
names, a file whose attributes cannot be read, and a failure's place before every path beneath it rather than at its own path.

| Form | `e1` | Want | At round 3 |
|---|---|---|---|
| `unsearchable-after` | `a/Wrong.class` and a subdirectory `z` of mode 400 (`r` without `x`: it lists, but `z/w`'s attributes cannot be read) | exit 2, the CP4 line | as wanted; round 2's walk: exit 1, `AccessDeniedException: <form>/e1/z/w` |
| `unsearchable-before` (control) | the subdirectory at `0` | `AccessDeniedException: <form>/e1/0/w` | as wanted |
| `unlisted-sibling` | `zz.class` (says `p/q/Base`: CP4) and a subdirectory `zz` of mode 000: `zz` < `zz.class` < `zz/` in UTF-8 order, so `zz.class` precedes every path beneath `zz` | exit 2, the CP4 line of `zz.class` | as wanted; a failure kept at `zz` (no `/`): exit 1, `AccessDeniedException: <form>/e1/zz` |

The power of the round-3 set, each in a scratch install (HEAD's install with `PathIndex` recompiled into `lib/lift-0.1.0.jar`;
not committed): the repair with a failure kept at its own path (no `/`): 1 FAIL (`unlisted-sibling`); round 2's `PathIndex`
(`30f7c6d61`, `Files.walk`): 4 FAIL (`loop-after`, `unlisted-after`, `unsearchable-after`, `unlisted-sibling`); HEAD: 0.

**Repair (the builder's):** read the directory flat with each failure of the walk kept at its path (a link that loops, a
directory that cannot be listed, a file whose attributes cannot be read), placed before every path beneath it (its path and
`/`), and inspect the element's class paths and those failures in one ascending UTF-8 order: the first of them ends the
inspection. A failure that sorts first stays the failure it is now (the controls). Planted in a scratch install
(`Files.walkFileTree` with `FOLLOW_LINKS`, `visitFileFailed` and `postVisitDirectory` recording `relative + "/"` in the sorted
map beside the regular files, an I/O failure thrown in its turn): every check of the set is ok, F1 to F4.

## Tried, held (round 1)

- The planted repairs of both findings (a scratch install, `PathIndex.add` keyed by the lookup path, the comparison's I/O failure
  taken as "not the pin") make every check ok.
- A multi-release jar whose versioned `p/q/A.class` is empty: the run stops (CF3 under the entry's name), the base of `mr-empty`.
- A module descriptor at exactly `p/q/A.class` in a first element: the JVM throws `NoClassDefFoundError` for `p.q.A` ("not a
  class because access_flag ACC_MODULE is set"; no later element tried) and the index leaves `p.q.A` out, so no `p.q.A` is
  definable from the class path and the accepted `cha` model of `call` is right for every receiver the JVM can make.

## Tried, held (round 2)

- The repairs of F2 and F3 (`e2d3bd73a`): every round-1 check is ok on the branch. A descriptor or an empty file at a path no
  binary name has claims nothing, so `p.q.A` keeps its record and `call` is refused as on the base; the descriptor at exactly
  `p/q/A.class` still blocks; the multi-release CF3 stop of the empty versioned `p/q/A.class` stays; an unreadable file of the
  pinned jar's size waits for its turn.
- Paths the JVM looks a legal binary name up at satisfy `classPath` exactly (HotSpot's legal class name: no `.`, `;`, `[` in a
  segment, no empty segment), so the claimed names are the JVM's lookups. A first hit that the JVM cannot define (a jar's
  directory entry `p/q/A.class/`, which `ZipFile.getEntry` returns for `p/q/A.class`: `ClassFormatError`; a directory named
  `A.class`: `ClassNotFoundException`; a link to `/dev/null`: `ClassFormatError`) leaves the later element's `p.q.A` counted and
  `call` refused: an over-count, the sound direction (2.6: "These rows are not a claim that every indexed class loads
  successfully").
- A non-magic file at a lookup path still claims its name and stops the run at `World.index` (CF3's existing failure), also before
  the pinned jar under a trusted name (`kotlin/jvm/internal/Intrinsics.class` empty: P2k counts it not, the run stops at its read).
  A stat failure inside a directory (`r` without `x`) is a walk failure, not a silent skip.

## Tried, held (round 3)

- The repair of F4 (`9b9b99ab1`): every check of rounds 1 and 2 is ok, and so are the three round-3 forms.
- Links that the walk's attribute fallback makes no file, against the JVM (`Witness2g`): a link to itself at `p/q/A.class` and a
  two-link cycle `A.class -> B.class -> A.class` in a first element. The JVM's `File.exists` is false for both and it defines
  `p.q.A` from the classes; the index reads them as no file and counts that `p.q.A` (the run is the base's). With no later
  `p.q.A`, the JVM throws `ClassNotFoundException` and `call` is accepted as on a class path without `A`. The text's "a link
  that loops stops" is the directory cycle (`review/M6-T2a`'s `symlink-loop`, N21), which stops (`loop-*`).
- A FIFO at `p/q/A.class` in a first element, with a writer of `A`'s bytes: the JVM reads its length as 0 and throws
  `ClassFormatError: Truncated class file`; the index reads no file there (not regular), so a later `p.q.A` is counted (an
  over-count) and, with none, nothing that the JVM can define is left out.
- Walk failures in other places, each after `a/` and so CP4 first: a link to a directory of mode 000 outside the element; a
  link `y/l -> ..` after `y/B.class`; a link out of the element whose target links back to the parent (the walk then reads
  the parent's other directories, mode-000 ones included, all beneath `zo/`). Beside a looping link `zl`, `zl!.class` (`!` <
  `/`) is CP4 first; so is `zz!/W.class` beside `zz` of mode 000. A dangling link before `a/`: no file. Two elements: a first
  element whose only content is a looping link stops with that failure, before a second element's CP4; reversed, CP4.
