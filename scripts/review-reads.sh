#!/usr/bin/env bash
# Review sets keyed on what they declare they read (M3-T13b; PLAN §10.3; decision "M3-plan", item 4). Sourced by scripts/gate.sh, which
# defines what this file calls (tree_hash, MEMO_FILES, MEMO_VERSIONS, install_key, review_set, review_milestone, review_status, scratch_drop).
#
# A set may have a file `reads` in its directory (docs/testing.md section 7 says the form). A set with one is keyed on exactly what it
# names, plus the tool versions; a set without one keeps the key of review_tree (every file outside docs and the other sets).
#
#   path <path>                           a file, or a directory (a trailing / is allowed): the files of the checkout under it
#   fixture <path>                        a fixture's source under tests/fixtures/ (any root, a review set's too); the CLI may be driven on it
#   output <ir|lean|manifest> <compiler> <fixture>
#                                         the golden files the gate's regeneration holds for the fixture under the compiler
#                                         (tests/fixtures/expected/<kind>/<compiler>/<stem>, <stem>.* and <stem>/): the fixture is declared too
#   cli                                   the CLI's build (install_key): the set drives the CLI on inputs that are not declared fixtures
#   cli loaded                            a copied world with the traced cut install (R1-R6; opt-in by the reviewer)
#   status milestone | status waiting     the part of STATUS.md the tools read: its milestone; its milestone, the entries of "Waiting fixtures"
#                                         and the Done lines of the tasks they name (review_status)
#
# Blank lines and `#` comments are free. The set's own directory is always read. A fixture, an output or `cli` also reads bin/achates; a
# fixture or an output also reads the compilers' versions (versions.toml, gradle/libs.versions.toml). A path that names no file of the
# checkout, a golden that does not exist and any other line are errors: the step of the set fails with the message.
#
# The deep tier proves each declaration (reads_prove): the set runs in a copy that holds the declared files, the set's directory and bin/achates,
# an install, only justified fixture outputs and reduced STATUS.md. No Gradle module output or checkout .lake is copied. Without either CLI
# form, bin/achates there is scripts/declared-cli.sh, which refuses what the golden files do not stand for.

REVIEW_READS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"   # absolute: the self-test and the proof run in other directories
REVIEW_READS_COMPILERS=" javac ecj kotlinc assembler "
REVIEW_READS_KINDS=" ir lean manifest "

# reads_file <run.sh>: the path of the set's declaration; fails when it has none.
reads_file() { local f; f="$(dirname "$1")/reads"; [ -f "$f" ] && echo "$f"; }

# reads_stem <fixture path>: the path under tests/fixtures/ without the last extension (the goldens' name; Fixture.stem).
reads_stem() { local s="${1#tests/fixtures/}"; echo "${s%.*}"; }

