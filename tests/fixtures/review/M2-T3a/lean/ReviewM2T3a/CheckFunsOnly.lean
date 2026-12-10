-- Reviewer check file for M2-T3a: the documented recipe (docs/naming.md "The check on a generated
-- package", decision "M2-T3a" item 6) scans `Funs` alone. `Funs` holds `p.A.spin`, a member of a
-- block whose bottom is `ok 0` (`ReviewM2T3a.Funs.spin_ok`), and `p.A.m`, a call to a loop with the
-- fallback bottom. This command must fail (run.sh requires an error at this line). Not an
-- `achates fixtures` fixture (no marker).
import ReviewM2T3a.Funs
import AchatesProof.FixpointCheck
#assert_all_jresult_fixpoints_in ReviewM2T3a.Funs
