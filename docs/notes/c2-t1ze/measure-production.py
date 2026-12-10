"""Run a source copy with the ordinary per-command counter and a cold equation check."""
from pathlib import Path
import re
import runpy
import sys

counter = runpy.run_path("tests/fixtures/review/C2-T1w/tools/count.py")
for p in sys.argv[1:]:
    pkg = Path(p) / "pkg"
    text = (pkg / "Tv.lean").read_text()
    preamble = '''open Lean Elab Command
elab "measure_tv " label:str c:command : command => do
  let (_, hb) ← withHeartbeats <| withScope (fun s => {s with opts := Elab.async.set s.opts false}) <| elabCommand c
  logInfo m!"BOUND {label.getString} raw_hb={hb} hb={hb/1000}"
'''
    lines = []
    for line in text.splitlines():
        if line.startswith("set_option"):
            lines.extend([line, preamble])
        elif line.startswith(("achates_tv_", "theorem ")):
            label = line.split()[0] if line.startswith("achates_tv_") else line.split()[1]
            lines.append(f'measure_tv "{label}" {line}')
        else:
            lines.append(line)
    models = [member[0] for block in counter["blocks"]((pkg / "Funs.lean").read_text()) for member in block]
    if models:
        names = ", ".join(f"``{m}" for m in models)
        lines.extend(["", "run_cmd do", f"  for name in [{names}] do",
                      "    if (← Lean.getEnv).contains (name ++ `eq_def) then",
                      '      throwError "compiler equation realized for {name}"'])
    (pkg / "MeasuredTv.lean").write_text("\n".join(lines) + "\n")
