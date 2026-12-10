#!/usr/bin/env python3
"""The reviewer's judge of M3-T18, deep step 1: what `RunCatalog --check-patches --with-waiting --keep` printed and its exit, read
line by line against the texts (not product code; C1-S2-f3, third session).

Since M5-mutdeep-f2 the runner runs by the product's launch, `bin/achates mutate`, which forwards the runner's standard output and its
standard error on two threads with its exit, so their merged order is not the runner's (the twenty-ninth note to the fourth amendment,
Б4.3). The two streams are read apart:
  - standard output by the rule below, line by line;
  - standard error: exactly one `mutation-snapshot<TAB><64 hex>` line, which the runner prints after its snapshot (phase A,
    docs/mutation.md: "The source and snapshot digests are checked and recorded"). Any other line there is a line that is no entry's
    (FAIL). No approved reading gives another line on a passing run, so none is admitted.

The runner prints one line per `java-patch` entry of mutation/catalog.toml, `<id> <detail> (<s> s)`, and exits 0 only when every
entry's patch applies and compiles and, with `--with-waiting`, changes some part (docs/notes/mutation.md, "--check-patches"); a dump
that fails, F3 or an `internal-failure` part is a harness error and fails the check (decision "M5-F3b", item 3; docs/mutation.md:
"The runner reads this kind alone as a harness error"). Two kinds of entry fail it on today's trees, each recorded:
  - `not applicable`: changed 0 and no suite fails, "a gap for the test writer" (docs/notes/mutation.md); the record
    (docs/runs/M5-mutation.json, M5-T6a) gives each of these `not applicable`;
  - `lift-cf2-name-only`: a harness error from an `internal-failure` part, by M5-T1-f1's Link(T) (G0's measurement reads the image's
    `java/lang/Object` through the planted reader), recorded as not catchable (decision "M5-F3b-f2, round 2", items 1 and 3).
M12-S4, a third kind, `dump stops: <cause>`: `lift-cf2-name-only` since the class-path index (e3deb8831, M6: "a class file that the
shared reader refuses" is the index's decided stop, World.IndexStop, an IOException, and an IOException in a unit's cause chain stops
the command). The planted reader refuses a class of the Kotlin fixtures' class path that has two methods of one name
(kotlin-stdlib's `kotlin.ContextParametersKt__ContextKt`), so the mutant's `fixtures dump` stops before it leaves a part, and the
runner prints "`fixtures dump` fails with the mutant's CLI: <the last line of its output>" where it printed the harness error of a
part. It is still a dump that fails, a harness error (decision "M5-F3b", item 3). The judge does not take the line on its prefix:
it runs the kept mutant's CLI again as the runner did (`fixtures dump --root <its root> --built <the shared fixtures> --out <new>
--with-waiting`) and reads the stop: a non-zero exit, `java.lang.IllegalStateException: pipeline aborted` first, the first cause
`achates.lift.World$IndexStop: <class>: the class file cannot be read: <cause>...`, the printed tail the output's last line, and,
for the pinned cause `CF2: duplicate method`, the class named (javap on the install's jars) has that name on two methods and no
name and descriptor on two: the refusal is the plant's reading of the name alone.
expected/check-patches.tsv pins each such entry with what it must print. The judge fails on:
  - a line that is no entry's, an entry printed twice or not at all;
  - an entry of the pins that prints anything else (a pinned not-applicable entry that now changes a part included: re-pin it);
  - any other entry whose line is not `applies, compiles, changed <n>` with n above 0 (an F2 note `(<k> ended by another component:
    ...)` allowed): another harness error, stale, does not compile, or changed 0;
  - a pinned harness error whose part is not in the entry's kept dump with that line first, or whose dump holds an `internal-failure`
    line with another message (the plant's one path: every link after the measurement is the tool's with that problem,
    docs/notes/m5-f3b-f2-round2.md, section 1, steps 6 and 7);
  - an exit that is not the one the lines give (1 when some entry fails the check, 0 when none does): so a zero exit beside a
    pinned failure.
C2-T2c (reviewer, 2026-11-17), the entries of kind `lean-patch` (C2-T2b; docs/mutation.md, "The `tvcheck` component"): the launch
names no `--targets`, and its default `all` holds the component `tvcheck` since C2-T2b, so the runner prints one more line per
`lean-patch` entry of the catalog, `<id> applies, builds (<s> s)` (the patch mutation/patches/tvcheck/<id>.patch applies and the
check builds with it; no dump, no part, no suite), and exits 1 for one that is stale, does not compile or is a harness error. The
judge reads them as it reads the others, and no narrower launch is made:
  - a `lean-patch` entry whose line is anything but `applies, builds` fails (stale, does not compile, a harness error, or the
    `java-patch` form), and counts among the entries that fail the check, so the exit the lines give holds them;
  - a `java-patch` entry that prints `applies, builds` fails (it is not `applies, compiles, changed <n>`);
  - a `lean-patch` entry with no line or two fails like any other; no pin of expected/check-patches.tsv may name one (the kind
    has no `not applicable`: docs/mutation.md).
What each `lean-patch` plants is review/C2-T2c's (its pins of the changed lines, its witnesses), not this judge's.
--self-test runs the judge on lines made from the catalog and the pins (the pinned harness error with a dump of its own) and on
plants of each failure above (no JVM; the gate part).

usage: checkpatches.py <standard output> <standard error> <exit> <root> <set dir> <jp dir> [--only id,id]   exit 0 when every check passes
       checkpatches.py --self-test <root> <set dir>
       checkpatches.py --lean-patch-ids <root>          the ids of the catalog's `lean-patch` entries, one per line (run.sh's view)
"""
import os
import re
import sys
import tempfile

sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from patches import catalog_entries  # noqa: E402

LINE = re.compile(r"^(\S+) +(.*) \((\d+) s\)$")
APPLIES = re.compile(r"^applies, compiles, changed (\d+)( \(\d+ ended by another component: .*\))?$")
NOT_APPLICABLE = "applies, compiles, changed 0 (no fixture part is changed)"
BUILDS = "applies, builds"   # a `lean-patch` entry that passes the check (RunCatalog.checkTvPatch); anything else fails it
SNAPSHOT = re.compile(r"^mutation-snapshot\t[0-9a-f]{64}$")
STOPS = "dump stops: "
DUMP_FAILS = "`fixtures dump` fails with the mutant's CLI: "
ABORTED = "java.lang.IllegalStateException: pipeline aborted"
INDEX_STOP = re.compile(r"^Caused by: achates\.lift\.World\$IndexStop: (?P<cls>\S+): the class file cannot be read: (?P<why>.*)$")
DUPLICATE = re.compile(r"^CF2: duplicate method (?P<name>[^:]+):(?P<desc>\S+)$")
SLOTS = {"<part>": r"(?P<part>[^ :]+)", "<compiler>": r"(?P<compiler>[a-z]+)", "<method>": r"(?P<method>\S+)"}


class Judge:
    def __init__(self, quiet=False):
        self.fails, self.quiet = 0, quiet

    def fail(self, msg):
        self.fails += 1
        if not self.quiet:
            print("FAIL " + msg)

    def ok(self, msg):
        if not self.quiet:
            print("ok   " + msg)


def pattern(template):
    """A pinned detail as an expression: the slots <part>, <compiler> and <method>, everything else literal."""
    out, rest = "", template
    while True:
        hits = [(rest.find(s), s) for s in SLOTS if rest.find(s) >= 0]
        if not hits:
            return re.compile("^" + out + re.escape(rest) + "$")
        at, slot = min(hits)
        out += re.escape(rest[:at]) + SLOTS[slot]
        rest = rest[at + len(slot):]


def pins(path, j):
    out = {}
    for line in open(path, encoding="utf-8"):
        line = line.rstrip("\n")
        if not line or line.startswith("#"):
            continue
        ident, _, what = line.partition("\t")
        if ident in out:
            j.fail(f"{path}: {ident} pinned twice")
        out[ident] = what
    return out


