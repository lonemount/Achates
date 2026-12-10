#!/usr/bin/env python3
# The twenty-third note's probe (docs/notes/m5-mutdeep-f2-codecache.md): a listed line's JVM whose code cache fills under
# the gate's short flags, the block HotSpot prints on each stream, and the rules Ch1 and Ch2 as a prototype. Usage, from the
# checkout:
#   env -i PATH=/usr/bin:/bin python3 docs/notes/m5-mutdeep-f2-codecache/probe.py <new scratch directory beneath /var/tmp>
# No achates command, no Gradle, no store; the JDK is /opt/java/openjdk. It reads only f2's retained records. Parts:
#   m: every retained stream of a listed JVM in f2's records, swept for HotSpot's fill message
#   r: Ch1 on the builder's K4 line-4 record (stdout and stderr verbatim); then KRows itself on what Ch1 leaves, against A's
#      K1 line-4 stdout (javac and java on mutation/KRows.java, in the scratch)
#   p: the plants on Ch1 and on Ch2's outcome table
import gzip, os, re, shutil, subprocess, sys

JAVA = "/opt/java/openjdk/bin"
HERE = os.path.dirname(os.path.realpath(__file__))
REPO = os.path.realpath(os.path.join(HERE, "../../.."))
DATA = os.path.join(REPO, "docs/notes/m5-mutdeep-f2-domain-data")
K = os.path.join(DATA, "K-d-m5-f2-yusha-K-full.y78yBF22")

# ---- Ch1, the prototype: the exact block, whole lines, consecutive, once on stdout; the pair on stderr removed only whole ----
T = r"\[(\d+\.\d{3})s\]\[warning\]\[codecache\] "
OUT_BLOCK = [
    re.compile(T + r"CodeCache is full\. Compiler has been disabled\."),
    re.compile(T + r"Try increasing the code cache size using -XX:ReservedCodeCacheSize="),
    re.compile(r"CodeCache: size=49152Kb used=(\d+)Kb max_used=(\d+)Kb free=(\d+)Kb"),
    re.compile(r" bounds \[0x([0-9a-f]{16}), 0x([0-9a-f]{16}), 0x([0-9a-f]{16})\]"),
    re.compile(r" total_blobs=(\d+), nmethods=(\d+), adapters=(\d+), full_count=(\d+)"),
    re.compile(r"Compilation: disabled \(not enough contiguous free space left\), stopped_count=(\d+), restarted_count=(\d+)"),
]
ERR_PAIR = [
    re.compile(r"OpenJDK 64-Bit Server VM warning: CodeCache is full\. Compiler has been disabled\."),
    re.compile(r"OpenJDK 64-Bit Server VM warning: Try increasing the code cache size using -XX:ReservedCodeCacheSize="),
]
MESSAGE = b"CodeCache is full. Compiler has been disabled."

def lines(data):
    parts = data.split(b"\n"); tail = parts.pop()   # a last line without its newline is kept, never part of the block
    return [x.decode("utf-8", "surrogateescape") for x in parts], tail

def join(ls, tail=b""):
    return "".join(x + "\n" for x in ls).encode("utf-8", "surrogateescape") + tail

def find(ls, block):
    return [i for i in range(len(ls) - len(block) + 1) if all(block[j].fullmatch(ls[i + j]) for j in range(len(block)))]

