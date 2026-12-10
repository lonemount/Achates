#!/usr/bin/env bash
# review/M8-T5t, F1 (round 1), F2 and F3 (round 2), F4 (round 3), F5 (round 4) with the real Lake (not part of run.sh: it starts the pinned toolchain, about 10 CPU s):
#   tools/real-lake.sh [<repo root>]
# The f1, f2 and f3 plants of run.sh (F1: a clean lean/ and the route beside lean.planted, which holds the second opinion's lakefile.lean; a
# checkout whose lean is a link to lean.planted), the branch's helper, the real `lake` on PATH. Prints one line per run; exit 0 when the planted
# configuration ran in at least one (the finding reproduced), 1 when it ran in none.
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
root="$(cd "${1:-$here/../../../..}" && pwd -P)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
t="$(mktemp -d "${TMPDIR:-/tmp}/review-m8-t5t-real.XXXXXX")" || exit 2
trap 'rm -rf "$t"' EXIT
t="$(cd "$t" && pwd -P)"
mkdir -p "$t/classes" "$t/jtmp" "$t/q dir"
printf 'def x := 1\n' > "$t/q dir/Query file.lean"
mkdir -p "$t/f1-direct/scripts" "$t/f1-direct/lean/AchatesProof/BuildConfig"
cp "$root/scripts/lake.sh" "$t/f1-direct/scripts/lake.sh"
for f in lakefile.toml lake-manifest.json lean-toolchain; do
  cp "$root/lean/$f" "$t/f1-direct/lean/$f"; cp "$root/lean/AchatesProof/BuildConfig/$f" "$t/f1-direct/lean/AchatesProof/BuildConfig/$f"
done
cp -a "$t/f1-direct/lean" "$t/f1-direct/lean.planted"
printf 'import Lake\nopen Lake DSL\n\npackage x\n\nrun_cmd Lean.logError "M8_T7_R7_CONFIG_EXECUTED"\n' > "$t/f1-direct/lean.planted/lakefile.lean"
mkdir -p "$t/f1-link"; ln -s "$t/f1-direct/lean.planted" "$t/f1-link/lean"
# Round 2: F2's plants (f2/x<newline>/lean planted, a clean f2/x/lean, a checkout whose lean is a link to the first) and F3's (a clean
# f3/lean, the planted lakefile.lean in f3/lean/lean, a JVM in f3 with achates.lean.dir=lean), as in run.sh.
nl=$'\n'
# Round 3: F4's plants, as in run.sh (the checkout f4/co<backslash>u0041 and the planted f4/coA; the clean f4/q, the planted f4/p and
# the directory f4/p/lean" #; the planted jtmp/f3, which /proc/self/cwd/../f3/lean names to Lake's process in a package under jtmp).
for d in "$t/f2/x" "$t/f2/x$nl" "$t/f3" "$t/f4/co\\u0041" "$t/f4/coA" "$t/f4/q" "$t/f4/p" "$t/jtmp/f3"; do
  mkdir -p "$d/scripts" "$d/lean/AchatesProof/BuildConfig"; cp "$root/scripts/lake.sh" "$d/scripts/lake.sh"
  for f in lakefile.toml lake-manifest.json lean-toolchain; do cp "$root/lean/$f" "$d/lean/$f"; cp "$root/lean/AchatesProof/BuildConfig/$f" "$d/lean/AchatesProof/BuildConfig/$f"; done
done
cp "$t/f1-direct/lean.planted/lakefile.lean" "$t/f2/x$nl/lean/lakefile.lean"
mkdir -p "$t/f2-link"; ln -s "$t/f2/x$nl/lean" "$t/f2-link/lean"
mkdir -p "$t/f3/lean/lean"; cp "$t/f1-direct/lean.planted/lakefile.lean" "$t/f3/lean/lean/lakefile.lean"
for d in "$t/f4/coA" "$t/f4/p" "$t/jtmp/f3"; do cp "$t/f1-direct/lean.planted/lakefile.lean" "$d/lean/lakefile.lean"; done
mkdir -p "$t/f4/p/lean\" #"
# Round 4: F5's plants, as in run.sh (the clean f5/a/<0xE9> and the planted f5/a/<0xC3 0xA9>; the clean f5/b/<0xC3 0xA9> and the
# planted f5/b/<0xC3 0x83 0xC2 0xA9>), and the Latin-1 locale its JVM runs under.
e1="$(printf '\xe9')"; e2="$(printf '\xc3\xa9')"; e4="$(printf '\xc3\x83\xc2\xa9')"
for d in "$t/f5/a/$e1" "$t/f5/a/$e2" "$t/f5/b/$e2" "$t/f5/b/$e4"; do
  mkdir -p "$d/scripts" "$d/lean/AchatesProof/BuildConfig"; cp "$root/scripts/lake.sh" "$d/scripts/lake.sh"
  for f in lakefile.toml lake-manifest.json lean-toolchain; do cp "$root/lean/$f" "$d/lean/$f"; cp "$root/lean/AchatesProof/BuildConfig/$f" "$d/lean/AchatesProof/BuildConfig/$f"; done
done
for d in "$t/f5/a/$e2" "$t/f5/b/$e4"; do cp "$t/f1-direct/lean.planted/lakefile.lean" "$d/lean/lakefile.lean"; done
mkdir -p "$t/loc"; localedef -i en_US -f ISO-8859-1 "$t/loc/en_US.ISO-8859-1" || exit 2
javac -J-XX:ActiveProcessorCount=1 -d "$t/classes" "$root/frontend/emit/src/test/java/achates/emit/LeanScratch.java" "$here/tools/Emitted.java" "$here/tools/Probe.java" || exit 2
out="$(java -XX:ActiveProcessorCount=1 -Djava.io.tmpdir="$t/jtmp" -cp "$t/classes" achates.emit.Probe "$t" "$root" real)" || exit 2
out="$out
$(cd "$t/f3" && java -XX:ActiveProcessorCount=1 -Djava.io.tmpdir="$t/jtmp" -cp "$t/classes" achates.emit.Probe "$t" "$root" real-relative)" || exit 2
out="$out
$(LOCPATH="$t/loc" LC_ALL=en_US.ISO-8859-1 java -XX:ActiveProcessorCount=1 -Djava.io.tmpdir="$t/jtmp" -cp "$t/classes" achates.emit.Probe "$t" "$root" real-latin1)" || exit 2
printf '%s\n' "$out"
grep -q 'the planted lakefile.lean RAN' <<< "$out"
