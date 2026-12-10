#!/usr/bin/env bash
# The runtime part of a package's key on a real package against a real runtime (M3-T13a review, --deep; adapted to M3-T13d).
#   tools/deep-package.sh <repo root> <scratch dir> <probes dir>
# A copy of lean/ (with its build) gets a module AchatesExec/Review/<Name>.lean, imported by the root, in version A and then B of a
# probe; a package shaped like a generated one (the five modules, the lakefile of docs/naming.md) mentions the probe's outer
# definition, as a generated method would. The key is the product's own: `achates affected --runtime-key --lean-dir <copy>`, the
# runtime part of the key of build-generated.sh, of a differential result and of a conformance result (frontend/verify RuntimeKey,
# the one function). The check fails when the key is the same under A and B while the result differs: the executable's answer
# (notation), or whether the package builds at all (indentedDef, where B gives the indented definition another type).
# Round 4 (M3-T13d) adds a module reached through a symbolic link to a directory (symlinkedDir): Lean reads it, the executable's
# answer differs, and the key must move.
set -u
root="$1"; t="$2"; probes="$3"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
cli="$root/bin/achates"
export ACHATES_NO_REBUILD=1
bad=0
say() { if [ "$2" = 0 ]; then echo "ok   $1"; else echo "FAIL $1"; bad=1; fi; }
cp -a "$root/lean" "$t/lean" || { echo "FAIL cannot copy lean/"; exit 1; }
mkdir -p "$t/lean/AchatesExec/Review"
plant() {   # plant <dir> <Funs body> <Bridge entry>: a package of one method, like build-generated.sh's
  local d="$1"
  mkdir -p "$d"
  cp "$t/lean/lean-toolchain" "$d/lean-toolchain"
  printf 'name = "gen"\ndefaultTargets = ["main"]\nleanOptions = { autoImplicit = false }\n\n[[require]]\nname = "Achates"\npath = "%s"\n\n[[lean_lib]]\nname = "Gen"\nroots = ["Types", "Consts", "Funs", "Bridge"]\n\n[[lean_exe]]\nname = "main"\nroot = "Main"\n' "$t/lean" > "$d/lakefile.toml"
  printf 'import AchatesExec\n' > "$d/Types.lean"
  printf 'import AchatesExec\nimport Types\n' > "$d/Consts.lean"
  printf 'import AchatesExec\nimport Types\nimport Consts\n\n-- p.P#f(I)I (javac)\n%s\n' "$2" > "$d/Funs.lean"
  printf 'import AchatesExec\nimport Funs\n\n-- p.P#f(I)I: one input line to one output line.\n%s\n' "$3" > "$d/Bridge.lean"
  printf 'import AchatesExec\nimport Bridge\n\ndef registry : _root_.List (_root_.String × _root_.Bridge.Entry) :=\n  [ ("p.P#f(I)I", _root_.p.P.f.«#call»)\n  ]\n\ndef main (args : _root_.List _root_.String) : _root_.IO _root_.UInt32 :=\n  _root_.Bridge.serve _root_.registry args\n' > "$d/Main.lean"
}
import_root() {   # import_root <module>: the root imports the module, among its imports (an import must be at the beginning of the file)
  if ! grep -q "^import $1$" "$t/lean/AchatesExec.lean"; then
    { printf 'import %s\n' "$1"; cat "$t/lean/AchatesExec.lean"; } > "$t/root.lean" && mv "$t/root.lean" "$t/lean/AchatesExec.lean"
  fi
}
runtime() {   # runtime <probe> <A|B>: the module in that version, the root importing it, the runtime built
  local name; name="$(echo "${1:0:1}" | tr '[:lower:]' '[:upper:]')${1:1}"
  cp "$probes/$1.$2.lean" "$t/lean/AchatesExec/Review/$name.lean"
  import_root "AchatesExec.Review.$name"
  ( cd "$t/lean" && lake build AchatesExec > "$t/lake-$1-$2.log" 2>&1 ) || { echo "FAIL lake build AchatesExec with probe $1 $2:"; tail -n 20 "$t/lake-$1-$2.log"; return 1; }
}
rtkey() { "$cli" affected --runtime-key --lean-dir "$t/lean" --root "$root"; }
build() { ( cd "$1" && lake build > "$1/build.log" 2>&1 ) && ! grep -qE 'warning:|error:' "$1/build.log"; }
answer() { printf '{"v":"achates-value/0.1","args":[3]}\n' | "$1/.lake/build/bin/main" "p.P#f(I)I" 2>&1; }
funs_twiceN='def p.P.f (a : _root_.JInt) : _root_.JResult _root_.JInt := do
  .ok (_root_.Java.twiceN a)'
bridge_f='def p.P.f.«#call» : _root_.Bridge.Entry :=
  fun «#l» => _root_.Bridge.respond (fun («#a» : _root_.JInt × _root_.Unit) => _root_.p.P.f «#a».1) «#l»'

