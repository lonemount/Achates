#!/usr/bin/env python3
"""The assertion skeleton of a test source (tests/fixtures/review/M3-T11): the lines that decide what a test asserts and on what.

Usage: skeleton.py <File.java>...   (prints `<basename>: <line>` for each kept line, comments stripped, whitespace normalized)

Kept: declarations of tests and tags, every call of the test's own `run`, every assertion, every mention of a recursion form, the
sampler and the comparison the rows go through, the builds (`LeanScratch.build`, `LeanScratch.attempt`), the generator calls, and
every `if`, `for`, `continue`, `return` and `throw`, so that a guard put around an assertion, an argument changed, a row dropped or a
form swapped changes the text. Comments, imports, the measuring code's bodies (no assertion goes through them) and the report
strings do not count: a line that only builds a message is kept only if it is the assertion's own line.
"""
import re
import sys

KEEP = re.compile(
    r"@Test|@Tag|^(?:private |static |public )*void |\brun\(|assert|Recursion\.|LeanScratch\.(?:build|attempt)|Samples\.rows|"
    r"Harness\.compare|new RandomFlow|\.document\(|Samples\.document|^if \(|^\} else|^for \(|^continue;|^return|^throw|writeTo\("
)


def strip_comments(text):
    text = re.sub(r"/\*.*?\*/", "", text, flags=re.S)
    return "\n".join(re.sub(r"//.*", "", line) for line in text.split("\n"))


def skeleton(path):
    name = path.rsplit("/", 1)[-1]
    out = []
    for line in strip_comments(open(path, encoding="utf-8").read()).split("\n"):
        norm = " ".join(line.split())
        if not norm or norm.startswith("import "):
            continue
        if KEEP.search(norm):
            out.append(f"{name}: {norm}")
    return out


if __name__ == "__main__":
    for p in sys.argv[1:]:
        print("\n".join(skeleton(p)))
