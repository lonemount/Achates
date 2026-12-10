Reports read from M5-mutdeep-f2 at `1b37f6d7161234410ea46cc0f1cd4f00b72f0ca6` using `git show`; no review fixture was changed.

`round4-record.txt` is the verbatim `tests/fixtures/review/M5-mutdeep-f2/expected/round4.txt`. Its Lake section records jobs and diagnostics in compact form. `round4-1.log` through `round4-12.log` expand those exact job and diagnostic strings into separate lines, in recorded order, without inventing missing trace lines, durations or trailers. The exit and expected kind are in `cases.tsv`. Exit 0 is included to test that it cannot be classified as a refusal (L2 here is the failure classifier's result, not a failed build).

`n17.log` is the verbatim eight-line report excerpt from `expected/round3.txt` with its four-space display indent removed. It records the actual SIGSEGV under load, not a new probe.

`p11-p13-record.txt` copies the three rows of `docs/decisions.md` under the round-4 form. `p11-proof.log` and `p13-kill.log` expand the job, error and trailer strings those rows describe. P11's proof report uses its named module P.Proof; the row abbreviates its header with P.Bad's example. P12 uses the same failed dependency report, so round4-2 supplies its classification too.

`lake-error.log` and `unknown.log` are stand-ins for the decision's Lake error with no failed job and an unknown report. JUnit and RunCatalog's self-test read the same manifest and files.
