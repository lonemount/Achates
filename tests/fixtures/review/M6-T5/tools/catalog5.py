#!/usr/bin/env python3
"""Reviewer judge of docs/notes/kotlin-intrinsics.md for M6-T5 (plan/M6-tasks.md, KI1 to KI3; docs/ir-spec.md L29 as M6-T1a's text
amends it; docs/promise/assumptions.md section 3). Reads the pinned jar's Intrinsics.class with tools/classfile5.py, the note's
table, its evidence files and the reviewer's pins in expected/, and prints one `ok`/`FAIL` line per check. Exit 1 on any FAIL.

  catalog5.py <repo root> <kotlin-stdlib jar> <expected dir>

Checks: 1 the rows are the class file's method table by exact descriptor, once each, with its access; 2 the class column is the
kind the rules give each row (expected/classes.tsv); 3 the standing-condition column follows the kind; 4 the effect column is
what the bytecode does; 5 the seen column is methods.tsv, which is sites.tsv, whose totals are the note's; 6 the note's count
sentences are the table's; 7 the oldest-release column is history.tsv's first jar with the method, with its label; 8 the jar and
class hashes are the note's; 9 SinceKotlin annotations are methods.tsv's and the oldest column names them; 10 the note's census
numbers are the TSVs'; 11 section 2's quotation of L29's M6 row. Since M7-T8 (KI2's edit, 2026-10-24) check 3 holds the task-2
row's cell to KU1's link (expected/ku1-link.txt) and check 5b holds the M7 column, its label sentence and section 10's numbers to
the seven census files under docs/notes/kotlin-intrinsics/m7/ (expected/m7-libs.tsv); tools/m7count5.py recounts those from the
jars where they are."""
import csv
import hashlib
import re
import sys
from collections import Counter, defaultdict
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import classfile5 as cf5  # noqa: E402

fails = 0


def ok(msg):
    print("ok   " + msg)


def fail(msg):
    global fails
    fails += 1
    print("FAIL " + msg)


def check(cond, msg):
    (ok if cond else fail)(msg)
    return bool(cond)


WORDS = {"zero": 0, "one": 1, "two": 2, "three": 3, "four": 4, "five": 5, "six": 6, "seven": 7, "eight": 8, "nine": 9, "ten": 10}


def number(s):
    s = s.replace(",", "")
    return int(s) if s.isdigit() else WORDS[s]


def rows_of(note):
    rows = []
    for line in note.splitlines():
        if line.startswith("| `"):
            cells = [c.strip() for c in line.strip().strip("|").split("|")]
            rows.append(cells)
    return rows


def section(note, n):
    m = re.search(rf"^## {n}\. .*?$(.*?)(?=^## |\Z)", note, re.S | re.M)
    return m.group(1) if m else ""


THROWABLES = {"java/lang/NullPointerException", "kotlin/KotlinNullPointerException", "java/lang/IllegalStateException",
              "java/lang/IllegalArgumentException", "java/lang/AssertionError", "kotlin/UninitializedPropertyAccessException",
              "java/lang/UnsupportedOperationException", "java/lang/ClassNotFoundException"}


def thrown(news):
    return news & THROWABLES


CONDITIONAL = set(range(0x99, 0xa7)) | {0xaa, 0xab, cf5.IFNULL, cf5.IFNONNULL}


def unconditional_throw(m):
    """The method throws on every path: no branch, and either it ends in athrow with no return, or it calls (unconditionally) a
    method of its own class that does (javac writes a `return` after a call of a helper that always throws)."""
    if m.ops & CONDITIONAL:
        return False
    if ATHROW in m.ops and not m.returns:
        return True
    by_key = {x.key: x for x in m.cf.methods}
    for i in m.invokes:
        if i.startswith(m.cf.name + ".") and i[len(m.cf.name) + 1:] in by_key and unconditional_throw(by_key[i[len(m.cf.name) + 1:]]):
            return True
    return False


