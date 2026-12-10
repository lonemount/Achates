#!/usr/bin/env python3
"""A helper of run.sh (not a fixture). Check 1 and the deep re-derivation of the route tests' baselines. Usage:
  baselines.py check  <root> <pins.tsv>   each resource is the pinned historical tree, byte for byte, and its README says so
  baselines.py derive <root> <pins.tsv>   `git archive` of each pinned revision and paths, from the history of <root> (deep only)
Exit 0 when every pin holds. The pins are expected/baselines.tsv; see its header for the columns."""
import gzip
import hashlib
import io
import os
import re
import subprocess
import sys
import tarfile


def pins(path):
    out = []
    with open(path, encoding="utf-8") as f:
        for line in f:
            if line.startswith("#") or not line.strip():
                continue
            resource, rev, gz, tar, members, paths, reader = line.rstrip("\n").split("\t")
            out.append(dict(resource=resource, rev=rev, gz=gz, tar=tar, members=int(members), paths=paths.split(" "), reader=reader))
    return out


def sha(b):
    return hashlib.sha256(b).hexdigest()


def readme(root, pin, errs):
    """The README beside the resource names it, its SHA-256 and the exact command the pin derives it with."""
    d = os.path.dirname(pin["resource"])
    name = os.path.basename(pin["resource"])
    p = os.path.join(root, d, "README.md")
    try:
        text = open(p, encoding="utf-8").read()
    except OSError as e:
        errs.append(f"{d}/README.md: {e}")
        return
    if f"`{name}` is the exact output" not in text:
        errs.append(f"{d}/README.md: does not say that `{name}` is the exact output of its command")
    shas = re.findall(r"SHA-256: `([0-9a-f]{64})`", text)
    if shas != [pin["gz"]]:
        errs.append(f"{d}/README.md: SHA-256 lines {shas}, pinned [{pin['gz']}]")
    cmds = [l.split() for l in text.splitlines() if l.startswith("git archive ")]
    want = ["git", "archive", "--format=tar.gz", pin["rev"]] + pin["paths"]
    if cmds != [want]:
        errs.append(f"{d}/README.md: commands {[' '.join(c) for c in cmds]}, pinned [{' '.join(want)}]")


def under(name, paths):
    return any(name == p or name.startswith(p + "/") for p in paths)


def parent(name, paths):
    return any(p.startswith(name + "/") for p in paths)


def check(root, pins_file):
    bad = 0
    for pin in pins(pins_file):
        errs = []
        r = pin["resource"]
        name = os.path.basename(r)
        if name != pin["rev"][:8] + ".tar.gz":
            errs.append(f"the file name {name} is not the revision's first 8 digits + .tar.gz")
        p = os.path.join(root, r)
        if os.path.islink(p) or not os.path.isfile(p):
            print(f"   FAIL {r}: not a regular file")
            bad += 1
            continue
        gz = open(p, "rb").read()
        if sha(gz) != pin["gz"]:
            errs.append(f"gz sha256 {sha(gz)}, pinned {pin['gz']}")
        readme(root, pin, errs)
        try:
            raw = gzip.decompress(gz)
        except Exception as e:  # a corrupt stream is a failed pin, not a crash
            errs.append(f"does not decompress: {e}")
            raw = None
        if raw is not None:
            if sha(raw) != pin["tar"]:
                errs.append(f"tar sha256 {sha(raw)}, pinned {pin['tar']} (git archive {pin['rev']} {' '.join(pin['paths'])})")
            try:
                t = tarfile.open(fileobj=io.BytesIO(raw), mode="r:")
                members = t.getmembers()
                comment = t.pax_headers.get("comment")
                if comment != pin["rev"]:
                    errs.append(f"the archive's pax comment (git's commit id) is {comment!r}, pinned {pin['rev']}")
                if len(members) != pin["members"]:
                    errs.append(f"{len(members)} entries, pinned {pin['members']}")
                dirs = {m.name for m in members if m.isdir()}
                for path in pin["paths"]:
                    if path not in dirs:
                        errs.append(f"no directory entry {path}")
                for m in members:
                    if m.name.startswith("/") or ".." in m.name.split("/"):
                        errs.append(f"entry {m.name!r} leaves the directory it is unpacked in")
                    elif not (m.isfile() or m.isdir()):
                        errs.append(f"entry {m.name!r} is neither a file nor a directory (type {m.type!r})")
                    elif not (under(m.name, pin["paths"]) or (m.isdir() and parent(m.name, pin["paths"]))):
                        errs.append(f"entry {m.name!r} is outside the pinned paths")
            except tarfile.TarError as e:
                errs.append(f"not a tar: {e}")
        if errs:
            bad += 1
            for e in errs:
                print(f"   FAIL {r}: {e}")
        else:
            print(f"   ok: {r}: {pin['rev']} {' '.join(pin['paths'])}: tar {pin['tar'][:12]}, gz {pin['gz'][:12]}, {pin['members']} entries, README agrees")
    return bad


def derive(root, pins_file):
    bad = 0
    for pin in pins(pins_file):
        env = {k: v for k, v in os.environ.items() if not k.startswith("GIT_")}
        env.update(GIT_CONFIG_NOSYSTEM="1", GIT_CONFIG_GLOBAL="/dev/null")
        tar = subprocess.run(["git", "-C", root, "archive", pin["rev"]] + pin["paths"], capture_output=True, env=env)
        if tar.returncode != 0:
            print(f"   FAIL {pin['resource']}: git archive {pin['rev']}: exit {tar.returncode}: {tar.stderr.decode(errors='replace').strip()}")
            bad += 1
            continue
        if sha(tar.stdout) != pin["tar"]:
            print(f"   FAIL {pin['resource']}: git archive {pin['rev']} gives tar {sha(tar.stdout)}, pinned {pin['tar']}")
            bad += 1
        else:
            print(f"   ok: git archive {pin['rev']} {' '.join(pin['paths'])} = the pinned tar {pin['tar'][:12]}")
        gz = subprocess.run(["git", "-C", root, "archive", "--format=tar.gz", pin["rev"]] + pin["paths"], capture_output=True, env=env)
        # git's gzip bytes belong to its version: a note, not a verdict (the tar above is the judged content)
        same = gz.returncode == 0 and sha(gz.stdout) == pin["gz"]
        print(f"   note: git archive --format=tar.gz with this git ({subprocess.run(['git', '--version'], capture_output=True, text=True).stdout.strip()}): "
              f"{'the pinned gz bytes' if same else 'other gz bytes than the pin'}")
    return bad


if __name__ == "__main__":
    mode, root, pins_file = sys.argv[1:4]
    sys.exit(1 if (check if mode == "check" else derive)(root, pins_file) else 0)
