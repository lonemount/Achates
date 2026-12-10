# Review set M6-P1-f1-mw

The reviewer's limited merge-window round on M6-P1-f1 (`docs/reviews/M6-P1-f1.md`, "The reviewer's limited merge-window round";
`plan/M6-tasks.md`, "Order", item 4.2, and "Tasks: C1's gaps", M6-G9).

**The property.** M6-G9 asks that the heap monitor's finding reach the mutation records whole, and the merge commit (`723085be`)
repairs `MutationRows.detection` for it. `Diff` keeps a mismatch row as `(row, verdict, input, jvm, model)` and, when the monitor
found something in that call, appends `  [heap-shape: <finding>]` to `jvm` whatever the verdict (the kept-mismatch line of
`Diff.java`): the verdict is `HEAP_VIOLATION` when the two outcomes agree and the value verdict (`MISMATCH`, ...) when they do not.
A row the oracle caught is labelled `oracle` in its `mutation-result` row; only a timeout, a crash or an unreadable line is the
harness's (`error`); no raw carriage return reaches a row.

`run.sh [<repo root>]` compiles `tools/Rows.java` (package `achates.cli`) against the install's jars and runs it in process: no
achates command, no fixture, no store. About 2 CPU s. No file here carries the fixture marker.

| Check | What breaks it |
|---|---|
| 1. Equal outcomes and a finding with a carriage return (`HEAP_VIOLATION`): `oracle`, `fail`; the row holds no raw CR. | The merge commit's repair undone: the annotated outcome parsed as a value line again, the row labelled `error`; an unescaped CR. |
| 2. Different outcomes, no finding (`MISMATCH`): `oracle`. | A value mismatch mislabelled. |
| 3. Different outcomes and a finding (`MISMATCH` with the annotation appended): `oracle`, not `error`. | The annotation parsed as a value line: the row is the harness's. **Red at the merge commit** (the round's F2): the repair covers the `HEAP_VIOLATION` verdict alone, while `Diff` appends the finding to every kept row that has one. |
| 4. A JVM timeout row: `error`. | The repair widened past the oracle's rows. |

| File | What it is |
|---|---|
| `run.sh` | the driver; `reads` its declaration (`cli`) |
| `tools/Rows.java` | the four checks |
