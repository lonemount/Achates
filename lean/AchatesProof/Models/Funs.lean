import AchatesExec
import AchatesProof.Models.Types

/- Stand-in emitted models for statement modules rooted at AchatesProof. -/
namespace AchatesProof.Models

def g (x : JInt) : JResult JInt := if x = 0#32 then .ok 0#32 else .div
def h (x : JInt) : JResult JInt := .ok x
def k (a b : JInt) : JResult JInt := .ok (a + b)
mutual
def k.loop0 (a b : JInt) : JResult JInt :=
  if a == 0#32 then .ok b else k.loopOther (a - 1#32) b
partial_fixpoint
def k.loopOther (a b : JInt) : JResult JInt :=
  if a == 0#32 then .ok b else k.loop0 (a - 1#32) b
partial_fixpoint
end
def k.outline1 (a b : JInt) : JResult JInt := .ok (a + b)
def k.join2 (a b : JInt) : JResult JInt := .ok (a + b)
def k.handwritten (a b : JInt) : JResult JInt := .ok (a + b)
def recursive (x : JInt) : JResult JInt :=
  if x == 0#32 then .ok x else recursive (x - 1#32)
partial_fixpoint
-- A method with an auxiliary-looking name has no generated constant above it.
def loop1 (x : JInt) : JResult JInt := .ok x
def array (a : JArrayRef JInt) : JResult (JArrayRef JInt) := .ok a
def byteArray (a : JArrayRef JByte) : JResult (JArrayRef JByte) := .ok a
def two (x : JInt) (_a : JArrayRef JInt) : JResult JInt := .ok x
def zero : JResult JInt := .ok 0#32
def seven : JResult JInt := .ok 7#32
def unit (_x : JInt) : JResult Unit := .ok ()
def notModel (x : JInt) : JInt := x

-- Field projections and constructors belong to Types, not this method module.
def Cell.read (c : Option Cell.«#T») : JResult JInt :=
  Java.getfield c (fun c => c.«#value»)

def Cell.write (c : Option Cell.«#T») (v : JInt) : JResult Cell.«#T» :=
  Java.putfield c (fun c v => { c with «#value» := v }) v

-- The second method reuses the first method's matcher, with different arms.
def matcherOwner (c : Option Cell.«#T») : JResult JInt :=
  match c with
  | none => .ok 0#32
  | some c => .ok c.«#value»

def matcherBorrower (c : Option Cell.«#T») : JResult JInt :=
  match c with
  | none => .ok 0#32
  | some c => .ok (c.«#value» + 1#32)

mutual
def fuelEven (fuel : Nat) (x : JInt) : JResult Bool :=
  match fuel with
  | 0 => .div
  | fuel + 1 => if x == 0#32 then .ok true else fuelOdd fuel (x - 1#32)
def fuelOdd (fuel : Nat) (x : JInt) : JResult Bool :=
  match fuel with
  | 0 => .div
  | fuel + 1 => if x == 0#32 then .ok false else fuelEven fuel (x - 1#32)
end

mutual
def even (x : JInt) : JResult Bool :=
  if x == 0#32 then .ok true else odd (x - 1#32)
partial_fixpoint
def odd (x : JInt) : JResult Bool :=
  if x == 0#32 then .ok false else even (x - 1#32)
partial_fixpoint
end

end AchatesProof.Models
