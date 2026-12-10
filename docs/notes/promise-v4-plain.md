# Promise v4 in plain words

*A summary; the promise text decides.*

**What Achates promises.** When Achates accepts a method, it writes a Lean function that describes it. On any run that meets the method's listed assumptions (say, no null or shared arguments), the method on the Java virtual machine (JVM) and the function end alike: same result and argument changes, same exception class, or both never ending. Nothing proves this yet; tests check it, and refused methods get no promise.

**It holds only when:**
- **The pinned JDK:** Temurin 21.0.12.1+1 for Linux on x64, known by its files (no `lib/src.zip`; `.jsa` files not compared), wherever they lie, whoever owns them. Other JVMs: correction 5.
- **Default settings:** no JVM option or system property changes what a called JDK or Kotlin method does (the tests' own settings, at their values, aside).
- **Nothing tampers with the JDK or the run:** every class the call uses keeps its own bytes (no redefinition, no agent); no Flight Recorder recording or debugger write during the call.
- **Your other processes keep out:** none writes into the JVM (its counters file, say) or alters it with a signal during the call.
- **The pinned Kotlin library:** for Kotlin code, its classes come only from the pinned jar, its own lambdas aside (new; narrower for code accepted today).

**New in v4:** sealed abstract classes (not interfaces) as parameters, results and fields, and calls into Kotlin's standard library.

**Nine corrections of v2** (approved 2026-10-05). *Narrower* is safer: fewer runs covered. *Wider* covers more. Items 1 to 4 are about JDK and Kotlin library classes.
1. Changed before the call, not just during it, or a Flight Recorder recording during the call: out. Narrower.
2. From a cache with other bytes (custom, stale, or rebuilt, like this container's): out. Narrower.
3. Rewritten by an agent, patched, or replaced via the boot class path: out. Narrower.
4. Items 1 to 3 also cover classes the call only consults (in a cast, say). Narrower.
5. Another JVM counts only if the pinned JVM would end alike, or its classes and steps match. Both ways (older Java versions can now count).
6. A setting that changes a called method (one reading the class path, say): out. Narrower.
7. A native method is judged by all it changes (a rebound one turned 7 into 99). Narrower.
8. Only documents extracted on the pinned JDK count, and Achates now checks that. Narrower.
9. The pinned JDK is one build, by its files; its Windows build is another JVM. Both ways.

**What you take on by approving.**
- Every accepted method moves to v4; if you decline, v2 stays and the new features wait.
- Change the installed JDK only by ordinary installs and writes; after any change that may leave file times unchanged, delete its check record in every Achates store.
- Let only people you trust write an Achates store: a writer can fake results and checks.
- Root, `sudo`, user mounts, the disk under the system, the C library: the machine's to keep.

**What v4 does not promise.**
- Who sent a test reply or wrote a stored result: Achates checks a reply's form, not its sender.
- Shelter from other processes of the same user: they can fake test answers or write the store, falsifying test records, not runs or models.
- That code in a test JVM starts no recording and rebinds no native method (not yet checked).
- Edited documents, or ones from another JVM (none shows which); arguments after an exception.

Approving means these are the rules Achates is held to from now on.


---

## For the reviewers: where each line comes from

Written for the person (M6-P1, architect, 2026-10-15) at their request of 2026-10-14, about 17:10: "It is hard to understand the promise text." It changes no promise file, decision or plan. Each row names a line of the page by its lead words, the text that it summarises (section 3 of `assumptions.md` is its standing conditions), and the item of the list that the person confirms, `docs/notes/promise-v4-summary.md` 28.5. Labels appear only here.

| Page line | Promise text | 28.5 |
|---|---|---|
| A summary; the promise text decides | 28.5's preface ("where the text's words differ, they decide") | — |
| What Achates promises, sentence 1 | `soundness.md` 1 (*An accepted method*; *The generated Lean function*) | — |
| sentence 2 (the run, the assumptions, ending alike) | `soundness.md` 2, 3.1 to 3.3; `same-behavior.md` 1 and 3; `assumptions.md` 2 (`nonnull`, `disjoint`, `unshared`) and 3 (*Two kinds of condition*) | — |
| sentence 3 (no proof; tests; refused) | `soundness.md` preamble (*The claim is not a theorem*), 1 and 4 (`REJECTED`), 7 | — |
| It holds only when | `assumptions.md` 3 (*An execution satisfies A*) | — |
| The pinned JDK | `assumptions.md` 3, condition 1, *The JVM*; `soundness.md` 1 | B13 |
| Other JVMs: correction 5 | `assumptions.md` 3, *Another JVM* | B5 |
| Default settings | condition 2, *With the default options and system properties* (*The evidence's options*; *Every other option and system property*) | B6 |
| Nothing tampers with the JDK or the run | condition 1, *The analysed classes*, *Nothing outside the JVMS*, *The platform classes*, *The Flight Recorder* | B1 to B4 |
| Your other processes keep out | `assumptions.md` 5, *The controlled launch* (the counter file; a signal, "outside A by the debugger's condition"); condition 1, *Nothing outside the JVMS* | C11, C12 |
| The pinned Kotlin library | `soundness.md` 3.1 (*The classes of the standard library's packages*) and 5, item 2 (the hidden-class exception) | A3 ("corrects v2, narrower") |
| New in v4 | `same-behavior.md` 2 (the node's row); `assumptions.md` 1 (*Node of a closed hierarchy*) and `closed_world`, case 3; `soundness.md` 5 (*Externals*); condition 2's list | A1, A2 |
| Nine corrections of v2 (header) | the summary's 20.5, items 1 to 8, with 26.6, item 9: the whole list of what changes v2's meaning (28.6) | B1 to B8, B13 |
| 1 | condition 1, *The platform classes* and *Nothing outside the JVMS* ("before the activation as well as during it"); *The Flight Recorder* | B1 |
| 2 | *The platform classes* (an archive that holds other bytes; "a default archive dumped again") | B2, B11 |
| 3 | *The platform classes* (a class-file transformer; `--patch-module`; `-Xbootclasspath/a`) | B3 |
| 4 | *The platform classes* (the set: classes that a step only reads) | B4 |
| 5 | *Another JVM* (*Its own conditions*; the first way; the second way) | B5, B0 |
| 6 | condition 2, *Every other option and system property* (`java.class.path`) | B6 |
| 7 | condition 2, *A native method* (7 and 99, measured) | B7 |
| 8 | `soundness.md` 1, *The JVM that `achates extract` runs on* | B8, C2, C3 |
| 9 | *The JVM*; `soundness.md` 1 and 7 | B13 |
| Every accepted method moves to v4 | — | B9, B10, D2 |
| Change the installed JDK only by ordinary installs and writes | `assumptions.md` 5, *The controlled launch* (the record's key; a change that leaves the times as they were) | C4 to C6 |
| Let only people you trust write an Achates store | same (a record or a result that the runner did not write) | C7 |
| Root, `sudo`, user mounts, … the C library | same (the three routes that it does not close) | C8 to C10 |
| Who sent a test reply or wrote a stored result | same (the socket: "it does not tell who wrote a reply"; the Lean programs' lines) | C17, C18, C7 |
| Shelter from other processes of the same user | same ("None of the writes changes what an execution of the JVM is"); `soundness.md` 6.3 | C12 |
| That code in a test JVM … | same (code that runs in the JVM itself; "the census's, still deferred"); `soundness.md` 7 | C13 |
| Edited documents, or ones from another JVM; arguments after an exception | `soundness.md` 1 and 4; `same-behavior.md` 3.2 | B8 |
| Approving means … | each file's header (a `DRAFT` until `APPROVED.lock` holds its hash, and the promise from then on) | D5 |

*Choices of wording, for the reviewers.* "Nine corrections" is the summary's whole list of what changes v2's meaning (20.5 with 26.6). B11 is in correction 2, as 28.5 marks it "with B2"; A3, which 28.5 also marks "corrects v2, narrower" for a Kotlin build's methods, is on the page's Kotlin line, marked "new; narrower". Plain words stand for the text's terms: "class cache" for a class-data-sharing archive; "setting" for a JVM option or a system property; "an agent" for a class-file transformer; "no null or shared arguments" for `nonnull`, `disjoint` and `unshared`; "the tests' own settings, at their values" for section 5's command-line options with the values that it gives; "a change that may leave file times unchanged" for one that keeps the check record's key; "its own lambdas" for the hidden classes of (C). Each list of examples is examples, as in the text (correction 3 names the boot class path, not the system class path). Correction 5 says when another JVM can count, not every condition of the two ways, and "older Java versions" is one of the three places where it is wider. The page leaves out what moves no run across the promise (A4 to A6, B12, C14, C15), the options not taken (C16), the order of the merges (D1), and what stays beside it (D3, D4).
