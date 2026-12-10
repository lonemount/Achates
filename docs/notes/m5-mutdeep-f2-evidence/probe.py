#!/usr/bin/env python3
"""The fifth note's measurement: who opens the tracer's own evidence, on the builder's base T at f1acd332.

Reads only the builder's committed record (docs/notes/m5-mutdeep-f2-domain-data/j10-V/): T's owner
record, its 41 measured copies and its 24 red rows. Writes nothing; run with python3 -B.
"""
import gzip, io, os, sys, tarfile
from collections import Counter, defaultdict
from urllib.parse import unquote

DATA = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "m5-mutdeep-f2-domain-data", "j10-V")
T_SCRATCH = "/var/tmp/m5-f2-v-T.MeovzwKW/T.UmG9rV5D"
RECORD = T_SCRATCH + "/opens.tsv"
MODEL = T_SCRATCH + "/gradle.log"

def path(uri):
    assert uri.startswith("file://"), uri
    return unquote(uri[len("file://"):])

def write_open(call, flags):
    return call == "creat" or (flags & 3) != 0 or (flags & (64 | 512 | 1024)) != 0

def owner_record():
    """T's record: rows, markers, copy rows, membership, with positions."""
    rows, markers, copies, membership = [], {}, {}, []
    with gzip.open(os.path.join(DATA, "base-T-opens.tsv.gz"), "rt", encoding="utf-8") as f:
        for n, line in enumerate(f, 1):
            line = line.rstrip("\n"); fields = line.split("\t")
            if fields[0] == "delegate": markers[int(fields[1])] = (n, path(fields[2]))
            elif fields[0] == "delegate-copy": copies[int(fields[1])] = (n, path(fields[2]), int(fields[3]), fields[4])
            elif fields[0] in ("delegate-member", "delegate-remove", "delegate-start"): membership.append((n, fields[0], int(fields[1]), int(fields[2])))
            elif len(fields) == 10 and fields[0] != "trace/3":
                rows.append((n, int(fields[0]), int(fields[1]), fields[2], int(fields[3]), int(fields[4]), path(fields[5]), path(fields[6])))
    return rows, markers, copies, membership

def members_of(membership, helper):
    return {pid for _, kind, h, pid in membership if h == helper and kind == "delegate-member"}

def main():
    rows, markers, copies, membership = owner_record()
    print(f"A. T's record: {len(rows)} rows, {len(markers)} delegations, {len(copies)} copy rows")
    copy_paths = {c[1] for c in copies.values()}
    copy_dirs = {os.path.dirname(p) for p in copy_paths}
    print(f"   copies' directories: {len(copy_dirs)}")

    # B. Every traced open of T's own evidence or of anything beneath T's scratch.
    def target(real):
        if real == RECORD: return "record"
        if real == MODEL: return "model"
        if real in copy_paths: return "copy"
        if real in copy_dirs: return "copies-directory"
        if real == T_SCRATCH or real.startswith(T_SCRATCH + "/"): return "other-in-T-scratch"
        return None
    hits = [(r, target(r[7])) for r in rows if target(r[7])]
    by = Counter((t, r[2] != 0, r[3], "write" if write_open(r[3], r[4]) and not r[3].startswith(("exec", "getdents")) else "read") for r, t in hits)
    print(f"B. traced opens beneath T's scratch: {len(hits)}")
    for (t, worker, call, mode), n in sorted(by.items()): print(f"   {t}\tworker-descendant={worker}\t{call}\t{mode}\t{n}")
    helpers = Counter(int(os.path.basename(r[7])[:-4]) for r, t in hits if t == "copy")
    print("   copies opened, by the copy's helper:", dict(sorted(helpers.items())))

    # C. The copies: nested copy rows and membership rows of trees outside the record.
    tar = tarfile.open(os.path.join(DATA, "base-T-copies.tgz"))
    nested_copy_rows, foreign_rows, foreign_records, self_reads, other_record_reads = 0, 0, set(), 0, 0
    record_paths = {p: h for h, (_, p) in markers.items()}
    foreign_helpers = defaultdict(set); protocol = Counter()
    for member in tar.getmembers():
        if not member.isfile(): continue
        helper = int(os.path.basename(member.name)[:-4])
        text = tar.extractfile(member).read().decode("utf-8").splitlines()
        own = {helper}
        for line in text:
            f = line.split("\t")
            if f[0] == "delegate": own.add(int(f[1]))
        for line in text:
            f = line.split("\t")
            if f[0] == "delegate-copy": nested_copy_rows += 1
            elif f[0] in ("delegate-member", "delegate-remove", "delegate-start") and int(f[1]) not in own:
                foreign_rows += 1; foreign_records.add(helper); foreign_helpers[helper].add(int(f[1]))
            elif len(f) == 10 and f[0] != "trace/3":
                real = path(f[6])
                if real == markers[helper][1]: self_reads += 1
                elif real in record_paths:
                    other_record_reads += 1
                    protocol[(helper, record_paths[real], "write" if write_open(f[2], int(f[3])) else "read")] += 1
    print(f"C. copies: {sum(1 for m in tar.getmembers() if m.isfile())}; copy rows inside delegated records: {nested_copy_rows}")
    print(f"   membership rows naming a tree with no marker in the record: {foreign_rows}, in {len(foreign_records)} records")
    for h in sorted(foreign_helpers): print(f"     record {h}: rows of trees {sorted(foreign_helpers[h])}")
    print(f"   rows of a check's tree opening its own record: {self_reads}; another delegation's record: {other_record_reads}")
    for (h, g, mode), n in sorted(protocol.items()):
        print(f"     in record {h} ({os.path.dirname(markers[h][1]).split('/')[2][:5]}*): {n} {mode} opens of record {g}")
    item14 = [h for h, (_, p) in markers.items() if "/catalog-structure-" in p]
    print(f"   item 14's records (beneath catalog-structure-*): {len(item14)}, with a nested marker: "
          f"{sum(1 for h in item14 if any(markers[g][0] > markers[h][0] and copies[g][0] < copies[h][0] and g in members_of(membership, h) for g in markers))}")

    # D. Overlapping delegations in T's record, nested or not.
    life = {h: (markers[h][0], copies[h][0]) for h in markers}
    enclosing = defaultdict(set)
    members = defaultdict(set)
    for n, kind, h, pid in membership:
        if kind == "delegate-member": members[h].add(pid)
    for h, (start, end) in life.items():
        for g, (s, e) in life.items():
            if g != h and s < start and end < e and h in members[g]: enclosing[h].add(g)
    overlap = [(a, b) for a in life for b in life if a < b and life[a][0] < life[b][1] and life[b][0] < life[a][1]
               and a not in enclosing[b] and b not in enclosing[a]]
    print(f"D. delegations alive at once and not nested: {len(overlap)} pairs; nested: {sum(len(v) for v in enclosing.values())}")
    for a, b in overlap: print(f"     {a} {markers[a][1]}\n     {b} {markers[b][1]}")

if __name__ == "__main__":
    main()
