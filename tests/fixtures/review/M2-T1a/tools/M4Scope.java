import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.MethodInsnNode;

/**
 * The M4-T2a reviewer step: where the M2 readings of the review sets stop since the lifter of M4 (M4-T1c and M4-T2a) is the
 * default of {@code Lifter.liftDocument}. The readings are Relift2 and Spec2 (this directory), the block form of the M2-T1d
 * review (Blocks), the 7.1 of the M2-T1e review (Linked), the structurer's driver of M2-T2a (Structure) and the goldens' judge
 * of M2-T6a (M2Goldens). They are second readings of the text of M2, which M3-T1c scoped once already (the instructions and
 * types of M3: {@code Linked.m3Ids}); this class is the same scope for M4 (docs/ir-spec.md L19 as M4 amends it, L30 to L39,
 * and the platform of 7.1). A record that it names is the M4 readers': the reviewers' sets of M4 (review/M4-T1a, M4-T1c,
 * M4-T2a and M4-T4a), the differential and the evidence of the fixtures. Every other record must still be the M2 reading's,
 * byte for byte.
 */
final class M4Scope {
    private M4Scope() {}

    /**
     * The instructions that M4 translates where L31 to L38 say, and refuses by rows of its own where they do not (the type rows of
     * L35 to L37, IDENTITY, MUTABLE_STATIC for a putstatic outside {@code <clinit>}): Relift2 refuses each as
     * {@code UNSUPPORTED_INSN:<mnemonic>} at step 1, where M4's step 1 may find nothing and its other steps then speak.
     */
    static final Set<String> INSNS = Set.of("new", "getfield", "putfield", "invokevirtual", "invokespecial", "invokeinterface", "athrow", "checkcast",
            "if_acmpeq", "if_acmpne", "putstatic");

    /** The four reason codes that M4 gives the lifter (section 7: L34, L37, L38), which no M2 reading writes. */
    static final Set<String> CODES = Set.of("IDENTITY", "MUTABLE_STATIC", "STATIC_ARRAY_WRITE", "UNRESOLVED_DISPATCH");

    /** {@code L<c>;} for a class {@code c} of the run (an analysed class, 2.6: here the classes of the fixture). */
    static boolean analysedType(String d, Map<String, byte[]> classes) {
        return d != null && d.startsWith("L") && d.endsWith(";") && classes.containsKey(d.substring(1, d.length() - 1));
    }

    /**
     * A reason of Relift2 (M2) for the method {@code id} that the text of M4 does not give it: an instruction of {@link #INSNS}; the
     * class type of an analysed class (a parameter, the return, {@code this}: L30 lifts the object classes and refuses the others by
     * rows of its own); and L19's row of M2 for a {@code Z} parameter of a callee whose id fits, which M4 replaces by its linking
     * (d): the call is linked where the argument is in range by 3.2.3, and has no model for the call otherwise.
     */
    static boolean secondReason(Map<String, Object> r, String id, Map<String, byte[]> classes) {
        Object code = r.get("code"), d = r.get("detail");
        if ("UNSUPPORTED_INSN".equals(code) && d != null && INSNS.contains(d)) return true;
        if ("UNSUPPORTED_TYPE".equals(code) && d instanceof String s && analysedType(s, classes)) return true;
        if ("UNSUPPORTED_INSN".equals(code) && "invokestatic".equals(d) && r.get("at") instanceof Number at) {
            AbstractInsnNode n = insnAt(classes, id, at.intValue());
            if (n instanceof MethodInsnNode mi) {
                String target = mi.owner.replace('/', '.') + "#" + mi.name + mi.desc;
                boolean zParam = Arrays.stream(Type.getArgumentTypes(mi.desc)).anyMatch(t -> t.getDescriptor().equals("Z"));
                return zParam && Spec2.Validator.idFits(target) && !mi.name.startsWith("<");
            }
        }
        return false;
    }

    /** The callee of L37's identity call: an {@code invokestatic} of it is {@code IDENTITY} in M4, which Relift2 (M2) reads as a call of the platform. */
    static final String IDENTITY_HASH = "java.lang.System#identityHashCode(Ljava/lang/Object;)I";

    /**
     * M4-T2a step-5 fourth attempt (A11): the key of the reason that M4 gives in place of a reason of Relift2 (M2), or null. L37: an
     * {@code invokestatic} of {@link #IDENTITY_HASH} is refused with {@code IDENTITY} at the instruction, and "no {@code UNKNOWN_EXTERNAL}
     * is reported for such a call" (section 7, the two exceptions); Relift2 gives that call {@code UNKNOWN_EXTERNAL:<callee id>} (7.1 of M2).
     * The reason is not left out: it is read as M4's, so the trusted record must hold {@code IDENTITY} at that offset.
     */
    static String m4Key(Map<String, Object> r) {
        if ("UNKNOWN_EXTERNAL".equals(r.get("code")) && IDENTITY_HASH.equals(r.get("detail")) && r.get("at") != null) return "IDENTITY:null@" + r.get("at");
        return null;
    }

    /** A key of the trusted record that M4's text never writes: L37's call with an {@code UNKNOWN_EXTERNAL} (section 7: such a call gets none). */
    static boolean forbiddenKey(String key) { return key.startsWith("UNKNOWN_EXTERNAL:" + IDENTITY_HASH + "@"); }

