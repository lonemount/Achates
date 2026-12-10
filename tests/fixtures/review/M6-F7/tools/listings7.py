#!/usr/bin/env python3
"""listings7.py twins|near <dir of the fixtures' .asm> <out dir> [<plant>]

The review of M6-F7 writes its probes from the three fixtures' own listings (tests/fixtures/java/spec/AllStatic{Link,New,Field}.asm),
so that they follow the fixtures. Not product code; no file written here carries the fixture marker in the checkout (run.sh writes them
into a scratch root only).

  twins: the three listings under their own names and headers, with the eleven static methods of Object's names removed, but the
         judged `hashCode()I` of AllStaticLink (a judged method stays). docs/ir-spec.md L12: Link(T) resolves no member of T, "no
         declaration in T's hierarchy decides the outcome", so the IR, manifest, Lean and evidence of the twins are the goldens.
  near:  three listings of near misses, one class per variant n of the twelve below, each the fixture's all-static class renamed:
         n = All (the class as it is), or one of the eleven made an instance method (`static` dropped):
           NearLink.asm   the primary class spec/NearLink is AllStaticLink as it is; spec/NearLink_<n> are the variants;
           NearNew.asm    spec/NearNew has make_<n>(I)I, AllStaticNew's `make` on spec/NearNewT_<n>;
           NearField.asm  spec/NearField has read_<n>(Lspec/NearFieldT_<n>;)I, AllStaticField's `read` on spec/NearFieldT_<n>.
         On the JVM, a class that declares one of Object's final methods (getClass, notify, notifyAll, wait x3) as an instance method
         is not defined (JVMS 5.4.5, 4.10: it overrides a final method); one of the five others is (tools/Link7.java checks both).
  plant: (twins only) `hash8`: AllStaticLink's hashCode returns 8, so its twin is no twin (the comparison must see it).
"""
import os, re, sys

OBJ = [("getClass", "()Ljava/lang/Class;"), ("hashCode", "()I"), ("equals", "(Ljava/lang/Object;)Z"), ("clone", "()Ljava/lang/Object;"),
       ("toString", "()Ljava/lang/String;"), ("notify", "()V"), ("notifyAll", "()V"), ("wait", "()V"), ("wait", "(J)V"),
       ("wait", "(JI)V"), ("finalize", "()V")]
VARIANT = {"getClass": OBJ[0], "hashCode": OBJ[1], "equals": OBJ[2], "clone": OBJ[3], "toString": OBJ[4], "notify": OBJ[5],
           "notifyAll": OBJ[6], "wait0": OBJ[7], "waitJ": OBJ[8], "waitJI": OBJ[9], "finalize": OBJ[10]}
NAMES = ["All"] + list(VARIANT)
FINAL = {"getClass", "notify", "notifyAll", "wait0", "waitJ", "waitJI"}


def parse(text):
    """(header lines, comment lines, [(class line, [blocks])]) where a block is a list of lines (a .field line or a method)."""
    lines = text.split("\n")
    header, i = [], 0
    while i < len(lines) and lines[i].startswith("//"):
        header.append(lines[i]); i += 1
    classes, comments = [], []
    while i < len(lines):
        l = lines[i]
        if l.startswith(".class "):
            classes.append((l, []))
        elif l.startswith(".method "):
            j = i
            while lines[j] != ".end":
                j += 1
            classes[-1][1].append(lines[i:j + 1]); i = j
        elif l.startswith(".field "):
            classes[-1][1].append([l])
        elif l.strip() == "" or l.startswith(";"):
            if not classes:
                comments.append(l)
        else:
            raise SystemExit("listings7: line %d not read: %r" % (i + 1, l))
        i += 1
    return header, comments, classes


def sig(block):
    m = re.match(r"^\.method (.*) (\S+) (\S+)$", block[0])
    return (m.group(2), m.group(3), m.group(1).split()) if m else None


def emit(header, classes):
    out = list(header) + [""]
    for cl, blocks in classes:
        out.append(cl)
        for b in blocks:
            out.extend(b)
    return "\n".join(out) + "\n"


def rename(classes, old, new):
    w = re.compile(r"(?<=[\sL])" + re.escape(old) + r"(?=[\s;]|$)")   # a token, or a class type in a descriptor
    return [(w.sub(new, cl), [[w.sub(new, l) for l in b] for b in blocks]) for cl, blocks in classes]


