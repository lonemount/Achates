#!/usr/bin/env python3
"""M7-T1: the counted rules of plan/M7-tasks.md, M7-T1, applied to one jar.

usage: python3 -I docs/notes/m7-t1/census.py STDLIB_JAR LICENSE_OUT_DIR JAR

Reads the jar's central directory and every class file in it (a class file is an entry at a .class
path whose bytes start with CAFEBABE; a module descriptor is one with ACC_MODULE at major >= 53,
docs/ir-spec.md 2.6). Prints one section per rule and a final one-line SUMMARY. Extracts every
license file (rule 2's name rule: license|licence|copying|unlicense, any case, with a suffix after
'-' or '.') into LICENSE_OUT_DIR/<jar-name>/ for `achates licenses match`.

Rules counted (plan/M7-tasks.md, M7-T1; docs/ir-spec.md 2.6; docs/naming.md "Names" rule 3 and 5):
  CP1  class files beneath META-INF/versions/ other than module descriptors
  CP2  manifest main attribute Class-Path (name compared case-insensitively, as java.util.jar does)
  CP3  an entry name twice in the central directory
  CP4  a class file whose this_class is not its path without .class (module descriptors excepted)
  LAUNCH  manifest Add-Exports, Add-Opens or Launcher-Agent-Class (skipped: "Deferred", item 7)
  P2K  class files in a package of the pinned standard library's root class entries
  NAME  method or field names with a character outside docs/naming.md rule 3's set (ASCII 0x21-0x7E,
        Unicode letters and digits except U+0130 U+0131 U+017F U+212A), and names with any non-ASCII
        character; methods whose name starts with '_' (rule 5, refused) as information
  OPT  optimizer markers: entries under META-INF/proguard/, META-INF/com.android.tools/, META-INF/r8;
       class files with no SourceFile attribute or SourceFile 'SourceFile' (ProGuard's and R8's
       -renamesourcefileattribute default); manifest attributes naming ProGuard or R8
  COMPILER  manifest Created-By, Build-Jdk, Build-Jdk-Spec; kotlin.Metadata mv values seen
  LICENSE  license files (rule 2's names) with their place and SHA-256; rule 3's texts: README,
       COPYRIGHT, NOTICE (name regex of frontend/license ReviewedReadings.proseName), MANIFEST.MF,
       pom.xml under META-INF/maven/, *.license, .reuse/dep5, debian/copyright, REUSE.toml, each with
       its SHA-256 (the readings table keys by SHA-256 of exact bytes)
"""
import hashlib, os, re, struct, sys, unicodedata, zipfile
from collections import Counter

ACC_MODULE = 0x8000
LICENSE_NAME = re.compile(r"(?:license|licence|copying|unlicense)(?:[-.].*)?", re.I | re.S)
PROSE_NAME = re.compile(r"(?:readme|copyright|notice)(?:[-._].*)?", re.I | re.S)
FOUR = {0x130, 0x131, 0x17F, 0x212A}

def mutf8(b):
    b = b.replace(b"\xc0\x80", b"\x00")
    s = b.decode("utf-8", "surrogatepass")
    # CESU-8 surrogate pairs -> code points
    return s.encode("utf-16", "surrogatepass").decode("utf-16", "surrogatepass")

