"""M8-T5u review plants: mutants of lean/AchatesProof/Templates.lean (checkBindings, moduleOf).

plants.py list                      the rows: <name> <builder> <set>, where each is `pass` or `fail` (the expected outcome of the
                                    builder's two test modules together, and of this set's modules)
plants.py apply <name> <in> <out>   writes the mutant of <in> to <out>; exit 1 when an edit does not apply
"""
import sys

# name: (builder, set, [(old, new), ...]); every old text must occur in the branch's Templates.lean.
ROWS = {
    "null": ("pass", "pass", [("Printed names occur only in explanations", "Printed names (null edit) occur only in explanations")]),
    "noStatementModule": ("fail", "fail", [("witness.theoremName == decl && moduleOf env w == moduleOf env decl", "witness.theoremName == decl")]),
    "noWitnessModule": ("fail", "fail", [("(templateAttr.getParam? env d).isSome &&\n          moduleOf env d == moduleOf env decl", "(templateAttr.getParam? env d).isSome")]),
    "unescapedText": ("pass", "fail", [
        ("witness.theoremName == decl && moduleOf", "witness.theoremName.toString (escape := false) == decl.toString (escape := false) && moduleOf"),
        ("d == witness.theoremName && (templateAttr", "d.toString (escape := false) == witness.theoremName.toString (escape := false) && (templateAttr")]),
    "blankedText": ("pass", "fail", [
        ("def checkBindings", "private def blank (n : Name) : String := n.toString.map fun c => if c == '\\t' || c == '\\n' then ' ' else c\n\ndef checkBindings"),
        ("witness.theoremName == decl && moduleOf", "blank witness.theoremName == blank decl && moduleOf"),
        ("d == witness.theoremName && (templateAttr", "blank d == blank witness.theoremName && (templateAttr")]),
    "anonymousMain": ("fail", "fail", [("  | none => env.mainModule\n\nprivate def isModelModule", "  | none => .anonymous\n\nprivate def isModelModule")]),
    "moduleRoot": ("fail", "fail", [
        ("moduleOf env w == moduleOf env decl", "(moduleOf env w).getRoot == (moduleOf env decl).getRoot"),
        ("moduleOf env d == moduleOf env decl", "(moduleOf env d).getRoot == (moduleOf env decl).getRoot")]),
    "modulePrefix": ("pass", "fail", [
        ("moduleOf env w == moduleOf env decl", "((moduleOf env decl).isPrefixOf (moduleOf env w) || (moduleOf env w).isPrefixOf (moduleOf env decl))"),
        ("moduleOf env d == moduleOf env decl", "((moduleOf env d).isPrefixOf (moduleOf env decl) || (moduleOf env decl).isPrefixOf (moduleOf env d))")]),
    "namespace": ("fail", "fail", [
        ("moduleOf env w == moduleOf env decl", "w.getPrefix == decl.getPrefix"),
        ("moduleOf env d == moduleOf env decl", "d.getPrefix == decl.getPrefix")]),
    "statementsFirst": ("fail", "fail", [("  return failures\n\n@[command_elab achatesTheorem]",
        "  return failures.filter (fun p => (templateAttr.getParam? env p.1).isSome) ++ failures.filter (fun p => (templateAttr.getParam? env p.1).isNone)\n\n@[command_elab achatesTheorem]")]),
    "wholeEnvironment": ("fail", "fail", [("      let hasWitness := verified.any fun w =>", "      let hasWitness := (env.constants.toList.map (·.1)).any fun w =>")]),
    "absentStatement": ("fail", "fail", [("      unless hasStatement do", "      unless hasStatement || !verified.contains witness.theoremName do")]),
    "unescapedReason": ("fail", "fail", [(
        's!"theorem {decl} has no witness: no verified declaration of its module carries achates_witness_of {decl}"',
        's!"theorem {decl.toString (escape := false)} has no witness: no verified declaration of its module carries achates_witness_of {decl.toString (escape := false)}"')]),
    "firstPairOnly": ("fail", "fail", [
        ("        failures := failures.push (decl,\n          s!\"theorem", "        if failures.isEmpty then failures := failures.push (decl,\n          s!\"theorem"),
        ("        failures := failures.push (decl,\n          s!\"witness", "        if failures.isEmpty then failures := failures.push (decl,\n          s!\"witness")]),
    # Not a defect: the text is read as one pair per entry of the list; nothing here pins a duplicated entry.
    "dedupPairs": ("pass", "pass", [("  return failures\n\n@[command_elab achatesTheorem]",
        "  return failures.foldl (fun acc p => if acc.any (·.1 == p.1) then acc else acc.push p) #[]\n\n@[command_elab achatesTheorem]")]),
}

if __name__ == "__main__":
    if sys.argv[1:2] == ["list"]:
        for name, (b, s, _) in ROWS.items():
            print(name, b, s)
    elif sys.argv[1:2] == ["apply"] and len(sys.argv) == 5:
        text = open(sys.argv[3], encoding="utf-8").read()
        for old, new in ROWS[sys.argv[2]][2]:
            if text.count(old) != 1:
                sys.exit(f"plants.py: {sys.argv[2]}: the edit's text occurs {text.count(old)} times")
            text = text.replace(old, new)
        open(sys.argv[4], "w", encoding="utf-8").write(text)
    else:
        sys.exit(__doc__)
