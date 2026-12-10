#!/usr/bin/env python3
"""The M5-F3a review, gate part (no JVM): what each of the 21 patches of M5-F3a deletes and adds, by text, as its entry's `bug` reads
(decision "M3-mutkinds", items 1 and 5). review/M3-T18's tools/patches.py checks their shape, their strict apply and the pins of this set's
expected/changed-lines.sha256 and expected/patches.tsv; this reads what the changed lines say.

Usage: patches5.py <repo root> <set dir>          exit 0 when every check passes; each failure is one line `FAIL ...`

For each entry: the file(s) it touches, every deleted line (stripped, in order) and every added line (stripped, in order), with what the
entry's bug makes of them. A rule switched off removes a report or narrows its condition and adds no report; a summary fault moves a
write to a read or drops it; a lifter fault changes the one place the entry names; an IR fault changes one member of the reader, the
writer or one rule of the validator.
"""
import os
import re
import sys

sys.dont_write_bytecode = True
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "M3-T18", "tools"))
import patches as m3  # noqa: E402  (review/M3-T18's parser of a unified diff and of the catalog)

fails = 0


def fail(msg):
    global fails
    fails += 1
    print("FAIL " + msg)


IR = "frontend/ir/src/main/java/achates/ir/"
LIFT = "frontend/lift/src/main/java/achates/lift/Translator.java"
OWN = "frontend/own/src/main/java/achates/own/"
MA = OWN + "MethodAnalysis.java"
BINDING_DEL = [
    "record Binding(boolean nullable, Set<Path> paths, boolean stale) {",
    "return new Binding(nullable || o.nullable, ps, stale || o.stale);",
    "return new Binding(nullable, paths, true);",
]


def binding_add(join):
    return [
        "record Binding(boolean nullable, Set<Path> paths, boolean stale, boolean moved) {",
        "Binding(boolean nullable, Set<Path> paths, boolean stale) {",
        "this(nullable, paths, stale, false);",
        "}",
        f"return new Binding(nullable || o.nullable, ps, stale || o.stale, moved {join} o.moved);",
        "return new Binding(nullable, paths, true, moved);",
    ]


# The return condition of M5-T1b (the frozen clause for S(F), docs/ownership.md section 6 "statics": a static-derived array returned is
# ALIAS_RETURN): each ALIAS_RETURN patch gates the parameter clause alone on `moved`, and leaves the frozen clause as it is. Since M6-T1e
# the check reads an `M(p)` too (section 5's return row: "ALIAS_RETURN reads p as for Ref(p)").
RET = "if ((b.isRef() || b.isMaybe()) && (b.path().root().parameter() || b.path().root().frozen()) && classes.isTracked(result)) {"


def ret_gated(flag):
    return "if ((b.isRef() || b.isMaybe()) && ((b.path().root().parameter() && " + flag + ") || b.path().root().frozen()) && classes.isTracked(result)) {"


# M5-T1b's `write(p, line)` reports STATIC_ARRAY_WRITE for a frozen root: the two `writes` patches keep that call for a frozen root (whose
# shape no W takes: section 4, S(F) has no parameter index) and plant the bug for every other root.
def frozen_else(base, slot, line_arg, else_text):
    """`base` is the path whose root is tested (the array's or the base's own path, the same root as the slot's)."""
    return "if (" + base + ".root().frozen()) { write(" + slot + ", " + line_arg + "); }" + ("" if else_text is None else " else { " + else_text + " }")


MOVE_RET = "return new Binding(b.nullable(), paths, b.stale() || rewritten && !indexOk);"
# Since M6-T1e the flag also crosses KN4's two new binding transfers of State: the non-null refinement keeps it, the conditional move
# (maybeMove, a store into a nullable field) sets it, as the definite move's rewrite does
STATE_DEL = ["Binding next = nonnull ? Binding.ref(p) : Binding.NULL;", "Binding.ref(slot).join(Binding.NULL)));"]
STATE_ADD = ["Binding next = nonnull ? new Binding(false, Set.of(p), false, b.moved()) : Binding.NULL;",
             "new Binding(true, Set.of(slot), false, true)));"]