# reads_has_path <path>: the checkout has a file at the path or under it; reads_has_glob <prefix>: a file whose path starts with the prefix. They read
# the list in $reads_paths (reads_parse sets it): a pipe from tree_paths into an early exit fails under pipefail (SIGPIPE) when the list is long.
declare -A READS_FILES=() READS_PATHS=() READS_PREFIXES=()
declare -A READS_ENTRIES=() READS_ERRORS=() READS_RC=()
READS_TREE=""; READS_CWD=""; READS_CACHE_ACTIVE=0; READS_TMP=""
reads_reset() {
  READS_FILES=(); READS_PATHS=(); READS_PREFIXES=()
  READS_ENTRIES=(); READS_ERRORS=(); READS_RC=()
  READS_TREE=""; READS_CWD=""
}
# One table for the tier's immutable MEMO_FILES, including gone paths just as tree_paths does.
reads_index() {
  [[ "$READS_TREE" != "$MEMO_FILES" || "$READS_CWD" != "$PWD" ]] || return 0
  reads_reset; READS_TREE="$MEMO_FILES"; READS_CWD="$PWD"
  local kind path
  while IFS=$'\t' read -r kind path; do
    [[ -n "$path" ]] || continue
    case "$kind" in
      f) READS_FILES["$path"]=1; READS_PATHS["$path"]=1 ;;
      d) READS_PATHS["$path"]=1 ;;
      p) READS_PREFIXES["$path"]=1 ;;
    esac
  done < <(tree_paths | awk '
    function add(kind, path, key) { key = kind SUBSEP path; if (!(key in seen)) { seen[key] = 1; print kind "\t" path } }
    { add("f", $0); p = $0
      while (sub(/\/[^/]*$/, "", p)) add("d", p)
      for (i = 1; i <= length($0); i++) if (substr($0, i, 1) == ".") add("p", substr($0, 1, i))
    }')
}
# The old awk -v queries decode backslash escapes (and may warn). Preserve that
# interpretation for unusual selectors; ordinary selectors need no process.
reads_query() {
  READS_QUERY="$1"
  if [[ "$READS_QUERY" == *\\* ]]; then
    READS_QUERY="$(awk -v p="$READS_QUERY" 'BEGIN { if (index(p, sprintf("%c", 0))) exit 1; printf "%s", p }')" || return 1
  fi
}
reads_has_path() { reads_query "${1%/}" && [[ -n "$READS_QUERY" && -v READS_PATHS["$READS_QUERY"] ]]; }
reads_has_glob() { reads_query "$1" && [[ -n "$READS_QUERY" && -v READS_PREFIXES["$READS_QUERY"] ]]; }

# Prepare in the calling shell: command substitutions inherit the same parse and diagnostics.
reads_prepare() {
  reads_index
  [[ ! -v READS_RC["$1"] ]] || return 0
  [[ -n "$READS_TMP" ]] || READS_TMP="$(mktemp -d)"
  local rc=0
  _reads_parse "$1" > "$READS_TMP/entries" 2> "$READS_TMP/errors" || rc=$?
  READS_ENTRIES["$1"]="$(< "$READS_TMP/entries")"
  READS_ERRORS["$1"]="$(< "$READS_TMP/errors")"
  READS_RC["$1"]="$rc"
}
# Prepare a fixed inventory before its keys are started in parallel. Each
# child then inherits the same parsed declarations and immutable path index.
reads_prepare_all() { local run; for run in "$@"; do reads_prepare "$run"; done; }
reads_parse() {
  if [[ "$READS_CACHE_ACTIVE" == 1 ]]; then
    reads_prepare "$1"
    [[ -z "${READS_ENTRIES["$1"]}" ]] || printf '%s\n' "${READS_ENTRIES["$1"]}"
    [[ -z "${READS_ERRORS["$1"]}" ]] || printf '%s\n' "${READS_ERRORS["$1"]}" >&2
    return "${READS_RC["$1"]}"
  fi
  reads_index
  _reads_parse "$1"
}

