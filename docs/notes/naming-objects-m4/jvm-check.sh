#!/usr/bin/env bash
# The values that docs/notes/naming-objects-m4.md compares with the model's: the Java sources of the examples m4-objects,
# m4-dispatch, m4-throw and m4-args of docs/ir-spec.md section 11, compiled by javac and run on the JVM by a small driver.
# Usage: jvm-check.sh [scratch dir]   (default build/naming-objects-m4-jvm under the repository root)
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
root="$(cd "$here/../../.." && pwd)"
out="${1:-$root/build/naming-objects-m4-jvm}"
mkdir -p "$out"
python3 - "$root/docs/ir-spec.md" "$out" <<'PY'
import re, sys, os
text = open(sys.argv[1]).read()
out = sys.argv[2]
drivers = {
 'm4-objects': 'A x = new A(7, 3); System.out.println(x.x + " " + x.w.length + " " + x.f + " " + x.b);'
               ' A y = new A(7); System.out.println(y.x + " " + y.w.length);'
               ' A z = A.make(-5); System.out.println(z.x + " " + z.w.length);'
               ' A s = new A(0, 0); s.set(300); System.out.println(s.x + " " + s.f + " " + s.b);',
 'm4-dispatch': 'System.out.println("viaIface " + A.viaIface(7));',
 'm4-args': 'System.out.println("viaArrays " + A.viaArrays(4)); System.out.println("useByte " + A.useByte(300));'
            ' System.out.println("useFlag " + A.useFlag(3));',
 'm4-throw': 'try { A.app(0); } catch (Throwable e) { System.out.println("app throws " + e.getClass().getName() + " " + e.getClass().getSuperclass().getName()); }',
}
for name, body in drivers.items():
    src = re.search(r'<!-- source-m4: %s -->\n```java\n(.*?)\n```' % name, text, re.S).group(1)
    d = os.path.join(out, name, 'p')
    os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'A.java'), 'w').write(src)
    open(os.path.join(d, 'Check.java'), 'w').write('package p;\npublic class Check { public static void main(String[] a) { %s } }\n' % body)
PY
for n in m4-objects m4-dispatch m4-args m4-throw; do
  (cd "$out/$n" && javac -d classes p/*.java && echo "-- $n" && java -cp classes p.Check)
done
