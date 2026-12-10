#!/usr/bin/env python3
"""The one reader of the hashed side's set (architect, M5-mutdeep-f2 round 18; decision "M5-mutdeep-f2, round 18's form", item 2): round
17's reader (refs17.py, nests_from_code: the class constants ExtractionMemo.<clinit> passes to List.of for OWN_CLASSES, and the class constant
before each invokestatic of ExtractionMemo.nestHash in any class of main's compiled CLI jar; a call on anything but a class constant only in
ExtractionMemo.identity; any other reference to nestHash a stop), as one program that every check uses: the listing (refs18.py) imports it;
K (a) (KeyCode18.java) and K (c)'s keep half (KeepCode18.java) run it. Nothing of it reads source text: its one input is a jar.

  python3 nests18.py A_CLI_JAR X,Y,...     (main's compiled CLI jar; the self-test's declared list)
Prints "nests: X Y Z" (sorted) and exits 0 when the set read from the code equals the declared list; prints "STOP: ..." lines and exits 2
otherwise, and on anything that goes wrong (a file that is not a jar, a class file the format reader refuses: a crash is a stop, N77).
"""
import os, struct, sys

sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from classfile18 import Stop, parse, insns, refs14, zipfile, MEMO, NEST_HASH, NEST_HASH_DESC, IDENTITY   # noqa: E402


def nests_from_code(jar_path, stops):
    """The hashed side's set, read from main's compiled code: the class constants OWN_CLASSES is built from, and the class constant before each
    nestHash call; a nestHash call on anything else is allowed only in ExtractionMemo.identity (the loop over OWN_CLASSES)."""
    out = set()
    classes = {}
    with zipfile.ZipFile(jar_path) as z:
        for n in z.namelist():
            if n.endswith(".class") and n.startswith("achates/cli/"):
                try:
                    p = parse(z.read(n))
                except (Stop, struct.error, IndexError, TypeError, ValueError) as e:
                    stops.append("the nests' jar %s!%s: %s" % (os.path.basename(jar_path), n, e)); continue
                classes[p["this"]] = p
    memo = classes.get(MEMO)
    if memo is None:
        stops.append("the nests' jar holds no " + MEMO); return out

    def is_class_ldc(cp, op, k):
        return op in (18, 19) and k is not None and cp[k] is not None and cp[k][0] == 7

    def cls(cp, k):
        return cp[cp[k][1]][1]

    # OWN_CLASSES: ldc X; ...; invokeinterface List.of(n objects); putstatic OWN_CLASSES, in <clinit>
    cp = memo["cp"]
    clinit = next((code for name, desc, flags, code in memo["methods"] if name == "<clinit>"), b"")
    seq = insns(clinit)
    found = False
    for i, (op, k) in enumerate(seq):
        if op == 179 and k is not None and cp[k][0] == 9 and cp[cp[cp[k][2]][1]][1] == "OWN_CLASSES":
            found = True
            if i < 1 or seq[i - 1][0] not in (184, 185) or refs14.member(cp, seq[i - 1][1])[:2] != ("java/util/List", "of"):
                stops.append("OWN_CLASSES is not built by List.of"); break
            desc = refs14.member(cp, seq[i - 1][1])[2]
            arity = desc.count("Ljava/lang/Object;")
            if desc.startswith("([") or arity == 0 or i - 1 - arity < 0:
                stops.append("OWN_CLASSES is built by List.of%s, not from class constants" % desc); break
            for op2, k2 in seq[i - 1 - arity:i - 1]:
                if not is_class_ldc(cp, op2, k2):
                    stops.append("an element of OWN_CLASSES is not a class constant"); break
                out.add(cls(cp, k2))
            break
    if not found:
        stops.append("no putstatic OWN_CLASSES in ExtractionMemo.<clinit>")
    # every reference to nestHash in every class of the jar
    for this, p in sorted(classes.items()):
        cp, bsms = p["cp"], p["bsms"]
        for name, desc, flags, code in p["methods"]:
            seq = insns(code)
            for i, (op, k) in enumerate(seq):
                if k is None or cp[k] is None:
                    continue
                paths = []
                refs14.follow(cp, bsms, k, "invoke" if op in refs14.INVOKE else "op%d" % op, paths, set())
                for mk, path in paths:
                    if refs14.member(cp, mk) != (MEMO, NEST_HASH, NEST_HASH_DESC):
                        continue
                    if op != 184 or path != "invoke":
                        stops.append("%s.%s%s references nestHash by %s, not by an invokestatic of a class constant" % (this, name, desc, path)); continue
                    if i >= 1 and is_class_ldc(cp, *seq[i - 1]):
                        out.add(cls(cp, seq[i - 1][1]))
                    elif this == MEMO and (name, desc) == IDENTITY and any(o == 178 and cp[kk][0] == 9 and cp[cp[cp[kk][2]][1]][1] == "OWN_CLASSES" for o, kk in seq if kk is not None) \
                            and not any(is_class_ldc(cp, o, kk) for o, kk in seq):
                        pass   # the loop over OWN_CLASSES, whose constants are read above
                    else:
                        stops.append("%s.%s%s calls nestHash on something that is not a class constant" % (this, name, desc))
        for k, c in enumerate(cp):   # an unreached constant naming nestHash (a handle no instruction uses, a stray Methodref)
            if c and c[0] in (10, 11) and refs14.member(cp, k) == (MEMO, NEST_HASH, NEST_HASH_DESC):
                reached = any(kk == k for _, kk in (x for name, desc, flags, code in p["methods"] for x in insns(code)))
                if not reached:
                    stops.append("%s holds an unreached constant naming nestHash" % this)
    return {x[len("achates/cli/"):] if x.startswith("achates/cli/") else x for x in out}



def read(jar_path, declared, stops):
    """The set, and a stop when it is not the declared list (a set of simple names)."""
    code_set = nests_from_code(jar_path, stops)
    if code_set != set(declared):
        stops.append("the nest set in main's compiled code is {%s}; the declared list is {%s}" % (" ".join(sorted(code_set)), " ".join(sorted(declared))))
    return code_set


def main(argv):
    if len(argv) != 2:
        print("STOP: nests18.py takes A_CLI_JAR and the declared list X,Y,..."); return 2
    stops = []
    try:
        s = read(argv[0], {x for x in argv[1].split(",") if x}, stops)
    except Exception as e:   # N77: a crash is a stop
        stops.append("the reader failed: %r" % e); s = set()
    if stops:
        for x in stops:
            print("STOP: " + x)
        return 2
    print("nests: " + " ".join(sorted(s)))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