def always(x):
    return lambda m, news, inv: unconditional_throw(m) and thrown(news) == {x}


def returns_or_npe(m, news, inv):
    return m.null_test and m.returns and thrown(news) == {"java/lang/NullPointerException"}


def null_throws(x):
    return lambda m, news, inv: m.null_test and m.returns and thrown(news) == {x}


ATHROW = cf5.ATHROW
EFFECTS = {
    "Private constructor; calls `Object.<init>`.":
        lambda m, news, inv: (m.access & cf5.ACC_PRIVATE) and not (m.access & cf5.ACC_STATIC) and "java/lang/Object.<init>()V" in m.invokes,
    "Builds text; appends the object through `StringBuilder`.":
        lambda m, news, inv: m.calls("java/lang/StringBuilder", "append") and m.returns and not thrown(news),
    "Returns for non-null; otherwise throws Java NPE.": returns_or_npe,
    "Returns for non-null; otherwise throws Java NPE with caller text.":
        lambda m, news, inv: returns_or_npe(m, news, inv) and any(i.startswith(cf5.INTRINSICS + ".createParameterIsNullExceptionMessage(") for i in inv),
    "Always throws `kotlin.KotlinNullPointerException`.": always("kotlin/KotlinNullPointerException"),
    "Always throws `java.lang.NullPointerException`.": always("java/lang/NullPointerException"),
    "Always throws `kotlin.UninitializedPropertyAccessException`.": always("kotlin/UninitializedPropertyAccessException"),
    "Always throws `java.lang.AssertionError`.": always("java/lang/AssertionError"),
    "Always throws `java.lang.IllegalArgumentException`.": always("java/lang/IllegalArgumentException"),
    "Always throws `java.lang.IllegalStateException`.": always("java/lang/IllegalStateException"),
    "Always throws `java.lang.UnsupportedOperationException`.": always("java/lang/UnsupportedOperationException"),
    "Null throws `IllegalStateException`.": null_throws("java/lang/IllegalStateException"),
    "Null throws `IllegalArgumentException`.": null_throws("java/lang/IllegalArgumentException"),
    "Reads the current thread stack and builds caller text.":
        lambda m, news, inv: m.calls("java/lang/Thread", "currentThread") and m.calls("java/lang/Thread", "getStackTrace")
        and m.calls("java/lang/StringBuilder", "append") and m.returns,
    "Signed comparison returning -1, 0, or 1.":
        lambda m, news, inv: m.returns and {0x02, 0x03, 0x04} <= m.ops and (0x94 in m.ops or m.ops & set(range(0x9f, 0xa5)))
        and not m.invokes and not thrown(news),
    "Null-aware equality; the Object overload can dispatch `equals`.":
        lambda m, news, inv: m.null_test and m.calls("java/lang/Object", "equals") and m.returns,
    "Null-aware primitive floating equality; unboxes wrappers.":
        lambda m, news, inv: m.null_test and m.returns and (m.calls("java/lang/Double", "doubleValue") or m.calls("java/lang/Float", "floatValue"))
        and m.ops & {0x95, 0x96, 0x97, 0x98},
    "Calls the throwing reification helper; never a no-op.":
        lambda m, news, inv: any(i.startswith(cf5.INTRINSICS + ".throwUndefinedForReified(") for i in m.invokes)
        and thrown(news) == {"java/lang/UnsupportedOperationException"},
    "Loads a named class with `Class.forName`; may throw `ClassNotFoundException`.":
        lambda m, news, inv: m.calls("java/lang/Class", "forName") and "java/lang/ClassNotFoundException" in m.exceptions,
    "Reads and replaces the throwable stack trace.":
        lambda m, news, inv: any(i.startswith("java/lang/Throwable.getStackTrace(") for i in inv) and any(i.startswith("java/lang/Throwable.setStackTrace(") for i in inv)
        and m.returns and not thrown(news),
}

LABELS = {"1.0.0": "H0", "1.1.0": "H1", "1.3.60": "H36", "1.4.0": "H4"}


