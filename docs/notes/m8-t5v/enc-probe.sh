#!/usr/bin/env bash
# The encoding of scripts/check_statements.lean (M8-T5v), tested as the program has it: `hexDigit` and `enc` are cut out of the program's text (not retyped),
# put before a list of `#guard`s and a reference decoder, and checked by Lean. The probe has no file or process IO: its effect is a build error (a `#guard` that
# fails) or nothing. Run from the checkout:  docs/notes/m8-t5v/enc-probe.sh [<root>]   (default: the current directory); exit 0 when every guard holds.
set -euo pipefail
root="$(cd "${1:-.}" && pwd)"
out="$root/build/m8-t5v"; mkdir -p "$out"
prog="$root/scripts/check_statements.lean"
{
  echo 'import Lean'
  echo 'open Lean'
  # from `def hexDigit` to the line before `/-- A record of the listing`
  sed -n '/^def hexDigit/,/^\/-- A record of the listing/p' "$prog" | sed '$d'
  cat <<'LEAN'
/-- The reference decoder: `%XX` is a byte, any other character is its UTF-8 bytes. -/
def hexVal (c : Char) : Nat := if c.isDigit then c.toNat - 48 else c.toNat - 55
partial def dec (cs : List Char) (acc : ByteArray) : ByteArray :=
  match cs with
  | '%' :: a :: b :: rest => dec rest (acc.push (UInt8.ofNat (hexVal a * 16 + hexVal b)))
  | c :: rest => dec rest (acc ++ (String.singleton c).toUTF8)
  | [] => acc
def decode (s : String) : String := String.fromUTF8! (dec s.toList ByteArray.empty)

#guard enc "" == ""
#guard enc "abc" == "abc"
#guard enc "a b" == "a b"
#guard enc "~" == "~" && enc "#" == "#" && enc "&" == "&" && enc "$" == "$" && enc "\"" == "\"" && enc "'" == "'"
#guard enc "a\tb" == "a%09b"
#guard enc "a\nb" == "a%0Ab"
#guard enc "a\rb" == "a%0Db"
#guard enc "a%b" == "a%25b"
#guard enc "%41" == "%2541"
#guard enc "\x00" == "%00" && enc "\x1f" == "%1F" && enc "\x7f" == "%7F"
#guard enc "«»" == "%C2%AB%C2%BB"
#guard enc "é" == "%C3%A9"
#guard enc "→" == "%E2%86%92"
#guard enc "😀" == "%F0%9F%98%80"
#guard enc "«x\tzeroRemainder\nmodule\tz\n#»" == "%C2%ABx%09zeroRemainder%0Amodule%09z%0A#%C2%BB"
#guard (enc "ProofRegression.Gcd.exn_free").all fun c => ' ' ≤ c && c ≤ '~'
-- an encoded field holds no tab, newline, carriage return or control, and no byte of 0x80 and above
#guard ["a\tb\nc\rd\x01e\x7ff%g«h»é→😀", "\t\n\r", "%%%", "%25", "\x00\x01\x02"].all fun s => (enc s).all fun c => ' ' ≤ c && c ≤ '~'
-- injective: the reference decoder inverts it
#guard ["", "a", "a%", "%", "%%", "%41", "%2541", "a\tb", "\n", "«»", "é", "→", "😀", "A\x00B", "\x7f", "a b", "~#&$'\"", "«x\tz\n#»"].all fun s => decode (enc s) == s
-- the canonical forms: a byte that is itself is never written as %XX
#guard ["abc XYZ 019 ~!\"#$&'()*+,-./:;<=>?@[\\]^_`{|}"].all fun s => enc s == s
LEAN
} > "$out/EncProbe.lean"
bash "$root/scripts/lake.sh" --root "$root" env lean "$out/EncProbe.lean" > "$out/EncProbe.out" 2>&1 && [ ! -s "$out/EncProbe.out" ] && echo "enc-probe: ok ($(grep -c '^#guard' "$out/EncProbe.lean") guards)" || { cat "$out/EncProbe.out" >&2; echo "enc-probe: FAIL" >&2; exit 1; }
