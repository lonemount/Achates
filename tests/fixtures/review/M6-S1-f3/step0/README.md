# M6-S1-f3, step 0: probes of the form (docs/notes/m6-s1-f3-form.md)

Reviewer, 2026-10-19, for `docs/reviews/M6-S1-f3.md` (step 0, round 1). Probes of seconds on copies of `main`'s helper
(`mutation/NativeDomain.java` at `53511791`), as the brief asked: no `run.sh`, no fixture, no store, no gate. No file here carries
the `// achates-fixture` marker; nothing here is judged by the gate.

- `tools/variants.py <base> <out>`: writes a variant of the helper per entry of its `VARIANTS` table, each a text edit of the base at
  its label strings (the way the note's section 8 makes its plants). The knobs: `scaffold` (a planted thread held by two latches, no
  timer; `own()`, the exec'ing thread's own open; `census()`; `modulesFd()`), `mainstart` (the plant starts first in `main` when
  `PLANT_START=main`; `PLANT_START=warm` only warms `Thread.start`), `unshare` (the close's flags 0 to 2), `threadself`, `recheck`,
  `step3` (the form's steps 1 to 4 together are `FORM`), `keepmodules` (step 1 in two ranges around the runtime image's descriptor),
  `nodomain` (no `landlock_restrict_self`), and `at:<label>:<code>` / `before:<label>:<code>`.
- `tools/probe.sh [<repo root>]`: compiles every variant (the `form-p5-*`/`form-keep-p5-*` ones with `-XDstringConcat=inline`, so
  their planted thread links no call site after step 1), runs each as the helper (`env -i`, stdin `/dev/null`, stdout and stderr to
  files beneath the owner, the decoy store denied; `java` as `NativeDomain.command` gives it, plus `-XX:ErrorFile` beneath the owner),
  and judges the form's predictions with `expect`: an `ok` line is a prediction that held, a `BAD` line one the measurement
  contradicts. Scratch: `<root>/build/rv-s1f3/<stamp>/`. About 25 CPU s; 19 variants, 39 helper runs (20 of them the census).
- `records/probe.txt`: the run recorded in the review (kernel 6.14.0-37-generic, Temurin 21.0.12.1+1, inside the agent container).
  The five `BAD` lines are F1's evidence (exit 139 where the form predicts exit 2 or a running thread); every other line is `ok`.

Earlier runs of this driver (scratch only, not kept) had two confounds, corrected before the record: the p5 runs also started a plant
at `main`, so two threads raced for descriptor 201; and the "kept" thread runs started the thread after step 3, which closes the kept
descriptor again. The record's p5 cases start exactly one thread, from the exec'ing thread, at the place each name says.

## Round 2 (the form U', `close_range` with flags 6)

Round 2's form (the note revised in place) makes steps 1 and 3 `close_range(3, ~0U, CLOSE_RANGE_UNSHARE | CLOSE_RANGE_CLOEXEC)`
(flags `6`): the kernel copies the whole table and marks `3` and up close-on-exec in the copy, closing nothing until `execve`. Round 1
tested flags `2` (which closes the range, and so killed the JVM: F1). Round 2 adds the flags-6 knobs and plants:

- `tools/variants.py`: three knobs added — `cloexec` (step 1 with flags `6`), `step3cloexec` (step 3 with flags `6`, labelled
  "close before execve"), `fdinfo` (prints the `flags` line of `/proc/thread-self/fdinfo/3` and the leader's `/proc/self/fdinfo/3`
  after step 1). `FORM6` is the flags-6 form, and the `f6-*` entries are its plants: `f6-after-close` ((p1)/(p2b)), `f6-after-restrict`
  ((p2a)), `f6-own-before3`/`f6-own-after3` ((p3)), `f6-load-window`/`f6-load-control` ((p7)), `f6-stop-window` ((p5), and plain/(p6)),
  `f6-p8` ((p8)), `f6-fdinfo` and `f6-census`.
- `tools/probe2.sh [<repo root>]`: compiles and runs the `f6-*` variants and judges the form's round-2 predictions. Scratch
  `<root>/build/rv-s1f3-r2/<stamp>/`. About 36 CPU s, 14 s wall; 10 flags-6 variants, ~29 helper runs (20 of them the census). It needs
  no `-XDstringConcat=inline`: under flags 6 the JVM is whole, so a class loaded after step 1 is fine (that is (p7)).
- `records/probe2.txt`: the round-2 run recorded in the review (same host). Every line is `ok`, `BAD: 0`. The key lines: `fdinfo` shows
  the exec'ing thread's `3` marked close-on-exec (`02100000`) and the leader's `3` not (`0100000`); (p7) loads `Exchanger` in the
  window at exit 0 (round 1 was 139); (p2a), (p5), (p6) stop at exit 2 with their line (round 1 was the line then 139); (p1), (p2b),
  (p3)-before, (p8) show the command inherits none of the marked descriptors; the census shows the exec'ing thread's table clean
  before `execve` in all 20 runs (the task count churns 18/19 because the live JVM's background threads install into the old table).
