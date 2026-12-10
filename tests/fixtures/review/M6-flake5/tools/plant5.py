#!/usr/bin/env python3
"""M6-flake5 round 1: plants of mutation/RunCatalog.java for tools/Perf5.java.

    plant5.py <RunCatalog.java> <out> <plant>

no-flag        the starter adds no -XX:-UsePerfData (main's ordinary launch, and the native one without it): Perf5's T2 red (perf rows).
main-matcher   main's ordinary matcher (the class at word 3, no flag), the starter unchanged: W2 red (the branch's words are no check row)
               and W3 red (the form without the flag is a check row).
optional-flag  the matcher skips the flag when it is there and accepts the form without it: W2 holds, W3 red.
Each anchor must occur exactly once; otherwise the plant stops (exit 2), so a moved anchor is never a silent pass.
"""
import sys

ORDINARY_BRANCH = '''    if (program.equals(Path.of(System.getProperty("java.home"), "bin/java").toString()) && operation.equals("-XX:-UsePerfData")
        && command.size() >= 6 && command.get(2).equals("--class-path")) {
      if (command.get(4).equals("ClassFiles")) return CommandRow.CHECK_READER;
      if (command.get(4).equals("References") && command.get(5).equals("check")) return CommandRow.CHECK_REFERENCES;
      if (command.get(4).equals("References") && command.get(5).equals("reflective")) return CommandRow.CHECK_REFLECTIVE;
      if (command.get(4).equals("ControlCheck")) return CommandRow.CHECK_CONTROL;
      if (command.get(4).equals("KeyCode")) return CommandRow.CHECK_KEY_CODE;
      if (command.get(4).equals("ChangedPaths")) return CommandRow.CHECK_CHANGED_PATHS;
      if (command.get(4).equals("ShapeCode")) return CommandRow.CHECK_SHAPE;
      if (command.get(4).equals("KeepCode")) return CommandRow.CHECK_KEEP_CODE;
      if (command.get(4).equals("StoreWalk")) return CommandRow.CHECK_STORE_WALK;
    }
'''

MAIN_MATCHER = '''    if (program.equals(Path.of(System.getProperty("java.home"), "bin/java").toString()) && operation.equals("--class-path") && command.size() >= 5) {
      if (command.get(3).equals("ClassFiles")) return CommandRow.CHECK_READER;
      if (command.get(3).equals("References") && command.get(4).equals("check")) return CommandRow.CHECK_REFERENCES;
      if (command.get(3).equals("References") && command.get(4).equals("reflective")) return CommandRow.CHECK_REFLECTIVE;
      if (command.get(3).equals("ControlCheck")) return CommandRow.CHECK_CONTROL;
      if (command.get(3).equals("KeyCode")) return CommandRow.CHECK_KEY_CODE;
      if (command.get(3).equals("ChangedPaths")) return CommandRow.CHECK_CHANGED_PATHS;
      if (command.get(3).equals("ShapeCode")) return CommandRow.CHECK_SHAPE;
      if (command.get(3).equals("KeepCode")) return CommandRow.CHECK_KEEP_CODE;
      if (command.get(3).equals("StoreWalk")) return CommandRow.CHECK_STORE_WALK;
    }
'''

OPTIONAL_FLAG = '''    if (program.equals(Path.of(System.getProperty("java.home"), "bin/java").toString()) && command.size() >= 5) {
      int k = command.get(1).equals("-XX:-UsePerfData") ? 1 : 0;
      if (command.size() >= 5 + k && command.get(1 + k).equals("--class-path")) {
        if (command.get(3 + k).equals("ClassFiles")) return CommandRow.CHECK_READER;
        if (command.get(3 + k).equals("References") && command.get(4 + k).equals("check")) return CommandRow.CHECK_REFERENCES;
        if (command.get(3 + k).equals("References") && command.get(4 + k).equals("reflective")) return CommandRow.CHECK_REFLECTIVE;
        if (command.get(3 + k).equals("ControlCheck")) return CommandRow.CHECK_CONTROL;
        if (command.get(3 + k).equals("KeyCode")) return CommandRow.CHECK_KEY_CODE;
        if (command.get(3 + k).equals("ChangedPaths")) return CommandRow.CHECK_CHANGED_PATHS;
        if (command.get(3 + k).equals("ShapeCode")) return CommandRow.CHECK_SHAPE;
        if (command.get(3 + k).equals("KeepCode")) return CommandRow.CHECK_KEEP_CODE;
        if (command.get(3 + k).equals("StoreWalk")) return CommandRow.CHECK_STORE_WALK;
      }
    }
'''

PLANTS = {
    "no-flag": ('    command.add("-XX:-UsePerfData");\n', ""),
    "main-matcher": (ORDINARY_BRANCH, MAIN_MATCHER),
    "optional-flag": (ORDINARY_BRANCH, OPTIONAL_FLAG),
}


def main():
    source, out, plant = sys.argv[1:4]
    old, new = PLANTS[plant]
    text = open(source, encoding="utf-8").read()
    if text.count(old) != 1:
        print(f"plant {plant}: anchor found {text.count(old)} times in {source}", file=sys.stderr)
        sys.exit(2)
    open(out, "w", encoding="utf-8").write(text.replace(old, new))


if __name__ == "__main__":
    main()
