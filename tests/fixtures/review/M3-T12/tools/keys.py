#!/usr/bin/env python3
"""Reads a Gradle log written with -Dorg.gradle.caching.debug=true --info --max-workers=1 and the init script
tools/dump.gradle, and judges the cache keys of the test tasks of frontend/{emit,lift,structure} (the M3-T12 review).

  keys.py check --root <repo> --log <log> --roots expected/roots.tsv --properties expected/properties.tsv --filter <name>
      Judges one probe (every task of roots.tsv was run with `--tests <name>`, a class that does not exist: the key is
      computed and printed, no test runs, nothing is stored). Prints `KEY <task> <key>` for every task, then `FAIL ...`
      lines; exit 1 when any.
  keys.py keys --log <log> --roots expected/roots.tsv [--filter <name>]
      Prints the `KEY <task> <key>` lines and judges only that every task printed a key and, with --filter, that the probe
      ended as a filtered probe (item 4 below: one "No tests found" per task, nothing stored for a task of roots.tsv; so a
      perturbation probe ran no test either).
  keys.py compare <before> <after> <root>...
      <before> and <after> are files of KEY lines. Every task of roots.tsv that declares one of the given roots must have
      a different key in <after>; every other task the same key. Exit 1 when not.

What `check` judges, per task:
  1. the unnamed file properties `$1`, `$2`, ... (the build file's inputs.file/dir/files) are exactly the roots of
     roots.tsv: for each root, one property whose normalized paths are the root's files (a directory: every regular file
     under it by its path relative to the directory; a file: its name), every one RELATIVE_PATH, none left over; no file
     property of the task is ABSOLUTE_PATH (a path of the checkout in the key would make every worktree miss);
  2. `jvmArgumentProviders.$k` appears as many times as properties.tsv says (the PathProperties instances), and the
     fingerprint of each is the same value in every task (the class, not its arguments);
  3. the test JVM's arguments (the ACHATES-REVIEW lines): `-D<name>=<root>/<path>` for every `path` row of properties.tsv,
     no other -Dachates.* argument but the `flag` rows, and the task's systemProperties are exactly the `flag` rows (a path
     never travels as a system property); for an `environment` row (since M5-T1-f1: M5-T8-f1's record directory, a harness
     setting that L38.4 sends by an ACHATES_ variable, never by a JVM argument) the task's environment has
     `<name>=<root>/<path>`, the location is one of the task's declared output files, and no JVM argument names it; for a
     `source` row (since the census of the crash form, 2026-10-12: the directory a census test parses) the same, with the
     location one of the task's declared roots (the worker's environment inherits the daemon's: only named variables are judged);
  4. the probe ended as expected: one "No tests found" per task, no "Stored cache entry" for a task of roots.tsv.
"""
import os
import re
import sys

APPEND_FILES = re.compile(r"Appending input file fingerprints for '([^']*)' to build cache key: ([0-9a-f]+) - ([A-Z_]+)\{(.*)\}\s*$")
APPEND_VALUE = re.compile(r"Appending input value fingerprint for '([^']*)' to build cache key: ([0-9a-f]+)\s*$")
KEY_LINE = re.compile(r"Build cache key for task '([^']+)' is ([0-9a-f]+)")
ENTRY = re.compile(r"(?:^|, )(.+?)='([^']*)' / ([0-9A-Za-z_]+)(?=, |$)")
TASK_HEADER = re.compile(r"^> Task (\S+)")
DUMP = re.compile(r"^ACHATES-REVIEW (\S+) (systemProperties|jvmArg|output|environment) (.*)$")
NO_TESTS = re.compile(r"No tests found for given includes: \[([^\]]*)\]")
STORED = re.compile(r"Stored cache entry for task '([^']+)'")


def read_tsv(path):
    rows = []
    with open(path, encoding="utf-8") as f:
        for line in f:
            line = line.rstrip("\n")
            if not line or line.startswith("#"):
                continue
            rows.append(line.split("\t"))
    return rows