# Since M6-T1e (KN4 (a′), the universal write) every store and every callee write is the product's write(q): the readings of the two
# `stale` events and the two `writes` entries are made against this body and these three call sites, checked in main()
WRITE_BODY = ["private State write(State st, CallAccess slot, Optional<Integer> line) {",
              'if (slot.argument().root().frozen()) rep("STATIC_ARRAY_WRITE", line);',
              "Shape shape = slot.shape();",
              "if (report && !classFlowsOnly && shape != null) writes.add(shape);",
              "return st.invalidate(slot::covers);",
              "}"]
WRITTEN = "State out = slot == null ? st : write(st, new CallAccess(slot, List.of()), line);"
WRITE_SITES = {WRITTEN: 2, "out = write(out, effect, line);": 1}
# since M6-T1e part 4: the premise of the reading of own-off-null-elements-maybe-null-use (item 5's entry): its line stands in use()
# right before the classification of the binding, so the Ref it makes is the one recorded and returned, and isMaybe is section 4's M(p)
MNU_PREV = 'throw new IllegalStateException(method.id() + ": the local " + x + " is used before it is assigned (V-USE-2)");'
MNU_NEXT = "if (b.isRef() || b.isNull() || b.isMaybe() && permitsNull) {"
MAYBE_BODY = ["boolean isMaybe() {", "return nullable && paths.size() == 1 && !stale;", "}"]


def narrowed(added, deleted):
    """An added line that holds a report is allowed only as a deleted `if (C) rep(...);` with its condition narrowed: `if (C && D) rep(...);`."""
    m = re.fullmatch(r"if \((.*)\) (rep\(.*\);)", added)
    if not m:
        return False
    for d in deleted:
        n = re.fullmatch(r"if \((.*)\) (rep\(.*\);)", d)
        if n and n.group(2) == m.group(2) and m.group(1).startswith(n.group(1) + " && "):
            return True
    return False

