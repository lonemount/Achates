import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Stream;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.util.Printer;

/**
 * Reviewer's assembler for the listings of docs/fixture-format.md section 7 (the subset the M2 shapes need: `.class`,
 * `.method` … `.end`, labels, the instructions of sections 6 and 7 of the IR spec, `tableswitch`, `lookupswitch`,
 * `invokestatic`, `ldc` of ints and longs), and the judge of the `.asm` fixtures of this directory: each `Name.asm` is
 * assembled, lifted by Relift2 (compiler `assembler`), compared byte for byte with `expected/Name.ir.json`, validated under
 * Spec2's rules, and, when a method is lifted, run under Spec2's interpreter against the JVM on the assembled class.
 * The test-only assembler of the tool is M2-T7's; this one is review evidence and does no verification of its own
 * (ASM computes frames and sizes; the JVM verifies the class when it is loaded).
 */
public final class Shapes {
    private Shapes() {}

    /** Assembles a listing into classes by internal name. */
    public static Map<String, byte[]> assemble(String listing) {
        Map<String, byte[]> out = new LinkedHashMap<>();
        ClassWriter cw = null;
        String cls = null;
        // the class header is written at the first method (or at the end): `.super` and `.implements` come after `.class` (fixture-format section 7)
        String superName = null;
        List<String> interfaces = null;
        int major = 0, classAccess = 0;
        boolean visited = false;
        MethodVisitor mv = null;
        Map<String, Label> labels = null;
        for (String raw : listing.split("\n")) {
            String line = raw;
            if (line.startsWith("//")) continue;                 // the fixture header
            boolean inString = false;
            for (int i = 0; i < line.length(); i++) {
                char c = line.charAt(i);
                if (c == '"' && (i == 0 || line.charAt(i - 1) != '\\')) inString = !inString;
                // docs/fixture-format.md section 7: a `;` that starts a token begins a comment; one inside a token (`Ljava/lang/String;`) is part of it
                else if (c == ';' && !inString && (i == 0 || Character.isWhitespace(line.charAt(i - 1)))) { line = line.substring(0, i); break; }
            }
            line = line.strip();
            if (line.isEmpty()) continue;
            String[] t = line.split("\\s+");
            if (t[0].equals(".class")) {
                if (cw != null) {
                    if (!visited) cw.visit(major, classAccess, cls, null, superName, interfaces.toArray(new String[0]));
                    cw.visitEnd();
                    out.put(cls, cw.toByteArray());
                }
                int i = 1;
                classAccess = Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER;
                while (List.of("final", "abstract", "interface").contains(t[i])) {
                    classAccess |= switch (t[i]) { case "final" -> Opcodes.ACC_FINAL; case "abstract" -> Opcodes.ACC_ABSTRACT; default -> Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT; };
                    i++;
                }
                cls = t[i];
                major = Integer.parseInt(t[i + 1]);
                // docs/fixture-format.md section 7: frames are computed for major version 50 or later; an older class keeps its dead code
                cw = new ClassWriter(major >= 50 ? ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS : ClassWriter.COMPUTE_MAXS);
                superName = "java/lang/Object";
                interfaces = new java.util.ArrayList<>();
                visited = false;
            } else if (t[0].equals(".super")) {
                superName = t[1];
            } else if (t[0].equals(".implements")) {
                interfaces.add(t[1]);
            } else if (t[0].equals(".field")) {
                throw new IllegalStateException("not in this assembler's subset: " + line);
            } else if (t[0].equals(".method")) {
                if (!visited) { cw.visit(major, classAccess, cls, null, superName, interfaces.toArray(new String[0])); visited = true; }
                int i = 1, access = 0;
                while (List.of("public", "private", "protected", "static", "final", "abstract", "synchronized").contains(t[i])) {
                    access |= switch (t[i]) {
                        case "public" -> Opcodes.ACC_PUBLIC; case "private" -> Opcodes.ACC_PRIVATE; case "protected" -> Opcodes.ACC_PROTECTED;
                        case "static" -> Opcodes.ACC_STATIC; case "final" -> Opcodes.ACC_FINAL; case "abstract" -> Opcodes.ACC_ABSTRACT; default -> Opcodes.ACC_SYNCHRONIZED;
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
            } else {
                insn(mv, labels, t, line);
            }
        }
        if (cw != null) {
            if (!visited) cw.visit(major, classAccess, cls, null, superName, interfaces.toArray(new String[0]));
            cw.visitEnd();
            out.put(cls, cw.toByteArray());
        }
        return out;
    }

    static Label label(Map<String, Label> labels, String name) { return labels.computeIfAbsent(name, k -> new Label()); }

    static int opcode(String mnemonic) {
        String m = mnemonic.toUpperCase(java.util.Locale.ROOT);
        for (int i = 0; i < Printer.OPCODES.length; i++) if (m.equals(Printer.OPCODES[i])) return i;
        // the short forms: iload_0 ... , iconst_m1 handled by the caller
        return -1;
    }

    static void insn(MethodVisitor mv, Map<String, Label> labels, String[] t, String line) {
        String m = t[0];
        Matcher sf = Pattern.compile("([ila](?:load|store))_([0-3])").matcher(m);
        if (sf.matches()) { mv.visitVarInsn(opcode(sf.group(1)), Integer.parseInt(sf.group(2))); return; }
        if (m.equals("iconst_m1")) { mv.visitInsn(Opcodes.ICONST_M1); return; }
        Matcher ic = Pattern.compile("iconst_([0-5])").matcher(m);
        if (ic.matches()) { mv.visitInsn(Opcodes.ICONST_0 + Integer.parseInt(ic.group(1))); return; }
        Matcher lc = Pattern.compile("lconst_([01])").matcher(m);
        if (lc.matches()) { mv.visitInsn(Opcodes.LCONST_0 + Integer.parseInt(lc.group(1))); return; }
        int op = opcode(m);
        if (op < 0) throw new IllegalStateException("unknown mnemonic in: " + line);
        switch (m) {
            case "bipush", "sipush" -> mv.visitIntInsn(op, Integer.parseInt(t[1]));
            case "iload", "lload", "aload", "istore", "lstore", "astore", "ret" -> mv.visitVarInsn(op, Integer.parseInt(t[1]));
            case "iinc" -> mv.visitIincInsn(Integer.parseInt(t[1]), Integer.parseInt(t[2]));
            case "ldc" -> {
                String c = t[1];
                if (c.endsWith("L")) mv.visitLdcInsn(Long.parseLong(c.substring(0, c.length() - 1)));
                else if (c.endsWith("F")) mv.visitLdcInsn(Float.parseFloat(c.substring(0, c.length() - 1)));
                else if (c.endsWith("D")) mv.visitLdcInsn(Double.parseDouble(c.substring(0, c.length() - 1)));
                else if (c.startsWith("\"")) mv.visitLdcInsn(c.substring(1, c.length() - 1));
                else mv.visitLdcInsn(Integer.parseInt(c));
            }
            case "invokestatic", "invokespecial", "invokevirtual" -> mv.visitMethodInsn(op, t[1], t[2], t[3], false);
            case "invokeinterface" -> mv.visitMethodInsn(op, t[1], t[2], t[3], true);
            case "getstatic", "putstatic", "getfield", "putfield" -> mv.visitFieldInsn(op, t[1], t[2], t[3]);
            case "new", "checkcast", "instanceof", "anewarray" -> mv.visitTypeInsn(op, t[1]);
            case "goto", "jsr", "ifeq", "ifne", "iflt", "ifge", "ifgt", "ifle", "if_icmpeq", "if_icmpne", "if_icmplt", "if_icmpge", "if_icmpgt", "if_icmple",
                 "if_acmpeq", "if_acmpne", "ifnull", "ifnonnull" -> mv.visitJumpInsn(op, label(labels, t[1]));
            case "tableswitch" -> {
                // <low>: L L ... default: L
                int low = Integer.parseInt(t[1].substring(0, t[1].length() - 1));
                List<Label> ls = new ArrayList<>();
                Label dflt = null;
                for (int i = 2; i < t.length; i++) {
                    if (t[i].equals("default:")) { dflt = label(labels, t[i + 1]); break; }
                    ls.add(label(labels, t[i]));
                }
                mv.visitTableSwitchInsn(low, low + ls.size() - 1, dflt, ls.toArray(new Label[0]));
            }
            case "lookupswitch" -> {
                List<Integer> keys = new ArrayList<>();
                List<Label> ls = new ArrayList<>();
                Label dflt = null;
                for (int i = 1; i < t.length; i++) {
                    String[] kv = t[i].split(":");
                    if (kv[0].equals("default")) dflt = label(labels, kv[1]);
                    else { keys.add(Integer.parseInt(kv[0])); ls.add(label(labels, kv[1])); }
                }
                mv.visitLookupSwitchInsn(dflt, keys.stream().mapToInt(Integer::intValue).toArray(), ls.toArray(new Label[0]));
            }
            default -> mv.visitInsn(op);
        }
    }

    /** The primary class of a listing: the first `.class` line. */
    static String primary(String listing) {
        for (String raw : listing.split("\n")) {
            String line = raw.strip();
            if (line.startsWith(".class")) {
                String[] t = line.split("\\s+");
                int i = 1;
                while (List.of("final", "abstract", "interface").contains(t[i])) i++;
                return t[i];
            }
        }
        throw new IllegalStateException("no .class line");
    }

    /** Judges every `.asm` fixture of a directory against `expected/<Name>.ir.json`. */
    public static void run(Path dir, Path tmp) throws Exception {
        List<Path> files;
        try (Stream<Path> s = Files.list(dir)) { files = s.filter(p -> p.toString().endsWith(".asm")).sorted().toList(); }
        if (files.isEmpty()) Judge.fail("no .asm fixtures in " + dir);
        for (Path f : files) {
            String name = f.getFileName().toString().replace(".asm", "");
            String listing = new String(Files.readAllBytes(f), StandardCharsets.UTF_8);
            Path expected = dir.resolve("expected").resolve(name + ".ir.json");
            if (!Files.isRegularFile(expected)) { Judge.fail(name + ".asm: no expected/" + name + ".ir.json"); continue; }
            Map<String, byte[]> classes = assemble(listing);
            String prim = primary(listing);
            Path classDir = tmp.resolve(name).resolve("classes");
            for (var e : classes.entrySet()) { Path p = classDir.resolve(e.getKey() + ".class"); Files.createDirectories(p.getParent()); Files.write(p, e.getValue()); }
            // the JVM accepts the class (the differential run would load it)
            try (var cl = new java.net.URLClassLoader(new java.net.URL[] {classDir.toUri().toURL()}, null)) {
                Class.forName(prim.replace('/', '.'), true, cl).getDeclaredMethods();
                Judge.ok(name + ".asm: the assembled class loads and verifies");
            } catch (Throwable t) { Judge.fail(name + ".asm: the JVM rejects the assembled class: " + t); continue; }
            String want = Spec2.readUtf8(expected);
            String got = Spec2.Canonical.document(Relift2.lift(classes, Relift2.entries(classes, prim), "assembler"));
            if (want.equals(got)) Judge.ok(name + ".asm: Relift2 gives expected/" + name + ".ir.json byte for byte");
            else { Judge.fail(name + ".asm: Relift2 differs from the expected document at " + Spec2.firstDiff(want, got)); Files.writeString(tmp.resolve(name).resolve("relift2.json"), got); }
            Object parsed = Spec2.Json.parse(want);
            String canon = Spec2.Canonical.document(Spec2.m(parsed));
            if (!canon.equals(want)) Judge.fail(name + ".asm: the expected document is not canonical at " + Spec2.firstDiff(want, canon));
            List<String> errs = Spec2.Validator.validate(want);
            if (errs.isEmpty()) Judge.ok(name + ".asm: the expected document is valid under this reader's rules"); else Judge.fail(name + ".asm: " + errs);
            boolean anyLifted = Spec2.l(Spec2.m(parsed).get("methods")).stream().anyMatch(x -> !Spec2.m(x).containsKey("refused"));
            if (anyLifted) {
                List<String> cmp = Spec2.compare(Spec2.m(parsed), classDir, Judge.INPUTS, 5, Judge.bounds(listing));
                if (cmp.size() == 1 && cmp.get(0).startsWith("agree:")) Judge.ok(name + ".asm: section 4 agrees with the JVM (" + cmp.get(0).substring(6) + " runs)");
                else Judge.fail(name + ".asm: section 4 against the JVM: " + cmp);
            }
        }
    }
}
