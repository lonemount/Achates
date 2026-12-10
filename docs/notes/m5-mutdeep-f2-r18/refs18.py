#!/usr/bin/env python3
"""The self-test's listing of the bracketed calls (architect, M5-mutdeep-f2 round 18): round 17's refs17.py (the identity rule, the
assumptions and stops of decision "M5-mutdeep-f2, round 17's form") with round 18's changes: the hashed side's set comes from the one
reader, nests18.py, which K (a) and K (c)'s keep half run as well (F39); a Synthetic attribute counts as synthetic (N75, classfile18.py);
a loaded jar with no manifest is a stop (N76); anything that goes wrong is a stop, exit 2, never a traceback's exit 1 (N77); and, when
--bracket-api names the harness's bracket opener and closer, the bracketing declaration is held to B's class files (N78): every declared
method opens a bracket once, invokes its one target once after it and closes after that, in instruction order, and no undeclared method
of the CLI's jar opens a bracket.

  python3 refs18.py --nests-jar A_CLI_JAR --nests-declared X,Y,... [--bracketing OWNER.NAME(DESC)=TOWNER.TNAME[,...]]
                    [--bracket-api OWNER.NAME(DESC),OWNER.NAME(DESC)] JAR...

The verdicts are round 16's: on the hashed side allowed; on the caller side allowed only as an invoke instruction of a target inside a
bracketing method; anything else refused. Output: the nests; the targets; R; one line per reference; counts. Exit 0; 2 on a stop.
"""
import os, re, struct, sys, zipfile

sys.dont_write_bytecode = True
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "m5-mutdeep-f2-r14"))
import refs14   # noqa: E402  (code_refs, follow, member, INVOKE, LEN, CPREF: the reader of the format, JVMS 4.4 and 4.7.23)
import nests18   # noqa: E402  (the one reader)
from classfile18 import Stop, parse, insns, load, ACC_FINAL, ACC_INTERFACE, ACC_ABSTRACT, ACC_BRIDGE, ACC_SYNTHETIC, CLI_JAR   # noqa: E402

TARGETS = [("achates/conformance/Harness", "runOperation"), ("achates/conformance/Harness", "runVectors"),
           ("achates/diff/Diff", "run"), ("achates/cli/EvidenceJudge", "run")]


def references(p):
    cp, bsms = p["cp"], p["bsms"]
    refs, reached = [], set()
    for name, desc, flags, code in p["methods"]:
        for op, k in refs14.code_refs(code):
            out = []
            how = "invoke" if op in refs14.INVOKE else "invokedynamic" if op == 186 else "ldc" if op in (18, 19, 20) else "op%d" % op
            refs14.follow(cp, bsms, k, how, out, set())
            for mk, path in out:
                reached.add(mk)
                refs.append((name, desc, flags, path, refs14.member(cp, mk)))
    unreached = [refs14.member(cp, k) for k, c in enumerate(cp) if c and c[0] in (10, 11) and k not in reached]
    strings = [cp[c[1]][1] for c in cp if c and c[0] == 8]
    return refs, unreached, strings


def bracketing_spec(spec):
    m = re.match(r"^(.+)\.([^.(]+)(\(.*\)[^=]*)=([^.]+(?:/[^.]+)*)\.([^.]+)$", spec)
    if not m:
        raise SystemExit("a bracketing method is named OWNER.NAME(DESC)=TARGETOWNER.TARGETNAME: " + spec)
    return (m.group(1), m.group(2), m.group(3)), (m.group(4), m.group(5))


def opt(argv, name):
    return argv[argv.index(name) + 1] if name in argv else None


