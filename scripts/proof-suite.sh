#!/usr/bin/env bash
# The one definition of the proof regression suite (M8-T5m; plan/M8-tasks.md, "M8-T5m", item 1; decision "M8-T5b", round 6, item 53;
# docs/notes/m8-t5b-binding.md, "The check"). Every check that reads "the suite" asks these functions and keeps no list of its own:
# the scan (scripts/check-proof-statements.sh --scan), the statement check, the axiom audit, scripts/proofs.sh, scripts/proof-models.sh --check
# and the key of the gate's `proofs` step (scripts/gate.sh, proofs_tree). The second opinion's F2 and F19: a check with an enumeration of its
# own left the root module and `Models/` out of one or another reader.
#   . scripts/proof-suite.sh        (sourced; it defines functions and runs nothing)
#   suite_files <root>              every .lean file of the suite, `lean/ProofRegression.lean` (the root) and every file under
#                                   `lean/ProofRegression/`, `Models/` included, as a path relative to <root>, one per line, `LC_ALL=C sort`
#   suite_modules <root>            the same files as module names (`lean/ProofRegression/Models/java/x/Funs.lean` is
#                                   `ProofRegression.Models.java.x.Funs`, the root is `ProofRegression`), in the same order
#   suite_data <root>               the files beside them that a check reads (a model's SOURCE), as paths relative to <root>, sorted
#   suite_scan_files/modules <root> after proof-models --check, the source-refusal inputs: the suite except generated model Tv.lean
#   stale_products <root>           module products under lean/.lake/build/{lib/lean,ir}/ whose source lean/<Module>.lean is gone
#   lean_modules <root> <Lib>       the same rule for a library of <root>/lean/lakefile.toml whose glob is `<Lib>.*` (Lake's words: the module
#                                   `<Lib>` and every submodule), here `AchatesProof`: `lean/<Lib>.lean` and every file under `lean/<Lib>/`
#   scripts/proof-suite.sh --self-test    a scratch tree under build/, and this checkout's lakefile against the rule
# The root is a module like any other: there is no exception by name, and no "no module: no statement" shortcut. A regular file whose name ends in `.lean`
# and whose path is no module name (each component is ASCII letters, digits and underscores, its first character not a digit) is a refusal of the whole
# suite (exit status 1, a line on stderr), made by the walk itself (M8-T5r; decision "M8-T5b", round 9, item 90), so that `suite_files`, `suite_modules`,
# `suite_data` and `lean_modules` all stop on it: Lake would build it under a `«…»` name (`P.«Foo-Bar»`), and a reader that mapped it to a name would map
# it to the name of another file.
# <root> is a directory (a checkout, or a bare root of `lean/`); a root without the directory has no file of the suite.
#
# THE WALK IS BY ENTRY KIND (M8-T5o; decision "M8-T5b", round 7, item 63; docs/notes/m8-t5b-binding.md, "The tree, the names and the configuration"). Every
# entry of `lean/<Lib>.lean`, `lean/<Lib>` and everything under it is read by `lstat` (`find -P … -printf '%y'`, which never follows a link): a directory
# (`d`) is walked, a regular file (`f`) is a module when its name ends in `.lean` and data otherwise, and EVERY OTHER KIND (`l` first of all, whatever its
# target, a dangling one too; `s`, `p`, `b`, `c`) is a refusal of the whole tree, made here and by no reader: one line on stderr naming the entry and its kind,
# status 1, from `lean_files` itself, so that `suite_files`, `suite_modules`, `suite_data` and `lean_modules` all fail on it and a reader that ignores the
# status still sees an empty list rather than a partial one. A reader stops on that status (`|| die`, never inside a pipeline that loses it).
# Why: Lake's walk, `Lean.forEachModuleInDir` (Lake/Config/Glob.lean `forEachModuleIn`, Lean/Util/Path.lean), follows a directory link and validates no name
# (`Name.mkSimple` of the file name's stem); the definition's walk until round 6 followed no directory link and listed a `.lean` link as a module. On a tree
# of directories and regular files the two walks are one walk, and every tree where they would differ is refused here, before Lake runs. Every entry falls
# under exactly one clause (docs/promise/proof-templates.md, section 1, as the walk states them): a directory is walked; a regular file whose name ends in
# `.lean` is a module when each component of its path is ASCII letters, digits and underscores, the first not a digit, and a refusal of the whole suite
# otherwise (the line names the path: `is no module name: …`); any other regular file is data; a name that holds a newline is a refusal whatever the
# entry's kind (the lists are lines); every entry of another kind is a refusal of the whole suite. Each refusal is in the walk itself, on which every reader
# stops before it proceeds (M8-T5r: the name rule was `lean_modules`'s own until then, so `suite_files` and `suite_data`, and `scripts/proof-models.sh
# --check` run alone, passed a tree that `make proofs` stopped on at its first line). The rule is judged in the C locale, so "letters" is ASCII whatever the
# caller's locale. Nothing of a link's target is read.