class ClassFile:
    def __init__(self, data):
        self.data = data; self.pos = 0
        if self.u4() != 0xCAFEBABE: raise ValueError("not a class file")
        self.minor = self.u2(); self.major = self.u2()
        n = self.u2(); self.cp = [None] * n; i = 1
        while i < n:
            tag = self.u1()
            if tag == 1:
                ln = self.u2(); self.cp[i] = mutf8(self.data[self.pos:self.pos + ln]); self.pos += ln
            elif tag in (3, 4): self.cp[i] = self.u4()
            elif tag in (5, 6): self.cp[i] = (self.u4() << 32) | self.u4(); i += 1
            elif tag in (7, 8, 16, 19, 20): self.cp[i] = self.u2()
            elif tag in (9, 10, 11, 12, 17, 18): self.cp[i] = (self.u2(), self.u2())
            elif tag == 15: self.cp[i] = (self.u1(), self.u2())
            else: raise ValueError(f"bad cp tag {tag}")
            i += 1
        self.access = self.u2(); self.this_class = self.cp[self.cp[self.u2()]]
        self.u2(); n_ifaces = self.u2(); self.pos += 2 * n_ifaces
        self.fields = [self.member() for _ in range(self.u2())]
        self.methods = [self.member() for _ in range(self.u2())]
        self.source_file = None; self.metadata_mv = None
        self.attributes(top=True)
    def u1(self): v = self.data[self.pos]; self.pos += 1; return v
    def u2(self): v = struct.unpack_from(">H", self.data, self.pos)[0]; self.pos += 2; return v
    def u4(self): v = struct.unpack_from(">I", self.data, self.pos)[0]; self.pos += 4; return v
    def member(self):
        self.u2(); name = self.cp[self.u2()]; desc = self.cp[self.u2()]
        self.attributes(top=False); return (name, desc)
    def attributes(self, top):
        for _ in range(self.u2()):
            name = self.cp[self.u2()]; ln = self.u4(); end = self.pos + ln
            if top and name == "SourceFile": self.source_file = self.cp[self.u2()]
            elif top and name == "RuntimeVisibleAnnotations":
                for _ in range(self.u2()):
                    t, pairs = self.annotation()
                    if t == "Lkotlin/Metadata;":
                        for k, v in pairs:
                            if k == "mv": self.metadata_mv = tuple(v)
            self.pos = end
    def annotation(self):
        t = self.cp[self.u2()]; pairs = []
        for _ in range(self.u2()):
            k = self.cp[self.u2()]; pairs.append((k, self.element_value()))
        return t, pairs
    def element_value(self):
        tag = chr(self.u1())
        if tag in "BCDFIJSZs": return self.cp[self.u2()]
        if tag == "e": self.u2(); self.u2(); return None
        if tag == "c": self.u2(); return None
        if tag == "@": return self.annotation()
        if tag == "[": return [self.element_value() for _ in range(self.u2())]
        raise ValueError("bad element_value")

def outside_rule3(name):
    for ch in name:
        o = ord(ch)
        if 0x21 <= o <= 0x7E: continue
        if o in FOUR: return True
        cat = unicodedata.category(ch)
        if cat[0] == "L" or cat == "Nd" or cat == "Nl" or cat == "No": continue
        return True
    return False

