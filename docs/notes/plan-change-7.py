#!/usr/bin/env python3
"""Plan change 7: Android Dex as M14 on the road to v1 (docs/notes/plan-change-7.md, section 2).

Usage: python3 docs/notes/plan-change-7.py PLAN.md
Applies E1 to E6. Each old text must occur exactly once, or it stops and writes nothing (exit 1).
"""
import sys

M11_ROW = "| M11 | Closed hierarchies in Java; object arrays with definite element initialization (§14) | set at M11's planning | — |"
M14_ROW = ("| M14 | Android Dex (§14): a second lifter, from Dex into the IR, sharing the IR, the structurer, the checker, the emitter, "
           "`AchatesExec`, `AchatesProof`, the Kotlin reader and the testing | set at M14's planning | — |")
M11_BULLET = ("- **M11 — Closed hierarchies in Java.** Sealed interfaces and abstract classes with a closed set of subclasses become a match "
              "on a class tag (Lean inductives), extending the Kotlin sealed-class support from M6. Also object arrays with definite element "
              "initialization (`NULL_ELEMENTS` lifted for that case).")
M14_BULLET = ("- **M14 — Android Dex.** A second lifter, from Dex into Achates' IR, sharing the IR, the structurer, the checker, the emitter, "
              "`AchatesExec`, `AchatesProof`, the Kotlin reader and the testing; register code with type inference, as Dex has no stack maps; "
              "D8 and R8 output as further compilers; an oracle on ART; the Android library's differences in the JDK models; no unchecked "
              "converter such as dex2jar in the trusted base. The IR's semantics (M12) is independent of the source format. Placed after M11 by "
              "the person (2026-10-26); its plan is written at its own planning session.")
C1_LINE = '- At C1 (2026-10-18, decision "C1-S7") that rule placed M12 directly after M8.'

EDITS = [
    ("E1", M11_ROW, M11_ROW + "\n" + M14_ROW),
    ("E2", "Then M10, M11, M13 and C3 for v1; their plans set their estimates.",
           "Then M10, M11, M14, M13 and C3 for v1; their plans set their estimates."),
    ("E3", "v1 is v0.1 plus M10, M11 and M13, checked at C3. They run after C2 in that order (M12 stays before v0.1 by §13's rule).",
           "v1 is v0.1 plus M10, M11, M14 and M13, checked at C3. The road is M12, M9, C2, M10, M11, M14, M13, C3 (M12 stays before v0.1 by "
           "§13's rule; M14 after M11 by the person, 2026-10-26, decision \"M8-S1\", item 6)."),
    ("E4", "The person approves the v1 promise package at C3.",
           "The person approves the v1 promise package at C3; it covers Dex (M14): the Dex lifter in the trusted base, D8 and R8 as compilers, ART as an oracle."),
    ("E5", M11_BULLET, M11_BULLET + "\n" + M14_BULLET),
    ("E6", C1_LINE, C1_LINE + "\n- Android Dex (M14) joined the road to v1, after M11 (the person, 2026-10-26; decision \"M8-S1\", item 6; plan change 7)."),
]


def main(path):
    text = open(path, encoding="utf-8").read()
    for name, old, new in EDITS:
        n = text.count(old)
        if n != 1:
            print(f"{name}: old text occurs {n} times, expected 1; nothing written", file=sys.stderr)
            return 1
    for name, old, new in EDITS:
        text = text.replace(old, new)
    open(path, "w", encoding="utf-8").write(text)
    print("plan change 7 applied: E1 to E6")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1]) if len(sys.argv) == 2 else 2)
