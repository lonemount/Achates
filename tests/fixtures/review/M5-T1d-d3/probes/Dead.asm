// review probe of tests/fixtures/review/M5-T1d-d3: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M5-T1d-d3
// feature: Dead
// compilers: assembler
// milestone: M5
// verdict: REJECT
// reason: MUTABLE_STATIC
// evidence: static-read
// method: Dead#deadPut()I
// method: Dead#deadGet()I

; Probe of M5-T1d-d3, from step 0, version 49 (no frames, so the dead code stays as written): a reader with a dead
; putstatic (SR2 refuses static-read; static-write sees no change: decision "M5-T1d-d3", item 5), and a dead read (section 7's scan
; and SR1 both cover every instruction).
.class review/Dead 49
.field static c I
.method public static deadPut ()I
  getstatic review/Dead c I
  ireturn
  iconst_1
  putstatic review/Dead c I
  iconst_0
  ireturn
.end
.method public static deadGet ()I
  iconst_0
  ireturn
  getstatic review/Dead c I
  ireturn
.end
