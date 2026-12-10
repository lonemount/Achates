#!/usr/bin/env bash
# The architect's probe for M5-mutdeep-f2, the third note to the fourth amendment (2026-10-14): which directories the unchanged
# domain helper (mutation/NativeDomain.java) lists for each placement of a module test's roots, which placements item 9's
# refusals let run, whether a link or a rename between two roots is decided by the domain or by the kernel's mount check, the
# module test's own runs on the placement the note names, and where the pinned Gradle (8.10) puts a Test task's temporary
# directory (R2's). Runs the helper as the module test does (source compiled to classes), traced by the branch's own tracer;
# no helper, test or build byte changes. Private files only: a new scratch beneath build/, one beneath /tmp and one beneath
# /var/tmp, each removed at the end. Usage: bash probe.sh <new directory beneath build/>
set -euo pipefail
repo=$(git -C "$(dirname "$0")" rev-parse --show-toplevel)
[ "$#" -eq 1 ] || { echo "usage: probe.sh <new directory beneath $repo/build>" >&2; exit 2; }
case "$(realpath -m "$1")/" in "$repo/build/"?*) ;; *) echo "STOP: the scratch must lie beneath $repo/build" >&2; exit 2;; esac
[ ! -e "$1" ] || { echo "STOP: $1 exists" >&2; exit 2; }
mkdir -p "$1"; here=$(cd "$1" && pwd -P)
jdk=/opt/java/openjdk
tmpd=$(mktemp -d /tmp/m5-f2-j7.XXXXXXXX); vard=$(mktemp -d /var/tmp/m5-f2-j7.XXXXXXXX)
trap 'python3 -c "import shutil,sys; [shutil.rmtree(p, ignore_errors=True) for p in sys.argv[1:]]" "$tmpd" "$vard"' EXIT
cp=$here/classes; mkdir "$cp"
"$jdk/bin/javac" --release 21 --enable-preview -d "$cp" -Xlint:-preview "$repo"/mutation/{NativeDomain,DomainProbe,DomainLines,DomainPlatform,NativeTrace,TraceRecord}.java 2>&1 \
  | grep -v '^Note:' || true
echo "helper: $(sha256sum "$repo/mutation/NativeDomain.java" | cut -c1-16) (mutation/NativeDomain.java at $(git -C "$repo" rev-parse --short HEAD))"
J=("$jdk/bin/java" --enable-preview --enable-native-access=ALL-UNNAMED -XX:-UsePerfData --class-path "$cp")
piped() {  # $1 output file; the command follows, from its cwd; stdin /dev/null, stdout and stderr pipes into the file
  local out=$1; shift
  "$@" < /dev/null 2>&1 | cat > "$out"; return "${PIPESTATUS[0]}"
}
mask() { sed -e "s#$repo#<wt>#g" -e "s#$(dirname "$(dirname "$repo")")#<A>#g" -e "s#$here#<build-scratch>#g" -e "s#$tmpd#<tmp-dir>#g" -e "s#$vard#<var-tmp-dir>#g"; }

# One domain run, traced: its exit, its stderr's last line, and every directory the helper's process opened for reading
# (openat of a directory without O_PATH: the JDK's Files.list opens it O_RDONLY, then fdopendir, as T1's rows show; the
# tracer has no getdents row yet, J5).
traced() {  # $1 label, $2 cwd; the helper's arguments follow
  local label=$1 cwd=$2; shift 2
  local rec=$here/$label.tsv
  set +e
  (cd "$cwd" && "${J[@]}" NativeTrace --record "$rec" -- "${J[@]}" NativeDomain "$@" < /dev/null 2> >(cat > "$here/$label.err") | cat > "$here/$label.out"; exit "${PIPESTATUS[0]}")
  local exit=$?; sleep 0.2
  set -e
  printf '%s: exit %s; %s\n' "$label" "$exit" "$(grep -E 'domain:|STOP' "$here/$label.err" | tail -1 | mask)"
  python3 - "$rec" <<'PY' | mask
import sys, base64, os, urllib.parse
rows = open(sys.argv[1]).read().splitlines()[1:]
listed = []
for row in rows:
    f = row.split("\t")
    if f[2] != "openat" or int(f[4]) < 0: continue
    flags = int(f[3])
    if flags & 0x200000: continue
    argv = base64.b64decode(f[7]).split(b"\0")
    if b"NativeDomain" not in argv: continue
    path = urllib.parse.unquote(f[6][len("file://"):]).rstrip("/") or "/"
    if not os.path.isdir(path) or path.startswith(("/proc", "/sys")): continue
    if path not in listed: listed.append(path)
print("  listed by the helper (%d): %s" % (len(listed), " ".join(listed)))
PY
}
roots() {  # $1 parent: a test's roots as MutationDomainTest makes them
  mkdir -p "$1/owner" "$1/store/ab" "$1/lower"
  printf 'denied bytes' > "$1/store/ab/ab$(printf '0%.0s' {1..62})"; printf 'lower bytes' > "$1/lower/f"
}