# id -> (what the bug is, {file: (deleted, added)}); lines stripped, in patch order
WANT = {
    "ir-reader-long-const-wraps-32": (
        "the reader's `const`: a J value read through (int) of the long, its signed decimal spelled; I as before",
        {IR + "IrReader.java": (
            ['case "const" -> new Ir.Const(type(o), str(o, "value"));'],
            ['case "const" -> new Ir.Const(type(o), type(o) == Ir.Type.J ? Integer.toString((int) Long.parseLong(str(o, "value"))) : str(o, "value"));'])}),
    "ir-reader-switch-key-sign-dropped": (
        "the reader's case keys: a leading '-' dropped before the 32-bit conversion (unsigned: -2147483648 keeps its bits, note N2); "
        "since f81188b29 (M12-S4, round 1's F1) the reader alone: the keys so read are kept only where the switch, so read, still "
        "passes V-SWITCH-1 (no key twice in the switch, the keys of a case ascending, the cases ascending by their first key, each "
        "tested on the keys with the sign dropped), and a switch that would break it is read as written (the conversion as before, "
        "on a second list); no document becomes invalid, the validator is not touched, the body of a case is read once",
        {IR + "IrReader.java": (
            ["keys.add(Integer.parseInt(((Str) k).value()));",
             'cases.add(new Ir.Case(keys, code(arr(c, "body"))));',
             'yield new Ir.Switch(expr(child(o, "selector")), cases, code(arr(o, "default")), line);'],
            ["List<Ir.Case> signed = new ArrayList<>();",
             "boolean ordered = true;",
             "java.util.Set<Integer> seen = new java.util.HashSet<>();",
             "Integer previousFirst = null;",
             "List<Integer> asWritten = new ArrayList<>();",
             "asWritten.add(Integer.parseInt(((Str) k).value()));",
             'int key = Integer.parseUnsignedInt(((Str) k).value().replaceFirst("^-", ""));',
             "if (!seen.add(key) || !keys.isEmpty() && key <= keys.get(keys.size() - 1)) ordered = false;",
             "keys.add(key);",
             "if (previousFirst != null && !keys.isEmpty() && keys.get(0) <= previousFirst) ordered = false;",
             "if (!keys.isEmpty()) previousFirst = keys.get(0);",
             'List<Ir.Code> body = code(arr(c, "body"));',
             "cases.add(new Ir.Case(keys, body));",
             "signed.add(new Ir.Case(asWritten, body));",
             'yield new Ir.Switch(expr(child(o, "selector")), ordered ? cases : signed, code(arr(o, "default")), line);'])}),
    "ir-reader-field-final-from-nullable": (
        "the reader's field record: `final` taken from `nullable`; name, type, nullable, unsigned and the class kind as before",
        {IR + "IrReader.java": (
            ['fields.add(new Ir.FieldRecord(str(f, "name"), str(f, "type"), bool(f, "final"), bool(f, "nullable"), bool(f, "unsigned")));'],
            ['fields.add(new Ir.FieldRecord(str(f, "name"), str(f, "type"), bool(f, "nullable"), bool(f, "nullable"), bool(f, "unsigned")));'])}),
    "ir-writer-switch-keys-text-order": (
        "the writer: the keys of a case as sorted strings, the cases by that first string; bodies with their case",
        {IR + "IrWriter.java": (
            ["expanded(sb, depth + 1, w.cases(), (b, c, dd) -> {",
             "for (int k = 0; k < c.keys().size(); k++) {",
             "b.append(k == 0 ? \"\" : \",\").append('\"').append(c.keys().get(k)).append('\"');"],
            ["expanded(sb, depth + 1, w.cases().stream()",
             ".sorted(java.util.Comparator.comparing(c -> c.keys().stream().map(String::valueOf).sorted().findFirst().orElseThrow()))",
             ".toList(), (b, c, dd) -> {",
             "List<String> keys = c.keys().stream().map(String::valueOf).sorted().toList();",
             "for (int k = 0; k < keys.size(); k++) {",
             "b.append(k == 0 ? \"\" : \",\").append('\"').append(keys.get(k)).append('\"');"])}),
    "ir-validator-nn1-adjacent-only": (
        "the guard: for V-NN-1 only the statement just before; V-DIV-1, V-IDX-1, V-NEW-1 search as before",
        {IR + "IrValidator.java": (
            ["for (int j = index - 1; j >= 0; j--) {"],
            ['for (int j = index - 1; j >= 0 && (!rule.equals("V-NN-1") || j == index - 1); j--) {'])}),
    "ir-validator-div1-kill-by-read": (
        "the guard: for V-DIV-1 a statement's local reads join its writes; the other rules as before",
        {IR + "IrValidator.java": (
            ["for (String w : writes(s)) {"],
            ["Set<String> touched = new HashSet<>(writes(s));", 'if (rule.equals("V-DIV-1")) {', "reads(s, touched);", "}",
             "for (String w : touched) {"])}),
    "lift-no-freshness-store": (
        "L3 off for istore/lstore (store) and iinc (increment): the materialization of pending readers deleted; astore's kept (storeReference)",
        {LIFT: (
            ["boolean exists = variables.containsKey(new SlotKey(slot, type));", "if (exists) {", "materializeReading(name);",
             "} // else a first use: no pending entry can read a local that does not exist yet", "materializeReading(name);"],
            [])}),
    "lift-iinc-immediate-unsigned": (
        "L6: the immediate of a three-byte iinc masked to 0..255; a six-byte wide iinc as before",
        {LIFT: (
            ["Ir.Expr sum = new Ir.Binop(Ir.BinOp.iadd, new Ir.Load(new Ir.LocalPlace(name)), new Ir.Const(Ir.Type.I, Integer.toString(insn.incr)));"],
            ["Ir.Expr sum = new Ir.Binop(Ir.BinOp.iadd, new Ir.Load(new Ir.LocalPlace(name)), new Ir.Const(Ir.Type.I, Integer.toString("
             "i + 1 < code.size() && code.offset[i + 1] - code.offset[i] == 3 ? insn.incr & 0xff : insn.incr)));"])}),
    "lift-icmp-operands-swapped": (
        "L16: the operands exchanged for if_icmplt..if_icmple (opcodes 161-164); if_icmpeq/ne and the one-operand forms as before",
        {LIFT: (
            ["operands.add(left);", "operands.add(right);"],
            ["boolean ordered = op >= Opcodes.IF_ICMPLT;", "operands.add(ordered ? right : left);", "operands.add(ordered ? left : right);"])}),
    "lift-iushr-as-ishr": (
        "the operation table: IUSHR and LUSHR mapped to ishr and lshr; the other shifts as before",
        {LIFT: (
            ["case Opcodes.IUSHR -> binary(i, Ir.BinOp.iushr);", "case Opcodes.LUSHR -> binary(i, Ir.BinOp.lushr);"],
            ["case Opcodes.IUSHR -> binary(i, Ir.BinOp.ishr);", "case Opcodes.LUSHR -> binary(i, Ir.BinOp.lshr);"])}),
    "own-off-alias-return-params-borrowed": (
        "ALIAS_RETURN only for a binding that may have been moved (a flag of the binding, or at joins, set where a move rewrites a path; "
        "kept by the refinement, set by the conditional move)",
        {OWN + "Binding.java": (BINDING_DEL, binding_add("||")),
         OWN + "State.java": (STATE_DEL, STATE_ADD),
         MA: ([RET, MOVE_RET],
              [ret_gated("b.moved()"),
               "return new Binding(b.nullable(), paths, b.stale() || rewritten && !indexOk, b.moved() || rewritten);"])}),
    "own-off-alias-return-fresh-moved": (
        "ALIAS_RETURN not for a binding definitely moved (a flag, and at joins, set where a move rewrites every path of it; kept by the "
        "refinement, set by the conditional move)",
        {OWN + "Binding.java": (BINDING_DEL, binding_add("&&")),
         OWN + "State.java": (STATE_DEL, STATE_ADD),
         MA: ([RET, MOVE_RET],
              [ret_gated("!b.moved()"),
               "return new Binding(b.nullable(), paths, b.stale() || rewritten && !indexOk, b.moved() || "
               "(!b.paths().isEmpty() && b.paths().stream().allMatch(p -> p.root().equals(moved))));"])}),
    "own-off-null-elements-return": (
        "NULL_ELEMENTS off at a return: `const null`, a Null local and an M local (since M6-T1e: every return read as 5.0 reads a flagged "
        "one, so a stale or two-path value keeps AMBIGUOUS_PATH alone); ALIAS_RETURN and other uses as before",
        {MA: (['case Ir.Const k -> { if (!SlotFlags.nullable(method.ret())) rep("NULL_ELEMENTS", x.line()); }',
               "boolean nullable = SlotFlags.nullable(method.ret());"],
              ["case Ir.Const k -> { }", "boolean nullable = true;"])}),
    "own-off-null-elements-store": (
        "NULL_ELEMENTS off for a row store of `const null` or a Null local (since M6-T1e: storeValue's two reports narrowed to the field "
        "store's code); the field store's NULLABLE_FIELD and a maybe-null value's report at its use as before",
        {MA: (["if (!nullable) rep(code, line);", "if (binding.isNull() && !nullable) rep(code, line);"],
              ['if (!nullable && !code.equals("NULL_ELEMENTS")) rep(code, line);',
               'if (binding.isNull() && !nullable && !code.equals("NULL_ELEMENTS")) rep(code, line);'])}),
    "own-off-null-elements-maybe-null-use": (
        "(since M6-T1e, item 5's entry) a use that permits no null and whose code is NULL_ELEMENTS takes an M(p) (nullable, one path, not "
        "stale: Binding.isMaybe) as Ref(p), before the use is classified, so it is recorded and returned as that Ref; the null tests "
        "(permitsNull) and NULLABLE_FIELD uses as before",
        {MA: ([],
              ['if (!permitsNull && b.isMaybe() && maybeNullCode.equals("NULL_ELEMENTS")) b = Binding.ref(b.path());'])}),
    "own-off-ambiguous-path-merge": (
        "a use of a non-stale binding with two or more paths takes the first path (nullable kept); stale bindings as before",
        {MA: ([],
              ["if (b.paths().size() >= 2 && !b.stale()) {", "b = new Binding(b.nullable(), Set.of(b.paths().iterator().next()), false);", "}"])}),
    "own-off-ambiguous-path-slot-write-stale": (
        "event 2 off: write(q), the one route of every store and callee write since M6-T1e, stales no covered binding (it still ends the "
        "holds of the slots it covers, KN4's partition); W, STATIC_ARRAY_WRITE, events 1 and 3 and the move's rebinding as before",
        {MA: (["return st.invalidate(slot::covers);"], ["return st.transform(b -> b, p -> slot.covers(p) ? null : p);"])}),
    "own-off-ambiguous-path-index-assign-stale": (
        "event 1 off: an assignment stales no binding whose path's index mentions the local (since M6-T1e the holds of such slots still end)",
        {MA: (["return st.invalidate(p -> stepsMention(Binding.ref(p), z));"],
              ["return st.transform(b -> b, p -> stepsMention(Binding.ref(p), z) ? null : p);"])}),
    "own-summary-writes-store-readonly": (
        "a scalar store into an element or a field: read(slot) for write(q) unless the root is frozen (STATIC_ARRAY_WRITE kept; a scalar "
        "slot covers no binding, so `out = st` is write(q)'s state); reference stores, the move, the copy and calls as before",
        {MA: ([WRITTEN, WRITTEN],
              ["State out;", "if (!reference && slot != null && !slot.root().frozen()) {", "read(slot);", "out = st;",
               "} else out = slot == null ? st : write(st, new CallAccess(slot, List.of()), line);",
               "State out;", "if (!type.isReference() && slot != null && !slot.root().frozen()) {", "read(slot);", "out = st;",
               "} else out = slot == null ? st : write(st, new CallAccess(slot, List.of()), line);"])}),
    "own-summary-writes-last-param-readonly": (
        "the manifest's writes (and returns.updated, the same list) lose their last name when they have two; the summary as before",
        {OWN + "OwnChecker.java": ([], ["if (writes.size() >= 2) {", "writes.remove(writes.size() - 1);", "}"])}),
    "own-summary-writes-move-readonly": (
        "the copy and the move (storeElem's fresh-root move; storeField's value-class copy, fresh-root move and conditional move): no "
        "write(q) unless the slot's root is frozen (STATIC_ARRAY_WRITE kept), so no W and no covered binding stale (the covered holds end); "
        "the move's rebinding, scalar, null and refused stores and calls as before",
        {MA: ([WRITTEN, WRITTEN],
              ["boolean moves = reference && value.isRef() && value.path().root().allocation() && value.path().parts().isEmpty();",
               "State out = slot == null ? st : moves && !slot.root().frozen()",
               "? st.transform(b -> b, q -> covered(slot, q) ? null : q) : write(st, new CallAccess(slot, List.of()), line);",
               "boolean moves = type.isReference() && (value.isRef() || value.isMaybe() && nullable)",
               "&& (classes.isValueClass(type) || value.path().root().allocation() && value.path().parts().isEmpty());",
               "State out = slot == null ? st : moves && !slot.root().frozen()",
               "? st.transform(b -> b, q -> covered(slot, q) ? null : q) : write(st, new CallAccess(slot, List.of()), line);"])}),
}


