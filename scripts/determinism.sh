#!/usr/bin/env bash
# The determinism check (PLAN §1.2): the IR of every active fixture, and the Lake package emitted from it, each written by
# two separate processes, are byte for byte the same. (`achates extract` twice on one input is the acceptance line of
# M1-T2b and `achates lean` twice that of M1-T6b; this is the whole fixture tree.)
# Run `bin/achates fixtures build --out build/fixtures` first.
#
# Keyed per fixture and its directory (PLAN §10.3, M3-T13a): a fixture's pass is recorded under the SHA-256 of what its IR and Lean are made of and of nothing
# else: its source, its class files under every compiler, the listing of its parts (`achates fixtures list --json`: the judged methods, which the milestone
# and STATUS.md's waiting lines decide), the build of the CLI (its jars) and **what the other fixtures of its directory are**. The Lean that is compared is
# written in packs of the fixtures of one directory and compiler (`PackagePlan`, sixteen at most, whose classes are disjoint), so a fixture's bytes depend on
# the others of its pack: a pass of a fixture checked among other fixtures is no pass of it among these. The unit that runs is therefore a directory: when one
# fixture of a directory has no record, every fixture of it is run, named together, and every one is recorded. A fixture of another directory, a note or a
# document does not make it run again. A failure is never recorded.
# GATE_FRESH=1 (make deep) ignores the records.
#   scripts/determinism.sh               the check
#   scripts/determinism.sh --self-test   with a CLI that is a script, in a scratch directory
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=scripts/memo.sh
. "$here/memo.sh"
cd "${DET_ROOT:-$here/..}"
cli="${ACHATES_CLI:-bin/achates}"