# reads_parse <run.sh>: the declaration as entries, one per line, on stdout: `sel <path>` (a file or a directory; a trailing * makes it a prefix),
# `fixture <path>`, `cli`, `status <milestone|waiting>`. Errors go to stderr, one per line, and fail it. Fails with no output when there is no declaration.
_reads_parse() {
  local run="$1" f line n=0 kind a b c rest bad=0 stem set
  f="$(reads_file "$run")" || return 0
  set="$(review_set "$run")"
  local err; err() { echo "reads: $set: line $n: $*" >&2; bad=1; }
  local -a sels=() fixtures=() others=()
  local need_fix=0 need_cli=0 whole_cli=0 loaded_cli=0
  while IFS= read -r line || [ -n "$line" ]; do
    n=$((n + 1)); line="${line%%#*}"
    kind=""; a=""; b=""; c=""; rest=""
    read -r kind a b c rest <<<"$line" || true
    [ -n "$kind" ] || continue
    case "$kind" in
      path)
        if [ -z "$a" ] || [ -n "$b" ]; then err "path takes one path"; continue; fi
        case "$a" in /*|../*|*/../*|*/..|..|.|./*|*'*'*) err "path '$a' is not a path inside the checkout (no leading /, no .., no *)"; continue ;; esac
        reads_has_path "$a" || { err "path '$a' names no file of the checkout"; continue; }
        sels+=("${a%/}") ;;
      fixture)
        if [ -z "$a" ] || [ -n "$b" ]; then err "fixture takes one path"; continue; fi
        case "$a" in tests/fixtures/*) ;; *) err "fixture '$a' is not under tests/fixtures/"; continue ;; esac
        [[ -v READS_FILES["$a"] ]] || { err "fixture '$a' is not a file of the checkout"; continue; }
        fixtures+=("$a") ;;
      output)
        if [ -z "$a" ] || [ -z "$b" ] || [ -z "$c" ] || [ -n "$rest" ]; then err "output takes <ir|lean|manifest> <compiler> <fixture path>"; continue; fi
        [[ "$REVIEW_READS_KINDS" == *" $a "* ]] || { err "output kind '$a' is not one of:$REVIEW_READS_KINDS"; continue; }
        [[ "$REVIEW_READS_COMPILERS" == *" $b "* ]] || { err "output compiler '$b' is not one of:$REVIEW_READS_COMPILERS"; continue; }
        case "$c" in tests/fixtures/*) ;; *) err "output fixture '$c' is not under tests/fixtures/"; continue ;; esac
        [[ -v READS_FILES["$c"] ]] || { err "output fixture '$c' is not a file of the checkout"; continue; }
        stem="$(reads_stem "$c")"
        if ! { reads_has_path "tests/fixtures/expected/$a/$b/$stem" || reads_has_glob "tests/fixtures/expected/$a/$b/$stem."; }; then
          err "output $a $b $c: the checkout holds no golden tests/fixtures/expected/$a/$b/$stem*"; continue
        fi
        fixtures+=("$c"); sels+=("tests/fixtures/expected/$a/$b/$stem" "tests/fixtures/expected/$a/$b/$stem.*") ;;
      cli)
        if [ "$a" = loaded ] && [ -z "$b" ]; then others+=("cli loaded"); loaded_cli=1
        elif [ -n "$a" ]; then err "cli takes nothing"; continue
        else others+=(cli); whole_cli=1; fi ;;
      status)
        if [ -n "$b" ]; then err "status takes milestone or waiting"; continue; fi
        case "$a" in milestone|waiting) others+=("status $a") ;; *) err "status '$a' is not milestone or waiting"; continue ;; esac ;;
      *) err "'$kind' is not path, fixture, output, cli or status" ;;
    esac
  done < "$f"
  [ "$bad" = 0 ] || return 1
  [ "${#fixtures[@]}" = 0 ] || need_fix=1
  [[ "$whole_cli" == 0 && "$loaded_cli" == 0 ]] || need_cli=1
  if [[ "$whole_cli" == 1 && "$loaded_cli" == 1 ]]; then
    err "cli and cli loaded cannot be combined"; return 1
  fi
  { printf 'sel %s\n' "${sels[@]}"
    printf 'sel tests/fixtures/review/%s\n' "$set"
    local x; for x in ${fixtures[@]+"${fixtures[@]}"}; do printf 'fixture %s\nsel %s\n' "$x" "$x"; done
    if [ "$need_fix" = 1 ]; then printf 'sel versions.toml\nsel gradle/libs.versions.toml\n'; fi
    if [ "$need_fix" = 1 ] || [ "$need_cli" = 1 ]; then printf 'sel bin/achates\n'; fi
    printf '%s\n' ${others[@]+"${others[@]}"}
  } | sed '/^sel $/d' | LC_ALL=C sort -u
}

# tree_pick <selections, one per line>: the lines of MEMO_FILES format on stdin whose path is a selection, is under one (a directory) or starts with one
# that ends in * (a prefix). Selections that are empty select nothing.
tree_pick() {
  awk -v sel="$1" '
    BEGIN {
      n = split(sel, s, "\n")
      for (i = 1; i <= n; i++) {
        p = s[i]; if (p == "") continue
        if (substr(p, length(p)) == "*") {
          p = substr(p, 1, length(p) - 1); prefixes[p] = 1; lengths[length(p)] = 1
        } else exact[p] = 1
      }
    }
    { path = ($1 == "gone") ? substr($0, 6) : substr($0, 67)
      picked = (path in exact); ancestor = path
      while (!picked && sub(/\/[^/]*$/, "", ancestor)) picked = (ancestor in exact)
      if (!picked) for (size in lengths) if (substr(path, 1, size) in prefixes) { picked = 1; break }
      if (picked) print
    }'
}

# reads_sels <run.sh>: the selections of the declaration (parse's `sel` lines, without the word).
reads_sels() { reads_parse "$1" | sed -n 's/^sel //p'; }

# reads_key <run.sh>: the memo key's tree hash of a set with a declaration (memo_prepare must have run): the declared files with their contents, the
# part of STATUS.md declared, the CLI's install key when it is declared, and the tool versions. Fails (and says why) on a declaration that is wrong.
reads_key() {
  local entries files extra="reads-v1" sels
  entries="$(reads_parse "$1")" || return 1
  sels="$(sed -n 's/^sel //p' <<<"$entries")"
  files="$(printf '%s\n' "$MEMO_FILES" | tree_pick "$sels")"
  if grep -qx 'status waiting' <<<"$entries"; then extra+=$'\n'"$(status_part)"
  elif grep -qx 'status milestone' <<<"$entries"; then extra+=$'\nSTATUS.md milestone: '"$(review_milestone .)"; fi
  if grep -qx 'cli' <<<"$entries"; then extra+=$'\ncli: '"$(install_key)"; fi
  if grep -qx 'cli loaded' <<<"$entries"; then
    [ -n "${2:-}" ] || { echo 'reads: cli loaded needs an install inventory key' >&2; return 1; }
    extra+=$'\ncli loaded: '"$2"$'\nreducer: '"$(reads_reducer_key)"
    extra+=$'\nJAVA_OPTS: '"${JAVA_OPTS:-}"
  fi
  tree_hash "$files
$extra" "$MEMO_VERSIONS"
}

# ---- the deep tier's proof of a declaration ---------------------------------------------------------------------------

# reads_scratch_make <run.sh>: a copy of the checkout that holds what the set declares and nothing else; prints its directory. The files are those of
# git's immutable tier table (tracked or not, ignored excepted), selected by the declaration. An install is copied; fixture outputs are kept
# only for declared fixtures in whole/guarded worlds. STATUS.md is the declared part; a repository of its own (git init).
# Without either CLI form, bin/achates is scripts/declared-cli.sh and .achates-declared lists what it may be given.
reads_scratch_make() {
  local run="$1" hint="${2:-whole}" entries scratch f stem d guard fx c
  entries="$(reads_parse "$run")" || return 1
  guard="$REVIEW_READS_DIR/declared-cli.sh"
  # Parent searches (fixtures' versions.toml as well as git) must not reach
  # the checkout. This world is a sibling of other temporary worlds, not a
  # descendant of the repository or its memo store.
  scratch="$(mktemp -d /tmp/achates-reads.XXXXXX)" || return 1
  printf '%s\n' "$MEMO_FILES" | tree_pick "$(sed -n 's/^sel //p' <<<"$entries")" | cut -c67- \
    | while IFS= read -r f; do if [ -f "$f" ]; then printf '%s\0' "$f"; fi; done | xargs -0 -r cp -pL --parents -t "$scratch" || { scratch_drop "$scratch"; return 1; }
  # No ignored output, including Gradle build/libs and the checkout's .lake,
  # enters this world. Only the install and the justified fixture outputs do.
  if grep -qE '^(cli( loaded)?|fixture .+)$' <<<"$entries"; then
    if grep -qx 'cli loaded' <<<"$entries"; then
      [[ -n "${READS_INSTALL_INDEX:-}" ]] || { echo 'reads: cli loaded needs a prepared install inventory' >&2; scratch_drop "$scratch"; return 1; }
      reads_install copy "$READS_INSTALL_INDEX" "$hint" "$scratch/frontend/cli/build/install/achates" || { scratch_drop "$scratch"; return 1; }
    elif [[ -d frontend/cli/build/install/achates ]]; then
      mkdir -p "$scratch/frontend/cli/build/install/achates"
      cp -pLr frontend/cli/build/install/achates/{bin,lib} "$scratch/frontend/cli/build/install/achates/" || { scratch_drop "$scratch"; return 1; }
    fi
  fi
  : > "$scratch/.achates-declared"
  while IFS= read -r fx; do
    [ -n "$fx" ] || continue
    stem="$(reads_stem "$fx")"
    for d in build/fixtures build/fixtures-lean; do
      if grep -qx 'cli loaded' <<<"$entries"; then continue; fi
      for c in "$d"/*/; do
        [ ! -e "$c$stem" ] || cp -pLr --parents "$c$stem" "$scratch/" || { scratch_drop "$scratch"; return 1; }
      done
      printf '%s\n%s\n' "$d/*/$stem" "$d/*/$stem/*" >> "$scratch/.achates-declared"
    done
    printf '%s\n' "$fx" >> "$scratch/.achates-declared"
  done < <(sed -n 's/^fixture //p' <<<"$entries")
  sed -n 's/^sel \(tests\/fixtures\/expected\/.*\)$/\1/p' <<<"$entries" | while IFS= read -r f; do
    case "$f" in *'*') printf '%s\n' "$f" ;; *) printf '%s\n%s\n' "$f" "$f/*" ;; esac
  done >> "$scratch/.achates-declared"
  if ! grep -qxE 'cli( loaded)?' <<<"$entries" && [ -f bin/achates ]; then
    mkdir -p "$scratch/bin"; cp -a bin/achates "$scratch/bin/achates.real"; cp -a "$guard" "$scratch/bin/achates"
  fi
  chmod -R u+w "$scratch"
  git init -q "$scratch"
  if grep -qx 'status waiting' <<<"$entries"; then review_status copy . > "$scratch/STATUS.md"
  elif grep -qx 'status milestone' <<<"$entries"; then sed -n '/^\*\*Milestone:\*\*/{p;q}' STATUS.md > "$scratch/STATUS.md"; fi
  echo "$scratch"
}

