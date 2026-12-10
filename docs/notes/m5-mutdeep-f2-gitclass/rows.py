# The thirteenth note's sweep on the four retained records (worker rows only): every row whose real path has a
# .git component, names a git control file (.gitignore, .gitattributes, .gitmodules, .mailmap), or lies in the
# checkout's repository; by place, then by the process and the repository root it reads. Reads only.
import base64, collections, gzip, subprocess, sys, urllib.parse
S = "docs/notes/m5-mutdeep-f2-domain-data/j10-Pi/series"
co = subprocess.run(["pwd", "-P"], capture_output=True, text=True).stdout.strip()
gitdir, common = subprocess.run(["git", "rev-parse", "--path-format=absolute", "--git-dir", "--git-common-dir"],
                                capture_output=True, text=True, check=True).stdout.split()
def path(u): return urllib.parse.unquote(urllib.parse.urlparse(u).path).rstrip("/") or "/"
for run in sys.argv[1:] or ["base", "T1", "Pi", "T2"]:
    rows, procs, roots = collections.Counter(), collections.Counter(), collections.Counter()
    with gzip.open(f"{S}/{run}/opens.tsv.gz", "rt") as f:
        for line in f:
            x = line.rstrip("\n").split("\t")
            if len(x) != 10 or not x[0].isdigit() or x[1] == "0": continue
            r = path(x[6]); parts = r.split("/"); name = parts[-1]
            control = name in (".gitignore", ".gitattributes", ".gitmodules", ".mailmap")
            repo = r == co + "/.git" or any(r == d or r.startswith(d + "/") for d in (gitdir, common))
            if not (".git" in parts or control or repo): continue
            where = ("the checkout's .git entry" if r == co + "/.git" else "the checkout's repository" if repo
                     else "in the checkout" if r.startswith(co + "/") else "/tmp" if r.startswith("/tmp/")
                     else "/var/tmp" if r.startswith("/var/tmp/") else "elsewhere")
            rows[(where, "control " + name if control else ".git component", x[2], x[9], "refused" if int(x[4]) < 0 else "opened")] += 1
            argv = [a.decode(errors="replace") for a in base64.b64decode(x[7]).split(b"\0")]
            procs[(where, argv[0] if argv[0] != "git" else "git " + next((a for a in argv[1:] if not a.startswith("-") and "=" not in a), ""))] += 1
            i = parts.index(".git") if ".git" in parts else len(parts) - 1
            roots[(where, "/".join(parts[:i + 1]))] += 1
    print(f"== {run}: {sum(rows.values())} rows")
    for k, v in sorted(rows.items()): print(v, *k, sep="\t")
    print("-- by process"); [print(v, *k, sep="\t") for k, v in sorted(procs.items(), key=lambda i: (-i[1], i[0]))[:12]]
    print(f"-- repository roots: {len(roots)}"); [print(v, *k, sep="\t") for k, v in sorted(roots.items(), key=lambda i: (-i[1], i[0]))[:6]]
