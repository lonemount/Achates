# C2-T1zv review set: the walks' division binds (round 1 the scalar walk, round 2 the reference walk)

The change under review (`lean/AchatesProof/Tv/Walk.lean`, the model's division binds in `walk`): when the model binds
a division, the walk now reuses the quotient of an earlier bind of the same primitive whose operation is definitionally
equal (a copied local), where before it reused only a syntactically equal one.

**The property.** `achates_tv` closes the theorem `<fn>.tv` of a covered scalar method exactly when its model agrees
with the IR's semantics. Each IR division takes the quotient of a model operation the walk has proved equal to it. Two
divisions whose operands differ only by a copied local share one quotient. A model that divides another value, divides
another way, or reads a stale copy is refused at the statement that holds the division. The theorem is checked by the
kernel and by the validation check, so a wrong reuse can only stop a proof, never close one.

## Run

```
run.sh [--deep] [<repo root>]      # CASES='<regex>' keeps the packages whose name matches whole
```

The gate part is one package, about 20 CPU seconds. `--deep` is about 40 minutes on two cores; in parts under ten
minutes each: `CASES='P-planted|A|P'`, `CASES='C|D|B'`, `CASES='diag-d-.*'`, `CASES='diag-control-.*'`, `CASES='F|G'`,
`CASES='Q|Q-planted'`, `CASES='R|R-planted'`, and round 3's and round 4's parts ("The deep run in parts" below).

## Files

| File | What it is |
|---|---|
| `run.sh` | the driver: compile, `achates extract --closure`, `check`, `lean`, plant, `lake build Tv`, judge; at `--deep` the validation check on each unplanted package |
| `expected/cases.tsv` | the cases: tier, package, kind, source, compilers, entries, plants |
| `expected/plants-P.tsv` | the twelve substitutions that make `P`'s models wrong |
| `expected/verdicts.tsv` | the refusal each planted model must get (statement kind and message); since round 4 also, marked `open`, the refusal main's walk gives an honest model with a renamed loop local |
| `expected/verdicts-o4.tsv` | not read by `run.sh`: round 3's rows of `S` planted and `X` planted, for the task that repairs O4 |
| `tools/judge.py`, `tools/plant.py` | the judge and the planter, as in the C2-T1zr set; since round 2 the judge reads the reference walk's direction commands, whose stop the theorem's own error repeats |
| `probes/P.java` | methods to plant, and `p13`, an unplanted control that closes only with the change |
| `probes/A.java` | 27 honest scalar methods, one for each shape of the brief (16 of them the base walk refuses) |
| `probes/C.java` | 14 honest scalar methods with loops, joins, a switch and generalized locals around a recorded quotient; `c14` has sixty divisions (10 of them the base walk refuses) |
| `probes/D.java` | mutually recursive methods, a constant table, conversions of the copy (4 of 7 the base walk refuses) |
| `probes/B.java` | 14 honest methods with an array: the reference walk, which the change does not touch; all close on the base walk too |
| `probes/F.java` | round 1's observation O1, ten methods; a case since round 2, which repairs it |
| `probes/G.java` | round 2: 28 honest methods of the reference walk with two or more divisions in one statement (21 of them the base walk `362287563` refuses) |
| `probes/Q.java`, `expected/plants-Q.tsv` | round 2: fifteen methods of the reference walk and the fourteen substitutions that make their models wrong; `q14` is not planted |
| `probes/R.java`, `expected/plants-R.tsv` | round 2, findings F1 and F2: fifteen honest methods that the walk of round 2 still stops, and five substitutions for the walk once repaired |
| `repair/ReferenceWalk.patch` | round 2: the repair of F1 and F2, word for word (`git apply` at the root) |
| `probes/N.java` | round 2's observation O4 (a loop's local named like the package); a case since round 3; since round 4 `n1` is refused as on main |
| `probes/S.java`, `expected/plants-S.tsv` | round 3: 24 honest methods with a scalar local named like the package, and the fifteen substitutions that make their models wrong; since round 4 nineteen are refused as on main |
| `probes/Y.java` | round 3: seven honest methods with an array named like the package that the loop keeps |
| `probes/W.java` | round 3: another package (`io.acme`), three methods; since round 4 `w1` is refused as on main |
| `probes/X.java`, `expected/plants-X.tsv` | round 3, findings F3 and F4: fourteen honest methods, nine of which the walk of round 3 still stops, and seven substitutions for the walk once repaired; since round 4 ten are refused as on main |
| `repair/ReferenceWalk-round3.patch` | round 3: the repair of F3 and F4, word for word, against round 3's walk (commit `0f514ad68`); it does not apply since round 4 and goes with F3 and F4 to the task that repairs O4 |
| `probes/V.java` | no case: round 3's observation O6 (the emitter's other spellings) |
| `probes/Z.java`, `expected/plants-Z.tsv` | round 4: seven honest methods where the divisions that stay meet a local spelled `t_` that no lookup by name reads, and five substitutions that make their models wrong |

