#!/usr/bin/env bash
# Reviewer fixtures for M4-T4a (docs/naming.md, "Objects, calls and exceptions (M4)" and the edits it makes above it: a text, no
# code). Usage, from anywhere:
#   tests/fixtures/review/M4-T4a/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` judges no document of M4 before M4-T2a's activation (the set waits under its line in
# STATUS.md); the gate runs this script (scripts/gate.sh, review_runs).
#
# The property: the text is enough to write the emitter from. tools/Reemit4.java is a second emitter written from the text alone
# (the M3-T4a review's Reemit3 with the M3 and M4 sections read from the text of the branch; not from the product emitter, which
# does not exist for M4, nor from the builder's hand-written Lean), over a stand-in for what the text says the emitter takes from
# the checker (tools/Facts4.java: the type classes, the manifest entries and the resolution of docs/ownership.md sections 3, 8 and 9).
#   1. the documents: tools/mkdocs.py re-derives documents/*.ir.json from its DSL, byte for byte, and (round 3) the product's
#      validator accepts every one (`achates validate-ir` on All, which holds every document but LeafFinal, and on LeafFinal), so
#      that the pins are on documents the product emitter can be given;
#   2. the modules: the second emitter's five modules for the four M4 examples of docs/ir-spec.md section 11 and for every
#      document here must equal expected/<stem>/*.lean byte for byte (the second reading, pinned; a change of the text that
#      moves a byte changes a pin, and the verdict says which reading each pin takes);
#   3. the other readings (-Dalt=…): each differs from the pin on the document that carries the question, so that the sentence is
#      load-bearing and the text must keep (or get) one reading: copyValueFirst (CopyOrder), dfsStructuresOnly (TypesOrder),
#      wbDirect (m4-objects: the builder's form of `make`), newAlways (NewUnkept); round 2: dfsArrayFields (TypesOrderArr),
#      dropCallUnnumbered (DropCall); round 3: dfsArrayFields on TypesOrderArr2 (two dimensions, a throwable record), Types and
#      Bridge (the formats come in the order of Types);
#   4. the builder's Lean (docs/notes/naming-objects-m4/Funs.lean, Funs2.lean) against the second reading's defs for the four
#      examples, the `-- line` trailers dropped: the same except p.A.make (the builder binds the bare root directly where the text
#      binds wb1 and rebinds the root), p.A.fill and p.A.flag (simplified by hand, the note says so), and the defs that one side
#      alone has (count.loop0; cast, check, fill.loop0);
#   5. the Lean: for each document with a Java source (and the four examples) the second reading's Types, Consts, Funs, Bridge and
#      Main build as a Lake package against lean/ (with M4-T1e's Java/Field.lean as a module when it is not in the tree yet, and
#      tools/lean/B2.lean standing in for the library part of the bridge, the generated Bridge.lean rewritten to it), with no
#      warning; lean/<stem>.lean then runs the functions on the inputs of java/<stem>/*/Check.java, and the lines must equal the
#      JVM's (javac --release 21 -g, the pinned JDK) and expected/<stem>.values;
#   6. the leaf rule: LeafKind (a class of kind `class` that no record extends) and LeafFinal (the same class, kind `final`) give
#      the same five modules: nothing reads `kind`;
#   7. text pins on docs/naming.md for the sentences the pins rest on (round 2: the sentences the text added for the findings F1, F2
#      and F4 and for the four readings the pins took where it was silent; round 3: the clause of F5).
# Every JVM runs one at a time with -XX:ActiveProcessorCount=1 (decision "M2-plan2" item 5). The gate part is about 30 CPU s on a
# quiet machine (the Lean builds are most of it); --deep builds each document's package besides (about 70).
set -u
deep=0
if [ "${1:-}" = "--deep" ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
export PYTHONDONTWRITEBYTECODE=1

[ -x "$root/bin/achates" ] || { echo "M4-T4a review: FAIL no $root/bin/achates (the CLI: achates validate-ir)" >&2; exit 1; }
for t in java javac python3 lake; do
  command -v "$t" > /dev/null || { echo "M4-T4a review: FAIL $t is not on PATH" >&2; exit 1; }
done
for s in M2-T1a M1-S1; do
  [ -d "$here/../$s/tools" ] || { echo "M4-T4a review: FAIL no $here/../$s/tools" >&2; exit 1; }
done
reserved="$root/frontend/emit/src/main/resources/achates/emit/lean-reserved.txt"
[ -f "$reserved" ] || { echo "M4-T4a review: FAIL the emitter's token list is missing ($reserved)" >&2; exit 1; }
spec="$root/docs/ir-spec.md"
naming="$root/docs/naming.md"
jvm=(-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
jc=(javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn)
examples=(m4-objects m4-dispatch m4-throw m4-args)
docs=(All CallShapes CopyOrder CtorShapes DropCall LeafFinal LeafKind LoopRoot Narrow NewUnkept Overloads RegionRoot ThrowShapes TypesOrder TypesOrderArr TypesOrderArr2 WriteBack)
withJava=(WriteBack CopyOrder LoopRoot ThrowShapes CallShapes CtorShapes Narrow LeafKind Overloads DropCall RegionRoot)

"${jc[@]}" -d "$tmp/tools" "$here"/../M2-T1a/tools/Spec2.java "$here"/../M1-S1/tools/Reemit.java "$here"/tools/*.java > "$tmp/javac.txt" 2>&1 \
  || { echo "M4-T4a review: FAIL the tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }
tool() { java "${jvm[@]}" "$@"; }

echo "== 1. the documents: tools/mkdocs.py against documents/"
python3 "$here/tools/mkdocs.py" "$tmp/docs" > "$tmp/mkdocs.txt" 2>&1 || { cat "$tmp/mkdocs.txt"; fail "mkdocs.py"; }
for d in "${docs[@]}"; do
  cmp -s "$tmp/docs/$d.ir.json" "$here/documents/$d.ir.json" && echo "ok   $d.ir.json" || fail "$d.ir.json differs from documents/ (tools/mkdocs.py)"
done
for d in All LeafFinal; do   # round 3: All holds every document but LeafFinal (their packages are distinct)
  if "$root/bin/achates" validate-ir "$here/documents/$d.ir.json" > "$tmp/validate-$d.txt" 2>&1; then echo "ok   $(tail -1 "$tmp/validate-$d.txt" | sed 's|^.*/||')"
  else head -8 "$tmp/validate-$d.txt"; fail "$d.ir.json: achates validate-ir refuses it"; fi
done

echo "== 2. the modules of the second reading against expected/"
mkdir -p "$tmp/out"
tool -cp "$tmp/tools" Objects4 examples "$spec" "$reserved" "$tmp/out" "${examples[@]}" > "$tmp/emit.txt" 2>&1 || { cat "$tmp/emit.txt"; fail "the second emitter on the examples"; }
tool -cp "$tmp/tools" Objects4 emit "$reserved" "$tmp/out" "$here"/documents/*.ir.json >> "$tmp/emit.txt" 2>&1 || { cat "$tmp/emit.txt"; fail "the second emitter on the documents"; }
for d in "${examples[@]}" "${docs[@]}"; do
  same=1
  for mod in Types Consts Funs Bridge Main; do
    cmp -s "$tmp/out/$d/$mod.lean" "$here/expected/$d/$mod.lean" || { same=0; diff "$here/expected/$d/$mod.lean" "$tmp/out/$d/$mod.lean" | head -8; }
  done
  [ "$same" = 1 ] && echo "ok   $d: the five modules equal expected/$d" || fail "$d: a module differs from expected/$d"
done

echo "== 3. the other readings differ from the pin on their documents"
alt() {   # alt <reading> <stem> <module> [examples|docs]
  local r="$1" d="$2" mod="$3" kind="${4:-docs}"
  mkdir -p "$tmp/alt-$r"
  if [ "$kind" = examples ]; then tool -Dalt="$r" -cp "$tmp/tools" Objects4 examples "$spec" "$reserved" "$tmp/alt-$r" "$d" > "$tmp/alt-$r.txt" 2>&1
  else tool -Dalt="$r" -cp "$tmp/tools" Objects4 emit "$reserved" "$tmp/alt-$r" "$here/documents/$d.ir.json" > "$tmp/alt-$r.txt" 2>&1; fi
  altjudge "$r" "$d" "$mod"
}
altjudge() {   # altjudge <reading> <stem> <module>: the module of the run `alt` made last for this reading, against the pin
  local r="$1" d="$2" mod="$3"
  if [ -f "$tmp/alt-$r/$d/$mod.lean" ] && ! cmp -s "$tmp/alt-$r/$d/$mod.lean" "$here/expected/$d/$mod.lean"; then echo "ok   -Dalt=$r changes $d/$mod.lean"
  else cat "$tmp/alt-$r.txt"; fail "-Dalt=$r: wanted a different $d/$mod.lean"; fi
}
alt copyValueFirst CopyOrder Funs
alt dfsStructuresOnly TypesOrder Types
alt wbDirect m4-objects Funs examples
alt newAlways NewUnkept Funs
alt dfsArrayFields TypesOrderArr Types
alt dropCallUnnumbered DropCall Funs
alt dfsArrayFields TypesOrderArr2 Types
# M12-S3a (P8 of the test review): the second module of the same reading and document is read from the run of the line above (the
# command was run twice into one directory; only the module compared differs), with its own comparison and its own line.
altjudge dfsArrayFields TypesOrderArr2 Bridge

echo "== 4. the builder's hand-written Lean against the second reading (the four examples, -- line trailers dropped)"
note="$root/docs/notes/naming-objects-m4"
if [ -f "$note/Funs.lean" ] && [ -f "$note/Funs2.lean" ]; then
  tool -Dnolines -cp "$tmp/tools" Objects4 defs "$note/Funs.lean" "$note/Funs2.lean" -- "$tmp/out/m4-objects/Funs.lean" "$tmp/out/m4-dispatch/Funs.lean" "$tmp/out/m4-throw/Funs.lean" "$tmp/out/m4-args/Funs.lean" > "$tmp/defs.txt" 2>&1
  want="defs same 18, differ 3: p.A.fill p.A.flag p.A.make, author only: p.A.count.loop0, second only: p.A.cast p.A.check p.A.fill.loop0"
  if grep -qxF -- "$want" "$tmp/defs.txt"; then echo "ok   the builder's defs: $want"
  else tail -40 "$tmp/defs.txt"; fail "the builder's defs: wanted '$want', got '$(grep '^defs ' "$tmp/defs.txt")'"; fi
else echo "skip the builder's Lean is not in the tree ($note)"; fi

echo "== 5. the Lean: each package builds against lean/ and gives the JVM's values"
( cd "$root/lean" && lake build AchatesExec ) > "$tmp/lake-lean.txt" 2>&1 || { cat "$tmp/lake-lean.txt" | tail -20; fail "lake build of lean/ (AchatesExec)"; }
fieldops="$tmp/FieldOps.lean"
if [ -f "$root/lean/AchatesExec/Java/Field.lean" ]; then printf 'import AchatesExec\n' > "$fieldops"
elif git -C "$root" show M4-T1e:lean/AchatesExec/Java/Field.lean > "$fieldops" 2>/dev/null; then :
else fail "the field runtime of M4-T1e is neither in the tree (lean/AchatesExec/Java/Field.lean) nor on its branch"; fieldops=""; fi
# the JVM's values: the sources of the documents, and the examples' sources extracted from the IR text
mkdir -p "$tmp/jsrc/examples"
python3 - "$spec" "$tmp/jsrc/examples" <<'PY'
import re, sys, os
text = open(sys.argv[1]).read()
for name in ["m4-objects", "m4-dispatch", "m4-throw", "m4-args"]:
    src = re.search(r'<!-- source-m4: %s -->\n```java\n(.*?)\n```' % name, text, re.S).group(1)
    d = os.path.join(sys.argv[2], name, "p"); os.makedirs(d, exist_ok=True)
    open(os.path.join(d, "A.java"), "w").write(src + "\n")
PY
jvmvalues() {   # jvmvalues <stem> <src dir> <driver class>: the JVM's lines in $tmp/jvm/<stem>.txt
  local d="$1" src="$2" cls="$3"
  mkdir -p "$tmp/jcls/$d" "$tmp/jvm"
  if [ ! -e "$tmp/jcls/$d.compiled" ]; then
    "${jc[@]}" -g --release 21 -d "$tmp/jcls/$d" "$src"/*/*.java > "$tmp/jvm/$d.javac.txt" 2>&1 || { cat "$tmp/jvm/$d.javac.txt"; fail "javac on $d"; return; }
  fi
  java "${jvm[@]}" -cp "$tmp/jcls/$d" "$cls" > "$tmp/jvm/$d.txt" 2>&1 || { cat "$tmp/jvm/$d.txt"; fail "the JVM driver of $d"; }
}
# M12-S3a (P8 of the test review): the eleven sources of withJava each have a package of their own (java/<stem>/<package>/), so one javac
# start compiles them, with the options of jvmvalues, and each package's classes are moved to the directory jvmvalues compiles to (the
# driver's class path holds its own package only, as before). Only when the packages are distinct and that one compile passes;
# otherwise nothing is taken from it and jvmvalues compiles each source alone as before, so a source that does not compile is its
# own line. The four examples all define p.A and stay apart. Each driver still runs in a JVM of its own.
pkgs="$(for d in "${withJava[@]}"; do ls "$here/java/$d"; done)"
if [ "$(printf '%s\n' "$pkgs" | wc -l)" = "${#withJava[@]}" ] && [ -z "$(printf '%s\n' "$pkgs" | sort | uniq -d)" ]; then
  srcs=(); for d in "${withJava[@]}"; do srcs+=("$here/java/$d"/*/*.java); done
  mkdir -p "$tmp/jcls/all"
  if "${jc[@]}" -g --release 21 -d "$tmp/jcls/all" "${srcs[@]}" > "$tmp/jcls/all.javac.txt" 2>&1; then
    for d in "${withJava[@]}"; do pkg="$(ls "$here/java/$d")"; mkdir -p "$tmp/jcls/$d"; mv "$tmp/jcls/all/$pkg" "$tmp/jcls/$d/" && : > "$tmp/jcls/$d.compiled"; done
  fi
fi
for d in "${withJava[@]}"; do pkg="$(ls "$here/java/$d")"; jvmvalues "$d" "$here/java/$d" "$pkg.Check"; done
for e in "${examples[@]}"; do
  cp "$here/java/examples/p/Check${e#m4-}.java" "$tmp/jsrc/examples/$e/p/" 2>/dev/null || cp "$here/java/examples/p/$(ls "$here/java/examples/p" | grep -i "check${e#m4-}")" "$tmp/jsrc/examples/$e/p/"
  jvmvalues "$e" "$tmp/jsrc/examples/$e" "p.$(ls "$tmp/jsrc/examples/$e/p" | grep -i '^Check' | sed 's/\.java$//')"
done
# M12-T4 sets before the gate: Main imports Ir (docs/naming.md "The package", seven modules). The second reading writes no Ir (M12-T4's
# review reads it), so a package here takes the product's Ir.lean: `achates check` and `achates lean` on the same document (the examples'
# documents are ir-spec.md's, as Objects4 reads them). Tv is not built: no executable module imports it, and the second reading judges none.
mkdir -p "$tmp/prod"
python3 - "$spec" "$tmp/prod" "${examples[@]}" <<'PY'
import re, sys, os
text = open(sys.argv[1], encoding="utf-8").read()
for name in sys.argv[3:]:
    doc = re.search(r'<!-- example-m4: valid/%s -->\n```json\n(.*?)\n```' % re.escape(name), text, re.S).group(1)
    open(os.path.join(sys.argv[2], name + ".ir.json"), "w", encoding="utf-8").write(doc + "\n")
PY
irlean() {   # irlean <stem> <package dir>: the product's Ir.lean of the stem's document into the package; fails when achates writes none
  local d="$1" doc="$here/documents/$1.ir.json"
  [ -f "$tmp/prod/$d.ir.json" ] && doc="$tmp/prod/$d.ir.json"
  if "$root/bin/achates" check --out="$tmp/prod/$d.manifest.json" "$doc" > "$tmp/prod/$d.check.txt" 2>&1 \
     && "$root/bin/achates" lean --manifest="$tmp/prod/$d.manifest.json" --out="$tmp/prod/$d" "$doc" > "$tmp/prod/$d.lean.txt" 2>&1 \
     && [ -f "$tmp/prod/$d/Ir.lean" ]; then cp "$tmp/prod/$d/Ir.lean" "$2/Ir.lean"
  else tail -5 "$tmp/prod/$d.check.txt" "$tmp/prod/$d.lean.txt" 2>/dev/null; fail "$d: achates lean writes no Ir.lean for the package"; return 1; fi
}
leanpkg() {   # leanpkg <stem> [<check file>]: the package of the second reading's modules, built; the check (default lean/<stem>.lean) run when there is one
  local d="$1" pkg="$tmp/lake/$1" log rc check="${2:-$here/lean/$1.lean}"
  mkdir -p "$pkg"
  cp "$tmp/out/$d"/{Types,Consts,Funs,Main}.lean "$pkg/"
  irlean "$d" "$pkg" || return
  # the generated Bridge.lean against the stand-in: the lines that name a format or respondF read B2 where the library will have Bridge
  sed -E '/Fmt|respondF|Ty\.fmt/ s/_root_\.Bridge\./_root_.B2./g; s/^import Funs$/import Funs\nimport B2/' "$tmp/out/$d/Bridge.lean" > "$pkg/Bridge.lean"
  cp "$here/tools/lean/B2.lean" "$pkg/B2.lean"
  cp "$fieldops" "$pkg/FieldOps.lean"
  sed -i 's/^import AchatesExec$/import AchatesExec\nimport FieldOps/' "$pkg/Funs.lean"
  cp "$root/lean/lean-toolchain" "$pkg/lean-toolchain"
  cat > "$pkg/lakefile.toml" <<LAKE
name = "gen"
defaultTargets = ["Gen"]
leanOptions = { autoImplicit = false }

[[require]]
name = "Achates"
path = "$root/lean"

[[lean_lib]]
name = "Gen"
roots = ["FieldOps", "B2", "Types", "Consts", "Funs", "Ir", "Bridge", "Main"]
moreLeanArgs = ["-M", "3500"]
LAKE
  log="$(cd "$pkg" && lake build Gen 2>&1)"; rc=$?
  if [ "$rc" != 0 ] || echo "$log" | grep -qE '(^|: )(error|warning)'; then echo "$log" | grep -v '^✔\|^⚠ \[' | tail -25; fail "$d: the package does not build without a warning (lake exit $rc)"; return; fi
  if [ -f "$check" ]; then
    cp "$check" "$pkg/Check.lean"
    ( cd "$pkg" && lake env lean -M 3500 Check.lean ) > "$tmp/lake/$d.check.txt" 2>&1; rc=$?
    sed -E 's/^info: [^ ]*:[0-9]+:[0-9]+: //' "$tmp/lake/$d.check.txt" > "$tmp/lake/$d.values"
    if [ "$rc" != 0 ] || grep -qE '^(error|warning)|: (error|warning):' "$tmp/lake/$d.check.txt"; then cat "$tmp/lake/$d.check.txt" | tail -20; fail "$d: lean/$d.lean does not run clean"; return; fi
    if [ -f "$tmp/jvm/$d.txt" ] && ! cmp -s "$tmp/lake/$d.values" "$tmp/jvm/$d.txt"; then diff "$tmp/jvm/$d.txt" "$tmp/lake/$d.values"; fail "$d: the model's values differ from the JVM's"; return; fi
    if ! cmp -s "$tmp/lake/$d.values" "$here/expected/$d.values"; then diff "$here/expected/$d.values" "$tmp/lake/$d.values"; fail "$d: the values differ from expected/$d.values"; return; fi
    echo "ok   $d: builds; $(wc -l < "$tmp/lake/$d.values") lines of values equal the JVM's and expected/$d.values"
  else echo "ok   $d: builds (no values: no Java source)"; fi
}
if [ -n "$fieldops" ]; then
  # the gate part: the four examples (each has its own p.A) and All, the documents of this set in one package (their packages are
  # distinct), its Check.lean and values the concatenation of theirs; --deep builds each document's package besides
  mkdir -p "$tmp/all"
  : > "$tmp/all/Check.lean"; : > "$tmp/all/jvm.txt"
  for d in "${withJava[@]}"; do grep -v '^import Funs$' "$here/lean/$d.lean" >> "$tmp/all/Check.lean"; cat "$tmp/jvm/$d.txt" >> "$tmp/all/jvm.txt"; done
  cp "$tmp/all/jvm.txt" "$tmp/jvm/All.txt"
  { printf 'import Funs\n'; cat "$tmp/all/Check.lean"; } > "$tmp/all/All.lean"
  for e in "${examples[@]}"; do leanpkg "$e"; done
  leanpkg All "$tmp/all/All.lean"
  if [ "$deep" = 1 ]; then for d in "${docs[@]}"; do [ "$d" = All ] || [ "$d" = LeafFinal ] || leanpkg "$d"; done; fi
fi

echo "== 6. the leaf rule: LeafKind (kind class, no subclass) and LeafFinal (kind final) give the same modules"
same=1
for mod in Types Consts Funs Bridge Main; do cmp -s "$tmp/out/LeafKind/$mod.lean" "$tmp/out/LeafFinal/$mod.lean" || same=0; done
[ "$same" = 1 ] && echo "ok   LeafKind and LeafFinal: the same five modules (nothing reads kind)" || fail "LeafKind and LeafFinal differ"

echo "== 7. text pins on docs/naming.md"
pin() {   # pin <what> <fixed string>
  if grep -qF -- "$2" "$naming"; then echo "ok   $1"; else fail "$1: '$2' is not in docs/naming.md"; fi
}
pin "a constructor is new" 'The name of a constructor, `<init>`, is written `new` (M4)'
pin "the suffix is the descriptors as the class file writes them" 'each as the class file writes it (`Z`, `B`, `S`, `C`, `I`, `J`, `V`, `[I`, `Lp/A;`)'
pin "no kind test" 'Nothing below reads the `kind` of a class record to decide how a class is written: the checker'"'"'s type class does.'
pin "the structure and its fields" 'The structure of a class is its Lean name (the components of the class, by the rules of "Names") followed by the component `«#T»`'
pin "the order of the structures" 'a depth-first search that starts at the records in the order of the document (ascending `name`) and visits the classes of a record'"'"'s fields in field order; a class is written when the search leaves it'
pin "a call binds its components and writes back after" 'the components are bound together, `let (res1, wb1, wb2) ← callee args`'
pin "the bare root's write-back" 'For the bare root `R` that is `let R := wb<n>`'
pin "a write-back reads its path again" '**A write-back reads its path again.**'
pin "the target is assigned after the write-backs" 'The lines of the statement'"'"'s use of the result come last'
pin "a reference argument is the tree at its path" 'A reference (`load x`) is `⟦x⟧`, a copy of the tree at its path'
pin "a throw is a closed term" 'No definition is made for a class: the term is closed, written where the `throw` is.'
pin "a throw ends its array" 'A `throw` ends its array, so it has no place in "Continuations and join points" and adds no exit to a loop or an outlined block.'
pin "the dummy of a class type" 'for a variable of an array type, or from M4 of a class type, `(_root_.Option.none : T)` with its Lean type written'
pin "a region that only throws" 'a loop with an empty body, or one that every path leaves by a `throw`'
pin "the copy" 'A *copy* (M4: the slot has the type of a value class, and the resolution says copy) is the same line with `⟦t⟧`, the reference at the path of `t`, in place of `«#A<n>»`, and nothing is rebound.'
pin "which roots are kept" 'and a root that none of these reaches is no variable'
pin "the zero object" 'The `none` in a field of an array or class type is the *placeholder* of `docs/ownership.md` sections 2 and 9'
pin "the bridge by formats" 'has an entry by `Bridge.respondF`; every other method keeps its entry of M1 to M3'
# round 2: the sentences the text took for the findings of round 1 (F1, F2, F4) and for the four silent readings
pin "F1: a copy reads the slot's path first" 'A copy reads two paths, and it reads them in this order: the path of the slot'"'"'s base (`a` or `b`) first, down to the reference that the operation is applied to, then the path of `t`'
pin "F1: in Temporaries too" 'A statement that reads two paths, a copy into a slot, writes the lines of the slot'"'"'s path first and those of `t`'"'"'s after them, both before the operation'
pin "F2: an unreached new writes no root line" 'a `new` that no call follows and no statement uses writes no `let «#A<n>»` line'
pin "F2: the new row" 'when a path, a move or a call reaches the root (as for `newarray`: "Which roots the function keeps")'
pin "F2: every allocation statement is numbered" 'every one of them, whether or not a path or a move reaches its root; the emitter takes `n` from the resolution, so a root that nothing reaches has no variable and its number goes to no other root'
pin "F4: the search starts at every record" 'The search starts at *every* record of the document, those that get no structure included (an open class, a throwable class), and goes through such a record to the classes of its fields and writes nothing for it'
pin "F4: each record once" 'Each record is visited once'
pin "a throw of an application is parenthesized" 'As `.ok e'"'"'` does, `.throw e` writes `e` in parentheses when it is an application and alone when it is a constant'
pin "new__V" 'has an empty run of descriptors, and is `p.A.new__V`'
pin "the binder of an entry that reads nothing" 'binds the product to `_` and not to `«#a»`'
pin "a region whose only exit is a return hands the root back" 'hands that root back with the value, the root first as a variable of the method and the value after it'
pin "a join function takes a live root" 'A join function takes a root that is live after its statement as it takes a variable'
# round 3: the clause the text took for F5 (TypesOrderArr, TypesOrderArr2), and the formats in the order of Types
pin "F5: only a field of class type is followed" 'Only a field of class type `L<c>;` is followed; a field of array type (whose descriptor starts with `[`) is not followed, even when its element type is a class.'
pin "the formats come in the order of Types" 'is written in `Bridge.lean` after the header, before the first entry, in the order of `Types`'

if [ "$fails" = 0 ]; then echo "M4-T4a review: all checks pass"; exit 0; fi
echo "M4-T4a review: $fails check(s) FAILED"
exit 1