def internal_lines(dump):
    """{part: [the `internal-failure:` lines of its .error]} of a kept dump, and the number of .error parts."""
    out, errors = {}, 0
    for d, _, files in os.walk(dump):
        for f in files:
            if f.endswith(".error"):
                errors += 1
                part = os.path.relpath(os.path.join(d, f[: -len(".error")]), dump)
                lines = [x for x in open(os.path.join(d, f), encoding="utf-8").read().split("\n") if x.startswith("internal-failure:")]
                if lines:
                    out[part] = lines
    return out, errors


def harness(j, ident, detail, template, jp):
    m = pattern("harness error: <part>.error:1: " + template).match(detail)
    if not m:
        j.fail(f"{ident}: pinned `harness error: <part>.error:1: {template}`, printed `{detail}`")
        return
    part, compiler = m.group("part"), m.group("compiler")
    if not part.startswith(compiler + "/"):
        j.fail(f"{ident}: the part {part} is not of the compiler {compiler}")
    shown = detail[len("harness error: " + part + ".error:1: "):]
    dump = os.path.join(jp, ident, "dump")
    if not os.path.isdir(dump):
        j.fail(f"{ident}: no kept dump at {dump}")
        return
    lines, errors = internal_lines(dump)
    if lines.get(part, [None])[0] != shown:
        j.fail(f"{ident}: the kept dump's {part}.error does not have the printed line first")
    reason = pattern(template)
    other = [(p, x) for p, xs in sorted(lines.items()) for x in xs if not reason.match(x)]
    for p, x in other[:5]:
        j.fail(f"{ident}: {p}.error: an internal-failure with another message: {x[:240]}")
    if len(other) > 5:
        j.fail(f"{ident}: and {len(other) - 5} more internal-failure line(s) with another message")
    if not other:
        n = sum(len(xs) for xs in lines.values())
        j.ok(f"{ident}: the pinned harness error; in its dump {len(lines)} of {errors} error part(s) hold {n} internal-failure line(s), "
             f"each with the pinned message (first {part}, {m.group('method')})")


def rerun_dump(home):
    """The kept mutant's `fixtures dump` again, as RunCatalog.dumpCommand gives it: (exit, output, methods of a class of its jars)."""
    import subprocess
    scratch = os.path.dirname(os.path.dirname(os.path.realpath(home)))
    cli, root, lib = os.path.join(home, "install", "bin", "achates"), os.path.join(home, "root"), os.path.join(home, "install", "lib")
    with tempfile.TemporaryDirectory() as tmp:
        env = dict(os.environ, ACHATES_NO_REBUILD="1", ACHATES_CACHE=os.path.join(tmp, "cache"))
        r = subprocess.run([cli, "fixtures", "dump", "--root", root, "--built", os.path.join(scratch, "shared", "fixtures"), "--out",
                            os.path.join(tmp, "dump"), "--with-waiting"], cwd=root, env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                           text=True, errors="replace", timeout=1800)

    def methods_of(cls):
        out = subprocess.run(["javap", "-J-XX:TieredStopAtLevel=1", "-p", "-s", "-cp", os.path.join(lib, "*"), cls], capture_output=True, text=True).stdout
        found, last = [], None
        for line in out.split("\n"):
            m = re.match(r"^\s+descriptor: (\(\S*\)\S+)$", line)
            if m and last:
                found.append((last, m.group(1)))
            n = re.match(r"^  \S.*?([\w$]+)\(.*\).*;$", line)
            last = n.group(1) if n else (last if m else None)
        return found
    return r.returncode, r.stdout, methods_of


