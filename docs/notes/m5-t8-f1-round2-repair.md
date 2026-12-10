# M5-T8-f1: builder repair of diff-review round 2 (2026-10-10)

F1 is in `JavaModulePlugin`: `Test.systemProperty` declares the absolute
record-directory path as a task input, so otherwise identical checkouts cannot
reuse a deep result. The existing `PathProperties` Javadoc documents the
repository's solution: deliver locations through a JVM argument provider whose
property values are `@Internal`, while declaring the files read or written on
the task itself.

The convention plugin now adds a `PathProperties` provider for
`achates.deep.record` to each `deepTest`. The property name and its absolute
value in the test JVM stay the same. `deepRecord` remains the declared output;
the recorder, selection, judge and fresh-output deletion are unchanged.
No fixture, trusted source, flag, budget or comparison changes.

Validation and the single foreground gate's table are recorded in
`docs/runs/M5.md`, "M5-T8-f1: round-2 F1 repair". The reviewer updated the
M3-T12 inventory before this repair; its checks retain their strict comparisons
and verify the record location is a declared output, reaches the JVM, and is
absent from cache keys at different checkout paths.
