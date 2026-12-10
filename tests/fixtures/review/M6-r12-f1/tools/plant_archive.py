#!/usr/bin/env python3
"""A helper of tools/plants.sh (not a fixture): writes a planted baseline archive. Usage:
  plant_archive.py <mode> <in.tar.gz> <out.tar.gz> [<root>]
Modes: gz-byte (one byte of the gzip stream changed), regzip (the same tar, gzip level 1), member (one source file's content changed,
every header kept), extra (an entry outside the pinned paths added), symlink (a symbolic link entry added), comment (git's commit id
in the pax header changed), current (the archive's directories taken from <root>'s working files instead of the revision)."""
import gzip
import io
import os
import sys
import tarfile

mode, src, dst = sys.argv[1:4]
gz = open(src, "rb").read()
raw = gzip.decompress(gz)


def retar(edit, comment=None):
    t = tarfile.open(fileobj=io.BytesIO(raw), mode="r:")
    out = io.BytesIO()
    w = tarfile.open(fileobj=out, mode="w:", format=tarfile.PAX_FORMAT, pax_headers={"comment": comment or t.pax_headers["comment"]})
    for m in t.getmembers():
        data = t.extractfile(m).read() if m.isfile() else None
        m, data = edit(m, data)
        w.addfile(m, io.BytesIO(data) if data is not None else None)
    extra = getattr(edit, "extra", [])
    for m, data in extra:
        w.addfile(m, io.BytesIO(data) if data is not None else None)
    w.close()
    return gzip.compress(out.getvalue(), mtime=0)


def same(m, d):
    return m, d


if mode == "gz-byte":
    b = bytearray(gz); b[len(b) // 2] ^= 0x40; res = bytes(b)
elif mode == "regzip":
    res = gzip.compress(raw, compresslevel=1, mtime=0)
elif mode == "member":
    done = []

    def member(m, d):
        if m.isfile() and m.name.endswith(".java") and not done:
            d = d + b"// planted\n"; m.size = len(d); done.append(m.name)
        return m, d
    res = retar(member)
elif mode in ("extra", "symlink"):
    t = tarfile.open(fileobj=io.BytesIO(raw), mode="r:")
    first = next(m for m in t.getmembers() if m.isfile())
    e = tarfile.TarInfo("frontend/planted/src/main/java/Planted.java" if mode == "extra" else os.path.dirname(first.name) + "/planted-link")
    e.mtime = first.mtime; e.mode = 0o644
    if mode == "extra":
        data = b"class Planted {}\n"; e.size = len(data)
    else:
        e.type = tarfile.SYMTYPE; e.linkname = "/etc"; data = None
    same.extra = [(e, data)]
    res = retar(same)
elif mode == "comment":
    res = retar(same, comment="0" * 40)
elif mode == "current":
    root = sys.argv[4]
    t = tarfile.open(fileobj=io.BytesIO(raw), mode="r:")
    paths = sorted({m.name for m in t.getmembers() if m.isdir() and m.name.endswith("/src/main/java")})
    out = io.BytesIO()
    w = tarfile.open(fileobj=out, mode="w:", format=tarfile.PAX_FORMAT, pax_headers={"comment": t.pax_headers["comment"]})
    for p in paths:
        w.add(os.path.join(root, p), arcname=p)
    w.close()
    res = gzip.compress(out.getvalue(), mtime=0)
else:
    sys.exit(f"unknown mode {mode}")
open(dst, "wb").write(res)
