# M6-G5: explicit interface method references in listings

2026-10-20, builder, lane S2 (cpuset 16–19, CPU quota 4).
Base: `6c5698e06`; claim: `ebbabfe5b`.

## Specification and implementation

[JVMS 4.4.2](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.4.2)
assigns tag 10 to `CONSTANT_Methodref` and tag 11 to
`CONSTANT_InterfaceMethodref`.
[JVMS 4.9.1](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.9.1)
permits either kind for `invokestatic` and `invokespecial` starting at major
version 52; earlier versions require `Methodref`. The listing's optional fourth
operand `itf` explicitly selects tag 11, including for a class owner in a
rejection fixture. This selects bytes; it does not assert that the call verifies.

The parser checks the enclosing class's version and accepts exactly `itf` in
that position for those two instructions. The emitter passes the explicit
selection to ASM's `visitMethodInsn` interface flag. Calls without the operand
retain the existing owner-based choice. Other instruction parsers retain their
operand checks; `invokevirtual` and `invokeinterface` report that the extra flag
is allowed only on static and special calls.

## Module acceptance

`./gradlew -q :frontend:fixture:test`: PASS, exit 0, 112 tests, no failures,
errors or skips. `AssemblerTest`: 22 tests, 0.113 s. The first attempt found a
Java lambda capturing a changing loop variable in the new test; the test now
captures the constructed listing instead, and the complete module suite passed.

The new tests read both the raw constant-pool tags and the decoded calls from
assembled bytes, for both instructions at every supported version 52–65, with
and without the flag. Both instructions reject it at every version 45–51.
Negative cases cover the other call instructions, other operand families,
misspelled and repeated flags, and a later invalid class that prevents all
output. Mixed-version listings check that the enclosing class controls the rule.

## Existing listings: byte comparison

Before changing `Assembler.java`, `git ls-files '*.asm'` selected all 174
existing tracked listings, including module resources and review probes.
[Snapshot.java](m6-g5/Snapshot.java) assembled them into
`build/m6-g5/before/`. After compiling the change, the same helper and input
list assembled them into `build/m6-g5/after/`.

`diff -r build/m6-g5/before build/m6-g5/after` passed, exit 0: **all 493 class
files from 173 listings are byte-for-byte identical**. One existing reviewer
listing, `tests/fixtures/review/M5-T2a/Receiver.asm`, already rejects at line 34
with `class review/Ext twice`; its diagnostic is identical too. Neither its
source nor any other fixture was edited. The per-listing inventory is
[existing-listings.txt](m6-g5/existing-listings.txt); the before/after inventories
also compare equal.

For each snapshot directory, the following canonical file-hash manifest has
SHA-256 `2d9a50e1b0e3a58bba86d3d057e307806f7124fbe65e975536ce3e2bc37202f2`:

```sh
rg --files --no-ignore -0 | LC_ALL=C sort -z | xargs -0 sha256sum | sha256sum
```

Reproduce the snapshot from the repository root after compiling the assembler:

```sh
git ls-files '*.asm' > build/m6-g5-existing-asm.txt
task_asm_cp=frontend/fixture/build/classes/java/main
for task_asm_jar in /cache/gradle/caches/modules-2/files-2.1/org.ow2.asm/*/*/*/*.jar; do
  task_asm_cp="$task_asm_cp:$task_asm_jar"
done
java -cp "$task_asm_cp" docs/notes/m6-g5/Snapshot.java build/m6-g5/after
```

## Commit checks and handoff

The required first foreground root command,
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, passed, exit 0.
Before the claim commit, ordinary `make t0` passed (wall 13.2 s, judged CPU
6.5/240 s, factor 2.33); its unmodified hook also passed (wall 10.4 s, judged
CPU 7.2/240 s, factor 1.76).

The final foreground root command, after the handoff's `STATUS.md` edit,
passed, exit 0, wall 335.321 s. No known native-trace stop occurred in either
root run. Final ordinary `make t0`: PASS, exit 0, wall 24.5 s, CPU 44.6 s,
factor 1.00, judged 44.6/240 CPU s. It compared 1,910 IR documents and
manifests and 9,870 Lean modules equal, then passed all 4,221 selected smoke
methods (190,569 rows, all memoized, zero mismatches or timeouts). The final
commit also runs the unchanged T0 hook.
No gate runs on this lane. The test writer follows on this branch with the
fixture, `caught_by` and the quick mutation check; the task stays in
`Tasks in progress` for that handoff.
