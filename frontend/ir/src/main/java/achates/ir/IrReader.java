package achates.ir;

import achates.ir.JsonTree.Arr;
import achates.ir.JsonTree.Bool;
import achates.ir.JsonTree.Int;
import achates.ir.JsonTree.Node;
import achates.ir.JsonTree.Obj;
import achates.ir.JsonTree.Str;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

/**
 * Reads a document into records. The text is validated first ({@link IrValidator}); a document with any violation is
 * an {@link IrException} that lists them all, so a record never holds an invalid value.
 */
public final class IrReader {
    private IrReader() {}

    /** Reads the bytes of a document. */
    public static Ir.Document read(byte[] bytes) throws IrException {
        Node root;
        try {
            root = JsonTree.parse(bytes);
        } catch (JsonTree.SyntaxException e) {
            throw new IrException(List.of(new IrError(e.rule(), "-", "", e.getMessage())));
        }
        List<IrError> errors = IrValidator.validate(root);
        if (!errors.isEmpty()) {
            throw new IrException(errors);
        }
        return document((Obj) root);
    }

    /** Reads the file {@code path}. */
    public static Ir.Document read(Path path) throws IrException, IOException {
        return read(Files.readAllBytes(path));
    }

    /** Decodes shapes already checked by the validator; its final narrowing proof also reads these records. */
    static Ir.Document document(Obj o) {
        List<Ir.Method> methods = new ArrayList<>();
        for (Node n : arr(o, "methods")) {
            methods.add(method((Obj) n));
        }
        List<Ir.ClassRecord> classes = new ArrayList<>();
        if (o.members().containsKey("classes")) {
            for (Node n : arr(o, "classes")) {
                classes.add(classRecord((Obj) n));
            }
        }
        List<Ir.Constant> constants = new ArrayList<>();
        if (o.members().containsKey("constants")) {
            for (Node n : arr(o, "constants")) {
                constants.add(constant((Obj) n));
            }
        }
        return new Ir.Document(methods, classes, constants);
    }

    private static Ir.FieldKey fieldKey(Obj o) {
        return new Ir.FieldKey(str(o, "class"), str(o, "name"), type(o));
    }

    private static Ir.Constant constant(Obj o) {
        Ir.FieldKey key = fieldKey(o);
        if (!key.type().isArray()) {
            return new Ir.ScalarConstant(key, str(o, "value"));
        }
        List<Ir.ConstantArray> nodes = new ArrayList<>();
        for (Node n : arr(o, "arrays")) {
            Obj a = (Obj) n;
            Ir.ArrayType t = (Ir.ArrayType) type(a);
            List<Ir.ConstantElement> elements = new ArrayList<>();
            for (Node e : arr(a, "elements")) {
                elements.add(t.element().isArray() ? new Ir.ArrayElement(((Int) e).value().intValueExact()) : new Ir.ScalarElement(((Str) e).value()));
            }
            nodes.add(new Ir.ConstantArray(integer(a, "id"), t, elements));
        }
        return new Ir.ArrayConstant(key, integer(o, "root"), nodes);
    }

    static Ir.ClassRecord classRecord(Obj o) {
        List<Ir.FieldRecord> fields = new ArrayList<>();
        for (Node n : arr(o, "fields")) {
            Obj f = (Obj) n;
            fields.add(new Ir.FieldRecord(str(f, "name"), str(f, "type"), bool(f, "final"), bool(f, "nullable"), bool(f, "unsigned")));
        }
        boolean marked = o.members().containsKey("sealed");
        List<String> permitted = marked ? arr(o, "permitted").stream().map(n -> ((Str) n).value()).toList() : List.of();
        return new Ir.ClassRecord(str(o, "name"), Ir.ClassKind.of(str(o, "kind")).orElseThrow(), str(o, "super"), fields, marked, permitted);
    }

