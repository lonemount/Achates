#!/usr/bin/env bash
# Keep the generator state private and validate against this checkout's proof library.
set -eu
work=$1
root=$2
row="$work/row"
here="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$row/scripts"
for dir in lean frontend docs bin; do ln -s "$root/$dir" "$row/$dir"; done
for file in tv-check.sh check_statements.lean audit-axioms.sh check-proof-statements.sh proof-suite.sh; do
    ln -s "$root/scripts/$file" "$row/scripts/$file"
done
cp "$here/worker-build.sh" "$row/scripts/lake.sh"
cat > "$row/scripts/generated-tv-sem.sh" <<'WORKER'
#!/usr/bin/env bash
set -eu
[[ $1 == --root && $3 == --timed-worker ]]
shift 2
export TV_CHECK_STATEMENTS="$C2_REVIEW_CHECKOUT/scripts/check_statements.lean"
export TV_VALIDATION="$C2_REVIEW_CHECKOUT/scripts/tv-check.sh"
export TV_AUDIT_AXIOMS="$C2_REVIEW_CHECKOUT/scripts/audit-axioms.sh"
export TV_CHECK_PROOF="$C2_REVIEW_CHECKOUT/scripts/check-proof-statements.sh"
exec bash "$C2_REVIEW_CHECKOUT/scripts/generated-tv-sem.sh" --root "$C2_REVIEW_CHECKOUT" "$@"
WORKER

export ACHATES_NO_REBUILD=1 ACHATES_CACHE="$work/cache" C2_REVIEW_CHECKOUT="$root"
unset ACHATES_CACHE_BELOW
java -cp "$work/tools:$root/frontend/cli/build/install/achates/lib/*" achates.cli.MiniRow "$row" "$root"
python3 -I "$here/row.py" "$row" "$root"
