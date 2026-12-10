#!/usr/bin/env python3
"""M6-flake8 review: one wrong charge, planted in a copy of review/M3-T1c's tools/Judge.java (its jvmFirst), for the power of Charge8.
Usage: plantj8.py <Judge.java> <plant> <out Judge.java>. Each plant is one textual change that must apply exactly once.
  rows-at-zero      row 0 of a dimension charged when the count before it is 0 (HotSpot makes no row then)
  outer-only        the outer array charged, no row below it
  last-count-only   the charge tests the last count alone, not the OR of the later counts
  after-checks      the charge placed after the last check (it never runs: the checks throw first)
  negative-row      a row charged when its own count is negative"""
import sys

src, plant, out = sys.argv[1], sys.argv[2], sys.argv[3]
s = open(src).read()
plants = {
    "rows-at-zero": ('cmp("icmpgt", counts.get(i - 1), 0)', 'cmp("icmpge", counts.get(i - 1), 0)'),
    "outer-only": ("            arms.addAll(rows(counts, 1));\n", ""),
    "last-count-only": ('            for (int i = k - 2; i >= 1; i--) later = Json.o("k", "binop", "op", "ior", "left", counts.get(i), "right", later);\n', ""),
    "after-checks": ('list.add(a - k + 1, Json.o("k", "if"', 'list.add(a, Json.o("k", "if"'),
    "negative-row": ('cmp("icmpge", counts.get(i), 0)', 'cmp("icmpne", counts.get(i), 0)'),
}
old, new = plants[plant]
if s.count(old) != 1:
    sys.exit("plantj8: the text of %s is not in %s exactly once (%d)" % (plant, src, s.count(old)))
open(out, "w").write(s.replace(old, new))
