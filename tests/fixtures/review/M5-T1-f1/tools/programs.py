"""Step 1a4: the record of every method of round 3's programs, main (the product since step 1) against the design.

Usage: python3 programs.py <probes.txt>

Reads the "Program ..." lines and their "  its callees: ..." lines that Probe1f1 prints, and for each method compares main's record
with the design's (step 1's class row, L31, L32, D4 and 7.1, read by Probe1f1 from the text): the same verdict, the same reasons in
the same order. The design names the instruction of a VERIFIER_CHOICE that has an at ("at new"); main's line prints codes and
details only, so that word is dropped before the comparison. Prints one line per difference and a last line
"methods <n>, main differs from the design on <k>".
"""
import re
import sys

PAIR = re.compile(r"(r/[A-Za-z0-9_$]+#[^ ]+?):? design (lifted|refused .*?), main (lifted|refused .*?)(?=; |$)")


def main(path):
    n = bad = 0
    for line in open(path, encoding="utf-8"):
        line = line.rstrip("\n")
        if line.startswith("  its callees: "):
            body = line[len("  its callees: "):]
        elif line.startswith("Program "):
            body = line.split("): ", 1)[1] if "): " in line else line
        else:
            continue
        # The run's verdicts end where the JVM's part begins.
        body = body.split("; Use.m() ", 1)[0]
        for m in PAIR.finditer(body):
            n += 1
            design = re.sub(r" at (new|getfield|putfield|getstatic)\b", "", m.group(2))
            if design != m.group(3):
                bad += 1
                print("differs: " + m.group(1) + ": design " + m.group(2) + "; main " + m.group(3))
    print("methods %d, main differs from the design on %d" % (n, bad))


if __name__ == "__main__":
    main(sys.argv[1])
