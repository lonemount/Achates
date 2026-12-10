#!/usr/bin/env bash
# make bootstrap: check the tools and pins against versions.toml (decision D0) and install the git hooks.
# Runs every check, names each failing pin with both values, exits 1 if any failed. Run from the repository root
# (the Makefile does); a copy without .git (git archive) is checked too, minus the hooks.
set -uo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

fails=0
fail() { echo "bootstrap: FAIL $1: $2"; fails=$((fails + 1)); }
ok() { echo "bootstrap: ok   $1"; }
# check <name> <pinned in versions.toml> <found>
check() {
  if [ "$2" = "$3" ]; then ok "$1 = $2"; else fail "$1" "versions.toml has '$2', found '$3'"; fi
}

# toml_get <table> <key>: the string value of key in [table] of versions.toml (comments after the value are dropped).
toml_get() {
  awk -v t="[$1]" -v k="$2" '
    /^\[/ { cur = $1; sub(/#.*/, "", cur) }
    cur == t && $0 ~ "^" k "[ \t]*=" {
      v = $0; sub(/^[^=]*=[ \t]*/, "", v)
      if (match(v, /^"[^"]*"/)) { print substr(v, 2, RLENGTH - 2); exit }
    }' versions.toml
}

if [ ! -f versions.toml ]; then echo "bootstrap: FAIL versions.toml: missing"; exit 1; fi

# No unfilled pin.
if grep -n 'FILL-IN' versions.toml; then fail "versions.toml" "FILL-IN left (lines above)"; else ok "no FILL-IN in versions.toml"; fi

# JDK: `java -version` prints "... Runtime Environment Temurin-21.0.12.1+1 (build 21.0.12.1+1-LTS, ...)".
want_jdk="$(toml_get java vendor)-$(toml_get java jdk)"
have_jdk="$(java -version 2>&1 | sed -nE 's/.*Runtime Environment ([^ ]+) \(build.*/\1/p' | head -n1)"
check "[java] vendor-jdk" "$want_jdk" "${have_jdk:-<java not found>}"

# Gradle wrapper: version from the distribution URL, and the pinned checksum.
wrapper=gradle/wrapper/gradle-wrapper.properties
if [ -f "$wrapper" ]; then
  have_gv="$(sed -nE 's#^distributionUrl=.*/gradle-([0-9][^/]*)-(bin|all)\.zip$#\1#p' "$wrapper")"
  check "[gradle] version" "$(toml_get gradle version)" "${have_gv:-<no distributionUrl>}"
  have_sha="$(sed -nE 's/^distributionSha256Sum=(.*)$/\1/p' "$wrapper")"
  check "[gradle] distribution_sha256" "$(toml_get gradle distribution_sha256)" "${have_sha:-<no distributionSha256Sum>}"
else
  fail "[gradle]" "$wrapper missing"
fi

# Lean toolchain file.
have_lean="$(cat lean/lean-toolchain 2>/dev/null | tr -d '[:space:]')"
check "[lean] toolchain (lean/lean-toolchain)" "$(toml_get lean toolchain)" "${have_lean:-<file missing>}"

# Version catalog: asm, ecj, kotlin-metadata, kotlin (the compiler and its library).
catalog=gradle/libs.versions.toml
cat_ver() { sed -nE "s/^$1[ \t]*=[ \t]*\"([^\"]*)\".*/\1/p" "$catalog" 2>/dev/null | head -n1; }
check "[asm] version (libs.versions.toml asm)" "$(toml_get asm version)" "$(cat_ver asm)"
check "[ecj] version (libs.versions.toml ecj)" "$(toml_get ecj version)" "$(cat_ver ecj)"
check "[kotlin] metadata_jvm (libs.versions.toml kotlin-metadata)" "$(toml_get kotlin metadata_jvm)" "$(cat_ver kotlin-metadata)"
check "[kotlin] kotlinc (libs.versions.toml kotlin)" "$(toml_get kotlin kotlinc)" "$(cat_ver kotlin)"

# Aeneas: pinned in M9.
if [ -d bridges/aeneas ]; then
  fail "[aeneas]" "bridges/aeneas exists but bootstrap has no check for it yet; extend scripts/bootstrap.sh"
else
  ok "[aeneas] skipped (no bridges/aeneas/ until M9)"
fi

# Lake works on this checkout (scripts/lake.sh, the one way Lake runs, checks the configuration first). Not run when the toolchain file is wrong: elan would download the wrong toolchain.
if [ "$(toml_get lean toolchain)" != "$have_lean" ]; then
  echo "bootstrap: skip lake --version (lean/lean-toolchain differs from the pin)"
elif lake_out="$(bash scripts/lake.sh --version 2>&1)"; then ok "lake --version: $lake_out"; else fail "lake" "'scripts/lake.sh --version' failed: $lake_out"; fi

# Git hooks: core.hooksPath must be a scripts/hooks directory with executable pre-commit and commit-msg.
# In a worktree the setting is shared, so it is normally the main checkout's copy.
if ! git rev-parse --git-dir >/dev/null 2>&1; then
  fail "git hooks" "not inside a git repository (core.hooksPath cannot be checked or set)"
else
  hp="$(git config --get core.hooksPath || true)"
  if [ -z "$hp" ]; then
    git config core.hooksPath scripts/hooks && ok "core.hooksPath was unset, set to scripts/hooks"
    hp=scripts/hooks
  fi
  case "$hp" in /*) hdir="$hp" ;; *) hdir="$(git rev-parse --show-toplevel)/$hp" ;; esac
  case "$hp" in
    scripts/hooks | */scripts/hooks) ;;
    *) fail "core.hooksPath" "expected a path ending in scripts/hooks, found '$hp'" ;;
  esac
  for h in pre-commit commit-msg; do
    if [ -x "$hdir/$h" ]; then ok "hook $h executable in $hp"; else fail "core.hooksPath" "'$hp' has no executable $h (looked in $hdir)"; fi
  done
fi

if [ "$fails" -gt 0 ]; then echo "bootstrap: $fails check(s) failed"; exit 1; fi
echo "bootstrap: all checks passed"