## The plants (`P`, planted)

| Method | The model after the plant | Refusal |
|---|---|---|
| `p1` | return: divides the copy `v` where the method divides `b` | `no checked model binding for Java.idiv b` |
| `p2` | an if's condition, remainder | `… Java.irem b` |
| `p3` | a loop's condition, through a copy made in the helper | `… Java.idiv b` |
| `p4` | an assignment | `… Java.idiv b` |
| `p5` | a call's argument | `… Java.idiv b` |
| `p6` | divides the reassigned `a` where the method divides the copy made before | `… Java.idiv v` |
| `p7` | the two quotients in the other order | `completion differs from the model result` |
| `p8` | a long quotient of the copy where the method takes a remainder of `b` | `… Java.lrem b` |
| `p9` | a later statement, past a join, divides the copy | `missing model name b` |
| `p10` | the inner of two nested divisions | `… Java.idiv b` |
| `p11` | the copy as divisor where the method divides by `b` | `… Java.idiv a b` |
| `p12` | a loop body, through a copy of the loop variable | `… Java.idiv (Java.iadd i b)` |

## Round 2: the reference walk (`ReferenceWalk.lean`, `bindDivisions`)

Round 1's observation O1: the reference walk stopped at a loop body's statement with two different divisions (`F`).
Round 2 reassociates the model's head after a bound division when its next operation is a bind. `F`, `G` and `Q`
close; the base walk refuses 7 of `F`'s ten methods, 21 of `G`'s 28 and 14 of `Q`'s 15.

### The plants (`Q`, planted)

| Method | The model after the plant | Refusal |
|---|---|---|
| `q1` | the second quotient's use takes the first's binding | `loop local "s" differs from the walk's state` |
| `q2` | the two divisions in the other order, their uses unchanged | the same |
| `q3` | a remainder made a quotient | `no checked model binding for irem` |
| `q4` | the second divisor is the first's (the model takes the first quotient again) | `… idiv` |
| `q5` | divides a local the loop leaves alone where the method divides the loop's variable | `… idiv` |
| `q6` | takes again a quotient bound before the loop | `… idiv` |
| `q7` | long: quotient and remainder of two element reads exchanged | `loop local "s" differs from the walk's state` |
| `q8` | a stored value: the remainder's operands exchanged | `division has no preceding successful check` |
| `q9` | the divisor's check made on the dividend | `model checks a different divisor` |
| `q10` | nested loops: the inner statement divides the outer variable | `… idiv` |
| `q11` | divides the index where the method divides the element | `… irem` |
| `q12` | a store's index is the other quotient | `model uses a different store operation` |
| `q13` | divides the first iteration's dividend in every iteration | `… irem` |
| `q15` | constants as dividends: the remainder takes the quotient's | `… irem` |

### Findings F1 and F2 (`R`, `R` planted): fail on round 2's walk

After its last bound division `bindDivisions` leaves the model's head as it found it; the walk's entry had advanced
the head (`advanceReads`) before the first division only.

- **F1** (`r1` to `r10`): the next operation is the branch of an `if` under the bind that takes the loop's result. The
  statement is an `if` of a loop's body (a condition, the loop's exit test, a break, a do-while's condition):
  `expected the model's branch at this if`. With two divisions the base walk stopped there with O1's message. `r9` and
  `r10` have one division a condition and stop on the base walk with the same message.
- **F2** (`r11` to `r15`): a length read stands between two divisions of one statement:
  `no checked model binding for <the second operation>`, O1's message; `r14` and `r15` have no loop.

`repair/ReferenceWalk.patch` runs `advanceReads` after each bound division. With it (a scratch library, round 2's
record) all of `R` closes, the five plants of `R` are refused as `expected/verdicts.tsv` says, and `B`, `F`, `G`, `Q`
and `Q` planted are judged as before.

## Round 3: the renamed local (`ReferenceWalk.lean`, `loopParameterNames`)