def main():
    stdlib, licout, jar = sys.argv[1], sys.argv[2], sys.argv[3]
    with zipfile.ZipFile(stdlib) as z:
        std_pkgs = {os.path.dirname(n) for n in z.namelist() if n.endswith(".class") and not n.startswith("META-INF/")}
    name = os.path.basename(jar)
    print(f"# {name}  sha256={hashlib.sha256(open(jar,'rb').read()).hexdigest()}")
    z = zipfile.ZipFile(jar)
    infos = z.infolist(); names = [i.filename for i in infos]
    counts = Counter(names); dups = sorted(n for n, c in counts.items() if c > 1)
    # manifest
    mf = {}; mf_raw = None
    if "META-INF/MANIFEST.MF" in counts:
        mf_raw = z.read("META-INF/MANIFEST.MF")
        main_section = mf_raw.decode("utf-8", "replace").split("\r\n\r\n")[0].split("\n\n")[0].split("\r\n\r\n")[0]
        lines = main_section.replace("\r\n", "\n").replace("\r", "\n").split("\n")
        unfolded = []
        for ln in lines:
            if ln.startswith(" ") and unfolded: unfolded[-1] += ln[1:]
            else: unfolded.append(ln)
        for ln in unfolded:
            if ":" in ln:
                k, v = ln.split(":", 1); mf[k.strip().lower()] = v.strip()
    def attr(k): return mf.get(k.lower())
    classes = {}; bad = []
    for i in infos:
        n = i.filename
        if not n.endswith(".class") or i.is_dir(): continue
        data = z.read(n)
        if data[:4] != b"\xca\xfe\xba\xbe": continue
        try: classes[n] = ClassFile(data)
        except Exception as e: bad.append((n, str(e)))
    def is_md(cf): return cf.major >= 53 and (cf.access & ACC_MODULE) != 0
    versioned = [n for n, cf in classes.items() if n.startswith("META-INF/versions/") and not is_md(cf)]
    cp4 = [(n, cf.this_class) for n, cf in classes.items() if not is_md(cf) and not n.startswith("META-INF/versions/") and cf.this_class != n[:-6]]
    cp4v = [(n, cf.this_class) for n, cf in classes.items() if not is_md(cf) and n.startswith("META-INF/versions/") and cf.this_class != re.sub(r"^META-INF/versions/\d+/", "", n)[:-6]]
    launch = {k: attr(k) for k in ("Add-Exports", "Add-Opens", "Launcher-Agent-Class") if attr(k) is not None}
    p2k = [n for n, cf in classes.items() if not n.startswith("META-INF/versions/") and os.path.dirname(n) in std_pkgs]
    kotlin_pkgs = sorted({os.path.dirname(n) for n in classes if os.path.dirname(n).split("/")[0] == "kotlin"})
    real = {n: cf for n, cf in classes.items() if not is_md(cf)}
    nmethods = sum(len(cf.methods) for cf in real.values()); nfields = sum(len(cf.fields) for cf in real.values())
    outside = []; nonascii = []; underscore = []
    for n, cf in real.items():
        for kind, members in (("method", cf.methods), ("field", cf.fields)):
            for (mn, md) in members:
                if outside_rule3(mn): outside.append((n, kind, mn))
                if any(ord(c) > 0x7E for c in mn): nonascii.append((n, kind, mn))
                if kind == "method" and mn.startswith("_"): underscore.append((n, mn))
    opt_entries = [n for n in names if n.startswith(("META-INF/proguard/", "META-INF/com.android.tools/", "META-INF/r8"))]
    no_source = [n for n, cf in real.items() if cf.source_file is None or cf.source_file in ("SourceFile", "")]
    opt_mf = {k: v for k, v in mf.items() if re.search(r"proguard|\br8\b", v, re.I)}
    mvs = Counter(cf.metadata_mv for cf in real.values() if cf.metadata_mv)
    majors = Counter(cf.major for cf in real.values())
    # licenses and rule 3 texts
    def place(n):
        if "/" not in n: return "root"
        if n.startswith("META-INF/"): return "META-INF"
        return "dir"
    class_dirs = {os.path.dirname(n) for n in real}
    def between(n):
        d = os.path.dirname(n)
        return any(cd == d or cd.startswith(d + "/") for cd in class_dirs)
    lic_files = [n for n in names if not n.endswith("/") and LICENSE_NAME.fullmatch(os.path.basename(n))]
    prose = [n for n in names if not n.endswith("/") and PROSE_NAME.fullmatch(os.path.basename(n))]
    poms = [n for n in names if n.startswith("META-INF/maven/") and n.endswith("/pom.xml")]
    sidecar = [n for n in names if n.endswith(".license")]
    bypath = [n for n in names if n in (".reuse/dep5", "debian/copyright", "REUSE.toml") or n.endswith("/REUSE.toml")]
    sha = lambda n: hashlib.sha256(z.read(n)).hexdigest()
    outdir = os.path.join(licout, name); os.makedirs(outdir, exist_ok=True)
    for n in lic_files:
        with open(os.path.join(outdir, n.replace("/", "__")), "wb") as f: f.write(z.read(n))
    print(f"ENTRIES total={len(names)} class_files={len(real)} module_descriptors={len(classes)-len(real)} unparsed={len(bad)} methods={nmethods} fields={nfields} majors={dict(sorted(majors.items()))}")
    for n, e in bad: print(f"  unparsed {n}: {e}")
    print(f"CP1 versioned_class_files={len(versioned)}  multi_release_attr={attr('Multi-Release')}")
    for n in versioned[:20]: print(f"  CP1 {n}")
    if len(versioned) > 20: print(f"  CP1 ... {len(versioned)-20} more")
    print(f"CP2 Class-Path={attr('Class-Path')!r}")
    print(f"CP3 duplicate_names={len(dups)}")
    for n in dups[:20]: print(f"  CP3 {n}")
    print(f"CP4 misnamed_root={len(cp4)} misnamed_versioned={len(cp4v)}")
    for n, t in (cp4 + cp4v)[:20]: print(f"  CP4 {n} this_class={t}")
    print(f"LAUNCH {launch if launch else 'none'}")
    print(f"P2K class_files_in_stdlib_packages={len(p2k)} kotlin_packages_in_jar={kotlin_pkgs}")
    for n in p2k[:10]: print(f"  P2K {n}")
    print(f"NAME outside_rule3={len(outside)} non_ascii={len(nonascii)} methods_starting_underscore={len(underscore)}")
    for n, k, m in outside[:20]: print(f"  NAME outside {n} {k} {m!r}")
    for n, k, m in nonascii[:20]:
        if (n, k, m) not in outside: print(f"  NAME non-ascii {n} {k} {m!r}")
    for n, m in underscore[:10]: print(f"  NAME underscore {n} {m}")
    print(f"OPT marker_entries={len(opt_entries)} classes_without_SourceFile={len(no_source)} manifest_mentions={opt_mf}")
    for n in opt_entries[:10]: print(f"  OPT entry {n}")
    for n in no_source[:10]: print(f"  OPT no-SourceFile {n}")
    print(f"COMPILER Created-By={attr('Created-By')!r} Build-Jdk={attr('Build-Jdk')!r} Build-Jdk-Spec={attr('Build-Jdk-Spec')!r} kotlin_metadata_mv={dict(mvs)} Automatic-Module-Name={attr('Automatic-Module-Name')!r} Bundle-License={attr('Bundle-License')!r}")
    print(f"LICENSE files={len(lic_files)}")
    for n in lic_files: print(f"  LICENSE {place(n)} {n} sha256={sha(n)} bytes={z.getinfo(n).file_size}")
    print(f"RULE3 prose={len(prose)} manifest={'yes' if mf_raw is not None else 'no'} poms={len(poms)} sidecars={len(sidecar)} bypath={len(bypath)}")
    for n in prose: print(f"  RULE3 prose {place(n)}{'+between' if place(n)=='dir' and between(n) else ''} {n} sha256={sha(n)} bytes={z.getinfo(n).file_size}")
    if mf_raw is not None: print(f"  RULE3 manifest META-INF/MANIFEST.MF sha256={hashlib.sha256(mf_raw).hexdigest()} bytes={len(mf_raw)}")
    for n in poms: print(f"  RULE3 pom {n} sha256={sha(n)} bytes={z.getinfo(n).file_size}")
    for n in sidecar + bypath: print(f"  RULE3 bypath {n} sha256={sha(n)}")
    uncovered = [n for n in real if not lic_files]  # rule 1: root or META-INF license files cover every class file
    print(f"SUMMARY {name} classes={len(real)} methods={nmethods} CP1={len(versioned)} CP2={'yes' if attr('Class-Path') is not None else 'no'} CP3={len(dups)} CP4={len(cp4)+len(cp4v)} LAUNCH={'yes' if launch else 'no'} P2K={len(p2k)} NAME_outside={len(outside)} NAME_nonascii={len(nonascii)} OPT_entries={len(opt_entries)} OPT_nosource={len(no_source)} license_files={len(lic_files)} rule3_texts={len(prose)+(1 if mf_raw is not None else 0)+len(poms)+len(sidecar)+len(bypath)} uncovered_classes={len(uncovered)}")

main()
