#!/usr/bin/env python3
"""Reads Judge4b's output against the reviewer's expectations (expect.txt of tools/docs4b.py) and the recorded disagreements
(expected/findings.txt: lines `F<n> <doc> <id-or-class>` naming an expectation whose product answer differs from the text's).

Usage: judge4b.py <judge output> <expect.txt> <findings.txt> [<stale list>]
Exit 0 when every expectation holds except the recorded ones. A recorded one that now holds is STALE: printed, not a failure (a builder
may not edit expected/, so a repair must not turn the set red); the reviewer's next round removes its line before any approval.
Round 2: with a fourth argument, writes `<doc> <key>` of each STALE line there, so that run.sh leaves those methods' lines out of its
byte-for-byte comparison with expected/judge.txt (the pin still holds every other line, and a recorded line's own pin while it disagrees).
"""
import sys, re

def parse_judge(path):
    docs, cur = {}, None
    for line in open(path, encoding="utf-8"):
        line = line.rstrip("\n")
        if line.startswith("doc "):
            cur = {"rules": None, "kinds": {}, "methods": {}}
            docs[line[4:]] = cur
        elif line.startswith("invalid "):
            cur["rules"] = set(re.findall(r"[A-Z0-9-]+", line[8:]))
        elif line == "valid":
            cur["rules"] = set()
        elif line.startswith("writer FAIL"):
            cur["writer"] = line
        elif line.startswith("kind "):
            _, cls, kind = line.split(" ")
            cur["kinds"][cls] = kind
        elif line.startswith("method "):
            rest = line[7:]
            id_, _, verdict = rest.partition(" ")
            cur["methods"][id_] = verdict
    return docs

def lst(s):
    s = s.strip("[]")
    return [x.strip() for x in s.split(",") if x.strip()]

def check(doc, kind, rest):
    """Returns None when the expectation holds, else the product's answer."""
    if doc is None:
        return "no such document"
    if kind == "V":
        if doc["rules"] is None:
            return "no verdict"
        if rest == "valid":
            return None if not doc["rules"] else "invalid " + ",".join(sorted(doc["rules"]))
        want = set(rest.split(","))
        return None if want <= doc["rules"] else ("valid" if not doc["rules"] else "invalid " + ",".join(sorted(doc["rules"])))
    if kind == "K":
        cls, want = rest.split(" ")
        got = doc["kinds"].get(cls)
        return None if got == want else f"kind {got}"
    if kind == "C":
        id_, _, want = rest.partition(" ")
        got = doc["methods"].get(id_)
        if got is None:
            return "no such method"
        if want.startswith("ACCEPT"):
            if not got.startswith("ACCEPT"):
                return got
            m = re.match(r"ACCEPT reads=\[([^\]]*)\] writes=\[([^\]]*)\] cw=(yes|no)", want)
            g = re.match(r"ACCEPT reads=\[([^\]]*)\] writes=\[([^\]]*)\] assumes=\[([^\]]*)\]", got)
            if lst(m.group(1)) != lst(g.group(1)) or lst(m.group(2)) != lst(g.group(2)):
                return got
            if (m.group(3) == "yes") != ("closed_world" in lst(g.group(3))):
                return got
            return None
        # REJECT code[:detail],...
        if not got.startswith("REJECT"):
            return got
        reasons = lst(got[7:])
        for want_reason in want[7:].split(","):
            if not any(r == want_reason or r.startswith(want_reason + "@") or (":" not in want_reason and r.split(":")[0].split("@")[0] == want_reason) for r in reasons):
                return got
        return None
    return "unknown expectation kind"

def main():
    judge, expect, findings = sys.argv[1:4]
    docs = parse_judge(judge)
    recorded = {}
    for line in open(findings, encoding="utf-8"):
        line = line.strip()
        if not line or line.startswith("#"):
            continue
        tag, doc, key = line.split(" ", 2)
        recorded[(doc, key.split(" ")[0])] = tag
    fails, ok, stale, seen, stale_keys = 0, 0, 0, set(), []
    for line in open(expect, encoding="utf-8"):
        line = line.rstrip("\n")
        if not line:
            continue
        kind, doc, rest = line.split(" ", 2)
        key = rest.split(" ")[0] if kind != "V" else "validity"
        got = check(docs.get(doc), kind, rest)
        tag = recorded.get((doc, key))
        if tag is not None:
            seen.add((doc, key))
            if got is None:
                # A builder may not edit this file, so a repair must not turn the set red: the line is stale, and the reviewer's next
                # round removes it before any approval (until then it guards nothing, which the summary says).
                print(f"STALE {tag} {doc} {key}: the product now agrees with the text ({line}); the reviewer removes the line from expected/findings.txt")
                stale += 1
                stale_keys.append(f"{doc} {key}")
            else:
                print(f"note {tag} {doc} {key}: text {rest!r}; product {got!r}")
                ok += 1
        elif got is None:
            ok += 1
        else:
            print(f"FAIL {doc} {kind} {rest}: product {got!r}")
            fails += 1
    for name, d in docs.items():
        if "writer" in d:
            print(f"FAIL {name}: {d['writer']} (the writer's canonical form, 2.6.1 and 3.3)")
            fails += 1
    for k, tag in recorded.items():
        if k not in seen:
            print(f"FAIL {tag} {k[0]} {k[1]}: recorded but no expectation names it")
            fails += 1
    if len(sys.argv) > 4:
        with open(sys.argv[4], "w", encoding="utf-8") as f:
            f.write("".join(k + "\n" for k in stale_keys))
    print(f"M6-T4b judge: {ok} expectations hold ({len(seen) - stale} recorded disagreements, {stale} stale), {fails} failures")
    sys.exit(1 if fails else 0)

if __name__ == "__main__":
    main()
