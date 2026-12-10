package achates.emit;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

/** Short ways to write IR with control flow in a test: methods, statements and conditions. */
final class Cf {
    private Cf() {}

    static Ir.Expr v(String n) {
        return Samples.load(n);
    }

    static Ir.Expr i(int n) {
        return Samples.ci(n);
    }

    static Ir.Expr j(long n) {
        return Samples.cj(n);
    }

    static Ir.Expr add(Ir.Expr a, Ir.Expr b) {
        return Samples.bin(Ir.BinOp.iadd, a, b);
    }

    static Ir.Expr sub(Ir.Expr a, Ir.Expr b) {
        return Samples.bin(Ir.BinOp.isub, a, b);
    }

    static Ir.Expr mul(Ir.Expr a, Ir.Expr b) {
        return Samples.bin(Ir.BinOp.imul, a, b);
    }

    static Ir.Cond cmp(Ir.CmpOp op, Ir.Expr l, Ir.Expr r) {
        return new Ir.Cmp(op, l, r);
    }

    static Ir.Code set(String n, Ir.Expr e) {
        return new Ir.Assign(n, e, Optional.empty());
    }

    static Ir.Code ret(Ir.Expr e) {
        return new Ir.Return(e, Optional.empty());
    }

    static Ir.Code check(Ir.Expr e) {
        return new Ir.CheckDivisor(e, Optional.empty());
    }

    static Ir.Code when(Ir.Cond c, List<Ir.Code> then, List<Ir.Code> els) {
        return new Ir.If(c, then, els, Optional.empty());
    }

    static Ir.Code when(Ir.Cond c, List<Ir.Code> then) {
        return new Ir.If(c, then, List.of(), Optional.empty());
    }

    static Ir.Code loop(int id, Ir.Code... body) {
        return new Ir.Loop(id, List.of(body));
    }

    static Ir.Code block(int id, Ir.Code... body) {
        return new Ir.Block(id, List.of(body));
    }

    static Ir.Code brk(int id) {
        return new Ir.Break(id);
    }

    static Ir.Code cont(int id) {
        return new Ir.Continue(id);
    }

    static Ir.Code outlined(int id) {
        return new Ir.Outlined(id);
    }

    static Ir.Code call(String target, Ir.Expr... args) {
        return new Ir.CallStmt(new Ir.Call(target, List.of(args)), Optional.empty());
    }

    static Ir.Code setCall(String local, String target, Ir.Expr... args) {
        return new Ir.AssignCall(local, new Ir.Call(target, List.of(args)), Optional.empty());
    }

    static Ir.Code sw(Ir.Expr sel, List<Ir.Case> cases, List<Ir.Code> dflt) {
        return new Ir.Switch(sel, cases, dflt, Optional.empty());
    }

    static Ir.Case kase(List<Integer> keys, Ir.Code... body) {
        return new Ir.Case(keys, List.of(body));
    }

    static List<Ir.Code> code(Ir.Code... cs) {
        return new ArrayList<>(List.of(cs));
    }

    static Ir.Local local(String n, Ir.Type t) {
        return new Ir.Local(n, t);
    }

    static Ir.Lifted method(String id, List<Ir.Param> params, Ir.Type ret, List<Ir.Local> locals, Ir.Code... body) {
        return new Ir.Lifted(id, Ir.Compiler.javac, params, new Ir.Ret(ret, false, false), locals, List.of(body));
    }

    static Ir.Lifted method(String id, List<Ir.Param> params, Ir.Type ret, List<Ir.Local> locals, List<Ir.Code> body, List<Ir.Outline> outlines) {
        return new Ir.Lifted(id, Ir.Compiler.javac, params, new Ir.Ret(ret, false, false), locals, body, outlines);
    }

    static List<Ir.Param> params(String... namesAndTypes) {
        List<Ir.Param> ps = new ArrayList<>();
        for (int k = 0; k < namesAndTypes.length; k += 2) {
            ps.add(Samples.param(namesAndTypes[k], Ir.Type.valueOf(namesAndTypes[k + 1])));
        }
        return ps;
    }

    static Ir.Document doc(Ir.Method... ms) {
        return Samples.document(List.of(ms));
    }
}
