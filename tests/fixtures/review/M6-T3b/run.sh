#!/usr/bin/env bash
# Reviewer probes for M6-T3b, round 1 (docs/reviews/M6-T3b.md, "Round 1"): bytecode shapes, built with ASM, at the clauses of
# docs/ir-spec.md L40 (the marker form and its call rule), L38.3/L38.4 (the companion production, the clauses on C, C's version),
# docs/ownership.md 6 (`object-methods`, KD4) and 8 (the closure's three cases, decision "M6-T3b-F2").
# Usage, from anywhere:
#   tests/fixtures/review/M6-T3b/run.sh [--update] [<repo root>]     (default: the current directory)
# Exit 0 when the product's lines (the IR's form of each method of the document, then the manifest's status and sorted reasons) equal
# expected/reading.txt, written from the texts before the product ran, and the JVM's lines equal expected/probes.txt. --update
# rewrites expected/probes.txt only (the JVM's part); expected/reading.txt is never rewritten by a tool.
#
# The property: a method L40 takes is one whose last argument no instruction reads or writes (synthetic, a static `$default` with last
# `Object` or an `<init>` with last DefaultConstructorMarker, no local instruction naming its slot s, no two-slot one naming s-1), and
# a call of it is modeled only when `aconst_null` is the instruction right before the invocation (never a `nop`, L21) and the
# invocation is no branch target; a companion production is read only when every clause of L38.3 holds, and its C at major 50 is
# VERIFIER_CHOICE; KD4 refuses a lifted instance `hashCode()I`, private included, and not a static one; and section 8 gives an
# ordinary method outside S its own reasons, one of S outside S* the closure's, a marker method outside S* both and the marker's.
# tools/Gen3b.java writes the classes (package r3b) and prints what the pinned JVM does with them (expected/probes.txt): the companion
# probes in L38.4's loader (most extract [1, 2, 3] although the text refuses them: the clauses, not the JVM, decide) and the marker
# methods with a null and a non-null marker. No file carries the fixture marker.
# Round 2 (docs/reviews/M6-T3b.md, "Round 2"): tools/Kt3b.kt (package r3k), compiled by the pinned kotlinc of the install, holds the
# activated group D's shapes as kotlinc writes them (copy$default, top-level, member, extension, private and constructor defaults, an
# open member's $default, a defaulted reference slot, @JvmOverloads, companions read through @JvmField, a named companion, a companion
# getter, a Kotlin `object`, a data class's hashCode override, and the activation's words through a marker callee). Its entries
# (tools/entries-kt.txt) are lifted with --closure and checked against expected/reading-kt.txt (the same form; `>=` lines name
# reasons among others) and expected/words-kt.txt (extracted_constants, closed_world and externals of every accepted entry), both
# written from the texts before the product ran; the emitted package gets the same emitter check. About 18 CPU s in all.
set -u
update=0
[ "${1:-}" = "--update" ] && { update=1; shift; }
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

for t in java javac python3; do command -v "$t" > /dev/null || { echo "M6-T3b review: FAIL $t is not on PATH" >&2; exit 1; }; done
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M6-T3b review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1
lib="$root/frontend/cli/build/install/achates/lib"
for j in asm asm-tree kotlin-stdlib; do
  ls "$lib"/$j-*.jar > /dev/null 2>&1 || { echo "M6-T3b review: FAIL no $j jar in $lib" >&2; exit 1; }
done
stdlib="$(ls "$lib"/kotlin-stdlib-*.jar | head -1)"
cp="$(ls "$lib"/asm-[0-9]*.jar | head -1):$(ls "$lib"/asm-tree-*.jar | head -1)"
jvm=(-XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:TieredStopAtLevel=1)

mkdir -p "$tmp/cls" "$tmp/out" "$tmp/cache"
echo "== compile tools/Gen3b.java"
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -nowarn -cp "$cp" -d "$tmp/cls" "$here/tools/Gen3b.java" || { echo "M6-T3b review: FAIL tools/Gen3b.java does not compile" >&2; exit 1; }
echo "== write the probe classes; the JVM on them"
if ! java "${jvm[@]}" -cp "$tmp/cls:$cp" review.Gen3b "$tmp/out" "$stdlib" > "$tmp/probes.txt" 2> "$tmp/err.txt"; then
  tail -20 "$tmp/err.txt" >&2; echo "M6-T3b review: FAIL tools/Gen3b.java did not finish" >&2; exit 1
