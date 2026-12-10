#!/usr/bin/env python3
"""Review M6-T6, round 3 (F6's repair): the manifest's per-method `lang` (docs/generator.md sections 5, 8 and 14).

Section 5: "A method that is present in only one source language also has `lang` naming that language; an m6 Java-only run omits
Kotlin's nullable-return method." Section 14: the manifest "omits that method from a Java-only run and marks it `"lang": "kotlin"` in a
Kotlin or `both` run", and the activation "selects each compiler's entries from the manifest". So the methods of a compiler are the
entries with no `lang` and those whose `lang` is its source language (kotlinc: `kotlin`; javac and ECJ: `java`). An entry whose `lang`
is the other language is no method of that compiler; the set checks that its classes lack it, since a method of both languages has no
`lang` (section 5), and a Java method left out of the manifest would be one that no Java unit compares.

Usage:
  langs6.py ids <gen-manifest.json> <program> <compiler> [present|absent]
      the program's m6 ids (focus `kotlin:*`) that are methods of the compiler (`present`, the default), or that the manifest marks
      for the other language (`absent`); one per line. Exit 2 on a `lang` that is neither `kotlin` nor `java`.
  langs6.py runs <gen-manifest.json of --lang both> <gen-manifest.json of --lang java>
      step 2's reading of the form: every `lang` names a language; the Java-only run's entries are the `both` run's without those
      marked `kotlin`, in order, so that it lists no method its files lack. One line per check, `ok` or `FAIL`.
"""
import json
import sys

LANGS = {"kotlinc": "kotlin", "javac": "java", "ecj": "java"}


def methods(path):
    return json.load(open(path, encoding="utf-8"))["methods"]


def bad_langs(entries):
    return [f"{e['id']} {e['lang']!r}" for e in entries if "lang" in e and e["lang"] not in ("kotlin", "java")]


def ids(path, prog, compiler, which):
    entries = methods(path)
    bad = bad_langs(entries)
    if bad:
        print("lang neither kotlin nor java: " + ", ".join(bad), file=sys.stderr)
        return 2
    own = LANGS[compiler]
    for e in entries:
        if not (e["id"].startswith("gen." + prog) and e["focus"].startswith("kotlin:")):
            continue
        present = e.get("lang", own) == own
        if present == (which == "present"):
            print(e["id"])
    return 0


def runs(both_path, java_path):
    both, java = methods(both_path), methods(java_path)
    fails = 0
    bad = bad_langs(both) + bad_langs(java)
    marked = [e for e in both if "lang" in e]
    if bad:
        fails += 1
        print("FAIL a manifest entry's lang is neither kotlin nor java (section 5): " + ", ".join(bad[:4]))
    else:
        kinds = sorted({(e["lang"], e["id"].split("#", 1)[1]) for e in marked})
        print(f"ok   every lang names a source language: {len(marked)} entries of the --lang both run marked, "
              + (", ".join(f"{k[1]} {k[0]}" for k in kinds) or "none"))
    want = [e for e in both if e.get("lang") != "kotlin"]
    if java == want:
        print(f"ok   the --lang java run lists the --lang both run's {len(both)} entries without the {len(both) - len(want)} marked kotlin "
              f"({len(java)}, in order)")
    else:
        fails += 1
        extra = [e["id"] for e in java if e not in want][:3]
        lost = [e["id"] for e in want if e not in java][:3]
        print(f"FAIL the --lang java run's {len(java)} entries are not the --lang both run's {len(want)} without lang kotlin "
              f"(only java: {extra}; only both: {lost})")
    return 1 if fails else 0


if __name__ == "__main__":
    if sys.argv[1] == "ids":
        sys.exit(ids(sys.argv[2], sys.argv[3], sys.argv[4], sys.argv[5] if len(sys.argv) > 5 else "present"))
    sys.exit(runs(sys.argv[2], sys.argv[3]))
