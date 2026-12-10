package achates.lift;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.util.Printer;

/**
 * A test-only assembler for the listings of {@code docs/fixture-format.md} section 7, in the subset the lifter's tests need:
 * {@code .class}, {@code .method} … {@code .end}, labels, {@code tableswitch}, {@code lookupswitch}, {@code invokestatic} and the
 * instructions with a variable, a label, an integer or an {@code ldc} constant. It does no verification: ASM computes the sizes and,
 * for a class of version 50 or later, the frames; the JVM verifies the class when {@code JvmVerifier} links it. (The assembler of
 * the tool is M2-T7's; this one lets the reviewer's {@code .asm} fixtures and the module's own cases be read now.)
 *
 * <p>Since M4-T1c also {@code .super}, {@code .implements} and {@code .field <flags> <name> <descriptor>} (the directives of section 7 that
 * a class with objects needs), each before the first method of its class, and the class flag {@code package} (not public: only the classes of its
 * package can name it), which no listing of the fixture format has, and, after the descriptor of an {@code invokestatic},
 * {@code invokespecial} or {@code invokevirtual}, the word {@code itf} (the instruction names an {@code InterfaceMethodref}).
 */
final class Listing {
    private Listing() {}

    /** The classes of a listing by binary name. Lines that start with {@code //} (the fixture header) are skipped. */
    static Map<String, byte[]> assemble(String listing) {
        Map<String, byte[]> out = new LinkedHashMap<>();
        ClassWriter cw = null;
        String cls = null;
        MethodVisitor mv = null;
        Map<String, Label> labels = null;
        int[] header = new int[2]; // major, access of the class being read; its ClassWriter is visited at its first field or method
        String superName = "java/lang/Object";
        List<String> interfaces = new ArrayList<>();
        boolean[] visited = {false};
        for (String raw : listing.split("\n")) {
            String line = raw;
            if (line.startsWith("//")) {
                continue;
            }
            boolean inString = false;
            for (int i = 0; i < line.length(); i++) {
                char c = line.charAt(i);
                if (c == '"' && (i == 0 || line.charAt(i - 1) != '\\')) {
                    inString = !inString;
                } else if (c == ';' && !inString && (i == 0 || Character.isWhitespace(line.charAt(i - 1)))) { // a ; that starts a token is a comment (Ljava/lang/String; is not)
                    line = line.substring(0, i);
                    break;
                }
            }
            line = line.strip();
            if (line.isEmpty()) {
                continue;
            }
            String[] t = line.split("\\s+");
            if (t[0].equals(".class")) {
                if (cw != null) {
                    if (!visited[0]) {
                        cw.visit(header[0], header[1], cls, null, superName, interfaces.toArray(new String[0]));
                    }
                    cw.visitEnd();
                    out.put(cls.replace('/', '.'), cw.toByteArray());
                }
                visited[0] = false;
                superName = "java/lang/Object";
                interfaces = new ArrayList<>();
                int i = 1;
                int access = Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER;
                while (List.of("final", "abstract", "interface", "package").contains(t[i])) {
                    access |= switch (t[i]) {
                        case "final" -> Opcodes.ACC_FINAL;
                        case "abstract" -> Opcodes.ACC_ABSTRACT;
                        case "package" -> 0; // not public: accessible from its own package only (cleared below)
                        default -> Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT;
                    };
                    if (t[i].equals("package")) {
                        access &= ~Opcodes.ACC_PUBLIC;
                    }
                    i++;
                }
                if ((access & Opcodes.ACC_INTERFACE) != 0) {
                    access &= ~Opcodes.ACC_SUPER; // an interface has no ACC_SUPER (section 7)
                }
                cls = t[i];
                int major = Integer.parseInt(t[i + 1]);
                cw = new ClassWriter(major >= 50 ? ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS : ClassWriter.COMPUTE_MAXS);
                header[0] = major;
                header[1] = access;
            } else if (t[0].equals(".super")) {
                superName = t[1];
            } else if (t[0].equals(".implements")) {
                interfaces.add(t[1]);
            } else if (t[0].equals(".field")) {
                if (!visited[0]) {
                    visited[0] = true;
                    cw.visit(header[0], header[1], cls, null, superName, interfaces.toArray(new String[0]));
                }
                int i = 1;
                int access = 0;
                while (List.of("public", "private", "protected", "static", "final", "volatile", "transient").contains(t[i])) {
                    access |= switch (t[i]) {
                        case "public" -> Opcodes.ACC_PUBLIC;
                        case "private" -> Opcodes.ACC_PRIVATE;
                        case "protected" -> Opcodes.ACC_PROTECTED;
                        case "static" -> Opcodes.ACC_STATIC;
                        case "final" -> Opcodes.ACC_FINAL;
                        case "volatile" -> Opcodes.ACC_VOLATILE;
                        default -> Opcodes.ACC_TRANSIENT;
                    };
                    i++;
                }
                cw.visitField(access, t[i], t[i + 1], null, null).visitEnd();
            } else if (t[0].equals(".method")) {
                if (!visited[0]) {
                    visited[0] = true;
                    cw.visit(header[0], header[1], cls, null, superName, interfaces.toArray(new String[0]));
                }
                int i = 1;
                int access = 0;
                while (List.of("public", "private", "protected", "static", "final", "abstract", "synchronized").contains(t[i])) {
                    access |= switch (t[i]) {
                        case "public" -> Opcodes.ACC_PUBLIC;
                        case "private" -> Opcodes.ACC_PRIVATE;
                        case "protected" -> Opcodes.ACC_PROTECTED;
                        case "static" -> Opcodes.ACC_STATIC;
                        case "final" -> Opcodes.ACC_FINAL;
                        case "abstract" -> Opcodes.ACC_ABSTRACT;
                        default -> Opcodes.ACC_SYNCHRONIZED;
                    };
                    i++;
                }
                mv = cw.visitMethod(access, t[i], t[i + 1], null, null);
                mv.visitCode();
                labels = new HashMap<>();
            } else if (t[0].equals(".end")) {
                mv.visitMaxs(0, 0);
                mv.visitEnd();
                mv = null;
            } else if (t.length == 1 && t[0].endsWith(":")) {
                mv.visitLabel(label(labels, t[0].substring(0, t[0].length() - 1)));
            } else if (t[0].startsWith(".")) {
                throw new IllegalStateException("not in this assembler's subset: " + line);
            } else {
                insn(mv, labels, t, line);
            }
        }
        if (cw != null) {
            if (!visited[0]) {
                cw.visit(header[0], header[1], cls, null, superName, interfaces.toArray(new String[0]));
            }
            cw.visitEnd();
            out.put(cls.replace('/', '.'), cw.toByteArray());
        }
        return out;
    }