# _lean_kind <find %y letter>: the words of the refusal for an entry that is neither a directory nor a regular file.
_lean_kind() {
  case "$1" in
    l) echo "a symbolic link" ;;
    s) echo "a socket" ;;
    p) echo "a named pipe" ;;
    b) echo "a block device" ;;
    c) echo "a character device" ;;
    d) echo "a directory" ;;
    f) echo "a regular file" ;;
    *) echo "an entry of kind '$1'" ;;
  esac
}

# _lean_module_path <path>: status 0 when the regular file <path> (relative to the root, `lean/…/X.lean`) names a module: without `lean/` and `.lean`, each
# component is ASCII letters, digits and underscores, its first character not a digit. Judged in the C locale (a range of letters is ASCII there).
_lean_module_path() {
  local LC_ALL=C m="${1#lean/}"
  m="${m%.lean}"
  case "$m" in
    "" | *[!A-Za-z0-9_/]* | /* | */ | *//* | [0-9]* | */[0-9]*) return 1 ;;
  esac
  return 0
}

# _lean_walk <root> <Lib>: every entry of the library, "<kind> <path>" one per line (unsorted), the kind being find's %y of the entry itself (-P: a link is `l`,
# whatever it points to); status 1 with one line on stderr for the first refused entry (in LC_ALL=C order of the path) when the tree holds an entry of a kind
# the suite does not admit, a name with a newline, a regular `.lean` file whose path is no module name, or a directory that cannot be read. A root that is no
# directory, or a library with no file and no directory, has no entry (status 0).
_lean_walk() {
  local LC_ALL=C root="$1" lib="$2" p rec kind path why cur first="" firstwhy="" nomodule
  nomodule="is no module name: a component is ASCII letters, digits and underscores, first not a digit; Lake would build it under a «…» name"
  [ -d "$root" ] || return 0
  for p in "lean/$lib.lean" "lean/$lib"; do
    ( cd "$root" && { [ -e "$p" ] || [ -L "$p" ]; } ) || continue
    while IFS= read -r -d '' rec || [ -n "$rec" ]; do
      why=""
      case "$rec" in
        rc=0) continue ;;
        rc=*) cur="$p"; why="cannot be read: find reported an error (above)" ;;
        *) kind="${rec%% *}"; path="${rec#* }"; cur="$path"
           if [[ "$path" == *$'\n'* ]]; then why="has a newline in its name"
           elif [ "$kind" = f ] || [ "$kind" = d ]; then
             # the two top entries have a kind of their own: the root module is a file, the library's directory is a directory
             if [ "$path" = "lean/$lib.lean" ] && [ "$kind" = d ]; then why="is a directory: the root module is a regular file"
             elif [ "$path" = "lean/$lib" ] && [ "$kind" = f ]; then why="is a regular file: the library's directory is a directory"
             elif [ "$kind" = f ] && [[ "$path" == *.lean ]] && ! _lean_module_path "$path"; then why="$nomodule"
             else printf '%s %s\n' "$kind" "$path"; continue; fi
           else why="is $(_lean_kind "$kind"): the suite admits directories and regular files only"; fi ;;
      esac
      if [ -z "$first" ] || [[ "$cur" < "$first" ]]; then first="$cur"; firstwhy="$why"; fi
    done < <(cd "$root" && find -P "$p" -printf '%y %p\0'; printf 'rc=%s' "$?")
  done
  [ -z "$first" ] && return 0
  case "$first" in *[[:cntrl:]]*) first="$(printf '%q' "$first")" ;; esac
  printf 'proof-suite: %s %s\n' "$first" "$firstwhy" >&2
  return 1
}