Round 2's observation O4 (`probes/N.java`): `n1` (`int t = 0; for (…) { t += xs[i]; } return t;` in package `t`)
stopped at the loop with `no IR local for loop parameter t_`. A method with a loop has a recursive function, whose
name's first component the emitter reserves in that method (`LeanEmitter.program`): the local `t` is spelled `t_`. The
reference walk looked the helper's parameter up by the model's name. Round 3 reads the parameter `<first component>_`
as the IR local `<first component>` when the method has that local, has no local of the spelled name, and the local
is a scalar. Round 3 also applies round 2's repair of F1 and F2: `R` and `R` planted pass.

| Package | What it holds | On the walk of round 2 (ecj) |
|---|---|---|
| `N` | O4's three methods, a case now | `n1` refused |
| `S` | 24 honest methods with a scalar local `t`: two locals the loop changes; long, boolean, char; the loop's variable; a parameter the loop leaves; nested loops; a join, a store, a return in the body; with round 2's F1 and F2 shapes; two loops; a local `t_` of its own; read after the loop only; a local of the body; a recursive method with a loop; joins before and after the loop | 19 refused |
| `S` planted | fifteen wrong models (the table below); the nine others close | |
| `Y` | seven honest methods with an array named `t` that the loop reads or stores through and does not assign | all close |
| `W` | package `io.acme`: locals `io` (renamed), `acme` and `W` (not) | `w1` refused |
| `X`, `X` planted | findings F3 and F4, their neighbours, and seven wrong models for the repaired walk | 10 refused |

### The plants (`S`, planted)

| Method | The model after the plant | Refusal |
|---|---|---|
| `s1` | the method passes the two locals to the loop in the other order | `loop local "t" differs from the walk's state` |
| `s2` | long: subtracts the element | the same |
| `s3` | boolean: xor of the new value with itself | the same |
| `s4` | the repeat passes the sum and the loop's variable in the other order | `loop local "s" differs from the walk's state` |
| `s5` | the method passes the loop's variable where the loop takes the parameter `t` | the same |
| `s7` | the outer loop passes its variable where the inner loop takes `t` | `loop local "t" differs from the walk's state` |
| `s9` | stores the element where the method stores `t` | `model uses a different store operation` |
| `s10` | the join's repeat passes `t` and the loop's variable in the other order | `loop local "t" differs from the walk's state` |
| `s12` | the second loop starts from the loop's variable, not from the first loop's `t` | the same |
| `s13` | returns the loop's variable | `entry preservation is not reflexive` |
| `s16` | adds the sum to itself where the method adds `t` | the same |
| `s18` | a recursive method: adds the call's result to itself | `written class has a different post-state value` |
| `s20` | a join after the loop takes the parameter `a` where the method passes `t` | `entry preservation is not reflexive` |
| `s22` | stores the loop's variable where the method stores `t` | `model uses a different store operation` |
| `s24` | adds the parameter `a` where the method adds the body's local | `loop local "t" differs from the walk's state` |

### Findings F3 and F4 (`X`, `X` planted): fail on round 3's walk

Each of `x1` to `x9` stops with O4's message, `no IR local for loop parameter t_`; with the local named `w` each
closes.

- **F3** (`x1` to `x5`): the join helper of a recursive method takes the renamed local (a recursive method reserves
  the same component). `recursionJoinPoint` reads the helper's names by `parameterNames`, not by `loopParameterNames`.
- **F4** (`x6` to `x9`): the renamed local is an array that the loop assigns (to null). `loopParameterNames` gives the
  IR name to a scalar only.

`x10` to `x14` close on the walk of round 3: a recursive method's loop and join, two methods that call each other, a
parameter of a recursive method, a store of two divisions.

`repair/ReferenceWalk-round3.patch` (`git apply` at the root) uses `loopParameterNames` in `recursionJoinPoint` and
drops the scalar test. With it (a scratch library, round 3's record) all of `X` closes under both compilers, the
seven plants of `X` are refused as `expected/verdicts.tsv` says, and `S`, `S` planted, `Y`, `N`, `W`, `R`, `R` planted,
`G`, `Q` planted and `B` are judged as on the branch.

| Method | The model after the plant (`X`, planted) | Refusal on the repaired walk |
|---|---|---|
| `x1` | the join adds the call's result to itself | `written class has a different post-state value` |
| `x2` | the join adds the other local | the same |
| `x3` | long: the join subtracts the call's result | the same |
| `x4` | quotient and remainder subtracted in the other order | `node rule does not match the current model` |
| `x5` | the join adds the index | `written class has a different post-state value` |
| `x6` | the sum is twice the length | `loop local "s" differs from the walk's state` |
| `x9` | adds the bound `n` where the method adds the loop's variable | the same |