def listing(argv):
    nests_jar, declared = opt(argv, "--nests-jar"), opt(argv, "--nests-declared")
    if nests_jar is None or declared is None:
        raise SystemExit("--nests-jar A_CLI_JAR and --nests-declared X,Y,... are required (nothing is read from source text)")
    bracketing = dict(bracketing_spec(s) for s in (opt(argv, "--bracketing") or "").split(",") if s)
    api = tuple(member_spec(s) for s in (opt(argv, "--bracket-api") or "").split(",") if s)
    if api and len(api) != 2:
        raise SystemExit("--bracket-api names the opener and the closer: OWNER.NAME(DESC),OWNER.NAME(DESC)")
    skip = {"--nests-jar", "--nests-declared", "--bracketing", "--bracket-api"}
    jars = [a for i, a in enumerate(argv) if not a.startswith("--") and (i == 0 or argv[i - 1] not in skip)]
    stops = []
    declared_set = {x for x in declared.split(",") if x}
    nests18.read(nests_jar, declared_set, stops)   # the one reader: a stop when the code's set is not the declared list
    nest_names = declared_set
    loaded = load(jars, stops)
    hashed_pattern = re.compile(r"^achates/cli/(%s)(\$[^/]*)?$" % "|".join(sorted(map(re.escape, nest_names))) if nest_names else r"(?!)")
    cli_classes = {p["this"] for jar, p in loaded if CLI_JAR.match(jar)}
    for x in sorted(nest_names):
        if "achates/cli/" + x not in cli_classes:
            stops.append("the nest set names %s, and the CLI's jar holds no achates/cli/%s.class" % (x, x))

    def hashed(jar, this):
        return not CLI_JAR.match(jar) or hashed_pattern.match(this) is not None

    targets = set()
    for owner, name in TARGETS:
        owners = [(jar, p) for jar, p in loaded if p["this"] == owner]
        if len(owners) != 1:
            stops.append("the target %s.%s's owner is held by %d loaded jars" % (owner, name, len(owners))); continue
        jar, p = owners[0]
        if not p["access"] & ACC_FINAL or p["access"] & (ACC_INTERFACE | ACC_ABSTRACT):
            stops.append("the target %s.%s's owner is not a final class (access 0x%04x)" % (owner, name, p["access"]))
        if p["super"] != "java/lang/Object" or p["interfaces"]:
            stops.append("the target %s.%s's owner extends %s and implements [%s] (java/lang/Object and nothing expected)" % (owner, name, p["super"], ", ".join(p["interfaces"])))
        found = sorted(desc for n, desc, flags, code in p["methods"] if n == name)
        if len(found) != 1:
            stops.append("the target %s.%s has %d methods of that name in its owner (%s)" % (owner, name, len(found), ", ".join(found) or "none"))
        else:
            targets.add((owner, name, found[0]))
    for (owner, name, desc), bound in sorted(bracketing.items()):
        found = [flags for jar, p in loaded if CLI_JAR.match(jar) and p["this"] == owner for n, d, flags, code in p["methods"] if n == name and d == desc]
        if len(found) != 1:
            stops.append("the bracketing method %s.%s%s is in the CLI's jar %d times" % (owner, name, desc, len(found)))
        elif found[0] & (ACC_BRIDGE | ACC_SYNTHETIC):
            stops.append("the bracketing method %s.%s%s is %s" % (owner, name, desc, "a bridge method" if found[0] & ACC_BRIDGE else "synthetic"))
        if bound not in [t[:2] for t in targets]:
            stops.append("the bracketing method %s.%s%s is bound to %s.%s, which is not a target" % (owner, name, desc, bound[0], bound[1]))
    if api:
        bracket_api_check(loaded, bracketing, targets, api, stops)
    if stops:
        for s in stops:
            print("STOP: " + s)
        return 2

    table, extra = [], []
    for jar, p in loaded:
        side = "hashed" if hashed(jar, p["this"]) else "caller"
        refs, unreached, strings = references(p)
        for name, desc, flags, how, t in refs:
            table.append((side, jar, p["this"], name, desc, flags, how, t))
        for t in unreached:
            extra.append((side, jar, p["this"], "unreached constant", t))
        for s in strings:
            extra.append((side, jar, p["this"], "string", s))
    R = set(targets)
    while True:
        new = {(c, n, d) for side, jar, c, n, d, flags, how, t in table if side == "hashed" and t in R and (c, n, d) not in R}
        if not new:
            break
        R |= new
    r_names = {(o, n) for o, n, d in R}
    distinctive = {n for o, n, d in R} - {"run"}

    def show(t):
        return "%s.%s%s" % (t[0], t[1], t[2])

    print("hashed nests of the CLI's jar (from main's compiled code, equal to the declared list): " + " ".join(sorted("achates/cli/" + x for x in nest_names)))
    print("the targets, their descriptors read from their owners' class files (each owner final, superclass java/lang/Object, no superinterface): " + " ".join(sorted(show(t) for t in targets)))
    print("R, the result code (the targets, and the hashed methods that reference R, to a fixpoint): " + " ".join(sorted(show(t) for t in R - targets)))
    counts = {}

    def count(verdict, side):
        k = verdict.split(" (")[0] + " " + side
        counts[k] = counts.get(k, 0) + 1

    own_invokes = {}
    for side, jar, c, n, d, flags, how, t in table:
        if t not in R and t[:2] not in r_names:
            continue
        if side == "hashed":
            verdict = "allowed (hashed: main's code, held by K (a))"
        elif t not in R:
            verdict = "refused (an owner and name of R with a descriptor that is not R's)"
        elif how == "invoke" and t in targets and (c, n, d) in bracketing and t[:2] != bracketing[(c, n, d)]:
            verdict = "refused (an invoke of a target that is not the bracketing method's own)"
        elif how == "invoke" and t in targets and (c, n, d) in bracketing:
            own_invokes[(c, n, d)] = own_invokes.get((c, n, d), 0) + 1
            verdict = "allowed (a bracketing method's invoke of a target)" if own_invokes[(c, n, d)] == 1 else "refused (a bracketing method's second invoke of its target)"
        elif t not in targets:
            verdict = "refused (the caller side references result code that is not a target)"
        elif how != "invoke":
            verdict = "refused (a target by a handle, " + how + ", not an invoke)"
        else:
            verdict = "refused (an invoke of a target outside every bracketing method)"
        count(verdict, side)
        print("%s\t%s\t%s\t%s%s%s\t%s\t%s" % (verdict, jar, c, n, d, " [bridge]" if flags & ACC_BRIDGE else " [synthetic]" if flags & ACC_SYNTHETIC else "", how, show(t)))
    for side, jar, c, kind, t in extra:
        hit = (kind == "unreached constant" and (t in R or t[:2] in r_names)) or (kind == "string" and t in distinctive)
        if not hit:
            continue
        what = show(t) if kind == "unreached constant" else '"%s"' % t
        if side == "hashed":
            verdict = "allowed (hashed: main's code, held by K (a))"
        elif kind == "unreached constant":
            verdict = "refused (an unreached constant naming R)"
        else:
            verdict = "refused (a string equal to a name of R)"
        count(verdict, side)
        print("%s\t%s\t%s\t-\t%s\t%s" % (verdict, jar, c, kind, what))
    print("counts: " + ", ".join("%s %d" % (k, v) for k, v in sorted(counts.items())))
    return 0