def parse_log(path):
    """tasks: name -> {'key', 'files': {prop: (norm, [(abs, normpath, hash)])}, 'values': {prop: hash}}; dump; events."""
    tasks = {}
    pending_files, pending_values = {}, {}
    dump = {}
    no_tests, stored = [], []
    with open(path, encoding="utf-8", errors="replace") as f:
        for line in f:
            line = line.rstrip("\n")
            if TASK_HEADER.match(line):
                pending_files, pending_values = {}, {}
                continue
            m = APPEND_FILES.search(line)
            if m:
                entries = [(e.group(1), e.group(2), e.group(3)) for e in ENTRY.finditer(m.group(4))]
                pending_files[m.group(1)] = (m.group(3), entries)
                continue
            m = APPEND_VALUE.search(line)
            if m:
                pending_values[m.group(1)] = m.group(2)
                continue
            m = KEY_LINE.search(line)
            if m:
                tasks[m.group(1)] = {"key": m.group(2), "files": pending_files, "values": pending_values}
                pending_files, pending_values = {}, {}
                continue
            m = DUMP.match(line)
            if m:
                d = dump.setdefault(m.group(1), {"systemProperties": None, "jvmArgs": [], "outputs": [], "environment": {}})
                if m.group(2) == "systemProperties":
                    d["systemProperties"] = m.group(3)
                elif m.group(2) == "output":
                    d["outputs"].append(m.group(3))
                elif m.group(2) == "environment":
                    k, _, v = m.group(3).partition("=")
                    d["environment"][k] = v
                else:
                    d["jvmArgs"].append(m.group(3))
                continue
            m = NO_TESTS.search(line)
            if m:
                no_tests.append(m.group(1))
                continue
            m = STORED.search(line)
            if m:
                stored.append(m.group(1))
    return tasks, dump, no_tests, stored


def files_under(root, rel):
    """The expected normalized paths of a declared root: rel ending in '/' is a directory."""
    p = os.path.join(root, rel.rstrip("/"))
    if rel.endswith("/"):
        out = set()
        for dirpath, dirnames, filenames in os.walk(p):
            dirnames.sort()
            for name in filenames:
                full = os.path.join(dirpath, name)
                if os.path.isfile(full):
                    out.add(os.path.relpath(full, p).replace(os.sep, "/"))
        return frozenset(out)
    return frozenset([os.path.basename(p)])


def parse_sysprops(text):
    """The Groovy rendering of a sorted map: `[:]` or `[a:b, c:d]`."""
    text = text.strip()
    if text == "[:]":
        return {}
    assert text.startswith("[") and text.endswith("]"), text
    out = {}
    for part in text[1:-1].split(", "):
        k, _, v = part.partition(":")
        out[k] = v
    return out


