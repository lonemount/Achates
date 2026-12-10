#!/usr/bin/env bash
# Reviewer's probes of M5-mutdeep-f2, step 0, round 10 (decision "M5-mutdeep-f2, round 10's form"). Not a fixture and not a gate check.
#   p25       the architect's P25 again, as docs/notes/m5-mutdeep-f2-r10/p25.out gives it (Provenance10.java on the install's Diff)
#   p26       the architect's P26 again, as p26.out gives it (p26.sh: select10.py over the listing; D1, D2, D6 into a private store), TMPDIR in the scratch
#   defaults  F19 (a): K (d)'s D4 passes --generated 10 --gen-chunk 5; the tier (gate.sh), RunCatalog's controls and every mutant pass neither.
#             B6 = A with DiffCommand's --gen-chunk default 10 -> 5 (the option's annotation). KeyCode A B6; `diff --help`; then
#             `diff --method gen.none --no-fixtures --generated 10` (gen, compile and extraction of the generated chunks are kept, then exit 2 before
#             any Lean: no unit has the id) in a scratch root, in K (d)'s form (--gen-chunk 5: A, then B6 over a copy) and in the tier's (no
#             --gen-chunk: A, then B6 over a copy), counting the entries that B6 adds. B9 = A with EvidenceCommand's --profile default quick -> smoke
#             (gate.sh's `evidence --all` passes none; D5 passes --profile smoke): KeyCode A B9 and `evidence --help`
#   deepline  F19 (b): the control kinds that RunCatalog runs for the acceptance's deep line (--only rt-ishl-mask6) and for --targets all, and the
#             mutants' conformance commands against the control's (tools/Deep10.java against this branch's RunCatalog.java; runs nothing)
#   bounds    F19 (c): len() and elem() bounds in the listing and in F (select10.py's "a part with bounds" is met by scalar bounds); B7 = A with
#             DiffUnits' "len(" -> "lex(" (length bounds no longer read); KeyCode A B7; the differential's unit key fields of F and of one fixture
#             with len() bounds under A and B7 (tools/Units10.java: DiffUnits.fixtures, no Lean)
#   kept      F20: K (d) runs only results that pass. B8 = A with EvidenceJudge's "did not finish" -> "did not finish!" (storable: a witness that
#             did not finish is kept). KeyCode A B8; evidence of a fixture whose witnesses finish (A, then B8 over a copy: no new entry); then the
#             same fixture in a scratch root, its driver sleeping 25 s when R10_SLEEP is set: A, B8, then A with no sleep over that store, and A on
#             a fresh store
#   bash tests/fixtures/review/M5-mutdeep-f2/probes10r.sh <scratch: absent or empty> [p25 p26 defaults deepline bounds kept]
# Every JVM runs in the foreground, one at a time. No Lean build, no Gradle, nothing written to ACHATES_CACHE or the checkout.
set -u
here=$(cd "$(dirname "$0")" && pwd); CO=$(cd "$here/../../../.." && pwd)
S=${1:?scratch directory}; shift
if [ -e "$S" ] && [ -n "$(ls -A "$S")" ]; then echo "the scratch directory must be absent or empty"; exit 2; fi
mkdir -p "$S" && S=$(cd "$S" && pwd)
secs=("$@"); [ ${#secs[@]} -eq 0 ] && secs=(p25 p26 defaults deepline bounds kept)
INST=$CO/frontend/cli/build/install/achates; A=$INST/lib; ASM=$A/asm-9.10.1.jar
CLEAN=(env -u ACHATES_CACHE -u ACHATES_CACHE_BELOW -u JAVA_OPTS -u ACHATES_OPTS -u JAVA_TOOL_OPTIONS -u JDK_JAVA_OPTIONS -u _JAVA_OPTIONS ACHATES_NO_REBUILD=1)
N=$CO/docs/notes/m5-mutdeep-f2-r10
SEL=$N/selection.txt
mapfile -t F < <(grep -v '^#' "$SEL" | grep .)
bad=0
expect() { # expect <what> <wanted> <got>
  if [ "$2" = "$3" ]; then echo "   ok   $1: $3"; else echo "   BAD  $1: wanted $2, got $3"; bad=$((bad + 1)); fi
}
lib() { mkdir -p "$S/$1"; ln -s "$A"/*.jar "$S/$1/"; }
plant() { # plant <lib name> <jar> <mode> <entry> [args]
  local d=$S/$1 jar=$2 src=$S/$1/.$2.in; cp "$(readlink -f "$S/$1/$2")" "$src"; rm "$d/$jar"
  local o; o=$(java --class-path "$ASM" "$here/tools/Plant10.java" "$3" "$src" "$d/$jar" "$4" "${@:5}" 2>&1) || bad=$((bad + 1)); echo "   $o"
  rm "$src"
}
keycode() { # keycode <B lib>
  local out; out=$(cd "$CO" && java docs/notes/m5-mutdeep-f2-r9/KeyCode.java "$A" "$1" "$CO" 2>&1); local x=$?
  printf '%s\n' "$out" | grep -E '^(DIFF|K:)' | sed 's/^/   /'; echo "   KeyCode exit $x"; return $x
}
install() { mkdir -p "$S/$1/bin"; cp "$INST/bin/achates" "$S/$1/bin/"; ln -s "$S/$2" "$S/$1/lib"; }
count() { find "$1" -type f ! -name '.tmp-*' 2>/dev/null | wc -l; }
# root <dir> [skip...]: a scratch root, every top-level entry of the checkout linked but build, .git, the stores and the skipped ones; build/ its own
root() {
  local r=$1; shift; mkdir -p "$r/build"
  for p in "$CO"/* "$CO"/.[!.]*; do
    local n; n=$(basename "$p")
    case " build .git .achates-cache .gradle .gradle-user $* " in *" $n "*) continue ;; esac
    ln -s "$p" "$r/$n"
  done
}
# listing <file>: entries of a store, one "<path> <sha256>" a line (the regular files: compile/'s directories by their files)
listing() { (cd "$1" && find . -type f ! -name '.tmp-*' -print0 | sort -z | xargs -0 -r sha256sum | awk '{print $2, $1}'); }
added() { comm -13 <(listing "$1" | awk '{print $1}') <(listing "$2" | awk '{print $1}') | grep -c .; }

for sec in "${secs[@]}"; do case $sec in
p25)
  echo "== p25: java --class-path 'frontend/cli/build/install/achates/lib/*' docs/notes/m5-mutdeep-f2-r10/Provenance10.java"
  out=$(cd "$CO" && java --class-path 'frontend/cli/build/install/achates/lib/*' docs/notes/m5-mutdeep-f2-r10/Provenance10.java 2>&1); x=$?
  expect "P25 exit" 0 "$x"
  if [ "$out" = "$(cat "$N/p25.out")" ]; then echo "   ok   P25's output is p25.out, line for line ($(printf '%s\n' "$out" | grep -c '^ok ') ok)"
  else echo "   BAD  P25's output differs from p25.out:"; diff <(printf '%s\n' "$out") "$N/p25.out" | sed 's/^/   /'; bad=$((bad + 1)); fi ;;
p26)
  echo "== p26: bash docs/notes/m5-mutdeep-f2-r10/p26.sh (TMPDIR=<scratch>/tmp)"
  mkdir -p "$S/tmp"
  out=$(cd "$CO" && TMPDIR=$S/tmp bash docs/notes/m5-mutdeep-f2-r10/p26.sh 2>&1); x=$?
  expect "P26 exit" 0 "$x"
  w() { sed -E 's/[0-9]+ ms wall/<n> ms wall/'; }
  if [ "$(printf '%s\n' "$out" | w)" = "$(w < "$N/p26.out")" ]; then echo "   ok   P26's output is p26.out, line for line, but for wall times: $(printf '%s\n' "$out" | grep -o '[0-9]* ms wall' | tr '\n' ' ')"
  else echo "   BAD  P26's output differs from p26.out:"; diff <(printf '%s\n' "$out" | w) <(w < "$N/p26.out") | sed 's/^/   /'; bad=$((bad + 1)); fi
  st=$(ls -d "$S"/tmp/p26-*/store); echo "   the private store's entries holding an absolute path of the scratch or the checkout: $(grep -rlF -e "$S" -e "$CO" "$st" | wc -l)" ;;
defaults)
  echo "== defaults: the differential's --generated and --gen-chunk, which K (d)'s D4 sets and the tier, the controls and the mutants leave to the defaults (F19 (a))"
  echo "   gate.sh's lines: $(grep -c 'bin/achates diff --method all --profile \(quick\|deep\)$' "$CO/scripts/gate.sh") tier diff lines with no --generated or --gen-chunk; RunCatalog's diff commands passing either: $(grep -c '"--generated"\|"--gen-chunk"' "$CO/mutation/RunCatalog.java")"
  lib B0; lib B6; plant B6 cli-0.1.0.jar annot achates/cli/DiffCommand.class genChunk defaultValue 10 5
  echo "-- B6: DiffCommand's --gen-chunk default 10 -> 5"; keycode "$S/B6"; expect "KeyCode A B6" 0 "$?"
  install IA B0; install IB6 B6
  for w in IA IB6; do echo "   $w: diff --help: --gen-chunk $("${CLEAN[@]}" "$S/$w/bin/achates" diff --help 2>&1 | tr -s ' \n' ' ' | grep -o 'gen-chunk=<genChunk> Generated programs in one Lean package[^.]*\. Default: [0-9]*' | grep -o 'Default: [0-9]*')"; done
  echo "-- B9: EvidenceCommand's --profile default quick -> smoke (gate.sh's tier line: '$(grep -o 'bin/achates evidence --all$' "$CO/scripts/gate.sh")', no --profile; K (d)'s D5 passes --profile smoke)"
  lib B9; plant B9 cli-0.1.0.jar annot achates/cli/EvidenceCommand.class profile defaultValue quick smoke
  keycode "$S/B9"; expect "KeyCode A B9" 0 "$?"; install IB9 B9
  for w in IA IB9; do echo "   $w: evidence --help: --profile $("${CLEAN[@]}" "$S/$w/bin/achates" evidence --help 2>&1 | tr -s ' \n' ' ' | grep -o 'profile=<profile> The profile of the differential results[^.]*\. Default: [a-z]*' | grep -o 'Default: [a-z]*')"; done
  R=$S/root-gen; root "$R"
  G=(diff --root "$R" --method gen.none --no-fixtures --profile smoke --generated 10)
  run() { # run <install> <store> [options]: one run, its exit and the store's counts
    local who=$1 st=$2; shift 2; mkdir -p "$st"
    local out; out=$(cd "$S" && "${CLEAN[@]}" "$S/$who/bin/achates" "${G[@]}" --cache "$st" "$@" 2>&1); local x=$?
    echo "   $who ${*:-(defaults)}: exit $x ($(printf '%s\n' "$out" | tail -n 1 | cut -c1-90)); extract/ $(count "$st/extract"), compile/ $(count "$st/compile"), top $(find "$st" -mindepth 2 -maxdepth 2 -path "$st/[0-9a-f][0-9a-f]/*" -type f | wc -l)"
  }
  echo "-- K (d)'s form (--gen-chunk 5)"
  run IA "$S/st-kd" --gen-chunk 5; cp -a "$S/st-kd" "$S/st-kd-b"; run IB6 "$S/st-kd-b" --gen-chunk 5
  expect "B6 over A's store, K (d)'s form: entries added" 0 "$(added "$S/st-kd" "$S/st-kd-b")"
  echo "-- the tier's form (no --gen-chunk); the store starts with K (d)'s compile/ and top, no extract/"
  mkdir -p "$S/st-t"; cp -a "$S/st-kd/compile" "$S/st-t/"; for d in "$S"/st-kd/[0-9a-f][0-9a-f]; do cp -a "$d" "$S/st-t/"; done
  run IA "$S/st-t"; cp -a "$S/st-t" "$S/st-t-b"; run IB6 "$S/st-t-b"
  n=$(added "$S/st-t" "$S/st-t-b"); echo "   B6 over A's store, the tier's form: $n entries added: $(comm -13 <(listing "$S/st-t" | awk '{print $1}') <(listing "$S/st-t-b" | awk '{print $1}') | cut -d/ -f2 | sort | uniq -c | tr '\n' ' ')"
  [ "$n" -gt 0 ] && echo "   ok   the tier's generated keys moved, with K (d)'s form unchanged" || { echo "   BAD  no key moved"; bad=$((bad + 1)); } ;;
deepline)
  echo "== deepline: the control kinds of the acceptance's deep line, and the mutants' conformance commands (F19 (b), F21)"
  echo "   catalog: $(grep -A8 '^id = "rt-ishl-mask6"' "$CO/mutation/catalog.toml" | grep caught_by)"
  mkdir -p "$S/rc"; (cd "$CO" && javac -nowarn -d "$S/rc" mutation/RunCatalog.java 2>&1 | grep -v '^Note:' | sed 's/^/   /')
  javac -cp "$S/rc" -d "$S/rc" "$here/tools/Deep10.java" || bad=$((bad + 1))
  out=$(java -cp "$S/rc" Deep10 "$CO" 2>&1); x=$?; printf '%s\n' "$out" | sed 's/^/   /'; expect "Deep10 exit" 0 "$x"
  expect "the deep line's control kinds" "[conformance]" "$(printf '%s\n' "$out" | grep -- '--only rt-ishl-mask6:' | sed 's/.*control kinds run: //')" ;;
bounds)
  echo "== bounds: length and element bounds, which F lacks (F19 (c))"
  mkdir -p "$S/bd"
  (cd "$CO" && "${CLEAN[@]}" ACHATES_CACHE="$S/bd/store" bin/achates fixtures list --json > "$S/bd/list.json" 2> /dev/null)
  python3 - "$S/bd/list.json" "$SEL" <<'EOF' | sed 's/^/   /'
import json, sys, collections
L = json.load(open(sys.argv[1])); sel = {l.strip() for l in open(sys.argv[2]) if l.strip() and not l.startswith('#')}
c = collections.Counter(); fx = collections.defaultdict(set)
for f in L['fixtures']:
    for p in f['parts']:
        if not p['active']: continue
        for b in p['bounds']:
            t = b['target']; k = 'len()' if t.startswith('len(') else 'elem()' if t.startswith('elem(') else 'scalar'
            c[(k, f['path'] in sel)] += 1; fx[(k, f['path'] in sel)].add(f['path'])
for k in ('scalar', 'len()', 'elem()'):
    print('%-7s bounds: listing %4d in %3d fixture(s); F %2d in %d fixture(s)' % (k, c[(k, False)] + c[(k, True)], len(fx[(k, False)] | fx[(k, True)]), c[(k, True)], len(fx[(k, True)])))
print('len() fixtures: ' + ', '.join(sorted(fx[('len()', False)])))
EOF
  lib B0 2> /dev/null; lib B7; plant B7 cli-0.1.0.jar ldc achates/cli/DiffUnits.class 'len(' 'lex('
  echo "-- B7: DiffUnits' \"len(\" -> \"lex(\" (DiffUnits.addBoundRanges: length bounds no longer read)"; keycode "$S/B7"; expect "KeyCode A B7" 0 "$?"
  RA=tests/fixtures/java/tricky/RecursionArray.java
  out=$(cd "$CO" && "${CLEAN[@]}" bin/achates fixtures build --cache "$S/bd/store" --out "$S/bd/fx" "${F[@]}" "$RA" 2>&1); x=$?
  echo "   fixtures build of F and $RA: exit $x ($(printf '%s\n' "$out" | tail -n 1))"
  mkdir -p "$S/bd/u"; javac -cp "$A/*" -d "$S/bd/u" "$here/tools/Units10.java" || bad=$((bad + 1))
  for who in B0 B7; do
    (cd "$CO" && java -cp "$S/bd/u:$S/$who/*" achates.cli.Units10 "$CO" "$S/bd/fx" "$S/bd/store-$who" "${F[@]/#/$CO/}" "$CO/$RA" > "$S/bd/units-$who.txt" 2> "$S/bd/units-$who.err"); echo "   Units10 under $who: exit $? ($(tail -n 1 "$S/bd/units-$who.txt"))"
  done
  fa=$(grep -v "/tricky/RecursionArray\|^units " "$S/bd/units-B0.txt" | sha256sum | cut -c1-12); fb=$(grep -v "/tricky/RecursionArray\|^units " "$S/bd/units-B7.txt" | sha256sum | cut -c1-12)
  echo "   F's methods: $(grep -vc "/tricky/RecursionArray\|^units " "$S/bd/units-B0.txt"); with a non-empty lengths field under A: $(grep -v "/tricky/RecursionArray\|^units " "$S/bd/units-B0.txt" | grep -vc 'lengths=\[\]')"
  expect "F's key fields, A against B7" "$fa" "$fb"
  echo "   $RA under A:  $(grep '/tricky/RecursionArray' "$S/bd/units-B0.txt" | grep -c 'lengths=\[Range') method(s) with lengths; e.g. $(grep '/tricky/RecursionArray' "$S/bd/units-B0.txt" | grep -m1 'copyRec' | cut -f2,4)"
  echo "   $RA under B7: $(grep '/tricky/RecursionArray' "$S/bd/units-B7.txt" | grep -c 'lengths=\[Range') method(s) with lengths; e.g. $(grep '/tricky/RecursionArray' "$S/bd/units-B7.txt" | grep -m1 'copyRec' | cut -f2,4)"
  nl=$(grep '/tricky/RecursionArray' "$S/bd/units-B0.txt" | grep -c 'lengths=\[Range')
  expect "$RA's key fields that move under B7 (unit-methods with a len() bound under A)" "$nl" "$(diff <(grep '/tricky/RecursionArray' "$S/bd/units-B0.txt") <(grep '/tricky/RecursionArray' "$S/bd/units-B7.txt") | grep -c '^<')" ;;
kept)
  echo "== kept: whether a result that does not pass is kept, which K (d) never runs (F20)"
  lib B0 2> /dev/null; lib B8; plant B8 cli-0.1.0.jar ldc achates/cli/EvidenceJudge.class 'did not finish' 'did not finish!'
  echo "-- B8: EvidenceJudge's storable keeps a witness that did not finish (EvidenceJudge.java:345)"; keycode "$S/B8"; expect "KeyCode A B8" 0 "$?"
  [ -d "$S/IA" ] || install IA B0; install IB8 B8
  fx=tests/fixtures/java/ownership/OwnMoveTwice.java
  ev() { # ev <install> <store> <root> [env...]: one `achates evidence` of the fixture
    local who=$1 st=$2 r=$3; shift 3; mkdir -p "$st"
    local out; out=$(cd "$S" && "${CLEAN[@]}" "$@" "$S/$who/bin/achates" evidence --root "$r" --cache "$st" --built "$r/build/fixtures" "$r/$fx" 2>&1); local x=$?
    echo "   $who${*:+ $*}: exit $x; evidence/ $(count "$st/evidence"); $(printf '%s\n' "$out" | grep -m1 -o 'did not finish[^;]*' || printf '%s\n' "$out" | grep -m1 '^evidence:' | cut -c1-80)"
    return $x
  }
  echo "-- K (d)'s view: the fixture's witnesses finish (REJECT only: no differential, no Lean)"
  ev IA "$S/st-e1" "$CO"; cp -a "$S/st-e1" "$S/st-e1-b"; ev IB8 "$S/st-e1-b" "$CO"
  expect "B8 over A's store: entries added" 0 "$(added "$S/st-e1" "$S/st-e1-b")"
  echo "-- the same fixture with a driver that sleeps 25 s when R10_SLEEP is set (a witness that the machine stops, as under load)"
  R=$S/root-ev; root "$R" tests; mkdir -p "$R/tests/fixtures/java/ownership"; ln -s "$CO/tests/fixtures/expected" "$R/tests/fixtures/expected"
  # javac alone (one witness run per judged method: 3, each 20 s when it sleeps)
  awk '/^\/\/ compilers: / { print "// compilers: javac"; next } { print } /^    static void run\(\) \{$/ { print "        if (System.getenv(\"R10_SLEEP\") != null) { try { Thread.sleep(Long.parseLong(System.getenv(\"R10_SLEEP\"))); } catch (InterruptedException e) { } }" }' "$CO/$fx" > "$R/$fx"
  out=$(cd "$S" && "${CLEAN[@]}" "$S/IA/bin/achates" fixtures build --root "$R" --cache "$S/st-e2" --out "$R/build/fixtures" "$R/$fx" 2>&1); echo "   fixtures build (no R10_SLEEP): exit $? ($(printf '%s\n' "$out" | tail -n 1))"
  ev IA "$S/st-e2" "$R" R10_SLEEP=25000; a=$(count "$S/st-e2/evidence")
  ev IB8 "$S/st-e2" "$R" R10_SLEEP=25000; b=$(count "$S/st-e2/evidence")
  expect "A keeps no entry for a witness run that did not finish" 0 "$a"
  expect "B8 keeps every one (one per judged method)" 3 "$b"
  echo "   B8's entries' failure lines: $(cat "$S"/st-e2/evidence/*/* | grep '^failure' | sort | uniq -c | tr -s ' \t' ' ')"
  ev IA "$S/st-e2" "$R"; x1=$?
  ev IA "$S/st-e3" "$R"; x2=$?
  expect "A, no sleep, over B8's store: the kept machine failure is read (exit)" 1 "$x1"
  expect "A, no sleep, on a fresh store (exit)" 0 "$x2" ;;
*) echo "unknown section $sec"; exit 2 ;;
esac; done
echo "== $bad unexpected"
exit $((bad > 0))
