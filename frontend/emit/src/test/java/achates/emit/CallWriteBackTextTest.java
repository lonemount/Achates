package achates.emit;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import achates.ir.IrReader;
import achates.ir.IrWriter;
import achates.own.Manifest;
import achates.own.OwnChecker;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** F1 (c) and F2: literal call/write-back lines from naming's Closed class trees. */
@Tag("fast")
class CallWriteBackTextTest {
    private static final Optional<Integer> LINE = Optional.empty();
    private static final Ir.Type A = type("A"), S = type("S"), HA = type("HA"), HH = type("HH");
    private static Ir.Type type(String name) { return new Ir.ClassType("r." + name); }
    private static Ir.Param param(String name, Ir.Type type) { return new Ir.Param(name, type, false, false); }
    private static Ir.Expr load(String name) { return new Ir.Load(new Ir.LocalPlace(name)); }
    private static Ir.Expr integer(int n) { return new Ir.Const(Ir.Type.I, Integer.toString(n)); }
    private static Ir.Code check(String name) { return new Ir.CheckNonNull(new Ir.LocalPlace(name), LINE); }
    private static Ir.FieldPlace field(String base, String owner, String name) {
        return new Ir.FieldPlace(new Ir.LocalPlace(base), "r." + owner, name);
    }
    private static Ir.Call call(String name, String desc, Ir.Expr... args) {
        return new Ir.Call("r.Use#" + name + desc, List.of(args), Optional.empty());
    }
    private static Ir.Method method(String name, String desc, List<Ir.Param> params, List<Ir.Local> locals, List<Ir.Code> body) {
        return new Ir.Lifted("r.Use#" + name + desc, Ir.Compiler.assembler, params, new Ir.Ret(Ir.Type.I, false, false), locals, body);
    }
    private static Ir.ClassRecord leaf(String name, String parent, String field, String desc) {
        return new Ir.ClassRecord("r." + name, Ir.ClassKind.FINAL, parent,
                field == null ? List.of() : List.of(new Ir.FieldRecord(field, desc, false, false, false)));
    }

    private static String function(String name) throws Exception {
        List<Ir.Method> methods = new ArrayList<>();
        List<Ir.Code> update = List.of(check("a"), new Ir.Store(field("a", "A", "x"), integer(7), LINE),
                new Ir.Return(integer(1), LINE));
        methods.add(method("incA", "(Lr/A;)I", List.of(param("a", A)), List.of(), update));
        methods.add(method("setS", "(Lr/S;)I", List.of(param("s", S)), List.of(new Ir.Local("a", A)), List.of(
                new Ir.If(new Ir.Cmp(Ir.CmpOp.icmpne, new Ir.Test("r.A", load("s")), integer(0)),
                        List.of(new Ir.Assign("a", load("s"), true, LINE), update.get(0), update.get(1), update.get(2)),
                        List.of(new Ir.Return(integer(0), LINE)), LINE))));
        for (String caller : List.of("viaField", "viaVariantField", "viaDeep")) {
            boolean deep = caller.equals("viaDeep");
            List<Ir.Code> body = new ArrayList<>();
            List<Ir.Local> locals = new ArrayList<>();
            body.add(check(deep ? "g" : "h"));
            if (deep) {
                locals.add(new Ir.Local("h", HA));
                body.add(new Ir.Assign("h", new Ir.Load(field("g", "HH", "h")), LINE));
                body.add(check("h"));
            }
            locals.add(new Ir.Local("a", A)); locals.add(new Ir.Local("r", Ir.Type.I));
            body.add(new Ir.Assign("a", new Ir.Load(field("h", "HA", "a")), LINE));
            body.add(new Ir.AssignCall("r", caller.equals("viaField") ? call("incA", "(Lr/A;)I", load("a"))
                    : call("setS", "(Lr/S;)I", load("a")), LINE));
            body.add(new Ir.Return(load("r"), LINE));
            methods.add(method(caller, deep ? "(Lr/HH;)I" : "(Lr/HA;)I",
                    List.of(param(deep ? "g" : "h", deep ? HH : HA)), locals, body));
        }
        methods.add(method("viaNode", "(Lr/S;)I", List.of(param("s", S)),
                List.of(new Ir.Local("a", A), new Ir.Local("r", Ir.Type.I)), List.of(
                        new Ir.If(new Ir.Cmp(Ir.CmpOp.icmpne, new Ir.Test("r.A", load("s")), integer(0)), List.of(
                                new Ir.Assign("a", load("s"), true, LINE),
                                new Ir.AssignCall("r", call("incA", "(Lr/A;)I", load("a")), LINE),
                                new Ir.Return(load("r"), LINE)), List.of(new Ir.Return(integer(0), LINE)), LINE))));
        methods.add(method("viaNodeField", "(Lr/HS;)I", List.of(param("h", type("HS"))),
                List.of(new Ir.Local("s", S), new Ir.Local("r", Ir.Type.I)), List.of(check("h"),
                        new Ir.Assign("s", new Ir.Load(field("h", "HS", "s")), LINE),
                        new Ir.AssignCall("r", call("setS", "(Lr/S;)I", load("s")), LINE),
                        new Ir.Return(load("r"), LINE))));
        methods.sort(Comparator.comparing(Ir.Method::id));
        Ir.Document doc = IrReader.read(IrWriter.write(new Ir.Document(methods, List.of(
                leaf("A", "r.S", "x", "I"), leaf("B", "r.S", null, null),
                leaf("HA", "java.lang.Object", "a", "Lr/A;"), leaf("HH", "java.lang.Object", "h", "Lr/HA;"),
                leaf("HS", "java.lang.Object", "s", "Lr/S;"),
                new Ir.ClassRecord("r.S", Ir.ClassKind.ABSTRACT, "java.lang.Object", List.of(), true, List.of("r.A", "r.B"))))));
        var manifest = OwnChecker.check(doc).manifest();
        assertTrue(manifest.methods().stream().allMatch(m -> m instanceof Manifest.Accepted), manifest.toString());
        String text = LeanEmitter.emit(doc).files().get("Funs.lean");
        int start = text.indexOf("-- r.Use#" + name + "(");
        assertTrue(start >= 0, text);
        int end = text.indexOf("\n\n", start);
        return text.substring(start, end < 0 ? text.length() : end);
    }

