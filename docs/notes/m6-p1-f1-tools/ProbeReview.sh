#!/usr/bin/env bash
# Same branch install and unchanged reviewer set; only its launcher path logs tool invocations.
set -euo pipefail
root="$(pwd)"
scratch="$root/build/m6-p1-f1/round13/review-probe"
mirror="$scratch/root"
mkdir -p "$mirror/bin" "$scratch/store"
for entry in "$root"/*; do
  name="$(basename "$entry")"
  [ "$name" = bin ] && continue
  [ -e "$mirror/$name" ] || ln -s "$entry" "$mirror/$name"
done
cat > "$mirror/bin/achates" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
printf '%s\n' "$*" >> "$P1_TOOL_LOG"
exec "$P1_REAL_ROOT/bin/achates" "$@"
EOF
chmod +x "$mirror/bin/achates"
for run in cold warm; do
  TIMEFORMAT='wall=%R user=%U sys=%S'
  { time env ACHATES_CACHE="$scratch/store" ACHATES_NO_REBUILD=1 P1_REAL_ROOT="$root" P1_TOOL_LOG="$scratch/$run.tools" \
    bash "$root/tests/fixtures/review/M5-T2c/run.sh" "$mirror" > "$scratch/$run.log" 2>&1; } 2> "$scratch/$run.time"
  printf '%s tool_processes=%s image_records=%s\n' "$run" "$(wc -l < "$scratch/$run.tools")" \
    "$(find "$scratch/store/jdk-image-check" -type f | wc -l)"
  cat "$scratch/$run.time"
  tail -1 "$scratch/$run.log"
done
