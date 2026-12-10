/-!
# Reviewer fixture for M0-T4: the spike's oracle encoding

`check.sh` appends this file to `lean/Spikes/D1.lean` (minus the spike's `main`). It is separate
from `D1Edge.lean` because a failing `#guard` stops `lean --run` before the grid is printed.

Round 1: `D1.excWord = 2^40` stood for ArithmeticException in `Res.word`, in `renderRow`, in the
note's `D1Oracle.java` and in `D1Random.java`, but 2^40 is also a value the long operations produce:
`(2^32 + 1) * 2^40 = 2^72 + 2^40 ≡ 2^40 (mod 2^64)`. The spike's renderer therefore printed a plain
value as an exception (the JDK prints `1099511627776`), and the checksums folded the two the same
way. Nothing in the spike's grid hit the word, so the comparison there was unaffected, but an
oracle format M1 inherits must keep the exception out of band. The guards below are stated against
the spike's `renderRow`, `Res.word`, `checksum` and `foldOutcome`; if their shape changes, restate
them. -/

open D1

#guard (lmul (i64 4294967297) (i64 1099511627776)).toInt = 1099511627776
#guard renderRow "lmul" (4294967297, some 1099511627776, (Res.ok (lmul (i64 4294967297) (i64 1099511627776))).word)
  = "lmul 4294967297 1099511627776 1099511627776"


/-! ### Round 2 (2026-09-30): the exception is out of band in the row type and in the checksum

`Res.word` is now `Option Word` (`none` is the exception) and `checksum` folds a tag word before
a result and a tag alone for the exception. These guards pin that shape independently of the
spike's own guards: a result that equals the old marker is a result, a division by zero is the
exception, and the checksum tells "threw" from "returned 0" (what `idiv` without its zero test
returns, since core `sdiv x 0 = 0`) and from "returned 2^40". -/

#guard (Res.arith : Res JInt).word = none
#guard (Res.ok (lmul (i64 4294967297) (i64 1099511627776))).word = some (1#64 <<< 40)
#guard renderRow "idiv" (7, some 0, (idiv (i32 7) (i32 0)).word) = "idiv 7 0 ArithmeticException"
#guard renderRow "ldiv" (-9223372036854775808, some 0, (ldiv (i64 (-9223372036854775808)) (i64 0)).word)
  = "ldiv -9223372036854775808 0 ArithmeticException"
#guard checksum (grid [7] [0] i32 i32 idiv) ≠ checksum (grid [7] [0] i32 i32 fun a b => .ok (a.sdiv b))
#guard foldOutcome 0xcbf29ce484222325#64 none ≠ foldOutcome 0xcbf29ce484222325#64 (some (1#64 <<< 40))
#guard foldOutcome 0xcbf29ce484222325#64 none ≠ foldOutcome 0xcbf29ce484222325#64 (some 0#64)
