-- Command-test stand-ins, not JVM verdict fixtures. Installed under ProofRegression.Models.
import AchatesExec
namespace ReviewR3
def identity (x : JInt) : JResult JInt := .ok x
def zeroArgs : JResult JInt := .ok 7#32
end ReviewR3
