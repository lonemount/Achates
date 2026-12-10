# Reviewer fixtures: M6-F7 (round 1)

The task: the test writer's three assembler fixtures `tests/fixtures/java/spec/AllStatic{Link,New,Field}.asm` (catalog 3.16, group
none, `milestone: M6`) and the triage step's goldens of them: 3 IR documents, 3 manifests, 15 Lean modules and 3 evidence results under
`tests/fixtures/expected/*/assembler/java/spec/`. No product code changed.

**The property** (`docs/ir-spec.md` L12, L31, L32; `docs/fixture-format.md` 3.1, 10, 12.1; `docs/ownership.md` 6 and 8;
`docs/naming.md`). A class that declares all eleven names and descriptors of `java.lang.Object`'s methods as `static` overrides
nothing (JVMS 5.4.5), so the JVM defines and links it, and Link(T) of L12, which looks up `achates;link` and resolves no member of T
("no declaration in T's hierarchy decides the outcome"), says *linked*. So the methods that L12 (the method's own class), L31 (`new`)
and L32 (`getfield`, `putfield`) read it for are lifted, and accepted; the static `hashCode()I` is no `object-methods` entry (KD4 reads
the instance flag). Their goldens are what the texts give, the same as for the class without the eleven methods, and each golden agrees
with the header and with the others.

| Check | What | Power |
|---|---|---|
| 1 | `tools/reading7.py`: the goldens against `expected/reading.txt` (the reviewer's reading, from the texts: IR records and class records, manifest entries, evidence entries, the Funs.lean functions) and the rules tying them together: `ir_sha256`, one entry per record, the header's parts and 12.1, the five Lean modules (registry, `«#call»`s, `«#fmt»`s, Types' structures and zero objects, Consts) | 21 plants in memory (an `OBJECT_METHOD` on the static `hashCode`, `closed_world` added or dropped, `unshared(p0)` dropped, reads, returns, writes, callees, the digest, a constant, `cha`, a call of `Object.<init>`, a missing `check.nonnull`, a `line`, kind `final`, two evidence plants, four Lean plants) |
| 2 | the twins (`tools/listings7.py twins`: the listings without the eleven static methods, AllStaticLink's judged `hashCode` kept) through `fixtures build` and `fixtures golden` in a scratch root holding the committed goldens: 3 IR, 3 manifests, 15 Lean modules equal byte for byte | the plant `hash8` (the twin's `hashCode` returns 8) differs in the IR, the manifest's digest and Funs.lean |
| 3 | `tools/Link7.java`, the JVM alone: the three class files (version 61.0, `ACC_PUBLIC|ACC_SUPER`, so leaf classes; super `Object`; the eleven, each `ACC_PUBLIC|ACC_STATIC`, once); Link(T) in L12's own form (fresh platform-parent loader, `Class.forName(T, false, l)`, `privateLookupIn(T).findStatic(T, "achates;link", ()V)`, NoSuchMethodException caused by NoSuchMethodError) linked for the five classes; the values at edge inputs; on the objects, `hashCode`, `toString`, `equals`, `getClass` are Object's | a link through any of the eleven names instead of `achates;link` ends with a handle on each all-static class (33 of 33), so the fixtures tell such a link apart; 39 near-miss classes as `expected/link-near.tsv` pins, both outcomes |
| 4 | the near misses (`tools/listings7.py near`: twelve variants of each all-static class, `All` or one of the eleven made an instance method) through the CLI: `tools/near7.py` against `expected/near.txt`, written from L12, L31, L32 and 7.1 before the run | 56 records, 32 accepted and 24 refused at the instruction (`UNSUPPORTED_INSN:new@0` with `UNKNOWN_EXTERNAL:<init>@5`, `:getfield@1`, `:putfield@6`), and 6 runs stopped (an entry whose own class does not link) |
| `--deep` 5, 6 | `evidence` on the twins equal to the committed results; `fixtures golden --no-cache`, and `evidence` with an empty cache, the deep profile and seed 7, on the three | |

**Plants in the product** (round 1, scratch installs with `JvmVerifier.java` edited, not committed; `docs/reviews/M6-F7.md`): a Link
that forces linking by resolving an Object member (`findVirtual(c, "hashCode", ()I)`, a handle taken as linked) is caught by checks 2
and 4 and by the three fixtures themselves (`fixtures golden`: AllStaticLink stops, `make` and `read` refused); a Link that takes a
load failure as linked is caught by check 4 alone (the ACCEPT fixtures cannot see a link that says linked too often).

Needs java (the pinned JDK 21), python3, `bin/achates`, and the class files of `fixtures build --out build/fixtures` (built when missing).
About 13 s wall and 18 CPU s alone (lane S2, load 5); `--deep` about 31 s wall. Not timed. `reads` declares what it reads.

Files: `run.sh`, `reads`, `tools/{reading7.py,listings7.py,near7.py,Link7.java}`, `expected/{reading.txt,near.txt,link-near.tsv}`. No file
here carries the fixture marker: the probe listings are written into scratch roots only.

**M12-T4 (reviewer, 2026-10-30): sets before the gate, the seven-module package.** M12-T4 changed every generated package from five modules to seven (docs/naming.md "The package": `Ir` and `Tv` new; `Main` imports `Ir` and has the `--sem print` and `--sem run` arms of "The IR semantics"). `tools/reading7.py`: a package holds its five modules and `Ir.lean`, `Tv.lean`; Main is the seven-module Main; the twins' `golden Lean` count is 21, was 15 (three packages of seven), in the gate part and in the deep one. Run alone on the branch: exit 0.
