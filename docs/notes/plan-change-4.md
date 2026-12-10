# Plan change 4: a reason code for a class whose verification the JVMS leaves to the JVM

**A proposal, not applied.** Architect, 2026-10-10, branch `M5-T1-f1`. The architect may not edit `PLAN.md` (`agents/paths.toml`;
`CLAUDE.md`, "Never"). A person makes the edits of section 3, by the script of section 4 or by hand, and commits them on `main`
(`Role: human`). With this note only `plan/`, `docs/decisions.md`, `docs/notes/` and `STATUS.md` change.

**Source.** The person's decision of 2026-10-10, about 08:40, on the entry "Person (optional): R5-N2's half for `main`'s L12" of
`STATUS.md`, "Needs a human": **option 2**. PLAN §7 gets a reason code for "a class whose verification the JVMS leaves to the JVM", so
that a lifted class at major version 50 is an ordinary refusal with a true reason, and not a failure of the tool. The promise word
for 50.0 (the other option, with R6-N1 beside it) is not taken: no promise change is intended. Decision "M5-T1-f1, the person's code
for version 50" in `docs/decisions.md` records it, and `plan/M5-tasks.md`, M5-T1-f1, G6, is the design that reads it.

**What is in it.**
1. What the code means.
2. The promise package: no text changes meaning.
3. The edits: `PLAN.md` §7 and §3.2.
4. A script that applies them.
5. What follows, and who does it.

Every old text of section 3 occurs exactly once in `PLAN.md` on `main` at `bd1cd6a0` and on this branch at the merge `d8cfa89b`
(checked with `grep -cF`, and by the script of section 4 run on a copy).

---

## 1. What the code means

- **The name:** `VERIFIER_CHOICE`. It says why the tool does not verify the class: at its version the verifier is a choice of the
  JVM's, not a rule of the JVMS that every JVM keeps.
- **The cause.** JVMS §4.10 asks for verification by type checking from version 50.0 on. §4.10.1 lets a JVM that type checking
  fails on a class of version 50.0 verify it again by type inference. The pinned JVM does so, and no option on L38.4's list turns it
  off (R4-N2). It does so at every minor version of 50, also at 50.1 to 50.65535, where the JVMS asks for a `VerifyError`
  (R6-N1, `Fm50W1`). So at major version 50:
  - at 50.0, standing condition 1 admits a JVM that fails over and one that does not, and they disagree on whether some classes link
    (`Fm50W` links on the pinned JVM; a JVM that does not fail over throws `VerifyError`);
  - at 50.1 and above, the pinned JVM's answer is not the JVMS's.

  Either way, the pinned JVM's answer at major 50 is not the answer of every JVM that standing condition 1 admits.
