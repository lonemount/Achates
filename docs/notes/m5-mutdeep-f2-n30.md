# M5-mutdeep-f2, the thirtieth note's record: Б2 (a)'s first line and the protected stand-ins

Architect, 2026-10-16, on `16099c69` (the builder's stop before Б2 (a), `docs/notes/m5-mutdeep-f2-b1-b2-stop.md`).
The plan's text is the thirtieth note to the fourth amendment in `plan/M5-tasks.md`; this file holds what it measured and read.
Nothing here ran a product command, a gate, K (d) or an acceptance line; nothing was written to `/cache/achates`.

## 1. The probe (`m5-mutdeep-f2-n30/probe.sh`, `variants.py`, `probe.out`; 15 s)

Each variant copies the checkout's `mutation/` sources that `MutationKDriverTest` compiles. It applies `variants.py`'s
knobs, compiles as that test does (`--release 21 --enable-preview`, empty class and source paths) and runs `KRuleCases <checkout> <root> <classes> sha|ch`
as that test does, each root new beneath `/var/tmp`. Every variant prints the cause that `CodeCacheReading.failure` wraps, so
a case that passes for the wrong reason shows it. `proto` is a strict Б2 (a) of a few lines in `KSteps.compareRows`.
It is a measurement of the answer's form, not the repair. Its parts:
- after the exits, the first standard-error line must have the helper's form on both sides, else a STOP;
- the compared form drops `read` and `withheld`;
- every later line is compared as `sameLines` compares, numbered by the file's own lines.

`setup` is the answer's setup:
- `KRuleCases.reading` writes line 1 of `mutation/codecache-cases/b.stderr` first;
- `CodeCacheCases`' `ca` and `cb` (ч17) and `moved` (ч22) begin their error argument with the same line.

`setup17` applies `ca` and `cb` alone.

| variant | knobs | `sha` | `ch` | the coverage failures `ch` wraps (ч22's) |
|---|---|---|---|---|
| v0 | the head | PASS | PASS | 2 × "output differs at line 1: first / 765 of 765 met" |
| v1 | proto | STOP at ш0: first line absent (`= null`) | STOP at ч17 (its STOP wrapped as a fill, uncaught) | — |
| v1b | proto, setup17 | STOP at ш0 | **PASS, for the wrong reason** | 2 × "standard error's first line is not the domain helper's: = null" |
| v2 | proto, setup | PASS | PASS | 2 × "output differs at line 1: first / 765 of 765 met" |
| p1 | v2 less the later-line comparison | FAIL "changed reading passed: stderr" | PASS | as v2 |
| p2 | v2, `extra` after ч17's pair on B | PASS | FAIL at ч17, "output differs at line 2: null / extra" | — |
| p3 | v2, `moved` unmoved | PASS | FAIL at ч22, "case unexpectedly passed" | — |
| p4 | v2, the `stderr` case's `changed` removed | FAIL "changed reading passed: stderr" | PASS | as v2 |
| v3 | setup alone, today's comparison | PASS | PASS | as v0 |

Read:
- v1 holds the builder's two members.
- v1b finds a third, which the stop did not name: ч22 shares ч17's `ca`, and under a strict first line its two required failures come from the STOP on `moved`'s empty standard error, which `failure` wraps like any other exception.
- v2 gives every case its outcome on the comparison K (d) runs, and ч22's failures are the moved line again.
- p1 to p4: each assertion still decides its case: the changed command line (p1, p4), a line after Ч's pair (p2), the moved line (p3).
- v3: the setup is neutral on today's comparison.
- In v2 and p2 the fill record reads `stderr=[2, 3]`, the verbatim record's own place (ч1 asserts it on `b.stderr`). In v1 it read `[1, 2]`.

## 2. The sweep: Б1 to Б3 against every case, stand-in and plant they touch

A helper session of mine read `mutation/*.java`, `frontend/cli/src/test/java/achates/cli/Mutation*.java`,
`mutation/codecache-cases/` and `tests/fixtures/review/M5-mutdeep-f2/` against the twenty-ninth note's Б2 (b) to (f) and Б3.
I re-read every member and every place named below (`KSteps.java`, `K5.java`:35-92, `GateListing.java`:69-82,
`MutationGateListingTest.java`:80-89, `NativeTrace.java`:175-241, :345-347, :380-425, :500-515, `CodeCacheReading.java`, `CodeCacheCases.java`).

**Б2 (a):**
- The text comparison of a line that judges no result is reached by `KSteps.firstFour` (real lines, each through `KSteps.command`, `:100`, always the helper), by `KRuleCases.sha` (every stand-in through `reading`) and by `CodeCacheCases`' `same(coverage, …)` (ч17 at :87, ч22 at :102).
- `K5`'s `sameRows` (:149, :154) compares the result suites: rows, not text.
- No other caller (`grep` of `sameRows|compareRows|readOutcome|KSteps.Outcome(` over `mutation/` and the CLI's tests).
- Members: `sha`'s stand-ins, ч17, ч22.

**Б2 (b):** no stand-in reaches the text comparison with a HotSpot-form line left after Ч's reading.
- ч17's B side keeps Ч's block in its raw files: two `[8.785s][warning][codecache]` lines and the pair. Its reading (the `.reading` files, masked) has none. So (b) must read the files the comparison reads.
- These reach `readOutcome` with a `diff` call, never the text comparison: ч4 to ч9, ч11, ч12 (altered blocks, KRows' stop wrapped as a fill), ч13 (the pair split by a protocol line, required to pass), ч15 (a unified-logging warning that is no fill, required to be KRows' stop).
- If (b) sat in `readOutcome` or at the rows' comparison (`:166`), ч13 would turn into a Failure and ч15 inconclusive or red.
- So (b)'s site is the text comparison alone, on the reading's masked files.
- The reviewer's `DomLine2` (`tools/DomLine2.java`:17-18) does not catch `Inconclusive`. A real HotSpot line on its run would print no OUTCOME line, which is not PASS. That is a host event, recorded, and not a case.

**Б2 (c):** these cases read limits: `n55` (KRuleCases:129-151), `p35` (:50-58), `pass` (KPass's own, :158-207), `K5Cases` (through `steps.command`, not `K5.run`).
- No case requires a limit on an unplanted K5 result to be red on its first run, or to pass.
- No stand-in drives `K5.java`:149, :154 or :161-165.
- No stand-in that reaches `KSteps`:115-118 has a limit.
- One risk: `n55`'s `evidence` stand-in has no report (`KRuleCases`:43), and its `fixtures build` stand-in has neither report nor standard error (:150). A (c) check that reads `report()` or `stderr()` there would throw. Not frozen; named in the note.

**Б2 (d):** no case. `MutationAcceptance` is compiled by `MutationKDriverTest`:18, and no test or reviewer tool calls it.

**Б2 (e):** no case requires the helper to stop on an entry.
- `MutationDomainTest`:61 matches `domain: abi ([0-9]+)` only.
- Its stops (:83-94) come from the descriptor and scratch checks (`NativeDomain`:151-159), before `reads`. Its `owner/alias` link (:101) is not in an ancestor of a denied path.
- `DomainProbe` has no link there.
- `step2.sh domain` (:314-352) asserts no text of the line.
- `expected/*.txt` lines are records.
- One interaction: (a)'s host state must hold `unresolved` too, which (e) already calls host state. Compared, a dangling link made between A's and B's runs would be red.
- The reviewer's traced `race2.sh` (`--deny-read /cache/achates`) stops today on a dangling link in `/cache`, and no longer after (e). That is the intended change.

**Б2 (f):** one case, not frozen: `MutationGateListingTest.twoDatesNameTheFreshLineAndAnUnknownFamilyStops` (:80-83).
- It requires `freshNames(listing(a, first), listing(second, a)) == {"fresh"}`, where `first` and `second` differ by `--seed 1` against `--seed 2`.
- Under (f) as written, that difference is a STOP, since neither word is its listing's date.
- If the signature gains the dates, the reflective `getMethod("freshNames", listing, listing)` fails instead.
- The real listing's seed is the date as a word of its own: `scripts/gate.sh`'s near-miss step, `--seed "$(date -u +%s)"`, with `gate-listing.sh` making `date` print the task's date. K0 uses 1700000000 and 1700000001 (`K0.java`:214, :250).
- No other caller: `K0Cases`, `step2.sh k0` and `race` never call `freshNames`.

**Б3:**
- No existing case requires X4 where Б3 makes a stop, or the reverse:
  - X3's two non-dumpable stops (`MutationNativeTraceTest`:226-238) come from `foreign`'s strict stat of `/proc/<pid>/root` (`NativeTrace`:356, called at :451), not `ownProc`;
  - X4's failed walks (:240-254) are not under `/proc`;
  - the descriptor arguments (:255-265) give ENOENT or ENOTDIR only;
  - `cwd` (:364-370, `/proc/thread-self/cwd/missing`) is ENOENT, which never reaches `ownProc`;
  - the y-cases (:373-424) and `NativeTraceProbe`'s `y8`, `p2` and `p5` (:423-547) refuse nothing in `ownProc`;
  - (ю1) to (ю14) (`MutationExitStopTest`:59-70) do not reach it.
- `step2.sh literal`'s five ways become ok, as intended.
- Two reads outside the walk reach `ownProc`:
  - `link`'s stat of a link's target, which `rooted` (:345-347) puts beneath `/proc/<pid>/root` for a foreign root, Y5 (b)'s literal (:234);
  - `record`'s stat of the walked path (:509), whose `Walk` carries `literal` (:111).
- Today the name test spares both. With the name test gone and the walk's state not passed there, a refusal at either would read as X3, a stop where the head has none.
- No case can make either:
  - a foreign root needs a mount namespace, which the container's profile refuses;
  - :509 needs an established open whose re-stat is refused.

**Б1:** built at `16099c69`. Its case passes and T0 passes; `MutationGateListingTest`'s other cases are unchanged. No frozen case reads `gate-listing.sh`.

**The frozen sets, all read:** Ю1 to Ю4 and Ю6 with (ю1) to (ю14); Ш1 to Ш4 with (ш0) to (ш5) and (ш1′); Ч1 to Ч6 with (ч1) to (ч29).
- Only these meet a repair, all at Б2 (a):
  - every `sha` stand-in that reaches the comparison: ш0, ш3, ш4, `stderr`, `extra-line` and `equal exit 1` (ш1, ш2 and ш5 stop at their exit first);
  - ч17;
  - ч22.
- The setup answers each.
