#!/usr/bin/env bash
# C1-N1's probes of F1's repair (0cc4b25f), docs/reviews/C1-N1.md, "Step before round 1": not a review set (round 1 files them in
# review/C1-N1). Probes2.java writes one constructor per directory; each runs through `bin/achates extract --compiler=assembler`
# and is judged against the record docs/ir-spec.md gives it (section 7, L12, L30, L33, L38; derived by hand, the comments of
# Probes2.java say how). Usage, from anywhere:
#   docs/reviews/C1-N1/probe.sh [<repo root>]       (default: the current directory)
# C1N1_ACHATES=<command> drives another CLI. Prints HOLDS or STANDS <finding> per probe, ok or FAIL per control; exit 0 when no
# finding stands and every control holds. Needs java, javac, python3 and the CLI's install. One JVM at a time.
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
ach="${C1N1_ACHATES:-$root/bin/achates}"
asm="$(ls "$root"/frontend/cli/build/install/achates/lib/asm-[0-9]*.jar 2>/dev/null | head -1)"
[ -n "$asm" ] || { echo "probe: no asm jar in the CLI's install" >&2; exit 2; }
javac -nowarn -d "$tmp/cls" -cp "$asm" "$here/Probes2.java" || exit 2
java -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:ActiveProcessorCount=1 -cp "$tmp/cls:$asm" review.Probes2 "$tmp/in" || exit 2

stands=0
while read -r kind d entry want; do
  [ -n "$kind" ] && [ "${kind#\#}" = "$kind" ] || continue
  "$ach" extract --compiler=assembler --classpath="$tmp/in/$d" --out="$tmp/$d.ir.json" "--entry=$entry" > "$tmp/$d.log" 2>&1
  rc=$?
  if [ "$rc" = 0 ] && [ -f "$tmp/$d.ir.json" ]; then
    got="$(python3 -B -c 'import json, sys
for m in json.load(open(sys.argv[1], encoding="utf-8"))["methods"]:
    rs = [r["code"] + (":" + r["detail"] if "detail" in r else "") + ("@" + str(r["at"]) if "at" in r else "") for r in m.get("refused", [])]
    print(" ".join(rs) if rs else "lifted")' "$tmp/$d.ir.json")"
  else
    got="stop exit $rc: $(grep -m1 . "$tmp/$d.log" | sed 's/^[A-Za-z0-9_.$]*\(Exception\|Error\): //')"
  fi
  if [ "$got" = "$want" ]; then
    case "$kind" in c) echo "ok      $d: $got" ;; *) echo "HOLDS   $d: $got" ;; esac
  else
    stands=$((stands + 1))
    case "$kind" in c) echo "FAIL    $d (control): the text gives $want; the product $got" ;;
                    *) echo "STANDS  $kind $d: the text gives $want; the product $got" ;; esac
  fi
done <<'EOF'
# kind  run       entry              the record the text gives
F1      f1-deep   p.Deep#<init>()V   MONITOR@32774
F1      f1-deepj  p.DeepJ#<init>()V  MONITOR@32771
F1      f1-dead   p.DeadD#<init>()V  UNSUPPORTED_INSN:iconst_0@5
c       c-deep    p.DeepC#<init>()V  MONITOR@32773
F2      f2-lt     p.Lt#<init>()V     UNSUPPORTED_INSN:invokestatic@1
F2      f2-lts    p.Lts#<init>()V    UNSUPPORTED_INSN:invokestatic@2
F2      f2-ltg    p.Ltg#<init>()V    UNSUPPORTED_INSN:getstatic@1
F2      f2-ltf    p.Ltf#<init>()V    MUTABLE_STATIC@2
F2      f2-ltd    p.Ltd#<init>()V    UNSUPPORTED_INSN:ldc@1
c       c-lt      p.Ltok#<init>()V   UNKNOWN_EXTERNAL:p.Ltok#q()Lp/A;@1
EOF
[ "$stands" = 0 ] && { echo "C1-N1 probes: none stands"; exit 0; }
echo "C1-N1 probes: $stands stand"
exit 1