    private static Ir.Method method(Obj o) {
        String id = str(o, "id");
        Ir.Compiler compiler = Ir.Compiler.valueOf(str(o, "compiler"));
        if (o.members().containsKey("refused")) {
            List<Ir.Reason> reasons = new ArrayList<>();
            for (Node n : arr(o, "refused")) {
                Obj r = (Obj) n;
                reasons.add(new Ir.Reason(str(r, "code"), optStr(r, "detail"), optInt(r, "at"), optInt(r, "line")));
            }
            return new Ir.Refused(id, compiler, reasons);
        }
        List<Ir.Param> params = new ArrayList<>();
        for (Node n : arr(o, "params")) {
            Obj p = (Obj) n;
            params.add(new Ir.Param(str(p, "name"), type(p), bool(p, "nullable"), bool(p, "unsigned"), p.members().containsKey("kind")));
        }
        Obj r = (Obj) o.members().get("ret");
        Ir.Ret ret = new Ir.Ret(type(r), bool(r, "nullable"), bool(r, "unsigned"));
        List<Ir.Local> locals = new ArrayList<>();
        for (Node n : arr(o, "locals")) {
            Obj l = (Obj) n;
            locals.add(new Ir.Local(str(l, "name"), type(l)));
        }
        List<Ir.Code> body = code(arr(o, "body"));
        List<Ir.Outline> outlines = new ArrayList<>();
        if (o.members().containsKey("outlines")) {
            for (Node n : arr(o, "outlines")) {
                Obj ol = (Obj) n;
                outlines.add(new Ir.Outline(integer(ol, "id"), code(arr(ol, "body"))));
            }
        }
        return new Ir.Lifted(id, compiler, params, ret, locals, body, outlines);
    }

    /**
     * The statements of an array. Recursive, to the depth of the statements' nesting: the document passed the validator,
     * so it is at most {@link Ir#MAX_NESTING} levels (V-NEST-1), and the text at most {@link JsonTree#MAX_NESTING}.
     */
    private static List<Ir.Code> code(List<Node> items) {
        List<Ir.Code> out = new ArrayList<>(items.size());
        for (Node n : items) {
            out.add(stmt((Obj) n));
        }
        return out;
    }

    private static Ir.Code stmt(Obj o) {
        Optional<Integer> line = optInt(o, "line");
        return switch (str(o, "k")) {
            case "assign" -> {
                Obj v = child(o, "value");
                yield str(v, "k").equals("call")
                        ? new Ir.AssignCall(str(o, "local"), call(v), line)
                        : new Ir.Assign(str(o, "local"), expr(v), o.members().containsKey("narrow"), line);
            }
            case "check.divisor" -> new Ir.CheckDivisor(expr(child(o, "divisor")), line);
            case "return" -> o.members().containsKey("value") ? new Ir.Return(expr(child(o, "value")), line) : new Ir.ReturnVoid(line);
            case "store" -> new Ir.Store(place(child(o, "place")), expr(child(o, "value")), line);
            case "throw" -> new Ir.Throw(str(o, "class"), line);
            case "check.nonnull" -> new Ir.CheckNonNull(place(child(o, "place")), line);
            case "check.index" -> new Ir.CheckIndex(place(child(o, "array")), expr(child(o, "index")), line);
            case "check.newsize" -> new Ir.CheckNewSize(expr(child(o, "length")), line);
            case "call" -> new Ir.CallStmt(call(o), line);
            case "if" -> new Ir.If(cond(child(o, "cond")), code(arr(o, "then")), code(arr(o, "else")), line);
            case "switch" -> {
                List<Ir.Case> cases = new ArrayList<>();
                for (Node n : arr(o, "cases")) {
                    Obj c = (Obj) n;
                    List<Integer> keys = new ArrayList<>();
                    for (Node k : arr(c, "keys")) {
                        keys.add(Integer.parseInt(((Str) k).value()));
                    }
                    cases.add(new Ir.Case(keys, code(arr(c, "body"))));
                }
                yield new Ir.Switch(expr(child(o, "selector")), cases, code(arr(o, "default")), line);
            }
            case "loop" -> new Ir.Loop(integer(o, "id"), code(arr(o, "body")));
            case "block" -> new Ir.Block(integer(o, "id"), code(arr(o, "body")));
            case "break" -> new Ir.Break(integer(o, "target"));
            case "continue" -> new Ir.Continue(integer(o, "target"));
            case "outlined" -> new Ir.Outlined(integer(o, "outline"));
            default -> throw new IllegalStateException("validated document has statement kind " + str(o, "k"));
        };
    }

