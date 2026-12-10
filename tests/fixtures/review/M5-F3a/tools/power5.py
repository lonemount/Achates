#!/usr/bin/env python3
"""The power of the M5-F3a probes (not product code; --deep): wrong versions of the patches, each crossing a boundary that its entry draws,
must each change the probes' table (tools/probes5.py) from the table of the patch it was made from (expected/plant.tsv).

Usage: power5.py <repo root> <set dir> <work dir> <lib dir> <classes> <own ids> <lift ids> <statics ir.json>    exit 0 when every wrong version is seen

Each wrong version replaces one changed line of a patch by text (the replacement must hit exactly once, or, given as (text, k, n), the
k-th of exactly n added lines that hold the text), runs through tools/Plant5.java in
one JVM, and its rows (renamed to the original's variant) must differ from the original's. Two of them are the builder's own first
versions (docs/notes/m5-f3a-patches.md): the fresh-moved flag joined by `||`, and the switch keys parsed with Integer.parseInt. Two are the
re-bases of the ALIAS_RETURN patches on M5-T1b that would have gated the frozen clause too (seen by tools/Statics5.java's document).
"""
import os
import subprocess
import sys

sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import probes5  # noqa: E402

# name -> (patch, old text, new text, the boundary it crosses)
WRONG = {
    "w-fm-or": ("own-off-alias-return-fresh-moved", "moved && o.moved", "moved || o.moved",
                "fresh-moved with may-moved joins: a borrowed/moved join at one path loses ALIAS_RETURN (mixedJoin)"),
    "w-pb-and": ("own-off-alias-return-params-borrowed", "moved || o.moved", "moved && o.moved",
                 "params-borrowed with definitely-moved joins: a borrowed/moved join loses ALIAS_RETURN"),
    "w-pb-frozen": ("own-off-alias-return-params-borrowed", "((b.path().root().parameter() && b.moved()) || b.path().root().frozen())",
                    "(b.path().root().parameter() || b.path().root().frozen()) && b.moved()",
                    "the re-base that gates the frozen clause too: a static table returned loses ALIAS_RETURN (Statics5 retTable)"),
    "w-fm-frozen": ("own-off-alias-return-fresh-moved", "((b.path().root().parameter() && !b.moved()) || b.path().root().frozen())",
                    "(b.path().root().parameter() || b.path().root().frozen()) && !b.moved()",
                    "the re-base that gates the frozen clause too: a fresh row moved into a table and returned loses ALIAS_RETURN (Statics5 moveRet)"),
    "w-pb-all": ("own-off-alias-return-params-borrowed", "(b.path().root().parameter() && b.moved())", "(b.path().root().parameter() && false)",
                 "ALIAS_RETURN off for every parameter-rooted return, the moved ones too (the frozen clause kept)"),
    # (since M6-T1e part 4: the patch from item 5's entry; each wrong version crosses one boundary the entry draws)
    "w-mnu-field": ("own-off-null-elements-maybe-null-use", ' && maybeNullCode.equals("NULL_ELEMENTS")', "",
                    "a maybe-null value stored into a field taken as usable too (NULLABLE_FIELD is another code: fieldMaybe)"),
    "w-mnu-tests": ("own-off-null-elements-maybe-null-use", "if (!permitsNull && ", "if (",
                    "the null tests' M taken as Ref too: check.nonnull no longer refines, so a later field store of it is refused "
                    "(fieldAfterCheck)"),
    "w-mnu-stale": ("own-off-null-elements-maybe-null-use", "b.isMaybe() && maybeNullCode.equals(\"NULL_ELEMENTS\")) b = Binding.ref(b.path());",
                    "b.nullable() && b.paths().size() == 1 && maybeNullCode.equals(\"NULL_ELEMENTS\")) b = Binding.ref(b.paths().iterator().next());",
                    "a stale binding of one path taken as usable too (staleMaybe)"),
    "w-mnu-paths": ("own-off-null-elements-maybe-null-use", "b.isMaybe() && maybeNullCode.equals(\"NULL_ELEMENTS\")) b = Binding.ref(b.path());",
                    "b.nullable() && !b.stale() && !b.paths().isEmpty() && maybeNullCode.equals(\"NULL_ELEMENTS\")) "
                    "b = Binding.ref(b.paths().iterator().next());",
                    "a nullable binding of two paths taken as its first path too (mergeMaybe)"),
    # (since M6-T1e the patch reads every return as a flagged one: the plant keeps the flag for a Null local alone)
    "w-ner-maybe": ("own-off-null-elements-return", "boolean nullable = true;", "boolean nullable = !st.get(p.name()).isMaybe();",
                    "a maybe-null return still rejected (the entry switches it off with Null)"),
    "w-apm-nullable": ("own-off-ambiguous-path-merge", "new Binding(b.nullable(), ", "new Binding(false, ",
                       "the merge's nullable flag dropped too (NULL_ELEMENTS of a maybe-null merge lost)"),
    # (since M6-T1e every write is write(q): a callee's write through a shape is the one with a suffix)
    "w-sws-call": ("own-off-ambiguous-path-slot-write-stale", "return st.transform(b -> b, p -> slot.covers(p) ? null : p);",
                   "return st.transform(b -> slot.suffix().isEmpty() ? b : (b.paths().stream().anyMatch(slot::covers) ? b.makeStale() : b), "
                   "p -> slot.covers(p) ? null : p);",
                   "a call's write still ends the paths it covers (staleCall)"),
    "w-lpr-first": ("own-summary-writes-last-param-readonly", "writes.remove(writes.size() - 1);", "writes.remove(0);",
                    "the first written parameter dropped, not the last"),
    # (since M6-T1e the port ends the covered holds alone, in storeElem's and storeField's same line: the first is storeElem's)
    "w-mro-cover": ("own-summary-writes-move-readonly", ("? st.transform(b -> b, q -> covered(slot, q) ? null : q)", 0, 2),
                    "? st.invalidate(q -> covered(slot, q))",
                    "the move still ends the covered paths (staleMove stays rejected)"),
    "w-iinc-wide": ("lift-iinc-immediate-unsigned", "code.offset[i + 1] - code.offset[i] == 3 ? insn.incr & 0xff : insn.incr",
                    "true ? insn.incr & 0xff : insn.incr", "the wide iinc's immediate masked too (subWide)"),
    "w-icmp-eq": ("lift-icmp-operands-swapped", "op >= Opcodes.IF_ICMPLT", "op >= Opcodes.IF_ICMPEQ",
                  "if_icmpeq and if_icmpne swapped too (an equivalent change for the values, seen in the IR)"),
    "w-fresh-iinc": ("lift-no-freshness-store", None, None, "iinc keeps its materialization (selfInc as before)"),
    # (M12-S4, round 2's step: since f81188b29 the patch is the reader alone and holds the unsigned conversion on one added line again,
    # so the plain text as before a299d3e00; no variant refuses the whole document, and the boundary is seen at reread, where the
    # reader throws on swMin's key. w-sign-unordered is new with the entry's new clause: the order test dropped, the first form of
    # the patch (before a299d3e00), swNegs's keys read as 30, 2, 1 and the read document invalid)
    "w-sign-parseint": ("ir-reader-switch-key-sign-dropped", "Integer.parseUnsignedInt(", "Integer.parseInt(",
                        "the builder's first version: the stripped -2147483648 does not parse (swMin)"),
    "w-sign-unordered": ("ir-reader-switch-key-sign-dropped", "ordered ? cases : signed", "cases",
                         "the sign dropped where the keys, so read, break V-SWITCH-1 too (swNegs: -30, -2, -1 read as 30, 2, 1)"),
    "w-writer-keys": ("ir-writer-switch-keys-text-order", ".sorted(java.util.Comparator.comparing(c -> c.keys().stream().map(String::valueOf).sorted().findFirst().orElseThrow()))",
                      ".sorted(java.util.Comparator.comparing(c -> 0))", "the cases kept in order, only the keys of a case sorted (swText)"),
    "w-div-all": ("ir-validator-div1-kill-by-read", 'if (rule.equals("V-DIV-1")) {', "if (true) {",
                  "reads join the writes for every rule (V-NN-1 after a check.index that reads the array: load0)"),
    "w-const-unsigned": ("ir-reader-long-const-wraps-32", "Integer.toString((int) Long.parseLong(", "Integer.toUnsignedString((int) Long.parseLong(",
                         "the low 32 bits not sign-extended (2147483648 read as itself)"),
}


