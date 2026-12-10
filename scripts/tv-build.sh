#!/usr/bin/env bash
# Build and audit the translation-validation modules of fixture packages (M12-T6a).
#
#   scripts/tv-build.sh [--fixtures GLOB] [--affected-since REV]
#   scripts/tv-build.sh --key [the same selection options]
#   scripts/tv-build.sh --self-test
#
# A fixture package is the compiled fixture at build/fixtures/<compiler>/<stem>, paired with
# tests/fixtures/expected/{ir,manifest}/<compiler>/<stem>.*.  Its singleton Lake package is
# generated under build/tv-packages, so its Ir.sha256 is the digest of that fixture's golden
# rather than the digest of a build-only multi-fixture pack.  Each passing package is memoized
# under the compiled package tree, its golden and manifest, both Lean libraries, the generator
# and audit tools, and this script, by a run whose two digests of the checkout's build are equal.
# A failure is never memoized, and neither is a pass of a run that the digest's rule fails.
set -uo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
script="$here/scripts/tv-build.sh"
root="$here"
fixture_glob='*'
affected_since=""
mode=run

usage() {
  echo "usage: scripts/tv-build.sh [--root DIR] [--fixtures GLOB] [--affected-since REV] | --key [same options] | --self-test" >&2
  exit 2
}

while [ $# -gt 0 ]; do
  case "$1" in
    --root) [ $# -ge 2 ] || usage; root="$(cd "$2" 2>/dev/null && pwd)" || usage; shift 2 ;;
    --fixtures) [ $# -ge 2 ] || usage; fixture_glob="$2"; shift 2 ;;
    --affected-since) [ $# -ge 2 ] || usage; affected_since="$2"; shift 2 ;;
    --key) mode=key; shift ;;
    --worker) mode=worker; shift; break ;;
    --self-test) mode=selftest; shift; [ $# = 0 ] || usage ;;
    *) usage ;;
  esac
done

cli="${TV_CLI:-$root/bin/achates}"
lake="${TV_LAKE:-$here/scripts/lake.sh}"
statements="${TV_CHECK_STATEMENTS:-$here/scripts/check_statements.lean}"
axioms="${TV_AUDIT_AXIOMS:-$here/scripts/audit-axioms.sh}"
proof_check="${TV_CHECK_PROOF:-$here/scripts/check-proof-statements.sh}"
validation="${TV_VALIDATION:-$root/scripts/tv-check.sh}"
expected="${TV_EXPECTED:-$root/tests/fixtures/expected}"
built="${TV_BUILT:-$root/build/fixtures}"
out_root="${TV_OUT:-$root/build/tv-packages}"
report_root="${TV_REPORTS:-$root/build/tv-reports}"
cache_root="${TV_CACHE:-${ACHATES_CACHE:-$root/.achates-cache}/tv}"

hash_tree() { # hash_tree <path>...
  local p
  for p in "$@"; do
    if [ -f "$p" ]; then printf 'f %s\0' "$p"; sha256sum < "$p"
    elif [ -d "$p" ]; then
      find -P "$p" -type f -print0 | LC_ALL=C sort -z | while IFS= read -r -d '' f; do
        printf 'f %s\0' "$f"; sha256sum < "$f"
      done
    else printf 'absent %s\n' "$p"; fi
  done | sha256sum | cut -c1-64
}

checkout_replay_digest() {
  {
    find -P "$root/lean" -type f -name '*.olean' -print0 | LC_ALL=C sort -z | while IFS= read -r -d '' f; do
      printf 'f %s\0' "$f"
      sha256sum < "$f"
    done
    printf 'f %s\0' "$root/lean/AchatesProof/TvCheck/Main.lean"
    sha256sum < "$root/lean/AchatesProof/TvCheck/Main.lean"
  } | sha256sum | cut -c1-64
}