fi
echo "== the product: extract --closure, check"
entries=()
while IFS= read -r e; do [ -n "$e" ] && [ "${e:0:1}" != "#" ] && entries+=("--entry=$e"); done < "$here/entries.txt"
if ! ACHATES_CACHE="$tmp/cache" "$root/bin/achates" extract --compiler=assembler --classpath="$tmp/out:$stdlib" --closure --out="$tmp/ir.json" "${entries[@]}" > "$tmp/extract.txt" 2>&1; then
  tail -20 "$tmp/extract.txt" >&2; echo "M6-T3b review: FAIL achates extract" >&2; exit 1
fi
if ! ACHATES_CACHE="$tmp/cache" "$root/bin/achates" check --out="$tmp/manifest.json" "$tmp/ir.json" > "$tmp/check.txt" 2>&1; then
  tail -20 "$tmp/check.txt" >&2; echo "M6-T3b review: FAIL achates check" >&2; exit 1
fi
python3 - "$tmp/ir.json" "$tmp/manifest.json" > "$tmp/lines.txt" <<'PY'
import json, sys
ir = json.load(open(sys.argv[1]))
for m in ir['methods']:
    if 'refused' in m:
        print(f"IR refused  {m['id']}")
    else:
        k = [i for i, p in enumerate(m['params']) if p.get('kind') == 'marker']
        print(f"IR lifted   {m['id']}  marker={k[0] if k else '-'}")
man = json.load(open(sys.argv[2]))
for e in man['methods']:
    rs = '; '.join(sorted(r['code'] + (':' + r['detail'] if r.get('detail') else '') for r in e.get('reasons', [])))
    print(f"{e['status']} {e['id']}  {rs}".rstrip())
PY
if [ "$update" = 1 ]; then
  cp "$tmp/probes.txt" "$here/expected/probes.txt"
  echo "pin rewritten: $(wc -l < "$here/expected/probes.txt") JVM lines (expected/reading.txt is the text's and stays)"
  exit 0
fi
fail=0
LC_ALL=C sort "$tmp/lines.txt" > "$tmp/got.txt"
grep -v '^#' "$here/expected/reading.txt" | LC_ALL=C sort > "$tmp/want.txt"
if diff -u "$tmp/want.txt" "$tmp/got.txt" > "$tmp/diff.txt"; then
  echo "ok   $(grep -c '^IR ' "$tmp/got.txt") IR lines and $(grep -vc '^IR ' "$tmp/got.txt") manifest lines equal the text's reading"
else
  head -60 "$tmp/diff.txt"; echo "M6-T3b review: FAILED (the product differs from the text's reading, expected/reading.txt)" >&2; fail=1
fi
echo "== the emitter (achates lean; docs/naming.md, \"Default-argument markers (M6)\" and the module table)"
if ! ACHATES_CACHE="$tmp/cache" "$root/bin/achates" lean --lean-dir="$root/lean" --manifest="$tmp/manifest.json" --out="$tmp/lean" "$tmp/ir.json" > "$tmp/lean.txt" 2>&1; then
  tail -20 "$tmp/lean.txt" >&2; echo "M6-T3b review: FAILED (achates lean refuses the document)" >&2; fail=1
elif ! python3 - "$tmp/manifest.json" "$tmp/lean.txt" "$tmp/lean" <<'PY'
import json, re, sys, pathlib
man = json.load(open(sys.argv[1])); text = open(sys.argv[2]).read(); pkg = pathlib.Path(sys.argv[3])
helpers = {'r3b.M#ok$default(IILjava/lang/Object;)I': 'r3b.M.«ok$default»', 'r3b.M#l2$default(JILjava/lang/Object;)J': 'r3b.M.«l2$default»',
           'r3b.Box#<init>(IILkotlin/jvm/internal/DefaultConstructorMarker;)V': 'r3b.Box.«new_IILkotlin/jvm/internal/DefaultConstructorMarker;_V»'}
