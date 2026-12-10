# M5-F4: the dispatch text (2026-10-09, builder-trusted)

Decision "M5-F4, review round 1: F1 and F2", item 3.1, on base `b0c4e8b6`.

Read [JVMS SE 21 §5.4.6](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.4.6).
Selection first considers an overriding declaration in the receiver's class,
then searches its superclasses, and only then considers maximally-specific
superinterface methods. Selection can therefore finish before considering
every supertype.

The decision makes Achates's refusal depend on every direct or indirect
superclass and superinterface of a concrete candidate, even when selection
does not read it. `docs/ir-spec.md` 2.6 and L34 step 2 now say that explicitly.
The set of concrete candidates and the exact-dispatch cases stay as written.

Read section 7's step-4 `UNRESOLVED_DISPATCH` row and the `m4-dispatch` and
`m4-refused` explanations. They contain no restriction to supertypes that
selection reads; the row already refers to L34 and 2.6. No further edit is
needed there. The reviewer brings its sets to the decision in item 3.2;
triage's unchanged-golden/evidence checks and gate are item 3.3.

## Validation of the text edits

Three foreground T0 attempts ended only over their 60-second budget, in the
Gradle step. No finished step failed; the first attempt's runtime build passed.

| Attempt | Gradle seconds | Total seconds | Result |
|---|---:|---:|---|
| 1 | 56.1 | 61.0 | Over budget |
| 2 | 53.5 | 63.5 | Over budget |
| 3 | 56.7 | 64.5 | Over budget |

The host's one-minute load reached 22.55. Foreground preparation with
`./gradlew -Pachates.t0=true test :frontend:cli:installDist --console=plain`
passed in 8m 16s (155 tasks: 3 executed, 152 up to date). This is the Gradle
command used by T0, with progress output; no test filter, count or budget was
changed. The executed tests were those of `emit`, `lift` and `structure`.

After waiting for load to fall to 5.50, foreground `make t0` passed in
**8.3/60 s**. All steps passed: 1,097 valid fixtures, zero fixture errors,
zero affected fixtures or differential methods, runtime build memoized.
`git diff --check` passed. The decision assigns the gate to triage's later
step, after the reviewer brings its sets to these texts.
