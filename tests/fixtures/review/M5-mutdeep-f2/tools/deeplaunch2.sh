#!/usr/bin/env bash
# Reviewer step 2 (M5-mutdeep-f2), F43, in Б4's form (the twenty-ninth note, Б4.1 to Б4.4; round 2, 2026-10-17).
# Round 1's form launched mutation/RunCatalog.java as the three sets' --deep parts did on main (java --class-path <empty dir>
# mutation/RunCatalog.java ...), which f2's runner refuses (exit 2, "mutation launch must use its private directory and the source
# launcher's arguments only", no scratch). Since Б4 (d8026c3b) review/M3-T18, M4-F4 and M5-F3a launch through the product:
#   (cd <root> && ACHATES_CACHE=<new, beneath $tmp> bin/achates mutate --check-patches --with-waiting --keep [--only ..] --scratch <real path> --root <root>)
# This tool makes that launch once per set with ONE java-patch entry each (M4-F4's and M5-F3a's first --only id; M3-T18's run.sh has no
# --only, so one of its ids stands for its launch's form, which --only does not change), with a new empty result store beneath its scratch,
# and reads what Б4 says the runner gives: exit 0; standard error exactly one `mutation-snapshot<TAB><64 hex>` line; the entry's line on
# standard output in main's form (`<id> applies, compiles, changed <n> (<t> s)`); f2's kept layout (scratch/shared/plants/<component>/{tree,
# install,dump}, scratch/m/<id>/{root,tree,install,dump,store,env}); the jp/ view (Б4.2) linking to them; the kept snapshot read-only, so
# `chmod -R u+w` before removal (Б4.4). Each launch runs the cold builds (3 to 5 min before the first entry on a quiet host, ~2 GB).
# Prints ok/BAD lines and the wall and disk peak per set; exit 1 on any BAD. Round 1's refused form is kept as the first check (it must
# still be refused: exit 2 and no scratch), so that a runner that accepts main's launch is seen too.
#   bash tests/fixtures/review/M5-mutdeep-f2/tools/deeplaunch2.sh <root: a checkout of the head with its install> <new scratch dir>
set -u
root=$(cd "$1" && pwd -P); tmp=$2; mkdir -p "$tmp"; tmp=$(cd "$tmp" && pwd -P)
[ -x "$root/bin/achates" ] && [ -f "$root/frontend/cli/build/install/achates/lib/cli-0.1.0.jar" ] || { echo "root lacks bin/achates or its install"; exit 2; }
bad=0
expect() { if [ "$2" = "$3" ]; then echo "   ok   $1: $3"; else echo "   BAD  $1: wanted [$2], got [$3]"; bad=$((bad + 1)); fi; }
cleanup() { chmod -R u+w "$tmp" 2>/dev/null; [ "${KEEP:-0}" = 1 ] || rm -rf "$tmp"; }
trap cleanup EXIT
echo "== round 1's form (main's launch of mutation/RunCatalog.java): still refused by f2's runner"
mkdir "$tmp/old" "$tmp/old/launcher"
( cd "$root" && nice -n 10 java --class-path "$tmp/old/launcher" mutation/RunCatalog.java --check-patches --with-waiting --keep --only lift-icmp-operands-swapped --scratch "$tmp/old/scratch" --root "$root" ) > "$tmp/old/out" 2>&1; x=$?
expect "main's launch form: exit 2, the refusal line, no scratch" "2 1 no" "$x $(grep -c 'mutation launch must use its private directory' "$tmp/old/out") $([ -e "$tmp/old/scratch" ] && echo yes || echo no)"
for set in M3-T18 M4-F4 M5-F3a; do
  case $set in
    M3-T18) only=lift-icmp-operands-swapped ;;   # its run.sh runs every entry; one of its java-patch ids stands for the launch's form
    M4-F4|M5-F3a) only=$(python3 -c 'import re,sys; m=re.search(r"ids=\(([^)]*)\)", open(sys.argv[1]).read(), re.S); print(m.group(1).split()[0] if m else "")' "$root/tests/fixtures/review/$set/run.sh") ;;   # the set's first --only id
  esac
  [ -n "$only" ] || only=lift-icmp-operands-swapped
  echo "== $set: the product's launch (Б4.1) with --only $only"
  d=$tmp/$set; mkdir -p "$d/store"; t0=$(date +%s)
  ( cd "$root" && ACHATES_CACHE="$d/store" nice -n 10 bin/achates mutate --check-patches --with-waiting --keep --only "$only" --scratch "$d/scratch" --root "$root" ) > "$d/out" 2> "$d/err"; x=$?
  wall=$(( $(date +%s) - t0 )); disk=$(du -sm "$d" 2>/dev/null | cut -f1)
  expect "$set: the launch's exit" 0 "$x"
  expect "$set: standard error is exactly one mutation-snapshot<TAB><64 hex> line (Б4.3)" "1 1" "$(wc -l < "$d/err") $(grep -cE '^mutation-snapshot	[0-9a-f]{64}$' "$d/err")"
  expect "$set: the entry's line on standard output, main's form" 1 "$(grep -cE "^$only +applies, compiles, changed [0-9]+ \([0-9]+ s\)$" "$d/out")"
  expect "$set: f2's kept layout (Б4.2): m/<id>/{root,tree,install,dump,store,env}, shared/plants/*/{tree,install,dump}" "yes yes" \
    "$([ -d "$d/scratch/m/$only/root" ] && [ -d "$d/scratch/m/$only/tree" ] && [ -d "$d/scratch/m/$only/install" ] && [ -d "$d/scratch/m/$only/dump" ] && [ -d "$d/scratch/m/$only/store" ] && [ -e "$d/scratch/m/$only/env" ] && echo yes || echo no) $(n=0; for c in "$d"/scratch/shared/plants/*; do [ -d "$c/tree" ] && [ -d "$c/install" ] && [ -d "$c/dump" ] || n=1; done; [ -d "$d/scratch/shared/plants" ] && [ "$n" = 0 ] && echo yes || echo no)"
  mkdir "$d/jp"; for c in "$d"/scratch/shared/plants/*; do ln -s "$c" "$d/jp/control-${c##*/}"; done; for m in "$d"/scratch/m/*; do ln -s "$m" "$d/jp/${m##*/}"; done
  expect "$set: the jp/ view names the entry and at least one control, each a link to a kept dump" "yes" "$([ -d "$d/jp/$only/dump" ] && [ "$(ls -d "$d"/jp/control-* 2>/dev/null | wc -l)" -ge 1 ] && echo yes || echo no)"
  expect "$set: the kept snapshot is read-only (Б4.4: chmod -R u+w before removal)" "yes" "$([ -d "$d/scratch/shared/tree" ] && [ ! -w "$d/scratch/shared/tree" ] && echo yes || echo no)"
  echo "   $set: wall $wall s, disk $disk MB (kept scratch)"
done
echo "deeplaunch2: $bad BAD"
exit $((bad > 0))