def twins(src, out, plant):
    for stem in ("AllStaticLink", "AllStaticNew", "AllStaticField"):
        header, _, classes = parse(open(os.path.join(src, stem + ".asm")).read())
        res = []
        for cl, blocks in classes:
            kept = []
            for b in blocks:
                s = sig(b)
                if s and (s[0], s[1]) in OBJ and "static" in s[2]:
                    if not (stem == "AllStaticLink" and s[:2] == ("hashCode", "()I")):
                        continue
                    if plant == "hash8":
                        b = [l.replace("bipush 7", "bipush 8") for l in b]
                kept.append(b)
            res.append((cl, kept))
        n = sum(1 for _, bl in classes for b in bl if sig(b)) - sum(1 for _, bl in res for b in bl if sig(b))
        if n != (10 if stem == "AllStaticLink" else 11):
            raise SystemExit("listings7: %s: %d methods removed" % (stem, n))
        open(os.path.join(out, stem + ".asm"), "w").write(emit(header, res))


def variant(blocks, n):
    """the all-static class's blocks with variant n's method made an instance method"""
    if n == "All":
        return blocks
    want, res, hit = VARIANT[n], [], 0
    for b in blocks:
        s = sig(b)
        if s and (s[0], s[1]) == want:
            assert "static" in s[2]
            b = [b[0].replace(" static ", " ", 1)] + b[1:]; hit += 1
        res.append(b)
    assert hit == 1, n
    return res


def near(src, out):
    hdr = lambda feat, verdict, method: ["// achates-fixture", "// source: jvm-spec", "// feature: " + feat, "// compilers: assembler",
                                         "// milestone: M6", "// verdict: " + verdict, "// evidence: diff+monitor", "// method: " + method]
    # NearLink: the primary class is AllStaticLink renamed; then the twelve variants
    _, _, cs = parse(open(os.path.join(src, "AllStaticLink.asm")).read())
    assert len(cs) == 1
    classes = rename(cs, "spec/AllStaticLink", "spec/NearLink")
    for n in NAMES:
        classes += rename([(cs[0][0], variant(cs[0][1], n))], "spec/AllStaticLink", "spec/NearLink_" + n)
    open(os.path.join(out, "NearLink.asm"), "w").write(emit(hdr("NearLink", "ACCEPT", "inc(I)I"), classes))
    # NearNew and NearField: the caller's one method once per variant, on that variant's class
    for stem, t, meth, near_stem in (("AllStaticNew", "AllStaticNewT", "make", "NearNew"), ("AllStaticField", "AllStaticFieldT", "read", "NearField")):
        _, _, cs = parse(open(os.path.join(src, stem + ".asm")).read())
        assert [c for c, _ in cs] == [".class spec/%s 61" % stem, ".class spec/%s 61" % t], [c for c, _ in cs]
        caller, target = cs[0], cs[1]
        mblocks = []
        for n in NAMES:
            for b in rename([(caller[0], caller[1])], "spec/" + t, "spec/%sT_%s" % (near_stem, n))[0][1]:
                s = sig(b)
                assert s and s[0] == meth
                mblocks.append([b[0].replace(" %s " % meth, " %s_%s " % (meth, n), 1)] + b[1:])
        classes = [(".class spec/%s 61" % near_stem, mblocks)]
        for n in NAMES:
            classes += rename([(target[0], variant(target[1], n))], "spec/" + t, "spec/%sT_%s" % (near_stem, n))
        sel = "make_All(I)I" if meth == "make" else "read_All(Lspec/NearFieldT_All;)I"
        open(os.path.join(out, near_stem + ".asm"), "w").write(emit(hdr(near_stem, "ACCEPT", sel), classes))


def main(argv):
    mode, src, out = argv[0], argv[1], argv[2]
    plant = argv[3] if len(argv) > 3 else ""
    os.makedirs(out, exist_ok=True)
    if mode == "twins":
        twins(src, out, plant)
    elif mode == "near":
        near(src, out)
    else:
        raise SystemExit("listings7: twins|near")


if __name__ == "__main__":
    main(sys.argv[1:])
