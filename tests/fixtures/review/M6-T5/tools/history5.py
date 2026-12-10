#!/usr/bin/env python3
"""Reviewer probe of docs/notes/kotlin-intrinsics.md section 4 (M6-T5): the historical jars that history-sources.tsv names, read
with tools/classfile5.py, against history.tsv and the section's sentences. With --online the jars are downloaded from the URLs of
history-sources.tsv into <dir> (never in the gate: run.sh runs this only when <dir> already holds every jar). Prints ok/FAIL lines
and a summary that expected/history5.txt pins; exit 1 on any FAIL.

  history5.py <repo root> <dir> [--online]
"""
import csv
import hashlib
import sys
import urllib.request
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


def thrown(news):
    return {n.rsplit("/", 1)[1] for n in news if n.endswith("Exception") or n.endswith("Error")}


def main(root, d, online=False):
    root, d = Path(root), Path(d)
    ev = root / "docs/notes/kotlin-intrinsics"
    with (ev / "history-sources.tsv").open() as f:
        sources = list(csv.DictReader(f, delimiter="\t"))
    with (ev / "history.tsv").open() as f:
        history = list(csv.DictReader(f, delimiter="\t"))
    d.mkdir(parents=True, exist_ok=True)
    for s in sources:
        p = d / s["artifact"]
        if not p.exists():
            if not online:
                print(f"skip {s['artifact']} is not in {d} (run with --online to download it)")
                return 0
            print(f"download {s['url']}")
            urllib.request.urlretrieve(s["url"], p)
    print("== 1. every artifact's SHA256 is history-sources.tsv's")
    for s in sources:
        got = hashlib.sha256((d / s["artifact"]).read_bytes()).hexdigest()
        check(got == s["sha256"], f"{s['artifact']}: {got}")
    print("== 2. each inspected jar's Intrinsics method table is history.tsv's (access, SinceKotlin, class hash)")
    tables = {}
    for jar in sorted({h["jar"] for h in history}):
        cf, jar_sha = cf5.read_class(d / jar)
        check(cf is not None, f"{jar} has {cf5.INTRINSICS}.class")
        if cf is None:
            continue
        tables[jar] = cf
        rows = {h["method"]: h for h in history if h["jar"] == jar}
        mine = {m.key: m for m in cf.methods}
        check(set(rows) == set(mine), f"{jar}: {len(mine)} methods, the same set as history.tsv's {len(rows)}")
        for k, m in mine.items():
            if k in rows:
                check(rows[k]["access"] == m.access_words and rows[k]["SinceKotlin"] == (m.since_kotlin() or "none")
                      and rows[k]["class_sha256"] == cf.sha256 and rows[k]["jar_sha256"] == jar_sha,
                      f"{jar}: {k} {m.access_words} SinceKotlin={m.since_kotlin() or 'none'}")
    cf0, _ = cf5.read_class(d / "kotlin-stdlib-1.0.0.jar")
    check(cf0 is None, "kotlin-stdlib-1.0.0.jar alone has no Intrinsics.class (section 4: its runtime jar supplies it)")
    print("== 3. section 4's sentences")
    r100, r107 = tables["kotlin-runtime-1.0.0.jar"], tables["kotlin-runtime-1.0.7.jar"]
    s110, s1350, s1360, s1372, s140 = (tables[f"kotlin-stdlib-{v}.jar"] for v in ("1.1.0", "1.3.50", "1.3.60", "1.3.72", "1.4.0"))
    pinned_keys = {h["method"] for h in history if h["jar"] == "kotlin-stdlib-1.4.0.jar"}
    k100 = {m.key for m in r100.methods}
    check(len(k100) == 36 and len(k100 & pinned_keys) == 35 and (k100 - pinned_keys) == {"throwParameterIsNullException(Ljava/lang/String;)V"},
          "H0: 36 methods, 35 retained by the pin, plus throwParameterIsNullException(String)V")
    cnp = "checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V"
    for name, cf in (("1.0.0 runtime", r100), ("1.1.0", s110)):
        check(cnp in {m.key for m in cf.methods}, f"{name} declares {cnp} (the availability correction)")

    def effect(cf, key):
        m = {x.key: x for x in cf.methods}[key]
        return thrown(cf5.closure(cf, m)[0])
    check(effect(r100, "checkNotNull(Ljava/lang/Object;)V") == {"KotlinNullPointerException"}, "H0 checkNotNull(Object) throws KotlinNullPointerException")
    check(effect(r100, "checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V") == {"IllegalStateException"}, "H0 checkNotNullExpressionValue throws IllegalStateException")
    check(effect(r100, cnp) == {"IllegalArgumentException"}, "H0 checkNotNullParameter throws IllegalArgumentException")
    # F2 (round 1): from 1.3.60 on, all three pinned-name checks throw java.lang.NullPointerException (1.3.60's source:
    # `throw sanitizeStackTrace(new NullPointerException(paramName))`); only the legacy names keep the older classes. The note's
    # section 4 said the expression and parameter checks "still use the older exception classes" in 1.3.60/1.3.72: false.
    for name, cf in (("1.3.60", s1360), ("1.3.72", s1372)):
        for key in ("checkNotNull(Ljava/lang/Object;)V", "checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V", cnp):
            check(effect(cf, key) == {"NullPointerException"}, f"{name} {key} throws Java NPE")
        check(effect(cf, "checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V") == {"IllegalStateException"}, f"{name} legacy checkExpressionValueIsNotNull throws IllegalStateException")
        check(effect(cf, "checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V") == {"IllegalArgumentException"}, f"{name} legacy checkParameterIsNotNull throws IllegalArgumentException")
    for name, cf in (("1.0.0 runtime", r100), ("1.1.0", s110), ("1.3.50", s1350)):
        check(effect(cf, cnp) == {"IllegalArgumentException"} and effect(cf, "checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V") == {"IllegalStateException"}
              and effect(cf, "checkNotNull(Ljava/lang/Object;)V") == {"KotlinNullPointerException"}, f"{name}: the three pinned-name checks throw IAE, ISE and KotlinNullPointerException")
    for key in ("checkNotNull(Ljava/lang/Object;)V", "checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V", cnp,
                "checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V"):
        check(effect(s140, key) == {"NullPointerException"}, f"1.4.0 {key} throws Java NPE")
    are = {m.key for m in s110.methods if m.key.startswith("areEqual(") and m.key != "areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z"}
    check(len(are) == 6 and not (are & {m.key for m in r107.methods}) and all({x.key: x for x in s110.methods}[k].since_kotlin() == "1.1" for k in are),
          "H1: six floating areEqual overloads, absent from 1.0.7, each @SinceKotlin(\"1.1\")")
    jnpe = {"throwJavaNpe()V", "throwJavaNpe(Ljava/lang/String;)V"}
    check(not (jnpe & {m.key for m in s1350.methods}) and jnpe <= {m.key for m in s1360.methods}
          and all({x.key: x for x in s1360.methods}[k].since_kotlin() == "1.4" for k in jnpe),
          "H36: throwJavaNpe absent in 1.3.50, present in 1.3.60 with @SinceKotlin(\"1.4\")")
    helpers = {"throwParameterIsNullIAE(Ljava/lang/String;)V", "throwParameterIsNullNPE(Ljava/lang/String;)V",
               "createParameterIsNullExceptionMessage(Ljava/lang/String;)Ljava/lang/String;"}
    check(not (helpers & {m.key for m in s1372.methods}) and helpers <= {m.key for m in s140.methods}
          and "throwParameterIsNullException(Ljava/lang/String;)V" in {m.key for m in s1372.methods}
          and "throwParameterIsNullException(Ljava/lang/String;)V" not in {m.key for m in s140.methods},
          "H4: the three private helpers appear in 1.4.0, replacing throwParameterIsNullException, absent through 1.3.72")
    print("== summary")
    for jar in sorted(tables, key=lambda j: tuple(int(x) for x in j.rsplit("-", 1)[1][:-4].split("."))):
        cf = tables[jar]
        keys = {m.key for m in cf.methods}
        three = " ".join(f"{k.split('(')[0]}{'' if k.count(';') > 1 else '1'}={'/'.join(sorted(effect(cf, k)))}" for k in
                         ("checkNotNull(Ljava/lang/Object;)V", "checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V", cnp) if k in keys)
        print(f"{jar} methods={len(cf.methods)} class_sha256={cf.sha256} {three}")
    print(f"history5: {fails} FAIL")
    return 1 if fails else 0


if __name__ == "__main__":
    a = [x for x in sys.argv[1:] if x != "--online"]
    sys.exit(main(a[0], a[1], online="--online" in sys.argv))