outside = ['«mh$default»', '«mr$default»']
accepted = [e['id'] for e in man['methods'] if e['status'] == 'ACCEPTED']
rejected = {e['id'] for e in man['methods'] if e['status'] == 'REJECTED'}
bad = []
got = set(re.findall(r'^not emitted (\S+):', text, re.M))
if got != rejected - set(helpers): bad.append(f'not emitted: {sorted(got ^ (rejected - set(helpers)))} differ (a marker helper in S* has a function; every other rejected entry none)')
if f'{len(accepted)} method(s) modeled' not in text: bad.append(f'the emitter does not report {len(accepted)} modeled entries')
funs = (pkg / 'Funs.lean').read_text(); bridge = (pkg / 'Bridge.lean').read_text()
for i, name in helpers.items():
    if not re.search(r'^def ' + re.escape(name) + r' ', funs, re.M): bad.append(f'no function {name} for {i} (in S*)')
    if name + '.«#call»' in bridge: bad.append(f'a registry entry for the helper {name}')
for name in outside:
    if 'def r3b.M.' + name in funs: bad.append(f'a function r3b.M.{name} for a marker method outside S*')
entries = len(re.findall(r'«#call» : _root_\.Bridge\.Entry', bridge))
if entries != len(accepted): bad.append(f'{entries} registry entries, {len(accepted)} accepted entries')
for b in bad: print('  ' + b)
if bad: sys.exit(1)
print(f'ok   achates lean: {len(accepted)} registry entries (the accepted ones), functions for the {len(helpers)} marker helpers in S* and none outside S*')
PY
then echo "M6-T3b review: FAILED (the emitted package differs from docs/naming.md's reading)" >&2; fail=1; fi
if diff -u "$here/expected/probes.txt" "$tmp/probes.txt" > "$tmp/diff2.txt"; then
  echo "ok   $(grep -c '^jvm ' "$tmp/probes.txt") JVM lines equal the pin"
else
  head -40 "$tmp/diff2.txt"; echo "M6-T3b review: FAILED (the JVM's lines differ from expected/probes.txt)" >&2; fail=1
fi
echo "== round 2: the kotlinc probes (tools/Kt3b.kt), the activated group D's shapes as the pinned kotlinc writes them"
one() { ls "$lib"/$1-[0-9]*.jar 2> /dev/null | head -1; }
kcp="$(one kotlin-compiler-embeddable):$stdlib:$(one kotlin-script-runtime):$(one kotlin-reflect):$(one kotlinx-coroutines-core-jvm):$(one annotations):$(one kotlin-daemon-embeddable):$(one kotlin-build-tools-api)"
mkdir -p "$tmp/kt"
if ! java "${jvm[@]}" -cp "$kcp" org.jetbrains.kotlin.cli.jvm.K2JVMCompiler -jvm-target 21 -no-stdlib -no-reflect -nowarn -module-name fixture \
    -cp "$stdlib" -d "$tmp/kt" "$here/tools/Kt3b.kt" > "$tmp/kotlinc.txt" 2>&1; then
  tail -20 "$tmp/kotlinc.txt" >&2; echo "M6-T3b review: FAIL kotlinc does not compile tools/Kt3b.kt" >&2; exit 1
fi
kentries=()
while IFS= read -r e; do [ -n "$e" ] && [ "${e:0:1}" != "#" ] && kentries+=("--entry=$e"); done < "$here/tools/entries-kt.txt"
if ! ACHATES_CACHE="$tmp/cache" "$root/bin/achates" extract --compiler=kotlinc --classpath="$tmp/kt:$stdlib" --closure --out="$tmp/kir.json" "${kentries[@]}" > "$tmp/kextract.txt" 2>&1 \
  || ! ACHATES_CACHE="$tmp/cache" "$root/bin/achates" check --out="$tmp/kmanifest.json" "$tmp/kir.json" > "$tmp/kcheck.txt" 2>&1 \
  || ! ACHATES_CACHE="$tmp/cache" "$root/bin/achates" lean --lean-dir="$root/lean" --manifest="$tmp/kmanifest.json" --out="$tmp/klean" "$tmp/kir.json" > "$tmp/klean.txt" 2>&1; then
  tail -20 "$tmp/kextract.txt" "$tmp/kcheck.txt" "$tmp/klean.txt" >&2 2> /dev/null; echo "M6-T3b review: FAILED (achates extract, check or lean on the kotlinc probes)" >&2; fail=1