def make(root, work, name, pid, old, new):
    text = open(os.path.join(root, "mutation/patches", pid + ".patch"), encoding="utf-8").read()
    lines = text.split("\n")
    if name == "w-fresh-iinc":
        # keep increment's materializeReading: its hunk (the last, which deletes only that line) is left out (git refuses a hunk with no change)
        hunk = max(i for i, l in enumerate(lines) if l.startswith("@@"))
        if "private void increment(" not in lines[hunk + 1] or sum(1 for l in lines[hunk:] if l.startswith(("+", "-"))) != 1:
            return None, f"{name}: the last hunk of {pid} is not increment's one deletion"
        lines = lines[:hunk] + [""]
    else:
        old, k, n = old if isinstance(old, tuple) else (old, 0, 1)
        hits = [i for i, l in enumerate(lines) if l.startswith(("+", "-")) and not l.startswith(("+++", "---")) and old in l]
        plus = [i for i in hits if lines[i].startswith("+")]
        if len(plus) != n:
            return None, f"{name}: `{old}` is on {len(plus)} added line(s) of {pid}, not {n}"
        lines[plus[k]] = lines[plus[k]].replace(old, new)
    out = os.path.join(work, name + ".patch")
    open(out, "w", encoding="utf-8").write("\n".join(lines))
    return out, None


