"""review/M5-F3b-f2, probe r3 (probe/probes.sh): a checkout for `bin/achates mutate --root <farm> --check-planting` whose java-patch
entries plant into the real lift module (a helper, not run by the gate).

    python3 farm.py <repo root> <farm dir>

The farm links every top-level entry of the repository except mutation/ (its own: RunCatalog.java copied, a catalog of java-patch
entries only, their patches), lean/ (absent: copyLean of a linked lean/ would copy the link, and a replace-def would write through it;
no entry here needs it), .git and the memo store. The entries: lift-drop-check-index and lift-cf2-name-only as mutation/catalog.toml has
them (patches copied), and four built here from the real sources: a patch that no longer applies, one that does not compile, one that
changes nothing (a comment), and one that crashes the lifter inside its "internal error" wrapper (P2's own case).
"""
import difflib
import re
import shutil
import sys
from pathlib import Path

root = Path(sys.argv[1]).resolve()
farm = Path(sys.argv[2]).resolve()
farm.mkdir(parents=True)
for p in sorted(root.iterdir()):
    if p.name not in ("mutation", "lean", ".git", ".achates-cache"):
        (farm / p.name).symlink_to(p)
mutation = farm / "mutation"
(mutation / "patches").mkdir(parents=True)
shutil.copy(root / "mutation/RunCatalog.java", mutation / "RunCatalog.java")

catalog = (root / "mutation/catalog.toml").read_text(encoding="utf-8")
blocks = {}
for block in catalog.split("[[mutant]]")[1:]:
    m = re.search(r'^id = "([^"]+)"', block, re.M)
    blocks[m.group(1)] = "[[mutant]]" + block.split("\n#")[0].rstrip() + "\n"
real = ["lift-drop-check-index", "lift-cf2-name-only"]
for id in real:
    shutil.copy(root / "mutation/patches" / (id + ".patch"), mutation / "patches" / (id + ".patch"))


def patch(rel, new):
    old = (root / rel).read_text(encoding="utf-8")
    assert old != new
    return "diff --git a/" + rel + " b/" + rel + "\n" + "".join(difflib.unified_diff(old.splitlines(True), new.splitlines(True), "a/" + rel, "b/" + rel, n=3))


translator = "frontend/lift/src/main/java/achates/lift/Translator.java"
t = (root / translator).read_text(encoding="utf-8")
check = "        out.add(new Ir.CheckIndex(a.place(), index.expr, line()));\n"
assert check in t
classfiles = "frontend/lift/src/main/java/achates/lift/ClassFiles.java"
c = (root / classfiles).read_text(encoding="utf-8")
assert " * The one entrance to ASM's class-file reader" in c
stale = (root / "mutation/patches/lift-drop-check-index.patch").read_text(encoding="utf-8")
assert ' on an array of type " + a.type());' in stale
patches = {
    "rv-lift-stale": stale.replace(' on an array of type " + a.type());', ' on an array whose type is " + a.type());', 1),
    "rv-lift-does-not-compile": patch(translator, t.replace(check, "        int planted = ;\n" + check, 1)),
    "rv-lift-changes-nothing": patch(classfiles, c.replace(" * The one entrance to ASM's class-file reader", " * The single entrance to ASM's class-file reader", 1)),
    "rv-lift-crash": patch(translator, t.replace(check, '        if (a.type() != null) throw new IllegalStateException("planted crash of review/M5-F3b-f2");\n' + check, 1)),
}
entries = [blocks[id] for id in real]
for id, text in patches.items():
    (mutation / "patches" / (id + ".patch")).write_text(text, encoding="utf-8")
    entries.append('[[mutant]]\nid = "%s"\ncomponent = "lift"\nkind = "java-patch"\nbug = "a broken planting path of review/M5-F3b-f2 (probe r3)"\n'
                   'spec = "docs/mutation.md"\ncaught_by = "diff:smoke"\n' % id)
(mutation / "catalog.toml").write_text("# review/M5-F3b-f2, probe r3 (probe/farm.py)\n\n" + "\n".join(entries), encoding="utf-8")
print("farm with " + ", ".join(real + list(patches)))
