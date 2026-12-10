#!/usr/bin/env python3
"""P47's prototype (architect, M5-mutdeep-f2 round 16): the self-test's control-line sentence (round 11's item 3, F21), with its identities
stated: a command is the list of words RunCatalog builds (never a string); its suite is its first word; an option is a whole word, with the
value in the next word; nothing is matched by prefix or by splitting a word at "=".

  python3 control16.py GATE_LINES RUNCAT_LINES     each file: one command per line, words separated by single spaces (the probe's stand-in for
                                                   the two listings' argument lists). Each RunCatalog line, with the harness's options and a
                                                   plant's own left out, must be a gate line of the same suite but for the value of --ops and
                                                   the value or presence of --profile. Exit 0 when every line passes; 1 otherwise, each named.
A word that begins with "--" and is in neither list, and is not a word of the gate line it is matched against, fails the line ("an option that
is not in the two lists fails the self-test"): so "--profile=smoke", "--ops=ishl" and a near name ("--profiles") fail, closed.
"""
import sys

HARNESS_FLAGS = {"--mutation-rows", "--stop-at-first-mismatch"}
HARNESS_VALUED = {"--root", "--built", "--cases", "--cache", "--cache-below", "--jobs", "--show"}
PLANT_VALUED = {"--ir-rewrite", "--lean-rewrite", "--rewrite-report"}
FREE = {"--ops", "--profile"}   # differ in value, or in presence for --profile


def strip(words):
    """The line less the harness's and a plant's options (whole words, with the value word of the valued ones)."""
    out, i = [], 0
    while i < len(words):
        w = words[i]
        if w in HARNESS_FLAGS:
            i += 1
        elif w in HARNESS_VALUED or w in PLANT_VALUED:
            i += 2
        else:
            out.append(w)
            i += 1
    return out


def free(words):
    """The line less --ops <v> and --profile <v>."""
    out, i = [], 0
    while i < len(words):
        if words[i] in FREE:
            i += 2
        else:
            out.append(words[i])
            i += 1
    return out


def main(a):
    gate = [l.split(" ") for l in open(a[0], encoding="utf-8").read().splitlines() if l]
    bad = 0
    for line in open(a[1], encoding="utf-8").read().splitlines():
        if not line:
            continue
        words = line.split(" ")
        rest = strip(words)
        same = [g for g in gate if g and g[0] == rest[0] and free(g) == free(rest)]
        unknown = [w for w in rest if w.startswith("--") and w not in FREE and not any(w in g for g in same)]
        ok = bool(same) and not unknown
        print("%s %s%s" % ("ok  " if ok else "FAIL", line, "" if ok else "   (" + ("no gate line of the suite but for --ops and --profile" if not same else "a word in neither list: " + " ".join(unknown)) + ")"))
        bad += 0 if ok else 1
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