echo "== notation: the executable's answer differs, the runtime key must move"
mkdir -p "$t/pkgs"
plant "$t/pkgs/notation" "$funs_twiceN" "$bridge_f"
runtime notation A || exit 1
keyA="$(rtkey)"; build "$t/pkgs/notation"; say "the package builds against runtime A" "$?"
outA="$(answer "$t/pkgs/notation")"; echo "     A answers: $outA"
runtime notation B || exit 1
keyB="$(rtkey)"; build "$t/pkgs/notation"; say "the package builds against runtime B" "$?"
outB="$(answer "$t/pkgs/notation")"; echo "     B answers: $outB"
[ -n "$keyA" ] && [ -n "$keyB" ] || { echo "FAIL no key from achates affected --runtime-key"; bad=1; }
say "the answers differ (a fresh differential result differs)" "$([ "$outA" != "$outB" ] && echo 0 || echo 1)"
say "the runtime key moves with the change to Java.plusN, which the package reaches through the notation (${keyA:0:12} / ${keyB:0:12})" "$([ "$keyA" != "$keyB" ] && echo 0 || echo 1)"

echo "== indentedDef: the package stops building, the runtime key must move"
mkdir -p "$t/pkgs2"
plant "$t/pkgs2/indented" 'def p.P.f (a : _root_.JInt) : _root_.JResult _root_.JInt := do
  .ok (_root_.Java.hidden a)' "$bridge_f"
runtime indentedDef A || exit 1
keyA="$(rtkey)"; build "$t/pkgs2/indented"; rcA=$?; say "the package builds against runtime A (hidden : JInt → JInt)" "$rcA"
# B'': the indented definition gets another type, and useHidden is written so that the runtime still builds; the package, which names hidden, does not
sed -e 's/^  def hidden (a : JInt) : JInt := a \* 2#32$/  def hidden (a : JInt) : JLong := (a * 2#32).signExtend 64/' \
    -e 's/^def useHidden (a : JInt) : JInt := Java.hidden a$/def useHidden (a : JInt) : JInt := (Java.hidden a).truncate 32/' "$probes/indentedDef.A.lean" > "$t/indentedDef.B2.lean"
[ "$(diff "$probes/indentedDef.A.lean" "$t/indentedDef.B2.lean" | grep -c '^>')" = 2 ] || { echo "FAIL the plant did not apply to both lines"; bad=1; }
cp "$t/indentedDef.B2.lean" "$t/lean/AchatesExec/Review/IndentedDef.lean"
( cd "$t/lean" && lake build AchatesExec > "$t/lake-indentedDef-B2.log" 2>&1 ); say "the runtime builds with the indented definition at type JInt → JLong (the runtime's own check is not what catches this)" "$?"
keyB="$(rtkey)"; build "$t/pkgs2/indented"; rcB=$?
say "the result differs: the package built under A and does not under B'' (exit $rcB; the build of generated code would fail)" "$([ "$rcA" = 0 ] && [ "$rcB" != 0 ] && echo 0 || echo 1)"
say "the runtime key moves with the change to the indented definition it names (${keyA:0:12} / ${keyB:0:12})" "$([ "$keyA" != "$keyB" ] && echo 0 || echo 1)"

echo "== symlinkedDir: a module under a directory that is a symbolic link (round 4, M3-T13d)"
# The notation probe again, as AchatesExec/Review/Sym/Linked.lean where Review/Sym is a symbolic link to a directory outside AchatesExec/.
# Lean resolves the import by path and reads the file; the key walks AchatesExec/ without following links.
rm -f "$t/lean/AchatesExec/Review/Notation.lean" "$t/lean/AchatesExec/Review/IndentedDef.lean"
grep -v '^import AchatesExec.Review\.' "$t/lean/AchatesExec.lean" > "$t/root.lean" && mv "$t/root.lean" "$t/lean/AchatesExec.lean"
mkdir -p "$t/linked"
ln -s "$t/linked" "$t/lean/AchatesExec/Review/Sym"
import_root "AchatesExec.Review.Sym.Linked"
mkdir -p "$t/pkgs3"
plant "$t/pkgs3/sym" "$funs_twiceN" "$bridge_f"
cp "$probes/notation.A.lean" "$t/linked/Linked.lean"
( cd "$t/lean" && lake build AchatesExec > "$t/lake-sym-A.log" 2>&1 ); say "the runtime builds with the module reached through the link (A)" "$?"
keyA="$(rtkey)"; build "$t/pkgs3/sym"; say "the package builds against runtime A" "$?"
outA="$(answer "$t/pkgs3/sym")"; echo "     A answers: $outA"
cp "$probes/notation.B.lean" "$t/linked/Linked.lean"
( cd "$t/lean" && lake build AchatesExec > "$t/lake-sym-B.log" 2>&1 ); say "the runtime builds with the module reached through the link (B)" "$?"
keyB="$(rtkey)"; build "$t/pkgs3/sym"; say "the package builds against runtime B" "$?"
outB="$(answer "$t/pkgs3/sym")"; echo "     B answers: $outB"
say "the answers differ (a fresh differential result differs)" "$([ "$outA" != "$outB" ] && echo 0 || echo 1)"
say "the runtime key moves with the change to the module under the linked directory (${keyA:0:12} / ${keyB:0:12})" "$([ "$keyA" != "$keyB" ] && echo 0 || echo 1)"
exit "$bad"
