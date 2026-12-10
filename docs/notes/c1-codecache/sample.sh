#!/usr/bin/env bash
# C1-codecache probe: run a command, sample the code cache of every JVM it starts (itself and its descendants) from outside
# with jcmd, every $CC_EVERY seconds; keep the live code list of each JVM at its highest `used` for attribution.
# usage: build/cc/sample.sh <label> <command...>     (env: CC_EVERY, default 1.5)
set -u
label="$1"; shift
out="build/cc/$label"; mkdir -p "$out"; : > "$out/samples.tsv"
every="${CC_EVERY:-1.5}"
start=$(date +%s.%N)
"$@" > "$out/cmd.log" 2>&1 &
cmd=$!
declare -A best
descendants() {   # the pids under $1, itself included
  local p="$1" c
  echo "$p"
  for c in $(cat /proc/"$p"/task/*/children 2>/dev/null); do descendants "$c"; done
}
while kill -0 "$cmd" 2>/dev/null; do
  for p in $(descendants "$cmd"); do
    [ "$(readlink /proc/"$p"/exe 2>/dev/null)" = /opt/java/openjdk/bin/java ] || continue
    t=$(awk -v s="$start" -v n="$(date +%s.%N)" 'BEGIN{printf "%.1f", n-s}')
    cc=$(jcmd "$p" Compiler.codecache 2>/dev/null) || continue
    line=$(printf '%s\n' "$cc" | awk '
      /^CodeCache:/ { for (i=1;i<=NF;i++) { split($i,kv,"="); v=kv[2]; sub(/Kb,?$/,"",v); if (kv[1]=="size") s=v; if (kv[1]=="used") u=v; if (kv[1]=="max_used") m=v } }
      /nmethods=/ { for (i=1;i<=NF;i++) { split($i,kv,"="); v=kv[2]; sub(/,$/,"",v); if (kv[1]=="nmethods") n=v; if (kv[1]=="adapters") a=v; if (kv[1]=="full_count") f=v } }
      /full_count=/ && !/nmethods=/ { for (i=1;i<=NF;i++) { split($i,kv,"="); v=kv[2]; sub(/,$/,"",v); if (kv[1]=="full_count") f=v } }
      END { printf "%d\t%d\t%d\t%s\t%s\t%s", s, u, m, n, a, f }')
    main=$(tr '\0' ' ' < /proc/"$p"/cmdline | grep -o 'achates[.a-zA-Z]*Main\|achates.jvmrun[.A-Za-z]*\|-cp [^ ]*' | head -1)
    printf '%s\t%s\t%s\t%s\n' "$t" "$p" "$line" "$main" >> "$out/samples.tsv"
    u=$(printf '%s' "$line" | cut -f2)
    if [ "${u:-0}" -gt "${best[$p]:-0}" ]; then
      best[$p]=$u
      jcmd "$p" Compiler.codelist > "$out/codelist-$p.tmp" 2>/dev/null && mv "$out/codelist-$p.tmp" "$out/codelist-$p.txt"
    fi
  done
  sleep "$every"
done
wait "$cmd"; rc=$?
end=$(date +%s.%N)
awk -v s="$start" -v e="$end" -v rc="$rc" 'BEGIN{printf "exit=%d wall=%.1f\n", rc, e-s}' > "$out/result.txt"
# per JVM: size, highest used, highest max_used (cumulative in the JVM), nmethods and adapters at the highest used, full_count
awk -F'\t' '{ k=$2; size[k]=$3; if ($4>u[k]) { u[k]=$4; n[k]=$6; a[k]=$7 } if ($5>m[k]) m[k]=$5; if ($8>f[k]) f[k]=$8; who[k]=$9; c[k]++ }
  END { for (k in u) printf "pid=%s size=%dKb used_peak=%dKb max_used_peak=%dKb (%.1f%%) nmethods=%s adapters=%s full_count=%d samples=%d %s\n", k, size[k], u[k], m[k], 100*m[k]/size[k], n[k], a[k], f[k]+0, c[k], who[k] }' \
  "$out/samples.tsv" | sort -t= -k5 -n -r >> "$out/result.txt"
cat "$out/result.txt"