def main():
    root, setdir = os.path.abspath(sys.argv[1]), os.path.abspath(sys.argv[2])
    entries = {e["id"]: e for e in m3.catalog_entries(os.path.join(root, "mutation/catalog.toml"))}
    pinned = set()
    for line in open(os.path.join(setdir, "expected/changed-lines.sha256"), encoding="utf-8"):
        if line.strip() and not line.startswith("#"):
            pinned.add(line.split("  ", 1)[1].strip())
    if pinned != set(WANT):
        fail(f"the pins and this reading name different entries: {sorted(pinned ^ set(WANT))}")
    for pid, (what, files) in WANT.items():
        e = entries.get(pid)
        if e is None or e.get("kind") != "java-patch":
            fail(f"{pid}: no java-patch entry in the catalog")
            continue
        comp = e.get("component")
        if not all(f.startswith(f"frontend/{comp}/") for f in files):
            fail(f"{pid}: component {comp} but the reading names {sorted(files)}")
        text = open(os.path.join(root, "mutation/patches", pid + ".patch"), encoding="utf-8").read()
        parsed = {path: hunks for path, hunks in m3.parse_patch(text)}
        if set(parsed) != set(files):
            fail(f"{pid}: touches {sorted(parsed)}, the reading {sorted(files)}")
            continue
        ok = True
        for path, (dels, adds) in files.items():
            got_d = [l.strip() for h in parsed[path] for t, l in h if t == "-"]
            got_a = [l.strip() for h in parsed[path] for t, l in h if t == "+"]
            if got_d != dels:
                fail(f"{pid}: {os.path.basename(path)} deletes {got_d}; the reading ({what}) deletes {dels}")
                ok = False
            if got_a != adds:
                fail(f"{pid}: {os.path.basename(path)} adds {got_a}; the reading ({what}) adds {adds}")
                ok = False
            if any(re.search(r"\brep\(", l) and not narrowed(l, got_d) for l in got_a):
                fail(f"{pid}: adds a report; no entry of M5-F3a adds one (a report's condition may only be narrowed)")
                ok = False
        if ok:
            print(f"ok   {pid}: {what}")
    # since M6-T1e: the premise of the readings of the `stale` and `writes` entries, the product's write(q) and its three call sites
    src = [l.strip() for l in open(os.path.join(root, MA), encoding="utf-8").read().split("\n")]
    starts = [i for i, l in enumerate(src) if l == WRITE_BODY[0]]
    if len(starts) != 1 or src[starts[0]:starts[0] + len(WRITE_BODY)] != WRITE_BODY:
        fail("the product's write(q) is not the body the readings were made against (WRITE_BODY): read them again")
    for site, n in WRITE_SITES.items():
        if src.count(site) != n:
            fail(f"the product calls write(q) as {site!r} {src.count(site)} time(s), not {n}: read the readings again")
    calls = [l for l in src if re.search(r"\bwrite\(", l) and l != WRITE_BODY[0] and not l.startswith(("*", "/"))]
    if len(calls) != sum(WRITE_SITES.values()):
        fail(f"the product calls write(q) {len(calls)} time(s), not the {sum(WRITE_SITES.values())} the readings name: read them again")
    mnu = "own-off-null-elements-maybe-null-use"
    hunks = [h for path, hs in m3.parse_patch(open(os.path.join(root, "mutation/patches", mnu + ".patch"), encoding="utf-8").read())
             for h in hs]
    at = [(h, i) for h in hunks for i, (t, l) in enumerate(h) if t != " "]
    before = [l.strip() for t, l in at[0][0][:at[0][1]]] if len(at) == 1 else []
    after = [l.strip() for t, l in at[0][0][at[0][1] + 1:]] if len(at) == 1 else []
    if before[-2:] != [MNU_PREV, "}"] or after[:1] != [MNU_NEXT]:
        fail(f"{mnu}: its added line is not right after use()'s V-USE-2 throw and right before its classification ({MNU_NEXT!r})")
    bsrc = [l.strip() for l in open(os.path.join(root, OWN + "Binding.java"), encoding="utf-8").read().split("\n")]
    k = [i for i, l in enumerate(bsrc) if l == MAYBE_BODY[0]]
    if len(k) != 1 or bsrc[k[0]:k[0] + 3] != MAYBE_BODY:
        fail(f"{mnu}: the product's Binding.isMaybe is not section 4's M(p) as the reading was made against (MAYBE_BODY): read it again")
    print(f"patches5: {len(WANT)} patches read, {fails} failure(s)")
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
