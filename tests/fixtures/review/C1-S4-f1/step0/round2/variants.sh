#!/usr/bin/env bash
# Step 0, round 2 of C1-S4-f1: four builds of the package achates.evidence, so that one harness can run the same witness under
#   main    `main`'s weave (no token at a JDK call),
#   branch  this branch's weave at 83c9a3d7 (round 1's form, an owner that loads no class refuses the weave),
#   item1   the branch's weave with the resolution's item 1 (decision "C1-S4-f1, a call site whose owner names no class"):
#           a lookup that ends in ClassNotFoundException or a LinkageError opens no token and leaves the site as it is; any
#           other throwable still refuses. The only edit is the catch of Weave.platformOwner (asserted below).
#   layer   item1, and a boot or platform owner counts only when it (an array's element) is primitive or of a module of the
#           boot layer: one candidate repair of finding F1, the reviewer's sketch to measure its cost, not a design.
#   variants.sh <repo root> <scratch dir>      -> <scratch>/v/{main,branch,item1,layer}/achates/evidence/*.class
# Needs the installed CLI's lib/ (ASM, achates.jvmrun.HeapMonitor) and git. No run.sh: not a gate set.
set -euo pipefail
root="$(cd "$1" && pwd -P)"; s="$2"
lib="$root/frontend/cli/build/install/achates/lib"
src=frontend/evidence/src/main/java/achates/evidence
mkdir -p "$s/src/main" "$s/src/branch" "$s/src/item1" "$s/src/layer"
for f in $(git -C "$root" ls-tree --name-only main "$src/"); do git -C "$root" show "main:$f" > "$s/src/main/$(basename "$f")"; done
cp "$root/$src"/*.java "$s/src/branch/"
cp "$root/$src"/*.java "$s/src/item1/"
python3 - "$s/src/item1/Weave.java" <<'EOF'
import sys
p = sys.argv[1]; t = open(p).read()
old = 'throw new IllegalArgumentException("cannot resolve call owner: " + owner, e);'
new = 'return false; // item 1: the name loads no class, so the site has no boot or platform owner'
assert t.count(old) == 1, "Weave.platformOwner's refusal not found exactly once"
open(p, 'w').write(t.replace(old, new))
EOF
cp "$s/src/item1"/*.java "$s/src/layer/"
python3 - "$s/src/layer/Weave.java" <<'EOF2'
import sys
p = sys.argv[1]; t = open(p).read()
old = 'return loader == null || loader == ClassLoader.getPlatformClassLoader();'
new = ('Class<?> leaf = Class.forName(owner.replace(\'/\', \'.\'), false, hierarchy); while (leaf.isArray()) leaf = leaf.getComponentType();\n'
       '      return (loader == null || loader == ClassLoader.getPlatformClassLoader()) && (leaf.isPrimitive() || leaf.getModule().getLayer() == ModuleLayer.boot());')
assert t.count(old) == 1, "Weave.platformOwner's loader test not found exactly once"
open(p, 'w').write(t.replace(old, new))
EOF2
for v in main branch item1 layer; do
  mkdir -p "$s/v/$v"
  javac -J-XX:ActiveProcessorCount=1 -nowarn -cp "$lib/*" -d "$s/v/$v" "$s/src/$v"/*.java
  echo "$v: $(find "$s/v/$v" -name '*.class' | wc -l) classes"
done
diff "$s/src/branch/Weave.java" "$s/src/item1/Weave.java" || true
diff "$s/src/item1/Weave.java" "$s/src/layer/Weave.java" || true
