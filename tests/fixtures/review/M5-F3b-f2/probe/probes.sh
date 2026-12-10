#!/usr/bin/env bash
# review/M5-F3b-f2: the preflight on the real checkout, with the real CLI, Lake and lift module (a helper, not run by the gate: each
# section builds or dumps for real). Usage, from the repository root:
#   tests/fixtures/review/M5-F3b-f2/probe/probes.sh <scratch dir under build/> r2|r3|r4
#   r2  broken replace-def and rewrite entries (probe/catalog-real.toml) through `bin/achates mutate --catalog ... --check-planting`
#   r3  java-patch entries into the real lift module (probe/farm.py): lift-drop-check-index and lift-cf2-name-only as the catalog has
#       them, a stale patch, one that does not compile, one that changes nothing, one that crashes inside the lifter's wrapper
#   r4  two working entries (probe/catalog-nolake.toml) with a `lake` first on PATH that cannot build
# Around each: the verdict memo ($ACHATES_CACHE/mutation and <root>/.achates-cache/mutation, names, sizes and times), RunCatalog's default
# scratch directories (achates-mutants-* in the system temporary directory), the checkout's `git status` (untracked files included:
# M5-mutdeep-f4's whole-checkout key reads them) and the default reports, before and after.
set -u
root="$(pwd)"
mkdir -p "$1"
out="$(cd "$1" && pwd)"           # absolute: RunCatalog starts lake in its scratch copies, where a relative PATH entry names nothing
section="$2"
here="$root/tests/fixtures/review/M5-F3b-f2"
tmpdir="${TMPDIR:-/tmp}"

snapshot() {
  echo "memo: $( (find "${ACHATES_CACHE:-/nonexistent}/mutation" "$root/.achates-cache/mutation" -type f -printf '%P %s %T@\n' 2> /dev/null || true) | sort | sha256sum | cut -c1-16)" \
    "($( (find "${ACHATES_CACHE:-/nonexistent}/mutation" "$root/.achates-cache/mutation" -type f 2> /dev/null || true) | wc -l) files)"
  echo "scratch: $(find "$tmpdir" -maxdepth 1 -name 'achates-mutants-*' 2> /dev/null | wc -l) achates-mutants-* in $tmpdir"
  echo "git status: $(git -C "$root" status --porcelain=v1 -uall | sha256sum | cut -c1-16) ($(git -C "$root" status --porcelain=v1 -uall | wc -l) lines)"
  echo "reports: $(ls -l --time-style=+%s "$root"/build/mutation-quick.md "$root"/build/mutation-quick.json 2> /dev/null | awk '{print $6, $7}' | tr '\n' ' ')"
}

case "$section" in
  r2) cmd=(bin/achates mutate --catalog tests/fixtures/review/M5-F3b-f2/probe/catalog-real.toml --check-planting --tier quick); envs=() ;;
  r4) mkdir -p "$out/r4bin"
      printf '%s\n' '#!/usr/bin/env bash' 'echo "error: review/M5-F3b-f2 probe r4: this lake cannot build" >&2' 'exit 1' > "$out/r4bin/lake"
      chmod +x "$out/r4bin/lake"
      cmd=(bin/achates mutate --catalog tests/fixtures/review/M5-F3b-f2/probe/catalog-nolake.toml --check-planting --tier quick); envs=(PATH="$out/r4bin:$PATH") ;;
  r3) python3 "$here/probe/farm.py" "$root" "$out/farm" || exit 2
      cmd=(bin/achates mutate --root "$out/farm" --check-planting --tier quick); envs=() ;;
  *) echo "no section $section" >&2; exit 2 ;;
esac
snapshot > "$out/$section-before.txt"
echo "\$ ${envs[*]} ${cmd[*]}"
start=$(date +%s.%N)
env "${envs[@]}" "${cmd[@]}" > "$out/$section-out.txt" 2> "$out/$section-err.txt"
code=$?
end=$(date +%s.%N)
snapshot > "$out/$section-after.txt"
cat "$out/$section-out.txt"
grep '^planting .* (.*)$' "$out/$section-err.txt"
grep -v '^planting ' "$out/$section-err.txt" | head -20
echo "exit $code, wall $(python3 -c "print(round($end - $start, 1))") s"
if cmp -s "$out/$section-before.txt" "$out/$section-after.txt"; then echo "before = after:"; sed 's/^/  /' "$out/$section-after.txt"; else
  echo "before:"; sed 's/^/  /' "$out/$section-before.txt"; echo "after:"; sed 's/^/  /' "$out/$section-after.txt"; fi
