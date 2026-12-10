#!/usr/bin/env python3
# M7-P1: promise v5, layout only (round 2: the repairs after round 1 of both reviews, each marked "round 2"). Builds the v5 files of docs/promise from the v4 text (commit V4), by moving whole sections and
# rewriting the references that the move breaks; every substitution asserts its count. Run from the repository root: python3 -I docs/notes/promise-v5-build.py
import re, sys, pathlib
P = pathlib.Path('docs/promise')
import subprocess
V4 = '90d0a0fc1'  # Merge M7-plan: the v4 package that docs/promise/APPROVED.lock hashes
def v4(f): return subprocess.run(['git','show',f'{V4}:docs/promise/{f}'],capture_output=True,text=True,check=True).stdout
S = v4('soundness.md'); A = v4('assumptions.md'); B = v4('same-behavior.md')
LOG = []

def rep(text, old, new, n=1, where=''):
    c = text.count(old)
    assert c == n, f"{where}: expected {n} of {old!r}, found {c}"
    LOG.append((where, old, new, n))
    return text.replace(old, new)

def section(text, start_pat, end_pat):
    """Lines from the heading matching start_pat up to (not including) the heading matching end_pat (or EOF)."""
    lines = text.split('\n')
    i = next(k for k, l in enumerate(lines) if re.match(start_pat, l))
    j = len(lines)
    if end_pat:
        j = next(k for k, l in enumerate(lines) if k > i and re.match(end_pat, l))
    return '\n'.join(lines[i:j]).rstrip('\n') + '\n', i, j

def cut(text, start_pat, end_pat, forward):
    lines = text.split('\n')
    i = next(k for k, l in enumerate(lines) if re.match(start_pat, l))
    j = len(lines)
    if end_pat:
        j = next(k for k, l in enumerate(lines) if k > i and re.match(end_pat, l))
    return '\n'.join(lines[:i] + forward.split('\n') + lines[j:])

# ---------------------------------------------------------------- the moved blocks (from v4)
# soundness 7 -> evidence-assumptions 1
ev1, _, _ = section(S, r'^## 7\. The evidence', r'^## 8\. ')
ev1 = ev1.replace('## 7. The evidence', '## 1. The evidence', 1)
ev1 = rep(ev1, "(`assumptions.md` section 5, but for the routes", "(section 3, but for the routes", 1, 'ev1')
ev1 = rep(ev1, "still deferred: `assumptions.md` section 5)", "still deferred: section 3)", 1, 'ev1')
ev1 = rep(ev1, "out of the inputs (`assumptions.md` section 5)", "out of the inputs (section 3)", 1, 'ev1')
ev1 = rep(ev1, "(`same-behavior.md` section 5)", "(section 4)", 1, 'ev1')
ev1 = rep(ev1, "(section 6.3)", "(section 2)", 1, 'ev1')
ev1 = rep(ev1, "during it (section 2)", "during it (`soundness.md` section 2)", 1, 'ev1')
ev1 = rep(ev1, "(section 3.4)", "(`soundness.md` 3.4)", 2, 'ev1')
# round 2 (reviewer F1, second opinion F2): M6-G4's R1 wording, the one wording change of the moved text
ev1 = rep(ev1, "On every differential run and every fixture (from M3)", "On every differential run and every verdict fixture with class files, whose verdict is about code that the JVM runs (from M3)", 1, 'ev1 R1')
# round 2 (second opinion's observation): the bullets are the claim's
ev1 = rep(ev1, "and the first two bullets say how.", "and the first two bullets of the claim (`soundness.md` section 2) say how.", 1, 'ev1')

# soundness 6.3 -> evidence-assumptions 2
ev2, _, _ = section(S, r'^### 6\.3 ', r'^### 6\.4 ')
ev2 = ev2.replace('### 6.3 Not trusted for the claim: the tools of the evidence', '## 2. Not trusted for the claim: the tools of the evidence', 1)
ev2 = rep(ev2, "that they write (section 7).", "that they write (section 1).", 1, 'ev2')

# assumptions 5 -> evidence-assumptions 3
ev3, _, _ = section(A, r'^## 5\. How the tests meet the words', r'^## 6\. ')
ev3 = ev3.replace('## 5. How the tests meet the words', '## 3. How the tests meet the words', 1)
ev3 = rep(ev3, "(section 3, standing condition 2", "(`assumptions.md` section 3, standing condition 2", 1, 'ev3')
ev3 = rep(ev3, "*Nothing outside the JVMS*, section 3;", "*Nothing outside the JVMS*, `assumptions.md` section 3;", 1, 'ev3')
ev3 = rep(ev3, "(`soundness.md` sections 6.3 and 1)", "(section 2; `soundness.md` section 1)", 1, 'ev3')
ev3 = rep(ev3, "(section 1", "(`assumptions.md` section 1", 2, 'ev3')
ev3 = rep(ev3, "`soundness.md` section 7", "section 1", 2, 'ev3')
ev3 = rep(ev3, "`soundness.md` section 6.3", "section 2", 1, 'ev3')