    private static Label label(Map<String, Label> labels, String name) {
        return labels.computeIfAbsent(name, k -> new Label());
    }

    private static int opcode(String mnemonic) {
        String m = mnemonic.toUpperCase(Locale.ROOT);
        for (int i = 0; i < Printer.OPCODES.length; i++) {
            if (m.equals(Printer.OPCODES[i])) {
                return i;
            }
        }
        return -1;
    }

    private static void insn(MethodVisitor mv, Map<String, Label> labels, String[] t, String line) {
        String m = t[0];
        java.util.regex.Matcher sf = java.util.regex.Pattern.compile("([ila](?:load|store))_([0-3])").matcher(m);
        if (sf.matches()) {
            mv.visitVarInsn(opcode(sf.group(1)), Integer.parseInt(sf.group(2)));
            return;
        }
        if (m.equals("iconst_m1")) {
            mv.visitInsn(Opcodes.ICONST_M1);
            return;
        }
        java.util.regex.Matcher ic = java.util.regex.Pattern.compile("iconst_([0-5])").matcher(m);
        if (ic.matches()) {
            mv.visitInsn(Opcodes.ICONST_0 + Integer.parseInt(ic.group(1)));
            return;
        }
        java.util.regex.Matcher lc = java.util.regex.Pattern.compile("lconst_([01])").matcher(m);
        if (lc.matches()) {
            mv.visitInsn(Opcodes.LCONST_0 + Integer.parseInt(lc.group(1)));
            return;
        }
        int op = opcode(m);
        if (op < 0) {
            throw new IllegalStateException("unknown mnemonic in: " + line);
        }
        switch (m) {
            case "bipush", "sipush" -> mv.visitIntInsn(op, Integer.parseInt(t[1]));
            case "iload", "lload", "aload", "istore", "lstore", "astore", "ret" -> mv.visitVarInsn(op, Integer.parseInt(t[1]));
            case "iinc" -> mv.visitIincInsn(Integer.parseInt(t[1]), Integer.parseInt(t[2]));
            case "ldc" -> {
                String c = t[1];
                if (c.endsWith("L")) {
                    mv.visitLdcInsn(Long.parseLong(c.substring(0, c.length() - 1)));
                } else if (c.endsWith("F")) {
                    mv.visitLdcInsn(Float.parseFloat(c.substring(0, c.length() - 1)));
                } else if (c.endsWith("D")) {
                    mv.visitLdcInsn(Double.parseDouble(c.substring(0, c.length() - 1)));
                } else if (c.startsWith("\"")) {
                    mv.visitLdcInsn(c.substring(1, c.length() - 1));
                } else {
                    mv.visitLdcInsn(Integer.parseInt(c));
                }
            }
            // a trailing `itf` names an InterfaceMethodref (MethodInsnNode.itf), which the verifier takes at an invokespecial from version 52 on
            case "invokestatic", "invokespecial", "invokevirtual" -> mv.visitMethodInsn(op, t[1], t[2], t[3], t.length > 4 && t[4].equals("itf"));
            case "invokeinterface" -> mv.visitMethodInsn(op, t[1], t[2], t[3], true);
            case "getstatic", "putstatic", "getfield", "putfield" -> mv.visitFieldInsn(op, t[1], t[2], t[3]);
            case "new", "checkcast", "instanceof", "anewarray" -> mv.visitTypeInsn(op, t[1]);
            case "multianewarray" -> mv.visitMultiANewArrayInsn(t[1], Integer.parseInt(t[2]));
            case "goto", "jsr", "ifeq", "ifne", "iflt", "ifge", "ifgt", "ifle", "if_icmpeq", "if_icmpne", "if_icmplt", "if_icmpge",
                    "if_icmpgt", "if_icmple", "if_acmpeq", "if_acmpne", "ifnull", "ifnonnull" -> mv.visitJumpInsn(op, label(labels, t[1]));
            case "tableswitch" -> { // <low>: L L … default: L
                int low = Integer.parseInt(t[1].substring(0, t[1].length() - 1));
                List<Label> ls = new ArrayList<>();
                Label dflt = null;
                for (int i = 2; i < t.length; i++) {
                    if (t[i].equals("default:")) {
                        dflt = label(labels, t[i + 1]);
                        break;
                    }
                    ls.add(label(labels, t[i]));
                }
                mv.visitTableSwitchInsn(low, low + ls.size() - 1, dflt, ls.toArray(new Label[0]));
            }
            case "lookupswitch" -> { // <key>:L … default:L
                List<Integer> keys = new ArrayList<>();
                List<Label> ls = new ArrayList<>();
                Label dflt = null;
                for (int i = 1; i < t.length; i++) {
                    String[] kv = t[i].split(":");
                    if (kv[0].equals("default")) {
                        dflt = label(labels, kv[1]);
                    } else {
                        keys.add(Integer.parseInt(kv[0]));
                        ls.add(label(labels, kv[1]));
                    }
                }
                mv.visitLookupSwitchInsn(dflt, keys.stream().mapToInt(Integer::intValue).toArray(), ls.toArray(new Label[0]));
            }
            default -> mv.visitInsn(op);
        }
    }
}
