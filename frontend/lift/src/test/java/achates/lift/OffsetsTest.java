package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.spi.ToolProvider;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Label;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodNode;

/**
 * The offsets the lifter computes from the Code attribute ({@code docs/ir-spec.md} A4) against {@code javap -c}, for every
 * method of classes that hold what makes instruction lengths irregular: {@code tableswitch} and {@code lookupswitch} with
 * their padding, the {@code wide} forms, {@code ldc_w}, {@code goto_w}. The oracle is the JDK's own disassembler.
 */
@Tag("fast")
class OffsetsTest {
    private static final Pattern INSTRUCTION = Pattern.compile("^\\s+(\\d+): ([a-z][a-z0-9_]*)\\b.*$");

    /** The offsets {@code javap -c -p} prints for each method with code, in class-file order. */
    private static List<List<Integer>> javapOffsets(Path dir, String className) {
        StringWriter out = new StringWriter();
        PrintWriter pw = new PrintWriter(out);
        int rc = ToolProvider.findFirst("javap").orElseThrow().run(pw, pw, "-c", "-p", "-cp", dir.toString(), className);
        assertEquals(0, rc, out.toString());
        List<List<Integer>> methods = new ArrayList<>();
        for (String line : out.toString().split("\n")) {
            if (line.trim().equals("Code:")) {
                methods.add(new ArrayList<>());
                continue;
            }
            Matcher m = INSTRUCTION.matcher(line);
            if (m.matches() && !methods.isEmpty()) {
                methods.get(methods.size() - 1).add(Integer.parseInt(m.group(1)));
            }
        }
        return methods;
    }

    private static void check(Path dir, String className, byte[] classFile) throws Exception {
        Files.createDirectories(dir.resolve(className.replace('.', '/')).getParent());
        Files.write(dir.resolve(className.replace('.', '/') + ".class"), classFile);
        ClassNode cn = new ClassNode();
        new ClassReader(classFile).accept(cn, ClassReader.EXPAND_FRAMES);
        List<List<Integer>> want = javapOffsets(dir, className);
        int k = 0;
        for (MethodNode mn : cn.methods) {
            if (mn.instructions.size() == 0) {
                continue;
            }
            Code code = Code.read(className + "#" + mn.name + mn.desc, classFile, mn);
            List<Integer> got = new ArrayList<>();
            for (int o : code.offset) {
                got.add(o);
            }
            assertEquals(want.get(k), got, className + "#" + mn.name + mn.desc);
            k++;
        }
        assertEquals(want.size(), k);
    }

    @Test
    void switchesWithPaddingAndWideForms(@TempDir Path dir) throws Exception {
        String source = """
                package o;
                public class S {
                    public static int f(int a) {
                        a += 200;
                        int b = a;
                        switch (a) { case 1: return 1; case 2: return 2; case 3: return 3; }
                        switch (b) { case 1: return 1; case 100: return 2; }
                        return a;
                    }
                    public static int g(int a) { switch (a) { case 10: return 1; case 11: return 2; default: return 3; } }
                    public static int h(int a) { switch (a) { case 1: return 1; case 1000: return 2; case 100000: return 3; default: return 4; } }
                    public static long l(long a) { long r = a; for (int i = 0; i < 10; i++) { r += i; } return r; }
                    public static int i(int a) { return a; }
                    public static int j(int a) { int x = a; return x + 1; }
                    public static int k(int a, int b) { switch (b) { case 0: return a; default: return 2; } }
                }
                """;
        check(dir, "o.S", Compile.java("o.S", source).get("o.S"));
    }

    @Test
    void wideLoadsStoresAndIincWithManyLocals(@TempDir Path dir) throws Exception {
        StringBuilder body = new StringBuilder();
        for (int i = 0; i < 300; i++) {
            body.append("int v").append(i).append(" = a + ").append(i).append("; ");
        }
        body.append("v299 += 1000; v298 -= 129; v297 += 1; long w = v299; w += v298; return v0 + v299 + w;");
        String source = "package o; public class W { public static long f(int a) { " + body + " } }";
        check(dir, "o.W", Compile.java("o.W", source).get("o.W"));
    }

    @Test
    void ldcWAndLdc2W(@TempDir Path dir) throws Exception {
        StringBuilder body = new StringBuilder("int s = a; long t = 0; ");
        for (int i = 0; i < 300; i++) {
            body.append("s += ").append(100000 + i).append("; t += ").append(10000000000L + i).append("L; ");
        }
        body.append("return s + t;");
        String source = "package o; public class L { public static long f(int a) { " + body + " } }";
        byte[] classFile = Compile.java("o.L", source).get("o.L");
        check(dir, "o.L", classFile);
        // and the constants are what they say: ldc_w is read as ldc, and lifted
        Map<String, byte[]> classes = Map.of("o.L", classFile);
        Jvm.agree(classes, "o.L#f(I)J", 50);
    }

    @Test
    void gotoW(@TempDir Path dir) throws Exception {
        // A jump over more than 32 KiB: ASM writes goto_w.
        Asm asm = new Asm("o.G").method("m", "()I", mv -> {
            Label end = new Label();
            mv.visitJumpInsn(Opcodes.GOTO, end);
            for (int i = 0; i < 17000; i++) {
                mv.visitInsn(Opcodes.ICONST_0);
                mv.visitInsn(Opcodes.POP);
            }
            mv.visitLabel(end);
            mv.visitInsn(Opcodes.ICONST_0);
            mv.visitInsn(Opcodes.IRETURN);
        });
        byte[] classFile = asm.classes().get("o.G");
        check(dir, "o.G", classFile);
        ClassNode cn = new ClassNode();
        new ClassReader(classFile).accept(cn, ClassReader.EXPAND_FRAMES);
        MethodNode mn = cn.methods.stream().filter(m -> m.name.equals("m")).findFirst().orElseThrow();
        Code code = Code.read("o.G#m()I", classFile, mn);
        assertEquals(5, code.offset[1] - code.offset[0], "goto_w is five bytes");
        Lift.expectReasons(asm.classes(), "o.G#m()I", "UNSUPPORTED_INSN:goto@0");
    }

    @Test
    void offsetsAreSortedAndTheLastInstructionEndsTheCode(@TempDir Path dir) throws Exception {
        Map<String, byte[]> classes = Compile.java("o.T", "package o; public class T { public static int f(int a) { return a * 2; } }");
        ClassNode cn = new ClassNode();
        new ClassReader(classes.get("o.T")).accept(cn, ClassReader.EXPAND_FRAMES);
        MethodNode mn = cn.methods.stream().filter(m -> m.name.equals("f")).findFirst().orElseThrow();
        Code code = Code.read("o.T#f(I)I", classes.get("o.T"), mn);
        assertEquals(List.of(0, 1, 2, 3), java.util.stream.IntStream.of(code.offset).boxed().toList());
        assertEquals(2, code.indexAtOffset(2));
        assertEquals(-1, code.indexAtOffset(9));
        assertTrue(code.size() == 4);
    }
}
