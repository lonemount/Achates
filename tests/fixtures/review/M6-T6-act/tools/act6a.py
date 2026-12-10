#!/usr/bin/env python3
"""The reviewer's reading of M6-T6-act's seed selection (a helper of review/M6-T6-act/run.sh, no fixture).

  act6a.py units <Units6a output> <run dir> <dump dir> <seed> <count> <chunk>
  act6a.py hist <run dir>

`units` judges what the product selected (tools/Units6a.java's lines) against the generator's manifest of the same run (<run dir>/
gen-manifest.json), read here on its own (docs/generator.md sections 5 and 14): a compiler's entries are the manifest's entries with no
`lang` and those whose `lang` is its source language (javac and ecj: java; kotlinc: kotlin), in the manifest's order. `hist` reads the
two histograms of a run for zero bins (plan/M6-tasks.md M6-T6: "The feature histogram has no zero bin for m6's features").

One line per check, `ok   ...` or `FAIL ...`.
"""
import collections
import hashlib
import json
import os
import re
import sys

LANG = {"javac": "java", "ecj": "java", "kotlinc": "kotlin"}
EXT = {"java": ".java", "kotlin": ".kt"}
PROGRAM = re.compile(r"^gen\.(G[0-9]{4})(?:Obj|Data|Constants|Shape|Point|Pair|Empty)?#")


def say(good, text):
    print(("ok   " if good else "FAIL ") + text)
    return good


def program_of(i):
    m = PROGRAM.match(i)
    return "gen." + m.group(1) if m else None