# cli_id: what the CLI is built from: the start script and, for each jar of the install, the name, size and CRC of its entries (not the bytes of the jar, which
# hold the time each entry was written, so that a rebuild of the same sources is the same CLI; DET_CLI_ID stands for it in the self-test).
# A key that cannot be computed is a miss (docs/testing.md section 8): cli_id fails (and prints nothing) when the install is absent, has no jar, or `unzip` cannot read
# a jar; the check then runs every fixture and records nothing.
cli_id() {
  if [ -n "${DET_CLI_ID:-}" ]; then echo "$DET_CLI_ID"; return; fi
  local text j entries
  text="$(cd frontend/cli/build/install/achates 2>/dev/null || exit 1
          sha256sum < bin/achates || exit 1
          ls lib/*.jar > /dev/null 2>&1 || exit 1
          for j in lib/*.jar; do
            entries="$(unzip -v "$j")" || exit 1
            echo "$j"; awk '$7 ~ /^[0-9a-f]{8}$/ { print $1, $7, $8 }' <<<"$entries" | sort
          done)" || return 1
  sha256sum <<<"$text"
}

# fixture_rows: one line for each active fixture: "<key>\t<path>\t<its listing>".
fixture_rows() { "$cli" fixtures list --json | jq -r '.fixtures[] | select(.active) | [.key, .path, tojson] | @tsv'; }

# dir_part <key> <dir listings>: what the directory of the fixture is, for its key: the class files of every fixture of the directory under every compiler, the
# sources and the listings of its fixtures (the pack is made of these).
dir_part() {
  local rest dir
  rest="${1%.*}"; dir="${rest%/*}"
  { for c in javac ecj kotlinc assembler; do
      [ -d "build/fixtures/$c/$dir" ] && { echo "$c"; find "build/fixtures/$c/$dir" -type f -print0 | sort -z | xargs -0 -r sha256sum; }
    done
    printf '%s\n' "$2"
  } | sha256sum
}

# fixture_key <key> <path> <listing> <cli id> <dir part>: the memo key of the fixture's pass.
fixture_key() {
  local rest="${1%.*}" classes
  classes="$( cd build/fixtures 2>/dev/null && for c in javac ecj kotlinc assembler; do
                [ -d "$c/$rest" ] && { echo "$c"; find "$c/$rest" -type f -print0 | sort -z | xargs -0 -r sha256sum; }
              done | sha256sum )"
  memo_key "determinism check fixture" "$4" "$(sha256sum < "$2")" "$3" "$classes" "$5"
}

check() {
  local a b c d pids=() bad=0 pid cid unkeyed=0 total=0 hit=0 key path obj entry dir i n
  local -a stale=() entries=() keys=() paths=() objs=() dirs=() entryOf=()
  local -A dirListing=() dirPart=() dirStale=()
  cid="$(cli_id)" || { cid=""; unkeyed=1; }
  while IFS=$'\t' read -r key path obj; do
    keys+=("$key"); paths+=("$path"); objs+=("$obj"); dir="${key%.*}"; dirs+=("${dir%/*}")
    dirListing["${dir%/*}"]+="$obj $(sha256sum < "$path")"$'\n'
  done < <(fixture_rows)
  total="${#keys[@]}"
  if [ "$total" = 0 ]; then echo "determinism: no active fixture" >&2; return 1; fi
  for dir in "${!dirListing[@]}"; do
    n=0; while [ "$n" -lt "$total" ]; do [ "${dirs[$n]}" = "$dir" ] && { dirPart[$dir]="$(dir_part "${keys[$n]}" "${dirListing[$dir]}")"; break; }; n=$((n + 1)); done
  done
  for ((i = 0; i < total; i++)); do
    entryOf[i]="$(memo_path "$(fixture_key "${keys[$i]}" "${paths[$i]}" "${objs[$i]}" "$cid" "${dirPart[${dirs[$i]}]}")")"
    if [ "${GATE_FRESH:-0}" = 1 ] || [ "$unkeyed" = 1 ] || [ ! -f "${entryOf[$i]}" ]; then dirStale["${dirs[$i]}"]=1; fi
  done
  # a directory with a fixture with no record is run whole: its pack is what is compared
  for ((i = 0; i < total; i++)); do
    if [ -n "${dirStale[${dirs[$i]}]:-}" ]; then stale+=("${paths[$i]}"); entries+=("${entryOf[$i]}"); else hit=$((hit + 1)); fi
  done
  if [ "${#stale[@]}" = 0 ]; then
    echo "determinism: $total fixture(s), all with a recorded pass (same sources, class files, listings, directories and CLI build)"
    return 0
  fi
  local args=()
  [ "${#stale[@]}" = "$total" ] || args=("${stale[@]}")     # every fixture is the same as none named
  a="$(mktemp -d)"; b="$(mktemp -d)"; c="$(mktemp -d)"; d="$(mktemp -d)"
  trap 'rm -rf "$a" "$b" "$c" "$d"' RETURN
  # The four runs are separate processes that read build/fixtures and write each to its own directory, so they run at once (the
  # second gate run, with the cores free, then takes the time of one; M2-T9).
  "$cli" fixtures ir --out "$a" "${args[@]}" > /dev/null & pids+=($!)
  "$cli" fixtures ir --out "$b" "${args[@]}" > /dev/null & pids+=($!)
  "$cli" fixtures lean --out "$c" "${args[@]}" > /dev/null & pids+=($!)
  "$cli" fixtures lean --out "$d" "${args[@]}" > /dev/null & pids+=($!)
  for pid in "${pids[@]}"; do wait "$pid" || bad=1; done
  [ "$bad" = 0 ] || return 1
  if diff -r "$a" "$b" && diff -r "$c" "$d"; then
    echo "determinism: $(find "$a" -type f -name '*.ir.json' | wc -l) IR document(s), $(find "$a" -type f -name '*.manifest.json' | wc -l) manifest(s) and $(find "$c" -type f | wc -l) package file(s) identical in two runs, for ${#stale[@]} of $total fixture(s); $hit with a recorded pass"
  else
    echo "determinism: the two runs differ" >&2
    return 1
  fi
  [ "$unkeyed" = 0 ] || { echo "determinism: the CLI's build could not be read (unzip, or no install): nothing recorded"; return 0; }
  for entry in "${entries[@]}"; do memo_record "$entry" "determinism check fixture"; done
}

self_test() {
  local t bad=0 root rc
  t="$(mktemp -d)"; trap 'rm -rf "$t"' RETURN
  root="$t/root"
  local n d
  # A and B are in one directory (one pack), C in another
  for n in A B C; do
    d=x; [ "$n" = C ] && d=y
    mkdir -p "$root/tests/fixtures/java/$d" "$root/build/fixtures/javac/java/$d/$n/x"
    echo "class $n" > "$root/tests/fixtures/java/$d/$n.java"
    echo "classfile $n" > "$root/build/fixtures/javac/java/$d/$n/x/$n.class"
  done
  # a CLI that is a script: `fixtures list --json` prints a listing of the fixtures (listing.txt holds a word for each), `fixtures ir|lean --out D [PATH...]` writes a
  # file for each fixture named (all when none), the same text every time unless the source says FLAKY
  cat > "$t/cli" <<'SH'
#!/usr/bin/env bash
root="$DET_ROOT"
if [ "$1 $2" = "fixtures list" ]; then
  printf '{"fixtures":['; sep=""
  for f in "$root"/tests/fixtures/java/*/*.java; do
    n="$(basename "$f" .java)"; d="$(basename "$(dirname "$f")")"
    printf '%s{"key":"java/%s/%s.java","path":"tests/fixtures/java/%s/%s.java","active":true,"w":"%s"}' "$sep" "$d" "$n" "$d" "$n" "$(cat "$root/listing.$n" 2>/dev/null)"; sep=","
  done
  printf ']}\n'; exit 0
fi
kind="$2"; out="$4"; shift 4
files=("$@"); named=$#; [ "${#files[@]}" -gt 0 ] || files=("$root"/tests/fixtures/java/*/*.java)
echo "$kind named=$named $(for f in "${files[@]}"; do basename "$f"; done | tr '\n' ' ')" >> "$root/calls"
for f in "${files[@]}"; do
  n="$(basename "$f" .java)"
  { echo "$kind of $(cat "$f")"; if grep -q FLAKY "$f"; then echo "$RANDOM$RANDOM"; fi; } > "$out/$n.out"
done
SH
  chmod +x "$t/cli"
  export DET_ROOT="$root" ACHATES_CLI="$t/cli" ACHATES_CACHE="$t/cache" DET_CLI_ID="cli-1"
  check_ok() { if [ "$2" = 0 ]; then echo "self-test ok: $1"; else echo "self-test FAIL: $1"; bad=1; fi; }
  calls() { [ -f "$root/calls" ] && wc -l < "$root/calls" || echo 0; }
  run() { bash "$here/determinism.sh" > "$t/log" 2>&1; }
  run; rc=$?
  check_ok "a first run checks every fixture, with no path named" "$([ "$rc" = 0 ] && [ "$(calls)" = 4 ] && [ "$(grep -c 'named=0' "$root/calls")" = 4 ] && echo 0 || echo 1)"
  run; rc=$?
  check_ok "a second run runs nothing, and says so" "$([ "$rc" = 0 ] && [ "$(calls)" = 4 ] && grep -q 'all with a recorded pass' "$t/log" && echo 0 || echo 1)"
  echo "a note" > "$root/NOTE.md"; mkdir -p "$root/docs"; echo "x" > "$root/docs/n.md"
  run; check_ok "a note or a document runs nothing" "$([ "$(calls)" = 4 ] && echo 0 || echo 1)"
  echo "classfile B changed" > "$root/build/fixtures/javac/java/x/B/x/B.class"
  run; rc=$?
  check_ok "a changed class file runs the fixtures of its directory (its pack), named together, and not the others" "$([ "$rc" = 0 ] && [ "$(calls)" = 8 ] && [ "$(tail -n 4 "$root/calls" | grep -c 'named=2 A.java B.java $')" = 4 ] && echo 0 || echo 1)"
  echo "class C changed" > "$root/tests/fixtures/java/y/C.java"
  run; check_ok "a changed source runs that fixture's directory only (C is alone in its)" "$([ "$(calls)" = 12 ] && [ "$(tail -n 4 "$root/calls" | grep -c 'named=1 C.java $')" = 4 ] && echo 0 || echo 1)"
  echo "other" > "$root/listing.A"
  run; check_ok "a changed listing runs the fixtures of its directory" "$([ "$(calls)" = 16 ] && [ "$(tail -n 4 "$root/calls" | grep -c 'named=2 A.java B.java $')" = 4 ] && echo 0 || echo 1)"
  echo "class D" > "$root/tests/fixtures/java/x/D.java"; mkdir -p "$root/build/fixtures/javac/java/x/D/x"; echo "classfile D" > "$root/build/fixtures/javac/java/x/D/x/D.class"
  run; check_ok "a fixture added to a directory runs the whole directory: the pack it joins is another pack" "$([ "$(calls)" = 20 ] && [ "$(tail -n 4 "$root/calls" | grep -c 'named=3 A.java B.java D.java $')" = 4 ] && echo 0 || echo 1)"
  DET_CLI_ID="cli-2" run; check_ok "another build of the CLI runs every fixture" "$([ "$(calls)" = 24 ] && echo 0 || echo 1)"
  DET_CLI_ID="cli-2" GATE_FRESH=1 run; check_ok "GATE_FRESH=1 runs every fixture although each has a record" "$([ "$(calls)" = 28 ] && echo 0 || echo 1)"
  echo "class B FLAKY" > "$root/tests/fixtures/java/x/B.java"
  DET_CLI_ID="cli-2" run; rc=$?
  check_ok "a fixture whose two runs differ fails the check" "$([ "$rc" != 0 ] && grep -q 'the two runs differ' "$t/log" && echo 0 || echo 1)"
  DET_CLI_ID="cli-2" run; rc=$?
  check_ok "a failure is never recorded" "$([ "$rc" != 0 ] && echo 0 || echo 1)"
  [ "$bad" = 0 ] && echo "determinism self-test: all ok"
  return "$bad"
}

if [ "${1:-}" = --self-test ]; then self_test; exit $?; fi
check