def version_tuple(jar):
    return tuple(int(x) for x in re.search(r"-(\d+\.\d+\.\d+)\.jar$", jar).group(1).split("."))


def m7_census(m7dir, libs, order):
    """Each pinned library's census file (docs/notes/kotlin-intrinsics/m7/intrinsics-<name>.txt): its first line names the jar of
    realworld/libs.toml and its SHA-256, its class count is the pin's, its method lines are the pinned class's 46 methods in its
    class-file order (none `(not declared)`), and its total is their sum. Returns {name: {method: sites}}, None for a file that
    fails."""
    out = {}
    for label, name, version, jar, sha, classes in libs:
        p = m7dir / f"intrinsics-{name}.txt"
        if not p.is_file():
            fail(f"M7 census of {name}: no {p.name}")
            out[name] = None
            continue
        lines = p.read_text().splitlines()
        head = f"# achates eval-corpus: direct call sites of kotlin/jvm/internal/Intrinsics in {name} (realworld/jars/{jar}, SHA-256 {sha})"
        good = check(lines[:1] == [head], f"M7 census of {name}: names realworld/jars/{jar} and libs.toml's SHA-256")
        good &= check(f"# classes: {classes}" in lines, f"M7 census of {name}: {classes} class files")
        try:
            body = lines[lines.index("method\tsites") + 1:]
            rows = [x.split("\t") for x in body if x and not x.startswith("#")]
            counts = {m: int(n) for m, n in rows[:-1]}
            good &= check([m for m, _ in rows[:-1]] == order and rows[-1][0] == "total",
                          f"M7 census of {name}: one line per declared method in class-file order, then the total, nothing else")
            good &= check(int(rows[-1][1]) == sum(counts.values()), f"M7 census of {name}: total {rows[-1][1]} is the sum")
        except (ValueError, IndexError) as e:
            good = check(False, f"M7 census of {name}: unreadable ({e})")
        out[name] = counts if good else None
    return out


