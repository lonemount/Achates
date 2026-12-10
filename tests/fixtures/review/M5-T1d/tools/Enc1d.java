import java.io.ByteArrayOutputStream;
import java.util.ArrayList;
import java.util.List;
import java.util.function.BiFunction;
import org.objectweb.asm.Opcodes;

/**
 * M5-T1d round 2: initializers written byte by byte (tools/Cf1d.java), judged by Review1d's three ways (the product's run, review/M1-S1's
 * Statics5, the JVM). Round 1's F1 repair reads each initializer with {@code Code.readInitializer}, which still compares the raw
 * instruction stream with ASM's and now turns any disagreement into a refusal instead of a stop. So a gap in that raw reading would hide as
 * a {@code CLINIT_SIDE_EFFECT} where L38.3 extracts. Two families:
 * <ul>
 *   <li>{@code enc}: every encoding L38.3's closed list names, as no compiler and no ASM writer writes them: {@code ldc_w} and {@code ldc2_w}
 *       (an allocation count by {@code ldc_w} too), {@code goto_w} forward (with dead code at 49) and backward, the long forms of the loads,
 *       stores and {@code iinc} without {@code wide}, their short forms, the {@code dup} and {@code swap} forms, {@code tableswitch} and
 *       {@code lookupswitch} at each of the four paddings, with zero and non-zero padding bytes, and a {@code lookupswitch} whose keys are
 *       not sorted (the JVM's verifier decides; L38.4);
 *   <li>{@code meta}: what the repair no longer judges, so that the JVM's definition decides (L38.3: "Labels, lines and frames are not
 *       opcodes"; L38.4): a LocalVariableTypeTable entry inside an instruction, an unknown attribute in Code, a LineNumberTable out of order
 *       with a repeated pc, LocalVariableTable entries of length 0, past max_locals, repeated, ending inside an instruction, a StackMapTable
 *       frame the code does not need and one inside an instruction, and a {@code <clinit>(I)V} beside the initializer with a line inside an
 *       instruction.
 * </ul>
 */
final class Enc1d implements Opcodes {
    private Enc1d() {}

    /** A code array, byte by byte. */
    static final class Asm {
        final ByteArrayOutputStream o = new ByteArrayOutputStream();
        int pc() { return o.size(); }
        Asm b(int... bs) { for (int x : bs) o.write(x); return this; }
        Asm u2(int v) { o.write(v >> 8); o.write(v); return this; }
        Asm s4(int v) { o.write(v >>> 24); o.write(v >> 16); o.write(v >> 8); o.write(v); return this; }
        byte[] bytes() { return o.toByteArray(); }
    }

    /**
     * p/D at {@code major}: {@code public static final} K I, L J, M I, T [I, and a {@code <clinit>()V} whose code {@code body} writes
     * (it returns the Code attribute's inner attributes), with no exception table.
     */
    static byte[] holder(int major, int maxStack, int maxLocals, BiFunction<Cf1d, Asm, List<Cf1d.Attr>> body) {
        Cf1d f = new Cf1d();
        f.field(Review1d.PSF, "K", "I");
        f.field(Review1d.PSF, "L", "J");
        f.field(Review1d.PSF, "M", "I");
        f.field(Review1d.PSF, "T", "[I");
        Asm a = new Asm();
        List<Cf1d.Attr> inner = body.apply(f, a);
        f.method(ACC_STATIC, "<clinit>", "()V", f.code(maxStack, maxLocals, a.bytes(), new int[0][], inner));
        return f.build(major, ACC_PUBLIC | ACC_SUPER, "p/D", "java/lang/Object");
    }

    static int k(Cf1d f) { return f.fieldref("p/D", "K", "I"); }
    static int l(Cf1d f) { return f.fieldref("p/D", "L", "J"); }
    static int m(Cf1d f) { return f.fieldref("p/D", "M", "I"); }
    static int t(Cf1d f) { return f.fieldref("p/D", "T", "[I"); }

