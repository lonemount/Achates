#!/usr/bin/env python3
"""F1 of review/M6-T6-act (a helper of run.sh, no fixture): the texts name the seed set the code selects.

  texts6a.py <repo root>

The feature set of the differential's seed set is `DiffUnits.SEED_SET_FEATURES` (frontend/cli). Every sentence of docs/generator.md and
docs/testing.md that says, in the present tense, which feature set the differential's generated seed set is must name that one: the
`--features` row of generator.md section 1 ("(the seed set of the differential)"), "The generated differential uses `m<k>`", "the m<k>
generated seed set", testing.md section 4's `achates gen ... --features m<k>` and "`DiffUnits.SEED_SET_FEATURES` is
`Generator.FEATURES_M<k>`". A sentence in the past tense ("used", "was", "left ... at") is history and is not read. At least four such
sentences must be found, so that a rewording does not pass by matching none.

One line per sentence, `ok   ...` or `FAIL ...`, then a count.
"""
import os
import re
import sys

PATTERNS = [
    r"`m(\d)`: section \d+ \(the seed set of the differential\)",
    r"[Gg]enerated differential uses `m(\d)`",
    r"[Tt]he differential uses `m(\d)`",
    r"the m(\d) generated seed set",
    r"generated seed set: `achates gen [^`]*--features m(\d)",
    r"`DiffUnits\.SEED_SET_FEATURES` is `Generator\.FEATURES_M(\d)`",
]


def main(root):
    code = open(os.path.join(root, "frontend/cli/src/main/java/achates/cli/DiffUnits.java"), encoding="utf-8").read()
    m = re.search(r"static final String SEED_SET_FEATURES = Generator\.FEATURES_M(\d);", code)
    if m is None:
        print("FAIL DiffUnits.SEED_SET_FEATURES is not read")
        return 1
    want = m.group(1)
    found, bad = 0, 0
    for doc in ("docs/generator.md", "docs/testing.md"):
        for n, line in enumerate(open(os.path.join(root, doc), encoding="utf-8"), 1):
            for p in PATTERNS:
                for hit in re.finditer(p, line):
                    found += 1
                    text = line[max(0, hit.start() - 40): hit.end() + 20].strip()
                    if hit.group(1) == want:
                        print(f"ok   {doc}:{n} names m{want}, as the code selects: ...{text}...")
                    else:
                        bad += 1
                        print(f"FAIL {doc}:{n} names m{hit.group(1)} as the differential's seed set; the code selects m{want}: ...{text}...")
    if found < 4:
        print(f"FAIL only {found} sentence(s) name the seed set's feature set (4 or more expected): the patterns need reading again")
        return 1
    print(f"{'ok  ' if bad == 0 else 'FAIL'} {found} sentence(s) name the seed set's feature set, {bad} of them not m{want}")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1]))