# same-behavior 5 -> evidence-assumptions 4
ev4, _, _ = section(B, r'^## 5\. How the tests compare', None)
ev4 = ev4.replace('## 5. How the tests compare', '## 4. How the tests compare', 1)
ev4 = rep(ev4, "entry conditions (`assumptions.md` section 5)", "entry conditions (section 3)", 1, 'ev4')
ev4 = rep(ev4, "are equal (3.1, items 1 and 2)", "are equal (`same-behavior.md` 3.1, items 1 and 2)", 1, 'ev4')
ev4 = rep(ev4, "checks items 3 and 4 of 3.1 on", "checks items 3 and 4 of `same-behavior.md` 3.1 on", 1, 'ev4')
ev4 = rep(ev4, "the divergence clause (3.3)", "the divergence clause (`same-behavior.md` 3.3)", 1, 'ev4')
ev4 = rep(ev4, "not on a run (`soundness.md` section 7)", "not on a run (section 1)", 1, 'ev4')

# soundness 1, the tool's own check -> evidence-assumptions 5
m_start = "From M6-P1-f1, before it reads a class file, `achates` checks the image"
m_end = "and `achates` refuses it by that check, not as another JVM. "
i = S.index(m_start); j = S.index(m_end) + len(m_end)
tool = S[i:j].rstrip()
S = S[:i] + "The tool's own check of that image is `evidence-assumptions.md` section 5. " + S[j:]
tool = rep(tool, "the two checks of the image that `assumptions.md` section 5 states for the evidence's JVMs", "the two checks of the image that section 3 states for the evidence's JVMs", 1, 'ev5')
tool = rep(tool, "by a route that `assumptions.md` section 5 leaves to the system", "by a route that section 3 leaves to the system", 1, 'ev5')
ev5 = ("## 5. The tool's own JVM\n\n"
       "The condition is `soundness.md` section 1's (*The JVM that `achates extract` runs on*): the document is one that `achates extract` wrote running on the pinned JDK. The check that the tool makes of its own image, which that bullet held in v4, is this:\n\n"
       + tool + "\n")
S = rep(S, "by a build of Achates from before that check,", "by a build of Achates from before the tool's own check (section 5 above, `evidence-assumptions.md`),", 1, 'S1')
S = S.replace("(section 5 above, `evidence-assumptions.md`)", "(`evidence-assumptions.md` section 5)")

# ---------------------------------------------------------------- evidence-assumptions.md
header_ev = """# evidence-assumptions

**Version 5** (M7-P1, architect, 2026-10-24): new in v5, layout only (decision "M6-P1, the person's approval", item 8; decision "M7-P1, the v5 draft"). It holds, with their text unchanged but for references and one wording, four sections of v4 and one paragraph of it: `soundness.md` section 7 (here section 1) and 6.3 (section 2), `assumptions.md` section 5 (section 3), `same-behavior.md` section 5 (section 4), and the tool's own check of its image from `soundness.md` section 1 (section 5). The one wording is M6-G4's R1, in section 1's row for checks 3 and 4: v4's "every fixture" reads "every verdict fixture with class files, whose verdict is about code that the JVM runs", which is what v4's sentence named (decision "M6-G4-r1"; the person's standing answer (a)). It is a `DRAFT` until `docs/promise/APPROVED.lock` holds this file's hash, and the promise from then on. Until then v4, which the person approved on 2026-10-15, is the promise, and these sections are v4's, where v4 holds them. `docs/notes/promise-v5-summary.md` gives each change, old and new.

This file says what tests the claim of `soundness.md`, and under which conditions the tests run:
- the evidence, what each check covers and what it does not show, what no run exercises, and what supports the divergence bullet (section 1);
- the tools of the evidence, which are not trusted for the claim (section 2);
- how the tests meet the words, and the controlled launch of the evidence's JVMs (section 3);
- how the tests compare an outcome of the JVM with one of the model (section 4);
- the check that `achates` makes of the JVM image that it runs on (section 5).

Terms are those of `assumptions.md` section 1, "satisfies A" is `assumptions.md` section 3's, and "agree" is `same-behavior.md`'s. The claim is `soundness.md`'s, and what it rests on is `soundness.md` section 6's. Where a word of A or a standing condition reads with this file, `assumptions.md` names the place in this file (*The controlled launch* and the evidence's options, and the two checks of the evidence's JVM image, all in section 3 of this file). This file is in the promise package: `scripts/check-promise.sh` reads every `docs/promise/*.md`, so a change to it needs a person's approval (PLAN §11.7).

"""
EV = header_ev + ev1 + "\n" + ev2 + "\n" + ev3 + "\n" + ev4 + "\n" + ev5

