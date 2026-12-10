#!/usr/bin/env python3
"""P45's identity checks (architect, M5-mutdeep-f2 round 16): the two places outside the listing where a name decides a set (F34's class).

  python3 ident16.py nests SRC CLI_JAR     K (a)'s set for each X of the nest rule (the binary names achates/cli/<X> and achates/cli/<X>$<rest>
                                           in the CLI's jar) against the key's own set (ExtractionMemo.nestHash: X and the classes that X's
                                           NestMembers attribute names, each of which names X as its NestHost). Exit 0 when each X resolves
                                           to achates/cli/<X>.class and every member of the key's set is in K (a)'s (K (a) compares at least
                                           what the key hashes); 1 otherwise. A class in K (a)'s set that is not in the key's is printed
                                           "compared, not hashed" (the safe direction).
  python3 ident16.py dup JAR...            a binary name held by two jars among JAR..., or twice in one jar: exit 1, each named; else 0.
"""
import os, re, sys, zipfile

sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import refs16   # noqa: E402


def main(a):
    if a[0] == "nests":
        src, jar = a[1], a[2]
        names = refs16.nests(src)
        classes = {}
        with zipfile.ZipFile(jar) as z:
            for e in z.namelist():
                if e.endswith(".class"):
                    p = refs16.parse(z.read(e))
                    classes[p["this"]] = p
        bad = 0
        for x in sorted(names):
            host = "achates/cli/" + x
            if host not in classes:
                print("BAD  %s: the nest rule names it, and the CLI's jar holds no %s.class" % (x, host))
                bad += 1
                continue
            pattern = {c for c in classes if re.match(r"^%s(\$[^/]*)?$" % re.escape(host), c)}
            key = {host}
            for m in classes[host]["nest_members"]:
                if m in classes and classes[m]["nest_host"] == host:
                    key.add(m)
                else:
                    print("   %s names %s as a nest member, which %s" % (host, m, "is not in the jar" if m not in classes else "does not name it as host (not a member by the JVM's rule)"))
            missing = sorted(key - pattern)
            extra = sorted(pattern - key)
            print("%s %s: K (a)'s set %d classes, the key's nest %d; %s%s" % ("BAD " if missing else "ok  ", host, len(pattern), len(key),
                  "the key hashes what K (a) does not compare: " + " ".join(missing) if missing else "every hashed class compared",
                  "; compared, not hashed: " + " ".join(extra) if extra else ""))
            bad += 1 if missing else 0
        return 1 if bad else 0
    if a[0] == "dup":
        stops = []
        refs16.load(a[1:], stops)
        for s in stops:
            print("dup: " + s)
        return 1 if stops else 0
    print(__doc__, file=sys.stderr)
    return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