echo "-- R2's directory: the pinned Gradle's Test task temporary directory (a private project, no dependency)"
gradle_bin=$(ls -d "$repo"/.gradle-user/wrapper/dists/gradle-8.10-bin/*/gradle-8.10/bin/gradle | head -1)
p=$here/proj; mkdir -p "$p"
printf 'rootProject.name = "p"\n' > "$p/settings.gradle"
printf 'plugins { id "java" }\ndef gate = tasks.register("gateTest", Test)\ntasks.register("show") { doLast {\n  println "test temporaryDir: " + tasks.test.temporaryDir\n  println "gateTest temporaryDir: " + gate.get().temporaryDir\n  println "test workingDir: " + tasks.test.workingDir\n  println "test systemProperties: " + tasks.test.systemProperties\n  println "test jvmArgs: " + tasks.test.jvmArgs\n} }\n' > "$p/build.gradle"
(cd "$p" && GRADLE_USER_HOME=$here/home "$gradle_bin" --offline --no-daemon -q show) 2>&1 | sed -e "s#$p#<project>#g"
echo "  (the test JVM's java.io.tmpdir: T1's record, docs/notes/m5-mutdeep-f2-domain-data/stage14-T1-opens.tsv.gz: JUnit's directories beneath /tmp)"

echo "-- L0, as built: every root beneath the checkout's build/ (MutationDomainTest's scratch)"
roots "$here/L0"
traced L0 "$here/L0/owner" --scratch "$here/L0/owner" --store "$here/L0/store" --deny-read "$here/L0/store" -- /usr/bin/true

echo "-- L1, J7 as written: the test's scratch beneath /tmp (the builder's first command, J7-tmp-owner.log)"
roots "$tmpd/L1"
traced L1 "$tmpd/L1/owner" --scratch "$tmpd/L1/owner" --store "$tmpd/L1/store" --deny-read "$tmpd/L1/store" -- /usr/bin/true

echo "-- L2, split: the owner beneath build/, the store and its denial beneath /tmp"
mkdir -p "$here/L2/owner"; roots "$tmpd/L2"
traced L2 "$here/L2/owner" --scratch "$here/L2/owner" --store "$tmpd/L2/store" --deny-read "$tmpd/L2/store" -- /usr/bin/true
traced L2-tmp "$here/L2/owner" --scratch "$here/L2/owner" --store "$tmpd/L2/store" --deny-read "$tmpd/L2/store" --tmp -- /usr/bin/true
entry="store/ab/ab$(printf '0%.0s' {1..62})"
printf '  L2, no domain at all: ln of the denied entry into the owner: %s\n' \
  "$(ln "$tmpd/L2/$entry" "$here/L2/owner/hardlink" 2>&1 | sed 's/.*: //' || true)"
printf '  L2, no domain at all: rename(2) of an owner file into the store: %s\n' \
  "$(printf x > "$here/L2/owner/mine"; python3 -c 'import os,sys
try: os.rename(sys.argv[1], sys.argv[2]); print("renamed")
except OSError as e: print(e.strerror)' "$here/L2/owner/mine" "$tmpd/L2/store/ab/mine")"

echo "-- L3, one new directory beneath /var/tmp: every root of the case in it"
roots "$vard/L3"
traced L3 "$vard/L3/owner" --scratch "$vard/L3/owner" --store "$vard/L3/store" --deny-read "$vard/L3/store" -- /usr/bin/true
traced L3-tmp "$vard/L3/owner" --scratch "$vard/L3/owner" --store "$vard/L3/store" --deny-read "$vard/L3/store" --tmp -- /usr/bin/true
printf '  L3, no domain at all: ln of the denied entry into the owner: %s\n' \
  "$(ln "$vard/L3/$entry" "$vard/L3/owner/hardlink" 2>&1 && echo linked && rm "$vard/L3/owner/hardlink")"
printf '  mounts: build/ %s, /tmp %s, /var/tmp %s (the mount point of each, by stat)\n' \
  "$(stat -c %m "$here")" "$(stat -c %m "$tmpd")" "$(stat -c %m "$vard")"

set +e
echo "-- L3: MutationDomainTest's four cases, each run as the test runs it, its roots beneath one new directory of /var/tmp"
d=$vard/case; mkdir -p "$d"
domain() { "${J[@]}" NativeDomain --scratch "$1" --store "$2" --deny-read "$2" "${@:3}"; }
# thirtyEightAttempts...: DomainProbe's driver, its base beneath the directory (its code unchanged)
mkdir "$d/probe"; (cd "$d" && piped "$here/c1.out" "${J[@]}" DomainProbe driver "$d/probe"); echo "  case 1 driver: exit $?: $(grep -E 'attempts match|domain: abi' "$here/c1.out" | tr '\n' ' ' | mask)"
# tempGrantAndReadableLower...: no --tmp, --tmp, transfer
roots "$d/c2"
(cd "$d/c2/owner" && piped "$here/c2a.out" domain "$d/c2/owner" "$d/c2/store" -- "${J[@]}" DomainLines tmp); echo "  case 2 tmp, no --tmp: exit $?: $(tail -1 "$here/c2a.out")"
(cd "$d/c2/owner" && piped "$here/c2b.out" domain "$d/c2/owner" "$d/c2/store" --tmp -- "${J[@]}" DomainLines tmp); echo "  case 2 tmp, --tmp: exit $?: $(tail -1 "$here/c2b.out")"
(cd "$d/c2/owner" && piped "$here/c2c.out" domain "$d/c2/owner" "$d/c2/store" -- "${J[@]}" DomainLines transfer "$d/c2/owner" "$d/c2/lower" "$d/c2/store")
echo "  case 2 transfer: exit $?: $(grep '^transfer' "$here/c2c.out"); lower $(cat "$d/c2/lower/f"); denied $(cat "$d/c2/$entry")"
# aDescriptorOutsideGrants...: three stops before any listing
roots "$d/c3"; printf input > "$d/c3/external"
(cd "$d/c3/owner" && domain "$d/c3/owner" "$d/c3/store" -- /usr/bin/true < "$d/c3/external" 2>&1 | cat > "$here/c3a.out"; exit "${PIPESTATUS[0]}") || echo "  case 3 descriptor: exit $?: $(grep -o 'descriptor 0' "$here/c3a.out" | head -1)"
(cd "$d/c3/owner" && piped "$here/c3b.out" domain "$d/c3/store" "$d/c3/store" -- /usr/bin/true) || echo "  case 3 scratch in store: exit $?: $(grep -o 'scratch beneath /tmp or S2' "$here/c3b.out")"
(cd "$d/c3/owner" && piped "$here/c3c.out" "${J[@]}" NativeDomain --scratch /tmp --store "$d/c3/store" -- /usr/bin/true) || echo "  case 3 scratch /tmp: exit $?"
# eachDeniedPathKeepsItsUnixSpelling...
mkdir -p "$d/c4/owner" "$d/c4/store:colon" "$d/c4/other:colon"; printf first > "$d/c4/store:colon/f"; printf second > "$d/c4/other:colon/f"
ln -s "$d/c4/store:colon" "$d/c4/owner/alias"
(cd "$d/c4/owner" && piped "$here/c4.out" "${J[@]}" NativeDomain --scratch "$d/c4/owner" --store "$d/c4/store:colon" --deny-read "$d/c4/store:colon" --deny-read "$d/c4/other:colon" -- \
  "${J[@]}" DomainLines read "$d/c4/store:colon/f" "$d/c4/other:colon/f" "$d/c4/owner/alias/f")
echo "  case 4 denied spellings: exit $?: $(grep -c '^refused' "$here/c4.out") refused"

echo "-- item 15's K0: the gate's tree_versions runs java -version and javac -version for real, inside a domain with no /tmp grant"
mkdir -p "$vard/k0/owner" "$vard/k0/store"
(cd "$vard/k0/owner" && piped "$here/k0-in.out" "${J[@]}" NativeDomain --scratch "$vard/k0/owner" --store "$vard/k0/store" --deny-read "$vard/k0/store" -- \
  /bin/sh -c 'java -version 2>&1; echo "exit $?"; javac -version 2>&1; echo "exit $?"')
{ java -version 2>&1; echo "exit $?"; javac -version 2>&1; echo "exit $?"; } < /dev/null > "$here/k0-out.out"
printf '  inside: %s\n  outside: %s\n  the same bytes but the domain line: %s\n' "$(grep -v '^domain:' "$here/k0-in.out" | sha256sum | cut -c1-16)" \
  "$(sha256sum < "$here/k0-out.out" | cut -c1-16)" "$(cmp -s <(grep -v '^domain:' "$here/k0-in.out") "$here/k0-out.out" && echo yes || echo no)"