def ch1(out, err):
    """-> (kind, stdout read, stderr read, record). kind: 'none' (no message), 'fill' (the block removed and recorded),
    'marked' (the message is there, the block is not exactly once: nothing removed, the line marked filled)."""
    if MESSAGE not in out and MESSAGE not in err:
        return "none", out, err, None
    ol, ot = lines(out); el, et = lines(err)
    hits = find(ol, OUT_BLOCK)
    if len(hits) == 1:
        i = hits[0]
        m = [OUT_BLOCK[j].fullmatch(ol[i + j]) for j in range(6)]
        if m[0].group(1) == m[1].group(1):
            rest_o = join(ol[:i] + ol[i + 6:], ot)
            pairs = find(el, ERR_PAIR)
            rest_e = join(el[:pairs[0]] + el[pairs[0] + 2:], et) if len(pairs) == 1 else err
            if MESSAGE not in rest_o:
                record = {"at": m[0].group(1), "used": m[2].group(1), "max_used": m[2].group(2), "free": m[2].group(3),
                          "total_blobs": m[4].group(1), "nmethods": m[4].group(2), "adapters": m[4].group(3),
                          "full_count": m[4].group(4), "stopped": m[5].group(1), "restarted": m[5].group(2),
                          "stderr pair": "removed" if len(pairs) == 1 else "left"}
                return "fill", rest_o, rest_e, record
    return "marked", out, err, None

def ch2(filled_a, filled_b, reading_passes, rerun):
    """Ch2's outcome table: a line's comparison (or its own reading) with either side's mark."""
    if reading_passes: return "pass" + (" (fill recorded)" if filled_a or filled_b else "")
    if not (filled_a or filled_b): return "as today (red or stop)"
    return "red (Blockers)" if rerun else "inconclusive: code cache filled"

