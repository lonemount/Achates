#!/usr/bin/env bash
# n29/f41: what decides each field of NativeDomain's line (mutation/NativeDomain.java:170), measured on the head's own helper.
# Every case runs the built helper (compiled from the checkout's mutation/NativeDomain.java) on /usr/bin/true with a denied path
# beneath the given scratch, and sets its line beside domain_count.py's independent count. The K (d) configuration (the session
# store /cache/achates denied) is counted by domain_count.py only: a listing of / and /cache, nothing opened beneath the store.
#   bash docs/notes/m5-mutdeep-f2-n29/f41/probe.sh <new scratch beneath /var/tmp>     (from the worktree's root; about 10 s)
set -u
[ "$#" -eq 1 ] && [ -d "$1" ] || { echo "usage: probe.sh <scratch>"; exit 2; }
S=$(realpath -e "$1"); CO=$(pwd -P); here=$CO/docs/notes/m5-mutdeep-f2-n29/f41; JDK=/opt/java/openjdk
P=$S/probe; mkdir -p "$P/cls" "$P/empty" "$P/own" "$P/parent/den/diff"
mask() { sed "s#$S#<scratch>#g"; }
nice -n 10 "$JDK/bin/javac" --release 21 --enable-preview --class-path "$P/empty" --source-path "$P/empty" -d "$P/cls" "$CO/mutation/NativeDomain.java" 2> "$P/javac.err" || { cat "$P/javac.err"; exit 2; }
dom() {  # dom [--tmp]: the helper as KSteps.command forms it (scratch, store = denied, --deny-read denied), on /usr/bin/true
  ( cd "$P/own" && nice -n 10 env -i PATH=/usr/bin:/bin "$JDK/bin/java" --enable-preview --enable-native-access=ALL-UNNAMED -XX:-UsePerfData \
      --class-path "$P/cls" NativeDomain --scratch "$P/own" --store "$P/parent/den" --deny-read "$P/parent/den" "$@" -- /usr/bin/true < /dev/null 2>&1 | cat; exit "${PIPESTATUS[0]}" )
}
case_() {  # case_ <label> [--tmp]
  local label=$1; shift
  local line; line=$(dom "$@"); local x=$?
  printf '%s\texit %s\t%s\n' "$label" "$x" "$line" | mask
  python3 "$here/domain_count.py" "$P/parent/den" | grep -v '^listed' | sed 's/^/    /' | mask
}
echo "kernel: $(uname -r); Landlock ABI read by the helper is the kernel's (landlock_create_ruleset(NULL,0,VERSION))"
case_ "a. baseline, --tmp (K's form)" --tmp
case_ "b. baseline, no --tmp (K0's listing form)"
mkdir "$P/parent/beside"
case_ "c. a directory made beside the denied path" --tmp
ln -s "$P/parent/den/diff" "$P/parent/into-denied"
case_ "d. a link beside it into the denied path" --tmp
ln -s "$P/parent/gone" "$P/parent/dangling"
case_ "e. a dangling link beside it" --tmp
rm "$P/parent/dangling"
ln -s "$P/parent/loop" "$P/parent/loop"
case_ "f. a looping link beside it" --tmp
rm "$P/parent/loop"
echo "K (d)'s configuration (denied = /cache/achates, the session store), counted only:"
python3 "$here/domain_count.py" /cache/achates | sed 's/^/    /'
echo "the builder's record (K-d-m5-f2-n24-K-first.MbmtvKfb), K1 line 0's masked stderr:"
sed 's/^/    /' "$CO/docs/notes/m5-mutdeep-f2-domain-data/K-d-m5-f2-n24-K-first.MbmtvKfb/K1/line-0/stderr.masked"
