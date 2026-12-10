# M6-G3 — UD1, builder-trusted step

2026-10-19, lane S2 (cores 16–19), starting at `176c73be`. Scope:
`docs/notes/m6-g3.md`, UD1 and section 7, step 2; step 0 approved at round 3.
The builder's remaining steps and triage's gate stay pending.

Sources inspected before changing the decoding loop:

- [JVMS 21 §4.4.7](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.4.7):
  the entry length counts bytes. Modified UTF-8 uses one, two or three bytes per
  UTF-16 code unit, with two bytes for NUL and six for a supplementary character's
  surrogate pair. A four-byte UTF-8 form is not its standard modified encoding.
- [ASM 9.10.1 source archive](https://repo.maven.apache.org/maven2/org/ow2/asm/asm/9.10.1/asm-9.10.1-sources.jar),
  `org/objectweb/asm/ClassReader.java`, `readUtf`, lines 3717–3737. Its lead-byte
  test consumes one byte for ASCII, two for `110xxxxx`, three for everything
  else, including a continuation byte and `f0` or `f8` as a lead. It checks the
  entry boundary only before reading a character. Continuation bytes are masked
  with `0x3f`, without checking their form.

The loop now peeks at the lead and stops before a character that would exceed
the bounded payload. It re-encodes the complete prefix and uses the existing
CF1 byte comparison and throw. A cut cannot compare equal: if those bytes were
the standard encoding of the prefix, ASM's lead rule would consume every form
at its own width and finish at the entry boundary. There would be no cut.
This adds no throw or CF1 test, and leaves the decoding of complete characters
unchanged. `slice(length)` still rejects an entry that extends beyond the file
before any content is decoded. The sentence added to 2.6 CF1 is UD1's exact
consequence sentence.

The new module tests check exact messages and `internal() == false` for six cut
forms, each alone and after ASCII: `c2`, `e2`, `e2 82`, `80`, `f0`, and
`f0 9f 98 80`. A three-byte form with both following bytes (`e2 82 ac`) is the
complete control. Other complete controls cover empty and ASCII entries, modified
NUL, a two-byte character, an unpaired surrogate and a surrogate pair. Complete
nonstandard forms retain CF1's message: overlong ASCII in two and three bytes,
overlong U+0080, raw NUL, the four-byte form followed by two ASCII bytes, and an
in-entry `f8` form. A declared length of 65,535 beyond the remaining file retains
the structure-failure message, even when the payload starts with a cut lead.

Acceptance:

- `./gradlew -q :frontend:lift:test`: exit 0; reports contain 582 tests, no
  failures, errors or skips, including all 18 `ClassFilesTest` tests. The
  confirming invocation took 30.4 s including its wait for the first foreground
  build of the same command; the first command's result was not retained by the
  tool caller. The confirming command and reports supply the acceptance result.
- All seven patches under `mutation/patches` that touch `ClassFiles.java` pass
  `git apply --check -p1` on the changed file copied under a temporary directory
  outside the repository: both CF1 patches, both CF2 patches and all three CF4
  patches. No refresh is needed for step 3.
- A byte-for-byte check against the starting file confirms that only the
  decoding loop changed: everything before it and everything from the
  re-encoding onward is unchanged. This preserves the CF1 comparison and throw,
  the reader/parse catches and `malformed()`. The build file is unchanged and
  the test adds no `"achates.…"` literal. Round 3's R3-O1 anchors are in the
  untrusted builder's paths, which this step does not edit.

Logs and patch-check output: `build/m6-g3-ud1/`. The verdict fixtures remain
the later test-writer step's work, as section 7 orders it. No gate or final
review request belongs to this step; the existing step-0 review is retained.

Required first-commit root command, run once in the foreground:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, exit 0,
309.6 s wall. Host load before: 2.87/4.39/6.80; after: 11.78/7.41/7.32.
No known-stop occurrence. The commit remains subject to the hook's `make t0`.

Handoff: `M6-G3 · builder-trusted step done; the builder's step next`.
The task remains under Tasks in progress; its Done line, gate and final review
request belong to triage's later step.

Pre-commit `make t0`: exit 0, `total ok`, W43.9/60 s, limit 180 s,
C81.6 CPU s, f1.82, judged44.6, Q4/1, S240; every row ok. The IR and
manifest checks each found all 1,910 documents equal, and Lean all 9,870
modules equal. Smoke: 4,221 methods pass, 190,569 rows, 0 mismatches,
0 timeouts or crashes (all methods memoized). Full output: `t0.log`.
