# C2-S1-r: the review sets order milestone tokens by the road

A set repair by the sets' owner (2026-12-09), not a review: this directory has no `run.sh` and no judged fixture. It holds the
one helper the shell and Python sets share.

## The property

A review set's reading of which parts are active orders milestone tokens by the road of section 14 of the plan (`M0` to `M8`,
then `M12`, `M10`, `M11`, `M14`, `M13`, `M9`; `docs/fixture-format.md` section 3.1), never by their numbers: under the token `M10`
a part of `M12` is active and a part of `M14` is not. A token off the road is refused, as `achates.fixture.Milestone` refuses
it; it is never read as "later", which would drop its part from the judged ones without a word.

## Where the road is written

Once, in the tool: the `ROAD` list of `frontend/fixture/src/main/java/achates/fixture/Milestone.java` (C2-T7a). No set holds a
copy of the list.

| Reader | How it reads the road |
|---|---|
| `review/M2-T6a/tools/M2Goldens.java` (also compiled by `review/M3-S1` and `review/M3-D2spike`) | calls `Milestone.parse`, `Milestone.isAtMost` and `Milestone.isAtLeast` of the install on its class path |
| `review/M3-D2spike/run.sh`, check 5 (a) | sources `tools/road.sh` |
| `review/M1-T2/run.sh` (the deferral of `FrameTop` before `M2`) | sources `tools/road.sh` |
| `review/M4-T3b/tools/index3b.py` | runs `bash tools/road.sh <root>` once and orders by position |
| `review/M2-T6a/run.sh` | sources `tools/road.sh` for its check alone (below) |

`tools/road.sh` reads the one `ROAD` line of the tool's source and holds it against the sentence of the format's section 3.1
("The tokens are ordered ..."): a tool whose list is not the format's is refused, so a set that follows the tool's road does not
follow a wrong one. It refuses a list it cannot read, a repeated number and a missing file. Its functions are named in its head.
A set that uses it names three paths in its `reads`: this directory (or the whole of `tests/fixtures/review`), the tool's source
file and `docs/fixture-format.md`.

The sets still read the token line of `STATUS.md` as they did (the first line that starts `**Milestone:** M<n>`): the gate's key
for a set is built on that reading (`review_milestone` in `scripts/gate.sh`; `review/M12-S3a` pins it). Only the order changed.

## What was by number before

| Set | The comparison | Effect under `M10` |
|---|---|---|
| `M2-T6a` | `M2Goldens.isActive` (`<=` on the numbers), `listOrFail` (`>=`) | every part of `M12` inactive: 405 of 6,332 parts in 131 fixtures; the gate part failed 51 pairs |
| `M3-D2spike` | the walk of check 5 (a) (`-le`), a waiting entry's task (`-lt`) | the one review fixture of `M12` skipped; a task of `M12` read as not yet done |
| `M4-T3b` | `index3b.py`, checks 3 and 5 (`<`, `>`, `<=`) | none on today's table (its cited parts are of `M3`, `M4` and `M6`) |
| `M1-T2` | `Drive.frameTop` (`milestone < 2`) | none (the two orders agree before `M2`) |
