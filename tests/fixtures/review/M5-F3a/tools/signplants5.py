"""Plants of tools/dumps5.py's rule for ir-reader-switch-key-sign-dropped (the M5-F3a review, --deep; not product code; M12-S4, round
2's step). The rule, since f81188b29 (round 1's F1: the patch is the reader alone, and its entry reads a switch whose keys, the sign
dropped, would break V-SWITCH-1 as written): a part changes exactly when the control's document holds a switch with a key in
-2147483647..-1 whose keys, the sign dropped, keep V-SWITCH-1's order, and no part of the mutant is an error.

From the dumps that the whole --deep keeps (<jp>/control-ir/dump and <jp>/ir-reader-switch-key-sign-dropped/dump), six parts are
copied into a scratch pair of dumps: the two that hold such a switch (the assembler fixtures the entry's `caught_by` names), three
whose negative keys the mutant reads as written (LookupSwitch under javac, SwitchNegKeys under ecj and kotlinc), and one with no
negative key (the first part, by name, with a switch and none). The judge's entry (dumps5.irl_judge, this entry alone) runs on them
as they are, then with one change each to the mutant's copy:
  K1  as they are: no failure, the two parts change;
  W1  a299d3e00's shape, the patch round 1 rejected: the mutant's LookupSwitch is the planted validator's refusal, an `.error` part
      (ir-extract-failed ... V-SWITCH-1) and no document: "the mutant's part is an error";
  W2  the same refusal on a part that holds the construct (Switches2): an error is no catch of the bug there either;
  W3  the plant reads nothing: the mutant's Switches2 is the control's: "unchanged, and the control's document holds a switch the
      bug reads";
  W4  the same for SwitchThreads (a case of two keys, -2147483648 and -5: the keys of a case ascend with the sign dropped);
  W5  the sign dropped where the order breaks (the patch's first form, tools/power5.py's w-sign-unordered): the first negative key
      of the mutant's SwitchNegKeys (ecj) read as positive in Funs.lean: "holds no construct the bug reads";
  W6  the same in LookupSwitch's Ir.lean alone (the document the model checker reads, not the functions);
  W7  a part with no negative key changes (a line more in its Funs.lean): "holds no construct the bug reads";
  W8  a part of the mutant's dump is missing (kotlinc's SwitchNegKeys): "a part of one dump only".
Each W must make the judge fail on the planted part with the words given.

usage: signplants5.py <jp dir> <set dir>      exit 0 when K1 passes and every W is caught
"""
import contextlib
import io
import json
import os
import re
import shutil
import sys
import tempfile

sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import dumps5  # noqa: E402

V = "ir-reader-switch-key-sign-dropped"
SW2, SWT = "assembler/review/M2-T1d/Switches2", "assembler/review/M2-T2a/SwitchThreads"
LOOKUP, NEG_ECJ, NEG_KT = "javac/java/spec/LookupSwitch", "ecj/java/spec/SwitchNegKeys", "kotlinc/kotlin/spec/SwitchNegKeys"
REFUSAL = (b"ir-extract-failed: javac: spec.LookupSwitch#negKeysScaled(I)I: the lifted document is invalid (a bug of the lifter): "
           b"V-SWITCH-1 spec.LookupSwitch#negKeysScaled(I)I /methods/3/body/0/cases/1/keys/0: the cases ascend by their first key\n")
fails = 0


def fail(msg):
    global fails
    fails += 1
    print("FAIL " + msg)


def copy_part(src_dump, dst_dump, part):
    for ext in (".ir.json", ".manifest.json", ".error", ""):
        a, b = os.path.join(src_dump, part + ext), os.path.join(dst_dump, part + ext)
        os.makedirs(os.path.dirname(b), exist_ok=True)
        if os.path.isdir(a):
            shutil.copytree(a, b)
        elif os.path.isfile(a):
            shutil.copyfile(a, b)


def judge(jp, parts, plant):
    """Runs dumps5.irl_judge for V on a scratch copy of `parts`, the mutant's copy changed by plant(mutant dump, control dump);
    returns (failures, output, changed parts)."""
    with tempfile.TemporaryDirectory() as tmp:
        ctl, mut = os.path.join(tmp, "control-ir", "dump"), os.path.join(tmp, V, "dump")
        for part in parts:
            copy_part(os.path.join(jp, "control-ir", "dump"), ctl, part)
            copy_part(os.path.join(jp, V, "dump"), mut, part)
        if plant:
            plant(mut, ctl)
        dumps5.fails = 0
        out = io.StringIO()
        with contextlib.redirect_stdout(out):
            got = dumps5.irl_judge(tmp, V)[V]
        return dumps5.fails, out.getvalue(), got


def refuse(part):
    def plant(mut, ctl):
        shutil.rmtree(os.path.join(mut, part))
        os.remove(os.path.join(mut, part + ".ir.json"))
        os.remove(os.path.join(mut, part + ".manifest.json"))
        with open(os.path.join(mut, part + ".error"), "wb") as f:
            f.write(REFUSAL)
    return plant