# lean_files <root> <Lib>: the paths (relative to <root>) of the files of the library, sorted; status 1 on a refusal of the walk (above).
lean_files() {
  local walk
  walk="$(_lean_walk "$1" "$2")" || return 1
  printf '%s\n' "$walk" | awk '/^f .*\.lean$/ { print substr($0, 3) }' | LC_ALL=C sort
}

SUITE_LIB=ProofRegression   # the library of lean/lakefile.toml whose glob is "ProofRegression.*"
suite_files() { lean_files "$1" "$SUITE_LIB"; }

# suite_data <root>: the files beside the suite's Lean files that a check reads, a model's SOURCE (the goldens it names) under lean/ProofRegression/Models/;
# not Lean files, so no module of the suite, but part of what the suite is for the key of the gate and for scripts/proof-models.sh. The same walk, so the
# same refusal: only a regular file is data.
suite_data() {
  local walk
  walk="$(_lean_walk "$1" "$SUITE_LIB")" || return 1
  printf '%s\n' "$walk" | awk '/^f .*\/SOURCE$/ { print substr($0, 3) }' | LC_ALL=C sort
}

# lean_modules <root> <Lib>: the files of lean_files as module names. It refuses nothing of its own: the walk has refused every path that is no module name.
lean_modules() {
  local f m files
  files="$(lean_files "$1" "$2")" || return 1   # the walk's refusal (above) is this function's, not an empty list
  while IFS= read -r f; do
    [ -n "$f" ] || continue
    m="${f#lean/}"; m="${m%.lean}"
    printf '%s\n' "${m//\//.}"
  done <<< "$files"
  return 0
}

suite_modules() { lean_modules "$1" "$SUITE_LIB"; }