    private static Ir.Call call(Obj o) {
        List<Ir.Expr> args = new ArrayList<>();
        for (Node n : arr(o, "args")) {
            args.add(expr((Obj) n));
        }
        return new Ir.Call(str(o, "target"), args, o.members().containsKey("dispatch") ? Ir.Dispatch.of(str(o, "dispatch")) : Optional.empty());
    }

    private static Ir.Place place(Obj o) {
        return switch (str(o, "k")) {
            case "local" -> new Ir.LocalPlace(str(o, "name"));
            case "elem" -> new Ir.ElemPlace(place(child(o, "array")), expr(child(o, "index")));
            case "field" -> new Ir.FieldPlace(place(child(o, "base")), str(o, "class"), str(o, "name"));
            case "static" -> new Ir.StaticPlace(fieldKey(o));
            default -> throw new IllegalStateException("validated document has place kind " + str(o, "k"));
        };
    }

    private static Ir.Cond cond(Obj o) {
        if (str(o, "k").equals("nullcmp")) {
            return new Ir.NullCmp(Ir.NullOp.of(str(o, "op")).orElseThrow(), expr(child(o, "arg")));
        }
        return new Ir.Cmp(Ir.CmpOp.of(str(o, "op")).orElseThrow(), expr(child(o, "left")), expr(child(o, "right")));
    }

    private static Ir.Expr expr(Obj o) {
        return switch (str(o, "k")) {
            case "const" -> new Ir.Const(type(o), str(o, "value"));
            case "load" -> new Ir.Load(place(child(o, "place")));
            case "alen" -> new Ir.Alen(place(child(o, "array")));
            case "new" -> new Ir.New(str(o, "class"));
            case "newarray" -> new Ir.NewArray(type(o), expr(child(o, "length")));
            case "multianewarray" -> {
                List<Ir.Expr> lengths = new ArrayList<>();
                for (Node n : arr(o, "lengths")) {
                    lengths.add(expr((Obj) n));
                }
                yield new Ir.MultiNewArray(type(o), lengths);
            }
            case "test" -> new Ir.Test(str(o, "class"), expr(child(o, "arg")));
            case "unop" -> new Ir.Unop(Ir.UnOp.of(str(o, "op")).orElseThrow(), expr(child(o, "arg")));
            case "conv" -> new Ir.Conv(Ir.ConvOp.of(str(o, "op")).orElseThrow(), expr(child(o, "arg")));
            case "binop" -> new Ir.Binop(Ir.BinOp.of(str(o, "op")).orElseThrow(), expr(child(o, "left")), expr(child(o, "right")));
            default -> throw new IllegalStateException("validated document has expression kind " + str(o, "k"));
        };
    }

    private static Obj child(Obj o, String key) {
        return (Obj) o.members().get(key);
    }

    private static List<Node> arr(Obj o, String key) {
        return ((Arr) o.members().get(key)).items();
    }

    private static String str(Obj o, String key) {
        return ((Str) o.members().get(key)).value();
    }

    private static Optional<String> optStr(Obj o, String key) {
        return o.members().containsKey(key) ? Optional.of(str(o, key)) : Optional.empty();
    }

    private static Optional<Integer> optInt(Obj o, String key) {
        return o.members().containsKey(key) ? Optional.of(((Int) o.members().get(key)).value().intValueExact()) : Optional.empty();
    }

    private static int integer(Obj o, String key) {
        return ((Int) o.members().get(key)).value().intValueExact();
    }

    private static boolean bool(Obj o, String key) {
        return ((Bool) o.members().get(key)).value();
    }

    private static Ir.Type type(Obj o) {
        return Ir.Type.valueOf(str(o, "type"));
    }
}