    private static String afterCall(String name) throws Exception {
        String text = function(name);
        int start = text.indexOf("let (res1, wb1)");
        assertTrue(start >= 0, text);
        return text.substring(start).stripTrailing();
    }

    @Test void viaFieldWritesTheReturnedVariantWithoutReadingTheChildAgain() throws Exception {
        assertEquals("""
                let (res1, wb1) ← _root_.r.Use.incA fld1
                  let obj1 ← _root_.Java.putfield «#P0» (fun c v => { c with «#a» := v }) wb1
                  let «#P0» := _root_.Option.some obj1
                  let r := res1
                  .ok (r, «#P0»)""", afterCall("viaField"));
    }

    private static final String PROJECT = "((match wb1 with | _root_.Option.none => _root_.Option.none | _root_.Option.some value => (match value with | _root_.r.S.«#T».«#v0» payload => _root_.Option.some payload | _root_.r.S.«#T».«#v1» _ => _root_.Option.none)) : _root_.Option _root_.r.A.«#T»)";
    private static final String CALL = "let (res1, wb1) ← _root_.r.Use.setS (((match fld1 with | _root_.Option.none => _root_.Option.none | _root_.Option.some value => _root_.Option.some (_root_.r.S.«#T».«#v0» value)) : _root_.Option _root_.r.S.«#T»))";

    @Test void viaVariantFieldSpellsTheProjectedStoreValueWithoutAnotherPair() throws Exception {
        assertEquals(CALL + "\n" + """
                  let obj1 ← _root_.Java.putfield «#P0» (fun c v => { c with «#a» := v }) %s
                  let «#P0» := _root_.Option.some obj1
                  let r := res1
                  .ok (r, «#P0»)""".indent(2).stripTrailing().formatted(PROJECT), afterCall("viaVariantField"));
    }

    @Test void viaDeepReadsOnlyTheLastParentBeforeReconstructingBothAncestors() throws Exception {
        assertEquals(CALL.replace("fld1", "fld3") + "\n" + """
                  let fld4 ← _root_.Java.getfield «#P0» (fun c => c.«#h»)
                  let obj1 ← _root_.Java.putfield fld4 (fun c v => { c with «#a» := v }) %s
                  let obj2 ← _root_.Java.putfield «#P0» (fun c v => { c with «#h» := v }) (_root_.Option.some obj1)
                  let «#P0» := _root_.Option.some obj2
                  let r := res1
                  .ok (r, «#P0»)""".indent(2).stripTrailing().formatted(PROJECT), afterCall("viaDeep"));
    }

    @Test void viaNodeStartsReconstructionAtTheNextFreeHelperWithoutAnotherRead() throws Exception {
        String text = afterCall("viaNode");
        assertEquals("""
                let (res1, wb1) ← _root_.r.Use.incA view1
                    let «#P0» ← (let view4 : (_root_.Option _root_.r.S.«#T») → _root_.JResult (_root_.Option _root_.r.S.«#T») := fun view5 => .ok (((match wb1 with | _root_.Option.none => _root_.Option.none | _root_.Option.some value => _root_.Option.some (_root_.r.S.«#T».«#v0» value)) : _root_.Option _root_.r.S.«#T»)); view4 «#P0»)
                    let r := res1
                    .ok (r, «#P0»)
                  else
                    .ok (0#32, «#P0»)""", text);
    }
    @Test void viaNodeFieldKeepsTheReconstructionGetterWithoutASeparatePathRead() throws Exception {
        assertEquals("""
                let (res1, wb1) ← _root_.r.Use.setS view1
                  let «#P0» ← (let view10 : (_root_.Option _root_.r.S.«#T») → _root_.JResult (_root_.Option _root_.r.S.«#T») := fun view11 => .ok wb1; let view7 : (_root_.Option _root_.r.HS.«#T») → _root_.JResult (_root_.Option _root_.r.HS.«#T») := fun view8 => (do let view9 ← _root_.Java.getfield view8 (fun c => c.«#s»); let view12 ← view10 view9; let view13 ← _root_.Java.putfield view8 (fun c v => { c with «#s» := v }) view12; .ok (_root_.Option.some view13)); view7 «#P0»)
                  let r := res1
                  .ok (r, «#P0»)""", afterCall("viaNodeField"));
    }

}