- **The meaning, exact.** The lifter verifies no class of major version 50, at any minor version. Where a rule would take the pinned
  JVM's answer for such a class, it refuses with `VERIFIER_CHOICE`. The classes that linking a class T verifies are T itself and its
  superclasses and superinterfaces, direct or not, that linking takes from the class path (JVMS §5.4 links a class's superclass and
  superinterfaces before it; a class of the JDK is the JVM's own and is never at 50). The code is given in four places:
  - *a method* (`docs/ir-spec.md` L12), when linking its class would verify a class of major version 50; the reason has no `at`;
  - *a `new`* (L31), where the lifter would link its class, at the instruction, when linking that class would verify one;
  - *a `getfield` or `putfield`* (L32), where the lifter would link its owner, at the instruction, when linking the owner would
    verify one;
  - *a read of an extracted constant* (L38.4, task 1's D4), at the `getstatic`, when the constant's class has major version 50.

  A class that the verifier only loads, to check that one class is assignable to another (JVMS §4.10.1.2), is loaded and not
  verified, and its version does not matter.
- **No `detail`.** The class at 50 can be the method's class or any class that its linking verifies. A detail would need a rule to
  choose one of several, and the replacement rule of `docs/ir-spec.md` section 7 for a name copied from a class file. The readers of
  a manifest need neither.
- **Evidence `none`, a deliberately cautious rule** (PLAN §9.4, the last row). A method that the code refuses may behave the same on
  every JVM. The tool takes neither JVM's choice, and a wrong refusal loses coverage, never correctness. Not "an unsupported
  feature": nothing in the method is unsupported.
- **Not other names.** `CLASS_VERSION_50` names the trigger, not the reason, and would read as a refusal of an old format.
  `UNVERIFIED_CLASS` would say that the class fails verification, which the pinned JVM's own answer may deny.

---

## 2. The promise package: no text changes meaning

No text of `docs/promise/*.md` changes meaning, and none changes at all. Why:

- **A refusal makes no claim.** The claim of `soundness.md` is about accepted methods. The change moves one case from "a failure of
  the tool" (no verdict; L12) and from `UNSUPPORTED_INSN` and `CLINIT_SIDE_EFFECT` (L31, L32, D4) to `VERIFIER_CHOICE`. Neither side
  is an acceptance.
- **The accepted methods are the same.** No method whose activation needs a class at 50 linked is accepted, before or after:
  - before: L12 stopped the run for a lifted method whose link verified such a class (G6 of round 2), and L31, L32 and D4 refused;
  - after: each of the four refuses, and 7.1 refuses every caller of a refused method (`UNKNOWN_EXTERNAL`).

  What changes is that a run goes on past such a method. Its other methods are judged by rules that do not change, on links that
  verify no class at 50. They are judged as they were in any run that held no lifted method of a class at 50; the stop only took
  them with it.

  *Corrected after round 3 (R3-N1; decision "M5-T1-f1, round 3's words", item 1).* "No method whose activation needs a class at 50
  linked" says too much. Exactly: no accepted method's own links (L12 of its class, L31's `new`, L32's field instructions, D4's
  reads) verify a class at 50. An initializer that the activation runs may link one. The reviewer's `Use9#m()I` calls `C9.k()`, and
  `C9`, at 65, makes an `X`, at 50, in its `<clinit>`. A JVM that does not fail over throws `VerifyError` in that initializer, and
  the execution is outside A by `clinit_ok` (`assumptions.md`). So it was on `main` and under round 2's G6. The conclusion stands:
  the accepted methods are the same, and nothing is admitted wrongly (round 3). The PLAN edits of section 1 do not say the sentence,
  and are unchanged.
- **Standing condition 1 reads the same.** "With the same classes as L12's, a `VerifyError` or another `LinkageError` stays inside
  A" (`assumptions.md` section 3) is the case R5-N2 raised: a JVM that does not fail over throws `VerifyError` where the pinned JVM
  linked. With the code, no class of an accepted method's links is at 50, so that case cannot meet an accepted method, and the
  sentence keeps its meaning and its reason ("it would show a mistake of L12's check").
- **No promise text lists the codes or names version 50.** `soundness.md` and `same-behavior.md` name some codes where they say what
  the checker refuses (`UNKNOWN_EXTERNAL`, `MUTABLE_STATIC`, `STATIC_ARRAY_WRITE`); none is a closed list, and none says what the
  tool does with a class it does not verify. `grep -n 'verif\|version\|reason' docs/promise/*.md` on `d8cfa89b` finds no such text.
- **The promise word for 50.0 is not taken.** `assumptions.md` gets no word about the JVM's choice at 50.

So `make approve-promise` is not needed, and nothing goes to "Needs a human" for the promise.

---

## 3. The edits

### Edit 1 — `PLAN.md` §7, the line "Other reason codes"

**Old:**

```markdown
**Other reason codes:** `UNSUPPORTED_INSN:<op>`, `FLOAT`, `INVOKEDYNAMIC`, `EXCEPTION_HANDLER`, `IRREDUCIBLE_CFG`, `UNKNOWN_EXTERNAL:<method>` (also emits a template entry).
```

**New:**

```markdown
**Other reason codes:** `UNSUPPORTED_INSN:<op>`, `FLOAT`, `INVOKEDYNAMIC`, `EXCEPTION_HANDLER`, `IRREDUCIBLE_CFG`, `UNKNOWN_EXTERNAL:<method>` (also emits a template entry), `VERIFIER_CHOICE`.

**A class whose verification the JVMS leaves to the JVM** (`VERIFIER_CHOICE`; the person's decision of 2026-10-10, plan change 4). For a class file of major version 50 the JVMS lets a JVM verify again by type inference when type checking fails (JVMS §4.10.1, at 50.0), and the pinned JVM does so at every minor version of 50, also where the JVMS does not allow it (50.1 and above). So whether such a class links is the JVM's choice, not a function of its bytes and the JVMS. The lifter verifies no class of major version 50, at any minor version. The classes that linking a class verifies are the class itself and its superclasses and superinterfaces, direct or not, that linking takes from the class path. The lifter refuses with `VERIFIER_CHOICE`, which has no detail and is a deliberately cautious rule (§9.4):
- a method, when linking its class would verify a class of major version 50 (the reason has no instruction);
- a `new`, where the lifter would link its class, and a `getfield` or `putfield`, where it would link its owner, at the instruction, when that link would verify a class of major version 50;
- a read of an extracted constant, at the `getstatic`, when the constant's class has major version 50.

A class that the verifier only loads, to check that one class is assignable to another, is not verified, and its version does not matter.
```

**Reason.**
- The person's decision (option 2), as a rule the trusted builder can implement and the test writer can derive a reject fixture
  from: what triggers the code, where it is reported and with what, in PLAN's words.
- The four places are the ones where the design meets a class at 50: L12, L31, L32 and D4. Each refused with a reason that was not
  the true one, or stopped. Decision "M5-T1-f1, the person's code for version 50", items 4 to 6, says why each takes the code.
- "Every minor version" is R6-N1's reading: the pinned JVM fails over above 50.0 too, so the promise word for 50.0, had it been
  taken, would not have covered them, and the code covers both.
- The last sentence keeps the rule as narrow as linking: the verifier loads classes for its assignability checks without linking
  them.

**Affects:** M5-T1-f1 (the design, G6, and its builder-trusted step); task 1's D4, whose refusal of a D at version 50 changes code
in M5-T1-f1's builder-trusted step; every list of the codes (section 5).

### Edit 2 — `PLAN.md` §3.2, the list of what is out of scope

**Old:**

```markdown
Each of these is rejected with a reason code: `float`/`double`; `invokedynamic` (lambdas, string concatenation, the `equals`/`hashCode`/`toString` of records); `invokeinterface` unless it resolves to a single target; exception handlers; monitors; reflection; `java.util` collections; `String` beyond constants passed to exception constructors; threads; `jsr`/`ret`; object arrays and `new int[n][]` (`NULL_ELEMENTS`); Kotlin coroutines and lambdas.
```

**New:**

```markdown
Each of these is rejected with a reason code: `float`/`double`; `invokedynamic` (lambdas, string concatenation, the `equals`/`hashCode`/`toString` of records); `invokeinterface` unless it resolves to a single target; exception handlers; monitors; reflection; `java.util` collections; `String` beyond constants passed to exception constructors; threads; `jsr`/`ret`; object arrays and `new int[n][]` (`NULL_ELEMENTS`); Kotlin coroutines and lambdas; class files of major version 50, and the classes that extend or implement one (`VERIFIER_CHOICE`, §7).
```

**Reason.** The scope list says what v0.1 refuses. A class at major 50 is now one of them, by a code, where it was a failure of the
tool. The Gradle cache measured at M5-S2 holds 8,519 class files at 50, and 12,133 of its classes have a link that verifies one
(`docs/notes/m5-t1-f1-redesign.md`, section 8). A reader of the scope should find them.

**Affects:** no task.

---

## 4. A script that applies them

From the root of a checkout of `main`, with this note at `docs/notes/plan-change-4.md` (for example
`git show M5-T1-f1:docs/notes/plan-change-4.md > /tmp/plan-change-4.md`, and the path below changed to it):

```sh
python3 - docs/notes/plan-change-4.md PLAN.md <<'EOF'
import re, sys
note, plan = sys.argv[1], sys.argv[2]
text = open(note, encoding="utf-8").read()
section = text.split("\n## 3. The edits\n", 1)[1].split("\n## 4. ", 1)[0]
pairs = re.findall(r"\*\*Old:\*\*\n\n```markdown\n(.*?)\n```\n\n\*\*New:\*\*\n\n```markdown\n(.*?)\n```", section, re.S)
assert len(pairs) == 2, f"expected 2 edits, found {len(pairs)}"
body = open(plan, encoding="utf-8").read()
for i, (old, new) in enumerate(pairs, 1):
    n = body.count(old)
    assert n == 1, f"edit {i}: the old text occurs {n} times in {plan}"
    body = body.replace(old, new)
open(plan, "w", encoding="utf-8").write(body)
print(f"{plan}: {len(pairs)} edits applied")
EOF
git diff --stat PLAN.md        # 1 file changed, 9 insertions(+), 2 deletions(-)
git commit -m "PLAN: plan change 4: VERIFIER_CHOICE, a reason code for a class whose verification the JVMS leaves to the JVM" PLAN.md
```

The script changes nothing unless each old text occurs exactly once. On a copy of `PLAN.md` at `d8cfa89b` it applied both edits,
and the diff was the two blocks above and nothing else.

---

## 5. What follows, and who does it

The order and the steps are in `plan/M5-tasks.md`, M5-T1-f1 ("The person's code for version 50", "Steps", "Commands"). In short:

| What | Who | When |
|---|---|---|
| `PLAN.md` §7 and §3.2: this note's edits 1 and 2 | the person, on `main` | first |
| Round 3 of step 0, the last, short and confirming, on the changed G6 and the rows that read it | reviewer, on branch `M5-T1-f1` | after the person's commit |
| `docs/fixture-format.md` 6.1: a row `VERIFIER_CHOICE`, `none`, cautious rule; `frontend/fixture`'s `ReasonCodes` (the coverage tool and the header parser read it); `demo/java-to-lean/README.md`'s M5 row | builder (untrusted), on the branch | after round 3 |
| The reject fixture that PLAN §7 asks of every code, its waiting line and `tests/fixtures/CATALOG.md` ("Coverage of reason codes, by fixture") | test writer, on the branch | after the 6.1 row |
| `plan/coverage.toml`: `[M5.assembler]`'s `reasons` gets the code (a pending line until the activation) | architect, on the branch | after the 6.1 row |
| `frontend/lift`, `frontend/ir` (validator and schema: a code with no `detail` and an optional `at`), `docs/ir-spec.md` (L12, A6, L31, L32, L38.4, L38.5, section 7's list, rows and V-RSN-3), `docs/ownership.md` section 7 (the lifter's codes and the table of components), module tests | builder-trusted, on the branch | after `ops/finish M5-T2c` |
| The fixture's header derived again from the new text (rule 3 (c)); the dry run (rule 2) with every review set alone | test writer; triage | after the builder-trusted text |
| The activation, the gate, the reviewer step on the diff, `ops/finish M5-T1-f1` | builder-trusted; reviewer; operator | last |

`docs/scan.md` needs no edit: its histogram lists every code that the manifests hold, with details for the codes that have them,
and this one has none. What moves is where a class at 50 is reported: it was a failure of the tool, retried class by class and listed
under "Failures" (exit 2); it is now a refusal in the histogram. Section 2's "a class that the JVM's verifier rejects" stays a failure,
and section 6's "PLAN §7 has no reason code for it" stays true of what is left.