def main():
    sys.stdout.reconfigure(line_buffering=True)
    scratch = os.path.realpath(sys.argv[1])
    if os.path.exists(scratch): sys.exit("scratch exists: " + scratch)
    if not scratch.startswith("/var/tmp/"): sys.exit("scratch must be beneath /var/tmp")
    os.makedirs(scratch)
    print(f"cores {len(os.sched_getaffinity(0))}; load {' '.join(open('/proc/loadavg').read().split()[:3])}")

    # ---- m: the records ----
    found, total = [], {"gradle.log": 0, "stdout": 0, "stderr": 0}
    for root, _, files in os.walk(DATA):
        for f in files:
            kind = "gradle.log" if f.startswith("gradle.log") else f if f in ("stdout", "stderr") else None
            if kind is None: continue
            path = os.path.join(root, f)
            data = gzip.open(path).read() if f.endswith(".gz") else open(path, "rb").read()
            total[kind] += 1
            if MESSAGE in data:
                ok = re.search(rb"BUILD (SUCCESSFUL|FAILED)", data)
                found.append((os.path.relpath(path, DATA), data.count(MESSAGE), ok.group(0).decode() if ok else "-"))
    print(f"m: retained streams: {total}; holding the message: {len(found)}")
    for path, n, build in sorted(found): print(f"    {path}: {n} times; {build}")

    # ---- r: the rule on the builder's record, then KRows on what it leaves ----
    out = open(os.path.join(K, "K4/line-4/stdout"), "rb").read(); err = open(os.path.join(K, "K4/line-4/stderr"), "rb").read()
    kind, ro, re_, record = ch1(out, err)
    print(f"r: K4 line 4: Ch1 {kind}; stdout {len(out)} -> {len(ro)} B, its first line now {lines(ro)[0][0]!r}; "
          f"stderr {len(err)} -> {len(re_)} B; the message left: {MESSAGE in ro or MESSAGE in re_}")
    print(f"   recorded: {record}")
    open(os.path.join(scratch, "b.stdout"), "wb").write(ro)
    shutil.copy(os.path.join(K, "K1/line-4/stdout"), os.path.join(scratch, "a.stdout"))
    open(os.path.join(scratch, "Cmp.java"), "w").write("""
import java.nio.file.*;
public final class Cmp { public static void main(String[] a) throws Exception {
  var x = KRows.read("diff", Files.readString(Path.of(a[0]))); var y = KRows.read("diff", Files.readString(Path.of(a[1])));
  System.out.println("   KRows: A " + x.rows().size() + " units, passed " + x.passed() + "; B " + y.rows().size() + " units, passed "
      + y.passed() + "; A's report equals B's: " + x.equals(y) + "; " + y.totals().get(0));
}}
""")
    env = {"PATH": "/usr/bin:/bin"}
    subprocess.run([JAVA + "/javac", "-d", os.path.join(scratch, "c"), os.path.join(REPO, "mutation/KRows.java"),
                    os.path.join(scratch, "Cmp.java")], check=True, env=env)
    subprocess.run([JAVA + "/java", "-cp", os.path.join(scratch, "c"), "Cmp", os.path.join(scratch, "a.stdout"),
                    os.path.join(scratch, "b.stdout")], check=True, env=env)
    r = subprocess.run([JAVA + "/java", "-cp", os.path.join(scratch, "c"), "Cmp", os.path.join(scratch, "a.stdout"),
                        os.path.join(K, "K4/line-4/stdout")], env=env, capture_output=True, text=True)
    print(f"   KRows on the record as it is (today's reading): exit {r.returncode}, "
          f"{(r.stderr.strip().splitlines() or [''])[0][:140]}")

    # ---- p: the plants ----
    ol, el = lines(out)[0], lines(err)[0]
    blk, rep = ol[:6], ol[6:]
    plants = [
        ("p0 A's form, no block", join(rep), join(el[:1])),
        ("p1 the record", out, err),
        ("p2 the block between two report rows", join(rep[:5] + blk + rep[5:]), err),
        ("p3 the block after the last line", join(rep + blk), err),
        ("p4 size=49153Kb", join(blk[:2] + [blk[2].replace("49152Kb", "49153Kb")] + blk[3:] + rep), err),
        ("p5 one line missing (bounds)", join(blk[:3] + blk[4:] + rep), err),
        ("p6 two lines swapped", join([blk[1], blk[0]] + blk[2:] + rep), err),
        ("p7 the block twice", join(blk + blk + rep), err),
        ("p8 the block mid-line", join([rep[0] + blk[0]] + blk[1:] + rep[1:]), err),
        ("p9 a report row inside the block", join(blk[:2] + rep[2:3] + blk[2:] + rep[:2] + rep[3:]), err),
        ("p10 an extra line, not the message", join(["CodeCache: something else"] + rep), join(el[:1])),
        ("p11 the message alone", join(["[1.000s][warning][codecache] CodeCache is full. Compiler has been disabled."] + rep), err),
        ("p12 the two times differ", join([blk[0], blk[1].replace("[8.785s]", "[8.786s]")] + blk[2:] + rep), err),
        ("p13 the stderr pair split by a line", out, join([el[0], "OpenJDK 64-Bit Server VM warning: mutation-read\tx",
                                                          "CodeCache is full. Compiler has been disabled."] + el[3:])),
        ("p14 no stderr pair", out, join(el[:1] + el[3:])),
        ("p15 a segmented heap's message", join(["[1.000s][warning][codecache] CodeHeap 'non-profiled nmethods' is full. "
                                                 "Compiler has been disabled."] + rep), join(el[:1])),
        ("p16 the message on stderr only", join(rep), join(el[:1] + ["CodeCache is full. Compiler has been disabled."])),
    ]
    for name, o, e in plants:
        kind, ro, re_, record = ch1(o, e)
        left = lines(ro)[0]
        print(f"p: {name}: Ch1 {kind}; stdout lines read {len(left)}, the first {left[0][:40]!r}; "
              f"stderr pair removed {len(find(lines(e)[0], ERR_PAIR)) - len(find(lines(re_)[0], ERR_PAIR))}")
    print("p: Ch2's table (A's mark, B's mark, the reading passes, the rerun):")
    for row in [(False, False, True, False), (False, True, True, False), (True, False, True, False), (False, False, False, False),
                (False, True, False, False), (True, False, False, False), (True, True, False, False), (False, True, False, True),
                (False, False, False, True), (False, True, True, True)]:
        print(f"    {row}: {ch2(*row)}")
    shutil.rmtree(scratch)
    print("scratch removed")

main()