    static Cf1d.Attr smt(Cf1d f, int frames, int... bytes) {
        ByteArrayOutputStream o = new ByteArrayOutputStream();
        o.write(frames >> 8); o.write(frames);
        for (int b : bytes) o.write(b);
        return f.attr("StackMapTable", o.toByteArray());
    }

    static void judge(String name, byte[] holder) {
        Review1d.Case c = new Review1d.Case(name);
        c.put("p/D", holder);
        Review1d.oneEach(c, "p/R", Review1d.read("p/D", "K", "I"), Review1d.read("p/D", "L", "J"), Review1d.read("p/D", "M", "I"),
                Review1d.read("p/D", "T", "[I", 0), Review1d.read("p/D", "T", "[I", 1), Review1d.length("p/D", "T", "[I"));
        Review1d.judge(c);
    }

    // ---------------------------------------------------------------- enc

    static void enc() {
        for (int v : new int[] {49, 65}) {
            // ldc_w and ldc2_w of their tags, an ldc_w count, an ldc_w of a small index: K = 70000, L = 2^40 + 3, M = 7, T = {-5, 0, 123456}
            judge("enc/ldc-w/v" + v, holder(v, 4, 0, (f, a) -> {
                int i70000 = f.integer(70000), i3 = f.integer(3), in5 = f.integer(-5), i7 = f.integer(7), i123456 = f.integer(123456);
                int j = f.lng(1099511627779L);
                a.b(0x13).u2(i70000).b(0xb3).u2(k(f));                  // ldc_w 70000; putstatic K
                a.b(0x14).u2(j).b(0xb3).u2(l(f));                       // ldc2_w; putstatic L
                a.b(0x13).u2(i3).b(0xbc, 10);                           // ldc_w 3; newarray int
                a.b(0x59, 0x03).b(0x13).u2(in5).b(0x4f);                // dup iconst_0 ldc_w -5 iastore
                a.b(0x59, 0x05).b(0x12, i123456).b(0x4f);               // dup iconst_2 ldc 123456 iastore
                a.b(0xb3).u2(t(f));
                a.b(0x13).u2(i7).b(0xb3).u2(m(f));                      // ldc_w 7; putstatic M
                a.b(0xb1);
                return List.of();
            }));
            // goto_w forward to the next instruction: K = 7, T = {0, 0}, M = 42, L = 2^40 + 3
            judge("enc/goto-w/v" + v, holder(v, 2, 0, (f, a) -> {
                int j = f.lng(1099511627779L);
                a.b(0x10, 7).b(0xc8).s4(5);                             // 0 bipush 7; 2 goto_w -> 7
                a.b(0xb3).u2(k(f));                                     // 7 putstatic K
                a.b(0x05, 0xbc, 10).b(0xb3).u2(t(f));                   // iconst_2 newarray int putstatic T
                a.b(0x10, 42).b(0xb3).u2(m(f));
                a.b(0x14).u2(j).b(0xb3).u2(l(f));
                a.b(0xb1);
                return v >= 50 ? List.of(smt(f, 1, 64 + 7, 1)) : List.of();   // same_locals_1_stack_item (int) at 7
            }));
        }
        // goto_w over dead code at 49 (no frames): K = 7
        judge("enc/goto-w-dead/v49", holder(49, 2, 0, (f, a) -> {
            a.b(0x10, 7).b(0xc8).s4(8);                                 // 0 bipush 7; 2 goto_w -> 10
            a.b(0x03, 0x57, 0x02);                                      // 7 iconst_0 pop iconst_m1 (dead)
            a.b(0xb3).u2(k(f));                                         // 10 putstatic K
            a.b(0x05, 0xbc, 10).b(0xb3).u2(t(f));
            a.b(0xb1);
            return List.of();
        }));
        // a dead backward goto_w: the grammar's clause (every target strictly after its branch) refuses D
        judge("enc/goto-w-back/v49", holder(49, 2, 0, (f, a) -> {
            a.b(0xc8).s4(10);                                           // 0 goto_w -> 10
            a.b(0xc8).s4(-5);                                           // 5 goto_w -> 0 (dead)
            a.b(0x10, 7).b(0xb3).u2(k(f));                              // 10 bipush 7 putstatic K
            a.b(0x05, 0xbc, 10).b(0xb3).u2(t(f));
            a.b(0xb1);
            return List.of();
        }));
        for (int v : new int[] {49, 65}) {
            // the long forms without wide, then the short forms: K = 14, L = -1, T = {0, 6}, M = 3
            judge("enc/forms/v" + v, holder(v, 4, 4, (f, a) -> {
                int jm2 = f.lng(-2);
                a.b(0x10, 9, 0x36, 0, 0x84, 0, 5, 0x15, 0).b(0xb3).u2(k(f));          // bipush 9 istore 0 iinc 0 5 iload 0
                a.b(0x14).u2(jm2).b(0x37, 1, 0x16, 1, 0x0a, 0x61).b(0xb3).u2(l(f));   // ldc2_w -2 lstore 1 lload 1 lconst_1 ladd
                a.b(0x05, 0xbc, 10, 0x3a, 3, 0x19, 3, 0x04, 0x10, 6, 0x4f, 0x19, 3).b(0xb3).u2(t(f));   // astore 3, aload 3
                a.b(0x06, 0x3b, 0x1a, 0x09, 0x40, 0x1f, 0x88, 0x60).b(0xb3).u2(m(f)); // iconst_3 istore_0 iload_0 lconst_0 lstore_1 lload_1 l2i iadd
                a.b(0x04, 0xbc, 10, 0x4e, 0x2d, 0x57);                                 // iconst_1 newarray int astore_3 aload_3 pop
                a.b(0xb1);
                return List.of();
            }));
            // swap, dup_x1, dup_x2 (both forms), dup2, dup2_x1, dup2_x2, pop2: K = 16, L = 1, M = -2, T = {0, 0}
            judge("enc/dups/v" + v, holder(v, 8, 0, (f, a) -> {
                a.b(0x04, 0x05, 0x5f, 0x64).b(0xb3).u2(k(f));                         // iconst_1 iconst_2 swap isub: 1
                a.b(0x0a, 0x05, 0x5b, 0x57).b(0xb3).u2(l(f)).b(0xb3).u2(m(f));       // lconst_1 iconst_2 dup_x2 pop: L 1, M 2
                a.b(0x07, 0x0a, 0x5d, 0x58).b(0xb3).u2(m(f)).b(0xb3).u2(l(f));       // iconst_4 lconst_1 dup2_x1 pop2: M 4, L 1
                a.b(0x0a, 0x09, 0x5e, 0x58, 0x61).b(0xb3).u2(l(f));                   // lconst_1 lconst_0 dup2_x2 pop2 ladd: 1
                a.b(0x04, 0x05, 0x06, 0x5b, 0x60, 0x60, 0x60).b(0xb3).u2(k(f));       // iconst_1 iconst_2 iconst_3 dup_x2 iadd x3: 9
                a.b(0x08, 0x06, 0x5c, 0x60, 0x60, 0x60).b(0xb3).u2(k(f));             // iconst_5 iconst_3 dup2 iadd x3: 16
                a.b(0x04, 0x05, 0x06, 0x5a, 0x64, 0x68, 0x60).b(0xb3).u2(m(f));       // iconst_1 iconst_2 iconst_3 dup_x1 isub imul iadd: -2
                a.b(0x04, 0x05, 0x58);                                                 // iconst_1 iconst_2 pop2
                a.b(0x05, 0xbc, 10).b(0xb3).u2(t(f));
                a.b(0xb1);
                return List.of();
            }));
            for (boolean table : new boolean[] {true, false}) {
                for (int s = 1; s <= 4; s++) {
                    int pad = (4 - (s + 1) % 4) % 4;
                    for (boolean nonzero : new boolean[] {false, true}) {
                        if (nonzero && pad == 0) continue;
                        judge("enc/" + (table ? "tableswitch" : "lookupswitch") + "/pad" + pad + (nonzero ? "/nonzero" : "/zero") + "/v" + v,
                                switchHolder(v, table, s, nonzero, false));
                    }
                }
            }
            judge("enc/lookupswitch/unsorted/v" + v, switchHolder(v, false, 1, false, true));
        }
    }