replay_library() {
  local log="$report_root/library-replay.log" rc
  bash "$lake" --root "$root" -C "$root/lean" env lean --run "$root/lean/AchatesProof/TvCheck/Main.lean" \
    --replay-modules AchatesProof > "$log" 2>&1; rc=$?
  if [ "$rc" = 0 ] && [ "$(wc -l < "$log")" = 1 ] \
      && grep -Eq '^replay: ok: [0-9]+ declarations of [0-9]+ modules replayed from the toolchain, [0-9]+ unsafe or partial not added, [0-9]+ duplicate theorems checked and dropped$' "$log"; then
    cat "$log"
    return 0
  fi
  echo "tv-build: FAIL: the library replay" >&2
  sed -n '1,20p' "$log" >&2
  return 1
}

base_key() {
  local -a deps
  if [ -n "${TV_DEP_ROOTS:-}" ]; then read -r -a deps <<< "$TV_DEP_ROOTS"
  else
    deps=("$root/lean/AchatesExec.lean" "$root/lean/AchatesExec" "$root/lean/AchatesProof.lean" "$root/lean/AchatesProof"
      "$root/lean/lakefile.toml" "$root/lean/lake-manifest.json" "$root/lean/lean-toolchain" "$root/frontend"
      "$script" "$lake" "$statements" "$axioms" "$proof_check" "$validation" "$cli" "$here/scripts/proof-suite.sh" "$root/docs/promise/proof-templates.md")
  fi
  { hash_tree "${deps[@]}"; "$cli" --version 2>&1 || true; bash "$lake" --root "$root" --version 2>&1 || true; java -version 2>&1 || true; } | sha256sum | cut -c1-64
}

all_units() {
  local ir unit
  [ -d "$expected/ir" ] || return 0
  while IFS= read -r -d '' ir; do
    unit="${ir#"$expected/ir/"}"; unit="${unit%.ir.json}"
    [ -d "$built/$unit" ] || continue
    [[ "$unit" == $fixture_glob ]] || continue
    printf '%s\n' "$unit"
  done < <(find -P "$expected/ir" -type f -name '*.ir.json' -print0 | LC_ALL=C sort -z)
}

selected_units() {
  local units u
  units="$(all_units)"
  [ -n "$affected_since" ] || { printf '%s\n' "$units" | sed '/^$/d'; return; }
  local affected
  affected="$($cli affected --root "$root" --built "$built" --since "$affected_since" --generated 0 --list tv-units)" || return 2
  while IFS= read -r u; do
    [ -n "$u" ] && grep -qxF "$u" <<< "$affected" && printf '%s\n' "$u"
  done <<< "$units"
  return 0
}

selection_key() {
  local base units unit ir mf
  base="$(base_key)" || return 1
  units="$(selected_units)" || return $?
  {
    printf '%s\nfixtures=%s\naffected=%s\n' "$base" "$fixture_glob" "$affected_since"
    while IFS= read -r unit; do
      [ -n "$unit" ] || continue
      ir="$expected/ir/$unit.ir.json"; mf="$expected/manifest/$unit.manifest.json"
      printf '%s\n' "$unit"; hash_tree "$built/$unit" "$ir" "$mf"
    done <<< "$units"
  } | sha256sum | cut -c1-64
}

uncovered_kinds() { # uncovered_kinds <Tv.lean>: kind<TAB>count
  awk '
    /^-- tv-kinds: / { kinds = substr($0, 14); next }
    /^-- tv-covered: no$/ {
      n = split(kinds, a, /, */)
      for (i = 1; i <= n; i++) if (a[i] != "") count[a[i]]++
    }
    END { for (k in count) printf "%s\t%d\n", k, count[k] }
  ' "$1" | LC_ALL=C sort
}

