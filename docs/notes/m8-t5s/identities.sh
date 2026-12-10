#!/usr/bin/env bash
# M8-T5s, item 8: the four identities of the Lean toolchain, as `main` computes them (a `lake --version` run by the process in lean/) against what the branch computes
# (the same, by the Lake route). Prints each pair and `equal` or `DIFFER`; exit 1 on any difference.
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$here"
# The check of this checkout before Lake or Lean starts here (scripts/lake.sh --check; decision "M8-T5b", round 11): the first command of the file.
bash "$here/scripts/lake.sh" --root "$here" --check || exit 1
strip() { sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//'; }   # String.strip() on a value with no inner blank lines
bad=0
pair() {   # pair <name> <main's value> <the branch's value>
  printf '%s\n  main:   %s\n  branch: %s\n' "$1" "$2" "$3"
  if [ "$2" = "$3" ]; then echo "  equal"; else echo "  DIFFER"; bad=1; fi
}
toolchain="$(cat lean/lean-toolchain | strip)"
main_lake="$(cd lean && lake --version | strip)"
route_lake="$(bash scripts/lake.sh --root "$here" --version | strip)"

# 1. Fingerprints.leanIdentity(root) and 2. Harness.leanIdentity(root): <lean-toolchain>; <lake --version>
classes="$(printf '%s:' frontend/cli/build/install/achates/lib/*.jar)"
cat > build/IdProbe.java <<'JAVA'
import java.nio.file.Path;
public class IdProbe {
  public static void main(String[] a) throws Exception {
    Path root = Path.of(a[0]);
    System.out.println(achates.diff.Fingerprints.leanIdentity(root));
    var m = Class.forName("achates.conformance.Harness").getDeclaredMethod("leanIdentity", Path.class);
    m.setAccessible(true);
    System.out.println(m.invoke(null, root));
  }
}
JAVA
mapfile -t ids < <(java -cp "$classes" build/IdProbe.java "$here" 2>&1)
pair "Fingerprints.leanIdentity" "$toolchain; $main_lake" "${ids[0]}"
pair "Harness.leanIdentity" "$toolchain; $main_lake" "${ids[1]}"

# 3. the plugin's achates.lean.version: `lake --version 2>&1` in lean/ against the route's standard output then standard error
pair "achates.lean.version (the Gradle plugin's input)" "$(cd lean && sh -c 'lake --version 2>&1' | cat)" "$(cd lean && bash "$here/scripts/lake.sh" --root "$here" --version 2> /dev/null; bash "$here/scripts/lake.sh" --root "$here" --version 2>&1 > /dev/null)"

# 4. RunCatalog's lakeVersion: the pinned toolchain's own lake in the hermetic environment against the route with the same PATH (the toolchain's bin first)
pin="$(cat lean/lean-toolchain)"; tc="${ELAN_HOME:-$HOME/.elan}/toolchains/${pin//\//--}"; tc="${tc//:/---}"
env_path="$tc/bin:/usr/local/bin:/usr/bin:/bin"
pair "RunCatalog.lakeVersion" "$(cd lean && env -i PATH="$env_path" HOME=/nonexistent "$tc/bin/lake" --version | strip)" "$(env -i PATH="$env_path" HOME=/nonexistent bash scripts/lake.sh --root "$here" --version | strip)"
exit "$bad"