def dump_stop(j, ident, detail, cause, jp, rerun):
    if not detail.startswith(DUMP_FAILS):
        j.fail(f"{ident}: pinned `{DUMP_FAILS}<last line>` (the dump stops: {cause}), printed `{detail}`")
        return
    home = os.path.join(jp, ident)
    if not os.path.isfile(os.path.join(home, "install", "bin", "achates")):
        j.fail(f"{ident}: no kept install at {home}/install/bin/achates")
        return
    code, out, methods_of = rerun(home)
    lines = [x for x in out.split("\n") if x.strip()]
    before = j.fails
    if code == 0:
        j.fail(f"{ident}: the mutant's `fixtures dump`, run again, exits 0")
    if not lines or lines[0] != ABORTED:
        j.fail(f"{ident}: the mutant's `fixtures dump`, run again, does not stop with `{ABORTED}` first: {(lines or [''])[0][:200]}")
    if not lines or lines[-1].strip() != detail[len(DUMP_FAILS):]:
        j.fail(f"{ident}: the printed tail `{detail[len(DUMP_FAILS):]}` is not the last line of the mutant's dump run again")
    causes = [x for x in lines if x.startswith("Caused by: ")]
    m = INDEX_STOP.match(causes[0]) if causes else None
    if not m or not m.group("why").startswith(cause):
        j.fail(f"{ident}: the first cause is not the index's stop for `{cause}`: {(causes or ['(no cause)'])[0][:240]}")
    elif cause == "CF2: duplicate method":
        d = DUPLICATE.match(m.group("why"))
        pairs = methods_of(m.group("cls")) if d else []
        named = [x for x in pairs if d and x[0] == d.group("name")]
        if not d:
            j.fail(f"{ident}: the stop's reason is not `CF2: duplicate method <name>:<descriptor>`: {m.group('why')[:200]}")
        elif len(named) < 2 or (d.group("name"), d.group("desc")) not in pairs:
            j.fail(f"{ident}: {m.group('cls')} does not hold two methods named {d.group('name')}, one of them {d.group('desc')} ({len(named)} found)")
        elif len(set(pairs)) != len(pairs):
            j.fail(f"{ident}: {m.group('cls')} holds a name and descriptor twice: CF2's own refusal, not the plant's")
        elif j.fails == before:
            j.ok(f"{ident}: the pinned dump stop; the mutant's dump run again stops at the index on {m.group('cls')}, whose {len(named)} methods "
                 f"named {d.group('name')} differ by descriptor (CF2 read on the name alone)")
    else:
        j.fail(f"{ident}: the judge has no reading of the pinned cause `{cause}`")


def judge_err(j, text):
    """Standard error: exactly one snapshot line, and no other line; returns the number of snapshot lines."""
    snapshots = 0
    for line in text.split("\n"):
        if not line:
            continue
        if SNAPSHOT.match(line):
            snapshots += 1
        else:
            j.fail(f"a line that is no entry's, on standard error: {line[:240]}")
    if snapshots != 1:
        j.fail(f"standard error holds {snapshots} `mutation-snapshot<TAB><64 hex>` line(s), not one")
    return snapshots


def judge(j, text, err, code, ids, pinned, jp, rerun=rerun_dump, tv=()):
    """Every failure of the output (standard output, then standard error) against the ids (`java-patch`), the `lean-patch` ids `tv`
    and the pins; returns the summary line."""
    snapshots = judge_err(j, err)
    seen, failing = {}, []
    for line in text.split("\n"):
        if not line:
            continue
        m = LINE.match(line)
        if not m or m.group(1) not in ids and m.group(1) not in tv:
            j.fail(f"a line that is no entry's: {line[:240]}")
            continue
        ident, detail = m.group(1), m.group(2)
        if ident in seen:
            j.fail(f"{ident}: printed twice")
            continue
        seen[ident] = detail
    for ident in ids:
        if ident not in seen:
            j.fail(f"{ident}: no line")
            continue
        detail, what = seen[ident], pinned.get(ident)
        a = APPLIES.match(detail)
        if a is None or int(a.group(1)) == 0:
            failing.append(ident)
        if what == "not applicable":
            if detail != NOT_APPLICABLE:
                j.fail(f"{ident}: pinned `{NOT_APPLICABLE}` (not applicable on the record), printed `{detail}`")
        elif what is not None and what.startswith(STOPS):
            dump_stop(j, ident, detail, what[len(STOPS):], jp, rerun)
        elif what is not None:
            harness(j, ident, detail, what, jp)
        elif a is None:
            j.fail(f"{ident}: not `applies, compiles, changed <n>`: {detail}")
        elif int(a.group(1)) == 0:
            j.fail(f"{ident}: changes no part, and the pins do not record it as not applicable")
    tv_bad = []
    for ident in tv:   # C2-T2c: a `lean-patch` entry passes the check with `applies, builds` alone
        if ident not in seen:
            j.fail(f"{ident}: no line")
        elif seen[ident] != BUILDS:
            tv_bad.append(ident)
            j.fail(f"{ident}: a lean-patch entry that is not `{BUILDS}`: {seen[ident][:240]}")
    for ident in ids:
        if seen.get(ident) == BUILDS:
            j.fail(f"{ident}: a java-patch entry printed as a lean-patch (`{BUILDS}`)")
    want = 1 if failing or tv_bad else 0
    if code != str(want):
        j.fail(f"the runner exits {code}, and its lines give {want} ({len(failing) + len(tv_bad)} entr(y/ies) fail the check)")
    nap = sum(1 for i in failing if pinned.get(i) == "not applicable")
    java_seen = sum(1 for i in ids if i in seen)
    tv_seen = sum(1 for i in tv if i in seen)
    return (f"checkpatches: {java_seen} of {len(ids)} entries printed, {len(failing)} fail the check ({nap} not applicable, "
            f"{len(failing) - nap} other); {tv_seen} of {len(tv)} lean-patch entries printed, {len(tv_bad)} not `{BUILDS}`; "
            f"exit {code}, {snapshots} snapshot line(s) on standard error; {j.fails} failure(s)")


