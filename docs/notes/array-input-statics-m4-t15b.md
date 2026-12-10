# M4-T15b round 4: array inputs and statics

Builder, 2026-10-07, following the person's fourth-round authorization of
2026-10-06 about 17:30. Main (`e0b5841e`) was merged first at `0912293f`.

Review round 3, F4, distinguishes decoded array inputs from objects supplied
by fixture constructors or hooks. `docs/promise/assumptions.md` section 5
states that each array argument is built afresh from its value for each call;
these arrays cannot be reachable from statics or reuse earlier inputs.
`docs/value-format.md` section 4 supplies that decoding rule.
`docs/fixture-format.md` 9.1 still requires static-independence and freshness
checks for hook objects, whose identities fixture code chooses.

`HeapMonitor.inputViolations` now uses the reviewer's early return when every
object in the entry footprint is an array, including an empty footprint.
It returns the findings already collected by `footprint`, preserving cycle
and overlap findings. If the footprint contains an owned object, the static
walk and earlier-input checks run as before. The ordinary monitor still walks
statics to check returned references. The existing worker-code hash includes
`HeapMonitor`, so changed JVM and differential results are invalidated.

Only F4 is changed. Validation and timings: `docs/runs/M4.md`,
"M4-T15b round 4".