    /**
     * The key 1 pushed in {@code s} bytes (iconst_1; bipush 1; sipush 1; iconst_0 pop bipush 1), so the switch at offset s has each
     * padding; cases 0 and 1 and the default each push a value and jump forward to {@code putstatic K}: K = 11, T = {0, 0}.
     */
    static byte[] switchHolder(int major, boolean table, int s, boolean nonzero, boolean unsorted) {
        return holder(major, 2, 0, (f, a) -> {
            switch (s) {
                case 1 -> a.b(0x04);
                case 2 -> a.b(0x10, 1);
                case 3 -> a.b(0x11, 0, 1);
                default -> a.b(0x03, 0x57, 0x10, 1);
            }
            int at = a.pc();
            int pad = (4 - (at + 1) % 4) % 4;
            int after = at + 1 + pad + (table ? 20 : 24);
            int l0 = after, l1 = after + 5, ld = after + 10, end = after + 12;
            a.b(table ? 0xaa : 0xab);
            for (int i = 0; i < pad; i++) a.b(nonzero ? 0xab : 0);
            a.s4(ld - at);
            if (table) a.s4(0).s4(1).s4(l0 - at).s4(l1 - at);
            else if (unsorted) a.s4(2).s4(1).s4(l1 - at).s4(0).s4(l0 - at);
            else a.s4(2).s4(0).s4(l0 - at).s4(1).s4(l1 - at);
            a.b(0x10, 10, 0xa7).u2(end - (l0 + 2));                    // L0: bipush 10; goto end
            a.b(0x10, 11, 0xa7).u2(end - (l1 + 2));                    // L1: bipush 11; goto end
            a.b(0x10, 12);                                              // default: bipush 12
            a.b(0xb3).u2(k(f));                                         // end: putstatic K
            a.b(0x05, 0xbc, 10).b(0xb3).u2(t(f));
            a.b(0xb1);
            // same_frame at L0, L1 and the default; same_locals_1_stack_item (int) at end
            return major >= 50 ? List.of(smt(f, 4, l0, l1 - l0 - 1, ld - l1 - 1, 64 + end - ld - 1, 1)) : List.of();
        });
    }