def member_spec(spec):
    m = re.match(r"^(.+)\.([^.(]+)(\(.*\).*)$", spec)
    if not m:
        raise SystemExit("a bracket API method is named OWNER.NAME(DESC): " + spec)
    return (m.group(1), m.group(2), m.group(3))


def bracket_api_check(loaded, bracketing, targets, api, stops):
    """N78: the declaration against B's class files, by the bracket API's call sites."""
    opener, closer = api
    for jar, p in loaded:
        if not CLI_JAR.match(jar):
            continue
        cp = p["cp"]
        for name, desc, flags, code in p["methods"]:
            me = (p["this"], name, desc)
            opens, closes, hits = [], [], []
            for i, (op, k) in enumerate(insns(code)):
                if op not in refs14.INVOKE or k is None or cp[k] is None or cp[k][0] not in (10, 11):
                    continue
                m = refs14.member(cp, k)
                if m == opener:
                    opens.append(i)
                elif m == closer:
                    closes.append(i)
                elif me in bracketing and m in targets and m[:2] == bracketing[me]:
                    hits.append(i)
            if opens and me not in bracketing:
                stops.append("%s.%s%s opens a bracket (%s.%s) and is not declared bracketing" % (me + opener[:2]))
            if me in bracketing and not (len(opens) == 1 and len(hits) == 1 and closes and opens[0] < hits[0] < min(closes)):
                stops.append("the bracketing method %s.%s%s does not open its bracket once before its one invoke of its target and close it after"
                             " (opens at %s, the target at %s, closes at %s)" % (me + (opens, hits, closes)))


def main(argv):
    try:
        return listing(argv)
    except SystemExit:
        raise
    except Exception as e:   # N77: a crash is a stop
        print("STOP: the listing failed: %r" % e)
        return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