# ---------------------------------------------------------------- soundness.md v5
S = cut(S, r'^## 7\. The evidence', r'^## 8\. ',
        "## 7. The evidence\n\n*Moved in v5 (layout only).* This section is `evidence-assumptions.md` section 1, its text unchanged but for its references and M6-G4's R1 wording of section 1's row for checks 3 and 4 (\"every fixture\" reads \"every verdict fixture with class files, whose verdict is about code that the JVM runs\"). A citation of `soundness.md` section 7 from before v5 reads there.\n")
S = cut(S, r'^### 6\.3 ', r'^### 6\.4 ',
        "### 6.3 Not trusted for the claim: the tools of the evidence\n\n*Moved in v5 (layout only).* This section is `evidence-assumptions.md` section 2, its text unchanged but for its references. A citation of `soundness.md` 6.3 from before v5 reads there.\n")
S = rep(S, "It rests on the trusted base (section 6), and the evidence (section 7) tests it.", "It rests on the trusted base (section 6), and the evidence (`evidence-assumptions.md` section 1) tests it.", 1, 'S')
S = rep(S, "(section 6.3)", "(`evidence-assumptions.md` section 2)", 2, 'S')
S = rep(S, "which is never a pass (`same-behavior.md` section 5). Section 7 says what supports the bullet instead.", "which is never a pass (`evidence-assumptions.md` section 4). `evidence-assumptions.md` section 1 says what supports the bullet instead.", 1, 'S')
S = rep(S, "never a pass (`assumptions.md` section 5).", "never a pass (`evidence-assumptions.md` section 3).", 1, 'S')
S = rep(S, "no test confirms a divergence (section 7);", "no test confirms a divergence (`evidence-assumptions.md` section 1);", 1, 'S')
S = rep(S, "the evidence reaches only the code shapes that they write (section 7)", "the evidence reaches only the code shapes that they write (section 1)", 0, 'S')  # moved with 6.3; must be absent

old_header_S = S.split('\n')[2]
assert old_header_S.startswith('**Version 4**')
new_header_S = ("**Version 5** (M7-P1, architect, 2026-10-24): layout only, decision \"M6-P1, the person's approval\", item 8, and decision \"M7-P1, the v5 draft\": v4's meaning, with the promise in a page at the top of this file, and the evidence, the tools of the evidence and the harness's conditions in `evidence-assumptions.md` (its sections 1, 2 and 5 were sections 7, 6.3 and part of section 1 here). It is a `DRAFT` until `docs/promise/APPROVED.lock` holds this file's hash, and the promise from then on. Until then v4, which the person approved on 2026-10-15, is the promise. `docs/notes/promise-v5-summary.md` gives each change, old and new, and the lineage of the earlier versions.")
S = S.replace(old_header_S, new_header_S, 1)

