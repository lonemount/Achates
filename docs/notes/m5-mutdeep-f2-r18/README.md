# M5-mutdeep-f2, round 18's probes (architect, 2026-10-13)

Decision "M5-mutdeep-f2, round 18's form" in `docs/decisions.md`. The round is limited to round 17's reviewer's F39 and the notes N75 to
N78. F39: K (c)'s keep half (round 11's `KeepCode11.java`) still found the nest-hashed classes by regular expressions over B's checkout's
CLI sources, so round 16's F38 shape (one comment, `// nestHash(EvidenceJudge.class)`) emptied M and the keep half passed a B whose
`EvidenceJudge.run` had a `nop` inserted. The repair is the one round 17 made for the listing and K (a): the set comes from `main`'s
compiled code. What the round adds is the reason the third reader was missed, made mechanical: the sentence "nothing reads source text"
was written from memory of what was changed, not from a listing of what is read. So there is **one reader** of the set (`nests18.py`),
which the listing imports and K (a) and the keep half run; and **every check and prototype of the form runs under a tracer of file opens**,
its opens are grouped by kind, and the table of what each reads is derived from the trace and compared with it by the probe, so that a
reader added later that opens source text makes the probe red.

`probes18.sh` runs every section in the foreground, in a clean environment (`env -i`: the JDK's `bin`, the toolchain's `bin` and
`/usr/local/bin:/usr/bin:/bin`), on this branch's code and install, at the lowest CPU priority beside C1's deep run. Its scratch is a new
directory beneath the worktree's `build/` (ignored by git), never `/tmp`, never `ACHATES_CACHE`'s store; no Gradle, no Lean build, no
mutant run, nothing of K0's long listings; every run ends by comparing `/tmp`, `/dev/shm` and `/dev/mqueue` with their listing at its start
(round 15's `scan15.py`). The reviewer's round-17 tools (`tests/fixtures/review/M5-mutdeep-f2/tools`: `Keep17.java`, `synth17.py`,
`Synth17.java`, `Sub16.java`) are read and run, never edited. `probes18.out` is the recorded run: every section once, in one invocation,
0 BAD, nothing left (its first line of each section gives the host's 1-minute load; its last line of each the seconds). Each section was
run alone first while it was built.

## The tracer, and why this one

This container has no `strace` and no compiler, so the brief's first choice could not be installed and a preloaded shim could not be
built; Landlock (round 14's `confine14.py`) refuses reads but lists nothing, so it would have given a yes or no per path, not what was
opened. `ptrace` works from python with `ctypes` (Yama scope 1 allows a descendant), so `opens18.py` is strace's own method in python: the
child asks to be traced, stops itself, installs a seccomp filter that returns `SECCOMP_RET_TRACE` for exactly `open`, `openat`, `openat2`,
`creat`, `execve` and `execveat` and allows everything else (so nothing else is slowed), and execs the command; the tracer follows forks,
vforks, clones and execs, reads each traced call's number and arguments at its seccomp stop (`PTRACE_GET_SYSCALL_INFO`), the path from the
process's memory, and the result at the call's exit stop. The filter is inherited, so a JVM, git, bash or python the command starts is
traced the same way, and a Landlock domain a descendant installs sits beside it (its refusals show as `EACCES`). What it cannot see: a file
inherited as an open descriptor, a read through a descriptor passed from outside, `mmap` of an already open file, a system call made
through another ABI of the processor (the i386 `int 0x80` path, which this container serves; the filter traces `AUDIT_ARCH_X86_64` only;
added 2026-10-13 from round 18's review note), and it swallows the initial `SIGSTOP` of each new tracee. A traced JVM run costs about a second more; K0's copy (100,000 opens) about 25 s.

`kinds18.py` reads a record and groups every successful open by kind (an open the kernel refused is counted apart; an attempt on source
text counts whether or not it succeeded), decided on the path's real target (a link's target) except beneath the tree a line runs on, where
the path as given decides: `A-jars`, `B-jars`, `install`, `own-code` (the check's own program text and the probe's helpers), `declared`,
`git`, `source-text` (the worktree's `.java`, `.kt`, `.lean`, `.toml`, `.md`), `checkout-scripts`, `checkout-other`, `copy-*` (K0's copy),
`tree-*` (the tree a line runs on, inside its bracket), `store`, `class-files`, `scratch`, `shared-cache` (S2), `tmp`, `directories` (no
bytes of a file), `jdk`, `toolchain`, `system`, `other`. It prints each kind's paths (the record caps each kind at 25 with the count of the
rest; the probe's per-check `.kinds` files, and a run without `--limit`, hold every path), then `kinds:`, `source-text:` and `programs:`
lines; exit 1 when source text of the worktree was opened or attempted.

| file | what it is |
|---|---|
| `nests18.py` | The one reader of the hashed side's set: round 17's rule (`refs17.py`'s `nests_from_code`: the class constants `ExtractionMemo.<clinit>` passes to `List.of` for `OWN_CLASSES`, the class constant before each `invokestatic` of `nestHash`, `identity`'s loop, any other reference a stop) as one program whose only input is a jar. `python3 nests18.py A_CLI_JAR X,Y,...` prints `nests: ...` and exits 0 when the set equals the declared list; `STOP:` lines and exit 2 otherwise, and on anything that goes wrong. |
| `classfile18.py` | The class-file and jar reader (`refs17.py` lines 49 to 256 as one module, so the listing and the reader read the format through the same code), with N75 (a `Synthetic` attribute folded into `ACC_SYNTHETIC`, as the JVM and ASM read it) and N76 (a loaded jar with no manifest is a stop). |
| `refs18.py` | The listing: `refs17.py` with the reader replaced by `import nests18` and `nests18.read`; N77 (anything that goes wrong is `STOP: the listing failed: ...`, exit 2); N78 (`--bracket-api OPENER,CLOSER`: every declared bracketing method opens a bracket once, invokes its one target once after it and closes after that, in instruction order; an undeclared method that opens a bracket is a stop). |
| `KeyCode18.java` | K (a): `KeyCode17.java` with its own nest reader removed (`nestsFromCode`, `namesNestHash` gone); the set from `python3 -B nests18.py <A's CLI jar> <declared>`; a crash a stop (N77); no manifest a stop (N76). |
| `KeepCode18.java` | K (c)'s keep half: `KeepCode11.java` with `nests(Path src)` and the checkout argument gone; the set from the one reader; a crash a stop. Nothing else changes: M by rule from the bytecode, each method's instructions compared. |
| `kb18.sh`, `walk18.py` | K (b)'s check and the walker, each with one change found by the crash table (N77): an input that is not there is a stop, where `kb17.sh`'s failed redirection ran its loop on nothing and said "0 paths outside", exit 0, and `walk14.py same` and `empty` walked nothing and said equal or empty, exit 0. |
| `opens18.py`, `kinds18.py` | The tracer and the grouping, above. |
| `proto18.sh` | K0 to K5's prototypes in their short forms: round 15's P42 bodies (`chk_K0` to `chk_K5`, the pass, with `root`, `hitc`, `hit`, `gcopy`, `glist`, `jr`), one section per invocation so that each runs under the tracer as one command; K0's copy and K0's listing split into two sections. Nothing new in it. |
| `probes18.sh` | The probe, its sections below. |

## The sections

| section | what it prototypes, and the attack |
|---|---|
| `reader` | The one reader on the install's CLI jar: the seven names, exit 0. Its stops: another declared list; B's own `nestHash(ConformanceCommand.class)` call site (`Call17`) as if it were `main`'s; a handle to `nestHash` (`Handle17`); a jar that is not there. The three checks each stop naming the reader when it is not there. By grep: the listing imports it and K (a) and the keep half run it; no check holds a reader of its own (`def nests_from_code` outside `nests18.py`, `nestsFromCode`, `nests(Path`: none). |
| `f39` | The reviewer's plant (`tools/Keep17.java`: `EvidenceJudge.run` with a `nop` before its first instruction) against `KeepCode18`: red (`DIFF ... instruction 0: A ACONST_NULL \| B NOP`, exit 1) with the worktree, with F38's comment in a copy of B's sources and the check run from that copy's root (it takes no checkout and reads none), and with `Text17` (a string, a text block, an annotation) and `Call17` beside the `nop` in B's jar; M stays `EvidenceJudge`'s three methods. Round 11's `KeepCode11` beside it for contrast: with the comment's copy, "M, by rule, in B: []", exit 0 (the defect). The listing, K (a) and the shape half pass the plant either way (a keep method's instructions are the keep half's to hold, as the reviewer said). |
| `text` | The comment, a string, a text block, an annotation and B's own call against every other reader once more: the listing (counts 3 and 7, the seven names, nothing of `Text17` or `Call17` listed), K (a), the shape half and the keep half unchanged; the reader pointed at B's jar as if it were `main`'s stops in each of the three; every check run from the root of the copy that holds the comment: unchanged. |
| `n75` | The reviewer's `synth17.py` on `Bracket16.operation` (a `Synthetic` attribute, flags untouched): the JVM says synthetic (`Synth17`); the listing now stops ("is synthetic"; round 17's allowed it with no `[synthetic]`), the unpatched one allowed; the shape half stops as before. |
| `n76` | A CLI jar with no manifest: the listing and K (a) each stop (round 17's passed it); the JVM loads it. |
| `n77` | A jar whose local header names an entry differently from its central directory: the listing's stop, exit 2, standard error empty (round 17's was a traceback, exit 1); K (a) reads the central directory as the JVM does and passes. The crash table: every check and prototype of the form on an input it cannot read, its exit printed; none may exit 0. It found three that did (K (b), the walker's `same` and `empty`), kept as the "what the table found" lines; `kb18.sh` and `walk18.py` stop. |
| `n78` | A stand-in bracket API (`Bracket18Api.open`, `close`) and four shapes compiled against it: a method that opens, invokes its one target and closes (declared: allowed); declared but opening nothing (a stop); opening a bracket but not declared (a stop); the target before the open (a stop). Without `--bracket-api`, the declared method that opens nothing is allowed: what N78 found, round 17's reading. |
| `r17r` | The reviewer's `a4` and `r16` shapes (`probes17r.sh`, read, not edited) against round 18's checks: picocli's versioned entry with other bytes (K (a) red; the listing does not read the jar); `Sub16 judge` (the listing one stop, the shape half red twice and a stop, K (a) and the keep half the same); `Sub16 mr` (three stops in the listing and in K (a)). |
| `trace` | Every check and prototype under the tracer, one command each: the listing, the reader, the reflective sites' listing (`refs14.py --reflective`), K (a), K (b) (git's listing of the changed paths, then the check), the shape half, the keep half, the control-line check, the prototypes' compilation, K0's copy, K0's listing (t0's route), K1, K2, K4, K3 (the hit rule), K5d, the pass below a stand-in of S2. For each: its exit, the seconds, the records, the `kinds:` line, the `source-text:` and `programs:` lines, and every kind's paths (capped). The table's row is the `expect` on the kind names; a second `expect` on each: no source text of the worktree opened or attempted. The prototypes' verdicts under the tracer are P42's. One `expect` over all: source text 0, S2 0, the reader opened by the listing, K (a) and the keep half. |
| `plant` | A reader that opens source text: round 11's `KeepCode11` (51 `.java` files beneath `frontend/cli/src/main/java`); a copy of `KeepCode18` with one `Files.readString` of `ExtractionMemo.java` added; a copy of `refs18.py` with one `open()` of `versions.toml` added; a copy of `kb18.sh` with one `cat` of `PLAN.md` added. Each: the verdict unchanged (exit 0), the trace's comparison red (source text opened, `kinds18.py` exit 1). |

## The table of what each check reads, from the trace

The kinds each check opened in the recorded run (`probes18.out`, section `trace`; counts there). The row of round 17's table of
assumptions that holds each kind, or round 18's new row, is in the decision's item 3 (c).

| check | kinds opened |
|---|---|
| the listing (`refs18.py`) | A-jars (the nests jar), B-jars, own-code, directories, system |
| the reader (`nests18.py`) | A-jars, own-code, directories, system |
| the reflective sites' listing (`refs14.py --reflective`) | B-jars, own-code, directories, system |
| K (a) (`KeyCode18`) | A-jars, B-jars, own-code (the reader among them), jdk, directories, system |
| K (b): git's listing of the changed paths | git, directories, system |
| K (b): the check (`kb18.sh`) | declared (the list), own-code, system |
| K (c)'s shape half (`Shape17`) | A-jars, B-jars, declared (the bracketing declaration), own-code, jdk, directories, system |
| K (c)'s keep half (`KeepCode18`) | A-jars, B-jars, own-code (the reader among them), jdk, directories, system |
| the control-line check (`control16.py`) | declared (the two files), own-code, directories, system |
| the prototypes' compilation (`hitc`) | own-code, install, class-files (written), scratch, jdk, directories, system |
| K0's copy (`gcopy`) | git (the worktree's objects, by `git archive`), copy-source-text, copy-scripts, copy-other, copy-git (every file of the copy, by `tar` writing it and by `git add` hashing it), install, own-code, directories, system |
| K0's listing (t0's route on the copy) | copy-source-text, copy-scripts, copy-other (every file of the copy, by the route's own `sha256sum` of the tree for the memo key and its greps), copy-git, store, scratch, own-code, jdk, toolchain, directories, system |
| K1, K2, K4 (`jvm-run --heap-check` lines, the walks) | install, checkout-scripts (`bin/achates`, the launcher), class-files (the unit), scratch, store, own-code (`confine14.py`, `walk18.py`, `proto18.sh`), jdk, directories, system |
| K3 (the hit rule, `Hit14 hit`) and the pass (`Hit15 pass`) | install, class-files, store, scratch, tree-source-text and tree-other (the tree the conformance line runs on, beneath the scratch root: the Lean project's `lakefile.toml` and `.lean` files, the cases, the values; read by the line inside its bracket), tmp (the line's `/tmp/achates-conformance-<op>-<x>`, N68), own-code, jdk, toolchain, directories, system |
| K5d (`Hit14 k5d`) | install, class-files, store, scratch, own-code, jdk, directories, system |

Source text of the worktree: opened by no check and no prototype (0 of 18 traces). S2: opened by none. Where a check's own process
reads what the kinds call source text, it is the copy's (K0: hashed and grepped by the route, which is `main`'s scripts, on B's tree,
which is what K0 lists the route on) or the tree a line runs on (K3, the pass: the conformance line's own inputs, inside its bracket),
never the worktree's, and never read by the check's own code to decide anything.

## What the trace did not cover

Round 15's `gate` and `deep` listings (K0 on the gate's and the deep route: eight minutes, not run beside C1's deep run; their record
stands, and the t0 route traced here is the same listing on the shortest route); K (d)'s real runs (the K1 to K5 lines over the real
suites, hours; the short forms traced are P42's one-unit lines); the pass over the real S2 (a stand-in here); the builder's code (nothing
is built; the prototypes are traced, and the builder's self-test runs its checks under the same tracer by the decision's item 8); opens the
tracer cannot see (a descriptor inherited or passed in, `mmap` of an open file, a read by a process outside the traced tree, a daemon);
and the reviewer's own shapes beyond those of `probes17r.sh`.

Amended 2026-10-13, from round 18's review note (changing nothing round 18 approved; decision "M5-mutdeep-f2, after round 18"): a system call made through another ABI of the processor, here the i386 `int 0x80` path, which this container serves, is not seen by the trace (`opens18.py`'s seccomp filter traces `AUDIT_ARCH_X86_64` only); none of the checks or prototypes makes one; not claimed.

How to run (from the worktree's root): `bash docs/notes/m5-mutdeep-f2-r18/probes18.sh` for every section (194 s in the recorded run, at
a host 1-minute load of 1.7 to 3.0 beside C1's deep run), or name sections (`reader f39 text n75 n76 n77 n78 r17r trace plant`). `KEEP=1`
keeps the scratch (the per-check records and `.kinds` files); `LIMIT=100000` lists every path in the output. The prototypes are not the builder's code: the builder builds
its own after a round that finds nothing, by the decision's item 8. Output paths are masked as `<scratch>`, `<worktree>`, `<repo>`,
`<jdk>`, `<toolchain>`, `<cache>` and `<S2>`.
