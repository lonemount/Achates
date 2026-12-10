#!/usr/bin/env bash
# The trusted Lean paths hold none of `sorry`, `axiom`, `implemented_by` or `unsafe` (CLAUDE.md "Never", PLAN §1
# rule 4).
#   lean/AchatesExec.lean, lean/AchatesExec/: not in code, not in comments, not in the README. Case-insensitive, so capitalization
#     cannot hide one.
#   lean/AchatesProof.lean, lean/AchatesProof/, lean/ProofRegression.lean, lean/ProofRegression/ (M8-T4): in the code of the .lean
#     files. The proof libraries talk about axioms (`#print axioms`, `collectAxioms`, the audit of Sealed.lean, its message strings), so
#     comments and string literals are not read; every word of the code is, case-insensitively, whole (a name's dots and quotes
#     separate words, so `Foo.axiom` is a hit and `collectAxioms`, `axiomInfo` and `isUnsafe` are not): `sorry`, `sorryAx`, `axiom`,
#     `implemented_by`, `unsafe`. Comments (`--`, nested `/- -/`), strings and character literals are skipped by a small reader that
#     follows Lean's rules; the kernel-level check is scripts/audit-axioms.sh (`sorryAx` and every axiom, found in the compiled
#     libraries), and this one keeps `unsafe` and `implemented_by` out and the other two from being written at all.
#   scripts/exec-keywords.sh [<repo root>]     (default: the current directory)
#   scripts/exec-keywords.sh --self-test       scratch trees under build/
# Exit 0 when clean, 1 on a hit, 2 when grep or the paths fail.
set -u

# code_hits <file>...: "<file>:<line>: <line text>" for each line of the code of a Lean file that has a forbidden word; exit 1 when there is one.
code_hits() {
  awk -v q="'" '
    function reset() { depth = 0; instr = 0 }
    FNR == 1 { reset() }
    {
      l = $0; n = length(l); code = ""; i = 1
      while (i <= n) {
        c = substr(l, i, 1); two = substr(l, i, 2)
        if (depth > 0) {
          if (two == "/-") { depth++; i += 2 } else if (two == "-/") { depth--; i += 2 } else i++
          code = code " "
        } else if (instr) {
          if (c == "\\") i += 2; else if (c == "\"") { instr = 0; i++ } else i++
          code = code " "
        } else if (two == "--") { break }
        else if (two == "/-") { depth = 1; i += 2; code = code " " }
        else if (c == "\"") { instr = 1; i++; code = code " " }
        else if (c == q) {
          # A character literal (a quote, one character, a quote; or a quote, a backslash, an escape, a quote) or a prime. After a letter, digit or underscore it is part of a name.
          prev = (i > 1) ? substr(l, i - 1, 1) : " "
          if (prev ~ /[A-Za-z0-9_]/) { code = code c; i++ }
          else if (substr(l, i + 1, 1) == "\\") { j = index(substr(l, i + 3), q); if (j == 0) i = n + 1; else i += 3 + j; code = code " " }
          else if (substr(l, i + 2, 1) == q) { i += 3; code = code " " }
          else { code = code c; i++ }
        }
        else { code = code c; i++ }
      }
      t = tolower(code)
      if (t ~ ("(^|[^a-z0-9_!?" q "])(sorry|sorryax|axiom|implemented_by|unsafe)($|[^a-z0-9_!?" q "])")) { printf "%s:%d: %s\n", FILENAME, FNR, $0; hit = 1 }
    }
    END { exit hit ? 1 : 0 }' "$@"
}

run() {
  local root="$1" hits rc files
  [ -f "$root/lean/AchatesExec.lean" ] || { echo "exec-keywords: $root/lean/AchatesExec.lean not found" >&2; return 2; }
  [ -d "$root/lean/AchatesExec" ] || { echo "exec-keywords: $root/lean/AchatesExec/ not found" >&2; return 2; }
  hits="$(grep -rniE 'sorry|axiom|implemented_by|unsafe' "$root/lean/AchatesExec.lean" "$root/lean/AchatesExec" 2>&1)"
  case $? in
    0) echo "exec-keywords: FAIL, a forbidden keyword is in the trusted Lean paths:" >&2; printf '%s\n' "$hits" >&2; return 1 ;;
    1) ;;
    *) echo "exec-keywords: grep error: $hits" >&2; return 2 ;;
  esac
  files="$( { ls "$root/lean/AchatesProof.lean" "$root/lean/ProofRegression.lean" 2> /dev/null; find "$root/lean/AchatesProof" "$root/lean/ProofRegression" -name '*.lean' -type f 2> /dev/null; } | sort )"
  if [ -n "$files" ]; then
    # shellcheck disable=SC2086
    hits="$(code_hits $files 2>&1)"; rc=$?
    case $rc in
      0) ;;
      1) echo "exec-keywords: FAIL, a forbidden keyword is in the code of the proof libraries:" >&2; printf '%s\n' "$hits" >&2; return 1 ;;
      *) echo "exec-keywords: awk error: $hits" >&2; return 2 ;;
    esac
  fi
  echo "exec-keywords: ok"
}

