#!/usr/bin/env python3
"""The reviewer's reading of the pin (M4-T8d, the reviewer step, part 3; docs/reviews/M4-T8d.md). Not run by the gate: it needs the
SV-Benchmarks checkout of scripts/fetch-sv-benchmarks.sh and the output of `achates adapt` on it.

  pin8d.py <checkout> <adapted>

From the commit's tree (`git ls-tree -r HEAD`, not the sparse checkout) and the blobs (`git cat-file`), with its own code and not
the adapter's, it lists for each program written under <adapted>/jpf-regression/ the texts of rule 3 on the way to the files to be
copied (the program and the license and NOTICE files kept): README, COPYRIGHT and NOTICE files and package metadata in the
directories from the root down to the program, `.reuse/dep5`, `debian/copyright`, each `REUSE.toml` there, the `<name>.license`
of each copied file, and the `LicenseRef-<x>` texts of the matching entries. It prints every line of those texts that names a
license, withholds permission or says a license is unknown (a wide net, for the reader), every Files paragraph of the Debian
files whose patterns match a copied file, and every line of the 104 headers that does. Then it compares each SOURCE.md's record:
the texts it lists as read must be exactly those on the way, and its statements exactly the ones that WANT names.
"""
import os
import re
import subprocess
import sys

NET = re.compile(r"(?i)licen[cs]|\bGPL|\bLGPL|\bAGPL|apache|\bMIT\b|\bBSD|\bMPL|\bEPL|\bCC0|\bCC-|creative commons|public[ -]domain|unlicense|\bISC\b|"
                 r"proprietary|confidential|permission|unknown|redistribut|copyright|all rights|spdx")
TEXT = re.compile(r"(?i)^(readme|copyright|notice)([-._].*)?$")
META = re.compile(r"(?i)^(pom\.xml|manifest\.mf|.*\.gradle(\.kts)?|package\.json)$")

# The statements and entries the words let through for each of the 104 programs, as the reviewer reads the pin (summary 8.5 agrees):
# the root README's line 51 (case 1), and dep5's paragraph for java/jpf-regression/ (a LicenseRef that adds nothing).
WANT = {("README.md", "share of the tree, at its root"), (".reuse/dep5", "LicenseRef that adds nothing")}


def git(co, *args):
    return subprocess.run(["git", "-C", co] + list(args), check=True, stdout=subprocess.PIPE).stdout.decode("utf-8", "replace")


def debian_paragraphs(text):
    """(first line, patterns, license) of each paragraph with a Files field; Debian's form, read here with the reviewer's own code."""
    out = []
    lineno = 0
    for block in re.split(r"\n\s*\n", text):
        start = lineno + 1
        lineno += block.count("\n") + 2
        fields = {}
        cur = None
        lic_line = None
        for i, l in enumerate(block.split("\n")):
            if l.startswith("#"):
                continue
            if l[:1] in (" ", "\t") and cur:
                fields[cur] += " " + l.strip()
                continue
            m = re.match(r"([A-Za-z-]+):\s*(.*)$", l)
            if m:
                cur = m.group(1).lower()
                fields[cur] = m.group(2)
                if cur == "license":
                    lic_line = start + i
        if "files" in fields:
            out.append((lic_line or start, fields["files"].split(), (fields.get("license") or "").split(" ")[0]))
    return out


def deb_match(pattern, path):
    """Debian: * and ? match anything, the slash included; a pattern that ends with / names a directory (REUSE's reading)."""
    p = pattern.rstrip("/") if pattern.endswith("/") else pattern
    rx = "".join(".*" if c == "*" else "." if c == "?" else re.escape(c) for c in p)
    if pattern.endswith("/"):
        return re.match(rx + "/", path) is not None
    return re.fullmatch(rx, path) is not None or any(re.fullmatch(rx, path[:i]) for i in range(len(path)) if path[i] == "/")


