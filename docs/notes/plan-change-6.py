#!/usr/bin/env python3
"""Plan change 6 (docs/notes/plan-change-6.md): apply E1 to E9 to PLAN.md.

Each old text must occur exactly once; otherwise nothing is written and the exit is 1.
Usage: python3 docs/notes/plan-change-6.py PLAN.md
"""
import sys

M8_ROW = ("| [M8](plan/M8.md) | Proof support, proof regression suite, proof templates | 1.5 weeks"
          " | Approve final promise package (diff) |")
M12_ROW = ("| [M12](plan/M12.md) | Deep IR semantics and translation validation (option G): per-method proofs"
           " that each model equals an IR semantics under the manifest's assumptions; the emitter and the checker"
           " leave the trusted base. Placed here by §13's rule at C1 | set at M12's planning"
           " | Approve the promise package's change of the trusted base (diff since M8) |")
OPTION_G = "- Option G (M12) now has a decision rule at C1/M7 instead of a fixed place in the schedule."

EDITS = [
    ("E1", M8_ROW, M8_ROW + "\n" + M12_ROW),
    ("E2", "Total: about 18 weeks, or 17 without M9.",
     "Total: about 18 weeks, or 17 without M9, before M12, which §13's rule placed after M8 at C1;"
     " its planning sets its estimate."),
    ("E3", "**Reducing the trusted base (option G, stretch M12):**",
     "**Reducing the trusted base (option G, M12):**"),
    ("E4", "## 14. Stretch milestones (after v0.1)",
     "## 14. Stretch milestones (after v0.1; M12 earlier when §13's rule places it after M8)"),
    ("E5", "Removes the emitter and checker from the trusted base. Scheduled by the rule in §13.",
     "Removes the emitter and checker from the trusted base. Scheduled by the rule in §13: at C1"
     " (decision \"C1-S7\", 2026-10-18), directly after M8, before M9 and v0.1; M7 applies the rule again."),
    ("E6", "6. Where do real bugs cluster, Lean definitions or structural rules? This decides when M12 runs."
     " (C1, M7)",
     "6. Where do real bugs cluster, Lean definitions or structural rules? This decides when M12 runs."
     " (C1, M7) At C1: in the structural rules, the lifter above all; at least 31 structural against"
     " 1 Lean-definition (decision \"C1-S7\")."),
    ("E7", "At M8 the human approves the final version by reading the diff since v1 (about an hour)."
     " Any other change waits.",
     "At M8 the human approves the final version by reading the diff since v1 (about an hour)."
     " When §13's rule places M12 before v0.1, its change of the trusted base is one more approval,"
     " at M12's end, of the diff since M8. Any other change waits."),
    ("E8", "`<v>` is `v1` at M3 and `final` at M8.",
     "`<v>` is `v1` at M3, `final` at M8 and `m12` at M12."),
    ("E9", OPTION_G,
     OPTION_G + "\n- At C1 (2026-10-18, decision \"C1-S7\") that rule placed M12 directly after M8."),
]


def main(path):
    with open(path, encoding="utf-8") as f:
        text = f.read()
    for name, old, new in EDITS:
        n = text.count(old)
        if n != 1:
            print(f"{name}: the old text occurs {n} times, not once; nothing written", file=sys.stderr)
            return 1
        text = text.replace(old, new)
    with open(path, "w", encoding="utf-8") as f:
        f.write(text)
    print(f"applied {len(EDITS)} edits to {path}")
    return 0


if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("usage: plan-change-6.py PLAN.md", file=sys.stderr)
        sys.exit(2)
    sys.exit(main(sys.argv[1]))