def java_patches(root):
    return [e["id"] for e in catalog_entries(os.path.join(root, "mutation", "catalog.toml")) if e.get("kind") == "java-patch"]


def lean_patches(root):
    return [e["id"] for e in catalog_entries(os.path.join(root, "mutation", "catalog.toml")) if e.get("kind") == "lean-patch"]


def self_test(root, setdir):
    j = Judge()
    ids = java_patches(root)
    tv = lean_patches(root)
    if not tv:
        j.fail("the catalog holds no lean-patch entry: the plants of that kind (C2-T2c) need one")
        return 1
    pinned = pins(os.path.join(setdir, "expected", "check-patches.tsv"), j)
    for ident in sorted(set(pinned) - set(ids)):
        j.fail(f"expected/check-patches.tsv: {ident} is no java-patch entry of the catalog")
    stopped = [i for i in ids if (pinned.get(i) or "").startswith(STOPS)]
    harnessed = [i for i in ids if pinned.get(i) not in (None, "not applicable") and i not in stopped]
    real = len(harnessed)
    if not harnessed:
        # M12-S4: no entry is pinned as a harness error since lift-cf2-name-only's dump stops; the plants of that kind keep their
        # subject, the judge's reading of it, on an entry the pins do not name, pinned here alone with the line that kind had
        stand_in = next(i for i in ids if i not in pinned)
        pinned = dict(pinned)
        pinned[stand_in] = ("internal-failure: <compiler>: <method>: the JVM's check class failed for another reason than the verifier: "
                            "java.lang.IllegalStateException: the reader failed during a link")
        harnessed = [stand_in]
    if not stopped or not any(pinned.get(i) == "not applicable" for i in ids):
        j.fail("the pins name no dump stop or no not-applicable entry: the plants below need both")
        return 1
    fill = {"<part>": "assembler/java/spec/Plant", "<compiler>": "assembler", "<method>": "spec.Plant#m(I)I"}

    def detail(i):
        what = pinned.get(i)
        if what is None:
            return "applies, compiles, changed 5"
        if what == "not applicable":
            return NOT_APPLICABLE
        if what.startswith(STOPS):
            return DUMP_FAILS + "... 16 more"
        d = "harness error: <part>.error:1: " + what
        for k, v in fill.items():
            d = d.replace(k, v)
        return d

    def dump_line(i):
        return detail(i)[len("harness error: " + fill["<part>"] + ".error:1: "):]

    snapshot = "mutation-snapshot\t" + "83274a9a0a91ad3123aa8717a19d00257c4f88f3b62c305630937698b31512e3"

    stop_out = [ABORTED, "\tat achates.cli.PipelineFailures.root(PipelineFailures.java:32)",
                "Caused by: achates.lift.World$IndexStop: kotlin.Plant: the class file cannot be read: CF2: duplicate method m:(I)V",
                "\tat achates.lift.World.carry(World.java:134)",
                "Caused by: achates.lift.LiftFailure: kotlin.Plant: the class file cannot be read: CF2: duplicate method m:(I)V", "\t... 16 more"]
    stop_methods = [("m", "(I)V"), ("m", "(J)V"), ("n", "()V")]

    def run(lines, code, extra=None, err=(snapshot,), stop=None):
        with tempfile.TemporaryDirectory() as jp:
            for i in stopped:
                os.makedirs(os.path.join(jp, i, "install", "bin"))
                open(os.path.join(jp, i, "install", "bin", "achates"), "w").close()
            for i in harnessed:
                d = os.path.join(jp, i, "dump", os.path.dirname(fill["<part>"]))
                os.makedirs(d)
                with open(os.path.join(jp, i, "dump", fill["<part>"] + ".error"), "w") as f:
                    f.write(dump_line(i) + "\n")
                with open(os.path.join(d, "Other.error"), "w") as f:
                    f.write("ir-extract-failed: assembler: spec.Other#*: the class file cannot be read: CF2: duplicate method m:(I)V\n"
                            + dump_line(i).replace(fill["<method>"], "spec.Other#n()V") + "\n")
                if extra:
                    extra(jp, i)
            k = Judge(quiet=True)
            rc, out, pairs = stop or (1, stop_out, stop_methods)
            judge(k, "\n".join(lines) + "\n", "".join(e + "\n" for e in err), code, ids, pinned, jp,
                  rerun=lambda home: (rc, "\n".join(out) + "\n", lambda cls: pairs), tv=tv)
            return k.fails

    # the runner's order: the java-patch entries, then the lean-patch entries (C2-T2c), each `applies, builds`
    base = [f"{i:40s} {detail(i)} (17 s)" for i in ids] + [f"{i:40s} {BUILDS} (23 s)" for i in tv]
    first = harnessed[0]
    na = next(i for i in ids if pinned.get(i) == "not applicable")
    free = next(i for i in ids if i not in pinned)
    halt = stopped[0]
    at = {i: n for n, i in enumerate(ids + tv)}
    lean = tv[0]

    def sub(i, d):
        out = list(base)
        out[at[i]] = f"{i:40s} {d} (17 s)"
        return out

    if run(base, "1") != 0:
        j.fail("the lines the pins give, with exit 1, are not judged clean")
    f2 = "applies, compiles, changed 3 (3 ended by another component: ecj/java/x/Y.error:1: internal-error: ecj: java.lang.IllegalStateException at achates.emit.Flow.x: internal: y)"
    if run(sub(free, f2), "1") != 0:
        j.fail("an F2 note beside a changed part is judged a failure")
    plants = [
        ("a zero exit beside the pinned failures", base, "0", None),
        ("exit 2", base, "2", None),
        ("another entry's harness error", sub(free, "harness error: javac/java/a/B.error:1: internal-failure: javac: a.B#m()V: boom"), "1", None),
        ("another entry's harness error of the pinned form", sub(free, detail(first)), "1", None),
        ("another entry stale", sub(free, "stale: the patch does not apply"), "1", None),
        ("another entry that does not compile", sub(free, "does not compile: x.java:1: error: y"), "1", None),
        ("another entry changing no part", sub(free, NOT_APPLICABLE), "1", None),
        ("an F3 line", sub(free, "harness error: F3: javac/java/a/B.error:1: internal-error: javac: x"), "1", None),
        ("the pinned harness error gone (applies, compiles, changed 1769)", sub(first, "applies, compiles, changed 1769"), "1", None),
        ("the pinned harness error with another message", sub(first, detail(first).replace("the reader failed during a link", "boom")), "1", None),
        ("the pinned harness error as F3", sub(first, "harness error: F3: " + detail(first)[len("harness error: "):]), "1", None),
        ("the pinned harness error on a part of another compiler", sub(first, detail(first).replace("assembler/java", "javac/java", 1)), "1", None),
        ("a pinned not-applicable entry that changes a part", sub(na, "applies, compiles, changed 3"), "1", None),
        ("a pinned not-applicable entry as a harness error", sub(na, "harness error: javac/java/a/B.error:1: internal-failure: javac: a.B#m()V: boom"), "1", None),
        ("an entry missing", base[:at[free]] + base[at[free] + 1:], "1", None),
        ("an entry printed twice", base + [base[at[free]]], "1", None),
        ("a line that is no entry's", base + ["Exception in thread \"main\" java.lang.IllegalStateException: x"], "1", None),
        ("the dump's first line differs from the printed one", base, "1",
         lambda jp, i: open(os.path.join(jp, i, "dump", fill["<part>"] + ".error"), "w").write("internal-failure: assembler: spec.Plant#m(I)I: boom\n")),
        ("the dump holds another internal-failure message", base, "1",
         lambda jp, i: open(os.path.join(jp, i, "dump", "assembler", "java", "spec", "Third.error"), "w").write(
             "internal-failure: assembler: spec.Third#m()V: the reader failed for another reason\n")),
        ("no kept dump", base, "1", lambda jp, i: os.rename(os.path.join(jp, i, "dump"), os.path.join(jp, i, "gone"))),
        # the runner's two streams apart (M5-mutdeep-f2, Б4.3)
        ("no snapshot line on standard error", base, "1", None, ()),
        ("two snapshot lines on standard error", base, "1", None, (snapshot, snapshot)),
        ("the snapshot line on standard output", [snapshot] + base, "1", None, ()),
        # C2-T2c: the lean-patch entries' lines
        ("a lean-patch entry stale", sub(lean, "stale: error: patch failed: lean/AchatesProof/TvCheck/Check.lean:168"), "1", None),
        ("a lean-patch entry that does not compile", sub(lean, "does not compile: error: lean/AchatesProof/TvCheck/Check.lean:171:4: unknown identifier"), "1", None),
        ("a lean-patch entry as a harness error", sub(lean, "harness error: build: exit 2"), "1", None),
        ("a lean-patch entry printed in the java-patch form", sub(lean, "applies, compiles, changed 5"), "1", None),
        ("a lean-patch entry with words after `applies, builds`", sub(lean, BUILDS + ", changed 0"), "1", None),
        ("a lean-patch entry missing", base[:at[lean]] + base[at[lean] + 1:], "1", None),
        ("a lean-patch entry printed twice", base + [base[at[lean]]], "1", None),
        ("a java-patch entry printed as a lean-patch", sub(free, BUILDS), "1", None),
        ("a line of the lean-patch form that is no entry's", base + [f"{'tvcheck-no-such-entry':40s} {BUILDS} (23 s)"], "1", None),
    ]
    # M12-S4, the dump stop: (name, lines, exit, change of the kept scratch, the rerun's exit, output and methods)
    stops = [
        ("the pinned dump stop gone (applies, compiles, changed 9)", sub(halt, "applies, compiles, changed 9"), "1", None, None),
        ("the pinned dump stop as a part's harness error", sub(halt, "harness error: javac/java/a/B.error:1: internal-failure: javac: a.B#m()V: boom"), "1", None, None),
        ("no kept install of the stopped entry", base, "1", lambda jp, i: os.remove(os.path.join(jp, halt, "install", "bin", "achates")) if i == harnessed[0] else None, None),
        ("the stopped dump, run again, exits 0", base, "1", None, (0, stop_out, stop_methods)),
        ("the stopped dump does not abort the pipeline first", base, "1", None, (1, ["Exception in thread \"main\" java.lang.Error: x"] + stop_out[1:], stop_methods)),
        ("the printed tail is not the rerun's last line", base, "1", None, (1, stop_out[:-1] + ["\t... 9 more"], stop_methods)),
        ("the stop's first cause is not the index's", base, "1", None, (1, [stop_out[0], stop_out[1], "Caused by: java.io.IOException: disk"] + stop_out[2:], stop_methods)),
        ("the index stops for another reason than the pinned one", base, "1", None,
         (1, [x.replace("CF2: duplicate method m:(I)V", "CF1: bad magic") for x in stop_out], stop_methods)),
        ("the class named holds the name once", base, "1", None, (1, stop_out, [("m", "(I)V"), ("n", "()V")])),
        ("the class named holds a name and descriptor twice (a true duplicate)", base, "1", None, (1, stop_out, stop_methods + [("m", "(I)V")])),
    ]
    caught = 0
    for name, lines, code, extra, *err in plants:
        if run(lines, code, extra, *err) == 0:
            j.fail(f"plant not caught: {name}")
        else:
            caught += 1
    for name, lines, code, extra, stop in stops:
        if run(lines, code, extra, stop=stop) == 0:
            j.fail(f"plant not caught: {name}")
        else:
            caught += 1
    # C2-T2c, the exit the lines give when only a lean-patch entry fails the check: the judge on the lean-patch lines alone (no
    # java-patch id, no pin), where exit 0 is the clean run and a stale entry asks exit 1
    def tv_alone(lines, code):
        k = Judge(quiet=True)
        judge(k, "\n".join(lines) + "\n", snapshot + "\n", code, [], {}, "/nonexistent", tv=tv)
        return k.fails
    tv_base = [f"{i:40s} {BUILDS} (23 s)" for i in tv]
    tv_stale = [f"{lean:40s} stale: error: patch failed (1 s)"] + tv_base[1:]
    if tv_alone(tv_base, "0") != 0:
        j.fail("the lean-patch lines alone, each `applies, builds`, with exit 0, are not judged clean")
    alone = [("the lean-patch lines alone, clean, with exit 1", tv_base, "1"),
             ("a stale lean-patch entry alone with exit 0", tv_stale, "0")]
    for name, lines, code in alone:
        if tv_alone(lines, code) == 0:
            j.fail(f"plant not caught: {name}")
        else:
            caught += 1
    if tv_alone(tv_stale, "1") != 1:
        j.fail("a stale lean-patch entry alone with exit 1 is not exactly one failure (its line; the exit is the lines')")
    print(f"checkpatches --self-test: the pinned lines with exit 1 clean ({len(tv)} lean-patch lines among them), an F2 note clean; "
          f"{caught} of {len(plants) + len(stops) + len(alone)} plants caught; "
          f"{len(pinned) - (len(harnessed) - real)} pins ({sum(1 for v in pinned.values() if v == 'not applicable')} not applicable, {real} harness error, "
          f"{len(stopped)} dump stop; the harness error's plants on {'a stand-in pin' if real == 0 else 'the pinned entry'}); {j.fails} failure(s)")
    return 1 if j.fails else 0


