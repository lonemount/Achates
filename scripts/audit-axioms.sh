#!/usr/bin/env bash
# The axiom audit (M8-T4; plan/M8-tasks.md, "M8-T4", item 3; M8-T4c, decision "M8-T4c"; M8-T5m, decision "M8-T5b", round 6, items 54 and 59): reads the
# listing of scripts/check_statements.lean (its `axiom` lines, one for each pair of a declaration of the suite or of the library and an axiom it depends
# on, and its `type` lines, one for each axiom the audit does not know by name; the other lines of that listing are the statement check's and are not read
# here) and decides. The listing is one for both lists, by one enumeration with no test of a name: the old scripts/print_axioms.lean, which went, left
# out every internal-detail name, and a statement named `_nd` was never audited (the reviewer's O1 of M8-T5j). The listing's header counts the suite's
# declarations and the library's; the audit counts both.
#   scripts/audit-axioms.sh [<listing>]     (default: standard input)
#   scripts/audit-axioms.sh --self-test     fabricated listings, one for each rule
# Allowed: the three standard axioms, `propext`, `Classical.choice`, `Quot.sound`. Listed apart, under "native", with the declarations
# that use them: `Lean.ofReduceBool`, and the `bv_decide` auxiliaries. An axiom is a `bv_decide` auxiliary when BOTH hold: (1) its name ends
# `._native.bv_decide.ax_<n>` or `._native.bv_decide.ax_<n>_<n>` (the two forms Lean writes: inside a `theorem` command the second, in a
# proof that a command elaborates itself, as `achates_theorem` does, the first), and (2) its type is `bv_decide`'s certificate check, the
# `= true` of the verifier, as check_statements.lean writes it:
#   Eq Bool (Std.Tactic.BVDecide.Reflect.verifyBVExpr <P>._expr_def_<n> <P>._cert_def_<n>) Bool.true   (<n> or <n>_<n>, as the name)
# The name alone is not the rule: a hand-written axiom under such a name has another type and is refused, by name. The type is not
# enough alone either: it is judged only for an axiom of the name's form. A listing with no `type` line for such a name refuses it.
# What stays for the reviewer: an `axiom` written by hand with this exact type and names (the keyword check, scripts/exec-keywords.sh,
# refuses the word `axiom` in lean/AchatesProof/ and lean/ProofRegression/), and a theorem that is not by `bv_decide`.
# Refused: `sorryAx`, and any other axiom, each by the declaration that uses it. Exit 0 when every declaration passes, 1 on a refusal,
# 2 when the listing is unreadable (missing, without its header line, or a line that is not a record of the listing).
# THE RECORDS ARE ENCODED (M8-T5v; decision "M8-T5b", round 10, items 97 and 98; the header of scripts/check_statements.lean): every field of every record
# (`statement`, `witness`, `module`, `refused`, `verdict`, `entry`, `tv`, `axiom`, `type`) and the name of each `# left out` line is printable ASCII or `%XX`, XX
# two uppercase hexadecimal digits and canonical (below 20, 7F and above, or 25), else the line is unreadable. No field is decoded: equal encoded fields are
# equal names, and the patterns below, which name plain characters only, judge an encoded name as they judge the plain one. A comment line is the header or a
# `# left out` line and nothing else (a line such as `#<TAB>sorryAx` is no comment: the plant of item 97 (2), which hid a `sorryAx` pair from a reader that
# skipped every line that starts with `#`). A repeated `axiom` pair, a second `type` record of one axiom (equal or not) and a second header are unreadable.
set -u

