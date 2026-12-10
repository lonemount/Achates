import java.lang.reflect.Array;
import java.lang.reflect.Field;
import java.lang.reflect.Modifier;

/**
 * M4-T4b reviewer step: bridge lines for review/M4-T4a's documents, the JVM's side. Each case is an input line of docs/value-format.md (1.1:
 * the arguments, a constructor's declared parameters only, an instance method's receiver first; section 5: an object by field name, its
 * members in any order; section 3: a `long` a decimal string) and the same call made on the JVM with the same objects (built here, fields
 * set by reflection), whose outcome is written as the value format's output line (1.2: `ok` with the value, a constructor's built object,
 * `null` for `void`; `post` the written parameters whole, fields in declaration order; `throw` the class). Prints `<id>\t<input>\t<output>`
 * for tools/Emit.java's `objects` command, which feeds each input to the product's executable (`main <id>`) and wants the output; before
 * them it runs each document's own JVM driver (review/M4-T4a's java/<stem>/<pkg>/Check.java) into the values file.
 * Compiled with the sources of review/M4-T4a's java/ (CtorShapes, LoopRoot, Narrow, ThrowShapes, WriteBack). Not product code.
 */
public final class BridgeJvm {
    static final String V = "{\"v\":\"achates-value/0.1\"";

    static String enc(Object o) throws Exception {
        if (o == null) return "null";
        if (o instanceof Long) return "\"" + o + "\"";
        if (o instanceof Integer || o instanceof Short || o instanceof Byte) return o.toString();
        if (o instanceof Character c) return Integer.toString(c);
        if (o instanceof Boolean b) return b.toString();
        if (o.getClass().isArray()) {
            StringBuilder sb = new StringBuilder("[");
            for (int i = 0; i < Array.getLength(o); i++) { if (i > 0) sb.append(','); sb.append(enc(Array.get(o, i))); }
            return sb.append(']').toString();
        }
        StringBuilder sb = new StringBuilder("{");
        boolean first = true;
        for (Field f : o.getClass().getDeclaredFields()) {
            if (Modifier.isStatic(f.getModifiers())) continue;
            f.setAccessible(true);
            if (!first) sb.append(',');
            first = false;
            sb.append('"').append(f.getName()).append("\":").append(enc(f.get(o)));
        }
        return sb.append('}').toString();
    }
    static String ok(Object r, Object... post) throws Exception {
        StringBuilder sb = new StringBuilder(V + ",\"ok\":" + enc(r) + ",\"post\":[");
        for (int i = 0; i < post.length; i++) { if (i > 0) sb.append(','); sb.append(enc(post[i])); }
        return sb.append("]}").toString();
    }
    static String thrown(Throwable e) { return V + ",\"throw\":\"" + e.getClass().getName() + "\"}"; }
    static void set(Object o, String f, Object v) throws Exception { Field fd = o.getClass().getDeclaredField(f); fd.setAccessible(true); fd.set(o, v); }
    static void line(String id, String args, String out) { System.out.println(id + "\t" + V + ",\"args\":" + args + "}\t" + out); }

    /** {@code BridgeJvm <values out> <bridge out> <Check class>...}: each document's JVM driver, in order, into the first file (one JVM for
     *  all of them), then the bridge lines into the second. */
    public static void main(String[] a) throws Exception {
        java.io.PrintStream out0 = System.out;
        try (java.io.PrintStream ps = new java.io.PrintStream(new java.io.FileOutputStream(a[0]), true, "UTF-8")) {
            System.setOut(ps);
            for (int i = 2; i < a.length; i++) Class.forName(a[i]).getMethod("main", String[].class).invoke(null, (Object) new String[0]);
        }
        try (java.io.PrintStream ps = new java.io.PrintStream(new java.io.FileOutputStream(a[1]), true, "UTF-8")) {
            System.setOut(ps);
            lines();
        } finally { System.setOut(out0); }
    }

    static void lines() throws Exception {
        // constructors: the built object is the result, the receiver no input (value-format section 5)
        line("w.Box#fresh(I)Lw/Box;", "[4]", ok(w.Box.fresh(4)));
        line("w.Box#<init>(I)V", "[3]", ok(new w.Box(3)));
        line("w.Box#<init>()V", "[]", ok(new w.Box()));
        line("q.Out#<init>(III)V", "[1,2,3]", ok(new q.Out(1, 2, 3)));
        // an object argument, its members out of declaration order (read by name)
        w.Box b = new w.Box(0); set(b, "p", new w.P(2, 5)); set(b, "n", 7);
        line("w.Box#sum(Lw/Box;)I", "[{\"n\":7,\"p\":{\"y\":5,\"x\":2}}]", ok(w.Box.sum(b)));
        // instance methods that write the receiver (and an array): the whole objects in post
        t.Counter c = new t.Counter(5); c.count(3);
        line("t.Counter#count(I)V", "[{\"x\":5},3]", ok(null, c));
        c = new t.Counter(0); int[] a = {1, 2, 3}; int s = c.sum(a);
        line("t.Counter#sum([I)I", "[{\"x\":0},[1,2,3]]", ok(s, c, a));
        q.Out o = new q.Out(5, 2, 2); set(o, "rows", new int[][] {{1, 2}, {3, 4}}); set(o, "n", 7L); int r = o.go(1);
        line("q.Out#go(I)I", "[{\"inn\":{\"x\":5},\"rows\":[[1,2],[3,4]],\"n\":\"7\"},1]", ok(r, o));
        // narrow fields: the stored widths and the read-back
        x.N n = new x.N(); n.set(300);
        line("x.N#set(I)V", "[{\"f\":false,\"b\":0,\"s\":0,\"c\":0,\"j\":\"0\"},300]", ok(null, n));
        n = new x.N(); set(n, "f", true); set(n, "b", (byte) 1); set(n, "s", (short) 2); set(n, "c", (char) 3); set(n, "j", 4L); n.set(-1);
        line("x.N#set(I)V", "[{\"f\":true,\"b\":1,\"s\":2,\"c\":3,\"j\":\"4\"},-1]", ok(null, n));
        n = new x.N(); set(n, "f", true); set(n, "b", (byte) -128); set(n, "s", (short) -2); set(n, "c", (char) 65535); set(n, "j", 4294967296L);
        line("x.N#get()I", "[{\"f\":true,\"b\":-128,\"s\":-2,\"c\":65535,\"j\":\"4294967296\"}]", ok(n.get()));
        // a throw after a write: the class only, no post
        String bump;
        try { u.T.bump(new u.T(0), 1); bump = ok(null, new u.T(0)); } catch (RuntimeException e) { bump = thrown(e); }
        line("u.T#bump(Lu/T;I)V", "[{\"v\":0},1]", bump);
    }
}
