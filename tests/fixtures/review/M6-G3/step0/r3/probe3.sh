#!/usr/bin/env bash
# M6-G3, reviewer step 0, round 3 (docs/reviews/M6-G3.md): the note's probes Q17, Q18, Q19 and Q22 on the redesign
# (docs/notes/m6-g3.md, round 3: MD1, SF0's "What stands below", SF1's entry rule). Not a review set: no run.sh, the gate does not run
# this, and no file here carries the fixture marker.
#   tests/fixtures/review/M6-G3/step0/r3/probe3.sh <repo root> <scratch under the repo> <round 2's probe2.sh scratch>
# The third argument is a directory that round 2's probe2.sh filled (its cases, its sf0/ and ud1/ plants and its plant/<patch>-P/
# copies of the seven patches): run `step0/r2/probe2.sh . build/<fresh>` first (about a minute). Seconds; writes nothing outside the
# scratch directory. What it prints is records/probe3.log.
#  0. the tools: round 2's Raw2 and G3Judge, and this round's G3Gen3, Md1Names, Md1Oracle and G3Chains3, against the install;
#  1. Q17: Md1Oracle (the product's ClassPath.classes() as the oracle) against MD1's name test, over Md1Names' edge names and every
#     class path of rounds 1, 2 and 3; then the tree: no file or listing block named as a descriptor, no module declaration;
#  2. Q18: G3Gen3's m-* cases through G3Judge on the control, with SF0, and under lift-cf4-off and lift-cf3-checks-used-classes-only
#     (round 2's plants of the patches) with SF0; HotSpot's own word on the 53.0 attributes in an ordinary class (a plain define);
#  3. Q19: tools/entries3.py (SF1's round-3 entry rule) over every stop case of rounds 1 to 3; G3Judge on the e-* cases, on the
#     control and under lift-cf2-off with SF0;
#  4. Q22: tools/G3Chains3.java on the control and with SF0.
set -u
root="$(cd "${1:?usage: probe3.sh <repo root> <scratch> <probe2 scratch>}" && pwd)"
mkdir -p "${2:?usage}"
s="$(cd "$2" && pwd -P)"
p2="$(cd "${3:?usage}" && pwd -P)"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
r2="$here/../r2"
lib="$root/frontend/cli/build/install/achates/lib"
jvm=(-XX:ActiveProcessorCount=1 -XX:+UseSerialGC -Xss16m)
jc=(javac -J-XX:ActiveProcessorCount=1 -nowarn -proc:none -Xlint:-removal)
export ACHATES_NO_REBUILD=1
for d in cases sf0 ud1 plant/lift-cf4-off-P plant/lift-cf2-off-P plant/lift-cf3-checks-used-classes-only-P; do
  [ -d "$p2/$d" ] || { echo "probe3.sh: $p2/$d is missing (run round 2's probe2.sh into $p2 first)" >&2; exit 2; }
done

echo "== 0. tools"
mkdir -p "$s/cls"
"${jc[@]}" -cp "$lib/*" -d "$s/cls" "$r2/tools/Raw2.java" "$r2/tools/G3Judge.java" "$here/tools/G3Gen3.java" "$here/tools/Md1Names.java" \
  "$here/tools/Md1Oracle.java" "$here/tools/G3Chains3.java" 2>&1 | grep -v '^Note: ' || :
[ -f "$s/cls/achates/cli/G3Chains3.class" ] || { echo "probe3.sh: the tools do not compile" >&2; exit 1; }
java "${jvm[@]}" -cp "$s/cls:$lib/*" review.G3Gen3 "$s/cases" || exit 1