def as_control(part):
    def plant(mut, ctl):
        shutil.rmtree(os.path.join(mut, part))
        shutil.copytree(os.path.join(ctl, part), os.path.join(mut, part))
    return plant


def drop_sign(part, name, pattern):
    """The first negative key of the part's Lean file `name` read as positive (pattern: the key's text, group 1 its digits)."""
    def plant(mut, ctl):
        f = os.path.join(mut, part, name)
        text = open(f, encoding="utf-8").read()
        new, n = re.subn(pattern, lambda m: m.group(0).replace("-" + m.group(1), m.group(1)).replace("(" + m.group(1) + "#32)", m.group(1) + "#32"),
                         text, count=1)
        assert n == 1 and new != text, (part, name)
        open(f, "w", encoding="utf-8").write(new)
    return plant


def one_line_more(part):
    def plant(mut, ctl):
        with open(os.path.join(mut, part, "Funs.lean"), "a", encoding="utf-8") as f:
            f.write("-- a line the bug does not write\n")
    return plant


def gone(part):
    def plant(mut, ctl):
        shutil.rmtree(os.path.join(mut, part))
        os.remove(os.path.join(mut, part + ".ir.json"))
        os.remove(os.path.join(mut, part + ".manifest.json"))
    return plant


def main():
    jp = sys.argv[1]
    ctl = dumps5.parts(os.path.join(jp, "control-ir", "dump"))
    # a part with a switch and no negative key: the first by name
    plain = None
    for p in sorted(ctl):
        raw = dumps5.read(ctl[p] + ".ir.json")
        doc = json.loads(raw) if raw else None
        if doc and any(n.get("k") == "switch" for n in dumps5.nodes(doc)) and not dumps5.has_negative_key(doc):
            plain = p
            break
    parts = [SW2, SWT, LOOKUP, NEG_ECJ, NEG_KT] + ([plain] if plain else [])
    missing = [p for p in parts if p not in ctl]
    if missing or plain is None:
        fail(f"the kept dumps have no part {missing or 'with a switch and no negative key'}")
        print(f"signplants5: {fails} failure(s)")
        return 1
    for p in (LOOKUP, NEG_ECJ, NEG_KT):
        doc = json.loads(dumps5.read(ctl[p] + ".ir.json"))
        if not dumps5.has_negative_key(doc) or dumps5.has_sign_kept_switch(doc):
            fail(f"{p} is no part whose negative keys the mutant reads as written: the plants W1, W5, W6 and W8 need another part")
    n, out, got = judge(jp, parts, None)
    if n or sorted(got) != [SW2, SWT]:
        fail(f"K1: as they are: {n} failure(s), changed {sorted(got)}, want {[SW2, SWT]}:\n{out}")
    else:
        print(f"ok   K1 as they are: {len(parts)} parts, no failure, the two with the construct change: {', '.join(sorted(got))}")
    plants = [
        ("W1 LookupSwitch the planted validator's refusal (a299d3e00's shape)", refuse(LOOKUP), LOOKUP, "the mutant's part is an error"),
        ("W2 Switches2 the same refusal", refuse(SW2), SW2, "the mutant's part is an error"),
        ("W3 Switches2 as the control's", as_control(SW2), SW2, "unchanged, and the control's document holds a switch the bug reads"),
        ("W4 SwitchThreads as the control's", as_control(SWT), SWT, "unchanged, and the control's document holds a switch the bug reads"),
        ("W5 SwitchNegKeys (ecj): a negative key positive in Funs.lean", drop_sign(NEG_ECJ, "Funs.lean", r"\(-(\d+)#32\)"), NEG_ECJ,
         "holds no construct the bug reads"),
        ("W6 LookupSwitch: a negative key positive in Ir.lean", drop_sign(LOOKUP, "Ir.lean", r'\(\["-(\d+)"'), LOOKUP,
         "holds no construct the bug reads"),
        (f"W7 {plain}: a line more in Funs.lean", one_line_more(plain), plain, "holds no construct the bug reads"),
        ("W8 SwitchNegKeys (kotlinc) not in the mutant's dump", gone(NEG_KT), NEG_KT, "a part of one dump only"),
    ]
    for name, plant, part, words in plants:
        n, out, _ = judge(jp, parts, plant)
        lines = [x for x in out.split("\n") if x.startswith(f"FAIL {V}: {part}: ") and words in x]
        if not lines:
            fail(f"{name}: not caught ({n} failure(s)):\n{out}")
        else:
            print(f"ok   {name}: caught, {n} failure(s), first: {lines[0][len('FAIL ' + V) + 2:][:150]}")
    print(f"signplants5: K1 and {len(plants)} plants, {fails} failure(s)")
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
