#!/usr/bin/env bash
# scripts/lake.sh (M8-T5p; decision "M8-T5b", round 8, items 73 and 83; docs/notes/m8-t5b-binding.md, "The routes and the key (round 8)"): the one way
# Lake runs on a checkout.
#
#   scripts/lake.sh [--root DIR] [-C PKG] <lake arguments>   check the checkout DIR, then `exec env -C PKG lake <lake arguments>`
#                                                            (a start of the statement lister: `exec env -C DIR/lean lake env env -C PKG …`, see `lister_start`)
#   scripts/lake.sh [--root DIR] --check                     the check alone: exit 0 (silent) or 1 (one line on stderr), nothing run
#   scripts/lake.sh [--root DIR] --census                     no `lake` or `lean` command in the listed forms in the tracked files of DIR outside this script; in the record trees none before the check line (a lint, below)
#   scripts/lake.sh --self-test                               plants under build/, each refused or admitted as below
# DIR defaults to the checkout this script lives in, PKG to DIR/lean; `lake` is resolved on PATH (so that a self-test's stand-in sees the call). `-C` names
# a generated package (build/fixtures-lean/<p>, whose lakefile.toml requires DIR/lean by path: Lake reads the checkout's configuration there too).
#
# WHY. Lake reads the build's configuration and runs it: `lean/lakefile.lean` is read before `lean/lakefile.toml` and is Lean code that runs at the start of
# any subcommand but `--version`; the options of the toml (`leanOptions`, `moreLeancArgs`, `plugins`, `dynlibs`, `precompileModules`, ...) reach the command
# line of every file Lean elaborates; and Lake skips the build of a module whose `.trace` and `.olean` match the inputs' hash, so a tracked pair under
# `lean/.lake` would put a module in the listing that nobody built. Round 7 guarded `make proofs` only; the other routes (the tiers' first build, the
# versions key, the generated packages, the scan, the plant builders) ran Lake on the same files with no guard (the second opinion's F1). The rule is one way
# outside the record trees (docs/, plan/ and tests/fixtures/review/, which the census below lints): every Lake command of the files the census reads outside
# them (every tracked file but *.md and the data kinds) is a call of this script, and every Lean command of them except the direct starts described in
# docs/promise/proof-templates.md section 1: scripts/gate-probe.sh's `"$lean"`, the workers of scripts/scan_sources.lean,
# AchatesProof.TvCheck.Stages.runStage and AchatesProof.TvCheck.ReplaySelfTest.compile. The probe runs the toolchain's `lean` by its absolute path, with an
# empty environment, on the probe's own file; the other three are starts of the running binary (IO.appPath) by a Lean program that a call of this script
# started. That section states the environment of each. This script checks the
# three things below by `lstat` BEFORE
# Lake starts, and the tiers' first step is `--check`, so a refusal runs nothing else of the tier. The shell trees call it by its path; the Java code builds the call in one place,
# `achates.verify.LakeRoute` (frontend/verify: `<root>/scripts/lake.sh --root <root> -C <dir> <arguments>`; the mutation runner, which is compiled without a
# class path, carries the same line in `RunCatalog.lakeRoute`, pinned equal by a test); the Gradle convention plugin calls it for the `achates.lean.version` input
# (M8-T5s; decision "M8-T5b", round 9, item 96). elan's proxies `lake` and `lean` read `lean-toolchain` before Lake or Lean
# starts (measured: a toolchain that does not exist makes `lake --version` fail with `no such release`, or download it on a networked host), which is why even
# `--version` goes through this script.
#
# THE CHECK, in this order; each refusal is one line `lake: REFUSED, <reason>` on stderr and exit 1, before any other process starts (`cmp` and `git` are
# the check's own). The tests are `test -L` before `-e` and `-f` (lstat: a link is never followed; a dangling link is an entry):
#   (a) DIR/lean is a directory and no link (a link would leave the key's walk at the link), and DIR/lean/lakefile.lean has no entry of any kind
#       (`[ ! -e ] && [ ! -L ]`: a file, a directory, a link, a dangling link), because Lake would read it before lean/lakefile.toml;
#   (b) for f in lakefile.toml, lake-manifest.json, lean-toolchain: DIR/lean/$f is a regular file and no link, DIR/lean/AchatesProof/BuildConfig/$f is a
#       regular file and no link, and `cmp -s` finds them equal (the copies are main's three files, a trusted path under review: M8-T5n);
#   (c) when `git -C DIR rev-parse --is-inside-work-tree` prints `true`: `git -C DIR ls-files --full-name -- lean/.lake` prints nothing (a tracked link named
#       lean/.lake is a line too). Lake's build directory is never the checkout's content. A DIR that is no repository has nothing tracked.
#
# THE CENSUS. `--census` reads every tracked regular file of DIR (`git ls-files`, then `-f`) but every *.md (prose), and refuses, exit 1, the first line, as `<file>:<line>: <rule>: <text>`, that the
# rule of the file's kind refuses in the file's tree, outside this file (decision "M8-T5b", round 11, items 107 to 116). Two scopes:
#   record trees  docs/, plan/ and tests/fixtures/review/: the programs that a reader runs by hand (the reviewers' sets and their tools, the notes' measurements, the runs' scripts).
#                 A direct start (below) is admitted there only in a file whose first command is the check line of its kind (THE CHECK LINE), and refused otherwise, the refusal
#                 naming the start's line and the first command's line. Whoever runs the file: the check cannot know that, and the claim does not rest on it.
#                 The rule for the record trees is a lint for the forms below: it establishes nothing of a program run by hand from those trees (a form outside the list passes it: a path to the binary, an assembled command, a function that replaces a command, a tree the caller names), and the package claims nothing of one (docs/promise/proof-templates.md, section 1; decision "M8-T5b", round 12).
#   elsewhere     the code trees, and the fixtures, goldens, pins and cases that the tools read and the harness compiles and runs (tests/fixtures/ otherwise, conformance/cases/):
#                 a direct start is refused. One route, a call of this script.
# A DIRECT START is a line that names lake or lean as the program of a process, in the forms of the file's kind (by file name; a name without an extension, a leading dot
# included, by its first line, which must be `#!`). A file that reaches Lake only through a call of this script (scripts/lake.sh itself, bin/achates, Gradle, `make`, the
# emitter's helper) holds no direct start: the script checks the tree it names before Lake starts there, on every route, and no rule over words finds those routes.
#   shell     `.sh`, `.bash`, `Makefile`, `gradlew`, and a file whose `#!` line names `sh`, `bash` or `dash` (past `env` and its options): the command-position rule.
#             Command position is read per line, after a comment (first non-blank character `#`) is dropped, a markdown fence of three backquotes is dropped and a
#             `case` pattern list is masked: the line is cut at `;`, `&`, `|`, `(` and a backquote (so after `&&`, `||`, `$(`, `` ` ``, and as the first word of a bash
#             array literal `=(…)`), and the first word of each piece is read past the wrappers `env` (its options, `-C <dir>`, `-u <name>`, `NAME=value`), `exec`,
#             `nice`, `nohup`, `time`, `setsid`, `sudo`, `xargs`, `timeout <n>`, `flock <file>`, a `NAME=value` prefix and the keywords `if`, `then`, `do`, `else`,
#             `elif`, `while`, `until`, `!`, `{`; for `bash -c`, `sh -c` the first word of the script. The word is `lake` or `lean`, quoted or with a path
#             (`/cache/elan/bin/lake`), or a variable named `lake`, `lean`, `lake_*`, `lean_*` (a variable that holds the word is caught where it is used as a command).
#   python    `.py`, and a file whose `#!` line names python. Record trees: a quoted `lake` or `lean`, in either quote, alone or as the first word of a quoted shell line, that opens
#             a list literal (a `[` not directly after a name, `)` or `]`) or is the first argument of a call of a name ending in `run`, `call`, `check_call`, `check_output`, `Popen`,
#             `spawn` or `exec`; `x['lean']`, `e.get('lean')`, `('lean', 'x')` and `os.path.join(root, "lean")` name a key or a path and pass. Elsewhere: the quoted rule.
#   lean      `.lean`. Record trees: `cmd := "lake"` or `cmd := "lean"`, or a quoted one opening a `[` or `#[` list. Elsewhere: the quoted rule.
#   literal   `.java`, `.kt`, `.kts`, `.gradle`, and `.patch`, `.diff` outside the record trees (mutation/patches/ are applied by the harness): of every "…" literal of a line (escapes
#             honoured), in any position, a refusal is (a) the literal `lake`; (b) a literal ending in `bin/lake` or `bin/lean`; (c) the literal after a `"-c"` literal, read as a
#             shell line by the shell rule (`sh -c`, `bash -c`); (d) the literal `lean` directly after `ProcessBuilder(`, `commandLine(` or `.command(` (past a `List.of(` or
#             `Arrays.asList(`): the forms that name a program first. `resolve("lean")` and "/x/lean" (a directory), `List.of("ir", "lean")` and `List.of("lean", "ir.json")` (a kind,
#             a subcommand), a text such as "lake build failed" and the route "scripts/lake.sh" pass; a character literal opens no string; a comment without a literal passes.
#   quoted    `.go`, `.rb`, `.pl`, `.js`, `.ts`, `.c`, `.cc`, `.cpp`, `.rs`, a file whose `#!` line names another interpreter, and `.py`, `.lean` outside the record trees: a line that holds
#             the quoted word `"lake"` or `"lean"` (an argument vector) is a refusal.
#   data      every other kind (`.json`, `.toml`, `.txt`, `.tsv`, `.xml`, `.properties`, `.case`, `.asm`, `.ir`, `.log`, `.ndjson`, `.csv`, a file without `#!`, ...), `.patch` and `.diff` in the
#             record trees (a draft or a record that no tool of the tree applies), and every *.md, is not read: it runs nothing (frontend/cli/src/test/resources/achates/cli/lake-reports/
#             round4-record.txt holds `"lake"` in a record of old code).
# THE CHECK LINE, by kind, alone on its line (blanks around it are the only other text):
#   shell     bash "$R/scripts/lake.sh" --root "$R" --check || exit 1       R one variable name, written the same twice (`$R` or `${R}`)
#   Python    subprocess.run(["bash", os.path.join(E, "scripts/lake.sh"), "--root", E, "--check"]).returncode == 0 or sys.exit(1)       at the margin; E one expression, written the
#             same twice, with no quote character in it (`sys.argv[1]`, `os.getcwd()`, `os.path.dirname(os.path.dirname(os.path.abspath(__file__)))`)
# A Java, Kotlin, Gradle, Lean or other file of the record trees has no first line a check can own: a direct start in it is refused there too, and it starts Lake or Lean through this
# script (`scripts/lake.sh --root <the checkout> -C <the package> <arguments>`). A file with no direct start may carry the line; the census reads nothing into it.
# THE FIRST COMMAND. Shell: every line before the check line is read as above, but cut into commands by their syntax (a quoted string, a `${…}` and a substitution `$(…)` or `` `…` `` stay
# in their word; the commands inside a substitution are commands of their own; the `&` of a redirection cuts nothing), and the first word of each command, past the wrappers, is one of:
# the keywords `if then else elif fi while until do done for in case esac select function`; the builtins `[ [[ test : true false shift set shopt umask export readonly declare local unset
# typeset exit return break continue echo printf`; the path words `cd pwd dirname basename readlink realpath`; an assignment (`NAME=`, `NAME+=`, `NAME[…]=`); a function definition `NAME()`
# (its body under the same rule) or a call of a function defined above; a closing `}`, `]]`, `]`, `;;` or `)`. Any other word (`trap`, `mktemp`, `cp`, `git`, `source`, `.`, `java`,
# `python3`, `bash` but in the check line itself, ...) is a command: the file's first command. The check line must be at the top level (no `if`, loop, `case`, function or group open
# at it; the census counts them). Python: every line before the check line is blank, a comment, the `#!` line, an `import` or a `from ... import` (an import runs a module's top level,
# which is under the same rule in its own file); a `def`, an assignment or a docstring comes after the line.
# A start after the check line is admitted by its position: what it runs is not read and not claimed (docs/promise/proof-templates.md, sections 1 and 5: the record trees' rule is a lint, and a program run by hand there is no evidence of the package).
# The refusal of a record-tree start is the start's line plus `[record tree: the file's first command is line <n>: <its text>; ...]`.
# The ok line's first clause, "no lake or lean command in the code trees outside scripts/lake.sh", means no direct start in the listed forms in the code trees outside this script and its allowed entries, and no more (a start no form reads, the scan's workers for one, is outside its words); its count is the files of the record trees that have a direct start in the listed forms and carry the check line as their first command ("check first" in the ok line means that and no more).
# The allowed entries, by name and reason: scripts/gate-probe.sh runs `"$lean"`, the toolchain's absolute path (`readonly lean=/cache/elan/toolchains/…/bin/lean`): the
# probe measures the host's speed, with an empty environment, no elan and no read of the checkout; mutation/GateListing.java line `if(w.getFirst().equals("make") ||
# w.getFirst().equals("env") && w.contains("lake")) return "L";` reads a gate listing's words and runs nothing; frontend/diff's CutIdentityTest line
# `Path lake = Files.writeString(bin.resolve("lake"), "#!/bin/bash\n"` names the file of a stand-in `lake` on a PATH the test sets. Each is allowed in its file and refused in
# any other. The census is a tripwire for the forms above, not a proof: a form outside them (a command built from parts, a program started from data, a language
# not listed) is the reviewer's to find (docs/promise/proof-templates.md, section 5).
set -uo pipefail
here="$(cd "${BASH_SOURCE[0]%/*}/.." && pwd && echo x)"; here="${here%$'\n'x}"

usage() { echo "lake: usage: scripts/lake.sh [--root DIR] [-C PKG] <lake arguments> | [--root DIR] --check | [--root DIR] --census | --self-test" >&2; exit 2; }
refuse() { echo "lake: REFUSED, $*" >&2; }

root=""; pkg=""
while [ $# -gt 0 ]; do
  case "$1" in
    --root) [ $# -ge 2 ] || usage; root="$2"; shift 2 ;;
    -C)     [ $# -ge 2 ] || usage; pkg="$2"; shift 2 ;;
    *)      break ;;
  esac
done
mode=lake
case "${1:-}" in
  --check|--census|--self-test) mode="${1#--}"; shift; [ $# = 0 ] || usage ;;
esac
if [ -z "$root" ]; then root="$here"
else [ -d "$root" ] || { echo "lake: usage: --root $root is not a directory" >&2; exit 2; }; root="$(cd "$root" && pwd && echo x)"; root="${root%$'\n'x}"   # `$(…)` strips a trailing newline of the name: keep it
fi
[ -n "$pkg" ] || pkg="$root/lean"

# preflight: the check above; returns 1 after one line on stderr.
preflight() {
  local l="$root/lean" f c first
  if [ -L "$l" ] || [ ! -d "$l" ]; then refuse "lean is not a directory (or is a link): the checkout has no lean/ to build"; return 1; fi
  if [ -L "$l/lakefile.lean" ] || [ -e "$l/lakefile.lean" ]; then
    refuse "lean/lakefile.lean exists (a file, a directory or a link, a dangling one too): Lake would read it before lean/lakefile.toml"; return 1
  fi
  for f in lakefile.toml lake-manifest.json lean-toolchain; do
    c="lean/AchatesProof/BuildConfig/$f"
    if [ -L "$l/$f" ]; then refuse "lean/$f is a link, not a regular file (test -L)"; return 1; fi
    if [ ! -f "$l/$f" ]; then refuse "lean/$f is not a regular file (test -f)"; return 1; fi
    if [ -L "$root/$c" ]; then refuse "$c, the copy of lean/$f, is a link, not a regular file (test -L)"; return 1; fi
    if [ ! -f "$root/$c" ]; then refuse "$c, the copy of lean/$f, is not a regular file (test -f)"; return 1; fi
    if ! cmp -s "$l/$f" "$root/$c"; then refuse "lean/$f differs from its copy $c (cmp -s)"; return 1; fi
  done
  if [ "$(git -C "$root" rev-parse --is-inside-work-tree 2> /dev/null)" = true ]; then
    first="$(git -C "$root" ls-files --full-name -- lean/.lake 2> /dev/null | sed -n 1p)" \
      || { refuse "git ls-files failed on lean/.lake"; return 1; }
    if [ -n "$first" ]; then
      refuse "lean/.lake is tracked by git ($first): Lake's build directory is never the checkout's content (a tracked .trace and .olean that match the inputs' hash make Lake skip the build)"; return 1
    fi
  fi
}

# The statement lister (scripts/check_statements.lean) imports Lean and the checkout library in its own header, with extensions and with initializers
# run, before any check of its own (decision "M12-T7", round 4, items 25 (1) and 30 (c); M12-T7i, docs/notes/m12-t7i.md). Lean gives a module the
# first search-path entry that holds the module's root, a directory `<root>` or a file `<root>.olean` (pinned Lean/Util/Path.lean, `findWithExt`,
# 61 to 65), and puts its own `lib/lean` after every `LEAN_PATH` entry (98 to 110); Lake's `PATH` puts the package's `.lake/build/bin` before the
# toolchain's `bin` and its `LD_LIBRARY_PATH` holds the package's `.lake/build/lib`. So, at every start of the lister (the deep worker's `-C <package>`, `make proofs`, scripts/check-proof-statements.sh), every
# root that the pinned toolchain's library or the checkout library's build holds is taken from that library, never from an input build (the
# package's `.lake/build/lib/lean`) or an inherited `LEAN_PATH` entry, by these, all before the program starts:
#   (1) the program is the pinned toolchain's `lean`, by the absolute path that the checkout's Lake reports (`LEAN`, `lake env` run in DIR/lean),
#       and the toolchain's library is the one that binary prints (`--print-libdir`): its own built-in search path; and Lake is started in DIR/lean
#       for every start of the lister, the package's directory given to the program by `env -C`, so no word of the start is looked up on a `PATH`
#       that holds the package's `.lake/build/bin`, the program's process loads no library from the package's `.lake/build/lib`, and the
#       package's `lean-toolchain` and configuration are not read at the start;
#   (2) the roots are listed from the two directories (lib_roots), never from a list of names; a root that both hold is refused (the checkout's
#       build would win it from the toolchain);
#   (3) an input build or inherited entry that holds such a root, as an entry `<root>` of any kind (a file, a directory, a link, a dangling link)
#       or `<root>.olean`, is refused; an entry that is one of the two libraries (`-ef`) is not an input and is not repeated;
#   (4) the program's `LEAN_PATH` is the checkout library's build, the toolchain's library, the input build, then the inherited entries, each
#       absolute (a relative entry is the caller's) and without `:`, so both libraries come before every input as well;
#   (5) the program's own imports, as that `lean` resolves them with that path (`--deps`: the header read, no module imported), are files of the
#       two libraries (an input never supplies a root of the header that the checkout's build lacks).
# Every check after the start (the four program imports, then each input module judged by the real `.olean` Lean resolved, before the import with
# extensions) is the program's own (scripts/check_statements.lean, `checkProgramImports`, `inertInputPreflight`).
lib_roots() {   # lib_roots <dir> <array name>: the roots <dir> holds by Lean's rule (findWithExt): a directory, or a file <root>.olean (links followed)
  local -n lib_roots_out="$2"; local e n
  lib_roots_out=()
  for e in "$1"/* "$1"/.[!.]* "$1"/..?*; do
    n="${e##*/}"
    if [ -d "$e" ]; then lib_roots_out+=("$n")
    elif [[ "$n" == ?*.olean ]] && [ -e "$e" ]; then lib_roots_out+=("${n%.olean}")
    fi
  done
}
holds_root() { [ -e "$1/$2" ] || [ -L "$1/$2" ] || [ -e "$1/$2.olean" ] || [ -L "$1/$2.olean" ]; }   # holds_root <entry> <root>: lstat, any kind
lister_start() {
  local -a args=("$@") paths=() env_paths=() toolchain_roots=() checkout_roots=()
  local i script_path="" checkout_build="$root/lean/.lake/build/lib/lean" pkg_dir="$pkg" input_build lake_env lean_bin toolchain_lib
  for ((i = 0; i + 1 < ${#args[@]}; i++)); do
    if [ "${args[$i]}" = --run ] && [[ "${args[$((i + 1))]}" == */scripts/check_statements.lean ]]; then
      script_path="${args[$((i + 1))]}"; break
    fi
  done
  [ -n "$script_path" ] || return 1
  if [ -d "$pkg_dir" ]; then pkg_dir="$(CDPATH='' cd -- "$pkg_dir" && pwd && echo x)"; pkg_dir="${pkg_dir%$'\n'x}"; fi
  input_build="$pkg_dir/.lake/build/lib/lean"
  [ -d "$checkout_build" ] || { refuse "the statement lister's checkout library build is absent: $checkout_build"; return 2; }
  if [ "${args[0]:-}" != env ] || [ "${args[1]:-}" != lean ]; then
    refuse "the statement lister is not started as 'lake env lean --run'"; return 2
  fi
  # (1) the pinned toolchain: its `lean` as the checkout's Lake reports it, and that binary's own library
  lake_env="$(env -C "$root/lean" lake env 2> /dev/null)" || { refuse "the checkout's Lake did not report its environment (lake env in $root/lean)"; return 2; }
  lean_bin="$(sed -n 's/^LEAN=//p' <<< "$lake_env" | sed -n 1p)"
  if [[ "$lean_bin" != /* ]] || [ ! -f "$lean_bin" ] || [ ! -x "$lean_bin" ]; then
    refuse "the checkout's Lake reports no executable lean by an absolute path (LEAN=$lean_bin)"; return 2
  fi
  toolchain_lib="$("$lean_bin" --print-libdir 2> /dev/null)" || { refuse "$lean_bin --print-libdir failed"; return 2; }
  if [[ "$toolchain_lib" != /* ]] || [ ! -d "$toolchain_lib" ]; then refuse "the toolchain's library is not a directory: $toolchain_lib"; return 2; fi
  # (2) the roots of both libraries, from their directories
  lib_roots "$toolchain_lib" toolchain_roots; lib_roots "$checkout_build" checkout_roots
  [ "${#toolchain_roots[@]}" -gt 0 ] || { refuse "the toolchain's library $toolchain_lib holds no module root"; return 2; }
  local r
  for r in "${checkout_roots[@]}"; do
    if holds_root "$toolchain_lib" "$r"; then
      refuse "the checkout library build $checkout_build holds $r, a module root of the toolchain's library $toolchain_lib, before the statement lister starts"; return 2
    fi
  done
  # (3) the inputs: the package's build and the inherited entries, each as the program will read it
  [ "$input_build" -ef "$checkout_build" ] || [ "$input_build" = "$checkout_build" ] || paths+=("$input_build")
  if [ -n "${LEAN_PATH:-}" ]; then
    local old_ifs="$IFS" p
    IFS=: read -r -a env_paths <<< "$LEAN_PATH"; IFS="$old_ifs"
    for p in "${env_paths[@]}"; do
      [ -n "$p" ] || continue
      if [ -d "$p" ]; then p="$(CDPATH='' cd -- "$p" && pwd && echo x)"; p="${p%$'\n'x}"
      elif [[ "$p" != /* ]]; then p="$PWD/$p"
      fi
      paths+=("$p")
    done
  fi
  local path ordered="$checkout_build:$toolchain_lib"
  for path in "$checkout_build" "$toolchain_lib" "${paths[@]}"; do
    if [[ "$path" == *:* ]]; then refuse "the statement lister's search-path entry $path holds ':', the separator"; return 2; fi
  done
  for path in "${paths[@]}"; do
    { [ "$path" -ef "$checkout_build" ] || [ "$path" -ef "$toolchain_lib" ]; } && continue
    for r in "${toolchain_roots[@]}"; do
      if holds_root "$path" "$r"; then
        refuse "input build $path holds the reserved module root $r (a root of the toolchain's library $toolchain_lib) before the statement lister starts"; return 2
      fi
    done
    for r in "${checkout_roots[@]}"; do
      if holds_root "$path" "$r"; then
        refuse "input build $path holds the reserved module root $r (a root of the checkout library build $checkout_build) before the statement lister starts"; return 2
      fi
    done
    ordered="$ordered:$path"   # (4)
  done
  # (5) the program's own imports, resolved by that lean on that path
  local deps line real tl_real cb_real
  tl_real="$(realpath -e -- "$toolchain_lib")" && cb_real="$(realpath -e -- "$checkout_build")" || { refuse "realpath failed on the two libraries"; return 2; }
  deps="$(env -C "$pkg_dir" env "LEAN_PATH=$ordered" "$lean_bin" --deps "$script_path" 2>&1)" \
    || { refuse "the statement lister's imports do not resolve on its search path: $(sed -n 1p <<< "$deps")"; return 2; }
  [ -n "$deps" ] || { refuse "$lean_bin --deps printed no import of $script_path"; return 2; }
  while IFS= read -r line; do
    real="$(realpath -e -- "$line" 2> /dev/null)" || { refuse "the statement lister's import $line does not exist"; return 2; }
    case "$real" in
      "$tl_real"/*|"$cb_real"/*) ;;
      *) refuse "the statement lister's import $line is not a file of the toolchain's library or the checkout library build"; return 2 ;;
    esac
  done <<< "$deps"
  LISTER_ARGS=(env env -C "$pkg_dir" "LEAN_PATH=$ordered" "ACHATES_LISTING_CHECKOUT=$root" "$lean_bin" "${args[@]:2}")
  return 0
}

# census: see THE CENSUS above. The program reads the files named on its command line, relative to the checkout (the file names it treats specially are
# relative: scripts/lake.sh, scripts/gate-probe.sh). It prints `<file>:<line>: <text>` of the first refused line and exits 1.
read -r -d '' census_awk <<'AWK'
function strip(t) { sub(/^["']+/, "", t); sub(/["';)}]+$/, "", t); return t }
function base(t) { sub(/^.*\//, "", t); return t }
# pieces(s, out): the pieces of the code of one line, cut at ; & | ( ) and a backquote outside quotes, at $( and a backquote inside double quotes, and at the end of
# a comment's start; a single-quoted string is one piece of text and a substitution inside a double-quoted string is code. Returns their number.
function pieces(s, out,   n, i, c, cur, len, top, d, st) {
  n = 0; cur = ""; len = length(s); d = 1; st[1] = "c"
  for (i = 1; i <= len; i++) {
    c = substr(s, i, 1); top = st[d]
    if (top == "s") { cur = cur c; if (c == "'") d--; continue }
    if (c == "\\") { cur = cur c substr(s, i + 1, 1); i++; continue }
    if (top == "d") {
      if (c == "\"") { cur = cur c; d--; continue }
      if (c == "$" && substr(s, i + 1, 1) == "(") { out[++n] = cur; cur = ""; st[++d] = "u"; i++; continue }
      if (c == "`") { out[++n] = cur; cur = ""; continue }
      cur = cur c; continue
    }
    if (c == "#" && (i == 1 || substr(s, i - 1, 1) ~ /[ \t;&|(]/)) break
    if (c == "'") { cur = cur c; st[++d] = "s"; continue }
    if (c == "\"") { cur = cur c; st[++d] = "d"; continue }
    if (c == "$" && substr(s, i + 1, 1) == "(") { out[++n] = cur; cur = ""; st[++d] = "u"; i++; continue }
    if (c == "(") { out[++n] = cur; cur = ""; st[++d] = "p"; continue }
    if (c == ")") { out[++n] = cur; cur = ""; if (d > 1 && (top == "u" || top == "p")) d--; continue }
    if (c ~ /[;&|`]/) { out[++n] = cur; cur = ""; continue }
    cur = cur c
  }
  out[++n] = cur
  return n
}
# The first word of one piece, past the wrappers; "" when there is none. For `bash -c 'SCRIPT'` it sets INNER to the script and returns "".
function first_word(s,   n, t, i, w, k, cv) {
  n = split(s, t, /[ \t]+/); i = 1
  while (i <= n) {
    w = t[i]
    if (w == "") { i++; continue }
    if (w ~ /^[A-Za-z_][A-Za-z0-9_]*=/) { i++; continue }
    if (w ~ /^(if|then|do|else|elif|while|until|!|\{)$/) { i++; continue }
    k = base(w)
    if (k ~ /^(exec|nohup|time|setsid|sudo|command|nice|env|xargs|timeout|flock)$/) {
      i++; cv = 0
      while (i <= n) {
        w = t[i]
        if (w == "") { i++; continue }
        if (k == "env" && w ~ /^[A-Za-z_][A-Za-z0-9_]*=/) { i++; continue }
        if (w ~ /^-/) {
          if (k == "command" && w ~ /^-[vV]$/) cv = 1
          if (k == "env" && w ~ /^(-C|-u|--chdir|--unset)$/) i++
          else if (w == "-n" && (k == "nice" || k == "xargs")) i++
          else if (w ~ /^-[PIsdEaL]$/ && k == "xargs") i++
          else if (w ~ /^-[sk]$/ && k == "timeout") i++
          else if (w ~ /^-[wE]$/ && k == "flock") i++
          else if (w ~ /^-[ug]$/ && k == "sudo") i++
          i++; continue
        }
        break
      }
      if (cv) return ""                                        # `command -v lake` asks, it does not run
      if ((k == "timeout" || k == "flock") && i <= n) i++      # the duration; the lock file
      continue
    }
    if (k ~ /^(bash|sh|dash)$/) {                              # bash -c 'SCRIPT': the script is code of its own
      if (match(s, /[ \t]-c[ \t]+'[^']*'/) || match(s, /[ \t]-c[ \t]+"[^"]*"/)) {
        INNER = substr(s, RSTART, RLENGTH); sub(/^[ \t]-c[ \t]+["']/, "", INNER); sub(/["']$/, "", INNER)
        return ""
      }
      return w
    }
    return w
  }
  return ""
}
# "word:lake", "word:lean", "var:lake", "var:lean" (and var:lake_…) when the word is lake or lean as a command: bare, quoted, with a path, or a variable of that name.
function is_cmd(w,   b, v) {
  b = strip(w)
  if (b ~ /^\$\{?[A-Za-z_][A-Za-z0-9_]*/) {
    v = b; sub(/^\$\{?/, "", v); sub(/[^A-Za-z0-9_].*$/, "", v); v = tolower(v)
    return (v == "lake" || v == "lean" || v ~ /^(lake|lean)_/) ? "var:" v : ""
  }
  b = base(b)
  return (b == "lake" || b == "lean") ? "word:" b : ""
}
# scan(line): the first command of the line (and of the scripts of its `bash -c`) that is lake or lean, as is_cmd gives it; "" when none.
function scan(line,   qh, qt, n, i, w, h, Q, P) {
  qh = 1; qt = 1; Q[1] = line
  while (qh <= qt) {
    n = pieces(Q[qh++], P)
    for (i = 1; i <= n; i++) {
      INNER = ""
      w = first_word(P[i])
      if (INNER != "") { Q[++qt] = INNER; continue }
      if (w == "") continue
      h = is_cmd(w); if (h != "") return h
    }
  }
  return ""
}
# interpreter(first): the program a `#!` line names, past `env` and its options; "" when none.
function interpreter(first,   n, t, i, w) {
  sub(/^#![ \t]*/, "", first)
  n = split(first, t, /[ \t]+/)
  w = base(t[1])
  if (w == "env") {
    for (i = 2; i <= n; i++) {
      if (t[i] == "" || t[i] ~ /^-/ || t[i] ~ /^[A-Za-z_][A-Za-z0-9_]*=/) continue
      return base(t[i])
    }
    return ""
  }
  return w
}
# kind_of(name, first): "shell", "python", "lean", "literal", "patch", "quoted" or "data" (not read), by the file's name and, for a name without an extension, by its
# first line. A Python file is a `.py` or a `#!` line naming python; python and lean become "quoted" and patch "literal" outside the record trees (FNR == 1 below).
function kind_of(name, first,   b, w) {
  b = base(name)
  if (b ~ /\.(sh|bash)$/ || b == "Makefile" || b == "gradlew") return "shell"
  if (b ~ /\.(java|kt|kts|gradle)$/) return "literal"
  if (b ~ /\.(patch|diff)$/) return "patch"
  if (b ~ /\.py$/) return "python"
  if (b ~ /\.lean$/) return "lean"
  if (b ~ /\.(go|rb|pl|js|ts|c|cc|cpp|rs)$/) return "quoted"
  if (b ~ /^[^.]+$/ || b ~ /^\.[^.]+$/) {
    if (first !~ /^#!/) return "data"
    w = interpreter(first)
    if (w == "sh" || w == "bash" || w == "dash") return "shell"
    return (w ~ /^python/) ? "python" : "quoted"
  }
  return "data"
}
function unesc(c) { return (c == "n" || c == "t" || c == "r") ? " " : c }
# lits(s, L, B): the "…" literals of one line, escapes honoured, in any position: L[i] is the text of the i-th (its escapes resolved), B[i] the text of the line
# before its opening quote. A character literal ('"', '\"', '\u0022') opens nothing; a stray apostrophe is nothing. Returns their number.
function lits(s, L, B,   n, i, c, len, cur, from) {
  n = 0; len = length(s); i = 1
  while (i <= len) {
    c = substr(s, i, 1)
    if (c == "'") {
      if (substr(s, i, 3) ~ /^'[^\\']'$/) i += 3
      else if (substr(s, i, 4) ~ /^'\\.'$/) i += 4
      else if (substr(s, i, 8) ~ /^'\\u[0-9a-fA-F][0-9a-fA-F][0-9a-fA-F][0-9a-fA-F]'$/) i += 8
      else i++
      continue
    }
    if (c == "\"") {
      from = i; cur = ""; i++
      while (i <= len) {
        c = substr(s, i, 1)
        if (c == "\\") { cur = cur unesc(substr(s, i + 1, 1)); i += 2; continue }
        if (c == "\"") break
        cur = cur c; i++
      }
      n++; L[n] = cur; B[n] = substr(s, 1, from - 1)
      i++; continue
    }
    i++
  }
  return n
}
# literal_hit(line): the rule that refuses one line of a Java, Kotlin, Gradle, patch or diff file, as `rule: the literal`; "" when none. Of every "…" literal:
# (a) the literal `lake`; (b) a literal ending in `bin/lake` or `bin/lean`; (c) the literal after a `"-c"` literal, read as a shell line by the shell rule;
# (d) the literal `lean` directly after `ProcessBuilder(`, `commandLine(` or `.command(` (past a `List.of(` or `Arrays.asList(`): the forms that name a program first.
function literal_hit(line,   n, i, L, B, t, h) {
  n = lits(line, L, B)
  for (i = 1; i <= n; i++) {
    t = L[i]
    if (t == "lake") return "literal (a) the word lake: \"" t "\""
    if (t ~ /bin\/(lake|lean)$/) return "literal (b) a path ending in bin/lake or bin/lean: \"" t "\""
    if (i > 1 && L[i - 1] == "-c") {
      INNER = ""; h = scan(t)
      if (h != "") return "literal (c) a shell line after -c that runs " h ": \"" t "\""
    }
    if (t == "lean" && B[i] ~ /(ProcessBuilder\(|commandLine\(|\.command\()[ \t]*((List\.of|Arrays\.asList)\()?[ \t]*$/) return "literal (d) lean as the program: \"" t "\""
  }
  return ""
}
# The allowed entries of the literal rule, by file and line: two readers that run nothing (a gate listing's words; the file name of a stand-in lake on a PATH
# that a test sets). Any other line of those files, and the same line in another file, is refused.
function allowed(file, line) {
  if (file == "mutation/GateListing.java" && line ~ /^[ \t]*if\(w\.getFirst\(\)\.equals\("make"\) \|\| w\.getFirst\(\)\.equals\("env"\) && w\.contains\("lake"\)\) return "L";[ \t]*$/) return 1
  if (file == "frontend/diff/src/test/java/achates/diff/CutIdentityTest.java" && line ~ /^[ \t]*Path lake = Files\.writeString\(bin\.resolve\("lake"\), "#!\/bin\/bash\\n"[ \t]*$/) return 1
  return 0
}
# ---- THE RECORD TREES (docs/, plan/, tests/fixtures/review/): the forms of the record trees' kinds, and the guard. Everywhere else a direct start is refused.
# pylits(s, L, B): the '…' and "…" literals of one line of Python, escapes honoured, up to a comment: L[i] its text, B[i] the text of the line before its opening quote
# (a string prefix such as r, b, f or u included). Returns their number. A triple quote is read as an empty string and a string: the line is not a program.
function pylits(s, L, B,   n, i, c, q, len, cur, from) {
  n = 0; len = length(s); i = 1
  while (i <= len) {
    c = substr(s, i, 1)
    if (c == "#") break
    if (c == "\"" || c == "'") {
      q = c; from = i; cur = ""; i++
      while (i <= len) {
        c = substr(s, i, 1)
        if (c == "\\") { cur = cur substr(s, i + 1, 1); i += 2; continue }
        if (c == q) break
        cur = cur c; i++
      }
      n++; L[n] = cur; B[n] = substr(s, 1, from - 1)
    }
    i++
  }
  return n
}
# list_open(b): 1 when the text b before a quoted string ends in the opening of a list literal: `[` (after blanks) not directly after a name, `)` or `]` (that is an
# index), or `#[` (Lean's array literal, `hash` true); the string prefix letters of Python (r, b, f, u) are dropped first.
function list_open(b, hash,   t, p) {
  t = b
  if (match(t, /[rRbBfFuU][rRbBfFuU]?$/) && (RSTART == 1 || substr(t, RSTART - 1, 1) !~ /[A-Za-z0-9_]/)) t = substr(t, 1, RSTART - 1)
  sub(/[ \t]+$/, "", t)
  if (t !~ /\[$/) return 0
  if (hash && t ~ /#\[$/) return 1
  p = (length(t) >= 2) ? substr(t, length(t) - 1, 1) : ""
  return (p !~ /[A-Za-z0-9_)\]]/)
}
# call_open(b): 1 when the text b before a quoted string ends in `NAME(` with NAME ending in run, call, check_call, check_output, Popen, spawn or exec: the string is the
# first argument of a call that names a program first.
function call_open(b,   t) {
  t = b
  if (match(t, /[rRbBfFuU][rRbBfFuU]?$/) && (RSTART == 1 || substr(t, RSTART - 1, 1) !~ /[A-Za-z0-9_]/)) t = substr(t, 1, RSTART - 1)
  sub(/[ \t]+$/, "", t)
  if (t !~ /\($/) return 0
  t = substr(t, 1, length(t) - 1); sub(/[ \t]+$/, "", t)
  return (t ~ /(run|call|check_call|check_output|Popen|spawn|exec)$/)
}
# py_hit(line): "word:lake" or "word:lean" when a quoted lake or lean of the line (alone, or the first word of a quoted shell line) opens a list literal or is the first
# argument of a call of a name the forms list; "" when none. x['lean'], e.get('lean'), ('lean', 'x') and os.path.join(root, "lean") are no start.
function py_hit(line,   n, i, L, B, t, w) {
  n = pylits(line, L, B)
  for (i = 1; i <= n; i++) {
    t = L[i]
    if (t !~ /^(lake|lean)([ \t]|$)/) continue
    w = t; sub(/[ \t].*$/, "", w)
    if (list_open(B[i], 0) || call_open(B[i])) return "word:" w
  }
  return ""
}
# lean_code(s): the line of Lean code without its `--` comment (a `--` inside a string is none).
function lean_code(s,   i, c, len, ins) {
  len = length(s); ins = 0
  for (i = 1; i <= len; i++) {
    c = substr(s, i, 1)
    if (ins) { if (c == "\\") i++; else if (c == "\"") ins = 0; continue }
    if (c == "\"") { ins = 1; continue }
    if (c == "-" && substr(s, i + 1, 1) == "-") return substr(s, 1, i - 1)
  }
  return s
}
# lean_hit(line): the same for a Lean line: `cmd := "lake"` or `cmd := "lean"`, or a quoted lake or lean that opens a `[` or `#[` list; "" when none.
function lean_hit(line,   n, i, L, B) {
  line = lean_code(line)
  n = lits(line, L, B)
  for (i = 1; i <= n; i++) {
    if (L[i] != "lake" && L[i] != "lean") continue
    if (B[i] ~ /cmd[ \t]*:=[ \t]*$/ || list_open(B[i], 1)) return "word:" L[i]
  }
  return ""
}
# shell_check(l): 1 when the line is the check line of a shell file: `bash "$R/scripts/lake.sh" --root "$R" --check || exit 1`, R one variable name written the same
# twice (`$R` or `${R}`), nothing else on the line but blanks.
function shell_check(l,   a, b, c, i, j, v, w) {
  sub(/^[ \t]+/, "", l); sub(/[ \t]+$/, "", l)
  a = "bash \""; b = "/scripts/lake.sh\" --root \""; c = "\" --check || exit 1"
  if (substr(l, 1, length(a)) != a) return 0
  l = substr(l, length(a) + 1)
  i = index(l, b); if (i == 0) return 0
  v = substr(l, 1, i - 1); l = substr(l, i + length(b))
  j = index(l, c); if (j == 0) return 0
  w = substr(l, 1, j - 1)
  if (substr(l, j + length(c)) != "") return 0
  return (v == w && (v ~ /^\$[A-Za-z_][A-Za-z0-9_]*$/ || v ~ /^\$\{[A-Za-z_][A-Za-z0-9_]*\}$/))
}
# py_check(l): 1 when the line is the check line of a Python file, at the margin: `subprocess.run(["bash", os.path.join(E, "scripts/lake.sh"), "--root", E, "--check"]).returncode == 0 or sys.exit(1)`,
# E one expression written the same twice, with no quote character in it.
function py_check(l,   a, b, c, m, i, e, f) {
  sub(/[ \t]+$/, "", l)
  a = "subprocess.run([\"bash\", os.path.join("; b = ", \"scripts/lake.sh\"), \"--root\", "; c = ", \"--check\"]).returncode == 0 or sys.exit(1)"
  if (substr(l, 1, length(a)) != a) return 0
  if (length(l) < length(a) + length(c) || substr(l, length(l) - length(c) + 1) != c) return 0
  m = substr(l, length(a) + 1, length(l) - length(a) - length(c))
  i = index(m, b); if (i == 0) return 0
  e = substr(m, 1, i - 1); f = substr(m, i + length(b))
  return (e != "" && e == f && e !~ /["']/)
}
# The commands of a shell line, for the first-command rule: cmds(s) fills CMD[1..NC] (returned) with the text of each command, words kept whole (the blanks of a quoted
# string or of ${…} become \001; a substitution $(…) or `…` stands in its word as $S and its commands are commands of their own). A command ends at ; & | (a redirection's
# & is none), a subshell's ( and ) are commands of their own ("(" and ")"), and NAME() is one command. The text after a closed substitution continues its word.
function emit_cmd(cur) { sub(/^[ \t]+/, "", cur); sub(/[ \t]+$/, "", cur); if (cur != "") CMD[++NC] = cur }
function rd_sq(   i, r) {
  i = index(substr(S, P + 1), "'")
  if (i == 0) { r = substr(S, P); P = LEN + 1 } else { r = substr(S, P, i + 1); P += i + 1 }
  gsub(/[ \t]/, "\001", r)
  return r
}
function rd_arith(   dep, c) {
  P += 3; dep = 2
  while (P <= LEN && dep > 0) {
    c = substr(S, P, 1)
    if (c == "$" && substr(S, P + 1, 1) == "(" && substr(S, P + 2, 1) != "(") { P += 2; rd_list(")"); continue }
    if (c == "(") dep++; else if (c == ")") dep--
    P++
  }
  return "$A"
}
function rd_brace(   r, c, n1, dep) {
  r = "${"; P += 2; dep = 1
  while (P <= LEN) {
    c = substr(S, P, 1)
    if (c == "\\") { r = r c substr(S, P + 1, 1); P += 2; continue }
    if (c == "'") { r = r rd_sq(); continue }
    if (c == "\"") { r = r rd_dq(); continue }
    if (c == "$") {
      n1 = substr(S, P + 1, 1)
      if (n1 == "(") { if (substr(S, P + 2, 1) == "(") r = r rd_arith(); else { P += 2; rd_list(")"); r = r "$S" } continue }
      if (n1 == "{") { r = r "${"; P += 2; dep++; continue }
    }
    if (c == "`") { P++; rd_list("`"); r = r "$S"; continue }
    if (c == "}") { r = r c; P++; if (--dep == 0) break; continue }
    if (c == " " || c == "\t") c = "\001"
    r = r c; P++
  }
  return r
}
function rd_dq(   r, c, n1) {
  r = "\""; P++
  while (P <= LEN) {
    c = substr(S, P, 1)
    if (c == "\"") { r = r c; P++; break }
    if (c == "\\") { r = r c substr(S, P + 1, 1); P += 2; continue }
    if (c == "$") {
      n1 = substr(S, P + 1, 1)
      if (n1 == "(") { if (substr(S, P + 2, 1) == "(") r = r rd_arith(); else { P += 2; rd_list(")"); r = r "$S" } continue }
      if (n1 == "{") { r = r rd_brace(); continue }
    }
    if (c == "`") { P++; rd_list("`"); r = r "$S"; continue }
    if (c == " " || c == "\t") c = "\001"
    r = r c; P++
  }
  return r
}
function rd_list(term,   cur, c, n1, pd, rest) {
  cur = ""; pd = 0
  while (P <= LEN) {
    c = substr(S, P, 1)
    if (term == "`" && c == "`") { P++; emit_cmd(cur); return }
    if (term == ")" && c == ")" && pd == 0) { P++; emit_cmd(cur); return }
    if (c == "\\") { cur = cur c substr(S, P + 1, 1); P += 2; continue }
    if (c == "'") { cur = cur rd_sq(); continue }
    if (c == "\"") { cur = cur rd_dq(); continue }
    if (c == "$") {
      n1 = substr(S, P + 1, 1)
      if (n1 == "(") { if (substr(S, P + 2, 1) == "(") cur = cur rd_arith(); else { P += 2; rd_list(")"); cur = cur "$S" } continue }
      if (n1 == "{") { cur = cur rd_brace(); continue }
      cur = cur c; P++; continue
    }
    if (c == "`") { P++; rd_list("`"); cur = cur "$S"; continue }
    if (c == "#" && (cur == "" || cur ~ /[ \t]$/)) { P = LEN + 1; break }
    if (c == ";" || c == "|") { emit_cmd(cur); cur = ""; P++; continue }
    if (c == "&") {
      if (substr(S, P - 1, 1) ~ /[<>]/ || substr(S, P + 1, 1) == ">") { cur = cur c; P++; continue }
      emit_cmd(cur); cur = ""; P++; continue
    }
    if (c == "(") {
      rest = substr(S, P + 1)
      if (cur ~ /^[ \t]*[A-Za-z_][A-Za-z0-9_]*[ \t]*$/ && match(rest, /^[ \t]*\)/)) {
        sub(/^[ \t]+/, "", cur); sub(/[ \t]+$/, "", cur); emit_cmd(cur "()"); cur = ""; P += 1 + RLENGTH; continue
      }
      emit_cmd(cur); cur = ""; CMD[++NC] = "("; pd++; P++; continue
    }
    if (c == ")") { emit_cmd(cur); cur = ""; CMD[++NC] = ")"; if (pd > 0) pd--; P++; continue }
    cur = cur c; P++
  }
  emit_cmd(cur)
}
function cmds(s) { S = s; LEN = length(s); P = 1; NC = 0; delete CMD; rd_list(""); return NC }
function isassign(w) { return w ~ /^[A-Za-z_][A-Za-z0-9_]*(\[[^]]*\])?\+?=/ }
# prelude_word(u): 1 when the word u, as the first word of a command, starts nothing: a keyword, a builtin, a path word, a closing word, or a function the file defined above.
function prelude_word(u) {
  if (u ~ /^(if|then|else|elif|fi|while|until|do|done|for|in|case|esac|select|function)$/) return 1
  if (u ~ /^(\[|\[\[|test|:|true|false|shift|set|shopt|umask|export|readonly|declare|local|unset|typeset|exit|return|break|continue|echo|printf)$/) return 1
  if (u ~ /^(cd|pwd|dirname|basename|readlink|realpath)$/) return 1
  if (u ~ /^(\}|\]\]|\]|;;|\)|\()$/) return 1
  return (u in FN)
}
# classify(c): "" when the command c starts nothing the rule lets through, else its first word (past the wrappers). Keeps the depth of the compound commands that are open
# (if, while, until, for, case, select, { and ( against fi, done, esac, } and )) and registers the functions defined (NAME() and `function NAME`).
function classify(c,   n, t, i, w, u, rest, j) {
  n = split(c, t, /[ \t]+/); i = 1
  while (i <= n) {
    w = t[i]
    if (w ~ /^(if|while|until|\{)$/) { depth++; i++; continue }
    if (w ~ /^(then|do|else|elif|!)$/ || isassign(w)) { i++; continue }
    break
  }
  if (i > n) return ""
  w = t[i]
  if (w ~ /^[A-Za-z_][A-Za-z0-9_]*\(\)$/ && i == n) { u = w; sub(/\(\)$/, "", u); FN[u] = 1; return "" }
  if (w ~ /^(for|case|select)$/) { depth++; return "" }
  if (w == "function") {                                         # function NAME { body: the body after the brace is a command of its own
    if (i < n) FN[t[i + 1]] = 1
    if (i + 2 <= n && t[i + 2] == "{") { depth++; rest = ""; for (j = i + 3; j <= n; j++) rest = rest (rest == "" ? "" : " ") t[j]; return (rest == "") ? "" : classify(rest) }
    return ""
  }
  if (w ~ /^(fi|done|esac|\}|\))$/) { if (depth > 0) depth--; return "" }
  if (w == "(") { depth++; return "" }
  u = w; gsub(/["']/, "", u)
  if (iswrapper(base(u))) {
    rest = t[i]; for (j = i + 1; j <= n; j++) rest = rest " " t[j]
    INNER = ""; w = first_word(rest)
    if (INNER != "") return "bash -c"
    if (w == "") return ""
    if (isassign(w)) return ""
    u = w; gsub(/["']/, "", u)
  }
  return prelude_word(u) ? "" : w
}
function iswrapper(k) { return k ~ /^(exec|nohup|time|setsid|sudo|command|nice|env|xargs|timeout|flock)$/ }
# pre_sh(line) and pre_py(line): one line of a shell or Python file of a record tree, before its check line: the check line arms the file when nothing but the prelude came
# before it (shell: the words of prelude_word, an assignment, a function the file defined, at the top level; Python: blank lines, comments, import and from … import);
# any other command is the file's first command, FNR and the line are kept for the refusal.
function pre_sh(line,   l, n, i) {
  if (line ~ /^[ \t]*#/ || line ~ /^[ \t]*$/) return
  if (depth == 0 && shell_check(line)) { armed = 1; return }
  l = line
  gsub(/```/, "", l)
  gsub(/(^|[ \t]in[ \t]|;;[ \t]*)[ \t]*[^ \t;&()`<>]+\)/, ";", l)
  n = cmds(l)
  for (i = 1; i <= n; i++) if (classify(CMD[i]) != "") { tainted = 1; fcl = FNR; fct = line; return }
}
function pre_py(line) {
  if (line ~ /^[ \t]*#/ || line ~ /^[ \t]*$/) return
  if (py_check(line)) { armed = 1; return }
  if (line !~ /;/ && (line ~ /^import[ \t]+[A-Za-z_]/ || line ~ /^from[ \t]+[A-Za-z_.][A-Za-z0-9_.]*[ \t]+import[ \t]/)) return
  tainted = 1; fcl = FNR; fct = line
}
# start(rule, text): a direct start of a file of a kind that has a check line (shell, Python) or none (the rest). Outside the record trees it is refused. In a record tree it is
# admitted when the check line armed the file before it (and counted once per file), refused otherwise with the first command's line.
function start(rule, text) {
  if (!rec) hit(rule, text)
  if (armed) { if (!counted) { counted = 1; nok++ } return }
  if (kind != "shell" && kind != "python") hit(rule, text "  [record tree: a file of this kind has no check line; it starts Lake or Lean through scripts/lake.sh]")
  if (!tainted) { tainted = 1; fcl = FNR; fct = text }
  if (length(fct) > 100) fct = substr(fct, 1, 100) "..."
  hit(rule, text "  [record tree: " (fcl == FNR ? "this line is the file's first command" : "the file's first command is line " fcl ": " fct) "; the check line of its kind does not come first]")
}
function hit(rule, text) { bad = 1; print FILENAME ":" FNR ": " rule ": " text; exit 1 }
FNR == 1 {
  abs_lean = 0; skip = (FILENAME == "scripts/lake.sh"); kind = skip ? "data" : kind_of(FILENAME, $0)
  rec = (FILENAME ~ /^(docs|plan)\// || FILENAME ~ /^tests\/fixtures\/review\//)       # the record trees
  if (kind == "patch") kind = rec ? "data" : "literal"                                   # a draft or a record there; applied by the harness elsewhere
  if (!rec && (kind == "python" || kind == "lean")) kind = "quoted"                      # the code trees keep the coarse quoted rule
  armed = 0; tainted = 0; fcl = 0; fct = ""; depth = 0; counted = 0; delete FN
}
skip || kind == "data" { next }
{
  line = $0
  if (rec && !armed && !tainted) { if (kind == "shell") pre_sh(line); else if (kind == "python") pre_py(line) }
  if (tolower(line) !~ /lake|lean/) next                         # no rule can refuse a line without the word, in any case
  if (FILENAME == "scripts/gate-probe.sh" && line ~ /^readonly lean=\/cache\/elan\/toolchains\/[^ ]*\/bin\/lean$/) abs_lean = 1
  if (kind == "quoted") {                                        # an argument vector of another language: the quoted word
    if (line ~ /["'](lake|lean)["']/) start("quoted word", line)
    next
  }
  if (kind == "literal") {
    r = literal_hit(line)
    if (r != "" && !allowed(FILENAME, line)) start(r, line)
    next
  }
  if (kind == "python") { r = py_hit(line); if (r != "") start("python start " r, line); next }
  if (kind == "lean") { r = lean_hit(line); if (r != "") start("lean start " r, line); next }
  if (line ~ /^[ \t]*#/) next
  gsub(/```/, "", line)
  gsub(/(^|[ \t]in[ \t]|;;[ \t]*)[ \t]*[^ \t;&()`<>]+\)/, ";", line)   # a case pattern list is no command: what follows its `)` is a new piece
  h = scan(line)
  if (h == "") next
  if (FILENAME == "scripts/gate-probe.sh" && h == "var:lean" && abs_lean) next
  start("command position " h, $0)
}
END { if (!bad) print "CHECKED " nok + 0 }
AWK

census() {
  local out hit n
  git -C "$root" rev-parse --is-inside-work-tree > /dev/null 2>&1 || { refuse "the census reads git ls-files and $root is no work tree"; return 1; }
  out="$( cd "$root" && git ls-files -z -- . ':(exclude)*.md' \
            | while IFS= read -r -d '' f; do [ -f "$f" ] && printf '%s\0' "$f"; done \
            | xargs -0 -r awk "$census_awk" 2>&1 )"
  hit="$(printf '%s\n' "$out" | grep -v -e '^CHECKED [0-9][0-9]*$' | sed -n 1p)"   # an awk process prints one line: its first refusal, or `CHECKED <n>`
  if [ -n "$hit" ]; then refuse "a lake or lean command outside scripts/lake.sh: $hit"; return 1; fi
  n="$(printf '%s\n' "$out" | awk '/^CHECKED [0-9]+$/ { s += $2 } END { print s + 0 }')"
  echo "lake: census ok (no lake or lean command in the code trees outside scripts/lake.sh; $n files of the record trees check first)"
}

# self_test: plants under build/ (each a copy of lean/ without .lake and of scripts/, so that the plant's own scripts/lake.sh runs on it), and a stand-in `lake`
# first on PATH that writes a marker file and exits 0: a refusal leaves no marker.
self_test() {
  local bad=0 t bin marker n=0 c f out rc form
  unset GIT_DIR GIT_WORK_TREE GIT_INDEX_FILE GIT_COMMON_DIR GIT_OBJECT_DIRECTORY GIT_ALTERNATE_OBJECT_DIRECTORIES   # a scratch repository must not act on this one
  mkdir -p "$here/build"
  t="$(mktemp -d "$here/build/lake-self-test.XXXXXX")" || exit 2
  SELF_TEST_DIR="$t"; trap 'rm -rf "$SELF_TEST_DIR"' EXIT
  bin="$t/bin"; marker="$t/marker"; mkdir -p "$bin"
  cat > "$bin/lake" <<SH
#!/usr/bin/env bash
printf 'pwd=%s args=%s\n' "\$PWD" "\$*" >> "$marker"
exit \${STANDIN_RC:-0}
SH
  chmod +x "$bin/lake"
  check() { if [ "$2" = 0 ]; then echo "self-test ok: $1"; else echo "self-test FAIL: $1"; bad=1; fi; }
  mkplant() { mkdir -p "$1"; ( cd "$here" && tar --exclude=lean/.lake -cf - lean scripts ) | tar -C "$1" -xf -; }
  mkplant "$t/base"
  local lake_lean='import Lake
open Lake DSL

package x

run_cmd Lean.logError "M8_T7_R7_CONFIG_EXECUTED"
'
  # refused <name> <fragment of the reason> <mutation of the plant>: the plant's own script refuses on `--check` and on a run, with one line, and starts nothing
  refused() {
    local name="$1" frag="$2" mut="$3" c="$t/case.$((++n))" out rc out2 rc2
    cp -a "$t/base" "$c"; "$mut" "$c"; rm -f "$marker"
    out="$(PATH="$bin:$PATH" bash "$c/scripts/lake.sh" --check 2>&1 > /dev/null)"; rc=$?
    out2="$(PATH="$bin:$PATH" bash "$c/scripts/lake.sh" build AchatesExec 2>&1 > /dev/null)"; rc2=$?
    check "$name: refused (exit 1, one line naming the reason, lake never started)" \
      "$([ "$rc" = 1 ] && [ "$rc2" = 1 ] && [ "$(wc -l <<< "$out")" = 1 ] && [ "$out" = "$out2" ] && [[ "$out" == "lake: REFUSED, "*"$frag"* ]] && [ ! -e "$marker" ] && echo 0 || { echo "  got: $rc/$rc2: $out | $out2" >&2; echo 1; })"
  }
  m_lakefile() { printf '%s' "$lake_lean" > "$1/lean/lakefile.lean"; }
  m_dangling() { ln -s nowhere-at-all "$1/lean/lakefile.lean"; }
  m_lakedir() { mkdir "$1/lean/lakefile.lean"; }
  m_leanlink() { mv "$1/lean" "$1/lean.real"; ln -s lean.real "$1/lean"; }
  refused "a lean/lakefile.lean (the second opinion's)" "lean/lakefile.lean exists" m_lakefile
  refused "a dangling link named lean/lakefile.lean" "lean/lakefile.lean exists" m_dangling
  refused "a directory named lean/lakefile.lean" "lean/lakefile.lean exists" m_lakedir
  refused "lean/ itself a link" "lean is not a directory" m_leanlink
  for f in lakefile.toml lake-manifest.json lean-toolchain; do
    eval "m_app() { printf x >> \"\$1/lean/$f\"; }; m_rm() { rm \"\$1/lean/$f\"; }; m_ln() { rm \"\$1/lean/$f\"; ln -s AchatesProof/BuildConfig/$f \"\$1/lean/$f\"; }
          c_app() { printf x >> \"\$1/lean/AchatesProof/BuildConfig/$f\"; }; c_rm() { rm \"\$1/lean/AchatesProof/BuildConfig/$f\"; }
          c_ln() { rm \"\$1/lean/AchatesProof/BuildConfig/$f\"; ln -s ../../$f \"\$1/lean/AchatesProof/BuildConfig/$f\"; }"
    refused "lean/$f with a byte appended" "lean/$f differs from its copy" m_app
    refused "lean/$f removed" "lean/$f is not a regular file" m_rm
    refused "lean/$f replaced by a link to its copy" "lean/$f is a link" m_ln
    refused "the copy of lean/$f with a byte appended" "lean/$f differs from its copy" c_app
    refused "the copy of lean/$f removed" "the copy of lean/$f, is not a regular file" c_rm
    refused "the copy of lean/$f replaced by a link to lean/$f" "the copy of lean/$f, is a link" c_ln
  done
  m_tracked() { ( cd "$1" && git init -q . && mkdir -p lean/.lake && echo x > lean/.lake/x && git add -f lean/.lake/x ); }
  m_trackedlink() { ( cd "$1" && git init -q . && ln -s elsewhere lean/.lake && git add -f lean/.lake ); }
  m_untracked() { ( cd "$1" && git init -q . && mkdir -p lean/.lake/build && echo x > lean/.lake/build/y && git add lean/lakefile.toml ); }
  refused "a scratch repository with a tracked lean/.lake/x" "lean/.lake is tracked by git (lean/.lake/x)" m_tracked
  refused "a scratch repository with a tracked link named lean/.lake" "lean/.lake is tracked by git (lean/.lake)" m_trackedlink
  # the admitted plants: the stand-in is called once, with the exact arguments, in the package; its status is the script's
  admitted() {   # admitted <name> <mutation> <expected record> <script arguments...>
    local name="$1" mut="$2" want="$3" c="$t/case.$((++n))"; shift 3
    cp -a "$t/base" "$c"; "$mut" "$c"; rm -f "$marker"
    out="$(PATH="$bin:$PATH" bash "$c/scripts/lake.sh" "$@" 2>&1)"; rc=$?
    want="${want//@PLANT@/$(cd "$c" && pwd -P)}"
    check "$name" "$([ "$rc" = 0 ] && [ -z "$out" ] && [ "$(cat "$marker" 2> /dev/null)" = "$want" ] && echo 0 || { echo "  got: $rc: $out | $(cat "$marker" 2> /dev/null)" >&2; echo 1; })"
  }
  m_none() { :; }
  m_untracked_ok() { m_untracked "$1"; }
  admitted "the unchanged plant runs lake once with the exact arguments, in lean/" m_none "pwd=@PLANT@/lean args=build AchatesExec" build AchatesExec
  admitted "--version goes through the script too" m_none "pwd=@PLANT@/lean args=--version" --version
  admitted "env lean --version" m_none "pwd=@PLANT@/lean args=env lean --version" env lean --version
  admitted "an untracked lean/.lake in a repository is the build directory" m_untracked_ok "pwd=@PLANT@/lean args=build" build
  mkdir -p "$t/pkg"; local pkgp; pkgp="$(cd "$t/pkg" && pwd -P)"
  admitted "-C PKG: the stand-in runs in the package" m_none "pwd=$pkgp args=build" -C "$t/pkg" build
  cp -a "$t/base" "$t/other"; rm -f "$marker"
  out="$(PATH="$bin:$PATH" bash "$here/scripts/lake.sh" --root "$t/other" build X 2>&1)"; rc=$?
  check "--root DIR checks DIR and runs in DIR/lean" "$([ "$rc" = 0 ] && [ -z "$out" ] && [ "$(cat "$marker")" = "pwd=$(cd "$t/other" && pwd -P)/lean args=build X" ] && echo 0 || echo 1)"
  rm -f "$marker"; echo "x" >> "$t/other/lean/lean-toolchain"
  out="$(PATH="$bin:$PATH" bash "$here/scripts/lake.sh" --root "$t/other" build X 2>&1)"; rc=$?
  check "--root DIR refuses DIR's configuration, not the script's checkout's" "$([ "$rc" = 1 ] && [[ "$out" == "lake: REFUSED, lean/lean-toolchain differs"* ]] && [ ! -e "$marker" ] && echo 0 || echo 1)"
  rm -f "$marker"
  out="$(STANDIN_RC=7 PATH="$bin:$PATH" bash "$t/base/scripts/lake.sh" build 2>&1)"; rc=$?
  check "the stand-in's exit status is the script's (exec)" "$([ "$rc" = 7 ] && echo 0 || echo 1)"
  out="$(bash "$here/scripts/lake.sh" --root "$t/nonexistent" --check 2>&1)"; rc=$?
  check "--root of a missing directory is a usage error (exit 2)" "$([ "$rc" = 2 ] && echo 0 || echo 1)"
  # a --root whose name ends in a newline: the text survives the script (`$(…)` would strip it and the check would read another directory)
  cp -a "$t/base" "$t/nl"; cp -a "$t/base" "$t/nl"$'\n'; echo x >> "$t/nl"$'\n'/lean/lean-toolchain
  out="$(PATH="$bin:$PATH" bash "$here/scripts/lake.sh" --root "$t/nl"$'\n' --check 2>&1)"; rc=$?
  check "--root DIR with a newline at the end of its name: the check reads that directory, not the one without the newline" "$([ "$rc" = 1 ] && [[ "$out" == "lake: REFUSED, lean/lean-toolchain differs"* ]] && echo 0 || { echo "  got: $rc: $out" >&2; echo 1; })"

  # the census
  out="$(bash "$here/scripts/lake.sh" --census 2>&1)"; rc=$?
  check "the census on this tree: exit 0" "$([ "$rc" = 0 ] && echo 0 || { echo "  got: $rc: $out" >&2; echo 1; })"
  c="$t/census"; mkplant "$c"; ( cd "$c" && git init -q . && git add -A )
  out="$(bash "$c/scripts/lake.sh" --census 2>&1)"; rc=$?
  check "the census on a plant copy of scripts/: exit 0" "$([ "$rc" = 0 ] && echo 0 || { echo "  got: $rc: $out" >&2; echo 1; })"
  printf '#!/usr/bin/env bash\necho hi\nlake build AchatesExec\n' > "$c/scripts/extra.sh"; ( cd "$c" && git add scripts/extra.sh )
  out="$(bash "$c/scripts/lake.sh" --census 2>&1)"; rc=$?
  check "one more lake build line in a script: exit 1, the file and line named" "$([ "$rc" = 1 ] && [ "$(wc -l <<< "$out")" = 1 ] && [[ "$out" == "lake: REFUSED, a lake or lean command outside scripts/lake.sh: scripts/extra.sh:3: command position word:lake: lake build AchatesExec" ]] && echo 0 || { echo "  got: $rc: $out" >&2; echo 1; })"
  printf '#!/usr/bin/env bash\n# lake build AchatesExec; lean --version\necho hi\n' > "$c/scripts/extra.sh"; ( cd "$c" && git add scripts/extra.sh )
  out="$(bash "$c/scripts/lake.sh" --census 2>&1)"; rc=$?
  check "lake in a comment only: exit 0" "$([ "$rc" = 0 ] && echo 0 || { echo "  got: $rc: $out" >&2; echo 1; })"
  printf 'lake build\n' > "$c/ops-note.txt"; mkdir -p "$c/ops"; printf '#!/usr/bin/env bash\nlake build\n' > "$c/ops/note"; ( cd "$c" && git rm -q --cached scripts/extra.sh; rm scripts/extra.sh; git add ops/note ops-note.txt )
  out="$(bash "$c/scripts/lake.sh" --census 2>&1)"; rc=$?
  check "a file of ops/ without an extension whose first line is #! naming bash is read as a script (a .txt file beside it is data)" "$([ "$rc" = 1 ] && [[ "$out" == *"ops/note:2: command position word:lake: lake build" ]] && echo 0 || { echo "  got: $rc: $out" >&2; echo 1; })"
  ( cd "$c" && git rm -q -f --cached ops/note; rm -rf ops )
  mkdir -p "${TMPDIR:-/tmp}/lake-sh-norepo"; out="$(bash "$here/scripts/lake.sh" --root "${TMPDIR:-/tmp}/lake-sh-norepo" --census 2>&1)"; rc=$?
  check "the census of a directory that is no work tree: exit 1" "$([ "$rc" = 1 ] && [[ "$out" == "lake: REFUSED, the census reads git ls-files"* ]] && echo 0 || echo 1)"
  rmdir "${TMPDIR:-/tmp}/lake-sh-norepo"
  # forms: the line is written to a file outside any repository and read by the census program as a script of scripts/
  forms_run() { mkdir -p "$t/forms"; printf '%s\n' "$1" > "$t/forms/f.sh"; ( cd "$t/forms" && awk "$census_awk" f.sh > /dev/null ); }
  for form in 'lake build' '  lean --version' 'env -C lean lake build AchatesExec' 'x=$(cd d && lean --version)' 'out="$(lake --version 2>&1)"' 'a && lake env lean x' 'a || lean x' \
              'a | lake x' '`lake --version`' 'exec lake env' 'exec env -C "$d" lake build' 'timeout 5 lean x' 'timeout -s KILL 5 lake x' 'xargs -0 -n 1 lean' '"$lake" build' '${LEAN:-lean} x' \
              'arr=(lake build)' 'arr=(env -C lean lake build X)' "bash -c 'lake build'" 'if lake build; then' 'while ! lean x; do' '/cache/elan/bin/lake build' 'cd d && lean x' \
              'FOO=1 lake build' 'case $x in a) lake build ;; esac' 'extract|lean) lean --version ;;' 'x; "lake" build' 'nice -n 5 lean x' 'flock /tmp/l lake build' 'time lake build' 'log="$(cd "$p" && lake build 2>&1)"' "sh -c 'exec lean x'" 'x=`lean --version`' 'echo "`lake --version`"' '(cd d && "$lean" x)'; do
    forms_run "$form"; check "the census reads as a command: $form" "$([ "$?" = 1 ] && echo 0 || echo 1)"
  done
  for form in 'echo lake build' 'cd lean && ls' 'ls lean' 'x=lean' '# lake build' '   # lean --version' 'extract|lean) ;;' 'fixtures) case "${2:-}" in ir|lean|build) ;; *) refuse x ;; esac' \
              'bash scripts/lake.sh build X' 'scripts/lake.sh --version' 'command -v lake' 'type lake' 'printf "```lean template=exnFree\n"' 'echo "$lean_dir"' 'cat lean/lean-toolchain' \
              'for p in lean lake; do' 'die "lake build X failed"' 'bg_begin "lake build AchatesExec" "${lake_exec[@]}"' 'lake_exec=(bash scripts/lake.sh build AchatesExec)' 'bin/achates fixtures lean --out x' \
              'cp "$leandir/lean-toolchain" "$d/lean-toolchain"' 'mkdir -p lean/Spikes' 'sed "s|$LEAN_DIR|<lean>|g" "$f"' 'case $f in ./lakefile.toml|./lake-manifest.json) sed x ;; esac' \
              'echo "a; lake build"' "echo 'a; lake build'" 'foo # then lake build' 'make -C lean lake' 'git ls-files lean'; do
    forms_run "$form"; check "the census does not read as a command: $form" "$([ "$?" = 0 ] && echo 0 || echo 1)"
  done
  printf '%s\n' 'val p = ProcessBuilder("lake", "build")' > "$t/forms/F.java"; ( cd "$t/forms" && awk "$census_awk" F.java > /dev/null ); check "a quoted \"lake\" in a Java file is a refusal" "$([ "$?" = 1 ] && echo 0 || echo 1)"
  printf '%s\n' 'IO.Process.spawn { cmd := "lean" }' > "$t/forms/F.lean"; ( cd "$t/forms" && awk "$census_awk" F.lean > /dev/null ); check "a quoted \"lean\" in a Lean file is a refusal" "$([ "$?" = 1 ] && echo 0 || echo 1)"
  printf '%s\n' '  env -C lean lake env lean --run x   (a doc comment)' > "$t/forms/G.lean"; ( cd "$t/forms" && awk "$census_awk" G.lean > /dev/null ); check "an unquoted lake in a Lean file is not (it has no command position)" "$([ "$?" = 0 ] && echo 0 || echo 1)"
  # the literal rule (Java, Kotlin, Gradle, patch and diff files): one line in a file of its kind outside any repository, read by the census program
  lit() {   # lit <1 refused | 0 admitted> <file name> <line>
    local want="$1" name="$2" text="$3" rc
    printf '%s\n' "$text" > "$t/forms/$name"; ( cd "$t/forms" && awk "$census_awk" "$name" > /dev/null ); rc=$?
    check "the census, a line of $name is $([ "$want" = 1 ] && echo refused || echo admitted): $text" "$([ "$rc" = "$want" ] && echo 0 || echo 1)"
  }
  lit 1 F.java 'command[0] = "lake";'
  lit 1 F.java 'new ProcessBuilder(List.of("lake", "build")).start();'
  lit 1 F.java 'Result r = run(dir, List.of("lake", "env", "lean", f), env, 60);'
  lit 1 F.java 'List.of(toolchain.resolve("bin/lake").toString(), "--version")'
  lit 1 F.java 'List.of("/cache/elan/toolchains/x/bin/lake", "--version")'
  lit 1 F.java 'var p = new ProcessBuilder("/opt/x/bin/lean", "--run", f);'
  lit 1 F.java 'spec.commandLine("sh", "-c", "lake --version 2>&1");'
  lit 1 F.java 'new ProcessBuilder("bash", "-c", "cd x && exec env -C d lean y").start();'
  lit 1 F.java 'new ProcessBuilder("lean", "--run", f)'
  lit 1 F.java 'pb.command(List.of("lean"));'
  lit 1 F.java 'new ProcessBuilder(Arrays.asList("lean", "x"))'
  lit 1 F.java 'String s = "a\"b"; String c = "lake";'
  lit 1 F.java "char q = '\"'; String c = \"lake\";"
  lit 1 F.java "String s = \"it's\"; String c = \"lake\";"
  lit 1 F.kt 'val p = ProcessBuilder("lake", "build")'
  lit 1 F.kts 'commandLine("lean", "--version")'
  lit 1 F.gradle 'commandLine("lake", "--version")'
  lit 1 P.patch '+        command[0] = "lake";'
  lit 1 P.diff '-        command[0] = "lake";'
  lit 0 F.java 'Path l = root.resolve("lean");'
  lit 0 F.java 'String d = "/x/lean";'
  lit 0 F.java 'List.of("ir", "lean")'
  lit 0 F.java 'List.of("lean", "ir.json", "out")'
  lit 0 F.java 'String m = "L1: `lake build` failed";'
  lit 0 F.java 'String m = "lake build failed";'
  lit 0 F.java 'String r = "scripts/lake.sh";'
  lit 0 F.java 'new ProcessBuilder(List.of(root + "/scripts/lake.sh", "--root", root));'
  lit 0 F.java 'new ProcessBuilder(dir.resolve("lean").toString());'
  lit 0 F.java 'new ProcessBuilder("git", "-c", "user.name=x", "commit");'
  lit 0 F.java 'new ProcessBuilder("sh", "-c", "echo lake");'
  lit 0 F.java 'x = "lakes"; y = "mylean"; z = "bin/lakes";'
  lit 0 F.java '// lake build'
  lit 0 F.java '/** Builds with lake and lean. */'
  lit 0 F.java "String t = \"it's\"; char q = '\"'; int n = 1;   // lean"
  lit 0 F.kt 'val m = "a lake"'
  lit 0 P.patch '+        // lake build'
  # the record trees (M8-T5y; decision "M8-T5b", round 11, items 108 and 109): the program is run on one file written under a scratch tree outside any repository, by its
  # name (the tree of the rule is the name's first directory). A direct start is admitted in docs/, plan/ and tests/fixtures/review/ only in a file whose first command is
  # the check line of its kind, and refused everywhere else; an admitted file with a start is counted (the program's last line, `CHECKED 1`).
  rec() {   # rec <1 refused | 0 admitted> <file name> <content> [<fragment of the refusal line; for an admitted file the program's output>]
    local want="$1" name="$2" text="$3" frag="${4:-}" o rc ok=0
    mkdir -p "$t/forms/${name%/*}"; printf '%s\n' "$text" > "$t/forms/$name"
    o="$( cd "$t/forms" && awk "$census_awk" "$name" 2>&1 )"; rc=$?
    if [ "$rc" = "$want" ]; then
      ok=1
      if [ -n "$frag" ]; then if [ "$want" = 1 ]; then [[ "$o" == *"$frag"* ]] || ok=0; else [ "$o" = "$frag" ] || ok=0; fi; fi
    fi
    check "the record-tree rule, $name holding ${text//$'\n'/ | }: $([ "$want" = 1 ] && echo refused || echo admitted)${frag:+ ($frag)}" "$([ "$ok" = 1 ] && echo 0 || { echo "  got: $rc: $o" >&2; echo 1; })"
  }
  local CHK='bash "$root/scripts/lake.sh" --root "$root" --check || exit 1' SH=$'#!/usr/bin/env bash\n' NL=$'\n' PYCHK
  PYCHK='subprocess.run(["bash", os.path.join(sys.argv[1], "scripts/lake.sh"), "--root", sys.argv[1], "--check"]).returncode == 0 or sys.exit(1)'
  # the prelude: each word admitted before the check line (one plant each), each named non-prelude word a command (refused, naming the first command's line, 2)
  for form in 'if true; then echo a; elif false; then echo b; else echo c; fi' 'while false; do break; done' 'until true; do continue; done' 'for a in 1 2; do echo "$a"; done' \
              'case x in x) echo a ;; esac' 'select a in 1 2; do break; done' 'function f { echo; }' 'function g {'"${NL}"'echo'"${NL}"'}' '[ -d x ]' '[[ -d x ]]' 'test -d x' ':' 'true' 'false' 'shift' \
              'set -u' 'shopt -s nullglob' 'umask 022' 'export A=1' 'readonly B=1' 'declare C=1' 'local D=1' 'unset A' 'typeset E=1' 'exit 0' 'return 0' 'echo hi' 'printf x' \
              'cd x' 'pwd' 'dirname x' 'basename x' 'readlink x' 'realpath x' 'A=1' 'A+=1' 'A[0]=1' 'A=1 B=2' 'root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"' \
              'root="$(cd "${1:-.}" && pwd)"; shift || true' 'root="$(cd "${2:?usage: x <repo root> <snapshot>}" && pwd)"' 'f() { echo; }; f' 'f() {'"${NL}"'  echo "$1" >&2; exit 2'"${NL}"'}'"${NL}"'f x' \
              'while [ $# -gt 0 ]; do'"${NL}"'  case "$1" in'"${NL}"'    --deep) deep=1; shift ;;'"${NL}"'    -h|--help) echo h ;;'"${NL}"'    *) break ;;'"${NL}"'  esac'"${NL}"'done' \
              'env A=1 true' 'command -v git' 'echo a 2>&1' 'echo a >&2' '# a comment' '' 'a=$((1 + 2))' 'echo "$(cd x && pwd)"' 'arr=()'; do
    rec 0 docs/notes/x/run.sh "$SH$form$NL$CHK${NL}lake build" 'CHECKED 1'
  done
  for form in 'trap : EXIT' 'mktemp -d' 'cp a b' 'git status' 'source x' '. x' 'java -version' 'python3 x' 'bash x.sh' "bash -c 'echo'" 'cat x' 'mkdir -p x' 'read x' 'eval x' 'exec foo' \
              'x="$(git rev-parse HEAD)"' 'A=1 git status' 'env A=1 git status' 'if git status; then :; fi' 'for f in $(ls); do :; done' 'echo "$(mktemp)"' 'f() { cp a b; }' 'function f { cp a b; }' \
              'sed x' 'arr=(cp a)' 'arr=(1 2)' 'x=${1:-$(git rev-parse HEAD)}' 'root=`git rev-parse --show-toplevel`'; do
    rec 1 docs/notes/x/run.sh "$SH$form$NL$CHK${NL}lake build" "the file's first command is line 2"
  done
  # the check line: the variable written the same twice; the line alone; at the top level; first
  rec 0 docs/notes/x/run.sh "${SH}"'bash "${top}/scripts/lake.sh" --root "${top}" --check || exit 1'"${NL}lake build" 'CHECKED 1'
  rec 0 docs/notes/x/run.sh "${SH}"'  bash "$R/scripts/lake.sh" --root "$R" --check || exit 1   '"${NL}lake build" 'CHECKED 1'
  rec 1 docs/notes/x/run.sh "${SH}"'bash "$root/scripts/lake.sh" --root "$snap" --check || exit 1'"${NL}lake build" "the file's first command is line 2"
  rec 1 docs/notes/x/run.sh "${SH}"'bash "$root/scripts/lake.sh" --root "${root}" --check || exit 1'"${NL}lake build" "the file's first command is line 2"
  rec 1 docs/notes/x/run.sh "${SH}"'bash "$root/scripts/lake.sh" --root "$root" --check'"${NL}lake build" "the file's first command is line 2"
  rec 1 docs/notes/x/run.sh "${SH}"'bash "$root/scripts/lake.sh" --root "$root" --check || exit 1 # now'"${NL}lake build" "the file's first command is line 2"
  rec 1 docs/notes/x/run.sh "${SH}"'bash "$root/scripts/lake.sh" --root "$root" --check || exit 1 && x'"${NL}lake build" "the file's first command is line 2"
  rec 1 docs/notes/x/run.sh "${SH}"'bash "root/scripts/lake.sh" --root "root" --check || exit 1'"${NL}lake build" "the file's first command is line 2"
  rec 1 docs/notes/x/run.sh "${SH}"'bash "$root/scripts/lake.sh" "--root" "$root" --check || exit 1'"${NL}lake build" "the file's first command is line 2"
  rec 1 docs/notes/x/run.sh "${SH}"'if true; then'"${NL}${CHK}${NL}"'fi'"${NL}lake build" "the file's first command is line 3"
  rec 1 docs/notes/x/run.sh "${SH}"'f() {'"${NL}${CHK}${NL}"'}'"${NL}lake build" "the file's first command is line 3"
  rec 1 docs/notes/x/run.sh "${SH}"'( '"${NL}${CHK}${NL}"')'"${NL}lake build" "the file's first command is line 3"
  rec 1 docs/notes/x/run.sh "${SH}"'cp a b'"${NL}${CHK}${NL}lake build" "the file's first command is line 2: cp a b"
  rec 0 docs/notes/x/run.sh "${SH}"'if true; then echo a; fi'"${NL}"'while false; do :; done'"${NL}${CHK}${NL}lake build" 'CHECKED 1'
  # a direct start before the line, after it, in a file without it, and the line in a file without a start
  rec 1 docs/notes/x/run.sh "${SH}lake build${NL}${CHK}" "this line is the file's first command"
  rec 1 docs/notes/x/run.sh "${SH}lake build" "this line is the file's first command"
  rec 1 docs/notes/x/run.sh "${SH}echo hi${NL}lake build" "this line is the file's first command"
  rec 1 docs/notes/x/run.sh "${SH}cd x && lake build${NL}${CHK}" "this line is the file's first command"
  rec 0 docs/notes/x/run.sh "${SH}${CHK}${NL}cd x && lake build${NL}lean --version" 'CHECKED 1'
  rec 0 docs/notes/x/run.sh "${SH}${CHK}${NL}echo hi" 'CHECKED 0'
  rec 0 docs/notes/x/run.sh "${SH}echo hi" 'CHECKED 0'
  rec 0 docs/notes/x/run.sh "${SH}cp a b${NL}${CHK}${NL}echo hi" 'CHECKED 0'
  rec 1 docs/notes/x/run.sh "${SH}"'root=.'"${NL}"'x=$(cd "$root/lean" && lake env lean --print-prefix)'"${NL}${CHK}" "this line is the file's first command"
  rec 1 plan/x/run.sh "${SH}lake build" "this line is the file's first command"
  rec 0 plan/x/run.sh "${SH}${CHK}${NL}lake build" 'CHECKED 1'
  rec 1 docs/x.sh "lake build" "this line is the file's first command"
  rec 0 docs/x.md "lake build" 'CHECKED 0'
  # the tree of the rule is the name's: the review sets are a record tree, the fixtures otherwise and everything else are not (one route there, with or without the line)
  rec 0 tests/fixtures/review/x/run.sh "${SH}${CHK}${NL}lake build" 'CHECKED 1'
  rec 1 tests/fixtures/review/x/run.sh "${SH}lake build${NL}${CHK}" "this line is the file's first command"
  rec 1 tests/fixtures/review/x/run.sh "${SH}cp a b${NL}${CHK}${NL}lake build" "the file's first command is line 2"
  rec 1 tests/fixtures/java/run.sh "${SH}${CHK}${NL}lake build" 'command position word:lake: lake build'
  rec 1 frontend/x/run.sh "${SH}${CHK}${NL}lake build" 'command position word:lake: lake build'
  rec 1 conformance/cases/x.sh "${SH}${CHK}${NL}lake build" 'command position word:lake: lake build'
  rec 1 docs2/x.sh "${SH}${CHK}${NL}lake build" 'command position word:lake: lake build'
  rec 1 tests/fixtures/java/X.java 'List.of("lake")' 'literal (a) the word lake'
  rec 1 tests/fixtures/expected/x.lean 'IO.Process.spawn { cmd := "lean" }' 'quoted word'
  rec 1 tests/fixtures/expected/x.lean 'let argv := ["lean", "x"]' 'quoted word'
  rec 1 tests/fixtures/x/y.py 'x = e.get("lean")' 'quoted word'
  rec 1 conformance/cases/x.py "${PYCHK}${NL}"'subprocess.run(["lake"])' 'quoted word'
  # Python: the check line, the first command, the forms
  PYH=$'#!/usr/bin/env python3\n# a comment\n\nimport os, subprocess, sys\nfrom pathlib import Path\nfrom a.b import (c)\n'
  rec 0 docs/notes/x/y.py "${PYH}${PYCHK}${NL}"'subprocess.run(["lake", "build"])' 'CHECKED 1'
  rec 0 docs/notes/x/y.py "${PYH}"'subprocess.run(["bash", os.path.join(os.path.abspath(sys.argv[1]), "scripts/lake.sh"), "--root", os.path.abspath(sys.argv[1]), "--check"]).returncode == 0 or sys.exit(1)'"${NL}"'run(["lean", "x"])' 'CHECKED 1'
  rec 0 docs/notes/x/y.py "${PYH}"'subprocess.run(["bash", os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "scripts/lake.sh"), "--root", os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "--check"]).returncode == 0 or sys.exit(1)'"${NL}"'Popen(["lean"])' 'CHECKED 1'
  rec 0 docs/notes/x/y.py "${PYH}"'subprocess.run(["bash", os.path.join(os.getcwd(), "scripts/lake.sh"), "--root", os.getcwd(), "--check"]).returncode == 0 or sys.exit(1)'"${NL}"'subprocess.run(["lake"])' 'CHECKED 1'
  rec 0 docs/notes/x/y.py "${PYH}${PYCHK}  "$'\n''"""a docstring"""'"${NL}"'def f():'"${NL}"'    subprocess.run(["lake", "build"])' 'CHECKED 1'
  rec 0 tests/fixtures/review/x/y.py "${PYH}${PYCHK}${NL}"'subprocess.run(["lake", "build"])' 'CHECKED 1'
  rec 0 plan/x/y.py "${PYH}${PYCHK}${NL}"'subprocess.run(["lake", "build"])' 'CHECKED 1'
  rec 0 docs/notes/x/y "#!/usr/bin/env python3${NL}import os, subprocess, sys${NL}${PYCHK}${NL}"'subprocess.run(["lake", "build"])' 'CHECKED 1'
  rec 1 docs/notes/x/y.py "${PYH}"'subprocess.run(["bash", os.path.join(sys.argv[1], "scripts/lake.sh"), "--root", sys.argv[2], "--check"]).returncode == 0 or sys.exit(1)'"${NL}"'subprocess.run(["lake"])' "the file's first command is line 7"
  rec 1 docs/notes/x/y.py "${PYH}"'subprocess.run(["bash", os.path.join("x", "scripts/lake.sh"), "--root", "x", "--check"]).returncode == 0 or sys.exit(1)'"${NL}"'subprocess.run(["lake"])' "the file's first command is line 7"
  rec 1 docs/notes/x/y.py "${PYH}"'subprocess.run(["bash", os.path.join(sys.argv[1], "scripts/lake.sh"), "--root", sys.argv[1], "--check"]).returncode == 0'"${NL}"'subprocess.run(["lake"])' "the file's first command is line 7"
  rec 1 docs/notes/x/y.py "${PYH}  ${PYCHK}${NL}"'subprocess.run(["lake"])' "the file's first command is line 7"
  rec 1 docs/notes/x/y.py "${PYH}if True:${NL}    ${PYCHK}${NL}"'subprocess.run(["lake"])' "the file's first command is line 7"
  rec 1 docs/notes/x/y.py "${PYH}"'"""a docstring"""'"${NL}${PYCHK}${NL}"'subprocess.run(["lake"])' "the file's first command is line 7"
  rec 1 docs/notes/x/y.py "${PYH}"'def f(): pass'"${NL}${PYCHK}${NL}"'subprocess.run(["lake"])' "the file's first command is line 7"
  rec 1 docs/notes/x/y.py "${PYH}"'x = 1'"${NL}${PYCHK}${NL}"'subprocess.run(["lake"])' "the file's first command is line 7"
  rec 1 docs/notes/x/y.py "${PYH}"'import os; x = 1'"${NL}${PYCHK}${NL}"'subprocess.run(["lake"])' "the file's first command is line 7"
  rec 1 docs/notes/x/y.py "${PYH}"'subprocess.run(["lake"])'"${NL}${PYCHK}" "this line is the file's first command"
  rec 1 docs/notes/x/y.py "${PYH}"'subprocess.run(["lake"])' "this line is the file's first command"
  rec 1 docs/notes/x/y.py 'subprocess.run(["lake"])' "this line is the file's first command"
  rec 0 docs/notes/x/y.py "${PYH}"'subprocess.run(["ls"])' 'CHECKED 0'
  for form in 'subprocess.run(["lake", "build"])' 'subprocess.run(["lean", "--version"], cwd=x)' 'subprocess.run(['"'lake', 'build'"'])' 'run(["lake"' 'p = subprocess.Popen(["lean", "x"])' 'cmd = ["lake", "env"]' \
              'x = f(1, ["lean"])' '    ["lake", "build"],' '["lake", "build"]' 'x = [ "lean" ]' 'cmd = ["lean", *extra, "x"]' 'subprocess.check_output("lake --version", shell=True)' "subprocess.call('lean x')" \
              'subprocess.check_call(["lake"])' 'os.spawn("lake")' 'my_run("lake", "build")' 'run('"'lake','build',cwd=x)" 'run (["lean"])' 'subprocess.run(r"lake build", shell=True)' 'subprocess.run(["lake build"])' \
              'run(["bash", "-c", "x"]); y = ["lean"]' 'CMD = ('"[\"lake\", \"x\"])" 'x = {"c": ["lake"]}'; do
    rec 0 docs/notes/x/y.py "${PYH}${PYCHK}${NL}x = 1${NL}import os${NL}${form}" 'CHECKED 1'
    rec 1 docs/notes/x/y.py "${PYH}${form}" "this line is the file's first command"
  done
  for form in 'subprocess.run(["lake", "build"])' 'p = subprocess.Popen(["lean", "x"])' 'cmd = ["lake", "env"]' 'x = f(1, ["lean"])' '    ["lake", "build"],' 'run(['"'lake','build',cwd=x)"; do
    rec 1 docs/notes/x/y.py "${PYH}${form}${NL}${PYCHK}" "this line is the file's first command"
  done
  for form in "x['lean']" 'x["lake"]' "e.get('lean')" 'e.get("lean", {})' "('lean', '/Types.lean')" 'os.path.join(root, "lean")' 'd["lean"]["x"]' 'f(a)["lake"]' 'x[0]["lean"]' "parts[0] in ('tests', 'lean', 'frontend')" \
              "PRODUCT = ['frontend', 'lean', 'bin']" 'LEAN = SCRATCH / '"'lean'" 'standin = bin_dir / "lake"' 'KEEP = {"md", "lean", "patch"}' 'print("lake build failed")' 'x = "lean"' 'f("x", "lake")' \
              'subprocess.run(["ls", "lean"])' "cmd = [str(ROOT / 'bin/achates'), 'lean', 'x']" '# subprocess.run(["lake"])' 'x = 1  # ["lake", "build"]' 'tuple = ("lake", "build")' 'import lean' \
              "archive = git('archive', BASE, 'lean', 'scripts')" 'if x == "lean":' 'lean = ("lake")'; do
    rec 0 docs/notes/x/y.py "${PYH}${form}" 'CHECKED 0'
  done
  # Lean (the record trees' forms; the quoted rule elsewhere, above and in the scope cases)
  for form in 'IO.Process.spawn { cmd := "lake" }' 'IO.Process.spawn {cmd:="lean"}' 'let c := #["lean", "x"]' 'let c := ["lake", "build"]' 'let c := [ "lean" ]' 'def c := #[ "lake" ]'; do
    rec 1 docs/notes/x/Y.lean "$form" 'lean start word:'
  done
  for form in 'some "lean"' 'x["lean"]' 'let p := root / "lean" / "x"' 'import Lean' '(·.endsWith ".lean")' '"lean"' 'let n := f "lean"' 'let c := args["lake"]!' '-- ["lake"]'"${NL}"'let d := "lean"'; do
    rec 0 docs/notes/x/Y.lean "$form" 'CHECKED 0'
  done
  rec 1 tests/fixtures/review/x/Y.lean 'IO.Process.spawn { cmd := "lake" }' 'lean start word:lake'
  rec 0 tests/fixtures/review/x/Y.lean 'some "lean"' 'CHECKED 0'
  # Java, Kotlin and the others have no first line a check can own: refused in the record trees too, with or without anything before; patches there are data
  rec 1 docs/notes/x/Y.java 'List.of("lake")' 'no check line'
  rec 1 docs/notes/x/Y.java 'new ProcessBuilder("lean", "x")' 'no check line'
  rec 1 tests/fixtures/review/x/Y.kt 'val p = ProcessBuilder("lake", "build")' 'no check line'
  rec 1 docs/notes/x/y.go 'exec.Command("lake")' 'no check line'
  rec 1 docs/notes/x/run $'#!/usr/bin/env ruby\nsystem("lake", "build")' 'no check line'
  rec 0 docs/notes/x/Y.java 'Path l = root.resolve("lean");' 'CHECKED 0'
  rec 0 docs/notes/x/Y.java 'List.of(root + "/scripts/lake.sh", "--root", root, "-C", dir)' 'CHECKED 0'
  rec 0 docs/notes/x/m.patch '+        command[0] = "lake";' 'CHECKED 0'
  rec 0 tests/fixtures/review/x/m.diff '-        command[0] = "lake";' 'CHECKED 0'
  rec 1 mutation/patches/x.patch '+        command[0] = "lake";' 'literal (a) the word lake'
  # the check line in a file of a kind with no check line, and in a file with no start: read as nothing
  rec 1 docs/notes/x/Y.java 'List.of("lake") // '"${CHK}" 'no check line'
  rec 0 docs/notes/x/data.txt "lake build" 'CHECKED 0'
  # the scope: a scratch repository with one tracked file
  scope() {   # scope <1 refused | 0 admitted> <file> <content> [the refusal's <file>:<line>: prefix]
    local want="$1" file="$2" text="$3" prefix="${4:-}" d="$t/scope" o rc
    rm -rf "$d"; mkdir -p "$d/$(dirname -- "$file")"; printf '%s\n' "$text" > "$d/$file"; ( cd "$d" && git init -q . && git add -A )
    o="$(bash "$here/scripts/lake.sh" --root "$d" --census 2>&1)"; rc=$?
    check "the census of a scratch repository, $file holding ${text:0:48}: $([ "$want" = 1 ] && echo refused || echo admitted)${prefix:+ naming $prefix}" \
      "$([ "$rc" = "$want" ] && { [ -z "$prefix" ] || [[ "$o" == "lake: REFUSED, a lake or lean command outside scripts/lake.sh: $prefix"* ]]; } && echo 0 || { echo "  got: $rc: $o" >&2; echo 1; })"
  }
  scope 1 docs/x.sh 'lake build' 'docs/x.sh:1: command position word:lake: lake build  [record tree: this line is the file'"'"'s first command; '
  scope 1 plan/x.sh 'lake build' 'plan/x.sh:1: command position word:lake: lake build  [record tree: this line is the file'"'"'s first command; '
  scope 0 docs/notes/x/run.sh $'#!/usr/bin/env bash\nset -u\nroot=.\nbash "$root/scripts/lake.sh" --root "$root" --check || exit 1\nlake build'
  scope 0 plan/x/run.sh $'#!/usr/bin/env bash\nbash "$root/scripts/lake.sh" --root "$root" --check || exit 1\nlake build'
  scope 1 docs/notes/x/run.sh $'#!/usr/bin/env bash\ncp a b\nbash "$root/scripts/lake.sh" --root "$root" --check || exit 1\nlake build' \
    'docs/notes/x/run.sh:4: command position word:lake: lake build  [record tree: the file'"'"'s first command is line 2: cp a b; the check line of its kind does not come first]'
  scope 1 docs/notes/x/run.sh $'#!/usr/bin/env bash\nlake build\nbash "$root/scripts/lake.sh" --root "$root" --check || exit 1' \
    'docs/notes/x/run.sh:2: command position word:lake: lake build  [record tree: this line is the file'"'"'s first command; the check line of its kind does not come first]'
  scope 1 docs/notes/x/y.py $'import os, subprocess, sys\nsubprocess.run(["lake", "build"])\nsubprocess.run(["bash", os.path.join(os.getcwd(), "scripts/lake.sh"), "--root", os.getcwd(), "--check"]).returncode == 0 or sys.exit(1)' \
    'docs/notes/x/y.py:2: python start word:lake: subprocess.run(["lake", "build"])  [record tree: this line is the file'"'"'s first command; '
  scope 0 docs/notes/x/y.py $'import os, subprocess, sys\nsubprocess.run(["bash", os.path.join(os.getcwd(), "scripts/lake.sh"), "--root", os.getcwd(), "--check"]).returncode == 0 or sys.exit(1)\nsubprocess.run(["lake", "build"])'
  scope 1 docs/notes/x/y.py 'subprocess.run(["lake", "build"])' 'docs/notes/x/y.py:1: python start word:lake: subprocess.run(["lake", "build"])  [record tree: this line is the file'"'"'s first command; '
  scope 1 docs/notes/x/Y.java 'List.of("lake")' 'docs/notes/x/Y.java:1: literal (a) the word lake: "lake": '
  scope 0 docs/notes/x/Y.java 'Path l = root.resolve("lean");'
  scope 0 docs/notes/x/m.patch '+        command[0] = "lake";'
  scope 0 docs/notes/x/lean-key.py "e = d.get('lean'); p = os.path.join(root, \"lean\")"
  # item 109 (vi): the scope cases on a scratch repository, every tracked file read. The record tree tests/fixtures/review/ is under the guard; tests/fixtures/ otherwise and conformance/cases/ are not.
  scope 0 tests/fixtures/review/x/run.sh $'#!/usr/bin/env bash\nbash "$R/scripts/lake.sh" --root "$R" --check || exit 1\nlake build'
  scope 1 tests/fixtures/review/x/run.sh $'#!/usr/bin/env bash\nlake build\nbash "$R/scripts/lake.sh" --root "$R" --check || exit 1' \
    'tests/fixtures/review/x/run.sh:2: command position word:lake: lake build  [record tree: this line is the file'"'"'s first command; the check line of its kind does not come first]'
  scope 1 tests/fixtures/review/x/run.sh $'#!/usr/bin/env bash\ncp a b\nbash "$R/scripts/lake.sh" --root "$R" --check || exit 1\nlake build' \
    'tests/fixtures/review/x/run.sh:4: command position word:lake: lake build  [record tree: the file'"'"'s first command is line 2: cp a b; the check line of its kind does not come first]'
  scope 1 tests/fixtures/review/x/run.sh 'lake build' 'tests/fixtures/review/x/run.sh:1: command position word:lake: lake build  [record tree: this line is the file'"'"'s first command; '
  scope 0 tests/fixtures/review/x/run.sh $'#!/usr/bin/env bash\nbash "$R/scripts/lake.sh" --root "$R" --check || exit 1\necho hi'
  scope 0 tests/fixtures/review/x/y.py $'import os, subprocess, sys\nsubprocess.run(["bash", os.path.join(os.getcwd(), "scripts/lake.sh"), "--root", os.getcwd(), "--check"]).returncode == 0 or sys.exit(1)\nsubprocess.run(["lake", "build"])'
  scope 1 tests/fixtures/review/x/y.py $'import os, subprocess, sys\nsubprocess.run(["lake", "build"])\nsubprocess.run(["bash", os.path.join(os.getcwd(), "scripts/lake.sh"), "--root", os.getcwd(), "--check"]).returncode == 0 or sys.exit(1)' \
    'tests/fixtures/review/x/y.py:2: python start word:lake: subprocess.run(["lake", "build"])  [record tree: this line is the file'"'"'s first command; '
  scope 1 tests/fixtures/review/x/Y.java 'List.of("lake")' 'tests/fixtures/review/x/Y.java:1: literal (a) the word lake: "lake": '
  scope 0 tests/fixtures/review/x/m.patch '+        command[0] = "lake";'
  scope 1 tests/fixtures/java/X.java 'List.of("lake")' 'tests/fixtures/java/X.java:1: literal (a) the word lake: "lake": '
  scope 1 tests/fixtures/expected/x.lean 'IO.Process.spawn { cmd := "lean" }' 'tests/fixtures/expected/x.lean:1: quoted word: '
  scope 1 tests/fixtures/public/x/run.sh $'#!/usr/bin/env bash\nbash "$R/scripts/lake.sh" --root "$R" --check || exit 1\nlake build' 'tests/fixtures/public/x/run.sh:3: command position word:lake: lake build'
  scope 1 conformance/cases/x.sh 'lake build' 'conformance/cases/x.sh:1: command position word:lake: lake build'
  scope 1 conformance/cases/x.sh $'#!/usr/bin/env bash\nbash "$R/scripts/lake.sh" --root "$R" --check || exit 1\nlake build' 'conformance/cases/x.sh:3: command position word:lake: lake build'
  scope 1 conformance/cases/x.py 'subprocess.run(["lake"])' 'conformance/cases/x.py:1: quoted word: '
  scope 0 tests/fixtures/java/x.json '{"cmd": "lake"}'
  scope 0 tests/fixtures/expected/x.txt 'lake build'
  scope 0 docs/x.md 'lake build'
  scope 0 tests/fixtures/review/x/README.md 'lake build'
  # the ok line counts the files of the record trees that have a direct start and check first (here two; a file with the line and no start, and a start in no record tree, are not counted)
  d="$t/scope"; rm -rf "$d"; mkdir -p "$d/docs/n" "$d/plan"
  printf '%s\n' '#!/usr/bin/env bash' 'bash "$root/scripts/lake.sh" --root "$root" --check || exit 1' 'lake build' > "$d/docs/n/a.sh"
  printf '%s\n' 'import os, subprocess, sys' 'subprocess.run(["bash", os.path.join(os.getcwd(), "scripts/lake.sh"), "--root", os.getcwd(), "--check"]).returncode == 0 or sys.exit(1)' 'subprocess.run(["lake"])' 'subprocess.run(["lean"])' > "$d/docs/n/b.py"
  printf '%s\n' '#!/usr/bin/env bash' 'bash "$root/scripts/lake.sh" --root "$root" --check || exit 1' 'echo hi' > "$d/plan/c.sh"
  printf '%s\n' '#!/usr/bin/env bash' 'echo hi' > "$d/plan/d.sh"
  ( cd "$d" && git init -q . && git add -A )
  out="$(bash "$here/scripts/lake.sh" --root "$d" --census 2>&1)"; rc=$?
  check "the ok line counts the files of the record trees that check first (2 of 4)" "$([ "$rc" = 0 ] && [ "$out" = "lake: census ok (no lake or lean command in the code trees outside scripts/lake.sh; 2 files of the record trees check first)" ] && echo 0 || { echo "  got: $rc: $out" >&2; echo 1; })"
  scope 0 x.md 'lake build'
  scope 0 docs/deep/x.md '    lake build'
  scope 1 demo/x.sh 'lake build' 'demo/x.sh:1: command position word:lake: lake build'
  scope 1 mutation/x.sh $'#!/usr/bin/env bash\nx=1\nlean --print-prefix' 'mutation/x.sh:3: command position word:lean: lean --print-prefix'
  scope 1 'demo/a b.sh' 'lake build' 'demo/a b.sh:1: command position word:lake: lake build'
  scope 1 frontend/x/src/test/java/X.java 'List.of("lake")' 'frontend/x/src/test/java/X.java:1: literal (a) the word lake: "lake": '
  scope 1 build-logic/src/main/java/X.java 'spec.commandLine("sh", "-c", "lake --version 2>&1");' 'build-logic/src/main/java/X.java:1: literal (c) a shell line after -c that runs word:lake: "lake --version 2>&1": '
  scope 1 mutation/patches/x.patch $'--- a/x\n+++ b/x\n+        command[0] = "lake";' 'mutation/patches/x.patch:3: literal (a) the word lake: "lake": '
  scope 1 containers/x.go 'exec.Command("lake")' 'containers/x.go:1: quoted word: exec.Command("lake")'
  scope 1 lean/x.lean 'IO.Process.spawn { cmd := "lean" }' 'lean/x.lean:1: quoted word: '
  scope 0 frontend/x/src/test/resources/r.txt '"lake"'
  scope 0 frontend/x/src/test/resources/r.json '{"cmd": "lake"}'
  scope 0 lean/x.toml 'cmd = "lake build"'
  scope 1 tools/run $'#!/usr/bin/env bash\nlake build' 'tools/run:2: command position word:lake: lake build'
  scope 1 tools/run $'#!/usr/bin/env -S bash -e\nlake build' 'tools/run:2: command position word:lake: lake build'
  scope 1 tools/run $'#!/usr/bin/env python3\nsubprocess.run(["lake"])' 'tools/run:2: quoted word: '
  scope 0 tools/run 'lake build'
  scope 0 tools/run $'#!/usr/bin/env python3\nsubprocess.run(["ls"])'
  # each allowed entry: admitted in its file, refused in another file, and no other literal of its file is
  gl='        if(w.getFirst().equals("make") || w.getFirst().equals("env") && w.contains("lake")) return "L";'
  ci='    Path lake = Files.writeString(bin.resolve("lake"), "#!/bin/bash\n"'
  scope 0 mutation/GateListing.java "$gl"
  scope 1 mutation/Other.java "$gl" 'mutation/Other.java:1: literal (a) the word lake: '
  scope 1 mutation/GateListing.java 'String c = "lake";' 'mutation/GateListing.java:1: literal (a) the word lake: '
  scope 1 mutation/GateListing.java '        if(w.getFirst().equals("make") || w.getFirst().equals("env") && w.contains("lake") ) return "L";' 'mutation/GateListing.java:1: literal (a) the word lake: '
  scope 0 frontend/diff/src/test/java/achates/diff/CutIdentityTest.java "$ci"
  scope 1 frontend/diff/src/test/java/achates/diff/Other.java "$ci" 'frontend/diff/src/test/java/achates/diff/Other.java:1: literal (a) the word lake: '
  scope 1 frontend/diff/src/test/java/achates/diff/CutIdentityTest.java 'Path lake = bin.resolve("lake");' 'frontend/diff/src/test/java/achates/diff/CutIdentityTest.java:1: literal (a) the word lake: '
  # the one allowed entry: scripts/gate-probe.sh runs "$lean", the toolchain's absolute path
  mkdir -p "$t/gp/scripts"
  printf '%s\n' 'readonly lean=/cache/elan/toolchains/leanprover--lean4---v4.34.1/bin/lean' '/usr/bin/env -i -C "$here/../lean" "$lean" -j1 x.lean' > "$t/gp/scripts/gate-probe.sh"
  ( cd "$t/gp" && awk "$census_awk" scripts/gate-probe.sh > /dev/null ); check "scripts/gate-probe.sh's \"\$lean\" by the toolchain's absolute path is allowed" "$([ "$?" = 0 ] && echo 0 || echo 1)"
  printf '%s\n' 'readonly lean=lean' '/usr/bin/env -i -C "$here/../lean" "$lean" -j1 x.lean' > "$t/gp/scripts/gate-probe.sh"
  ( cd "$t/gp" && awk "$census_awk" scripts/gate-probe.sh > /dev/null ); check "... but not when the variable is not an absolute toolchain path" "$([ "$?" = 1 ] && echo 0 || echo 1)"
  printf '%s\n' 'readonly lean=/cache/elan/toolchains/leanprover--lean4---v4.34.1/bin/lean' '/usr/bin/env -i -C "$here/../lean" "$lean" -j1 x.lean' > "$t/gp/scripts/other.sh"
  ( cd "$t/gp" && awk "$census_awk" scripts/other.sh > /dev/null ); check "... and not in another file" "$([ "$?" = 1 ] && echo 0 || echo 1)"
  # THE LISTER'S START (M12-T7i; lister_start above; docs/notes/m12-t7i.md): plants on a copy of the checkout with a stand-in Lake and a stand-in
  # toolchain (its `lean` answers `--print-libdir` with the stand-in library and hands `--deps` to the real toolchain's `lean`, which reads the
  # header of the real scripts/check_statements.lean and resolves it, importing nothing). A refused plant is one line `lake: REFUSED, ...` and no
  # start of the program (the stand-in Lake records every call but `lake env`); an admitted one is the program's exact start, the line the
  # stand-in records. Each plant has its honest form beside it.
  local L="$t/lister" real_lean lb lc
  real_lean="$(bash "$here/scripts/lake.sh" --root "$here" -C "$here/lean" env 2> /dev/null | sed -n 's/^LEAN=//p' | sed -n 1p)"
  mkdir -p "$L/bin" "$L/tc/bin" "$L/tc/lib/lean/Init" "$L/tc/lib/lean/Std" "$L/tc/lib/lean/Lean"
  : > "$L/tc/lib/lean/Init.olean"; : > "$L/tc/lib/lean/Init/Prelude.olean"; : > "$L/tc/lib/lean/Std.olean"; : > "$L/tc/lib/lean/Std/Data.olean"
  : > "$L/tc/lib/lean/Lean.olean"; : > "$L/tc/lib/lean/Lean/Elab.olean"; : > "$L/tc/lib/lean/LeanIR.olean"; : > "$L/tc/lib/lean/libInit.a"
  cat > "$L/tc/bin/lean" <<SH
#!/usr/bin/env bash
case "\${1:-}" in
  --print-libdir) printf '%s\n' "$L/tc/lib/lean" ;;
  --deps) exec "$real_lean" "\$@" ;;
  *) printf 'stand-in lean %s\n' "\$*" >> "$marker" ;;
esac
SH
  cat > "$L/bin/lake" <<SH
#!/usr/bin/env bash
if [ "\$*" = env ]; then printf 'LEAN=%s\n' "$L/tc/bin/lean"; exit 0; fi
printf 'pwd=%s args=%s\n' "\$PWD" "\$*" >> "$marker"
SH
  chmod +x "$L/tc/bin/lean" "$L/bin/lake"
  mkdir -p "$L/base/lean/AchatesProof/BuildConfig" "$L/base/scripts"   # the files the check reads, the script and the program's header
  for f in lakefile.toml lake-manifest.json lean-toolchain; do cp "$t/base/lean/$f" "$L/base/lean/$f"; cp "$t/base/lean/AchatesProof/BuildConfig/$f" "$L/base/lean/AchatesProof/BuildConfig/$f"; done
  cp "$t/base/scripts/lake.sh" "$t/base/scripts/check_statements.lean" "$L/base/scripts/"; lb="$L/base/lean/.lake/build/lib/lean"
  mkdir -p "$lb/AchatesExec" "$lb/AchatesProof/TvCheck" "$lb/M12T7iOnlyHere" "$L/base/pkg/.lake/build/lib/lean"
  : > "$lb/AchatesExec.olean"; : > "$lb/AchatesExec/Sem.olean"; : > "$lb/AchatesProof.olean"; : > "$lb/AchatesProof/Templates.olean"
  : > "$lb/AchatesProof/TvCheck/Input.olean"; : > "$lb/M12T7iOnlyHere/A.olean"; : > "$L/base/pkg/.lake/build/lib/lean/Funs.olean"
  check "the stand-in toolchain's lean is handed the real toolchain's lean for --deps" "$([[ "$real_lean" == /* ]] && [ -x "$real_lean" ] && echo 0 || { echo "  got: $real_lean" >&2; echo 1; })"
  # lister <name> <refused: a fragment of the reason | admitted: the program's LEAN_PATH, @C@ for the plant> <mutation> [-C (default @C@/pkg)] [LEAN_PATH]
  lister() {
    local name="$1" want="$2" mut="$3" C="${4:-@C@/pkg}" lp="${5-}" c="$t/case.$((++n))" out rc rec
    cp -a "$L/base" "$c"; "$mut" "$c"; rm -f "$marker"
    C="${C//@C@/$c}"; lp="${lp//@C@/$c}"; want="${want//@C@/$c}"
    out="$(cd "$c" && LEAN_PATH="$lp" PATH="$L/bin:$PATH" bash "$c/scripts/lake.sh" -C "$C" env lean --run "$c/scripts/check_statements.lean" Funs 2>&1)"; rc=$?
    rec="$(cat "$marker" 2> /dev/null)"
    if [[ "$want" == admitted:* ]]; then
      want="pwd=$(cd "$c/lean" && pwd -P) args=env env -C $(cd "$C" && pwd) LEAN_PATH=${want#admitted:} ACHATES_LISTING_CHECKOUT=$c $L/tc/bin/lean --run $c/scripts/check_statements.lean Funs"
      want="${want//@C@/$c}"; want="${want//@TC@/$L/tc/lib/lean}"
      check "the lister's start, admitted: $name" "$([ "$rc" = 0 ] && [ -z "$out" ] && [ "$rec" = "$want" ] && echo 0 || { echo "  got: $rc: $out | $rec" >&2; echo 1; })"
    else
      check "the lister's start, refused before the program starts: $name" \
        "$([ "$rc" = 1 ] && [ "$(wc -l <<< "$out")" = 1 ] && [[ "$out" == "lake: REFUSED, "*"$want"* ]] && [ -z "$rec" ] && echo 0 || { echo "  got: $rc: $out | $rec" >&2; echo 1; })"
    fi
  }
  local CB="@C@/lean/.lake/build/lib/lean" IB="@C@/pkg/.lake/build/lib/lean"
  lm_init() { mkdir -p "$1/pkg/.lake/build/lib/lean/Init"; : > "$1/pkg/.lake/build/lib/lean/Init/M12T7iMark.olean"; }
  lm_std() { mkdir -p "$1/pkg/.lake/build/lib/lean/Std"; : > "$1/pkg/.lake/build/lib/lean/Std/M12T7iMark.olean"; }
  lm_stdolean() { : > "$1/pkg/.lake/build/lib/lean/Std.olean"; }
  lm_checkoutonly() { mkdir -p "$1/pkg/.lake/build/lib/lean/M12T7iOnlyHere"; : > "$1/pkg/.lake/build/lib/lean/M12T7iOnlyHere/A.olean"; }
  lm_dangling() { ln -s nowhere-at-all "$1/pkg/.lake/build/lib/lean/Std"; }
  lm_fileonly() { : > "$1/pkg/.lake/build/lib/lean/LeanIR.olean"; }
  lm_ordinary() { : > "$1/pkg/.lake/build/lib/lean/Types.olean"; mkdir -p "$1/pkg/.lake/build/lib/lean/Gen"; : > "$1/pkg/.lake/build/lib/lean/Gen/Ir.olean"; : > "$1/pkg/.lake/build/lib/lean/libInit.a"; }
  lm_extra_init() { mkdir -p "$1/extra/Init"; : > "$1/extra/Init/M12T7iMark.olean"; }
  lm_extra_honest() { mkdir -p "$1/extra"; : > "$1/extra/Helper.olean"; }
  lm_extra_std() { mkdir -p "$1/extra"; : > "$1/extra/Std.olean"; }
  lm_both() { mkdir -p "$1/lean/.lake/build/lib/lean/Lean"; : > "$1/lean/.lake/build/lib/lean/Lean/M12T7iMark.olean"; }
  lm_sneaky() { mkdir -p "$1/pkg/sneaky/Init"; : > "$1/pkg/sneaky/Init/M12T7iMark.olean"; }
  lm_pkgbin() { mkdir -p "$1/pkg/.lake/build/bin"; printf '#!/bin/sh\necho M12-T7i-PLANT-MARK\n' > "$1/pkg/.lake/build/bin/lean"; chmod +x "$1/pkg/.lake/build/bin/lean"; }
  lm_pkgenv() { mkdir -p "$1/pkg/.lake/build/bin"; printf '#!/bin/sh\necho M12-T7i-PLANT-MARK\n' > "$1/pkg/.lake/build/bin/env"; chmod +x "$1/pkg/.lake/build/bin/env"; }
  lm_pkglib() { mkdir -p "$1/pkg/.lake/build/lib"; : > "$1/pkg/.lake/build/lib/libdl.so.2"; }
  lm_pkgtoolchain() { printf 'leanprover/lean4:v4.0.0\n' > "$1/pkg/lean-toolchain"; }
  lm_noexec() { rm -rf "$1/lean/.lake/build/lib/lean/AchatesExec" "$1/lean/.lake/build/lib/lean/AchatesExec.olean"; mkdir -p "$1/pkg/.lake/build/lib/lean/AchatesExec"; : > "$1/pkg/.lake/build/lib/lean/AchatesExec/Sem.olean"; }
  lm_noexec_honest() { rm -rf "$1/lean/.lake/build/lib/lean/AchatesExec" "$1/lean/.lake/build/lib/lean/AchatesExec.olean"; }
  lm_colon() { mv "$1/pkg" "$1/p:kg"; }
  lister "the honest package (the deep worker's -C <package>)" "admitted:$CB:@TC@:$IB" m_none
  lister "an input build holding Init/" "holds the reserved module root Init (a root of the toolchain's library" lm_init
  lister "an input build holding Std/" "holds the reserved module root Std (a root of the toolchain's library" lm_std
  lister "an input build holding Std.olean" "holds the reserved module root Std (a root of the toolchain's library" lm_stdolean
  lister "an input build holding a root that only the checkout's build holds (by a name in no list)" "holds the reserved module root M12T7iOnlyHere (a root of the checkout library build" lm_checkoutonly
  lister "an input build holding a dangling link named Std" "holds the reserved module root Std (a root of the toolchain's library" lm_dangling
  lister "an input build holding LeanIR.olean, a root the toolchain holds as a file only" "holds the reserved module root LeanIR (a root of the toolchain's library" lm_fileonly
  lister "an input build holding only roots of its own (and a libInit.a, no root)" "admitted:$CB:@TC@:$IB" lm_ordinary
  lister "an inherited LEAN_PATH entry holding Init" "input build @C@/extra holds the reserved module root Init (a root of the toolchain's library" lm_extra_init "" "@C@/extra"
  lister "an inherited LEAN_PATH entry holding a root of its own" "admitted:$CB:@TC@:$IB:@C@/extra" lm_extra_honest "" "@C@/extra"
  lister "an inherited relative entry is the caller's directory" "admitted:$CB:@TC@:$IB:@C@/extra" lm_extra_honest "" "extra"
  lister "an inherited relative entry that names nothing from the caller is read from the caller, not from the package (which holds Init there)" "admitted:$CB:@TC@:$IB:@C@/sneaky" lm_sneaky "" "sneaky"
  lister "an inherited entry that is the toolchain's library or the checkout's build is no input and is not repeated" "admitted:$CB:@TC@:$IB" m_none "" "$L/tc/lib/lean:$CB::"
  lister "a root that both libraries hold (the checkout's build would win it)" "holds Lean, a module root of the toolchain's library" lm_both
  lister "a package's .lake/build/bin/lean: the program is the toolchain's lean by its absolute path" "admitted:$CB:@TC@:$IB" lm_pkgbin
  lister "a package's .lake/build/bin/env: Lake starts in the checkout's lean directory, the package is env -C's argument" "admitted:$CB:@TC@:$IB" lm_pkgenv
  lister "a package's .lake/build/lib/libdl.so.2: the same start" "admitted:$CB:@TC@:$IB" lm_pkglib
  lister "a package's lean-toolchain naming another toolchain: the same start" "admitted:$CB:@TC@:$IB" lm_pkgtoolchain
  lister "the checkout's build without AchatesExec, an input holding it: the program's import resolves outside both libraries" "the statement lister's import $IB/AchatesExec/Sem.olean is not a file of the toolchain's library or the checkout library build" lm_noexec
  lister "the checkout's build without AchatesExec, no input holding it: the program's import does not resolve" "the statement lister's imports do not resolve on its search path" lm_noexec_honest
  lister "a package whose path holds ':'" "holds ':', the separator" lm_colon "@C@/p:kg"
  lister "make proofs and scripts/check-proof-statements.sh (-C DIR/lean): no input build" "admitted:$CB:@TC@" m_none "@C@/lean"
  lister "-C DIR/lean with an inherited entry holding Std.olean" "input build @C@/extra holds the reserved module root Std (a root of the toolchain's library" lm_extra_std "@C@/lean" "@C@/extra"
  # the real toolchain's library, listed by its directory: the roots the program's closure reads (Init, Std, Lean) and Lake's are there
  lc=""; local -a real_roots=()
  if [ -n "$real_lean" ]; then lib_roots "$("$real_lean" --print-libdir)" real_roots; lc=" ${real_roots[*]} "; fi
  check "the real toolchain's library lists Init, Std, Lean and Lake as roots, by its entries" "$([[ "$lc" == *" Init "* && "$lc" == *" Std "* && "$lc" == *" Lean "* && "$lc" == *" Lake "* ]] && echo 0 || { echo "  got:$lc" >&2; echo 1; })"
  [ "$bad" = 0 ] && echo "lake: self-test: all ok"
  return "$bad"
}

case "$mode" in
  lake)
    preflight || exit 1
    LISTER_ARGS=()
    if lister_start "$@"; then exec env -C "$root/lean" lake "${LISTER_ARGS[@]}"
    else rc=$?; [ "$rc" = 1 ] || exit 1; exec env -C "$pkg" lake "$@"
    fi ;;
  check)      preflight || exit 1 ;;
  census)     census || exit 1 ;;
  self-test)  self_test; exit $? ;;
esac
