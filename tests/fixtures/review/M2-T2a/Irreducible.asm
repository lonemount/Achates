// achates-fixture
// source: promoted:review-M2-T2a
// feature: Irreducible
// compilers: assembler
// milestone: M2
// verdict: REJECT
// reason: IRREDUCIBLE_CFG
// evidence: none
// method: afterThreading(I)I
// method: trivialCycleTwoEntries(I)I
// method: innerEntryFromOuterLoop(I)I
// method: switchIntoCycle(I)I

; Reviewer fixture (M2-T2a): IRREDUCIBLE_CFG after jump threading (docs/ir-spec.md 13.1, 13.2, section 7).
; afterThreading: the branch's arms reach A and B through trivial blocks, and A and B form a cycle: threading removes the
;   trivial blocks and the cycle still has two entries. `at` is the start of A (offset 13), the lowest-numbered block that
;   is the target of a retreating edge that is not a back edge (B -> A). trivialCycleTwoEntries: a cycle of two trivial
;   blocks entered at both (each answers itself under 13.1's rule for a cycle), which 13.2 refuses: `at` 7, the first of
;   them. innerEntryFromOuterLoop: a reducible outer loop whose body enters an inner cycle at two blocks: `at` is the start
;   of the lower-numbered one (offset 10). switchIntoCycle: two keys of a switch enter one cycle at different blocks:
;   `at` is the first of them (offset 24).
.class review/Irreducible 52
.method public static afterThreading (I)I
  iload_0
  ifeq T1
  goto T2
T1:
  goto A
T2:
  goto B
A:
  iinc 0 1
  goto B
B:
  iinc 0 -1
  iload_0
  ifle R
  goto A
R:
  iload_0
  ireturn
.end
.method public static trivialCycleTwoEntries (I)I
  iload_0
  ifeq T
  goto U
T:
  goto U
U:
  goto T
.end
.method public static innerEntryFromOuterLoop (I)I
OUT:
  iinc 0 -1
  iload_0
  ifle X
  goto Y
X:
  iload_0
  ifle R
Y:
  iinc 0 -2
  iload_0
  ifgt X
  goto OUT
R:
  iload_0
  ireturn
.end
.method public static switchIntoCycle (I)I
  iload_0
  tableswitch 0: P Q default: R
P:
  iinc 0 1
  iload_0
  ifgt R
Q:
  iinc 0 -1
  iload_0
  ifgt P
R:
  iload_0
  ireturn
.end