echo "== 1. Q17: MD1 against ClassPath.classes() (the oracle: a copy with the file's bytes broken; does classes() throw?)"
mapfile -t names < <(java "${jvm[@]}" -cp "$s/cls:$lib/*" review.Md1Names "$s/names")
echo "-- the edge names:"
java "${jvm[@]}" -cp "$s/cls:$lib/*" review.Md1Oracle "$s/oracle-names" "${names[@]}" | sed 's/^/   /'
echo "-- every class path of rounds 1 to 3 ($(ls "$p2/cases" | wc -l) + $(ls "$s/cases" | wc -l)): the lines that differ, and the total"
java "${jvm[@]}" -cp "$s/cls:$lib/*" review.Md1Oracle "$s/oracle-cases" "$p2"/cases/*/cp "$s"/cases/*/cp > "$s/oracle-cases.txt" 2>&1
grep '^DIFF' "$s/oracle-cases.txt" | sed 's/^/   /'; grep -E '^(same|DIFF).*(READ|MD1 refuses: yes)' "$s/oracle-cases.txt" | sed 's/^/   /'; tail -1 "$s/oracle-cases.txt" | sed 's/^/   /'
echo "-- the tree (git ls-files): files named as a descriptor, .asm blocks named so, Java module declarations, Kotlin classes named so"
( cd "$root" && git ls-files tests/fixtures | grep -E '(^|/)([^/]*\.)?module-info\.class$' ) | sed 's/^/   file: /'
( cd "$root" && git ls-files 'tests/fixtures/*.asm' | xargs grep -nE '^\s*\.(raw)?class\b.*(^|[ /])module-info\b' ) | sed 's/^/   listing: /'
( cd "$root" && git ls-files 'tests/fixtures/*.java' | xargs grep -lE '^\s*(open\s+)?module\s+[A-Za-z_][A-Za-z0-9_.]*\s*\{' ) | sed 's/^/   module declaration: /'
( cd "$root" && git ls-files 'tests/fixtures/*.kt' | xargs grep -nE '`([^`]*\.)?module-info`' ) | sed 's/^/   kotlin name: /'
echo "   (no line above: none)"

echo "== 2. Q18: ModulePackages (package_count 0) and ModuleMainClass in an ordinary class, at 52.0 and 53.0"
judge() { local name="$1" pc="$2" prefix="$3"; java "${jvm[@]}" -cp "$pc$s/cls:$lib/*" achates.cli.G3Judge "$s/cases" "$prefix" > "$s/$name.txt" 2>&1; }
q18() { judge "q18-$1" "$2" m-; grep -E '^m-' "$s/q18-$1.txt" | awk -F'|' '{printf "   %-44s | %-16s\n", $1, $2}' | sed 's/  *|/ |/'; }
for run in control:"" sf0:"$p2/sf0:" cf4off+sf0:"$p2/plant/lift-cf4-off-P/cls:$p2/sf0:" cf3used+sf0:"$p2/plant/lift-cf3-checks-used-classes-only-P/cls:$p2/sf0:"; do
  echo "-- $run (stop cases at 52.0 judged by their header; verdict-kind cases at 53.0: the ordinary reading below)"
  q18 "${run%%:*}" "${run#*:}"
  grep -A2 -E '^m-.*-53-' "$s/q18-${run%%:*}.txt" | grep 'ordinary:' | sort | uniq -c | sed 's/^/   53.0, ordinary reading: /'
done
echo "-- HotSpot: a plain loader defines and links each m-* class (the attribute in an ordinary class, at 52 and 53)"
cat > "$s/Define.java" <<'JAVA'
import java.nio.file.*;
public class Define extends ClassLoader {
    public static void main(String[] a) throws Exception {
        for (String dir : a) {
            Path cp = Path.of(dir, "cp");
            Define l = new Define();
            String out;
            try { byte[] b = Files.readAllBytes(cp.resolve("p/Bad.class")); Class<?> c = l.defineClass("p.Bad", b, 0, b.length); java.lang.invoke.MethodHandles.lookup().ensureInitialized(c); out = "defined, linked, initialized"; }
            catch (Throwable t) { out = t.getClass().getSimpleName() + ": " + t.getMessage(); }
            System.out.printf("   %-44s %s%n", Path.of(dir).getFileName(), out);
        }
    }
}
JAVA
"${jc[@]}" -d "$s/def" "$s/Define.java" && java "${jvm[@]}" -cp "$s/def" Define "$s"/cases/m-*

echo "== 3. Q19: SF1's entry rule (round 3) over every stop case of rounds 1 to 3"
python3 "$here/tools/entries3.py" "$p2/cases" "$s/cases" | sed 's/^/   /'
echo "-- the e-* cases through the judge: control, and lift-cf2-off with SF0"
for run in control:"" cf2off+sf0:"$p2/plant/lift-cf2-off-P/cls:$p2/sf0:"; do
  judge "q19-${run%%:*}" "${run#*:}" e-
  grep -E '^e-' -A1 "$s/q19-${run%%:*}.txt" | grep -v '^--' | paste - - | sed 's/ \+/ /g' | awk -F'|' '{print "   " "'"${run%%:*}"'" ": " $1 "|" $2 "|" $4}' | cut -c1-260
done

echo "== 4. Q22: SF0 below the LinkageError (control, then SF0)"
java "${jvm[@]}" -cp "$s/cls:$lib/*" achates.cli.G3Chains3 | sed 's/^/   control: /'
java "${jvm[@]}" -cp "$p2/sf0:$s/cls:$lib/*" achates.cli.G3Chains3 | sed 's/^/   SF0:     /'
