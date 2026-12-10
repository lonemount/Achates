#!/usr/bin/env python3
"""REVIEW M3-T3c (reviewer; not product code): every fixture header against the manifest goldens.

Reads docs/fixture-format.md sections 2, 3.2, 4 and 8 and docs/ownership.md sections 7 and 8 again, with no product code: the
header of each fixture that has a manifest golden is parsed here, its parts are resolved to the ids of the manifest's entries here
(a selector by class, name, descriptor and the `-*`/`$*` wildcard; the implicit entry by the primary class without `<init>`,
`<clinit>`, the input hook `gen(I)` and the witnesses), and each (part, entry) pair is compared: the verdict with the status, then
the set of codes, then the details of a code the header lists with one (3.2, rules 1 to 3).

    headers.py <repo root> <manifest dir> [--list <fixtures list --json file>] [--flip <stem>] [--min-entries N]

Since M6-G4 (docs/fixture-format.md section 15): a golden under the unit kind `document` is a document fixture's, whose source is
tests/fixtures/<stem>.ir and nothing else (and a golden under a compiler has no `.ir` source); its header has `source: ir-document`,
no `evidence`, `witness`, `covers` or `bound`, and one or more method parts (no implicit entry); its primary class is the first
method's class in the document's order, and its package that class's (section 8).

With --list, the ids this script resolves for a (fixture, compiler) are compared with the harness's own `entries` where the
fixture is built (a disagreement is a failure: either the harness or this reading is wrong). --flip changes the verdict of the
first judged part of the fixture <stem> in memory (the power check: it must give a contradiction). Exit 1 on any failure.
"""
import json
import os
import re
import sys


def header(text):
    """The file part and the method parts, each a dict of key -> value, with 'selector' on method parts; or an error string."""
    lines = text.split("\n")
    if lines[0] != "// achates-fixture":
        return None, "line 1 is not the marker"
    parts = [{"selector": None, "line": 1}]
    for i, ln in enumerate(lines[1:], start=2):
        if not ln.startswith("//"):
            break
        if ln == "//":
            continue
        m = re.match(r"^// ([a-z]+): (.*\S)\s*$", ln)
        if not m:
            return None, "line %d: not a field" % i
        k, v = m.group(1), m.group(2).strip()
        if k == "method":
            parts.append({"selector": v, "line": i})
        else:
            if k in parts[-1]:
                return None, "line %d: key %s twice" % (i, k)
            parts[-1][k] = v
    return parts, None


def merged(parts):
    """Every part with the file part's fields where its own are missing (section 4)."""
    out = []
    for p in parts:
        q = dict(parts[0])
        q.update(p)
        out.append(q)
    return out


def primary_class(path, text):
    """docs/fixture-format.md section 8: Java <Name>; Kotlin <Name> when declared, else <Name>Kt; .asm the first .class directive.
    The package (with its dot, or empty) is the file's: Java and Kotlin its `package` line; .asm the package of its first .class
    (section 12, lint: "the package against the directory (8: .asm by its first .class line)"), so `Box#<init>(I)V` in a listing whose
    first class is review/CtorChainBefore names review.Box (M4-T2a step 5, A10)."""
    name = os.path.splitext(os.path.basename(path))[0]
    if path.endswith(".ir"):
        # section 15: the first line that does not start with `//`, and every byte after it, is the document
        lines = text.split("\n")
        i = 0
        while i < len(lines) and lines[i].startswith("//"):
            i += 1
        try:
            methods = json.loads("\n".join(lines[i:]))["methods"]
            primary = methods[0]["id"].split("#", 1)[0]
        except (ValueError, KeyError, IndexError, TypeError, AttributeError):
            return None, None
        return primary, primary[: primary.rindex(".") + 1] if "." in primary else ""
    if path.endswith(".asm"):
        m = re.search(r"^\.class\s+(?:(?:public|final|super|abstract|interface|synthetic|annotation|enum)\s+)*([\w/$]+)", text, re.M)
        if not m:
            return None, None
        primary = m.group(1).replace("/", ".")
        return primary, primary[: primary.rindex(".") + 1] if "." in primary else ""
    m = re.search(r"^\s*package\s+([\w.]+)\s*;?\s*$", text, re.M)
    pkg = m.group(1) + "." if m else ""
    if path.endswith(".kt"):
        if re.search(r"\b(class|object|interface)\s+%s\b" % re.escape(name), text):
            return pkg + name, pkg
        return pkg + name + "Kt", pkg
    return pkg + name, pkg


def split_id(mid):
    cls, rest = mid.split("#", 1)
    name, desc = rest[: rest.index("(")], rest[rest.index("("):]
    return cls, name, desc


