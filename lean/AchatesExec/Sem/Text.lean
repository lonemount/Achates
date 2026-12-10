import AchatesExec.Sem.Ir

namespace Sem

/-- A structural prefix test, including the empty prefix. -/
def textPrefix : List Char → List Char → Bool
  | [], _ => true
  | _ :: _, [] => false
  | p :: ps, c :: cs => p == c && textPrefix ps cs

/-- String-pattern containment with a kernel-reducible list traversal. -/
def textContains (pattern : List Char) : List Char → Bool
  | [] => pattern.isEmpty
  | c :: cs => textPrefix pattern (c :: cs) || textContains pattern cs

/-- Split at a single character, retaining empty segments as `String.splitOn` does. -/
def textSplit (sep : Char) : List Char → List (List Char)
  | [] => [[]]
  | c :: cs =>
    if c == sep then [] :: textSplit sep cs else
    match textSplit sep cs with
    | [] => [[c]]
    | part :: parts => (c :: part) :: parts

/-- ASCII binary names, with the same per-segment rule as `Bridge.isClassName`. -/
def className (name : String) : Bool :=
  (textSplit '.' name.toList).all fun seg =>
    match seg with
    | [] => false
    | c :: cs => start c && cs.all (fun x => start x || x.isDigit)
where
  start (c : Char) : Bool :=
    (65 ≤ c.toNat && c.toNat ≤ 90) || (97 ≤ c.toNat && c.toNat ≤ 122) || c == '_' || c == '$'

/-- IR §§2.7, 3.2: canonical decimal digits; no separators, sign or leading zero. -/
def decimalMagnitude : List Char → Option Nat
  | ['0'] => some 0
  | c :: cs => if '1' ≤ c && c ≤ '9' then go (c.toNat - '0'.toNat) cs else none
  | [] => none
where
  go (n : Nat) : List Char → Option Nat
    | [] => some n
    | c :: cs => if c.isDigit then go (n * 10 + (c.toNat - '0'.toNat)) cs else none

/-- Canonical signed decimal, including rejection of negative zero. -/
def decimal (s : String) : Option Int :=
  match s.toList with
  | '-' :: cs => do
    let n ← decimalMagnitude cs
    if n == 0 then none else some (.negOfNat n)
  | cs => (decimalMagnitude cs).map Int.ofNat

end Sem