# reads_prove <run.sh>: run the set once in that copy, as `bash run.sh .` does in the gate; it passes when the set passes there.
reads_prove() {
  local run="$1" scratch rc hint=whole state loaded=0
  if grep -qx 'cli loaded' < <(reads_parse "$run"); then
    loaded=1
    reads_install_prepare || return 1
    state="$(reads_loaded_state "$run")"
    hint="$(reads_loaded_hint "$run" "$state")" || hint=""
    hint="${hint:-whole}"
  fi
  scratch="$(reads_scratch_make "$run" "$hint")" || return 1
  ( cd "$scratch" && unset JAVA_TOOL_OPTIONS JDK_JAVA_OPTIONS _JAVA_OPTIONS ACHATES_OPTS
    export ACHATES_NO_REBUILD=1
    [[ "$loaded" == 0 ]] || short_jvm
    bash "$run" . ); rc=$?
  scratch_drop "$scratch"
  return "$rc"
}

# reads_declared_sets: the paths of the run.sh of the sets that have a declaration.
reads_declared_sets() { local run; for run in $(review_runs); do reads_file "$run" > /dev/null && echo "$run"; done; return 0; }

. "$REVIEW_READS_DIR/review-loaded.sh"

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  case "${1:-}" in
    --self-test) bash "$REVIEW_READS_DIR/review-reads-test.sh" && exec bash "$REVIEW_READS_DIR/review-loaded-test.sh" ;;
    *) echo 'usage: scripts/review-reads.sh --self-test' >&2; exit 2 ;;
  esac
fi
