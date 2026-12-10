#!/usr/bin/env python3
"""plant.py <src> <dst> <count> <old> <new>: copies src to dst with <old> replaced by <new>, failing unless <old> occurs exactly <count>
times (a plant that no longer applies says so, rather than leaving the source as it was). \\n in old and new is a newline."""
import sys

src, dst, count, old, new = sys.argv[1], sys.argv[2], int(sys.argv[3]), sys.argv[4], sys.argv[5]
old = old.replace("\\n", "\n")
new = new.replace("\\n", "\n")
text = open(src).read()
n = text.count(old)
if n != count:
    sys.exit("plant.py: %r occurs %d times in %s, not %d" % (old, n, src, count))
open(dst, "w").write(text.replace(old, new))
