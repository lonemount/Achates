// review probe of tests/fixtures/review/M5-T1d-d3: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M5-T1d-d3
// feature: Access
// compilers: assembler
// milestone: M5
// verdict: REJECT
// reason: MUTABLE_STATIC
// evidence: static-read
// method: Access#priv()I
// method: Access#pkgOther()I
// method: AccessSub#prot()I

; Probe of M5-T1d-d3, from step 0: reads that L38.1 does not link for access (L19 (b) and (c)): a private field of
; another class, a package-private field of a class in another package (both IllegalAccessError at the JVM), and a protected
; static field of a superclass in another package (the JVM allows it). SR1 does not read access.
.class review/Access 52
.method public static priv ()I
  getstatic review/AccessPriv p I
  ireturn
.end
.method public static pkgOther ()I
  getstatic review/other/AccessPkg q I
  ireturn
.end
.class review/AccessPriv 52
.field private static p I
.class review/other/AccessPkg 52
.field static q I
.class review/other/AccessProt 52
.field protected static r I
.class review/AccessSub 52
.super review/other/AccessProt
.method public static prot ()I
  getstatic review/other/AccessProt r I
  ireturn
.end