def name_matches(sel_name, real):
    """Exact, or the wildcard `prefix-*` / `prefix$*`: the rest of the name after the first `-` or `$` that follows the prefix."""
    if sel_name.endswith("-*") or sel_name.endswith("$*"):
        prefix, sep = sel_name[:-2], sel_name[-2]
        return real.startswith(prefix) and len(real) > len(prefix) and real[len(prefix)] == sep
    return sel_name == real


def resolve(selector, ids, primary, pkg):
    """The ids of the document that a selector names (section 4)."""
    cls = primary
    rest = selector
    if "#" in selector:
        c, rest = selector.split("#", 1)
        cls = c if "." in c else (pkg or "") + c
    if "(" in rest:
        sel_name, sel_desc = rest[: rest.index("(")], rest[rest.index("("):]
    else:
        sel_name, sel_desc = rest, None
    out = []
    for mid in ids:
        c, n, d = split_id(mid)
        if c == cls and name_matches(sel_name, n) and (sel_desc is None or sel_desc == d):
            out.append(mid)
    return out


def witnesses(part, pkg, primary):
    """The methods a `witness` names, as (class, name) pairs."""
    w = part.get("witness")
    if not w:
        return set()
    out = set()
    for item in w.split(","):
        item = item.strip()
        if "=" in item:
            item = item.split("=", 1)[1]
        c, n = item.split("#", 1)
        cls = c if "." in c else (pkg or "") + c
        out.add((cls, n))
    return out


def implicit(ids, primary, pkg, part):
    """No method part: every method of the primary class but <init>, <clinit>, the hook `gen(I)…` and the witnesses."""
    wit = witnesses(part, pkg, primary)
    out = []
    for mid in ids:
        c, n, d = split_id(mid)
        if c != primary or n in ("<init>", "<clinit>"):
            continue
        if n == "gen" and d.startswith("(I)"):
            continue
        if (c, n) in wit:
            continue
        out.append(mid)
    return out


def compare(part, entry):
    """docs/fixture-format.md 3.2 against a manifest entry; the list of contradictions."""
    out = []
    verdict = part.get("verdict")
    status = entry["status"]
    if verdict == "ACCEPT" and status != "ACCEPTED" or verdict == "REJECT" and status != "REJECTED":
        return ["verdict %s, status %s%s" % (verdict, status, "" if status != "REJECTED" else " " + json.dumps(entry["reasons"]))]
    if verdict == "ACCEPT":
        for k in ("lean", "reads", "writes", "returns", "assumes", "externals", "callees", "hazards"):
            if k not in entry:
                out.append("ACCEPTED entry without %s" % k)
        return out
    want = [x.strip() for x in part.get("reason", "").split(",") if x.strip()]
    bare, detailed = set(), {}
    for w in want:
        code, _, detail = w.partition(":")
        if _ == "":
            bare.add(code)
        else:
            detailed.setdefault(code, set()).add(detail)
    for code in bare & set(detailed):
        out.append("%s both bare and with a detail in the header" % code)
    have = entry["reasons"]
    have_codes = {r["code"] for r in have}
    if have_codes != bare | set(detailed):
        out.append("codes %s in the header, %s in the manifest" % (sorted(bare | set(detailed)), sorted(have_codes)))
    for code, details in detailed.items():
        got = {r.get("detail", "") for r in have if r["code"] == code}
        if details != got:
            out.append("%s details %s in the header, %s in the manifest" % (code, sorted(details), sorted(got)))
    return out


