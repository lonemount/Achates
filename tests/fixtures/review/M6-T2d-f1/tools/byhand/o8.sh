#!/usr/bin/env bash
# By hand, not in the gate (round 4's observation O8, docs/reviews/M6-T2d-f1.md; outside this task's paths): the trusted lifter's own
# link check, JvmVerifier.link (package achates.lift, frontend/lift), reads the input arguments of its JVM against
# ConstantExtraction.permitted, as F3's repair does, and links in that JVM. O8.java asks it about review/O8Sub, a class extending
# sun/security/util/Cache (java.base exports sun.security.util to named modules only), twice: on a class path, and launched from a main
# jar whose manifest has Add-Exports: java.base/sun.security.util (Main-Class achates.lift.O8, Class-Path the install's jars). It prints
# the measurement problem (null when the lifter trusts its JVM) and the link's outcome.
# Usage, from the repo root: tests/fixtures/review/M6-T2d-f1/tools/byhand/o8.sh
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
lib="$PWD/frontend/cli/build/install/achates/lib"
mkdir -p build
tmp="$(mktemp -d "$PWD/build/o8.XXXXXX")"
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/cls" "$tmp/empty"
javac -nowarn -cp "$lib/*" -d "$tmp/cls" "$here/O8.java" || exit 1
echo "class path: $(java -XX:+UseSerialGC -cp "$tmp/cls:$lib/*" achates.lift.O8 2>&1 | cut -c1-200)"
python3 - "$tmp" "$lib" <<'PY'
import os, sys
tmp, lib = sys.argv[1], sys.argv[2]
cp = ["file://" + tmp + "/cls/"] + ["file://" + os.path.join(lib, j) for j in sorted(os.listdir(lib)) if j.endswith(".jar")]
b = ("Class-Path: " + " ".join(cp)).encode()
out, first = [], True
while b:
    n = 72 if first else 71
    out.append((b"" if first else b" ") + b[:n]); b = b[n:]; first = False
open(tmp + "/o8.mf", "wb").write(b"Manifest-Version: 1.0\r\nMain-Class: achates.lift.O8\r\n" + b"\r\n".join(out)
                                 + b"\r\nAdd-Exports: java.base/sun.security.util\r\n\r\n")
PY
jar --create --file "$tmp/o8.jar" --manifest "$tmp/o8.mf" -C "$tmp/empty" . || exit 1
echo "-jar, Add-Exports: $(java -XX:+UseSerialGC -jar "$tmp/o8.jar" 2>&1 | cut -c1-200)"
