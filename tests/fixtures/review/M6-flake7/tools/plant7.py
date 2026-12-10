#!/usr/bin/env python3
"""The reviewer's plants of mutation/RunCatalog.java for M6-flake7 (no fixture). Usage: plant7.py <RunCatalog.java> <out> <plant>

  prefix     the former predicate: a jar whose name starts with kotlin- is left out (main before the change)
  own-kept   plantClassPath keeps the planted module's own jar
  repair     round 1's first option for F1: kotlin-stdlib and kotlin-metadata-jvm stay for every module; the Kotlin compiler's jars are
             still left out (round 2: the text keeps the two for the module kotlin alone, so N6 is red for the other modules)
  no-declared  round 2: DECLARED_KOTLIN_LIBRARIES is empty, so the two are left out for kotlin too (round 1's F1 again)

Each anchor must occur exactly once, so a plant that no longer applies fails instead of planting nothing.
"""
import sys

PLANTS = {
    "prefix": [(
        "    String name = path.getFileName().toString();\n    for (String artifact : KOTLIN_THIRD_PARTY_ARTIFACTS) {",
        "    String name = path.getFileName().toString();\n    if (name.startsWith(\"kotlin-\")) return true;\n    for (String artifact : KOTLIN_THIRD_PARTY_ARTIFACTS) {",
    )],
    "own-kept": [(
        "filter(path -> !path.equals(own) && !isThirdPartyKotlinJar(path))",
        "filter(path -> !isThirdPartyKotlinJar(path))",
    )],
    "repair": [(
        '"kotlin-build-tools-api", "kotlin-compiler-embeddable", "kotlin-daemon-embeddable", "kotlin-metadata-jvm",\n'
        '      "kotlin-reflect", "kotlin-script-runtime", "kotlin-stdlib");',
        '"kotlin-build-tools-api", "kotlin-compiler-embeddable", "kotlin-daemon-embeddable",\n'
        '      "kotlin-reflect", "kotlin-script-runtime");',
    )],
    "no-declared": [(
        'DECLARED_KOTLIN_LIBRARIES = Map.of("kotlin", Set.of("kotlin-metadata-jvm", "kotlin-stdlib"));',
        'DECLARED_KOTLIN_LIBRARIES = Map.of();',
    )],
}


def main():
    src, out, plant = sys.argv[1:4]
    text = open(src, encoding="utf-8").read()
    for old, new in PLANTS[plant]:
        n = text.count(old)
        if n != 1:
            sys.exit(f"plant {plant}: its anchor occurs {n} times")
        text = text.replace(old, new)
    open(out, "w", encoding="utf-8").write(text)


main()