def check(args):
    opts = dict(zip(args[::2], args[1::2]))
    root = os.path.abspath(opts["--root"])
    tasks, dump, no_tests, stored = parse_log(opts["--log"])
    roots = read_tsv(opts["--roots"])
    props = read_tsv(opts["--properties"])
    filt = opts["--filter"]
    fails = []
    by_task = {}
    for task, rel in roots:
        by_task.setdefault(task, []).append(rel)
    provider_hashes = set()
    for task in sorted(by_task):
        info = tasks.get(task)
        if info is None:
            fails.append(f"{task}: no build cache key in the log")
            continue
        print(f"KEY {task} {info['key']}")
        # 1. the unnamed file properties are the declared roots, RELATIVE_PATH; nothing is ABSOLUTE_PATH
        expected = {rel: files_under(root, rel) for rel in by_task[task]}
        unmatched = dict(expected)
        for prop, (norm, entries) in sorted(info["files"].items()):
            if norm == "ABSOLUTE_PATH":
                fails.append(f"{task}: file property {prop} is ABSOLUTE_PATH")
            if not prop.startswith("$"):
                continue
            if norm != "RELATIVE_PATH":
                fails.append(f"{task}: {prop} is {norm}, not RELATIVE_PATH")
            got = frozenset(e[1] for e in entries if re.fullmatch(r"[0-9a-f]{32}", e[2]))
            hit = [rel for rel, files in unmatched.items() if files == got]
            if not hit:
                sample = sorted(got)[:3]
                fails.append(f"{task}: {prop} ({len(got)} files, e.g. {sample}) matches no declared root left: {sorted(unmatched)}")
                continue
            del unmatched[hit[0]]
            for abs_path, normpath, _ in entries:
                if normpath.startswith("/") or root in normpath:
                    fails.append(f"{task}: {prop} has a path of the checkout in the key: {normpath}")
                if not os.path.abspath(abs_path).startswith(root + os.sep):
                    fails.append(f"{task}: {prop} reads outside the checkout: {abs_path}")
        for rel in unmatched:
            fails.append(f"{task}: the declared root {rel} ({len(expected[rel])} files) has no file property in the key")
        # 2. the providers
        providers = sorted(p for p in info["values"] if p.startswith("jvmArgumentProviders."))
        want = [r for r in props if r[0] == task and r[1] == "providers"]
        want_n = int(want[0][3]) if want else 0
        if len(providers) != want_n:
            fails.append(f"{task}: {len(providers)} jvmArgumentProviders entries ({providers}), expected {want_n}")
        for p in providers:
            provider_hashes.add(info["values"][p])
        # 3. the JVM's arguments and system properties
        d = dump.get(task)
        if d is None or d["systemProperties"] is None:
            fails.append(f"{task}: no ACHATES-REVIEW dump (tools/dump.gradle not applied?)")
            continue
        sysprops = parse_sysprops(d["systemProperties"])
        flags = {r[2]: r[3] for r in props if r[0] == task and r[1] == "flag"}
        if sysprops != flags:
            fails.append(f"{task}: systemProperties {sysprops}, expected {flags}")
        for name, value in sysprops.items():
            if "/" in value or os.sep in value:
                fails.append(f"{task}: system property {name} carries a path ({value}): it is in the key")
        jvm = {}
        for a in d["jvmArgs"]:
            name, _, value = a[2:].partition("=")
            jvm[name] = value
        paths = {r[2]: r[3] for r in props if r[0] == task and r[1] == "path"}
        outputs = {os.path.normpath(o) for o in d["outputs"]}
        for name, rel in ((r[2], r[3]) for r in props if r[0] == task and r[1] == "environment"):
            want_value = os.path.normpath(os.path.join(root, rel))
            got = d["environment"].get(name)
            if got is None:
                fails.append(f"{task}: the test JVM's environment has no {name}")
            elif os.path.normpath(got) != want_value:
                fails.append(f"{task}: {name}={got} in the test JVM's environment, expected {want_value}")
            if want_value not in outputs:
                fails.append(f"{task}: the location {want_value} ({name}) is not a declared output of the task")
            for a in d["jvmArgs"]:
                if want_value in a or name in a:
                    fails.append(f"{task}: the JVM argument {a} carries the harness setting {name} (L38.4: an ACHATES_ variable, never a JVM argument)")
        # a `source` row (since the census of the crash form, 2026-10-12): the directory the census test parses, passed by the
        # environment and declared as one of the task's roots, so it is in the key by content and relative path, never by location
        for name, rel in ((r[2], r[3]) for r in props if r[0] == task and r[1] == "source"):
            want_value = os.path.normpath(os.path.join(root, rel))
            got = d["environment"].get(name)
            if got is None:
                fails.append(f"{task}: the test JVM's environment has no {name}")
            elif os.path.normpath(got) != want_value:
                fails.append(f"{task}: {name}={got} in the test JVM's environment, expected {want_value}")
            if rel.rstrip("/") + "/" not in by_task[task]:
                fails.append(f"{task}: the location {rel} ({name}) is not a declared root of the task (roots.tsv)")
            for a in d["jvmArgs"]:
                if want_value in a or name in a:
                    fails.append(f"{task}: the JVM argument {a} carries the setting {name}: it travels by the environment")
        for name, rel in paths.items():
            want_value = os.path.normpath(os.path.join(root, rel))
            if name not in jvm:
                fails.append(f"{task}: the test JVM gets no -D{name}")
            elif os.path.normpath(jvm[name]) != want_value:
                fails.append(f"{task}: -D{name}={jvm[name]}, expected {want_value}")
        for name in jvm:
            if name not in paths and name not in flags:
                fails.append(f"{task}: the test JVM gets -D{name}={jvm[name]}, which neither properties.tsv row names")
    if len(provider_hashes) > 1:
        fails.append(f"the jvmArgumentProviders fingerprints differ between tasks ({sorted(provider_hashes)}): an argument is in a key")
    # 4. the probe's end
    fails.extend(probe_end(by_task, no_tests, stored, filt))
    for f in fails:
        print("FAIL " + f)
    return 1 if fails else 0