## Round 4: the narrowed change (the renamed local is main's again)

The person split the change (2026-12-02): round 3's reading of a renamed loop local (`loopParameterNames`, observation
O4) leaves it, with findings F3 and F4 and observation O6, for a task of its own. Round 4 removes it:
`ReferenceWalk.lean` differs from main's in `bindDivisions` only. The division changes stay (round 1, round 2, round
3's repair of F1 and F2). The sections "Round 3" above describe the walk of round 3 and are kept for that task.

What the set expects since round 4:

| Package | Since round 4 |
|---|---|
| `N`, `W` | `n1` and `w1` refused, `no IR local for loop parameter t_` (`io_`), marked `open`; the others close |
| `S` | 19 of 24 refused with that message at the loop, marked `open`; `s5`, `s14`, `s16`, `s17`, `s21` close |
| `S` planted | all fifteen wrong models refused: thirteen by the lookup's stop, which comes before the plant's own; `s5` and `s16` by their own (`loop local "s" differs from the walk's state`, `entry preservation is not reflexive`); six honest ones `open` |
| `X` | `x1` to `x10` refused with that message, marked `open`; `x11` to `x14` close |
| `X` planted | all seven wrong models refused: six by the lookup's stop, `x4` by its own (`node rule does not match the current model`); three honest ones `open` |
| `Y` | unchanged: all seven close, as on main |
| `Z`, `Z` planted | new, below |

A row marked `open` in `expected/verdicts.tsv` is an honest model that main's walk refuses: a completeness gap that is
routed, pinned here so that the narrowed change gives main's answer and nothing with a renamed loop local is accepted
through another path. On an unplanted package with such rows the validation check must refuse the package (exit 1,
`refused <package> package.build`), so nothing of it counts as validated. Each of these packages, elaborated against
main's `ReferenceWalk.lean` and the branch's (scratch libraries, round 4's record), gives the same output byte for
byte, under both compilers. The task that repairs O4 turns the rows: `expected/verdicts-o4.tsv` holds round 3's rows
for the plants, and the `open` rows go.

### `Z`, `Z` planted: the divisions that stay, next to the renamed spelling

Seven honest methods in package `t` with a loop and a local `t`, spelled `t_`, that no loop helper takes as a
parameter that changes: F2's shape before the loop with the result in `t_` (`z1`); F1's and F2's shapes in the body
with `t_` a parameter the loop leaves alone, as dividend and as divisor (`z2`, `z3`); a local of the body that takes
two divisions and is divided twice in a condition (`z4`); an if on two divisions after the loop (`z5`); the scalar
walk's copy of round 1 on `t_` after a loop and by `t_` in the body (`z6`, `z7`). All close under both compilers and
are validated. Main's reference walk refuses `z1` to `z4` at the divisions (`no checked model binding for irem`), not
at the name.

| Method | The model after the plant (`Z`, planted) | Refusal |
|---|---|---|
| `z1` | quotient and remainder subtracted in the other order into `t_` | `entry preservation is not reflexive` |
| `z2` | the remainder of the loop's variable where the method divides `t` | `no checked model binding for irem` |
| `z3` | dividend and divisor exchanged (the checked divisor is `t`) | `division has no preceding successful check` |
| `z4` | the remainder of the element where the method divides `t` | `no checked model binding for irem` |
| `z7` | the scalar walk: a second quotient of the copy where the method takes its remainder | `no checked model binding for Java.irem u t_` |

## Observation O6 (round 3): `probes/V.java`, not a case

What is left of O4 outside round 3's repair and F3 and F4. Every other spelling of the emitter that differs from the
IR name still stops at the loop, `no IR local for loop parameter <spelling>`, on the walks of rounds 2 and 3 alike:
a constructor's name (`none` is `j_none_`, `some` is `j_some_`), one of D7's four words in the name (`unsafe` is
`un_safe`), a captured global (`Bool` is `Bool_`), and the local named like the package together with a local of the
spelled name (`t` and `t_`: `t__`). A word of Lean (`at`, `from`, `end`, `in`) and the name of a temporary (`q1`,
`len1`) keep their names and close.

## The deep run in parts

`CASES='<regex>' run.sh --deep .`, one part a command: `P-planted|A|P`, `C|D|B`, `diag-d-.*`, `diag-control-.*`,
`F|G`, `Q|Q-planted`, `R|R-planted`, `S|S-planted|N|W|Y`, `X|X-planted`, `Z|Z-planted`.
