#!/usr/bin/env python3
"""Exercise the pre-build promise. Exit 1 while either finding remains open.

All writes are to a new directory under the given worktree's build/. The Lean
probes only report an elaboration error: no file or process IO. The small Lake
package isolates the ordering and lexical rules from schema and proof content.
"""
import argparse
from pathlib import Path
import shutil
import subprocess
import tempfile


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("root", nargs="?", type=Path,
                        default=Path(__file__).resolve().parents[4])
    parser.add_argument("--ref", default="main")
    args = parser.parse_args()
    root = args.root.resolve()
    fixture = Path(__file__).resolve().parent
    work = Path(tempfile.mkdtemp(prefix="m8-t7-r4-repro-", dir=root / "build"))

    def show(path):
        return subprocess.check_output(["git", "show", f"{args.ref}:{path}"], cwd=root)

    for path in ("scripts/proofs.sh", "scripts/check-proof-statements.sh",
                 "scripts/check_statements.lean", "scripts/proof-models.sh",
                 "scripts/print_axioms.lean", "scripts/audit-axioms.sh",
                 "lean/lean-toolchain"):
        dest = work / path
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_bytes(show(path))
    (work / "lean/ProofRegression").mkdir()
    (work / "lean/AchatesProof.lean").write_text("import Lean\n")
    (work / "lean/lakefile.toml").write_text(
        'name = "ReviewOrder"\n[[lean_lib]]\nname = "AchatesProof"\n'
        '[[lean_lib]]\nname = "ProofRegression"\nglobs = ["ProofRegression.*"]\n')
    doc = work / "docs/promise/proof-templates.md"
    doc.parent.mkdir(parents=True)
    doc.write_text("# Source-order probe: no schema is needed to test source refusal.\n")

    def run(label, command):
        log = work / f"{label}.log"
        with log.open("w") as out:
            proc = subprocess.run(command, cwd=work, stdout=out,
                                  stderr=subprocess.STDOUT, check=False)
        return proc.returncode, log.read_text()

    scan = ["bash", "scripts/check-proof-statements.sh"]
    target = work / "lean/ProofRegression/Probe.lean"
    quoted = (fixture / "QuotedAttribute.lean").read_text()
    target.write_text(quoted.replace("«command_elab»", "command_elab"))
    rc, output = run("control", scan)
    if rc != 1 or "REFUSED" not in output or "nothing was built" not in output:
        print(f"ERROR: ordinary-attribute control failed; evidence: {work}")
        return 2
    print("control: ordinary command_elab refused before build")

    shutil.copyfile(fixture / "Order.lean", target)
    rc, output = run("order", ["bash", "scripts/proofs.sh"])
    order_open = "M8_T7_R4_ORDER: elaborated" in output
    if not order_open and not (rc == 1 and "REFUSED" in output):
        print(f"ERROR: ordering probe had an unrelated result; evidence: {work}")
        return 2
    print("F1: " + ("OPEN: proofs builds the refused source" if order_open
                    else "closed: refused before elaboration"))

    target.write_text(quoted)
    rc, output = run("quoted", scan)
    buildlog = work / "build/check-statements.log"
    detailed = output + (buildlog.read_text() if buildlog.exists() else "")
    quoted_open = "M8_T7_R4_QUOTED: registered elaborator ran" in detailed
    if not quoted_open and not (rc == 1 and "REFUSED" in output):
        print(f"ERROR: quoted-attribute probe had an unrelated result; evidence: {work}")
        return 2
    print("F2: " + ("OPEN: quoted attribute reaches elaboration" if quoted_open
                    else "closed: refused before elaboration"))
    print(f"evidence: {work}")
    return 1 if order_open or quoted_open else 0


if __name__ == "__main__":
    raise SystemExit(main())