self_test() {
  local fails=0 here work out rc
  here="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
  mkdir -p "$here/build"
  work="$(mktemp -d "$here/build/exec-keywords-self-test.XXXXXX")" || exit 2
  trap 'rm -rf "$work"' EXIT
  mkdir -p "$work/lean/AchatesExec" "$work/lean/AchatesProof" "$work/lean/ProofRegression"
  : > "$work/lean/AchatesExec.lean"
  expect() { # expect <name> <want exit> <stderr grep or -> : run on $work
    out="$(run "$work" 2>&1)"; rc=$?
    [ "$rc" = "$2" ] || { echo "exec-keywords self-test FAIL: $1: exit $rc, wanted $2: $out" >&2; fails=$((fails + 1)); return; }
    [ "$3" = - ] || printf '%s\n' "$out" | grep -qF -- "$3" || { echo "exec-keywords self-test FAIL: $1: output lacks '$3': $out" >&2; fails=$((fails + 1)); }
  }
  local P="$work/lean/AchatesProof/T.lean" R="$work/lean/ProofRegression/T.lean" X="$work/lean/AchatesExec/T.lean"
  expect "a clean tree" 0 "exec-keywords: ok"
  # AchatesExec: the whole text, comments included.
  printf '/-- no axioms here -/\ndef a := 1\n' > "$X"; expect "AchatesExec: a word in a comment" 1 "T.lean"; : > "$X"
  printf 'def a := 1 -- SORRY\n' > "$X"; expect "AchatesExec: capitalization" 1 "T.lean"; : > "$X"
  # The proof libraries: comments, strings and names that only contain a word pass.
  printf -- '-- axiom, sorry, unsafe\n/- axiom\n  /- nested sorry -/ still a comment: unsafe -/\n/-- the audit of axioms -/\ndef a := "an axiom and unsafe and sorry"\n#print axioms a\ndef b (x : Nat) := collectAxioms x\ndef c := Lean.ConstantInfo.axiomInfo\ndef d := o.isUnsafe\n' > "$P"
  expect "proofs: comments, strings, longer names" 0 "exec-keywords: ok"
  printf 'def a := 1 /- an open comment\nspanning lines axiom\n-/ def b := 2\n' > "$P"; expect "proofs: a multi-line comment" 0 "exec-keywords: ok"
  printf 'def s := "a string\nspanning lines with sorry\n" def t := 1\n' > "$P"; expect "proofs: a multi-line string" 0 "exec-keywords: ok"
  # The code is read.
  printf 'axiom foo : False\n' > "$P"; expect "proofs: axiom" 1 "T.lean:1: axiom foo"
  printf 'theorem t : 1 = 2 := by\n  sorry\n' > "$P"; expect "proofs: sorry" 1 "T.lean:2:"
  printf 'theorem t : 1 = 2 := sorryAx _ true\n' > "$P"; expect "proofs: sorryAx" 1 "T.lean:1:"
  printf 'unsafe def f := 1\n' > "$P"; expect "proofs: unsafe" 1 "T.lean:1:"
  printf '@[implemented_by g] def f := 1\n' > "$P"; expect "proofs: implemented_by" 1 "T.lean:1:"
  printf 'AXIOM foo : False\n' > "$R"; : > "$P"; expect "proofs: capitalization, in ProofRegression" 1 "ProofRegression/T.lean"
  printf 'def a := Foo.axiom\n' > "$R"; expect "proofs: a name with a dot is a word" 1 "T.lean:1:"
  # The reader cannot be hidden from: a character literal that holds a quote or a dash, a comment closed early, an escaped quote.
  printf "def q := '\"'\naxiom evil : False\ndef r := '\"'\n" > "$R"; expect "proofs: a quote character literal does not open a string" 1 "T.lean:2: axiom evil"
  printf "def q := '-'\ndef r := '/'\naxiom evil : False\n" > "$R"; expect "proofs: dash and slash literals" 1 "T.lean:3:"
  printf "def q := '\\\\''\naxiom evil : False\n" > "$R"; expect "proofs: an escaped quote literal" 1 "T.lean:2:"
  printf 'def s := "a \\" quote"\naxiom evil : False\n' > "$R"; expect "proofs: an escaped quote in a string" 1 "T.lean:2:"
  printf '/- /- inner -/ outer -/ axiom evil : False\n' > "$R"; expect "proofs: code after a nested comment" 1 "T.lean:1:"
  printf '/- a -/ def x := 1 /- b -/ axiom evil : False\n' > "$R"; expect "proofs: code between two comments" 1 "T.lean:1:"
  printf "def h' := 1\ndef i := h'\naxiom evil : False\n" > "$R"; expect "proofs: primes in names" 1 "T.lean:3:"
  : > "$R"; printf '/- the root of the library: no axiom -/\n' > "$work/lean/ProofRegression.lean"; expect "proofs: the root file, comment only" 0 "exec-keywords: ok"
  printf 'axiom x : False\n' > "$work/lean/ProofRegression.lean"; expect "proofs: the root file, code" 1 "ProofRegression.lean:1:"
  printf -- '-- not Lean\naxiom\n' > "$work/lean/ProofRegression/README.md"; : > "$work/lean/ProofRegression.lean"; expect "proofs: a README is not code" 0 "exec-keywords: ok"
  # The tree it is run on: the real one is clean.
  out="$(run "$here" 2>&1)"; rc=$?
  [ "$rc" = 0 ] || { echo "exec-keywords self-test FAIL: the checkout: exit $rc: $out" >&2; fails=$((fails + 1)); }
  if [ "$fails" = 0 ]; then echo "exec-keywords self-test: ok"; exit 0; fi
  echo "exec-keywords self-test: $fails failed" >&2; exit 1
}

case "${1:-}" in
  --self-test) self_test ;;
  -h|--help) sed -n '2,18p' "$0"; exit 0 ;;
  *) run "${1:-.}"; exit $? ;;
esac