elif ! python3 - "$tmp/kir.json" "$tmp/kmanifest.json" "$here/expected/reading-kt.txt" "$here/expected/words-kt.txt" "$tmp/klean.txt" "$tmp/klean" <<'PY'
import json, re, sys, pathlib
ir = json.load(open(sys.argv[1])); man = json.load(open(sys.argv[2]))
text = open(sys.argv[5]).read(); pkg = pathlib.Path(sys.argv[6])
got = []
marker = {}
for m in ir['methods']:
    if 'refused' in m:
        got.append(f"IR refused  {m['id']}")
    else:
        k = [i for i, p in enumerate(m['params']) if p.get('kind') == 'marker']
        got.append(f"IR lifted   {m['id']}  marker={k[0] if k else '-'}")
        if k: marker[m['id']] = m['params'][k[0]]['type']
entries = {e['id']: e for e in man['methods']}
for e in man['methods']:
    got.append(f"{e['status']} {e['id']}  " + '; '.join(sorted(r['code'] + (':' + r['detail'] if r.get('detail') else '') for r in e.get('reasons', []))))
got = sorted(g.rstrip() for g in got)
want = sorted(l.rstrip('\n') for l in open(sys.argv[3]) if l.strip() and not l.startswith('#'))
bad = []
gi = {g.split('  ')[0]: g for g in got}
wi = {w.split('  ')[0]: w for w in want}
for key in sorted(set(gi) | set(wi)):
    g, w = gi.get(key), wi.get(key)
    if g is None or w is None: bad.append(f'{"only the reading" if g is None else "only the product"}: {w or g}'); continue
    if '  >= ' in w:
        need = set(w.split('  >= ')[1].split('; ')); have = set(g.split('  ', 1)[1].split('; ')) if '  ' in g else set()
        if not need <= have: bad.append(f'reading {w}\n    product {g}')
    elif g != w: bad.append(f'reading {w}\n    product {g}')
words = {}
for l in open(sys.argv[4]):
    if l.startswith('#') or not l.strip(): continue
    i, rest = l.rstrip('\n').split('  ', 1); words[i] = rest
for i, e in entries.items():
    if e['status'] != 'ACCEPTED': continue
    a = e['assumes']; x = ','.join(e['externals']) or '-'
    w = f"extracted_constants={'y' if 'extracted_constants' in a else 'n'} closed_world={'y' if 'closed_world' in a else 'n'} externals={x}"
    if words.get(i) != w: bad.append(f'words of {i}: reading {words.get(i)}, product {w}')
for i in words:
    if entries.get(i, {}).get('status') != 'ACCEPTED': bad.append(f'words-kt.txt names {i}, which is no accepted entry')
# The emitter (docs/naming.md, "Default-argument markers (M6)"): a marker method whose entry has only the marker's reason is in S* and
# gets a function and no registry entry; one with any other reason is outside S* and gets no function; the registry is the accepted.
funs = (pkg / 'Funs.lean').read_text(); bridge = (pkg / 'Bridge.lean').read_text(); main = (pkg / 'Main.lean').read_text()
helpers = 0
for i, t in marker.items():
    reasons = [r['code'] + ':' + r.get('detail', '') for r in entries[i]['reasons']]
    has = f'-- {i} (kotlinc)\ndef ' in funs
    if reasons == ['UNSUPPORTED_TYPE:' + t]:
        helpers += 1
        if not has: bad.append(f'no function for the marker method {i} (in S*)')
    elif has: bad.append(f'a function for the marker method {i}, outside S*')
    if f'("{i}"' in main: bad.append(f'a registry entry for the marker method {i}')
accepted = [i for i, e in entries.items() if e['status'] == 'ACCEPTED']
n = len(re.findall(r'«#call» : _root_\.Bridge\.Entry', bridge))
if n != len(accepted) or f'{len(accepted)} method(s) modeled' not in text: bad.append(f'{n} registry entries, {len(accepted)} accepted entries')
for b in bad: print('  ' + b)
if bad: sys.exit(1)
print(f'ok   kotlinc: {sum(1 for g in got if g.startswith("IR "))} IR lines and {len(entries)} manifest lines equal the reading, '
      f'{len(words)} accepted entries\' words, {helpers} marker functions in S* and {len(accepted)} registry entries')
PY
then echo "M6-T3b review: FAILED (the kotlinc probes differ from expected/reading-kt.txt or expected/words-kt.txt)" >&2; fail=1; fi
[ "$fail" = 0 ] && echo "M6-T3b review: ok"
exit $fail
