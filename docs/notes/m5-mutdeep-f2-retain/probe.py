#!/usr/bin/env python3
"""The fourth note's probe (architect, 2026-10-14). Reads only the builder's committed base-T record
(docs/notes/m5-mutdeep-f2-domain-data/j10-trace/base-T-opens.tsv.gz, at 0775327e) and stats paths now.
Writes nothing. Usage: python3 -B probe.py <checkout>"""
import base64, collections, gzip, os, sys, urllib.parse

checkout = os.path.realpath(sys.argv[1])
record = os.path.join(checkout, "docs/notes/m5-mutdeep-f2-domain-data/j10-trace/base-T-opens.tsv.gz")
O_WRONLY, O_RDWR, O_CREAT, O_TRUNC, O_APPEND, O_DIRECTORY, O_PATH = 1, 2, 64, 512, 1024, 65536, 2097152
OPENS = {"open", "openat", "openat2", "creat"}

def path(uri):
    return urllib.parse.unquote(urllib.parse.urlparse(uri).path)

lines = gzip.open(record, "rt", encoding="utf-8").read().split("\n")
if lines and lines[-1] == "":
    lines.pop()
print("record lines", len(lines))

# A. The owner's rows for each delegated tree (TraceRecord.verifyDelegations' reading, in record order).
members = collections.defaultdict(set)
started = set()
delegations = []          # (helper, record path, index of its marker)
expected = collections.defaultdict(list)
ended_at = {}
rows = []                 # (index, fields)
for i, line in enumerate(lines):
    f = line.split("\t")
    if f[0] == "delegate":
        delegations.append((int(f[1]), path(f[2]), i))
    elif f[0] == "delegate-member":
        members[int(f[1])].add(int(f[2]))
    elif f[0] == "delegate-remove":
        members[int(f[1])].discard(int(f[2]))
        if not members[int(f[1])] and int(f[1]) in started:
            ended_at[int(f[1])] = i
    elif f[0] == "delegate-start":
        started.add(int(f[1]))
    elif len(f) == 9 and f[0] != "trace/2":
        rows.append((i, f))
        pid = int(f[0])
        for h in started:
            if pid in members[h]:
                expected[h].append(line)
total_rows = sum(len(expected[h]) for h, _, _ in delegations)
total_bytes = sum(sum(len(x.encode()) + 1 for x in expected[h]) for h, _, _ in delegations)
own_bytes = sum(len(x.encode()) + 1 for x in lines)
print("A delegations", len(delegations), "ended", sum(1 for h, _, _ in delegations if h in ended_at))
print("A rows in the owner's trees", total_rows, "bytes", total_bytes, "owner record bytes", own_bytes)
print("A largest tree rows", max(len(expected[h]) for h, _, _ in delegations),
      "smallest", min(len(expected[h]) for h, _, _ in delegations))
print("A record parents", sorted(collections.Counter("/".join(p.split("/")[:3]).split("-")[0] for _, p, _ in delegations).items()))

# B. Traced opens of each delegated record's path after its marker: access mode and the order against its end.
by_path = {p: (h, i) for h, p, i in delegations}
access = collections.Counter()
reads_after_end = 0
last_read_after_end = 0
for i, f in rows:
    if f[2] not in OPENS:
        continue
    for p in (path(f[5]), path(f[6])):
        if p in by_path:
            h, at = by_path[p]
            if i < at:
                access["before marker"] += 1
                break
            flags = int(f[3])
            write = f[2] == "creat" or flags & 3 or flags & (O_CREAT | O_TRUNC | O_APPEND)
            access["write" if write else "read-only"] += 1
            if not write and h in ended_at and i > ended_at[h]:
                reads_after_end += 1
            break
print("B traced opens of a delegated record after its marker", dict(access))
print("B read-only opens after the record's end", reads_after_end)
read_after = {p for i, f in rows if f[2] in OPENS for p in (path(f[6]),) if p in by_path and by_path[p][0] in ended_at and i > ended_at[by_path[p][0]]}
print("B records read after their end", len(read_after), "of", len(delegations))

# C. Directory-ness T reads after the run (TestReads.kind, hostKind; TraceKinds.kind): rows of worker descendants.
def place(p):
    if p.startswith(checkout + "/"):
        rel = p[len(checkout) + 1:]
        if rel.startswith("frontend/cli/build/tmp/"):
            return "checkout:task-tmp"
        return "checkout:" + rel.split("/")[0]
    if p.startswith("/tmp/"):
        name = p.split("/")[2]
        return "/tmp/" + (name.split("-")[0] if "-" in name else name)
    if p.startswith("/var/tmp/"):
        return "/var/tmp/" + p.split("/")[3].split("-")[0]
    return "/" + p.split("/")[1]
gone_dir = collections.Counter()
gone_plain = collections.Counter()
now_dir_plain = collections.Counter()
for i, f in rows:
    if int(f[1]) == 0 or f[2] not in OPENS or int(f[4]) < 0:
        continue
    flags = int(f[3])
    if flags & O_PATH:
        continue
    real = path(f[6])
    exists = os.path.lexists(real)
    if flags & O_DIRECTORY:
        if not exists:
            gone_dir[place(real)] += 1
    else:
        if not exists:
            gone_plain[place(real)] += 1
        elif os.path.isdir(real):
            now_dir_plain[place(real)] += 1
print("C O_DIRECTORY opens whose path is gone now", sum(gone_dir.values()), sorted(gone_dir.items()))
print("C other successful opens whose path is gone now", sum(gone_plain.values()), sorted(gone_plain.items()))
print("C opens without O_DIRECTORY whose path is a directory now", sum(now_dir_plain.values()), sorted(now_dir_plain.items()))

# D. The second note's class on base T: write-flag opens by worker descendants beneath a declared or class-path directory.
declared = ["mutation/", "conformance/cases/", "frontend/cli/build/install/", "bin/"]
writes = collections.Counter()
for i, f in rows:
    if int(f[1]) == 0 or f[2] not in OPENS:
        continue
    flags = int(f[3])
    if not (f[2] == "creat" or flags & 3 or flags & (O_CREAT | O_TRUNC | O_APPEND)):
        continue
    real = path(f[6])
    if not real.startswith(checkout + "/"):
        continue
    rel = real[len(checkout) + 1:]
    hit = [d for d in declared if rel.startswith(d)]
    if hit:
        writes[hit[0]] += 1
    elif "/build/classes/" in rel or "/build/resources/" in rel or "/build/libs/" in rel:
        writes["class path: " + rel.split("/build/")[0]] += 1
    else:
        writes["other checkout: " + "/".join(rel.split("/")[:3])] += 1
print("D write-flag opens beneath the checkout by worker descendants", sum(writes.values()), sorted(writes.items()))