audit() {
  LC_ALL=C awk -F'\t' '
    function standard(a) { return a == "propext" || a == "Classical.choice" || a == "Quot.sound" }
    # The name of a bv_decide auxiliary: Lean writes ax_<n>_<n> inside a theorem command and ax_<n> outside it.
    function auxname(a)  { return a ~ /\._native\.bv_decide\.ax_[0-9]+(_[0-9]+)?$/ }
    # bv_decide certificate check: the verifier applied to the two definitions bv_decide wrote, `= true`.
    function certtype(t) { return t ~ /^Eq Bool \(Std\.Tactic\.BVDecide\.Reflect\.verifyBVExpr [^ ()]+\._expr_def_[0-9]+(_[0-9]+)? [^ ()]+\._cert_def_[0-9]+(_[0-9]+)?\) Bool\.true$/ }
    function hexval(c) { return index("0123456789ABCDEF", c) - 1 }
    # A field: printable ASCII other than % as itself, every other byte as %XX (uppercase hexadecimal) with XX canonical (not a byte that is itself).
    function valid(f,   v) {
      if (f !~ /^([ -$&-~]|%[0-9A-F][0-9A-F])*$/) return 0
      while (match(f, /%[0-9A-F][0-9A-F]/)) {
        v = hexval(substr(f, RSTART + 1, 1)) * 16 + hexval(substr(f, RSTART + 2, 1))
        if (v >= 32 && v <= 126 && v != 37) return 0
        f = substr(f, RSTART + RLENGTH)
      }
      return 1
    }
    function show(l) { gsub(/[^\t -~]/, "?", l); return l }
    function unreadable(l, why) { printf "audit-axioms: unreadable line: %s%s\n", show(l), why > "/dev/stderr"; bad = 1 }
    # The fields after the kind, all valid.
    function fields_ok(   i) { for (i = 2; i <= NF; i++) if (!valid($i)) { unreadable($0, " (field " i " is not an encoded field)"); return 0 } return 1 }
    /^# check_statements: / {
      if (header != "") { unreadable($0, " (a second header)"); next }
      header = $0; m = $0; l = $0
      sub(/^# check_statements: [0-9]+ modules, /, "", m); sub(/ declarations,.*/, "", m)
      sub(/^.*refused; /, "", l); sub(/ declarations of the library audited.*/, "", l)
      if (m !~ /^[0-9]+$/ || l !~ /^[0-9]+$/) { printf "audit-axioms: unreadable header: %s\n", $0 > "/dev/stderr"; bad = 1 }
      else decls = m + l
      next
    }
    /^# left out: / { f = $0; sub(/^# left out: /, "", f); if (!valid(f)) unreadable($0, " (the name is not an encoded field)"); next }
    /^# left out \(axiom, the audit'"'"'s\): / { f = $0; sub(/^# left out \(axiom, the audit'"'"'s\): /, "", f); if (!valid(f)) unreadable($0, " (the name is not an encoded field)"); next }
    /^#/ { unreadable($0, " (a comment that is no header or left-out line)"); next }
    NF == 0 { next }
    # The records of the statement check in the same listing (scripts/check_statements.lean) are not decided here; their fields are validated like the audit'"'"'s own.
    ($1 == "statement" && NF == 4) || (($1 == "witness" || $1 == "module" || $1 == "refused" || $1 == "verdict") && NF == 3) ||
      ($1 == "entry" && NF == 5) || ($1 == "tv" && NF == 2) { fields_ok(); next }
    $1 == "type" && NF == 3 {
      if (!fields_ok()) next
      if ($2 in ty) { printf "audit-axioms: unreadable listing: two type records for %s\n", $2 > "/dev/stderr"; bad = 1 }
      ty[$2] = $3; next
    }
    $1 != "axiom" || NF != 3 { unreadable($0, " (not a record of the listing)"); next }
    {
      if (!fields_ok()) next
      if (($2 SUBSEP $3) in pair) { printf "audit-axioms: unreadable listing: the pair %s, %s twice\n", $2, $3 > "/dev/stderr"; bad = 1; next }
      pair[$2 SUBSEP $3] = 1; pd[++np] = $2; pa[np] = $3
    }
    END {
      if (header == "") { print "audit-axioms: no header line: the listing is not check_statements.lean output" > "/dev/stderr"; exit 2 }
      if (bad) exit 2
      for (i = 1; i <= np; i++) {
        d = pd[i]; a = pa[i]
        if (standard(a)) { std[d] = 1; continue }
        if (a == "sorryAx") { refused[d "\t" a] = 1; continue }
        if (a == "Lean.ofReduceBool") { if (d in nat) nat[d] = nat[d] ", " a; else nat[d] = a; continue }
        if (auxname(a)) {
          if (a in ty && certtype(ty[a])) { if (d in nat) nat[d] = nat[d] ", " a; else nat[d] = a; continue }
          why[d "\t" a] = (a in ty) ? " (named as a bv_decide auxiliary, but its type is not bv_decide'"'"'s certificate check: " ty[a] ")" \
                                    : " (named as a bv_decide auxiliary, but the listing has no type for it)"
        }
        refused[d "\t" a] = 1
      }
      nstd = 0; for (d in std) nstd++
      nn = 0; for (d in nat) nn++
      nr = 0; for (k in refused) nr++
      printf "audit-axioms: %s declarations audited, %d use standard axioms (propext, Classical.choice, Quot.sound)\n", decls, nstd
      if (nn > 0) {
        printf "native (bv_decide'"'"'s certificate axioms, by name and type), %d declarations:\n", nn
        m = 0; for (d in nat) names[++m] = d
        for (i = 1; i <= m; i++) for (j = i + 1; j <= m; j++) if (names[j] < names[i]) { t = names[i]; names[i] = names[j]; names[j] = t }
        for (i = 1; i <= m; i++) printf "  %s: %s\n", names[i], nat[names[i]]
      }
      if (nr > 0) {
        m = 0; for (k in refused) keys[++m] = k
        for (i = 1; i <= m; i++) for (j = i + 1; j <= m; j++) if (keys[j] < keys[i]) { t = keys[i]; keys[i] = keys[j]; keys[j] = t }
        for (i = 1; i <= m; i++) { split(keys[i], p, "\t")
          if (p[2] == "sorryAx") printf "audit-axioms: REFUSED, %s uses sorryAx\n", p[1] > "/dev/stderr"
          else printf "audit-axioms: REFUSED, %s uses the axiom %s%s\n", p[1], p[2], why[keys[i]] > "/dev/stderr" }
        exit 1
      }
      print "audit-axioms: ok"
    }'
}