worker() { # remaining args: <base key> <unit> (xargs appends the unit)
  [ $# = 2 ] || exit 2
  local base="$1" unit="$2" ir="$expected/ir/$2.ir.json" mf="$expected/manifest/$2.manifest.json"
  local package="$out_root/$2" tag result log listing key memo rc accepted theorems
  tag="$(printf '%s' "$unit" | sha256sum | cut -c1-20)"
  result="$report_root/$tag.result"; log="$report_root/$tag.log"; listing="$report_root/$tag.listing"
  key="$(printf '%s\0%s\0%s\0' "$base" "$unit" "$(hash_tree "$built/$unit" "$ir" "$mf")" | sha256sum | cut -c1-64)"
  memo="$cache_root/${key:0:2}/$key"
  if [ -s "$memo" ]; then cp "$memo" "$result"; printf 'memoized\t%s\n' "$unit" >> "$result"; exit 0; fi
  mkdir -p "$package" "$report_root" "$(dirname "$memo")"
  : > "$log"
  if ! "$cli" lean --lean-dir "$root/lean" --manifest "$mf" --out "$package" "$ir" >> "$log" 2>&1; then
    printf 'fail\t%s\tgeneration\n' "$unit" > "$result"; exit 0
  fi
  if ! bash "$lake" --root "$root" -C "$package" build Types Consts Funs Ir Tv >> "$log" 2>&1; then
    printf 'fail\t%s\tlake build Types Consts Funs Ir Tv\n' "$unit" > "$result"; exit 0
  fi
  if ! bash "$validation" --package "$package" --manifest "$mf" --ir "$ir" >> "$log" 2>&1; then
    printf 'fail\t%s\tvalidation check\n' "$unit" > "$result"; exit 0
  fi
  if ! bash "$lake" --root "$root" -C "$package" env lean --run "$statements" Types Consts Funs Ir Tv \
      --manifest Ir.doc "$mf" "$ir" > "$listing" 2>> "$log"; then
    printf 'fail\t%s\tstatement listing\n' "$unit" > "$result"; exit 0
  fi
  if ! bash "$axioms" "$listing" >> "$log" 2>&1; then
    printf 'fail\t%s\taxiom audit (standard axioms and bv_decide certificates)\n' "$unit" > "$result"; exit 0
  fi
  if ! bash "$proof_check" --decide --root "$root" --listing "$listing" >> "$log" 2>&1; then
    printf 'fail\t%s\tmanifest words or statement audit\n' "$unit" > "$result"; exit 0
  fi
  accepted="$(grep -c '^entry' "$listing" || true)"; theorems="$(grep -c '^tv' "$listing" || true)"
  {
    printf 'ok\t%s\t%s\t%s\n' "$unit" "$accepted" "$theorems"
    while IFS=$'\t' read -r kind count; do [ -n "$kind" ] && printf 'uncovered\t%s\t%s\t%s\n' "$unit" "$kind" "$count"; done < <(uncovered_kinds "$package/Tv.lean")
  } > "$result"
  # The pass is stored by `run`, once the run's last digest of the checkout's build equals its first (M12-T9).
  printf '%s\n' "$memo" > "$report_root/$tag.memo"
}

run() {
  local units base jobs bad=0 packages accepted theorems failures memoized digest_before digest_after
  units="$(selected_units)" || { echo "tv-build: cannot select affected fixtures" >&2; return 2; }
  if [ -z "$units" ]; then
    if [ -n "$affected_since" ]; then
      printf 'tv-build summary\npackages\taccepted methods\ttheorems built\tfailures\tmemoized\n0\t0\t0\t0\t0\nuncovered methods by construct kind\nfailures by package and phase\n'
      echo "tv-build: no fixture package is affected since $affected_since" >&2; return 0
    fi
    echo "tv-build: no fixture package matches '$fixture_glob'" >&2; return 1
  fi
  rm -rf "$report_root"; mkdir -p "$report_root" "$out_root"
  if ! bash "$lake" --root "$root" -C "$root/lean" build AchatesProof AchatesProof.TvCheck.Main > "$report_root/library-build.log" 2>&1; then
    echo "tv-build: FAIL: cannot build the library replay program" >&2
    sed -n '1,20p' "$report_root/library-build.log" >&2
    return 1
  fi
  digest_before="$(checkout_replay_digest)" || { echo "tv-build: FAIL: cannot digest the checkout's replay inputs" >&2; return 1; }
  replay_library || return 1
  base="$(base_key)" || { echo "tv-build: cannot compute the memo key" >&2; return 2; }
  export TV_CLI="$cli" TV_LAKE="$lake" TV_CHECK_STATEMENTS="$statements" TV_AUDIT_AXIOMS="$axioms" TV_CHECK_PROOF="$proof_check" TV_VALIDATION="$validation"
  export TV_EXPECTED="$expected" TV_BUILT="$built" TV_OUT="$out_root" TV_REPORTS="$report_root" TV_CACHE="$cache_root" TV_DEP_ROOTS="${TV_DEP_ROOTS:-}"
  jobs="${JOBS:-3}"
  local unit xrc tag
  printf '%s\n' "$units" | tr '\n' '\0' | xargs -0 -n 1 -P "$jobs" bash "$script" --root "$root" --worker "$base"; xrc=$?
  while IFS= read -r unit; do
    [ -n "$unit" ] || continue
    tag="$(printf '%s' "$unit" | sha256sum | cut -c1-20)"
    [ -s "$report_root/$tag.result" ] || printf 'fail\t%s\tno verdict (the worker ended without a result; xargs exit %s)\n' "$unit" "$xrc" > "$report_root/$tag.result"
  done <<< "$units"
  digest_after="$(checkout_replay_digest)" || digest_after=""
  if [ -z "$digest_after" ] || [ "$digest_before" != "$digest_after" ]; then
    echo "tv-build: FAIL: the library's build changed during the run" >&2
    bad=1
  else
    # A pass is memoized only by a run whose library build did not change (M12-T9).
    local pending memo
    for pending in "$report_root"/*.memo; do
      [ -s "$pending" ] && [ -s "${pending%.memo}.result" ] || continue
      memo="$(cat "$pending")"
      mkdir -p "$(dirname "$memo")" && cp "${pending%.memo}.result" "$memo.tmp.$$" && mv "$memo.tmp.$$" "$memo"
    done
  fi
  packages="$(awk -F'\t' '$1=="ok" || $1=="fail" {n++} END {print n+0}' "$report_root"/*.result)"
  accepted="$(awk -F'\t' '$1=="ok" {s+=$3} END {print s+0}' "$report_root"/*.result)"
  theorems="$(awk -F'\t' '$1=="ok" {s+=$4} END {print s+0}' "$report_root"/*.result)"
  failures="$(awk -F'\t' '$1=="fail" {n++} END {print n+0}' "$report_root"/*.result)"
  memoized="$(awk -F'\t' '$1=="memoized" {n++} END {print n+0}' "$report_root"/*.result)"
  printf 'tv-build summary\npackages\taccepted methods\ttheorems built\tfailures\tmemoized\n%s\t%s\t%s\t%s\t%s\n' \
    "$packages" "$accepted" "$theorems" "$failures" "$memoized"
  echo 'uncovered methods by construct kind'
  awk -F'\t' '$1=="uncovered" {n[$3]+=$4} END {for (k in n) printf "%s\t%d\n", k, n[k]}' "$report_root"/*.result | LC_ALL=C sort
  echo 'failures by package and phase'
  awk -F'\t' '$1=="fail" {printf "%s\t%s\n", $2, $3}' "$report_root"/*.result | LC_ALL=C sort
  if [ "$failures" != 0 ]; then
    while IFS=$'\t' read -r _ unit phase; do
      [ -n "$unit" ] || continue
      echo "tv-build: FAIL: $unit: $phase (log $report_root/$(printf '%s' "$unit" | sha256sum | cut -c1-20).log)" >&2
    done < <(grep -h '^fail' "$report_root"/*.result)
    bad=1
  fi
  return "$bad"
}

self_test() {
  local t out rc before after before_replays after_replays replay_line lean_line bad=0
  t="$(mktemp -d "$here/build/tv-build-self-test.XXXXXX")" || return 2
  trap 'rm -rf "$t"' RETURN
  mkdir -p "$t/root/tests/fixtures/expected"/{ir,manifest}/javac "$t/root/build/fixtures/javac"/{a,b,c,fail} \
    "$t/root/lean/Sem" "$t/root/lean/AchatesProof/TvCheck" "$t/root/scripts" "$t/bin"
  for u in a b c fail; do
    printf '{"unit":"%s"}\n' "$u" > "$t/root/tests/fixtures/expected/ir/javac/$u.ir.json"
    printf '{"ir_sha256":"%064d"}\n' 0 > "$t/root/tests/fixtures/expected/manifest/javac/$u.manifest.json"
    printf 'class %s\n' "$u" > "$t/root/build/fixtures/javac/$u/$u.class"
  done
  printf 'sem one\n' > "$t/root/lean/Sem/X.lean"
  printf 'def main : IO Unit := pure ()\n' > "$t/root/lean/AchatesProof/TvCheck/Main.lean"
  printf 'compiled library\n' > "$t/root/lean/AchatesProof.olean"
  cat > "$t/bin/achates" <<'SH'
#!/usr/bin/env bash
if [ "$1" = --version ]; then echo fake-achates; exit 0; fi
if [ "$1" = affected ]; then
  case "${TV_TEST_AFFECTED:-both}" in both) printf '%s\n' javac/a javac/b;; one) printf '%s\n' javac/a;; none) :;; *) exit 2;; esac
  exit 0
fi
if [ "$1" = lean ]; then
  while [ $# -gt 0 ]; do [ "$1" = --out ] && { out="$2"; break; }; shift; done
  mkdir -p "$out"; printf '%s\n' '-- tv-method: "p.A#a()I"' '-- tv-kinds: expr.const, stmt.return' '-- tv-covered: no' '-- tv-method: "p.A#b()I"' '-- tv-kinds: expr.const' '-- tv-covered: yes' > "$out/Tv.lean"; : > "$out/Ir.lean"
  [ -z "${TV_TEST_MUTATE_OLEAN:-}" ] || printf 'changed\n' >> "$TV_TEST_MUTATE_OLEAN"
  echo "lean $out" >> "$TV_TEST_LOG"; exit 0
fi
exit 2
SH
  cat > "$t/bin/lake" <<'SH'
#!/usr/bin/env bash
case " $* " in
  *' --version '*) echo fake-lake ;;
  *' build AchatesProof AchatesProof.TvCheck.Main '*) : ;;
  *' build Types Consts Funs Ir Tv '*)
    case " $* " in *"/${TV_TEST_KILL_UNIT:-no-such-unit} "*) kill -KILL "$PPID";; esac ;;
  *' build '*) exit 2 ;;
  *' --replay-modules AchatesProof '*)
    echo "replay $*" >> "$TV_TEST_LOG"
    printf 'replay: ok: 2 declarations of 1 modules replayed from the toolchain, 0 unsafe or partial not added, 0 duplicate theorems checked and dropped\n' ;;
  *' env lean --run '*' Types Consts Funs Ir Tv '*)
    echo "listing $*" >> "$TV_TEST_LOG"
    printf '%s\n' '# check_statements: 5 modules, 2 declarations, 0 without a source range left out, 0 axioms left to the audit, 0 verified, 0 refused, 0 bindings refused; 0 declarations of the library audited' 'entry	Ir.doc	p.A#a()I	w	w' 'entry	Ir.doc	p.A#b()I	w	w' 'tv	p.A.b.tv' 'verdict	bindings	ok' ;;
  *' env lean --run '*) exit 2 ;;
esac
exit 0
SH
  cat > "$t/bin/pass" <<'SH'
#!/usr/bin/env bash
echo "$(basename "$0") $*" >> "$TV_TEST_LOG"
case " $* " in *'/fail '*) exit 1;; esac
exit 0
SH
  cat > "$t/root/scripts/tv-check.sh" <<'SH'
#!/usr/bin/env bash
echo "tv-check $*" >> "$TV_TEST_LOG"
case " $* " in
  *'/fail '*) printf 'refused\tplant\tstatement.term\tplanted worker refusal\n'; exit 1 ;;
esac
printf 'tv-check: 2 accepted, 1 validated, 1 uncovered\n'
SH
  chmod +x "$t/bin/achates" "$t/bin/lake" "$t/bin/pass" "$t/root/scripts/tv-check.sh"
  export TV_TEST_LOG="$t/calls" TV_CLI="$t/bin/achates" TV_LAKE="$t/bin/lake" TV_AUDIT_AXIOMS="$t/bin/pass" TV_CHECK_PROOF="$t/bin/pass"
  export TV_VALIDATION="$t/root/scripts/tv-check.sh"
  export TV_CHECK_STATEMENTS="$t/check.lean" TV_DEP_ROOTS="$t/root/lean $t/root/scripts $script $t/bin" TV_CACHE="$t/cache"
  : > "$TV_CHECK_STATEMENTS"
  : > "$TV_TEST_LOG"
  before_replays="$(grep -c '^replay ' "$t/calls" || true)"
  out="$(bash "$script" --root "$t/root" --fixtures 'javac/[ab]')"; rc=$?
  after_replays="$(grep -c '^replay ' "$t/calls" || true)"
  replay_line="$(grep -n '^replay ' "$t/calls" | head -1 | cut -d: -f1)"
  lean_line="$(grep -n '^lean ' "$t/calls" | head -1 | cut -d: -f1)"
  [ "$rc" = 0 ] && [ "$after_replays" = $((before_replays + 1)) ] && [ "$replay_line" -lt "$lean_line" ] \
    && grep -q '^replay: ok: .*duplicate theorems checked and dropped$' <<< "$out" \
    && grep -q -- '--manifest Ir.doc .*/expected/manifest/javac/a.manifest.json .*/expected/ir/javac/a.ir.json' "$t/calls" \
    && grep -q -- '--manifest Ir.doc .*/expected/manifest/javac/b.manifest.json .*/expected/ir/javac/b.ir.json' "$t/calls" \
    && grep -q $'^2\t4\t2\t0\t0$' <<< "$out" && grep -q $'^expr.const\t2$' <<< "$out" && grep -q $'^stmt.return\t2$' <<< "$out" \
    || { echo "tv-build self-test FAIL: selection/summary: exit $rc: $out" >&2; bad=1; }
  before="$(grep -c '^lean ' "$t/calls")"; out="$(bash "$script" --root "$t/root" --fixtures 'javac/[ab]')"; after="$(grep -c '^lean ' "$t/calls")"
  [ "$before" = "$after" ] && grep -q $'^2\t4\t2\t0\t2$' <<< "$out" || { echo "tv-build self-test FAIL: memoized results" >&2; bad=1; }
  out="$(bash "$script" --root "$t/root" --fixtures 'javac/[ab]' --affected-since HEAD)"; rc=$?
  [ "$rc" = 0 ] && grep -q $'^2\t4\t2\t0\t2$' <<< "$out" || { echo "tv-build self-test FAIL: affected selection did not use affected --list tv-units: exit $rc: $out" >&2; bad=1; }
  out="$(TV_TEST_AFFECTED=one bash "$script" --root "$t/root" --fixtures 'javac/[ab]' --affected-since HEAD)"; rc=$?
  [ "$rc" = 0 ] && grep -Eq $'^1\t2\t1\t0\t[01]$' <<< "$out" || { echo "tv-build self-test FAIL: partial affected selection: exit $rc: $out" >&2; bad=1; }
  out="$(TV_TEST_AFFECTED=none bash "$script" --root "$t/root" --fixtures 'javac/[ab]' --affected-since HEAD 2> "$t/none.err")"; rc=$?
  [ "$rc" = 0 ] && grep -q $'^0\t0\t0\t0\t0$' <<< "$out" && grep -q 'no fixture package is affected since HEAD' "$t/none.err" \
    || { echo "tv-build self-test FAIL: empty affected selection: exit $rc: $out" >&2; bad=1; }
  printf 'sem two\n' >> "$t/root/lean/Sem/X.lean"
  bash "$script" --root "$t/root" --fixtures 'javac/a' > "$t/changed.out"; rc=$?
  [ "$rc" = 0 ] && [ "$(grep -c '^lean ' "$t/calls")" = $((after + 1)) ] || { echo "tv-build self-test FAIL: a Lean dependency did not invalidate the memo" >&2; bad=1; }
  before="$(grep -c '^lean ' "$t/calls")"
  TV_DEP_ROOTS= TV_CACHE="$t/key-cache" bash "$script" --root "$t/root" --fixtures 'javac/a' > "$t/key-first.out"; rc=$?
  TV_DEP_ROOTS= TV_CACHE="$t/key-cache" bash "$script" --root "$t/root" --fixtures 'javac/a' > "$t/key-memo.out"; rc=$?
  after="$(grep -c '^lean ' "$t/calls")"
  mkdir -p "$t/root/docs/promise"; printf 'changed template dependency\n' > "$t/root/docs/promise/proof-templates.md"
  TV_DEP_ROOTS= TV_CACHE="$t/key-cache" bash "$script" --root "$t/root" --fixtures 'javac/a' > "$t/key-changed.out"; rc=$?
  [ "$rc" = 0 ] && [ "$after" = $((before + 1)) ] && [ "$(grep -c '^lean ' "$t/calls")" = $((after + 1)) ] \
    || { echo "tv-build self-test FAIL: proof-templates.md did not invalidate the default memo key" >&2; bad=1; }
  out="$(TV_TEST_KILL_UNIT=javac/b JOBS=1 TV_CACHE="$t/kill-cache" bash "$script" --root "$t/root" --fixtures 'javac/[abc]' 2> "$t/kill.err")"; rc=$?
  [ "$rc" = 1 ] && grep -q $'^3\t2\t1\t2\t0$' <<< "$out" && grep -q $'^javac/b\tno verdict (the worker ended without a result; xargs exit ' <<< "$out" \
    && grep -q $'^javac/c\tno verdict (the worker ended without a result; xargs exit ' <<< "$out" \
    || { echo "tv-build self-test FAIL: missing worker verdicts are not named: exit $rc: $out" >&2; bad=1; }
  out="$(bash "$script" --root "$t/root" --fixtures 'javac/fail' 2> "$t/fail.err")"; rc=$?
  [ "$rc" = 1 ] && grep -q $'^javac/fail\tvalidation check$' <<< "$out" && grep -q 'javac/fail: validation check' "$t/fail.err" \
    && grep -q $'^refused\tplant\tstatement.term\tplanted worker refusal$' "$t/root/build/tv-reports/"*.log \
    || { echo "tv-build self-test FAIL: the validation refusal is not passed through and named: exit $rc: $out" >&2; bad=1; }
  printf 'compiled library\n' > "$t/root/lean/AchatesProof.olean"
  out="$(TV_TEST_MUTATE_OLEAN="$t/root/lean/AchatesProof.olean" TV_CACHE="$t/digest-cache" \
    bash "$script" --root "$t/root" --fixtures 'javac/a' 2> "$t/digest.err")"; rc=$?
  [ "$rc" = 1 ] && grep -q "the library's build changed during the run" "$t/digest.err" \
    || { echo "tv-build self-test FAIL: a changed library digest was not refused: exit $rc: $out" >&2; bad=1; }
  [ "$bad" = 0 ] && echo 'tv-build self-test: ok'
  return "$bad"
}

case "$mode" in
  run) run ;;
  key) selection_key ;;
  worker) worker "$@" ;;
  selftest) self_test ;;
esac