def units(out_path, run, dump, seed, count, chunk):
    seed, count, chunk = int(seed), int(count), int(chunk)
    manifest = json.load(open(os.path.join(run, "gen-manifest.json")))
    say(manifest.get("features") == "m6" and manifest.get("lang") == "both" and manifest.get("seed") == seed
        and manifest.get("count") == count,
        f"the differential's run is `gen --seed {seed} --count {count} --features m6 --lang both` (manifest: features "
        f"{manifest.get('features')}, lang {manifest.get('lang')})")
    methods = manifest["methods"]
    marked = [m for m in methods if "lang" in m]
    say(all(m["lang"] in ("java", "kotlin") for m in marked), f"every `lang` of the manifest names a source language ({len(marked)} marked)")
    expected = {c: [m["id"] for m in methods if m.get("lang") in (None, LANG[c])] for c in LANG}

    selected = collections.defaultdict(list)       # compiler -> ids, in unit order
    unit_ids = collections.OrderedDict()           # unit -> ids
    ranges = collections.defaultdict(dict)         # compiler -> id -> {k: (lo, hi)}
    old = collections.defaultdict(list)
    access = collections.defaultdict(dict)
    replays = collections.OrderedDict()
    replay_ids = collections.defaultdict(lambda: collections.defaultdict(list))
    hooks = []
    modules = collections.defaultdict(dict)        # unit -> module -> sha256
    registry = collections.defaultdict(set)        # unit -> ids that Main.lean registers
    gen_exit = None
    errors = []
    for line in open(out_path, encoding="utf-8"):
        p = line.rstrip("\n").split(" ")
        if p[0] == "generated":
            gen_exit = int(p[2])
        elif p[0] == "err":
            errors.append(line.rstrip("\n")[4:])
        elif p[0] == "unit":
            unit_ids[p[1]] = []
        elif p[0] == "mod":
            modules[p[1]][p[2]] = p[3]
        elif p[0] == "reg":
            registry[p[1]].add(p[2])
        elif p[0] == "m":
            unit_ids[p[1]].append(p[2])
            selected[p[1].split("/")[1]].append(p[2])
        elif p[0] == "r":
            ranges[p[1].split("/")[1]].setdefault(p[2], {})[int(p[3])] = (int(p[4]), int(p[5]))
        elif p[0] == "o":
            old[p[1]].append(p[2])
        elif p[0] == "c":
            access[p[1]][p[2]] = int(p[3])
        elif p[0] == "replay":
            replays[p[1]] = int(p[3])
        elif p[0] == "ru":
            replay_ids[p[1]][p[2].split("/")[1]].append(p[3])
        elif p[0] == "hook":
            hooks.append(line.rstrip("\n"))
    if not say(gen_exit == 0 and not errors, f"the differential's units are made (DiffUnits.generated exit {gen_exit}, {len(errors)} error line(s))"):
        for e in errors[:5]:
            print("   " + e)

    # 1. Each compiler's entries are the manifest's for its language, in its order; nothing a compiler adds.
    for c in LANG:
        got, want = selected[c], expected[c]
        if not say(got == want, f"{c}: the units select the manifest's {len(want)} entries for {LANG[c]}, in order (got {len(got)})"):
            print(f"   extra: {sorted(set(got) - set(want))[:5]}  missing: {sorted(set(want) - set(got))[:5]}")
    say(set().union(*map(set, selected.values())) == {m["id"] for m in methods}, f"every one of the manifest's {len(methods)} entries is some compiler's")

    # 2. A method one language writes is that language's compilers' alone; nullableReturn is kotlinc's alone, one per program.
    for lang in ("java", "kotlin"):
        ids = {m["id"] for m in marked if m["lang"] == lang}
        mine = [c for c in LANG if LANG[c] == lang]
        others = [c for c in LANG if LANG[c] != lang]
        say(all(ids <= set(selected[c]) for c in mine) and not any(ids & set(selected[c]) for c in others),
            f"the {len(ids)} entries marked {lang}: in {', '.join(mine) or 'none'}'s units, in none of {', '.join(others)}'s")
    for c in LANG:
        n = sum(1 for i in selected[c] if "#nullableReturn(" in i)
        want = count if c == "kotlinc" else 0
        say(n == want, f"{c}: {n} nullableReturn entries (want {want}: Kotlin's alone, docs/generator.md section 14)")

    # 3. The chunks: one unit per compiler and chunk, each holding its own programs' entries.
    chunks = (count + chunk - 1) // chunk
    names = [f"gen/{c}/s{seed}/c{k:04d}" for c in LANG for k in range(chunks)]
    say(list(unit_ids) == names, f"units: {len(unit_ids)}, one per compiler and chunk of {chunk} ({len(names)} wanted)")
    say(all(int(program_of(i)[5:]) // chunk == int(u[-4:]) for u, ids in unit_ids.items() for i in ids),
        "every unit's entries belong to its chunk's programs")

    # 4. The dump of the extraction goldens selects alike; every entry is ACCEPTED; the rest of a document is its entries' closure.
    dumped = set()
    for base, _, files in os.walk(dump):
        for f in files:
            if f.endswith(".manifest.json"):
                dumped.add(os.path.relpath(os.path.join(base, f), dump)[: -len(".manifest.json")])
    say(dumped == set(unit_ids), f"the dump has the differential's {len(unit_ids)} units and no other ({len(dumped)} dumped)")
    not_accepted, foreign, outside, closure, refused_callees = [], [], [], 0, 0
    all_expected = {c: set(v) for c, v in expected.items()}
    every = {m["id"] for m in methods}
    for u, ids in unit_ids.items():
        path = os.path.join(dump, u + ".manifest.json")
        if not os.path.isfile(path):
            continue
        doc = {m["id"]: m for m in json.load(open(path))["methods"]}
        c = u.split("/")[1]
        for i in ids:
            if doc.get(i, {}).get("status") != "ACCEPTED":
                not_accepted.append(f"{u} {i} {doc.get(i, {}).get('status', 'absent')} {doc.get(i, {}).get('reasons', '')}")
        foreign += [f"{u} {i}" for i in doc if i in every and i not in all_expected[c]]
        reach, todo = set(ids), list(ids)
        while todo:
            for callee in doc.get(todo.pop(), {}).get("callees", []):
                if callee not in reach:
                    reach.add(callee)
                    todo.append(callee)
        rest = set(doc) - set(ids)
        outside += [f"{u} {i}" for i in rest - reach]
        closure += len(rest)
        refused_callees += sum(1 for i in rest if doc[i].get("status") == "REJECTED")
    if not say(not not_accepted, f"every selected entry is ACCEPTED in its unit's document ({sum(map(len, unit_ids.values()))} entries)"):
        for x in not_accepted[:8]:
            print("   " + x)
    unregistered = [f"{u} {i}" for u, ids in unit_ids.items() for i in ids if i not in registry[u]]
    if not say(not unregistered, "every selected entry has a model in its unit's package (Main.lean's registry): none is `not modeled`"):
        for x in unregistered[:8]:
            print("   " + x)
    differ = []
    for u in unit_ids:
        for name, digest in modules[u].items():
            path = os.path.join(dump, u, name)
            if not os.path.isfile(path) or hashlib.sha256(open(path, "rb").read()).hexdigest() != digest:
                differ.append(f"{u}/{name}")
    say(not differ and all(modules[u] for u in unit_ids),
        f"each unit's Lean modules are the dump's, byte for byte ({sum(len(v) for v in modules.values())} modules)")
    for x in differ[:5]:
        print("   differs: " + x)
    if not say(not foreign, "no document holds a manifest entry of the other language"):
        for x in foreign[:5]:
            print("   " + x)
    if not say(not outside, f"the rest of each document is the closure of its entries' callees ({closure} methods, {refused_callees} of them REJECTED)"):
        for x in outside[:5]:
            print("   " + x)

    # 5. The bounds of every part of each source's header reach the differential's inputs (docs/generator.md section 14, "The header").
    src = os.path.join(run, "src", "gen")
    want_ranges = collections.defaultdict(dict)
    unknown, milestones = [], collections.Counter()
    for f in sorted(os.listdir(src)):
        lang = "java" if f.endswith(".java") else "kotlin" if f.endswith(".kt") else None
        if lang is None:
            continue
        method = None
        for line in open(os.path.join(src, f), encoding="utf-8"):
            if not line.startswith("//"):
                break
            if line.startswith("// milestone:"):
                milestones[line.split(":", 1)[1].strip()] += 1
            elif line.startswith("// method:"):
                method = "gen." + f.rsplit(".", 1)[0] + "#" + line.split(":", 1)[1].strip()
            elif line.startswith("// bound:"):
                b = re.fullmatch(r"// bound: #([0-9]+) in (-?[0-9]+)\.\.(-?[0-9]+)\s*", line)
                if b is None or method is None:
                    unknown.append(f"{f}: {line.strip()}")
                    continue
                for c in LANG:
                    if LANG[c] == lang:
                        want_ranges[c].setdefault(method, {})[int(b.group(1))] = (int(b.group(2)), int(b.group(3)))
    say(not unknown, f"every bound of the headers is read here ({sum(len(v) for v in want_ranges.values())} method-compiler pairs; "
        f"headers' milestones {dict(milestones)})")
    for x in unknown[:5]:
        print("   " + x)
    for c in LANG:
        if not say(ranges[c] == want_ranges[c], f"{c}: the units' input ranges are the headers' bounds ({len(want_ranges[c])} methods), and no other"):
            missing = {k: v for k, v in want_ranges[c].items() if ranges[c].get(k) != v}
            extra = {k: v for k, v in ranges[c].items() if k not in want_ranges[c]}
            print(f"   missing or other: {list(missing.items())[:3]}  extra: {list(extra.items())[:3]}")

    # 6. The replay of one method (section 13): the selected program's entries, each compiler its own language's.
    say(len(replays) >= 2 and all(v == 0 for v in replays.values()), f"{len(replays)} replays of one method exit 0")
    for sel, per in replay_ids.items():
        prog = program_of(sel)
        ok = all(per.get(c, []) == [i for i in expected[c] if program_of(i) == prog] for c in LANG)
        where = [c for c in LANG if sel in per.get(c, [])]
        say(ok, f"replay {sel}: each compiler's unit holds {prog}'s entries for its language (the selected one in {', '.join(where)})")

    # 7. The data class's input hook (docs/fixture-format.md 9.1), and no entry for it.
    bad = [h for h in hooks if " ok" not in h]
    say(len(hooks) == 3 * count and not bad, f"the data class's static gen(int) of {count} programs under 3 compilers: fresh, of the class, "
        "(seed - 3, 5 * seed), deterministic")
    for h in bad[:5]:
        print("   " + h)
    say(not any("Data#gen(" in m["id"] for m in methods) and not any("Data#gen(" in i for v in selected.values() for i in v),
        "the manifest lists no entry for the hook, and no unit selects it")

    # 8. What the selection of m5 and before (the class files) compared and the manifest's leaves: only what a compiler adds (ACC_SYNTHETIC).
    for c in LANG:
        lost = [i for i in old[c] if i not in set(selected[c])]
        source = [i for i in lost if not access[c].get(i, 0) & 0x1000]
        say(not source, f"{c}: of the class files' selection ({len(old[c])}), the manifest's leaves {len(lost)}, each synthetic")
        for x in source[:5]:
            print("   " + x)


def hist(run):
    for name in ("histogram.json", "histogram-kotlin.json"):
        h = json.load(open(os.path.join(run, name)))
        zero = sorted(k for k, v in h["bins"].items() if v == 0 and k not in h.get("notGenerated", []))
        say(not zero and not h.get("zeroBins"), f"{name}: no zero bin ({len(h['bins'])} bins, zeroBins {h.get('zeroBins')})")
        for k in zero[:5]:
            print("   zero: " + k)
    k = json.load(open(os.path.join(run, "histogram-kotlin.json")))["bins"]
    m6 = {b: v for b, v in k.items() if b.startswith("kotlin:")}
    say(len(m6) >= 24 and min(m6.values()) > 0, f"the {len(m6)} m6 bins (kotlin:*) are all positive (smallest {min(m6.values())})")


def same(a, b):
    """The checker's record of every method in both dumps (the control's and the no-hook plant's): the hook moves none."""
    compared, differ, only = 0, [], []
    for base, _, files in os.walk(a):
        for f in files:
            if not f.endswith(".manifest.json"):
                continue
            rel = os.path.relpath(os.path.join(base, f), a)
            ma = {m["id"]: m for m in json.load(open(os.path.join(a, rel)))["methods"]}
            mb = {m["id"]: m for m in json.load(open(os.path.join(b, rel)))["methods"]}
            only += [f"{rel} {i}" for i in set(ma) ^ set(mb)]
            for i in set(ma) & set(mb):
                compared += 1
                if ma[i] != mb[i]:
                    differ.append(f"{rel} {i}")
    say(compared > 0 and not differ and not only,
        f"with and without the hook: the same methods in every document, each with the same checker record ({compared} compared)")
    for x in (differ + only)[:8]:
        print("   " + x)


if __name__ == "__main__":
    if sys.argv[1] == "units":
        units(*sys.argv[2:])
    elif sys.argv[1] == "same":
        same(sys.argv[2], sys.argv[3])
    elif sys.argv[1] == "hist":
        hist(sys.argv[2])
    else:
        sys.exit("usage: act6a.py units <out> <run> <dump> <seed> <count> <chunk> | hist <run>")
