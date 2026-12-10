#!/usr/bin/env bash
# The twenty-ninth note's F40 measurement for scripts/gate.sh:1255 (architect, 2026-10-16): a JVM writer into `grep -q` under pipefail.
# HotSpot ignores SIGPIPE, so a write after the reader's exit fails inside the JVM (PrintStream keeps the error) and the JVM exits 0.
# Two million lines, the first matching; three runs; prints the pipeline's statuses.
#   bash docs/notes/m5-mutdeep-f2-n29/f40-jvm.sh > docs/notes/m5-mutdeep-f2-n29/f40-jvm.out     (from the checkout; seconds)
set -u
S=$(mktemp -d /var/tmp/n29-f40j.XXXXXXXX)
printf 'public class P { public static void main(String[] a) { for (int i = 0; i < 2000000; i++) System.out.println("gen/line " + i); } }\n' > "$S/P.java"
for i in 1 2 3; do
  ( cd "$S" && bash -c 'set -o pipefail; /opt/java/openjdk/bin/java P.java | /usr/bin/grep -q "^gen/"; echo "run '"$i"': PIPESTATUS ${PIPESTATUS[*]}"' )
done
python3 -c 'import shutil,sys; shutil.rmtree(sys.argv[1], ignore_errors=True)' "$S"