self_test() {
  local fails=0 dir out rc
  dir="$(mktemp -d)" || exit 2
  trap 'rm -rf "$dir"' EXIT
  local H=$'# check_statements: 4 modules, 5 declarations, 0 without a source range left out, 0 axioms left to the audit, 2 verified, 0 refused, 0 bindings refused; 4 declarations of the library audited'
  local T=$'\t'
  expect() { # expect <name> <exit> <stdout-grep or -> <stderr-grep or -> <listing...>
    local name="$1" want="$2" ogrep="$3" egrep="$4"; shift 4
    printf '%s\n' "$@" > "$dir/l"
    out="$(audit < "$dir/l" 2> "$dir/err")"; rc=$?
    [ "$rc" = "$want" ] || { echo "audit-axioms self-test FAIL: $name: exit $rc, wanted $want" >&2; fails=$((fails+1)); return; }
    [ "$ogrep" = - ] || printf '%s\n' "$out" | grep -qF -- "$ogrep" || { echo "audit-axioms self-test FAIL: $name: stdout lacks '$ogrep'" >&2; fails=$((fails+1)); return; }
    [ "$egrep" = - ] || grep -qF -- "$egrep" "$dir/err" || { echo "audit-axioms self-test FAIL: $name: stderr lacks '$egrep'" >&2; fails=$((fails+1)); return; }
  }
  expect "standard axioms only" 0 "audit-axioms: ok" - "$H" "axiom${T}AchatesProof.a${T}propext" "axiom${T}AchatesProof.a${T}Quot.sound" "axiom${T}ProofRegression.b${T}Classical.choice"
  expect "no declaration uses an axiom" 0 "audit-axioms: ok" - "$H"
  # M8-T5m: one listing for the statement check and the audit. The header counts the suite's and the library's declarations (5 and 4 in $H); the lines of the
  # statement check are not the audit's; a declaration with an internal name is audited like any other (the reviewer's O1 of M8-T5j: the `_nd` statement).
  expect "the counts of both lists" 0 "audit-axioms: 9 declarations audited, 1 use standard axioms" - "$H" "axiom${T}AchatesProof.a${T}propext"
  expect "the statement check's lines are not read" 0 "audit-axioms: ok" - "$H" "# left out: A.f.match_1" "# left out (axiom, the audit's): ProofRegression.t._native.bv_decide.ax_1" \
    "statement${T}ProofRegression.t${T}exnFree${T}ab" "witness${T}ProofRegression.t.w${T}ProofRegression.t" "module${T}ProofRegression.t${T}ProofRegression.Gcd" \
    "refused${T}ProofRegression.t${T}why" "verdict${T}bindings${T}refused" \
    "entry${T}Ir.doc${T}java/X.f()I${T}unshared(p0)${T}unshared(p0)" "tv${T}ProofRegression.t.tv" \
    "axiom${T}ProofRegression.t${T}propext"
  expect "a statement line of the wrong arity is unreadable" 2 - "unreadable line" "$H" "statement${T}ProofRegression.t${T}exnFree"
  expect "a header without the library's count is unreadable" 2 - "unreadable header" '# check_statements: 4 modules, 5 declarations, 0 without a source range left out, 0 axioms left to the audit, 2 verified, 0 refused'
  expect "a header with a count that is no number is unreadable" 2 - "unreadable header" '# check_statements: 4 modules, x declarations, 0 without a source range left out, 0 axioms left to the audit, 2 verified, 0 refused; 4 declarations of the library audited'
  expect "an internal name is audited: the native_decide axiom of a statement named _nd is refused" 1 - \
    "REFUSED, ProofRegression.Crc32Step._nd uses the axiom ProofRegression.Crc32Step._nd._native.native_decide.ax_1" "$H" \
    "axiom${T}ProofRegression.Crc32Step._nd${T}Lean.ofReduceBool" "axiom${T}ProofRegression.Crc32Step._nd${T}ProofRegression.Crc32Step._nd._native.native_decide.ax_1"
  expect "an axiom under an internal name of the library is refused" 1 - "REFUSED, AchatesProof.f._proof_1 uses the axiom AchatesProof.myAxiom" "$H" \
    "axiom${T}AchatesProof.f._proof_1${T}AchatesProof.myAxiom"
  expect "sorryAx refused, by name" 1 - "REFUSED, ProofRegression.t uses sorryAx" "$H" "axiom${T}ProofRegression.t${T}propext" "axiom${T}ProofRegression.t${T}sorryAx"
  expect "another axiom refused, by name" 1 - "REFUSED, ProofRegression.t uses the axiom ProofRegression.myAxiom" "$H" "axiom${T}ProofRegression.t${T}ProofRegression.myAxiom"
  expect "Classical.em is not an axiom of the list" 1 - "uses the axiom Classical.em" "$H" "axiom${T}AchatesProof.t${T}Classical.em"
  expect "ofReduceBool listed apart with its theorem" 0 "AchatesProof.u: Lean.ofReduceBool" - "$H" "axiom${T}AchatesProof.u${T}Lean.ofReduceBool" "axiom${T}AchatesProof.u${T}propext"
  # M8-T4c: a bv_decide auxiliary is judged by its name AND its type. CERT is the type check_statements.lean writes for one (found by #print on the
  # auxiliary of a theorem `achates_theorem` elaborates and bv_decide proves: docs/notes/m8-t4c.md); the two names are the two forms Lean writes.
  local CERT='Eq Bool (Std.Tactic.BVDecide.Reflect.verifyBVExpr AchatesProof.R.t._expr_def_1_1 AchatesProof.R.t._cert_def_1_1) Bool.true'
  local A2='AchatesProof.R.t._native.bv_decide.ax_1_5' A1='ProofRegression.P.u._native.bv_decide.ax_9'
  expect "a bv_decide auxiliary listed apart under the same heading" 0 "native (bv_decide's certificate axioms, by name and type), 2 declarations" - "$H" \
    "axiom${T}AchatesProof.R.t${T}$A2" "axiom${T}AchatesProof.R.s${T}$A2" "axiom${T}AchatesProof.R.s${T}propext" "type${T}$A2${T}$CERT"
  expect "the ax_<n>_<n> form with the certificate type passes" 0 "AchatesProof.R.t: $A2" - "$H" "axiom${T}AchatesProof.R.t${T}$A2" "type${T}$A2${T}$CERT"
  expect "the ax_<n> form with the certificate type passes" 0 "ProofRegression.P.u: $A1" - "$H" "axiom${T}ProofRegression.P.u${T}$A1" \
    "type${T}$A1${T}Eq Bool (Std.Tactic.BVDecide.Reflect.verifyBVExpr ProofRegression.P.u._expr_def_5 ProofRegression.P.u._cert_def_5) Bool.true"
  expect "a type line may come before the axiom lines" 0 "AchatesProof.R.t: $A2" - "$H" "type${T}$A2${T}$CERT" "axiom${T}AchatesProof.R.t${T}$A2"
  expect "both forms of one declaration, with the standard axioms and ofReduceBool" 0 "ProofRegression.P.u: Lean.ofReduceBool, $A1" - "$H" \
    "axiom${T}ProofRegression.P.u${T}Lean.ofReduceBool" "axiom${T}ProofRegression.P.u${T}$A1" "axiom${T}ProofRegression.P.u${T}propext" \
    "type${T}$A1${T}Eq Bool (Std.Tactic.BVDecide.Reflect.verifyBVExpr ProofRegression.P.u._expr_def_5 ProofRegression.P.u._cert_def_5) Bool.true"
  local n t
  for n in "$A2" "$A1"; do
    for t in "False" "Eq Nat 1 2" "Eq Bool (Std.Tactic.BVDecide.Reflect.verifyBVExpr P.t._expr_def_1 P.t._cert_def_1) Bool.false" \
             "Eq Bool (Std.Tactic.BVDecide.Reflect.verifyBVExpr P.t._expr_def_1 P.t._cert_def_1) Bool.true P.extra" \
             "Eq Bool (Other.verifyBVExpr P.t._expr_def_1 P.t._cert_def_1) Bool.true" \
             "Eq Bool (Std.Tactic.BVDecide.Reflect.verifyBVExpr P.t.e P.t._cert_def_1) Bool.true" \
             "Eq Bool (Std.Tactic.BVDecide.Reflect.verifyBVExpr P.t._expr_def_1_2_3 P.t._cert_def_1) Bool.true" \
             "Eq Bool (Std.Tactic.BVDecide.Reflect.verifyBVExpr P.t._expr_def_1 P.t._cert_def_1 P.t._cert_def_2) Bool.true" \
             "Eq Bool (Std.Tactic.BVDecide.Reflect.verifyBVExpr (P.f P.t._expr_def_1) P.t._cert_def_1) Bool.true" \
             "<forallE>" "Eq Bool Bool.true Bool.true" "<missing>"; do
      expect "the name $n with another type is refused, by name ($t)" 1 - "REFUSED, ProofRegression.t uses the axiom $n (named as a bv_decide auxiliary, but its type is not bv_decide's certificate check: $t)" \
        "$H" "axiom${T}ProofRegression.t${T}$n" "type${T}$n${T}$t"
    done
    expect "the name $n with no type line is refused, by name" 1 - "REFUSED, ProofRegression.t uses the axiom $n (named as a bv_decide auxiliary, but the listing has no type for it)" \
      "$H" "axiom${T}ProofRegression.t${T}$n"
    expect "the name $n with the type of another axiom is refused" 1 - "REFUSED, ProofRegression.t uses the axiom $n" "$H" \
      "axiom${T}ProofRegression.t${T}$n" "type${T}ProofRegression.other._native.bv_decide.ax_2${T}$CERT"
  done
  expect "the certificate type under a name that is not an auxiliary's is refused" 1 - "REFUSED, ProofRegression.t uses the axiom ProofRegression.t.myAxiom" "$H" \
    "axiom${T}ProofRegression.t${T}ProofRegression.t.myAxiom" "type${T}ProofRegression.t.myAxiom${T}$CERT"
  expect "the certificate type under the name ax_<n>.extra is refused" 1 - "REFUSED, ProofRegression.t uses the axiom ProofRegression.t._native.bv_decide.ax_1.extra" "$H" \
    "axiom${T}ProofRegression.t${T}ProofRegression.t._native.bv_decide.ax_1.extra" "type${T}ProofRegression.t._native.bv_decide.ax_1.extra${T}$CERT"
  expect "ax_<n>_<n>_<n> is not a form Lean writes" 1 - "uses the axiom ProofRegression.t._native.bv_decide.ax_1_2_3" "$H" \
    "axiom${T}ProofRegression.t${T}ProofRegression.t._native.bv_decide.ax_1_2_3" "type${T}ProofRegression.t._native.bv_decide.ax_1_2_3${T}$CERT"
  expect "ax_ without a number is not a form Lean writes" 1 - "uses the axiom ProofRegression.t._native.bv_decide.ax_" "$H" \
    "axiom${T}ProofRegression.t${T}ProofRegression.t._native.bv_decide.ax_" "type${T}ProofRegression.t._native.bv_decide.ax_${T}$CERT"
  expect "a refused auxiliary does not hide a passing one" 1 - "uses the axiom $A1 (named as a bv_decide auxiliary, but its type" "$H" \
    "axiom${T}AchatesProof.R.t${T}$A2" "axiom${T}ProofRegression.P.u${T}$A1" "type${T}$A2${T}$CERT" "type${T}$A1${T}False"
  expect "two different types for one axiom are an unreadable listing" 2 - "two type records for $A2" "$H" "axiom${T}AchatesProof.R.t${T}$A2" "type${T}$A2${T}$CERT" "type${T}$A2${T}False"
  expect "two equal types for one axiom are an unreadable listing" 2 - "two type records for $A2" "$H" "axiom${T}AchatesProof.R.t${T}$A2" "type${T}$A2${T}$CERT" "type${T}$A2${T}$CERT"
  expect "a type line without a type is an unreadable line" 2 - "unreadable line" "$H" "axiom${T}AchatesProof.R.t${T}$A2" "type${T}$A2"
  expect "an auxiliary's name must end by the rule" 1 - "uses the axiom ProofRegression.t._native.bv_decide.ax_1_5.extra" "$H" "axiom${T}ProofRegression.t${T}ProofRegression.t._native.bv_decide.ax_1_5.extra"
  expect "a name that only resembles the rule" 1 - "uses the axiom ProofRegression.bv_decide.ax_1_5" "$H" "axiom${T}ProofRegression.t${T}ProofRegression.bv_decide.ax_1_5"
  expect "a native use does not hide a refusal" 1 - "uses sorryAx" "$H" "axiom${T}ProofRegression.t${T}Lean.ofReduceBool" "axiom${T}ProofRegression.t${T}sorryAx"
  expect "a listing without its header" 2 - "no header line" "axiom${T}AchatesProof.a${T}propext"
  expect "an unreadable line" 2 - "unreadable line" "$H" "axiom AchatesProof.a propext"
  # THE ENCODING AND THE RECORDS (M8-T5v; decision "M8-T5b", round 10, items 97 and 98; the header). A name that holds a tab, a newline, `%`, `«»` or a non-ASCII letter
  # reaches the audit encoded, in every record kind, and is judged as its plain twin: the same status and the same words but for the name.
  run() { # run <listing lines...>: the status in $rc, the standard output in $out, the standard error in $err
    printf '%s\n' "$@" > "$dir/l"
    out="$(audit < "$dir/l" 2> "$dir/err")"; rc=$?; err="$(cat "$dir/err")"
  }
  mk() { # mk <name> <axiom listing>: the name in each record kind, then the lines of <axiom listing> (which use $1 for the name)
    printf '%s\n' "$H" "# left out: $1.m" "# left out (axiom, the audit's): $1.a" "statement${T}$1${T}exnFree${T}ab" "witness${T}$1.w${T}$1" "module${T}$1${T}Mod.$1" \
      "refused${T}$1${T}theorem $1 has no witness" "verdict${T}bindings${T}refused"
    eval "$2"
  }
  twin() { # twin <label> <want exit> <plain name> <encoded name> <axiom listing as a command>
    local label="$1" want="$2" p="$3" e="$4" rcp outp errp; local -a L
    mapfile -t L < <(mk "$p" "$5"); run "${L[@]}"; rcp="$rc"; outp="$out"; errp="$err"
    mapfile -t L < <(mk "$e" "$5"); run "${L[@]}"
    if [ "$rcp" != "$want" ]; then echo "audit-axioms self-test FAIL: $label: the plain twin $p: exit $rcp, wanted $want: $errp" >&2; fails=$((fails+1)); return; fi
    if [ "$rc" != "$rcp" ] || [ "$out" != "${outp//"$p"/"$e"}" ] || [ "$err" != "${errp//"$p"/"$e"}" ]; then
      echo "audit-axioms self-test FAIL: $label: $e is not judged as $p: exit $rc (plain $rcp): $err" >&2; fails=$((fails+1))
    fi
  }
  local E
  for E in 'A%09B' 'A%0AB' 'A%25B' 'A%25' 'A%C2%ABB%C2%BB' 'A%C2%ABB%09C%0AD%25E%C2%BB' 'A%C3%A9B' 'A%7FB' 'A%2509B'; do
    twin "standard axioms" 0 "AxB" "$E" 'printf "%s\n" "axiom${T}ProofRegression.$1${T}propext" "axiom${T}ProofRegression.$1${T}Quot.sound"'
    twin "sorryAx refused" 1 "AxB" "$E" 'printf "%s\n" "axiom${T}ProofRegression.$1${T}propext" "axiom${T}ProofRegression.$1${T}sorryAx"'
    twin "another axiom refused" 1 "AxB" "$E" 'printf "%s\n" "axiom${T}ProofRegression.$1${T}ProofRegression.$1.myAxiom"'
    # The certificate's name and type, with the name holding the characters in a component: its type is judged as the plain twin's is.
    twin "a bv_decide auxiliary" 0 "AxB" "$E" 'printf "%s\n" "axiom${T}ProofRegression.$1${T}ProofRegression.$1._native.bv_decide.ax_1_5" "type${T}ProofRegression.$1._native.bv_decide.ax_1_5${T}Eq Bool (Std.Tactic.BVDecide.Reflect.verifyBVExpr ProofRegression.$1._expr_def_1_1 ProofRegression.$1._cert_def_1_1) Bool.true"'
    twin "a bv_decide auxiliary of another type" 1 "AxB" "$E" 'printf "%s\n" "axiom${T}ProofRegression.$1${T}ProofRegression.$1._native.bv_decide.ax_9" "type${T}ProofRegression.$1._native.bv_decide.ax_9${T}Eq Bool (Std.Tactic.BVDecide.Reflect.verifyBVExpr ProofRegression.$1._expr_def_1 ProofRegression.$1._cert_def_1) Bool.false"'
    twin "ofReduceBool listed apart" 0 "AxB" "$E" 'printf "%s\n" "axiom${T}ProofRegression.$1${T}Lean.ofReduceBool"'
  done
  # The plant of item 97 (2): a name that holds a line break let `#<TAB>sorryAx` follow an `axiom … propext` pair, a line a reader that skips what starts with `#` never read.
  # The new program cannot print it (the name is one encoded record), and the reader refuses it in the two-line form, whatever the name.
  expect "the plant of item 97 (2), the two-line form: a sorryAx pair behind a comment sign" 2 - "a comment that is no header or left-out line" "$H" "axiom${T}ProofRegression.A${T}propext" "#${T}sorryAx"
  expect "the plant as the old program printed it, a raw line break and quoted name" 2 - "unreadable line" "$H" $'axiom\tProofRegression.«A\tpropext\n#»\tsorryAx'
  expect "the control of the plant: the same pair, plainly" 1 - "REFUSED, ProofRegression.A uses sorryAx" "$H" "axiom${T}ProofRegression.A${T}sorryAx"
  expect "the encoded name of the plant is one record, and the pair is refused" 1 - "REFUSED, ProofRegression.%C2%ABA%09propext%0A#%C2%BB uses sorryAx" "$H" "axiom${T}ProofRegression.%C2%ABA%09propext%0A#%C2%BB${T}sorryAx"
  # A field that is not an encoded field, in each record kind, and a raw tab (one more field): unreadable.
  local BAD K
  for BAD in 'A%41' 'A%20' 'A%0a' 'A%4' 'A%' 'A%%25' $'A\rB' $'A«B' $'A\xff'; do
    expect "the name $(printf %q "$BAD") in an axiom record is unreadable" 2 - "unreadable line" "$H" "axiom${T}$BAD${T}propext"
    expect "the axiom $(printf %q "$BAD") of an axiom record is unreadable" 2 - "unreadable line" "$H" "axiom${T}A${T}$BAD"
    expect "the axiom $(printf %q "$BAD") of a type record is unreadable" 2 - "unreadable line" "$H" "type${T}$BAD${T}Foo"
    expect "the type $(printf %q "$BAD") of a type record is unreadable" 2 - "unreadable line" "$H" "type${T}A${T}$BAD"
    expect "the name $(printf %q "$BAD") in a statement record is unreadable" 2 - "unreadable line" "$H" "statement${T}$BAD${T}exnFree${T}ab"
    expect "the template $(printf %q "$BAD") of a statement record is unreadable" 2 - "unreadable line" "$H" "statement${T}A${T}$BAD${T}ab"
    expect "the theorem $(printf %q "$BAD") of a witness record is unreadable" 2 - "unreadable line" "$H" "witness${T}A${T}$BAD"
    expect "the module $(printf %q "$BAD") of a module record is unreadable" 2 - "unreadable line" "$H" "module${T}A${T}$BAD"
    expect "the reason $(printf %q "$BAD") of a refused record is unreadable" 2 - "unreadable line" "$H" "refused${T}A${T}$BAD"
    expect "the verdict $(printf %q "$BAD") of a verdict record is unreadable" 2 - "unreadable line" "$H" "verdict${T}bindings${T}$BAD"
    expect "the name $(printf %q "$BAD") in a left-out line is unreadable" 2 - "unreadable line" "$H" "# left out: $BAD"
    expect "the name $(printf %q "$BAD") in a left-out axiom line is unreadable" 2 - "unreadable line" "$H" "# left out (axiom, the audit's): $BAD"
  done
  for K in 'A%00B' 'A%1FB' 'A%7FB' 'A%80B' 'A%FF' 'A%25B' '%25%25' 'a b' 'A#B' "A'B"; do
    expect "the name $(printf %q "$K") is an encoded field" 0 "audit-axioms: ok" - "$H" "axiom${T}$K${T}propext" "type${T}$K${T}Foo $K" "statement${T}$K${T}exnFree${T}ab" "# left out: $K"
  done
  expect "a raw tab in a name: an axiom record of four fields is unreadable" 2 - "unreadable line" "$H" "axiom${T}A${T}B${T}propext"
  expect "a raw tab in a name: a witness record of four fields is unreadable" 2 - "unreadable line" "$H" "witness${T}A${T}B${T}A.x"
  expect "a verdict record of two fields is unreadable" 2 - "unreadable line" "$H" "verdict${T}bindings"
  expect "an unknown record kind is unreadable" 2 - "unreadable line" "$H" "bindings${T}A${T}ok"
  expect "a repeated axiom pair is unreadable" 2 - "the pair AchatesProof.a, propext twice" "$H" "axiom${T}AchatesProof.a${T}propext" "axiom${T}AchatesProof.a${T}propext"
  expect "a repeated axiom pair is unreadable, with a pair between" 2 - "twice" "$H" "axiom${T}AchatesProof.a${T}propext" "axiom${T}AchatesProof.a${T}Quot.sound" "axiom${T}AchatesProof.a${T}propext"
  expect "one axiom of two declarations is two pairs" 0 "audit-axioms: ok" - "$H" "axiom${T}AchatesProof.a${T}propext" "axiom${T}AchatesProof.b${T}propext"
  local HP='# check_statements: 0 modules, 0 declarations, 0 without a source range left out, 0 axioms left to the audit, 0 verified, 0 refused, 0 bindings refused; 2 declarations of the library audited'
  expect "one user spelling of private declarations in two modules is two pairs" 0 "2 declarations audited, 2 use standard axioms" - "$HP" \
    "axiom${T}_private.AchatesProof.Tv.Preserve.0.Sem.runStmt.match_29.eq_1${T}propext" \
    "axiom${T}_private.AchatesProof.Tv.Step.0.Sem.runStmt.match_29.eq_1${T}propext"
  expect "a second header is unreadable" 2 - "a second header" "$H" "$H"
  expect "a comment that is neither the header nor a left-out line is unreadable" 2 - "a comment that is no header or left-out line" "$H" "# any other comment"
  expect "a comment sign and a tab is no comment" 2 - "a comment that is no header or left-out line" "$H" "#${T}propext"
  expect "a line of blanks is unreadable" 2 - "unreadable line" "$H" " "
  out="$(audit < /dev/null 2> "$dir/err")"; rc=$?
  [ "$rc" = 2 ] || { echo "audit-axioms self-test FAIL: an empty listing: exit $rc, wanted 2" >&2; fails=$((fails+1)); }
  if [ "$fails" = 0 ]; then echo "audit-axioms self-test: ok"; exit 0; fi
  echo "audit-axioms self-test: $fails failed" >&2; exit 1
}

case "${1:-}" in
  --self-test) self_test ;;
  -h|--help) sed -n '2,/^set -u/{/^set -u/!p}' "$0"; exit 0 ;;
  "") audit ;;
  -) audit ;;
  *) [ -r "$1" ] || { echo "audit-axioms: cannot read $1" >&2; exit 2; }; audit < "$1" ;;
esac
