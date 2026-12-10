#!/usr/bin/env bash
# Compile one Java source with ecj or javac (the fixture builder's flags, frontend/fixture/.../Compilers.java),
# extract one method with its closure, check it, emit its Lean package and build Types Consts Funs Ir Tv one
# module at a time on cores 18 and 19 (docs/runs/c2-t1zq/tvbuild.py).
# Usage: bash docs/runs/c2-t1zq/repro.sh SRC.java 'pkg.Class#m(I)I' OUT_DIR [ecj|javac]
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
src="$1"; entry="$2"; out="$3"; compiler="${4:-ecj}"
rm -rf "$out"; mkdir -p "$out/classes"
ecj="$root/frontend/cli/build/install/achates/lib/ecj-3.46.100.jar"
case "$compiler" in
  ecj) java -jar "$ecj" --release 21 -g -proc:none -encoding UTF-8 -nowarn -Xemacs -d "$out/classes" "$src" ;;
  javac) javac --release 21 -g -proc:none -encoding UTF-8 -d "$out/classes" "$src" ;;
esac
a="$root/bin/achates"
"$a" extract --compiler="$compiler" --classpath="$out/classes" --closure --entry="$entry" --out="$out/ir.json"
"$a" check --out="$out/m.json" "$out/ir.json"
"$a" lean --manifest="$out/m.json" --out="$out/pkg" "$out/ir.json"
python3 -I "$root/docs/runs/c2-t1zq/tvbuild.py" "$out/pkg"