# Generated Tv products intentionally contain an ordinary theorem and the achates_tv tactic, outside the hand-written source vocabulary. They are omitted
# only after proof-models --check establishes their exact bytes. A Tv.lean without a sibling SOURCE remains hand-written input and is scanned.
suite_scan_files() {
  local root="$1" f dir files
  files="$(suite_files "$root")" || return 1
  while IFS= read -r f; do
    [ -n "$f" ] || continue
    dir="${f%/*}"
    if [[ "$f" == lean/ProofRegression/Models/*/Tv.lean ]] && [ -f "$root/$dir/SOURCE" ]; then continue; fi
    printf '%s\n' "$f"
  done <<< "$files"
}

suite_scan_modules() {
  local f m files
  files="$(suite_scan_files "$1")" || return 1
  while IFS= read -r f; do
    [ -n "$f" ] || continue
    m="${f#lean/}"; m="${m%.lean}"; printf '%s\n' "${m//\//.}"
  done <<< "$files"
}

# stale_products <root>: every Lean module product whose source is absent, relative to <root>. Lake puts the module path before one of these suffixes.
# Aggregates under build/lib and executables under build/bin are not module products. Leaving an old .olean can make the listing import a module nobody
# built from the current tree; leaving generated C can make a later link reuse code whose source is gone.
stale_products() {
  local root="$1" base p rel mod src
  for base in "$root/lean/.lake/build/lib/lean" "$root/lean/.lake/build/ir"; do
    [ -d "$base" ] || continue
    while IFS= read -r -d '' p; do
      rel="${p#"$base/"}"; mod=""
      case "$rel" in
        *.c.o.export.hash) mod="${rel%.c.o.export.hash}" ;; *.c.o.export.trace) mod="${rel%.c.o.export.trace}" ;;
        *.c.o.export) mod="${rel%.c.o.export}" ;;
        *.olean.hash) mod="${rel%.olean.hash}" ;; *.ilean.hash) mod="${rel%.ilean.hash}" ;;
        *.setup.json) mod="${rel%.setup.json}" ;; *.c.hash) mod="${rel%.c.hash}" ;;
        *.olean) mod="${rel%.olean}" ;; *.ilean) mod="${rel%.ilean}" ;; *.trace) mod="${rel%.trace}" ;; *.c) mod="${rel%.c}" ;;
      esac
      [ -n "$mod" ] || continue
      src="$root/lean/$mod.lean"
      [ -f "$src" ] || printf '%s\n' "${p#"$root/"}"
    done < <(LC_ALL=C find -P "$base" -type f -print0)
  done | LC_ALL=C sort
}

proof_suite_self_test() {
  local here fails=0 work out
  here="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
  mkdir -p "$here/build"
  work="$(mktemp -d "$here/build/proof-suite-self-test.XXXXXX")" || { echo "proof-suite self-test: no scratch directory" >&2; return 2; }
  # shellcheck disable=SC2064
  trap "rm -rf '$work'" RETURN
  chk() { # chk <name> <want> <got>
    [ "$2" = "$3" ] || { printf 'proof-suite self-test FAIL: %s\nwanted:\n%s\ngot:\n%s\n' "$1" "$2" "$3" >&2; fails=$((fails + 1)); }
  }
  chk "a root without lean/ has no file" "" "$(suite_files "$work")"
  mkdir -p "$work/lean/ProofRegression/Models/java/x/Gcd" "$work/lean/ProofRegression/Sub" "$work/lean/AchatesProof/Models" "$work/lean/Other"
  : > "$work/lean/ProofRegression/Models/java/x/Gcd/Funs.lean"; : > "$work/lean/ProofRegression/Models/java/x/Gcd/Ir.lean"
  : > "$work/lean/ProofRegression/Models/java/x/Gcd/Tv.lean"; : > "$work/lean/ProofRegression/Models/java/x/Gcd/SOURCE"
  : > "$work/lean/ProofRegression/Zed.lean"; : > "$work/lean/ProofRegression/Sub/Deep.lean"; : > "$work/lean/ProofRegression/Alpha.lean"
  : > "$work/lean/AchatesProof/A.lean"; : > "$work/lean/AchatesProof/Models/B.lean"; : > "$work/lean/Other/C.lean"; : > "$work/lean/Other.lean"
  chk "no root file: the directory's files, Models/ included, sorted, no SOURCE" \
    "lean/ProofRegression/Alpha.lean
lean/ProofRegression/Models/java/x/Gcd/Funs.lean
lean/ProofRegression/Models/java/x/Gcd/Ir.lean
lean/ProofRegression/Models/java/x/Gcd/Tv.lean
lean/ProofRegression/Sub/Deep.lean
lean/ProofRegression/Zed.lean" "$(suite_files "$work")"
  chk "suite_data: the SOURCE of a model, and no Lean file" "lean/ProofRegression/Models/java/x/Gcd/SOURCE" "$(suite_data "$work")"
  : > "$work/lean/ProofRegression.lean"
  chk "the root is a file of the suite, first" "lean/ProofRegression.lean" "$(suite_files "$work" | head -1)"
  chk "the modules, in the order of the files, the root among them" \
    "ProofRegression
ProofRegression.Alpha
ProofRegression.Models.java.x.Gcd.Funs
ProofRegression.Models.java.x.Gcd.Ir
ProofRegression.Models.java.x.Gcd.Tv
ProofRegression.Sub.Deep
ProofRegression.Zed" "$(suite_modules "$work")"
  chk "the scan omits only a generated model Tv after the model check" \
    "ProofRegression
ProofRegression.Alpha
ProofRegression.Models.java.x.Gcd.Funs
ProofRegression.Models.java.x.Gcd.Ir
ProofRegression.Sub.Deep
ProofRegression.Zed" "$(suite_scan_modules "$work")"
  : > "$work/lean/ProofRegression/Models/HandTv.lean"
  chk "a Tv file with no sibling SOURCE remains hand-written scan input" "ProofRegression.Models.HandTv" "$(suite_scan_modules "$work" | grep HandTv)"
  chk "the library rule: the root and every file under the directory, nothing else" \
    "AchatesProof.A
AchatesProof.Models.B" "$(lean_modules "$work" AchatesProof)"
  chk "a library with a root file" "Other
Other.C" "$(lean_modules "$work" Other)"
  : > "$work/lean/AchatesProof.lean"
  chk "the library's root is its first module" "AchatesProof" "$(lean_modules "$work" AchatesProof | head -1)"
  mkdir -p "$work/lean/.lake/build/lib/lean/ProofRegression/Models/java/x/Gcd" "$work/lean/.lake/build/ir/ProofRegression/Models/java/x/Gcd" \
    "$work/lean/.lake/build/lib/lean/ProofRegression" "$work/lean/.lake/build/ir/ProofRegression"
  : > "$work/lean/.lake/build/lib/lean/ProofRegression/Models/java/x/Gcd/Ir.olean"
  : > "$work/lean/.lake/build/ir/ProofRegression/Models/java/x/Gcd/Tv.c"
  chk "products whose sources remain are not stale" "" "$(stale_products "$work")"
  : > "$work/lean/.lake/build/lib/lean/ProofRegression/Gone.olean"
  : > "$work/lean/.lake/build/lib/lean/ProofRegression/Gone.ilean.hash"
  : > "$work/lean/.lake/build/ir/ProofRegression/Gone.c"
  : > "$work/lean/.lake/build/ir/ProofRegression/Gone.c.o.export.trace"
  chk "every stale module product is named" \
    "lean/.lake/build/ir/ProofRegression/Gone.c
lean/.lake/build/ir/ProofRegression/Gone.c.o.export.trace
lean/.lake/build/lib/lean/ProofRegression/Gone.ilean.hash
lean/.lake/build/lib/lean/ProofRegression/Gone.olean" "$(stale_products "$work")"
  # THE WALK BY KIND (M8-T5o; decision "M8-T5b", round 7, item 63): every entry that is neither a directory nor a regular file is a refusal made by the
  # definition itself, whatever the link points to, and each of the four functions fails on it with the same first line on stderr and nothing on stdout.
  local P ok_files ok_mods refuse_all want fn kind_words rc nm
  mkplant() { # mkplant <name>: a root <work>/<name> holding the admitted tree of the tests above plus an outside file; its path in P
    P="$work/$1"
    mkdir -p "$P/lean/ProofRegression/Models/java/x/Gcd" "$P/lean/ProofRegression/Sub" "$P/lean/AchatesProof" "$P/lean/Other" "$P/outside"
    : > "$P/lean/ProofRegression.lean"; : > "$P/lean/ProofRegression/Alpha.lean"; : > "$P/lean/ProofRegression/Sub/Deep.lean"
    : > "$P/lean/ProofRegression/Models/java/x/Gcd/Funs.lean"; : > "$P/lean/ProofRegression/Models/java/x/Gcd/SOURCE"
    : > "$P/lean/AchatesProof.lean"; : > "$P/lean/AchatesProof/A.lean"; : > "$P/lean/Other.lean"; : > "$P/lean/Other/C.lean"; : > "$P/outside/Out.lean"
  }
  refused_by() { # refused_by <name> <root> <want line> <function> [<Lib>]: <function> <root> [<Lib>] exits 1, with the line first on stderr and nothing on stdout
    local name="$1" r="$2" line="$3" f="$4" o rc
    o="$("$f" "$r" ${5:+"$5"} 2> "$work/walk.err")"; rc=$?
    chk "$name: $f" "1 $line" "$rc $(head -1 "$work/walk.err")"
    chk "$name: $f prints no partial list" "" "$o"
  }
  refused_all() { # refused_all <name> <root> <want line>: the four functions, the library's by its glob as well
    refused_by "$1" "$2" "$3" suite_files; refused_by "$1" "$2" "$3" suite_modules; refused_by "$1" "$2" "$3" suite_data
    refused_by "$1" "$2" "$3" lean_modules ProofRegression
  }
  mkplant ok
  ok_files="$(suite_files "$P")"
  chk "the admitted tree of the walk's tests: files" "lean/ProofRegression.lean
lean/ProofRegression/Alpha.lean
lean/ProofRegression/Models/java/x/Gcd/Funs.lean
lean/ProofRegression/Sub/Deep.lean" "$ok_files"
  chk "the admitted tree: data" "lean/ProofRegression/Models/java/x/Gcd/SOURCE" "$(suite_data "$P")"
  ok_mods="$(suite_modules "$P")"
  want="proof-suite: lean/ProofRegression/Linked is a symbolic link: the suite admits directories and regular files only"
  mkplant dirlink; ln -s ../Other "$P/lean/ProofRegression/Linked"
  refused_all "a directory link" "$P" "$want"
  mkplant dirlink-deep; ln -s ../../../../Other "$P/lean/ProofRegression/Models/java/x/Gcd/Linked"
  refused_all "a directory link under Models/" "$P" "proof-suite: lean/ProofRegression/Models/java/x/Gcd/Linked is a symbolic link: the suite admits directories and regular files only"
  mkplant filelink; ln -s "$P/outside/Out.lean" "$P/lean/ProofRegression/Ext.lean"
  refused_all "a .lean link to a file outside the tree" "$P" "proof-suite: lean/ProofRegression/Ext.lean is a symbolic link: the suite admits directories and regular files only"
  mkplant inlink; ln -s Alpha.lean "$P/lean/ProofRegression/Alias.lean"
  refused_all "a .lean link to a file inside the tree" "$P" "proof-suite: lean/ProofRegression/Alias.lean is a symbolic link: the suite admits directories and regular files only"
  mkplant dangling; ln -s /nonexistent/Gone.lean "$P/lean/ProofRegression/Dangling.lean"
  refused_all "a dangling link named X.lean" "$P" "proof-suite: lean/ProofRegression/Dangling.lean is a symbolic link: the suite admits directories and regular files only"
  mkplant datalink; ln -s Alpha.lean "$P/lean/ProofRegression/Models/java/x/Gcd/Notes"
  refused_all "a link whose name is no .lean (data, and a link all the same)" "$P" "proof-suite: lean/ProofRegression/Models/java/x/Gcd/Notes is a symbolic link: the suite admits directories and regular files only"
  mkplant sourcelink; rm "$P/lean/ProofRegression/Models/java/x/Gcd/SOURCE"; ln -s ../../../../../../outside/Out.lean "$P/lean/ProofRegression/Models/java/x/Gcd/SOURCE"
  refused_all "a SOURCE that is a link" "$P" "proof-suite: lean/ProofRegression/Models/java/x/Gcd/SOURCE is a symbolic link: the suite admits directories and regular files only"
  mkplant rootlink; rm "$P/lean/ProofRegression.lean"; ln -s Other.lean "$P/lean/ProofRegression.lean"
  refused_all "a link as the root file" "$P" "proof-suite: lean/ProofRegression.lean is a symbolic link: the suite admits directories and regular files only"
  mkplant libdirlink; rm -r "$P/lean/ProofRegression"; ln -s Other "$P/lean/ProofRegression"
  refused_all "a link as the library directory" "$P" "proof-suite: lean/ProofRegression is a symbolic link: the suite admits directories and regular files only"
  mkplant libdirlink-dangling; rm -r "$P/lean/ProofRegression"; ln -s /nonexistent "$P/lean/ProofRegression"
  refused_all "a dangling link as the library directory" "$P" "proof-suite: lean/ProofRegression is a symbolic link: the suite admits directories and regular files only"
  mkplant libdirlink-lib; ln -s ../Other "$P/lean/AchatesProof/Linked"
  refused_by "a directory link in the library" "$P" "proof-suite: lean/AchatesProof/Linked is a symbolic link: the suite admits directories and regular files only" lean_modules AchatesProof
  refused_by "a directory link in the library" "$P" "proof-suite: lean/AchatesProof/Linked is a symbolic link: the suite admits directories and regular files only" lean_files AchatesProof
  chk "a link in the library leaves the suite's walk alone" "$ok_mods" "$(suite_modules "$P")"
  mkplant rootdir; rm "$P/lean/ProofRegression.lean"; mkdir "$P/lean/ProofRegression.lean"
  refused_all "the root file is a directory" "$P" "proof-suite: lean/ProofRegression.lean is a directory: the root module is a regular file"
  mkplant libdirfile; rm -r "$P/lean/ProofRegression"; : > "$P/lean/ProofRegression"
  refused_all "the library's directory is a regular file" "$P" "proof-suite: lean/ProofRegression is a regular file: the library's directory is a directory"
  mkplant newline; : > "$P/lean/ProofRegression/$(printf 'x\ny')"
  refused_all "a name with a newline" "$P" "proof-suite: \$'lean/ProofRegression/x\\ny' has a newline in its name"
  # THE NAME RULE IN THE WALK (M8-T5r; decision "M8-T5b", round 9, item 90): a regular .lean file whose path is no module name is a refusal made by the walk
  # itself, so the four functions fail on it alike, with the line naming the path (the reviewer's O2 of round 8: suite_files and suite_data passed
  # `Foo-Bar.lean` while suite_modules stopped, and `scripts/proof-models.sh --check` run alone passed the tree). Lake would build each of these under a
  # `«…»` name, or, for the dotted one, as the module of another file.
  nm="is no module name: a component is ASCII letters, digits and underscores, first not a digit; Lake would build it under a «…» name"
  local nmf nmk=0
  for nmf in 'Foo-Bar.lean' '1A.lean' 'Δ.lean' 'É.lean' 'A.B.lean' '.lean' 'sp ace.lean' 'bad-dir/Ok.lean' '9dir/Ok.lean' 'Sub/9.lean' \
             'Models/java/x/Gcd/Bad-Name.lean'; do
    nmk=$((nmk + 1)); mkplant "nomodule-$nmk"; mkdir -p "$(dirname "$P/lean/ProofRegression/$nmf")"; : > "$P/lean/ProofRegression/$nmf"
    refused_all "a .lean file that is no module name ($nmf)" "$P" "proof-suite: lean/ProofRegression/$nmf $nm"
  done
  mkplant nomodule-lib; : > "$P/lean/AchatesProof/Foo-Bar.lean"
  refused_by "a file of the library AchatesProof that is no module name" "$P" "proof-suite: lean/AchatesProof/Foo-Bar.lean $nm" lean_modules AchatesProof
  refused_by "a file of the library AchatesProof that is no module name" "$P" "proof-suite: lean/AchatesProof/Foo-Bar.lean $nm" lean_files AchatesProof
  chk "a bad name in the library leaves the suite's walk alone" "$ok_mods" "$(suite_modules "$P")"
  mkplant nomodule-root
  chk "the root file is a module name" "ProofRegression" "$(suite_modules "$P" | head -1)"
  mkplant nomodule-data; : > "$P/lean/ProofRegression/Models/java/x/Gcd/Foo-Bar"; : > "$P/lean/ProofRegression/Models/java/x/Gcd/Foo-Bar.txt"; : > "$P/lean/ProofRegression/Models/java/x/Gcd/9.lean.bak"
  chk "a file that is no .lean file is data, whatever its name: the files are the admitted tree's" "$ok_files" "$(suite_files "$P")"
  chk "a file that is no .lean file is data: the modules are the admitted tree's" "$ok_mods" "$(suite_modules "$P")"
  chk "a file that is no .lean file is data: only a SOURCE is listed" "lean/ProofRegression/Models/java/x/Gcd/SOURCE" "$(suite_data "$P")"
  mkplant nomodule-dir; mkdir "$P/lean/ProofRegression/bad-dir" "$P/lean/ProofRegression/9dir"
  chk "a directory whose name is no module name, with no .lean file in it, is walked and admitted" "$ok_files" "$(suite_files "$P")"
  mkplant nomodule-first; : > "$P/lean/ProofRegression/Foo-Bar.lean"; ln -s ../Other "$P/lean/ProofRegression/Zed"
  refused_all "two refusals, a bad name and a link: the first by path" "$P" "proof-suite: lean/ProofRegression/Foo-Bar.lean $nm"
  mkplant nomodule-first2; : > "$P/lean/ProofRegression/Foo-Bar.lean"; ln -s ../Other "$P/lean/ProofRegression/Alink"
  refused_all "two refusals, a link and a bad name: the first by path" "$P" "proof-suite: lean/ProofRegression/Alink is a symbolic link: the suite admits directories and regular files only"
  mkplant nomodule-newline; : > "$P/lean/ProofRegression/$(printf 'x\ny.lean')"
  refused_all "a .lean name with a newline is the newline's refusal" "$P" "proof-suite: \$'lean/ProofRegression/x\\ny.lean' has a newline in its name"
  mkplant nomodule-locale; : > "$P/lean/ProofRegression/Ñ.lean"
  for fn in C.utf8 en_US.utf8; do   # "letters" is ASCII whatever the caller's locale
    out="$(LC_ALL=$fn suite_files "$P" 2>&1 > /dev/null; echo "rc=$?")"
    chk "a letter outside ASCII is no letter, whatever the caller's locale ($fn)" "proof-suite: lean/ProofRegression/Ñ.lean $nm
rc=1" "$out"
  done
  mkplant twice; ln -s ../Other "$P/lean/ProofRegression/Zed"; ln -s ../Other "$P/lean/ProofRegression/Alink"
  refused_all "two links: the first by path, whatever the order of the directory" "$P" "proof-suite: lean/ProofRegression/Alink is a symbolic link: the suite admits directories and regular files only"
  if command -v mkfifo > /dev/null 2>&1; then
    mkplant fifo; mkfifo "$P/lean/ProofRegression/Pipe"
    refused_all "a named pipe" "$P" "proof-suite: lean/ProofRegression/Pipe is a named pipe: the suite admits directories and regular files only"
    mkplant fifo-lean; mkfifo "$P/lean/ProofRegression/Pipe.lean"
    refused_all "a named pipe named X.lean" "$P" "proof-suite: lean/ProofRegression/Pipe.lean is a named pipe: the suite admits directories and regular files only"
  else echo "proof-suite self-test: no mkfifo here: the named-pipe plants are not run" >&2; fi
  if [ "$(id -u)" != 0 ]; then   # a directory that cannot be read is no empty one
    mkplant unreadable; chmod 000 "$P/lean/ProofRegression/Sub"
    out="$(suite_files "$P" 2>&1 > /dev/null)"; rc=$?
    chmod 755 "$P/lean/ProofRegression/Sub"
    chk "a directory that cannot be read is a refusal, named" "1 proof-suite: lean/ProofRegression cannot be read: find reported an error (above)" "$rc $(printf '%s\n' "$out" | tail -1)"
  fi
  chk "a root that is no directory has no entry, and no refusal" "0" "$(suite_files "$work/nope" > /dev/null 2>&1; echo $?)"
  chk "the admitted tree is unchanged by all of the above" "$ok_files" "$(suite_files "$work/ok")"
  # Lake's words: the checkout's lakefile names both libraries by the glob the rule above stands for.
  local lib
  for lib in AchatesProof ProofRegression; do
    awk -v lib="$lib" '$0 == "name = \"" lib "\"" { f = 1; next } /^\[\[/ { f = 0 } f && $0 == "globs = [\"" lib ".*\"]" { ok = 1 } END { exit ok ? 0 : 1 }' "$here/lean/lakefile.toml" \
      || { echo "proof-suite self-test FAIL: lean/lakefile.toml does not name $lib with the glob \"$lib.*\"" >&2; fails=$((fails + 1)); }
  done
  if [ "$fails" = 0 ]; then echo "proof-suite self-test: ok"; return 0; fi
  echo "proof-suite self-test: $fails failed" >&2; return 1
}

if [ "${BASH_SOURCE[0]}" = "$0" ]; then
  case "${1:-}" in
    --self-test) proof_suite_self_test; exit $? ;;
    *) echo "usage: . scripts/proof-suite.sh   (sourced)  |  scripts/proof-suite.sh --self-test" >&2; exit 2 ;;
  esac
fi
