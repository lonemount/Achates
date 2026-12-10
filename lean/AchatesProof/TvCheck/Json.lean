import Lean.Data.Json.Parser

/-! Lean's JSON object parser inserts into a map and overwrites duplicate keys.
Manifest inputs must have an unambiguous method set, so use the same primitive
parsers with duplicate detection at every object depth. -/
namespace AchatesProof.TvCheck.StrictJson
open Lean Std.Internal.Parsec Std.Internal.Parsec.String Lean.Json.Parser

mutual
  partial def array (acc : Array Json) : Parser Json := do
    let acc := acc.push (← value)
    match ← Std.Internal.Parsec.any with
    | ']' => ws; return .arr acc
    | ',' => ws; array acc
    | _ => fail "unexpected character in array"

  partial def object (acc : Std.TreeMap.Raw String Json) : Parser Json := do
    lookahead (· == '"') "object key"; skip
    let key ← str
    if acc.contains key then fail s!"duplicate object key: {key}"
    ws; lookahead (· == ':') ":"; skip; ws
    let val ← value
    let acc := acc.insert key val
    match ← Std.Internal.Parsec.any with
    | '}' => ws; return .obj acc
    | ',' => ws; object acc
    | _ => fail "unexpected character in object"

  partial def value : Parser Json := do
    match ← peek! with
    | '[' =>
      skip; ws
      if (← peek!) == ']' then skip; ws; return .arr #[]
      array #[]
    | '{' =>
      skip; ws
      if (← peek!) == '}' then skip; ws; return .obj ∅
      object ∅
    | _ => Lean.Json.Parser.anyCore
end

def parse (s : String) : Except String Json :=
  Parser.run (do ws; let result ← value; eof; pure result) s

end AchatesProof.TvCheck.StrictJson