def main():
    args = sys.argv[1:]
    root, mdir = args[0], args[1]
    listing, flip, min_entries = None, None, 0
    i = 2
    while i < len(args):
        if args[i] == "--list":
            listing = json.load(open(args[i + 1], encoding="utf-8"))
            i += 2
        elif args[i] == "--flip":
            flip = args[i + 1]
            i += 2
        elif args[i] == "--min-entries":
            min_entries = int(args[i + 1])
            i += 2
        else:
            print("usage: headers.py <root> <manifest dir> [--list F] [--flip STEM] [--min-entries N]", file=sys.stderr)
            sys.exit(2)
    by_key = {}
    if listing:
        for f in listing["fixtures"]:
            by_key[f["key"]] = f
    fails = 0
    docs = entries = accept = reject = unmatched = crosschecked = 0
    manifests = []
    for dp, _, fs in os.walk(mdir):
        for f in fs:
            if f.endswith(".manifest.json"):
                manifests.append(os.path.relpath(os.path.join(dp, f), mdir))
    for rel in sorted(manifests):
        compiler, stem = rel.split("/", 1)
        stem = stem[: -len(".manifest.json")]
        exts = ("ir",) if compiler == "document" else ("java", "kt", "asm")   # section 15 (M6-G4): `.ir` takes `document` alone
        srcs = [p for p in ("tests/fixtures/%s.%s" % (stem, e) for e in exts) if os.path.isfile(os.path.join(root, p))]
        if len(srcs) != 1:
            fails += 1
            print("FAIL %s: %d fixture sources for the golden (wanted one)" % (rel, len(srcs)))
            continue
        src = srcs[0]
        text = open(os.path.join(root, src), encoding="utf-8").read()
        parts, err = header(text)
        if err:
            fails += 1
            print("FAIL %s: header: %s" % (src, err))
            continue
        if compiler not in [c.strip() for c in parts[0].get("compilers", "").split(",")]:
            fails += 1
            print("FAIL %s: the golden %s is under a compiler the header does not list (%s)" % (src, rel, parts[0].get("compilers")))
        if src.endswith(".ir"):
            bad = [k for p in parts for k in ("evidence", "witness", "covers", "bound") if k in p]
            if parts[0].get("source") != "ir-document" or parts[0].get("compilers", "").strip() != "document" or bad or len(parts) == 1:
                fails += 1
                print("FAIL %s: not a document fixture's header by section 15 (source %s, compilers %s, forbidden %s, %d method part(s))"
                      % (src, parts[0].get("source"), parts[0].get("compilers"), sorted(set(bad)), len(parts) - 1))
                continue
        primary, pkg = primary_class(src, text)
        if primary is None:
            fails += 1
            print("FAIL %s: no primary class" % src)
            continue
        manifest = json.load(open(os.path.join(mdir, rel), encoding="utf-8"))
        by_id = {e["id"]: e for e in manifest["methods"]}
        ids = list(by_id)
        parts = merged(parts)
        if flip and stem == flip:
            q = parts[0] if len(parts) == 1 else parts[1]   # the first judged part (M6-G4: a document's file part has no verdict)
            q["verdict"] = "REJECT" if q.get("verdict") == "ACCEPT" else "ACCEPT"
            q.setdefault("reason", "UNSUPPORTED_INSN")
        docs += 1
        judged = {}
        if len(parts) == 1:
            for mid in implicit(ids, primary, pkg, parts[0]):
                judged[mid] = parts[0]
        else:
            for p in parts[1:]:
                found = resolve(p["selector"], ids, primary, pkg)
                if not found:
                    unmatched += 1
                for mid in found:
                    if mid in judged:
                        fails += 1
                        print("FAIL %s: %s selected by two parts" % (src, mid))
                    judged[mid] = p
        if not judged:
            fails += 1
            print("FAIL %s (%s): no entry of the manifest is judged by the header" % (src, compiler))
        problems = []
        for mid, p in judged.items():
            entries += 1
            if p.get("verdict") == "ACCEPT":
                accept += 1
            else:
                reject += 1
            for c in compare(p, by_id[mid]):
                problems.append("%s (part at line %d): %s" % (mid, p["line"], c))
        # the harness's reading of the same header, where it is built
        key = src[len("tests/fixtures/"):]
        if listing and key in by_key:
            fx = by_key[key]
            if not fx["active"]:
                problems.append("the harness lists the fixture as not active, but it has a manifest golden")
            if fx["built"].get(compiler):
                theirs = {}
                for p in fx["parts"]:
                    if not p["active"]:
                        continue
                    for e in p["entries"].get(compiler, []):
                        theirs[e["id"]] = p
                if set(theirs) != set(judged):
                    problems.append("the ids judged here %s are not the harness's %s" % (sorted(set(judged) - set(theirs)), sorted(set(theirs) - set(judged))))
                else:
                    for mid, p in theirs.items():
                        mine = judged[mid]
                        if p["verdict"] != mine.get("verdict") or set(p["reasons"]) != {x.strip() for x in mine.get("reason", "").split(",") if x.strip()}:
                            problems.append("%s: the harness reads verdict %s %s, this reading %s %s" % (mid, p["verdict"], p["reasons"], mine.get("verdict"), mine.get("reason")))
                    crosschecked += 1
        elif listing:
            problems.append("the harness does not list the fixture")
        if problems:
            fails += 1
            print("FAIL %s (%s): %s" % (src, compiler, problems[0]))
            for q in problems[1:6]:
                print("     " + q)
        else:
            print("ok   %s (%s): %d entries" % (src, compiler, len(judged)))
    print("headers: %d documents, %d entries judged (%d ACCEPT, %d REJECT), %d selectors matching no entry, %d (fixture, compiler) pairs cross-checked with the harness, %d failures"
          % (docs, entries, accept, reject, unmatched, crosschecked, fails))
    if entries < min_entries:
        print("FAIL fewer than %d entries judged" % min_entries)
        fails += 1
    sys.exit(1 if fails else 0)


if __name__ == "__main__":
    main()
