-- Reviewer check file for M2-T3a: with every module of the package named, the scan finds both loops
-- of `Consts`. This command must fail (run.sh requires an error at this line), and this file pins
-- that the fix is available with the branch's check as it is: scan every module the package has.
import ReviewM2T3a.Funs
import AchatesProof.FixpointCheck
#assert_all_jresult_fixpoints_in ReviewM2T3a.Consts ReviewM2T3a.Funs