def main(root, jar, expected):
    root, expected = Path(root), Path(expected)
    note_path = root / "docs/notes/kotlin-intrinsics.md"
    evidence = root / "docs/notes/kotlin-intrinsics"
    note = note_path.read_text()
    rows = rows_of(note)
    cf, jar_sha = cf5.read_class(jar)
    methods = {m.key: m for m in cf.methods}
    ku1_link = (expected / "ku1-link.txt").read_text().rstrip("\n")
    libs = [line.split("\t") for line in (expected / "m7-libs.tsv").read_text().splitlines() if line and not line.startswith("#")]
    m7 = m7_census(evidence / "m7", libs, [m.key for m in cf.methods])
    kinds = {}
    for line in (expected / "classes.tsv").read_text().splitlines():
        if line and not line.startswith("#"):
            k, v = line.split("\t")
            kinds[k] = v

    print("== 1. the rows are the class file's method table, by exact descriptor, once each, with its access")
    keys = [r[0].strip("`") for r in rows]
    check(len(cf.methods) == 46, f"the pinned class declares {len(cf.methods)} methods (the note says 46)")
    check(len(rows) == len(cf.methods), f"{len(rows)} table rows for {len(cf.methods)} methods")
    check(len(set(keys)) == len(keys), "no descriptor twice")
    missing = set(methods) - set(keys)
    extra = set(keys) - set(methods)
    check(not missing, f"every declared method has a row (missing: {sorted(missing)})")
    check(not extra, f"no row without a declared method (extra: {sorted(extra)})")
    check(set(kinds) == set(methods), "expected/classes.tsv names exactly the declared methods")
    for r in rows:
        check(len(r) == 8 and all(r), f"eight filled columns: {r[0]}")
        k = r[0].strip("`")
        if k in methods:
            check(r[1] == methods[k].access_words, f"access of {k} is `{methods[k].access_words}` (row: `{r[1]}`)")

    print("== 2. the class column is the kind the rules give the row (L29 with M6-T1a's text, KI1, KI3)")
    print("== 3. the standing-condition column follows the kind")
    counts = Counter()
    for r in rows:
        k = r[0].strip("`")
        if k not in kinds:
            continue
        kind, cls, cond = kinds[k], r[4], r[5]
        counts[kind] += 1
        if kind == "modeled":
            check(cls.startswith("modeled") and "`check.nonnull`" in cls and "L29" in cls, f"{k}: modeled by L29 (`{cls}`)")
            check(re.search(r"\b1\b", cond) and re.search(r"\b2\b", cond) and "rejected" not in cond,
                  f"{k}: relies on standing conditions 1 and 2 (`{cond}`)")
        elif kind == "text-adopted":
            check("`check.nonnull`" in cls and "M6-T1a" in cls and not cls.startswith("rejected"),
                  f"{k}: records M6-T1a's text's outcome, `check.nonnull` adopted by its L29 (KI3), not a rejected row (`{cls}`)")
            check("none (rejected)" != cond, f"{k}: the standing-condition cell is not a rejected row's (`{cond}`)")
        elif kind == "task2":
            check("task 2" in cls and "KU1" in cls and "rejected" not in cls, f"{k}: task 2's K row, classified by nothing here (`{cls}`)")
            # M7-T8: KU1's K row is linked since Merge M6-T2f (check 2 lifts compareII as the row; run.sh check 6 holds the commit);
            # the cell is standing conditions 1 and 2 with that record, word for word
            check(cond == ku1_link, f"{k}: the standing-condition cell is KU1's linked K row's, `{ku1_link}` (`{cond}`)")
        elif kind == "rejected":
            check(cls == "rejected (`UNKNOWN_EXTERNAL`, R)", f"{k}: an ordinary call refused with UNKNOWN_EXTERNAL (`{cls}`)")
            check(cond == "none (rejected)", f"{k}: standing condition none (rejected) (`{cond}`)")
        else:
            fail(f"{k}: unknown kind {kind} in expected/classes.tsv")

    print("== 4. the effect column is what the pinned bytecode does")
    for r in rows:
        k = r[0].strip("`")
        if k not in methods:
            continue
        m = methods[k]
        news, inv = cf5.closure(cf, m)
        pred = EFFECTS.get(r[7])
        if pred is None:
            fail(f"{k}: the effect text has no predicate in catalog5.py (reword it there after reading the bytecode): `{r[7]}`")
        else:
            check(bool(pred(m, news, inv)), f"{k}: `{r[7]}` (new: {sorted(thrown(news)) or '-'}; returns {m.returns}; null test {m.null_test})")

    print("== 5. the seen column is methods.tsv, which is sites.tsv; the totals are the note's")
    with (evidence / "methods.tsv").open() as f:
        census = {r["method"]: r for r in csv.DictReader(f, delimiter="\t")}
    with (evidence / "sites.tsv").open() as f:
        sites = list(csv.DictReader(f, delimiter="\t"))
    check(set(census) == set(methods), "methods.tsv has exactly the declared methods")
    sums = defaultdict(Counter)
    for s in sites:
        sums[s["callee"]][s["compiler"]] += 1
    for k, c in census.items():
        for comp in ("kotlinc", "javac", "ecj", "assembler"):
            check(int(c[comp]) == sums[k][comp], f"methods.tsv {comp}={c[comp]} for {k} is sites.tsv's {sums[k][comp]}")
        check(int(c["total"]) == sum(int(c[x]) for x in ("kotlinc", "javac", "ecj", "assembler")), f"methods.tsv total of {k}")
    for r in rows:
        k = r[0].strip("`")
        if k not in census:
            continue
        c = census[k]
        parts = [f"{lab}={c[comp]}" for comp, lab in (("kotlinc", "K"), ("javac", "J"), ("ecj", "E"), ("assembler", "A")) if int(c[comp])]
        want = ", ".join(parts) or "none on record"
        check(r[2] == want, f"seen column of {k} is `{want}` (row: `{r[2]}`)")
    check(len(sites) == 1305, f"sites.tsv has {len(sites)} sites (the note: 1,305)")
    absent = {s["callee"] for s in sites} - set(methods)
    check(absent == {"checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)Z"}, f"the one descriptor absent from the class: {sorted(absent)}")
    check(sum(1 for s in sites if s["callee"] in methods) == 1304, "1,304 sites name a declared descriptor")
    by_comp = Counter(s["compiler"] for s in sites)
    check(by_comp == Counter({"kotlinc": 1297, "assembler": 8}), f"sites by compiler {dict(by_comp)} (the note: 1,297 kotlinc, eight assembler)")
    kot = {s["callee"] for s in sites if s["compiler"] == "kotlinc"}
    check(len(kot) == 5 and kot <= set(methods), f"five descriptors in kotlinc output, all declared: {sorted(kot)}")

    print("== 5b. the M7 column, its label sentence and section 10's numbers are the seven census files' (expected/m7-libs.tsv)")
    by = {lib: c for lib, c in m7.items() if c is not None}
    check(len(by) == len(libs) == 7, f"{len(by)} of the {len(libs)} pinned libraries have a census file that reads (seven)")
    lab = defaultdict(list)
    for label, name, version, *_ in libs:
        lab[label].append((name, version))
    want_sentence = (f"`C` is {lab['C'][0][0]} {lab['C'][0][1]}, `D` is {lab['D'][0][0]} {lab['D'][0][1]}; `J5=0` means zero in each of "
                     + ", ".join(f"{n} {v}" for n, v in lab["J5"][:-1]) + f" and {lab['J5'][-1][0]} {lab['J5'][-1][1]}. "
                     + "`0 (all seven)` is an observed zero in every library.")
    check(len(lab["C"]) == len(lab["D"]) == 1 and len(lab["J5"]) == 5 and want_sentence in section(note, 2),
          f"section 2 defines the M7 column's labels from the pinned libraries: `{want_sentence}`")
    if len(by) == 7:
        name_of = {label: [x[1] for x in libs if x[0] == label] for label in ("C", "D", "J5")}
        for r in rows:
            k = r[0].strip("`")
            if k not in methods:
                continue
            c, d = by[name_of["C"][0]][k], by[name_of["D"][0]][k]
            j = [by[n][k] for n in name_of["J5"]]
            if c == d == 0 and not any(j):
                want = "0 (all seven)"
            elif not any(j):
                want = f"C={c}, D={d}; J5=0"
            else:
                want = f"(no cell: the labels give none for a Java library's {j} sites)"
            check(r[3] == want, f"M7 column of {k} is `{want}` (row: `{r[3]}`)")
        s10 = section(note, 10)
        tot = {n: sum(by[n].values()) for n in by}
        allc = Counter()
        for n in by:
            allc.update(by[n])
        total = sum(tot.values())
        modeled = sum(allc[k] for k, v in kinds.items() if v == "modeled")
        adopted = modeled + sum(allc[k] for k, v in kinds.items() if v == "text-adopted")
        rest = total - adopted
        reif = sum(allc[k] for k in allc if k.startswith(("reifiedOperationMarker(", "needClassReification(")))
        named = [allc["areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z"], allc["compare(II)I"], allc["compare(JJ)I"],
                 allc["throwUninitializedPropertyAccessException(Ljava/lang/String;)V"], reif]
        word = {v: w for w, v in WORDS.items()}
        nz = sum(1 for v in allc.values() if v)
        want10 = (f"There are **{total:,} sites**: **{tot[name_of['C'][0]]:,}** in {name_of['C'][0]} and **{tot[name_of['D'][0]]:,}** in "
                  f"{name_of['D'][0]}; each of the five Java libraries has zero. {word.get(nz, str(nz)).capitalize()} descriptors occur. "
                  f"The three originally modeled checks account for {modeled:,} sites ({100 * modeled / total:.1f}%); including the "
                  f"two-argument `checkNotNull` adopted by M6-T1a gives {adopted:,} ({100 * adopted / total:.1f}%). The remaining "
                  f"{rest:,} sites include {named[0]} Object `areEqual`, {named[1]} `compare(II)I`, {named[2]} `compare(JJ)I`, "
                  f"{named[3]} uninitialized-property throw and {named[4]} reification helpers.")
        check(not any(tot[n] for n in name_of["J5"]) and want10 in s10, f"section 10's numbers are the census files': `{want10[:160]}...`")
        check(sum(named) == rest, f"section 10's list of the remaining sites covers them all ({sum(named)} of {rest})")
        check(f"`{ku1_link.split('(`')[-1].rstrip(')')}" in s10 and "Merge M6-T2f" in s10,
              "section 10 records KU1's activation by Merge M6-T2f with expected/ku1-link.txt's commit")

    print("== 6. the note's count sentences are the table's")
    by_cls = Counter("modeled" if r[4].startswith("modeled") else "task2" if "task 2" in r[4] else "rejected" if r[4].startswith("rejected") else "other" for r in rows)
    s2 = section(note, 2)
    m = re.search(r"the counts are (\S+) modeled, (\S+) additional no-ops, (\S+) rejected and (\S+) owned by task 2", s2)
    if m:
        got = [number(x) for x in m.groups()]
        check(got[0] == by_cls["modeled"], f"section 2 says {got[0]} modeled; the table has {by_cls['modeled']}")
        check(got[2] == by_cls["rejected"], f"section 2 says {got[2]} rejected; the table has {by_cls['rejected']} rows that start with `rejected`")
        check(got[3] == by_cls["task2"], f"section 2 says {got[3]} owned by task 2; the table has {by_cls['task2']}")
        check(got[0] + got[1] + got[2] + got[3] + by_cls["other"] == len(rows),
              f"section 2's counts ({got}) and the {by_cls['other']} rows of another kind sum to {len(rows)}")
    else:
        fail("section 2 has no count sentence of the form `the counts are N modeled, N additional no-ops, N rejected and N owned by task 2`")
    s8 = section(note, 8)
    m = re.search(r"the current table has (\S+) rejected rows", s8)
    if m:
        check(number(m.group(1)) == by_cls["rejected"], f"section 8 says the current table has {m.group(1)} rejected rows; it has {by_cls['rejected']}")
    else:
        fail("section 8 has no sentence `the current table has N rejected rows`")
    check(by_cls["other"] == counts.get("text-adopted", 0), f"{by_cls['other']} row(s) of a kind other than modeled/rejected/task 2: the text-adopted one(s)")

    print("== 7. the oldest-release column is history.tsv's first jar with the method, labelled as section 4 defines")
    with (evidence / "history.tsv").open() as f:
        history = list(csv.DictReader(f, delimiter="\t"))
    first = {}
    for h in sorted(history, key=lambda h: version_tuple(h["jar"])):
        first.setdefault(h["method"], h["jar"])
    for r in rows:
        k = r[0].strip("`")
        if k not in first:
            fail(f"{k}: in no inspected historical jar")
            continue
        v = ".".join(str(x) for x in version_tuple(first[k]))
        check(r[6].startswith(v + " "), f"oldest of {k} is {v} ({first[k]}); row: `{r[6]}`")
        check(f"({LABELS.get(v, '?')};" in r[6], f"oldest of {k} carries the label {LABELS.get(v, '?')}")
    check(Counter(h["jar"] for h in history) == Counter({"kotlin-runtime-1.0.0.jar": 36, "kotlin-runtime-1.0.7.jar": 36, "kotlin-stdlib-1.1.0.jar": 42,
          "kotlin-stdlib-1.3.50.jar": 42, "kotlin-stdlib-1.3.60.jar": 44, "kotlin-stdlib-1.3.61.jar": 44, "kotlin-stdlib-1.3.70.jar": 44,
          "kotlin-stdlib-1.3.72.jar": 44, "kotlin-stdlib-1.4.0.jar": 46}), "history.tsv's method counts per jar are section 4's (36, 36, 42, 42, 44, 44, 44, 44, 46)")
    h4 = {h["method"] for h in history if h["jar"] == "kotlin-stdlib-1.4.0.jar"}
    check(h4 == set(methods), "the 1.4.0 method table is the pinned one")

    print("== 7b. section 4's behaviour sentences are the historical jars' facts (expected/history5.txt, tools/history5.py)")
    s4 = section(note, 4)
    # F2 (round 1): in 1.3.60 through 1.3.72 all three pinned-name checks throw java.lang.NullPointerException (1.3.60's source:
    # `throw sanitizeStackTrace(new NullPointerException(paramName))`); only the legacy names keep IllegalStateException and
    # IllegalArgumentException. The note said the expression and parameter checks "still use the older exception classes" there.
    check(not re.search(r"expression and parameter checks still use the older exception classes", s4),
          "section 4 does not say that the expression and parameter checks still use the older exception classes in 1.3.60/1.3.72")
    sentences = re.split(r"(?<=[.;])\s+", s4)
    check(any("1.3.60" in x and "NullPointerException" in x and ("checkNotNullParameter" in x or "three" in x) for x in sentences),
          "section 4 says that from 1.3.60 the pinned-name checks (checkNotNullParameter among them) throw java.lang.NullPointerException")
    check(any(("1.0.0" in x or "H0" in x) and "IllegalArgumentException" in x and "checkNotNullParameter" in x for x in sentences),
          "section 4 says that H0's checkNotNullParameter throws IllegalArgumentException")
    pin = (expected / "history5.txt").read_text()
    for jar, want in (("kotlin-stdlib-1.3.60.jar", "checkNotNullParameter=NullPointerException"), ("kotlin-stdlib-1.3.72.jar", "checkNotNullParameter=NullPointerException"),
                      ("kotlin-runtime-1.0.0.jar", "checkNotNullParameter=IllegalArgumentException"), ("kotlin-stdlib-1.3.50.jar", "checkNotNullParameter=IllegalArgumentException")):
        check(any(line.startswith(jar) and want in line for line in pin.splitlines()), f"the reviewer's pin of the jars says {jar} {want}")

    print("== 8. the jar and class hashes are the note's")
    check(f"`{jar_sha}`" in note, f"jar sha256 {jar_sha} is in the note")
    check(f"`{cf.sha256}`" in note, f"class sha256 {cf.sha256} is in the note")
    check(f"class kotlin/jvm/internal/Intrinsics sha256={cf.sha256}" in (evidence / "census.txt").read_text(), "census.txt has the class hash")

    print("== 9. SinceKotlin annotations are methods.tsv's, and the oldest column names them")
    for k, m in methods.items():
        since = m.since_kotlin() or "none"
        check(census[k]["SinceKotlin"] == since, f"SinceKotlin of {k} is {since} (methods.tsv: {census[k]['SinceKotlin']})")
    for r in rows:
        k = r[0].strip("`")
        since = methods[k].since_kotlin() if k in methods else None
        if since:
            check(f'"{since}"' in r[6], f"oldest column of {k} names its annotation \"{since}\": `{r[6]}`")
        else:
            check("annotated" not in r[6] and "SinceKotlin" not in r[6], f"oldest column of {k} claims no annotation")

    print("== 10. the note's census numbers are the TSVs'")
    inv_text = (evidence / "fixture-inventory.tsv").read_text()
    inv = [line.split("\t") for line in inv_text.splitlines() if line]      # no header: `<relative class file>\t<sha256>`
    comp = Counter(i[0].split("/")[0] for i in inv)
    check(len(inv) == 3138, f"fixture-inventory.tsv lists {len(inv)} class files (the note: 3,138)")
    check(all(len(i) == 2 and i[0].endswith(".class") and re.fullmatch(r"[0-9a-f]{64}", i[1]) for i in inv), "every inventory line is a class file and a sha256")
    check(f"fixture_inventory_sha256={hashlib.sha256(inv_text.encode()).hexdigest()}" in (evidence / "census.txt").read_text(), "census.txt's inventory hash is the file's")
    check(comp.get("kotlinc") == 733 and comp.get("javac") == 1134 and comp.get("ecj") == 1072 and comp.get("assembler") == 199,
          f"class files by compiler {dict(comp)} (the note: 733 kotlinc, 1,134 javac, 1,072 ECJ, 199 assembler)")
    s1 = section(note, 1)
    m = re.search(r"\*\*(\S+) class files\*\*: (\S+) kotlinc, (\S+) javac, (\S+) ECJ, (\S+) assembler", s1)
    if m:
        got = [number(x) for x in m.groups()]
        check(got == [len(inv), comp.get("kotlinc", 0), comp.get("javac", 0), comp.get("ecj", 0), comp.get("assembler", 0)],
              f"section 1's class-file counts {got} are the inventory's")
    else:
        fail("section 1 has no sentence `**N class files**: N kotlinc, N javac, N ECJ, N assembler`")
    m = re.search(r"\*\*(\S+) direct invocation sites\*\*[^:]*: (\S+) kotlinc, (\S+) assembler", s1)
    if m:
        got = [number(x) for x in m.groups()]
        check(got == [len(sites), by_comp.get("kotlinc", 0), by_comp.get("assembler", 0)], f"section 1's site counts {got} are sites.tsv's")
    else:
        fail("section 1 has no sentence `**N direct invocation sites** ...: N kotlinc, N assembler`")
    m = re.search(r"table counts sum to \*\*(\S+)\*\*", section(note, 3))
    check(bool(m) and number(m.group(1)) == sum(1 for x in sites if x["callee"] in methods), "section 3's sum of the declared descriptors' counts is sites.tsv's")

    print("== 11. section 2's quotation of L29's M6 row is the text's sentence (expected/l29-m6.txt, from branch M6-T1a), and section 5 records the outcome")
    # Round 2: the catalog quotes M6-T1a's L29 row inside quotation marks. The words outside citation parentheticals must be the
    # text's, in order; a citation parenthetical may be shortened (the catalog drops the file path from "(the catalog on branch
    # `M6-T5`, `docs/notes/kotlin-intrinsics.md`)"), which is noted, not a finding.
    pin_l29 = (expected / "l29-m6.txt").read_text().strip()
    m = re.search(r'says: "(M6 adds one exact row:.*?)"\s*(?:\(|The pinned bytecode|$)', s2, re.S)
    if m:
        def words(x):
            x = re.sub(r"\*\*", "", x)
            x = re.sub(r"\([^()]*\)", "()", x)
            return re.sub(r"\s+", " ", x).strip()
        check(words(m.group(1)) == words(pin_l29), f"section 2's quotation of L29's M6 row is the text's, word for word outside its citation parentheticals")
        qp = re.findall(r"\(([^()]*)\)", m.group(1)); pp = re.findall(r"\(([^()]*)\)", pin_l29)
        check(len(qp) == len(pp) and all(p.startswith(q.rstrip(", ")) for q, p in zip(qp, pp)),
              f"each parenthetical of the quotation is the text's or an initial part of it: {qp} vs {pp}")
    else:
        fail("section 2 does not quote L29's M6 row (`says: \"M6 adds one exact row: ...\"`)")
    s5 = section(note, 5)
    check("stays rejected" not in s5 and "possible **text proposal**" not in s5, "section 5 no longer calls the adopted row a possible proposal that stays rejected")
    check("M6-T1c lifts it" in s5 and "`check.nonnull`" in s5 and "adopts" in s5, "section 5 records that the text adopted the row as `check.nonnull` and that M6-T1c lifts it")
    check("No other row was proposed" in s5 or "adopts no other" in s5, "section 5 says no other row was proposed or adopted")
    print(f"catalog5: {fails} FAIL")
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main(*sys.argv[1:4]))