def main():
    root, setdir, work, lib, classes, own_ids, lift_ids, statics = [os.path.abspath(a) for a in sys.argv[1:9]]
    os.makedirs(work, exist_ok=True)
    fails = 0
    files = []
    for name, (pid, old, new, why) in WRONG.items():
        f, err = make(root, work, name, pid, old, new)
        if err:
            print("FAIL " + err)
            fails += 1
        else:
            files.append(f)
    plant = os.path.join(work, "plant")
    # Plant5 lifts in its own JVM: compiled and started with java -cp (the source-file launcher's --add-modules=ALL-DEFAULT is outside
    # L38.4's closed list, which every link reads since M5-T1-f1).
    pcls = os.path.join(work, "plant5")
    c = subprocess.run(["javac", "-J-XX:TieredStopAtLevel=1", "-J-XX:+UseSerialGC", "-J-XX:ActiveProcessorCount=1", "-nowarn", "-d", pcls,
                        os.path.join(setdir, "tools/Plant5.java")], capture_output=True, text=True)
    if c.returncode != 0:
        print(c.stdout[-2000:] + c.stderr[-2000:])
        print("FAIL tools/Plant5.java does not compile")
        return 1
    jvm = ["java", "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC", "-XX:-UsePerfData", "-XX:ActiveProcessorCount=1", "-cp", pcls, "Plant5"]
    r = subprocess.run(jvm + ["--statics", statics, root, lib, plant, classes, own_ids, lift_ids] + files,
                       capture_output=True, text=True)
    if r.returncode != 0:
        print(r.stdout[-2000:] + r.stderr[-2000:])
        print("FAIL tools/Plant5.java on the wrong versions")
        return 1
    rows = probes5.table(plant)
    want = [tuple(l.split("\t")) for l in open(os.path.join(setdir, "expected/plant.tsv"), encoding="utf-8").read().split("\n")
            if l and not l.startswith("#")]
    for name, (pid, old, new, why) in WRONG.items():
        if not os.path.isdir(os.path.join(plant, name)):
            continue
        mine = sorted((k, w, x) for k, v, w, x in rows if v == name)
        orig = sorted((k, w, x) for k, v, w, x in want if v == pid)
        if mine == orig:
            print(f"FAIL {name} ({why}): the probes' table is the one of {pid}: the probes do not see the boundary")
            fails += 1
        else:
            gone, new_rows = [x for x in orig if x not in mine], [x for x in mine if x not in orig]
            print(f"ok   {name}: seen ({len(gone)} row(s) of {pid} gone, {len(new_rows)} new; first: {(gone + new_rows)[0][1]}) — {why}")
    print(f"power5: {len(WRONG)} wrong versions, {fails} failure(s)")
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