    // ---------------------------------------------------------------- meta

    /**
     * Review1d.dbgHolder's code (T = {7, 8}; K = 5 by ConstantValue; offsets 0 1 3 4 5 7 8 9 10 12 13 16, code_length 17) with the
     * Code attribute's inner attributes {@code inner} gives, and with {@code otherClinit} a {@code <clinit>(I)V} whose
     * {@code bipush 1 pop return} has a LineNumberTable entry at offset 1, inside {@code bipush}.
     */
    static byte[] metaHolder(int major, boolean otherClinit, java.util.function.Function<Cf1d, List<Cf1d.Attr>> inner) {
        Cf1d f = new Cf1d();
        int t = f.fieldref("p/D", "T", "[I");
        byte[] code = Cf1d.bytes(0x05, 0xbc, 10, 0x59, 0x03, 0x10, 7, 0x4f, 0x59, 0x04, 0x10, 8, 0x4f, 0xb3, Cf1d.hi(t), Cf1d.lo(t), 0xb1);
        f.field(Review1d.PSF, "T", "[I");
        f.field(Review1d.PSF, "K", "I", f.constantValue(f.integer(5)));
        List<Cf1d.Attr> attrs = new ArrayList<>(List.of(f.lines(0, 10, 13, 11)));
        attrs.addAll(inner.apply(f));
        f.method(ACC_STATIC, "<clinit>", "()V", f.code(4, 2, code, new int[0][], attrs));
        if (otherClinit) f.method(ACC_STATIC, "<clinit>", "(I)V", f.code(1, 1, Cf1d.bytes(0x10, 1, 0x57, 0xb1), new int[0][], List.of(f.lines(0, 20, 1, 21))));
        return f.build(major, ACC_PUBLIC | ACC_SUPER, "p/D", "java/lang/Object");
    }

