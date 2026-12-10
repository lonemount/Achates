#!/usr/bin/env python3
"""Which of RunCatalog's control and stand-in lines main's CLI at the merge base runs as listed.

A reading for decision "M5-mutdeep-f2, step 1, the person's answers on R2 and on which lines A runs".
It lists `mutate --list-commands --targets all` at `--tier quick` and `--tier deep` from the worktree's
install (ACHATES_NO_REBUILD=1, a private store beneath build/), keeps every row that is not a mutant's,
and checks each distinct word list against the merge base's own sources: its subcommand must exist there,
and every option word it gives must be among the names that subcommand's `@Option`s (and its `@Mixin
Common`'s) declare, hidden ones included. This reads source text; it is not the builder's rule, which reads
the options from A's install (picocli's model). Run from the worktree: python3 docs/notes/m5-mutdeep-f2-answers/probe.py
"""
import json, os, re, subprocess, sys

root = os.getcwd()
base = subprocess.run(["git", "merge-base", "main", "HEAD"], capture_output=True, text=True, check=True).stdout.strip()
scratch = os.path.join(root, "build", "m5-mutdeep-f2-answers")
os.makedirs(scratch, exist_ok=True)
env = dict(os.environ, ACHATES_NO_REBUILD="1", ACHATES_CACHE=os.path.join(scratch, "store"))
env.pop("ACHATES_CACHE_BELOW", None)

def show(path):
    r = subprocess.run(["git", "show", f"{base}:{path}"], capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else None

def segments(text):
    return re.split(r"(?=@Command\()", text)

def declared(sub):
    """Option names base declares for a subcommand path, or None when base has no such subcommand."""
    words = sub.split()
    files = subprocess.run(["git", "ls-tree", "-r", "--name-only", base, "frontend/cli/src/main/java/achates/cli/"],
                           capture_output=True, text=True, check=True).stdout.split()
    for path in files:
        text = show(path)
        if text is None or f'name = "{words[-1]}"' not in text:
            continue
        if len(words) == 2 and f'name = "{words[0]}"' not in text:
            continue
        for seg in segments(text):
            head = seg[:400]
            if re.search(r'@Command\(\s*name = "%s"' % re.escape(words[-1]), head) or \
               re.search(r'@Command\(\s*\n\s*name = "%s"' % re.escape(words[-1]), head):
                names = set(re.findall(r'names = "(--[^"]+)"', seg))
                if "@Mixin Common" in seg:
                    common = re.search(r"class Common\b.*?(?=\n    }\n)", text, re.S)
                    if common:
                        names |= set(re.findall(r'names = "(--[^"]+)"', common.group(0)))
                return path, names
    return None

def subcommand(words):
    return " ".join(words[:2]) if words[0] == "fixtures" else words[0]

print(f"merge base {base}")
total = {}
for tier in ("quick", "deep"):
    out = subprocess.run(["bin/achates", "mutate", "--list-commands", "--targets", "all", "--tier", tier],
                         capture_output=True, text=True, env=env, timeout=600)
    if out.returncode != 0 or out.stderr:
        print(f"listing {tier}: exit {out.returncode}, stderr {out.stderr!r}"); sys.exit(2)
    rows = [json.loads(line) for line in out.stdout.splitlines()]
    print(f"listing {tier}: {len(rows)} rows")
    for r in rows:
        if r["role"].startswith("mutant"):
            continue
        key = tuple(r["words"][1:])
        total.setdefault(key, set()).add(f'{tier}:{r["role"]}')

a = b = 0
for words, roles in total.items():
    sub = subcommand(list(words))
    found = declared(sub)
    options = [w for w in words if w.startswith("--")]
    if found is None:
        verdict, why = "B only", f"no subcommand '{sub}' at base"
    else:
        missing = [o for o in options if o not in found[1]]
        verdict, why = ("A and B", f"{found[0]}") if not missing else ("B only", f"base lacks {' '.join(missing)}")
    a += verdict == "A and B"; b += verdict == "B only"
    print(f"{verdict:8} | {' '.join(words)} | {', '.join(sorted(roles))} | {why}")
print(f"distinct non-mutant word lists: {len(total)}; base runs as listed: {a}; B only: {b}")
