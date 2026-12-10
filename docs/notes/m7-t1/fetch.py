#!/usr/bin/env python3
"""M7-T1: pin and fetch candidate jars from Maven Central.

usage: python3 -I docs/notes/m7-t1/fetch.py OUTDIR group:artifact[:version] ...

For each coordinate without a version the release version is read from maven-metadata.xml
(<release>). The jar, its .pom and the repository's .sha256 (or .sha1) are fetched into OUTDIR;
the local SHA-256 is computed and compared with the published one. One line per artifact:
  coordinate  jar-url  sha256  published-check(ok|sha1-ok|none|MISMATCH)
"""
import hashlib, sys, os, urllib.request, xml.etree.ElementTree as ET

REPO = "https://repo1.maven.org/maven2"

def get(url):
    req = urllib.request.Request(url, headers={"User-Agent": "achates-m7-t1"})
    with urllib.request.urlopen(req, timeout=60) as r:
        return r.read()

def main():
    out = sys.argv[1]
    os.makedirs(out, exist_ok=True)
    for coord in sys.argv[2:]:
        try:
            one(out, coord)
        except Exception as e:
            print(f"{coord}  ERROR {e}", flush=True)

def one(out, coord):
        parts = coord.split(":")
        g, a = parts[0], parts[1]
        gpath = g.replace(".", "/")
        if len(parts) > 2:
            v = parts[2]
        else:
            md = ET.fromstring(get(f"{REPO}/{gpath}/{a}/maven-metadata.xml"))
            rel = md.find("versioning/release")
            v = rel.text if rel is not None else md.find("versioning/latest").text
        base = f"{REPO}/{gpath}/{a}/{v}/{a}-{v}"
        jar_url = base + ".jar"
        jar = get(jar_url)
        pom = get(base + ".pom")
        with open(os.path.join(out, f"{a}-{v}.jar"), "wb") as f: f.write(jar)
        with open(os.path.join(out, f"{a}-{v}.pom"), "wb") as f: f.write(pom)
        sha = hashlib.sha256(jar).hexdigest()
        check = "none"
        try:
            pub = get(jar_url + ".sha256").decode().split()[0].lower()
            check = "ok" if pub == sha else "MISMATCH"
        except Exception:
            try:
                pub1 = get(jar_url + ".sha1").decode().split()[0].lower()
                check = "sha1-ok" if pub1 == hashlib.sha1(jar).hexdigest() else "MISMATCH"
            except Exception:
                pass
        print(f"{g}:{a}:{v}  {jar_url}  {sha}  {check}  {len(jar)}", flush=True)

main()