# the intro list (navigation) -> the page
intro_old_start = "This file says what Achates promises about a model it writes (PLAN §13):\n"
intro_old_end = "- what a counterexample is, and what follows from one (section 8).\n\n"
i = S.index(intro_old_start); j = S.index(intro_old_end) + len(intro_old_end)
intro_old = S[i:j]
page = """## The promise in a page

This page restates the claim and its conditions in short, from sections 1 to 8 and the files they name, which hold the full reading. It adds nothing to them. Where it and they differ, in what it says or in what it leaves out, they govern.

**The claim** (PLAN §13; section 2). Take any accepted method `m` with manifest assumptions `A`, and any JVM state that satisfies `A`: the arguments are non-null; the arguments' owned footprints are pairwise disjoint and unshared; any statics `m` touches are the extracted constants; the closed-world dispatch assumption holds; no StackOverflowError or OutOfMemoryError occurs. On such a state, JVM execution of `m` and the generated Lean function agree:
- `m` returns normally with result `r` and updated written parameters **if and only if** the Lean function returns `ok (r, …)` with equal abstracted values;
- `m` throws class `C` **if and only if** the Lean function returns `throw C` (post-state unspecified);
- `m` diverges **if and only if** the Lean function returns `div`.

**What it is about** (section 1). An *accepted method* is a method of an IR document, as `achates extract` wrote it from the analysed classes, whose manifest `achates check` wrote from that same document, with the status `ACCEPTED`; the document is one that `achates extract` wrote running on the pinned JDK. *Its assumptions A* are the `assumes` list of that manifest. *The generated Lean function* is the definition that `achates lean` writes for the method, taken in the package as `achates lean` wrote it, built at the package's `lean-toolchain` against the `AchatesExec` of the same Achates revision. The claim is about every method that Achates accepts, at every milestone, and does not change as the subset grows.

**The conditions** (3.1; `assumptions.md` sections 2 and 3). For every JVM state at the entry of `m` on which A's entry conditions hold, and every execution of `m` from that state that the JVMS allows and on which A's run conditions hold, that execution and the generated Lean function agree. A is the words that the manifest lists (`assumptions.md` section 4: `nonnull`, `unshared`, `disjoint`, `in_range`, `clinit_ok`, `extracted_constants`, `closed_world`, `no_stack_overflow`, `no_oom`; `assumptions.md` section 2), and, part of every A without being listed, the three standing conditions of `assumptions.md` section 3 (*The JVM and the classes*; *Code that Achates did not read*; *No other virtual machine error*) and, from M6, the condition of section 5, item 2 on the classes of the pinned Kotlin standard library's packages, for a method whose IR document a run of Achates with that library on its class path wrote. A holds more than PLAN's list says, and in two places less; 3.1 lists each difference. A `bound` narrows nothing.

**Agree** (3.3; `same-behavior.md`). Each side ends in exactly one of three ways. So the three bullets say that the two sides end in the same way, and agree in it. Every other pair disagrees. After a throw, nothing is promised about the arguments.

**No bound** (3.4). The divergence bullet has no bound. Loops and recursion are `partial_fixpoint` definitions (PLAN D2), and `div` means that the computation never ends. A model built in the fuel form is outside the claim.

**An argument's footprint is borrowed whole** (section 2). For the call, `m` owns everything in each argument's footprint. Afterwards, the claim speaks of a footprint only through the argument itself: a caller that keeps a reference into an argument's interior across the call gets no promise about the object it refers to.

**What it does not cover** (section 4): a `REJECTED` method, a method that Achates did not read, a document edited after `achates extract` wrote it, an execution that does not satisfy A, a run that stops without returning or throwing, effects on anything other than the arguments and the result, time, and memory, the compiled program beyond the function that it computes, a package built against another revision of `AchatesExec`.

**Calls** (section 5). The activation includes the methods that `m` calls. An *external* is a method whose code Achates does not read and whose model is a JDK model of `AchatesExec` or a model in `AchatesExec` of a method of the pinned Kotlin standard library; every name in an accepted method's `externals` has such a model, and the model stands for the pinned version's method.

**What it rests on** (section 6). **The claim is not a theorem.** In v0.1 nothing proves it. It rests on the trusted base (section 6): PLAN §13's list, ASM, the lifter, the structurer, the ownership checker, the Kotlin metadata reader, with the pinned `kotlin-metadata-jvm` under it (6.1), and the emitter; the IR's records, reader, writer and validator (`frontend/ir`), with Jackson's streaming parser under the reader; `AchatesExec` and the JDK models; JVM reflection, used for constants; the Lean kernel, plus compiled `bv_decide` where it is used; and, on the path and built as untrusted code or Lean's, the command line, Lean's elaborator and Lean's core library (6.4). *Trusted* means that a mistake in it can make the claim false, and that nothing proves it makes none.

**What tests it** (`evidence-assumptions.md`). The evidence of PLAN §13's table (conformance, the differential run, the heap-shape monitor and verdict evidence, mutation analysis, the proof regression suite), with what each does not show and what no run exercises; the tools of the evidence, not trusted for the claim; and how the harness meets the words of A and compares the outcomes. No test confirms a divergence.

**A counterexample** (section 8) is an accepted method, and an execution of it that satisfies its A, on which the JVM and the function do not agree: a bug of the trusted base, or a gap in the words of `assumptions.md` or in the rules of `same-behavior.md`. A model is never made to pass by narrowing A or by loosening a comparison without a person's approval (PLAN §11.6, §11.7).

**The sections.** 1 what the claim is about; 2 the claim; 3 how it reads (3.1 "satisfies A", 3.2 "execution", 3.3 "agree", 3.4 `div`); 4 what it does not cover; 5 calls and `externals`; 6 the trusted base; 7 and 6.3, moved to `evidence-assumptions.md`; 8 a counterexample.

"""
S = S[:i] + page + S[j:]