def probe_end(by_task, no_tests, stored, filt):
    """Item 4: one "No tests found" for the filter per task of roots.tsv, and no cache entry stored for one of them."""
    fails = []
    n = len(by_task)
    bad_filter = [f for f in no_tests if f != filt]
    if len(no_tests) != n or bad_filter:
        fails.append(f"{len(no_tests)} 'No tests found' lines for filter {no_tests}, expected {n} of {filt}")
    for t in stored:
        if t in by_task:
            fails.append(f"{t}: a cache entry was stored by the probe (a filtered run must store nothing)")
    return fails


def keys(args):
    opts = dict(zip(args[::2], args[1::2]))
    tasks, _, no_tests, stored = parse_log(opts["--log"])
    by_task = {r[0]: True for r in read_tsv(opts["--roots"])}
    rc = 0
    for t in sorted(by_task):
        if t in tasks:
            print(f"KEY {t} {tasks[t]['key']}")
        else:
            print(f"FAIL {t}: no build cache key in the log")
            rc = 1
    if "--filter" in opts:
        for f in probe_end(by_task, no_tests, stored, opts["--filter"]):
            print("FAIL " + f)
            rc = 1
    return rc


def read_keys(path):
    out = {}
    with open(path, encoding="utf-8") as f:
        for line in f:
            parts = line.split()
            if len(parts) == 3 and parts[0] == "KEY":
                out[parts[1]] = parts[2]
    return out


def compare(args):
    before, after, roots_file, changed_roots = read_keys(args[0]), read_keys(args[1]), args[2], args[3:]
    roots = read_tsv(roots_file)
    must_change = {t for t, rel in roots if rel in changed_roots}
    rc = 0
    for task in sorted({r[0] for r in roots}):
        b, a = before.get(task), after.get(task)
        if b is None or a is None:
            print(f"FAIL {task}: key missing ({b}, {a})")
            rc = 1
        elif task in must_change and a == b:
            print(f"FAIL {task}: the key did not change ({a}) after a change under {changed_roots}")
            rc = 1
        elif task not in must_change and a != b:
            print(f"FAIL {task}: the key changed ({b} -> {a}) after a change under {changed_roots}, which it does not declare")
            rc = 1
    return rc


if __name__ == "__main__":
    cmd = sys.argv[1] if len(sys.argv) > 1 else ""
    if cmd == "check":
        sys.exit(check(sys.argv[2:]))
    if cmd == "keys":
        sys.exit(keys(sys.argv[2:]))
    if cmd == "compare":
        sys.exit(compare(sys.argv[2:]))
    print(__doc__)
    sys.exit(2)