    /** A LocalVariableTable or LocalVariableTypeTable of {start, length, name, descriptor, index} entries. */
    static Cf1d.Attr table(Cf1d f, String name, Object[]... entries) {
        ByteArrayOutputStream o = new ByteArrayOutputStream();
        o.write(entries.length >> 8); o.write(entries.length);
        for (Object[] e : entries) {
            int[] v = {(Integer) e[0], (Integer) e[1], f.utf((String) e[2]), f.utf((String) e[3]), (Integer) e[4]};
            for (int x : v) { o.write(x >> 8); o.write(x); }
        }
        return f.attr(name, o.toByteArray());
    }

    static void metaJudge(String name, byte[] holder) {
        Review1d.Case c = new Review1d.Case(name);
        c.put("p/D", holder);
        Review1d.oneEach(c, "p/R", Review1d.read("p/D", "T", "[I", 1), Review1d.length("p/D", "T", "[I"), Review1d.read("p/D", "K", "I"));
        Review1d.judge(c);
    }

    static void meta() {
        for (int v : new int[] {49, 52, 65}) {
            metaJudge("meta/lvtt-inside/v" + v, metaHolder(v, false, f -> List.of(table(f, "LocalVariableTypeTable", new Object[] {2, 15, "x", "I", 0}))));
        }
        for (int v : new int[] {49, 65}) {
            metaJudge("meta/unknown-in-code/v" + v, metaHolder(v, false, f -> List.of(f.attr("Review1dNote", Cf1d.bytes(1, 2, 3)))));
            metaJudge("meta/lnt-order/v" + v, metaHolder(v, false, f -> List.of(f.lines(13, 11, 0, 10, 0, 12, 5, 9))));
            metaJudge("meta/lvt-zero/v" + v, metaHolder(v, false, f -> List.of(table(f, "LocalVariableTable", new Object[] {0, 0, "x", "I", 0}))));
            metaJudge("meta/lvt-slot/v" + v, metaHolder(v, false, f -> List.of(table(f, "LocalVariableTable", new Object[] {0, 17, "x", "I", 200}))));
            metaJudge("meta/lvt-repeated/v" + v, metaHolder(v, false, f -> List.of(table(f, "LocalVariableTable",
                    new Object[] {0, 17, "x", "I", 0}, new Object[] {0, 17, "x", "I", 0}))));
            metaJudge("meta/lvt-end-inside/v" + v, metaHolder(v, false, f -> List.of(table(f, "LocalVariableTable", new Object[] {0, 2, "x", "I", 0}))));
            metaJudge("meta/other-clinit-lnt/v" + v, metaHolder(v, true, f -> List.of()));
        }
        for (int v : new int[] {52, 65}) {
            // a frame at offset 1 (newarray, the count on the stack) that straight-line code does not need; and one at offset 2, inside it
            metaJudge("meta/smt-extra/v" + v, metaHolder(v, false, f -> List.of(smt(f, 1, 64 + 1, 1))));
            metaJudge("meta/smt-inside/v" + v, metaHolder(v, false, f -> List.of(smt(f, 1, 64 + 2, 1))));
        }
    }
}