def main(co, adapted):
    paths = [p for p in git(co, "ls-tree", "-r", "--name-only", "-z", "HEAD").split("\0") if p]
    pathset = set(paths)
    blob = lambda p: git(co, "cat-file", "-p", "HEAD:" + p)
    children = {}
    for p in paths:
        d, _, n = p.rpartition("/")
        children.setdefault(d, []).append(n)
    progs = sorted(os.listdir(os.path.join(adapted, "jpf-regression")))
    print("pin: %d paths in the commit's tree; %d programs written under %s" % (len(paths), len(progs), adapted))
    fails = 0
    seen_lines = {}
    printed = set()
    headers = {}
    for orig in progs:
        src = open(os.path.join(adapted, "jpf-regression", orig, "SOURCE.md"), encoding="utf-8").read()
        path = re.search(r"^- Path: (\S+)$", src, re.M).group(1)
        kept = re.findall(r"\(upstream `([^`]+)`\)", src)
        copied = [path] + kept
        chain = [""]
        parts = path.split("/")[:-1]
        for i in range(len(parts)):
            chain.append("/".join(parts[: i + 1]))
        texts = []
        for d in chain:
            for n in sorted(children.get(d, [])):
                full = (d + "/" + n) if d else n
                if TEXT.match(n) or META.match(n) or n == "REUSE.toml":
                    texts.append(full)
        for f in (".reuse/dep5", "debian/copyright"):
            if f in pathset:
                texts.append(f)
        for f in copied:
            if f + ".license" in pathset:
                texts.append(f + ".license")
        refs = []
        for f in (".reuse/dep5", "debian/copyright"):
            if f not in pathset:
                continue
            for line, pats, lic in debian_paragraphs(blob(f)):
                hit = [c for c in copied if any(deb_match(p, c) for p in pats)]
                if hit:
                    key = (f, line, lic)
                    seen_lines.setdefault(key, set()).update(hit)
                    if lic.startswith("LicenseRef-"):
                        refs.append("LICENSES/" + lic + ".txt")
        texts += [r for r in refs if r in pathset]
        for t in texts:
            if t in printed:
                continue
            printed.add(t)
            if t in (".reuse/dep5", "debian/copyright"):
                continue
            for i, l in enumerate(blob(t).split("\n"), 1):
                if NET.search(l):
                    print("text %s line %d: %s" % (t, i, l.strip()[:160]))
        got_read = re.findall(r"^- Rule 3 read: `([^`]+)`$", src, re.M)
        got_stmt = set((m[0], m[2]) for m in re.findall(r"^- Rule 3 statement: `([^`]+)`, line (\d+), (share of the tree, at its root|paths that hold none of the files|LicenseRef that adds nothing)", src, re.M))
        if sorted(got_read) != sorted(texts):
            print("FAIL %s: the record lists as read %s; the texts on the way are %s" % (orig, sorted(got_read), sorted(texts)))
            fails += 1
        if got_stmt != WANT:
            print("FAIL %s: the record's statements are %s; the words let through %s" % (orig, sorted(got_stmt), sorted(WANT)))
            fails += 1
        h = blob(path)
        cut = h.find("public class")
        for i, l in enumerate(h[: cut if cut >= 0 else len(h)].split("\n"), 1):
            if NET.search(l):
                headers.setdefault(l.strip(), []).append(orig)
    for (f, line, lic), hit in sorted(seen_lines.items()):
        print("entry %s line %d (License: %s) matches %d copied file(s): %s ..." % (f, line, lic, len(hit), ", ".join(sorted(hit)[:2])))
    print("header lines that the net catches, over the %d programs:" % len(progs))
    for l, who in sorted(headers.items(), key=lambda kv: -len(kv[1])):
        print("  %3d x %s" % (len(who), l[:150]))
    print("pin8d: %d program(s), %d FAIL" % (len(progs), fails))
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1], sys.argv[2]))