    /**
     * M4-T2a step-5 fourth attempt (A12): {@code id} names an instance method or a constructor with code of a class of {@code classes}.
     * 7.1 adds such a callee to R from M4 (the one method L34 finds, or L33's constructor), and records it whether or not its caller is
     * refused or the call linked; M2's R holds static callees only, so the record is M4's whatever its content: a lifted one shows its
     * {@code this} (a class type), a refused one may show no row of M4 (a record's {@code equals}, an {@code invokedynamic} method: L39
     * refuses it "as a method with the same code", {@code INVOKEDYNAMIC} and the types of its descriptor).
     */
    static boolean instanceCallee(Map<String, byte[]> classes, String id) {
        int hash = id.indexOf('#'), paren = id.indexOf('(', hash);
        if (hash < 0 || paren < 0) return false;
        byte[] bytes = classes.get(id.substring(0, hash).replace('.', '/'));
        if (bytes == null) return false;
        org.objectweb.asm.tree.ClassNode cn = new org.objectweb.asm.tree.ClassNode();
        new org.objectweb.asm.ClassReader(bytes).accept(cn, org.objectweb.asm.ClassReader.SKIP_DEBUG | org.objectweb.asm.ClassReader.SKIP_FRAMES);
        String name = id.substring(hash + 1, paren), desc = id.substring(paren);
        for (org.objectweb.asm.tree.MethodNode mn : cn.methods)
            if (mn.name.equals(name) && mn.desc.equals(desc)) return (mn.access & org.objectweb.asm.Opcodes.ACC_STATIC) == 0 && mn.instructions.size() > 0;
        return false;
    }

    /** A reason of the trusted document that only M4's rows give: a code of {@link #CODES}, the row of an instruction of {@link #INSNS}, or the class type of an analysed class. */
    static boolean trustedRow(Map<String, Object> r, Map<String, byte[]> classes) {
        Object code = r.get("code"), d = r.get("detail");
        if (CODES.contains(code)) return true;
        if ("UNSUPPORTED_INSN".equals(code) && d != null && INSNS.contains(d)) return true;
        return "UNSUPPORTED_TYPE".equals(code) && d instanceof String s && analysedType(s, classes);
    }

    /**
     * A lifted record of M4 by its content (section 9's spelling: words no M2 or M3 document holds): a class type anywhere in it, a
     * node of M4 (a field place, {@code new}, {@code throw}, a call with {@code dispatch}), or a call whose target's descriptor has a
     * type that M2's V-CALL-1 does not take (a parameter outside {@code I} and {@code J}, a return outside {@code I}, {@code J} and
     * {@code Z}): L19 links those from M4.
     */
    static boolean content(String recordText) {
        // M6-T4b reviewer step: a tag test (3.2.4) and a narrowing (3.3) are M6's; a test's operand has a class type, so the first word finds them too
        for (String w : List.of("\"type\":\"L", "\"k\":\"field\"", "\"k\":\"new\"", "\"k\":\"throw\"", "\"dispatch\":", "\"k\":\"test\"", "\"narrow\":true")) if (recordText.contains(w)) return true;
        int i = 0;
        while ((i = recordText.indexOf("\"target\":\"", i)) >= 0) {
            int s = i + 10, e = recordText.indexOf('"', s);
            String t = recordText.substring(s, e);
            String desc = t.substring(t.indexOf('('));
            for (Type p : Type.getArgumentTypes(desc)) if (!p.getDescriptor().equals("I") && !p.getDescriptor().equals("J")) return true;
            String ret = Type.getReturnType(desc).getDescriptor();
            if (!ret.equals("I") && !ret.equals("J") && !ret.equals("Z")) return true;
            i = e;
        }
        return false;
    }

    /** {@link #content(String)} of a parsed record (any node: Spec2's canonical writer knows the nodes of M2 only). */
    static boolean content(Map<String, Object> record) { return content(compact(record)); }

    /** A parsed JSON value written compact (no space between tokens), so that the words of {@link #content(String)} can be found in it. */
    static String compact(Object v) {
        StringBuilder sb = new StringBuilder();
        compact(v, sb);
        return sb.toString();
    }

    @SuppressWarnings("unchecked")
    private static void compact(Object v, StringBuilder sb) {
        if (v instanceof Map<?, ?> m) {
            sb.append('{');
            boolean first = true;
            for (var e : ((Map<String, Object>) m).entrySet()) { if (!first) sb.append(','); first = false; str(e.getKey(), sb); sb.append(':'); compact(e.getValue(), sb); }
            sb.append('}');
        } else if (v instanceof List<?> l) {
            sb.append('[');
            for (int i = 0; i < l.size(); i++) { if (i > 0) sb.append(','); compact(l.get(i), sb); }
            sb.append(']');
        } else if (v instanceof String s) str(s, sb);
        else sb.append(v);
    }

    private static void str(String s, StringBuilder sb) {
        sb.append('"');
        for (char c : s.toCharArray()) { if (c == '"' || c == '\\') sb.append('\\'); sb.append(c); }
        sb.append('"');
    }

    /** The instruction at a bytecode offset of the method {@code id}, by Relift2's own offsets. */
    static AbstractInsnNode insnAt(Map<String, byte[]> classes, String id, int offset) {
        try {
            Relift2 r = new Relift2(classes, id, "javac");
            r.at = r.offsets();
            List<AbstractInsnNode> list = new ArrayList<>();
            for (AbstractInsnNode n = r.mn.instructions.getFirst(); n != null; n = n.getNext()) if (n.getOpcode() >= 0) list.add(n);
            r.insns = list.toArray(new AbstractInsnNode[0]);
            return r.insnAt(offset);
        } catch (RuntimeException e) { return null; }
    }
}