# ---------------------------------------------------------------- assumptions.md v5
A = cut(A, r'^## 5\. How the tests meet the words', r'^## 6\. ',
        "## 5. How the tests meet the words\n\n*Moved in v5 (layout only).* This section is `evidence-assumptions.md` section 3, its text unchanged but for its references. A citation of `assumptions.md` section 5 from before v5 reads there.\n")
A = rep(A, "so no class is erroneous at its entry (section 5).", "so no class is erroneous at its entry (`evidence-assumptions.md` section 3).", 1, 'A')
A = rep(A, "section 5, *The controlled launch*", "`evidence-assumptions.md` section 3, *The controlled launch*", 1, 'A')
A = rep(A, "as the tests establish them (section 5)", "as the tests establish them (`evidence-assumptions.md` section 3)", 1, 'A')
A = rep(A, "(`same-behavior.md` section 5)", "(`evidence-assumptions.md` section 4)", 2, 'A')
A = rep(A, "the options that section 5 names, below)", "the options that `evidence-assumptions.md` section 3 names)", 1, 'A')
A = rep(A, "the options that section 5 lists as those of", "the options that `evidence-assumptions.md` section 3 lists as those of", 1, 'A')
A = rep(A, "another value than section 5's", "another value than `evidence-assumptions.md` section 3's", 1, 'A')
A = rep(A, "(section 5: the directory", "(`evidence-assumptions.md` section 3: the directory", 1, 'A')
A = rep(A, "the tests run the pinned JDK only (`soundness.md` section 7)", "the tests run the pinned JDK only (`evidence-assumptions.md` section 1)", 1, 'A')
# round 2 (reviewer O1): two citations of `soundness.md` section 5, item 2 that named no file (v4 too); v5's forward under `assumptions.md` 5 would send them elsewhere
A = rep(A, "and section 5, item 2 ask for the bytes themselves", "and `soundness.md` section 5, item 2 ask for the bytes themselves", 1, 'A O1')
A = rep(A, "and section 5, item 2's condition", "and `soundness.md` section 5, item 2's condition", 1, 'A O1')
old_header_A = A.split('\n')[2]
assert old_header_A.startswith('**Version 4**')
new_header_A = ("**Version 5** (M7-P1, architect, 2026-10-24): layout only, decision \"M6-P1, the person's approval\", item 8, and decision \"M7-P1, the v5 draft\": v4's meaning; section 5 (how the tests meet the words) is `evidence-assumptions.md` section 3, and the references to it read there. It is a `DRAFT` until `docs/promise/APPROVED.lock` holds this file's hash, and the promise from then on. Until then v4, which the person approved on 2026-10-15, is the promise. `docs/notes/promise-v5-summary.md` gives each change, old and new, and the lineage of the earlier versions.")
A = A.replace(old_header_A, new_header_A, 1)

# ---------------------------------------------------------------- same-behavior.md v5
B = cut(B, r'^## 5\. How the tests compare', None,
        "## 5. How the tests compare\n\n*Moved in v5 (layout only).* This section is `evidence-assumptions.md` section 4, its text unchanged but for its references. A citation of `same-behavior.md` section 5 from before v5 reads there.\n")
B = rep(B, "Those are outcomes of a test (section 5), not", "Those are outcomes of a test (`evidence-assumptions.md` section 4), not", 1, 'B')
old_header_B = B.split('\n')[2]
assert old_header_B.startswith('**Version 4**')
new_header_B = ("**Version 5** (M7-P1, architect, 2026-10-24): layout only, decision \"M6-P1, the person's approval\", item 8, and decision \"M7-P1, the v5 draft\": v4's meaning; section 5 (how the tests compare) is `evidence-assumptions.md` section 4, and the references to it read there. It is a `DRAFT` until `docs/promise/APPROVED.lock` holds this file's hash, and the promise from then on. Until then v4, which the person approved on 2026-10-15, is the promise. `docs/notes/promise-v5-summary.md` gives each change, old and new, and the lineage of the earlier versions.")
B = B.replace(old_header_B, new_header_B, 1)

# ---------------------------------------------------------------- write
(P/'evidence-assumptions.md').write_text(EV)
(P/'soundness.md').write_text(S)
(P/'assumptions.md').write_text(A)
(P/'same-behavior.md').write_text(B)
pathlib.Path('build/m7p1-v5-lineage.txt').write_text(old_header_S + '\n\n' + old_header_A + '\n\n' + old_header_B + '\n\n' + intro_old)
with open('build/m7p1-v5-reflog.tsv', 'w') as f:
    for w, o, n, c in LOG:
        f.write(f"{w}\t{c}\t{o}\t{n}\n")
print("ok", len(LOG), "substitutions")
