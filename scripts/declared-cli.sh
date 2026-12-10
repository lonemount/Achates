#!/usr/bin/env bash
# The CLI of the deep tier's proof of a review set's declaration (scripts/review-reads.sh), installed as bin/achates in the copy of a set that does
# not declare `cli`; the real launcher is bin/achates.real beside it. The set's key then holds the golden files of the fixtures it declares and
# not the CLI's build, so the CLI may only be asked for what those files stand for: `extract`, `lean`, `fixtures ir|lean|build`, `--version`, on
# declared fixtures, their class files and their goldens. Anything else exits 97 and says why. The list of what is declared is .achates-declared,
# one shell pattern per line, relative to the copy.
set -u
self="$(readlink -f "${BASH_SOURCE[0]}")"
root="$(dirname "$(dirname "$self")")"
declared="$root/.achates-declared"

refuse() { echo "achates (declaration proof): $*" >&2; exit 97; }

case "${1:-}" in
  --version|-V|--help|-h) ;;
  extract|lean) ;;
  fixtures) case "${2:-}" in ir|lean|build) ;; *) refuse "'fixtures ${2:-}' is not a command that a golden file stands for: the set must declare 'cli'" ;; esac ;;
  *) refuse "'${1:-}' is not a command that a golden file stands for (extract, lean, fixtures ir|lean|build): the set must declare 'cli'" ;;
esac

is_declared() {   # is_declared <path relative to the copy>
  local pat
  while IFS= read -r pat; do
    [ -n "$pat" ] || continue
    # shellcheck disable=SC2053
    [[ "$1" == $pat ]] && return 0
  done < "$declared"
  return 1
}

skip=0
words=1; [ "${1:-}" != fixtures ] || words=2   # the command words are not paths (`lean` is also a directory of the checkout)
for a in "${@:$((words + 1))}"; do
  if [ "$skip" = 1 ]; then skip=0; continue; fi       # the value of --out is where the output goes
  case "$a" in
    --out|-o) skip=1; continue ;;
    -*) continue ;;
  esac
  case "$a" in /*) abs="$a" ;; *) abs="$PWD/$a" ;; esac
  abs="$(realpath -m -- "$abs")"
  case "$abs" in
    "$root"/*)
      rel="${abs#"$root"/}"
      if is_declared "$rel"; then continue; fi
      case "$rel" in
        tests/fixtures/*) refuse "$rel is a fixture (or a file under tests/fixtures) that the set does not declare: declare it with 'fixture' or 'output', or declare 'cli'" ;;
      esac
      [ ! -e "$abs" ] || refuse "$rel is an input that is no declared fixture, class file or golden: the set must declare 'cli'" ;;
    *)
      [ ! -e "$abs" ] || refuse "$a is an input outside the checkout, so no declared fixture: the set must declare 'cli'" ;;
  esac
done

exec "$root/bin/achates.real" "$@"
