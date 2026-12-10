-- achates-fixture
-- source: review:M0-T6
-- feature: D3 models against the JDK on inputs outside the spike's rows (carry with `i` in 0..4, top bits set, short and long arrays, every index edge; a 15³ grid for `scale`)
-- verdict: ACCEPT             (run.sh runs this file's `main` and compares its output byte for byte with D3Oracle.java on the pinned JDK)
-- evidence: jvm               (4860 rows; `none`/`throw` lines carry the exception class name)
-- compilers: lean v4.34.1, javac 21 (Temurin 21.0.12.1+1)
import D3
open D3

namespace Review

def V : List JLong := [0, 1, -1, 0xFFFFFFF, 0x10000000, 0x8000000000000000, 0x7FFFFFFFFFFFFFFF,
  0xFFFFFFF0, 0x123456789ABCDEF0, -0xFFFFFFF, 0x8000000000000001, 0x7FFFFFFFFFFFFFFE]
def I : List JInt := [0x80000000, -1, 0, 1, 2, 3, 4, 5, 0x7FFFFFFF]

def longs (w : List JLong) : String := "[" ++ ", ".intercalate (w.map fun x => toString x.toInt) ++ "]"

def loop0Row (w : List JLong) (carry : JLong) (i : JInt) : String :=
  let res := match Limbs.norm.loop0 ⟨w⟩ carry i with
    | .ok (l, c) => s!"ok {longs l.w} {c.toInt}"
    | .throw e => s!"throw {e.cls}"
    | .div => "div"
  s!"loop0 {longs w} {carry.toInt} {i.toInt} = {res}"

def scaleRow (a b c : JInt) : String :=
  let res := match scale a b c with
    | .ok r => s!"ok {r.toInt}"
    | .throw e => s!"throw {e.cls}"
    | .div => "div"
  s!"scale {a.toInt} {b.toInt} {c.toInt} = {res}"

def E : List JInt := [0x80000000, 0x80000001, -0x40000000, -12345, -7, -2, -1, 0, 1, 2, 7, 12345,
  0x40000000, 0x7FFFFFFE, 0x7FFFFFFF]

/-- The same enumeration as `D3Oracle.java`'s `main`, in the same order and format. -/
def main : IO Unit := do
  let n := V.length
  for t in List.range n do
    for carry in V do
      for i in I do
        IO.println (loop0Row [V[t % n]!, V[(t + 1) % n]!, V[(t + 2) % n]!, V[(t + 3) % n]!] carry i)
  for len in List.range 7 do
    let w := (List.range len).map fun j => V[(j * 5 + 3) % n]!
    for i in I do
      IO.println (loop0Row w 0 i)
      IO.println (loop0Row w 0x8000000000000000 i)
      IO.println (loop0Row w 0xFFFFFFF i)
  for a in E do
    for b in E do
      for c in E do
        IO.println (scaleRow a b c)

end Review

def main : IO Unit := Review.main