def main():
    if sys.argv[1] == "--self-test":
        return self_test(sys.argv[2], sys.argv[3])
    if sys.argv[1] == "--lean-patch-ids":
        print("".join(i + "\n" for i in lean_patches(sys.argv[2])), end="")
        return 0
    if len(sys.argv) not in (7, 9) or len(sys.argv) == 9 and sys.argv[7] != "--only":
        print(__doc__.split("usage: ")[1].strip(), file=sys.stderr)
        return 2
    out, err, code, root, setdir, jp = sys.argv[1:7]
    j = Judge()
    ids = java_patches(root)
    tv = lean_patches(root)
    pinned = pins(os.path.join(setdir, "expected", "check-patches.tsv"), j)
    for ident in sorted(set(pinned) - set(ids)):
        j.fail(f"expected/check-patches.tsv: {ident} is no java-patch entry of the catalog")
    if "--only" in sys.argv:  # a scratch driver's restriction: the entries it selected, in catalog order
        only = set(sys.argv[sys.argv.index("--only") + 1].split(","))
        ids = [i for i in ids if i in only]
        tv = [i for i in tv if i in only]
    print(judge(j, open(out, encoding="utf-8", errors="replace").read(), open(err, encoding="utf-8", errors="replace").read(), code, ids,
                pinned, jp, tv=tv))
    return 1 if j.fails else 0


if __name__ == "__main__":
    sys.exit(main())
