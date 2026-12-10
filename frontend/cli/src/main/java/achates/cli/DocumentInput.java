package achates.cli;

import achates.ir.Ir;
import achates.ir.IrException;
import achates.ir.IrReader;
import achates.ir.IrWriter;
import achates.ir.JsonTree;
import achates.own.FunctionNames;
import achates.own.OwnException;
import java.io.IOException;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;

/** DF2's single reader, shared by the control build and the caught extraction unit. */
final class DocumentInput {
    private DocumentInput() {}

    @FunctionalInterface
    interface Reader {
        Ir.Document read(byte[] bytes) throws IrException, OwnException, IOException;
    }

    /** A DF2 refusal: a build error at the build, a decided failure inside the unit. */
    static final class Refusal extends IllegalArgumentException {
        private static final long serialVersionUID = 1L;
        Refusal(String message) { super(message); }
        Refusal(String message, Throwable cause) { super(message, cause); }
    }

    static final class Mismatch extends IllegalArgumentException {
        private static final long serialVersionUID = 1L;
        Mismatch() { super("the reader and writer changed the document's JSON value (DF2 e)"); }
    }

    static Ir.Document read(byte[] bytes) throws IrException, OwnException {
        Ir.Document doc = IrReader.read(bytes);
        if (doc == null) refuse("every class belongs to package document");
        JsonTree.Obj root = (JsonTree.Obj) tree(bytes);
        if (root.members().containsKey("classes")) refuse("no classes member");
        for (JsonTree.Node method : ((JsonTree.Arr) root.members().get("methods")).items()) {
            JsonTree.Node params = ((JsonTree.Obj) method).members().get("params");
            if (params instanceof JsonTree.Arr a) for (JsonTree.Node param : a.items())
                if (((JsonTree.Obj) param).members().containsKey("kind")) refuse("no parameter kind member");
        }
        walk(root);
        for (Ir.Method m : doc.methods()) {
            if (m.compiler() != Ir.Compiler.javac) refuse("every method's compiler is javac");
            methodInPackage(m.id());
        }
        for (Ir.Constant c : doc.constants()) inPackage(c.key() == null ? null : c.key().className());
        FunctionNames.of(doc, new LinkedHashSet<>(doc.methods().stream().map(Ir.Method::id).toList()));
        same(bytes, IrWriter.write(doc));
        return doc;
    }

    static List<String> index(byte[] bytes) {
        try {
            return read(bytes).methods().stream().map(m -> (m instanceof Ir.Lifted ? "lifted" : "refused") + "\t" + m.id()).toList();
        } catch (IrException | OwnException e) {
            PipelineFailures.root(e);
            throw new IllegalArgumentException(e.getMessage(), e);
        }
    }

    static void same(byte[] source, byte[] written) {
        try {
            if (!JsonTree.parse(source).equals(JsonTree.parse(written))) throw new Mismatch();
        } catch (JsonTree.SyntaxException e) { throw new Mismatch(); }
    }

    private static JsonTree.Node tree(byte[] bytes) {
        try { return JsonTree.parse(bytes); }
        catch (JsonTree.SyntaxException e) { throw new Refusal(e.getMessage(), e); }
    }

    private static void methodInPackage(String id) {
        int separator = id == null ? -1 : id.indexOf('#');
        inPackage(separator < 0 ? null : id.substring(0, separator));
    }

    private static void inPackage(String cls) {
        if (cls == null || cls.lastIndexOf('.') != "document".length() || !cls.startsWith("document."))
            refuse("every class belongs to package document");
    }

    private static void refuse(String message) { throw new Refusal("document fixture: " + message); }

    private static void walk(JsonTree.Node root) {
        List<JsonTree.Node> todo = new ArrayList<>();
        todo.add(root);
        while (!todo.isEmpty()) {
            JsonTree.Node n = todo.removeLast();
            if (n instanceof JsonTree.Obj o) {
                if (o.members().get("k") instanceof JsonTree.Str k && (k.value().equals("call") || k.value().equals("throw")))
                    refuse("no call or throw node");
                todo.addAll(o.members().values());
            } else if (n instanceof JsonTree.Arr a) todo.addAll(a.items());
        }
    }
}
