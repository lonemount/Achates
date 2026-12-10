package achates.ir;

/** Documents of a chosen expression depth, as text, for the tests of V-SYN-4 (decision "IR expression depth"). */
final class DeepDocs {
    private DeepDocs() {}

    static final String LOAD_A = "{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"a\"}}";
    static final String CONST_0 = "{\"k\":\"const\",\"type\":\"I\",\"value\":\"0\"}";

    /** An expression of depth {@code depth} (at least 1): {@code depth} - 1 {@code ineg} around {@code leaf}, which has depth 1. */
    static String negs(int depth, String leaf) {
        StringBuilder sb = new StringBuilder();
        for (int i = 1; i < depth; i++) {
            sb.append("{\"k\":\"unop\",\"op\":\"ineg\",\"arg\":");
        }
        sb.append(leaf);
        sb.append("}".repeat(depth - 1));
        return sb.toString();
    }

    /** {@code n} conversions alternating {@code i2l}, {@code l2i} around {@code leaf} (type I): depth n + 1, type J for odd n. */
    static String convs(int n, String leaf) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < n; i++) {
            sb.append("{\"k\":\"conv\",\"op\":\"").append((n - 1 - i) % 2 == 0 ? "i2l" : "l2i").append("\",\"arg\":");
        }
        sb.append(leaf);
        sb.append("}".repeat(n));
        return sb.toString();
    }

    /** A {@code binop iadd} whose left operand is {@code left} and right operand is {@code right}. */
    static String add(String left, String right) {
        return "{\"k\":\"binop\",\"op\":\"iadd\",\"left\":" + left + ",\"right\":" + right + "}";
    }

    /** A document with the one method {@code p.A#f(I)<ret>} (parameter {@code a}), locals {@code locals} and the statements {@code body}. */
    static String document(String ret, String locals, String... body) {
        return "{\"schema\":\"achates-ir/0.1\",\"methods\":[{\"id\":\"p.A#f(I)" + ret + "\",\"compiler\":\"javac\","
                + "\"params\":[{\"name\":\"a\",\"type\":\"I\",\"nullable\":false,\"unsigned\":false}],"
                + "\"ret\":{\"type\":\"" + ret + "\",\"nullable\":false,\"unsigned\":false},\"locals\":" + locals + ",\"body\":[" + String.join(",", body) + "]}]}\n";
    }

    static String ret(String value) {
        return "{\"k\":\"return\",\"value\":" + value + "}";
    }

    /** A document whose only statement returns {@code value} (type I). */
    static String returning(String value) {
        return document("I", "[]", ret(value));
    }

    /** {@code t := value; return t}, with {@code t} a local of type I. */
    static String assigning(String value) {
        return document("I", "[{\"name\":\"t\",\"type\":\"I\"}]", "{\"k\":\"assign\",\"local\":\"t\",\"value\":" + value + "}", ret("{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"t\"}}"));
    }

    /** {@code check.divisor(divisor); return a}. */
    static String checking(String divisor) {
        return document("I", "[]", "{\"k\":\"check.divisor\",\"divisor\":" + divisor + "}", ret(LOAD_A));
    }

    /** {@code levels} nested arrays, balanced. */
    static String nestedArrays(int levels) {
        return "[".repeat(levels) + "]".repeat(levels) + "\n";
    }

    // ---- control flow (M2) ----

    static final String RETURN_A = ret(LOAD_A);

    /** {@code cmp icmpeq a 0}. */
    static final String COND_A = "{\"k\":\"cmp\",\"op\":\"icmpeq\",\"left\":" + LOAD_A + ",\"right\":" + CONST_0 + "}";

    /** An {@code if cond then [..] else []} around {@code inner}, {@code levels} deep, written compactly. */
    static String ifNest(int levels, String cond) {
        return document("I", "[]", nested(levels, cond, RETURN_A), RETURN_A);
    }

    private static String nested(int levels, String cond, String innermost) {
        String s = innermost;
        for (int i = 0; i < levels; i++) {
            s = "{\"k\":\"if\",\"cond\":" + cond + ",\"then\":[" + s + "],\"else\":[]}";
        }
        return s;
    }

    /**
     * A document whose deepest statement (a {@code return}) is at level {@code ifs} + 1, either in {@code body} or in the
     * body of the one outline that {@code body} runs. {@code violation} only says what the caller expects.
     */
    static String nest(int ifs, boolean outlined, boolean violation) {
        String chain = nested(ifs, COND_A, RETURN_A);
        if (!outlined) {
            return document("I", "[]", chain, RETURN_A);
        }
        return "{\"schema\":\"achates-ir/0.1\",\"methods\":[{\"id\":\"p.A#f(I)I\",\"compiler\":\"javac\","
                + "\"params\":[{\"name\":\"a\",\"type\":\"I\",\"nullable\":false,\"unsigned\":false}],"
                + "\"ret\":{\"type\":\"I\",\"nullable\":false,\"unsigned\":false},\"locals\":[],\"body\":[{\"k\":\"outlined\",\"outline\":0}],"
                + "\"outlines\":[{\"id\":0,\"body\":[" + chain + "," + RETURN_A + "]}]}]}\n";
    }

    /** {@code switch selector { default: return a }}. */
    static String switching(String selector) {
        return document("I", "[]", "{\"k\":\"switch\",\"selector\":" + selector + ",\"cases\":[],\"default\":[" + RETURN_A + "]}");
    }

    /** A call statement of the method {@code p.A#g(I)I} (declared here as a second method) with the one argument {@code arg}, then {@code return a}. */
    static String calling(String arg) {
        return "{\"schema\":\"achates-ir/0.1\",\"methods\":["
                + "{\"id\":\"p.A#f(I)I\",\"compiler\":\"javac\",\"params\":[{\"name\":\"a\",\"type\":\"I\",\"nullable\":false,\"unsigned\":false}],"
                + "\"ret\":{\"type\":\"I\",\"nullable\":false,\"unsigned\":false},\"locals\":[],\"body\":["
                + "{\"k\":\"call\",\"target\":\"p.A#g(I)I\",\"args\":[" + arg + "]}," + RETURN_A + "]},"
                + "{\"id\":\"p.A#g(I)I\",\"compiler\":\"javac\",\"params\":[{\"name\":\"a\",\"type\":\"I\",\"nullable\":false,\"unsigned\":false}],"
                + "\"ret\":{\"type\":\"I\",\"nullable\":false,\"unsigned\":false},\"locals\":[],\"body\":[" + RETURN_A + "]}]}\n";
    }
}
