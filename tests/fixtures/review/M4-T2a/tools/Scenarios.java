package review;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.ModuleVisitor;
import org.objectweb.asm.Opcodes;

/**
 * The scenarios of {@link Review2a}, each with what the text gives (docs/ir-spec.md 2.6, L19, L30 to L34, 3.2.3, 7.1; docs/ownership.md
 * section 3 for the checker's status of a method that names a leaf class or an open one). The expectations were derived from the text before
 * the product ran; the pins under {@code expected/} were written by {@code --write} after they held and were read against the text.
 */
final class Scenarios {
    private Scenarios() {}

    static final String BASE = "package p;\npublic class Base { public int x; }\n";
    static final String USE = "package p;\npublic final class Use { public static int get(Base b) { return b.x; } }\n";
    static final String GET = "p.Use#get(Lp/Base;)I";

    static Map<String, String> src(String... pairs) {
        Map<String, String> m = new LinkedHashMap<>();
        for (int i = 0; i < pairs.length; i += 2) m.put(pairs[i], pairs[i + 1]);
        return m;
    }

    static Path dir(String name) { return Review2a.scratch.resolve(name); }

    // ------------------------------------------------------------------ section 1

    static void classSets() throws Exception {
        String accepted = "ACCEPTED", open = "REJECTED [UNSUPPORTED_TYPE:Lp/Base;]";

        // S1: no subclass at all: Base is a leaf class (kind class, super Object, no record names it), an owned class: get is accepted.
        Path a = dir("s1");
        Build2a.javac(a, src("p/Base.java", BASE, "p/Use.java", USE), List.of());
        Review2a.classSet("S1-lone", List.of(a), List.of(GET), List.of("p.Base"), Map.of(GET, "lifted"), Map.of(GET, accepted), null);

        // S2: a subclass that nothing references, in the same root: rule 4 reads every analysed class, so Base has a subclass record and is open.
        a = dir("s2");
        Build2a.javac(a, src("p/Base.java", BASE, "p/Use.java", USE, "p/Sub.java", "package p;\nclass Sub extends Base { }\n"), List.of());
        Review2a.classSet("S2-unreferenced", List.of(a), List.of(GET), List.of("p.Base", "p.Sub"), Map.of(GET, "lifted"), Map.of(GET, open), null);

        // S3: a nested class extends it.
        a = dir("s3");
        Build2a.javac(a, src("p/Base.java", BASE, "p/Use.java", USE, "p/Outer.java", "package p;\npublic class Outer { static class In extends Base { } }\n"), List.of());
        Review2a.classSet("S3-nested", List.of(a), List.of(GET), List.of("p.Base", "p.Outer$In"), Map.of(GET, "lifted"), Map.of(GET, open), null);

        // S4: an anonymous class of an unrelated method extends it.
        a = dir("s4");
        Build2a.javac(a, src("p/Base.java", BASE, "p/Use.java", USE, "p/Maker.java", "package p;\npublic class Maker { static Object make() { return new Base() { }; } }\n"), List.of());
        Review2a.classSet("S4-anonymous", List.of(a), List.of(GET), List.of("p.Base", "p.Maker$1"), Map.of(GET, "lifted"), Map.of(GET, open), null);

        // S5: a local class extends it.
        a = dir("s5");
        Build2a.javac(a, src("p/Base.java", BASE, "p/Use.java", USE, "p/Loc.java", "package p;\npublic class Loc { static int f() { class L extends Base { } return 1; } }\n"), List.of());
        Review2a.classSet("S5-local", List.of(a), List.of(GET), List.of("p.Base", "p.Loc$1L"), Map.of(GET, "lifted"), Map.of(GET, open), null);

        // S6, S7: the subclass is in another root of the class path, a directory, then a jar.
        a = dir("s6a");
        Build2a.javac(a, src("p/Base.java", BASE, "p/Use.java", USE), List.of());
        Path b = dir("s6b");
        Build2a.javac(b, src("p/Sub.java", "package p;\npublic class Sub extends Base { }\n"), List.of(a));
        Review2a.classSet("S6-other-dir", List.of(a, b), List.of(GET), List.of("p.Base", "p.Sub"), Map.of(GET, "lifted"), Map.of(GET, open), null);
        Path jar = Build2a.jar(dir("s7").resolve("sub.jar"), b, null);
        Review2a.classSet("S7-other-jar", List.of(a, jar), List.of(GET), List.of("p.Base", "p.Sub"), Map.of(GET, "lifted"), Map.of(GET, open), null);

        // S8: a later root's p/Sub extends Base, an earlier root's p/Sub does not: the JVM loads the earlier one (the first hit), so no analysed
        // class extends Base and Base is a leaf class. S9: the other way round: the first hit extends Base.
        Path plain = dir("s8plain");
        Build2a.javac(plain, src("p/Sub.java", "package p;\npublic class Sub { }\n"), List.of());
        Review2a.classSet("S8-shadowed-subclass", List.of(a, plain, b), List.of(GET), List.of("p.Base"), Map.of(GET, "lifted"), Map.of(GET, accepted), null);
        Review2a.classSet("S9-first-hit-subclass", List.of(a, b, plain), List.of(GET), List.of("p.Base", "p.Sub"), Map.of(GET, "lifted"), Map.of(GET, open), null);

        // S10: a chain Base <- Mid <- Bot that nothing references: rule 4 on Base adds Mid (kind class), rule 4 on Mid adds Bot.
        a = dir("s10");
        Build2a.javac(a, src("p/Base.java", BASE, "p/Use.java", USE, "p/Mid.java", "package p;\nclass Mid extends Base { }\n",
                "p/Bot.java", "package p;\nfinal class Bot extends Mid { }\n"), List.of());
        Review2a.classSet("S10-chain", List.of(a), List.of(GET), List.of("p.Base", "p.Bot", "p.Mid"), Map.of(GET, "lifted"), Map.of(GET, open), null);

        // S11: an abstract subclass is a subclass too.
        a = dir("s11");
        Build2a.javac(a, src("p/Base.java", BASE, "p/Use.java", USE, "p/AbsSub.java", "package p;\nabstract class AbsSub extends Base { }\n"), List.of());
        Review2a.classSet("S11-abstract-subclass", List.of(a), List.of(GET), List.of("p.AbsSub", "p.Base"), Map.of(GET, "lifted"), Map.of(GET, open), null);

        // S12 to S14: a subclass that cannot be written (its name holds '#'; two instance fields of one name; two levels below): Base cannot be
        // written either (2.6, first bullet), so it is no object class: get's parameter is refused at step 1 (UNSUPPORTED_TYPE) and so is its
        // getfield (L32: its owner is not an object class, UNSUPPORTED_INSN:getfield at 1; section 7: each row fires on its own), no class record.
        String refusedBase = "UNSUPPORTED_TYPE:Lp/Base;, UNSUPPORTED_INSN:getfield@1";
        a = dir("s12");
        Build2a.javac(a, src("p/Base.java", BASE, "p/Use.java", USE), List.of());
        Build2a.write(a, Map.of("p/Sub#X", Build2a.done(Build2a.begin("p/Sub#X", "p/Base", Opcodes.ACC_PUBLIC))));
        Review2a.classSet("S12-unwritable-name", List.of(a), List.of(GET), List.of(), Map.of(GET, refusedBase), Map.of(GET, "REJECTED"), null);
        a = dir("s13");
        Build2a.javac(a, src("p/Base.java", BASE, "p/Use.java", USE), List.of());
        ClassWriter cw = Build2a.begin("p/Dup", "p/Base", Opcodes.ACC_PUBLIC);
        cw.visitField(Opcodes.ACC_PUBLIC, "d", "I", null, null).visitEnd();
        cw.visitField(Opcodes.ACC_PUBLIC, "d", "J", null, null).visitEnd();
        Build2a.write(a, Map.of("p/Dup", Build2a.done(cw)));
        Review2a.classSet("S13-unwritable-fields", List.of(a), List.of(GET), List.of(), Map.of(GET, refusedBase), Map.of(GET, "REJECTED"), null);
        a = dir("s14");
        Build2a.javac(a, src("p/Base.java", BASE, "p/Use.java", USE, "p/Mid.java", "package p;\npublic class Mid extends Base { }\n"), List.of());
        Build2a.write(a, Map.of("p/Bot#Y", Build2a.done(Build2a.begin("p/Bot#Y", "p/Mid", Opcodes.ACC_PUBLIC))));
        Review2a.classSet("S14-unwritable-two-levels", List.of(a), List.of(GET), List.of(), Map.of(GET, refusedBase), Map.of(GET, "REJECTED"), null);

        // S15: a class that cannot be written below another class says nothing of Base.
        a = dir("s15");
        Build2a.javac(a, src("p/Base.java", BASE, "p/Use.java", USE, "p/Other.java", "package p;\npublic class Other { }\n"), List.of());
        Build2a.write(a, Map.of("p/Bad#Z", Build2a.done(Build2a.begin("p/Bad#Z", "p/Other", Opcodes.ACC_PUBLIC))));
        Review2a.classSet("S15-unwritable-elsewhere", List.of(a), List.of(GET), List.of("p.Base"), Map.of(GET, "lifted"), Map.of(GET, accepted), null);

        // S16: Low extends Gap extends Base, and Gap's class file is not on the class path of the run: Low is analysed, its superclass is not, so
        // rule 4 adds nothing and Base is a leaf class (closed_world's second case covers Low: 2.6, "What a reader takes from rule 4").
        a = dir("s16");
        Build2a.javac(a, src("p/Base.java", BASE, "p/Use.java", USE), List.of());
        Path gap = dir("s16gap");
        Build2a.javac(gap, src("p/Gap.java", "package p;\npublic class Gap extends Base { }\n"), List.of(a));
        Build2a.javac(a, src("p/Low.java", "package p;\npublic class Low extends Gap { }\n"), List.of(a, gap));
        Review2a.classSet("S16-gap", List.of(a), List.of(GET), List.of("p.Base"), Map.of(GET, "lifted"), Map.of(GET, accepted), null);

        // S17: a member of rule 2 (Mid, the superclass of the named Leaf) has a subclass Sib that nothing names: rule 4 applies to it as to any member.
        a = dir("s17");
        Build2a.javac(a, src("p/Mid.java", "package p;\npublic class Mid { }\n", "p/Leaf.java", "package p;\npublic final class Leaf extends Mid { }\n",
                "p/Sib.java", "package p;\nclass Sib extends Mid { }\n", "p/Use2.java", "package p;\npublic final class Use2 { public static int h(Leaf l) { return 1; } }\n"), List.of());
        String h = "p.Use2#h(Lp/Leaf;)I";
        Review2a.classSet("S17-rule2-member", List.of(a), List.of(h), List.of("p.Leaf", "p.Mid", "p.Sib"), Map.of(h, "lifted"), Map.of(h, "REJECTED [UNSUPPORTED_TYPE:Lp/Leaf;]"), null);

        // S18: a member of rule 3 (Base, the type of Holder's field) has a subclass: rule 4 again.
        a = dir("s18");
        Build2a.javac(a, src("p/Base.java", BASE, "p/Sub.java", "package p;\nclass Sub extends Base { }\n",
                "p/Holder.java", "package p;\npublic final class Holder { Base b; }\n", "p/Use3.java", "package p;\npublic final class Use3 { public static int h(Holder o) { return 1; } }\n"), List.of());
        h = "p.Use3#h(Lp/Holder;)I";
        Review2a.classSet("S18-rule3-member", List.of(a), List.of(h), List.of("p.Base", "p.Holder", "p.Sub"), Map.of(h, "lifted"), Map.of(h, "REJECTED [UNSUPPORTED_TYPE:Lp/Holder;]"), null);

        // S19: q.Sub extends p.Base, which is not public: the JVM cannot load q.Sub (IllegalAccessError), but its class file is on the class path,
        // so it is an analysed class and rule 4 adds it (the text counts class files, not loadable classes).
        a = dir("s19");
        Build2a.javac(a, src("p/Base.java", "package p;\nclass Base { public int x; }\n", "p/Use.java", USE), List.of());
        Build2a.write(a, Map.of("q/Sub", Build2a.done(Build2a.begin("q/Sub", "p/Base", Opcodes.ACC_PUBLIC))));
        Review2a.classSet("S19-inaccessible-subclass", List.of(a), List.of(GET), List.of("p.Base", "q.Sub"), Map.of(GET, "lifted"), Map.of(GET, open), null);

        // S20: an enum with a constant body: the enum is not final (kind class) and the body is a subclass; its super is java.lang.Enum.
        a = dir("s20");
        Build2a.javac(a, src("p/E.java", "package p;\npublic enum E { A { int v() { return 1; } }, B; int v() { return 0; } }\n",
                "p/Use4.java", "package p;\npublic final class Use4 { public static int h(E e) { return 1; } }\n"), List.of());
        h = "p.Use4#h(Lp/E;)I";
        Review2a.classSet("S20-enum-body", List.of(a), List.of(h), List.of("p.E", "p.E$1"), Map.of(h, "lifted"), Map.of(h, "REJECTED [UNSUPPORTED_TYPE:Lp/E;]"), null);

        // S21: an abstract member and an interface member get no rule 4: their implementors and subclasses are not records.
        a = dir("s21");
        Build2a.javac(a, src("p/Abs.java", "package p;\npublic abstract class Abs { }\n", "p/C.java", "package p;\nclass C extends Abs implements I { }\n",
                "p/I.java", "package p;\npublic interface I { }\n", "p/Use5.java", "package p;\npublic final class Use5 { public static int h(Abs a, I i) { return 1; } }\n"), List.of());
        h = "p.Use5#h(Lp/Abs;Lp/I;)I";
        Review2a.classSet("S21-abstract-and-interface", List.of(a), List.of(h), List.of("p.Abs", "p.I"), Map.of(h, "lifted"), Map.of(h, "REJECTED"), null);

        // S23: a class whose package is META-INF.x (a legal binary name, JVMS 4.2.1; the JVM's loader finds META-INF/x/Sub.class in a directory
        // root) extends Base: its class file is on the class path, so it is an analysed class and rule 4 adds it (2.6). docs/scan.md section 2
        // leaves out only a multi-release jar's versioned entries.
        a = dir("s23");
        Build2a.javac(a, src("p/Base.java", BASE, "p/Use.java", USE), List.of());
        Build2a.write(a, Map.of("META-INF/x/Sub", Build2a.done(Build2a.begin("META-INF/x/Sub", "p/Base", Opcodes.ACC_PUBLIC))));
        Review2a.classSet("S23-meta-inf-package", List.of(a), List.of(GET), List.of("META-INF.x.Sub", "p.Base"), Map.of(GET, "lifted"), Map.of(GET, open), null);   // F4, fixed in round 1
        try (var cl = Build2a.loader(List.of(a))) {
            Class<?> sub = Class.forName("META-INF.x.Sub", false, cl);
            Review2a.note("S23: the JVM's class-path loader loads META-INF.x.Sub with the superclass " + sub.getSuperclass().getName() + " and makes one: "
                    + Build2a.allocate(sub).getClass().getName());
        }

        // S24: two classes that name each other as super (the JVM: ClassCircularityError when it loads one): the run must end with a document
        // or a failure, not loop. h names C1: rule 2 adds C2, rule 4 adds each as the other's subclass; neither is throwable (no chain reaches
        // java.lang.Throwable), so both are object classes of kind class.
        a = dir("s24");
        Build2a.javac(a, src("p/Base.java", BASE), List.of());
        Build2a.write(a, Map.of("p/C1", Build2a.done(Build2a.begin("p/C1", "p/C2", Opcodes.ACC_PUBLIC)), "p/C2", Build2a.done(Build2a.begin("p/C2", "p/C1", Opcodes.ACC_PUBLIC)),
                "p/Use6", useOf("p/Use6", "p/C1")));
        Review2a.Lift cyc = Review2a.lift(List.of(a), List.of("p.Use6#h(Lp/C1;)I"), "javac");
        Review2a.note("S24: a superclass cycle C1 <-> C2: " + (cyc.failure() != null ? cyc.failure().lines().findFirst().orElse("")
                : "a document, classes " + Review2a.classRecords(cyc.json()).stream().map(c -> c.get("name")).toList() + ", h " + Review2a.verdict(Review2a.records(cyc.json()).get("p.Use6#h(Lp/C1;)I"))));
        Review2a.ok("index S24: a superclass cycle on the class path ends the run (no loop)");

        // S25: a subclass whose binary name holds a space (2.2 forbids it in a name; JVMS 4.2.1 allows it): it cannot be written, so Base
        // cannot be written either: get is refused at step 1, as in S12, and the run goes on.
        a = dir("s25");
        Build2a.javac(a, src("p/Base.java", BASE, "p/Use.java", USE), List.of());
        Build2a.write(a, Map.of("p/Sub X", Build2a.done(Build2a.begin("p/Sub X", "p/Base", Opcodes.ACC_PUBLIC))));
        Review2a.classSet("S25-space-in-name", List.of(a), List.of(GET), List.of(), Map.of(GET, refusedBase), Map.of(GET, "REJECTED"), null);
        // S26: the same with a backslash in the name, in a jar (the entry p\Sub.class: JVMS 4.2.1 allows '\' in a binary name, and the JVM's
        // loader finds the class p\Sub at that entry): the class is analysed and cannot be written (2.2), so Base cannot be written: as S25.
        Path bsJar = dir("s26").resolve("bs.jar");
        Files.createDirectories(bsJar.getParent());
        try (var jo = new java.util.jar.JarOutputStream(Files.newOutputStream(bsJar))) {
            jo.putNextEntry(new java.util.jar.JarEntry("p\\Sub.class"));   // the raw entry name, with its backslash
            jo.write(Build2a.done(Build2a.begin("p\\Sub", "p/Base", Opcodes.ACC_PUBLIC)));
            jo.closeEntry();
        }
        Review2a.classSet("S26-backslash-in-jar", List.of(a, bsJar), List.of(GET), List.of(), Map.of(GET, refusedBase), Map.of(GET, "REJECTED"), null);   // F5, fixed in round 1
        try (var cl = Build2a.loader(List.of(a, bsJar))) {
            Class<?> sub = Class.forName("p\\Sub", false, cl);
            Review2a.note("S26: the JVM's class-path loader loads " + sub.getName() + " from the jar with the superclass " + sub.getSuperclass().getName());
        } catch (Throwable t) { Review2a.note("S26: the JVM's class-path loader does not load p\\Sub: " + t); }

        // E1: an exception class whose name the value format cannot spell (2.6 since M4-S2 item 13: a modeled exception class has an own binary
        // name of ASCII identifier segments): Ä and 1E are analysed throwable classes that can be written (2.2 allows both names) and are not
        // modeled, so their new is UNSUPPORTED_TYPE (L31) and the constructor's call UNKNOWN_EXTERNAL (L35, 7.1: no object class, no callee of
        // the run); the athrow's type row is not asked after step 1. B, an ASCII subclass of Ä, is modeled (its own name; its chain reaches
        // RuntimeException through Ä, which can be written and has trivial constructors): b is lifted, and the class set holds B and, by
        // rule 2, Ä.
        a = dir("e1");
        Build2a.javac(a, src("p/Thrower.java", "package p;\nclass \u00c4 extends RuntimeException { }\nclass B extends \u00c4 { }\n"
                + "public final class Thrower {\n  public static int a(int x) { if (x > 0) throw new \u00c4(); return x; }\n"
                + "  public static int b(int x) { if (x > 0) throw new B(); return x; }\n}\n"), List.of());
        // and 1E, a name whose segment starts with a digit (ASM: javac writes no such class), thrown by Thrower2.c
        ClassWriter e = Build2a.begin("p/1E", "java/lang/RuntimeException", Opcodes.ACC_PUBLIC);
        ClassWriter t2 = Build2a.begin("p/Thrower2", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL);
        MethodVisitor c = t2.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "c", "(I)I", null, null);
        c.visitCode();
        Label ret = new Label();
        c.visitVarInsn(Opcodes.ILOAD, 0);
        c.visitJumpInsn(Opcodes.IFLE, ret);
        c.visitTypeInsn(Opcodes.NEW, "p/1E");
        c.visitInsn(Opcodes.DUP);
        c.visitMethodInsn(Opcodes.INVOKESPECIAL, "p/1E", "<init>", "()V", false);
        c.visitInsn(Opcodes.ATHROW);
        c.visitLabel(ret);
        c.visitVarInsn(Opcodes.ILOAD, 0);
        c.visitInsn(Opcodes.IRETURN);
        c.visitMaxs(0, 0);
        c.visitEnd();
        Build2a.write(a, m("p/1E", Build2a.done(e), "p/Thrower2", Build2a.done(t2)));
        String ta = "p.Thrower#a(I)I", tb = "p.Thrower#b(I)I", tc = "p.Thrower2#c(I)I";
        Review2a.classSet("E1-exception-names", List.of(a), List.of(ta, tb, tc), List.of("p.B", "p.\u00c4"),
                Map.of(ta, "UNSUPPORTED_TYPE:Lp/\u00c4;@4, UNKNOWN_EXTERNAL:p.\u00c4#<init>()V@8", tb, "lifted", tc, "UNSUPPORTED_TYPE:Lp/1E;@4, UNKNOWN_EXTERNAL:p.1E#<init>()V@8"),
                Map.of(ta, "REJECTED", tb, "ACCEPTED", tc, "REJECTED"), null);   // F6, fixed in round 1 (the document had two records too many)
        // E1's run set (7.1): the entries, and with the closure the callees: "the constructor of an invokespecial of an <init> of an object
        // class (L33)" only, so neither Ä's nor 1E's constructor (throwable classes) is a callee of the run, and B's is no call (L35): the
        // document holds the three entries' records and no other.
        Review2a.Lift e1 = Review2a.lift(List.of(a), List.of(ta, tb, tc), "javac");
        List<String> ids = e1.failure() != null ? List.of(e1.failure()) : List.copyOf(Review2a.records(e1.json()).keySet());
        if (ids.equals(List.of(ta, tb, tc))) Review2a.ok("E1's records are 7.1's run set: " + ids);
        else Review2a.fail("E1 (F6): E1's records are " + ids + ", 7.1's run set is " + List.of(ta, tb, tc) + " (a constructor is a callee of the run only for an object class)");

        // S22: a multi-release jar whose root p/Sub does not extend Base and whose META-INF/versions/21/p/Sub does. Until M6-T2a's text
        // the lifter read the root entries only (docs/scan.md section 2) and Base was a leaf class, while the JVM's loader loads the versioned
        // class (note N1, a question for the text). Since that text (2.6, CP1: "No class file beneath META-INF/versions/ in a jar or
        // directory, except a module descriptor ... This stops the versioned subclass of S22") and M6-T2g's index, the run stops, naming the
        // jar and the versioned entry, and writes no document.
        a = dir("s22");
        Build2a.javac(a, src("p/Base.java", BASE, "p/Use.java", USE), List.of());
        Path mr = dir("s22mr");
        Build2a.javac(mr, src("p/Sub.java", "package p;\npublic class Sub { }\n"), List.of());
        Path v21 = dir("s22v21");
        Build2a.javac(v21, src("p/Sub.java", "package p;\npublic class Sub extends Base { }\n"), List.of(a));
        Files.createDirectories(mr.resolve("META-INF/versions/21/p"));
        Files.copy(v21.resolve("p/Sub.class"), mr.resolve("META-INF/versions/21/p/Sub.class"), java.nio.file.StandardCopyOption.REPLACE_EXISTING);
        Path mrJar = Build2a.jar(dir("s22jar").resolve("mr.jar"), mr, Build2a.multiRelease());
        Review2a.stop("S22-multi-release", List.of(a, mrJar), List.of(GET), "CP1", mrJar, "META-INF/versions/21/p/Sub.class");
        try (var cl = Build2a.loader(List.of(a, mrJar))) {
            Class<?> sub = Class.forName("p.Sub", false, cl);
            Review2a.note("S22: the JVM's class-path loader loads p.Sub from " + sub.getProtectionDomain().getCodeSource().getLocation().getPath().replace(Review2a.scratch.toString(), "<scratch>")
                    + " with the superclass " + sub.getSuperclass().getName() + " (docs/reviews/M4-T2a.md, note N1: the text and the JVM read different class files for one class)");
        }

        // S27 (round 1, F8): a jar whose manifest does not say Multi-Release: true is no multi-release jar; its entry
        // META-INF/versions/9/p/Sub.class, whose class file says META-INF/versions/9/p/Sub (a legal binary name, JVMS 4.2.1), is a class the
        // JVM's loader loads from it, with the superclass p.Base, and makes one. Until M6-T2a's text it was an analysed class and rule 4 added it
        // (Base no leaf, get open; the F4 repair had left it out, F8). Since that text CP1 stops the run on the versioned entry, "including a
        // path the JVM loads under its literal META-INF.versions.… name" (2.6, CP1: "the versioned-path classes of S27/S28").
        a = dir("s27");
        Build2a.javac(a, src("p/Base.java", BASE, "p/Use.java", USE), List.of());
        Path vContent = dir("s27content");
        Build2a.write(vContent, Map.of("META-INF/versions/9/p/Sub", Build2a.done(Build2a.begin("META-INF/versions/9/p/Sub", "p/Base", Opcodes.ACC_PUBLIC))));
        Path plainJar = Build2a.jar(dir("s27jar").resolve("plain.jar"), vContent, null);
        Review2a.stop("S27-versioned-path-plain-jar", List.of(a, plainJar), List.of(GET), "CP1", plainJar, "META-INF/versions/9/p/Sub.class");
        try (var cl = Build2a.loader(List.of(a, plainJar))) {
            Class<?> sub = Class.forName("META-INF.versions.9.p.Sub", false, cl);
            Review2a.note("S27: the JVM's class-path loader loads " + sub.getName() + " from the jar that is not multi-release, with the superclass "
                    + sub.getSuperclass().getName() + ", and makes one: " + Build2a.allocate(sub).getClass().getName());
        }
        // S28: the same entry in a multi-release jar. Until M6-T2a's text the lifter read the root entries only (Base a leaf, get accepted),
        // while the JVM's loader loads META-INF.versions.9.p.Sub by that name from the jar too (note N5). Since that text CP1 stops the run
        // on the versioned entry, whatever the manifest says ("independent of the manifest, JVM version and jdk.util.jar.* properties").
        Path mrJar27 = Build2a.jar(dir("s28jar").resolve("mr.jar"), vContent, Build2a.multiRelease());
        Review2a.stop("S28-versioned-path-multi-release", List.of(a, mrJar27), List.of(GET), "CP1", mrJar27, "META-INF/versions/9/p/Sub.class");
        try (var cl = Build2a.loader(List.of(a, mrJar27))) {
            Class<?> sub = Class.forName("META-INF.versions.9.p.Sub", false, cl);
            Review2a.note("S28: the JVM's class-path loader loads " + sub.getName() + " from the multi-release jar too, with the superclass "
                    + sub.getSuperclass().getName() + " (note N5: the text leaves it out)");
        } catch (Throwable t) { Review2a.note("S28: the JVM's class-path loader does not load META-INF.versions.9.p.Sub from the multi-release jar: " + t); }

        // S29 (round 2, F11): a class called module-info in the package p, a subclass of p.Base: the pinned kotlinc 2.4.20 writes this class
        // file (public final, super p/Base, no ACC_MODULE) for `package p; class `module-info` : Base()`, and the JVM's application loader loads
        // p.module-info from the directory and makes one. A legal binary name (JVMS 4.2.1), which 2.2 writes. 2.6 leaves out module-info.class
        // because it "declares a module and no class"; this one declares a class, so it is an analysed class and rule 4 adds it: Base is no
        // leaf, get is open (as before round 2: the index read it then). The F9 repair skips every file called module-info.class by its name:
        // Base looks like a leaf and get is accepted with closed_world.
        a = dir("s29");
        Build2a.javac(a, src("p/Base.java", BASE, "p/Use.java", USE), List.of());
        Build2a.write(a, m("p/module-info", Build2a.done(cls("p/module-info", "p/Base", PUB | FIN))));
        Review2a.classSet("S29-class-called-module-info", List.of(a), List.of(GET), List.of("p.Base", "p.module-info"), Map.of(GET, "lifted"), Map.of(GET, open), null);   // F11, fixed in round 3
        jvmMakes("S29", List.of(a), "p.module-info");
        // S30 (F11): the same class file in a jar, Base in a directory.
        a = dir("s30");
        Build2a.javac(a, src("p/Base.java", BASE, "p/Use.java", USE), List.of());
        Path mContent = dir("s30content");
        Build2a.write(mContent, m("p/module-info", Build2a.done(cls("p/module-info", "p/Base", PUB | FIN))));
        Path mJar = Build2a.jar(dir("s30jar").resolve("k.jar"), mContent, null);
        Review2a.classSet("S30-class-called-module-info-in-jar", List.of(a, mJar), List.of(GET), List.of("p.Base", "p.module-info"), Map.of(GET, "lifted"), Map.of(GET, open), null);   // F11, fixed in round 3
        jvmMakes("S30", List.of(a, mJar), "p.module-info");
        // S31 (round 2, F12): the class module-info of the unnamed package, at the root of a directory, a subclass of p.Base (kotlinc writes it
        // for `class `module-info` : p.Base()` in a file with no package). It declares a class, not a module (no ACC_MODULE), the JVM's
        // application loader loads it from the class path and makes one, and the JDK has no class of that name (its module-info.class files
        // are module descriptors): an analysed class (2.6: "Where a class was read from decides it, never its name"), which rule 4 adds. The
        // product takes it for a class of the JDK (World.jdkClass: the run-time image has a resource module-info.class, java.base's
        // descriptor), and since round 2 also skips it by name: Base looks like a leaf, get accepted with closed_world.
        a = dir("s31");
        Build2a.javac(a, src("p/Base.java", BASE, "p/Use.java", USE), List.of());
        Build2a.write(a, m("module-info", Build2a.done(cls("module-info", "p/Base", PUB | FIN))));
        Review2a.classSet("S31-root-class-called-module-info", List.of(a), List.of(GET), List.of("module-info", "p.Base"), Map.of(GET, "lifted"), Map.of(GET, open), null);   // F12, fixed in round 3
        jvmMakes("S31", List.of(a), "module-info");

        // S32 to S35 (round 3, F13): the flag ACC_MODULE (0x8000) in a class file below version 53.0. JVMS 4.1 gives the flag to the class file
        // of a module, which is 53.0 or above (Java SE 9 assigned it); in an older class file the bit is no module's, and the pinned JDK's
        // HotSpot masks it (its class-file parser keeps JVM_ACC_MODULE from major version 53 on): the JVM's application loader loads the class
        // and makes one, which jvmMakes shows. Such a file declares a class, not a module: an analysed class (2.6), which rule 4 adds, so Base
        // is no leaf and get is open. Until round 4 the product left out every class file with the bit, whatever its version (World.index since
        // 927b7e4e, and since round 3 ClassPath.classes for a file called module-info): Base looked like a leaf, get accepted with closed_world.
        // S32: p/Sub, version 52.0, public, ACC_SUPER and the bit, a subclass of p.Base, in a directory.
        a = dir("s32");
        Build2a.javac(a, src("p/Base.java", BASE, "p/Use.java", USE), List.of());
        Build2a.write(a, m("p/Sub", Build2a.done(Build2a.begin(Opcodes.V1_8, "p/Sub", "p/Base", PUB | Opcodes.ACC_MODULE))));
        Review2a.classSet("S32-module-flag-below-53", List.of(a), List.of(GET), List.of("p.Base", "p.Sub"), Map.of(GET, "lifted"), Map.of(GET, open), null);   // F13, fixed in round 4
        jvmMakes("S32", List.of(a), "p.Sub");
        // S33: the class p.module-info, version 52.0 with the bit, in a jar (round 3's test in ClassPath.classes reads the bit alone).
        a = dir("s33");
        Build2a.javac(a, src("p/Base.java", BASE, "p/Use.java", USE), List.of());
        Path mContent33 = dir("s33content");
        Build2a.write(mContent33, m("p/module-info", Build2a.done(Build2a.begin(Opcodes.V1_8, "p/module-info", "p/Base", PUB | FIN | Opcodes.ACC_MODULE))));
        Path mJar33 = Build2a.jar(dir("s33jar").resolve("k.jar"), mContent33, null);
        Review2a.classSet("S33-module-info-module-flag-below-53-in-jar", List.of(a, mJar33), List.of(GET), List.of("p.Base", "p.module-info"), Map.of(GET, "lifted"), Map.of(GET, open), null);   // F13, fixed in round 4
        jvmMakes("S33", List.of(a, mJar33), "p.module-info");
        // S34: the class module-info at the root of a directory, version 52.0 with the bit: round 3's World.jdkClass repair holds for it (S31),
        // the bit does not.
        a = dir("s34");
        Build2a.javac(a, src("p/Base.java", BASE, "p/Use.java", USE), List.of());
        Build2a.write(a, m("module-info", Build2a.done(Build2a.begin(Opcodes.V1_8, "module-info", "p/Base", PUB | FIN | Opcodes.ACC_MODULE))));
        Review2a.classSet("S34-root-module-info-module-flag-below-53", List.of(a), List.of(GET), List.of("module-info", "p.Base"), Map.of(GET, "lifted"), Map.of(GET, open), null);   // F13, fixed in round 4
        jvmMakes("S34", List.of(a), "module-info");
        // S35: the boundary, which holds: S32's p/Sub at version 53.0. The JVM derives no class from it (JVMS 5.3.5; HotSpot: "p/Sub is not a
        // class because access_flag ACC_MODULE is set", NoClassDefFoundError), so no class p.Sub is on the path: Base is a leaf, get accepted.
        a = dir("s35");
        Build2a.javac(a, src("p/Base.java", BASE, "p/Use.java", USE), List.of());
        Build2a.write(a, m("p/Sub", Build2a.done(Build2a.begin(Opcodes.V9, "p/Sub", "p/Base", PUB | Opcodes.ACC_MODULE))));
        Review2a.classSet("S35-module-flag-at-53", List.of(a), List.of(GET), List.of("p.Base"), Map.of(GET, "lifted"), Map.of(GET, accepted), null);
        jvmMakes("S35", List.of(a), "p.Sub");
        // S36 and S37 (round 4, around the F13 repair): the major version decides, not the minor. A class file's version is minor.major, and
        // HotSpot keeps the bit by the major alone (and takes any minor below 56.0), so 52.1 with the bit is a class the JVM loads and makes. A
        // test of the whole version word (ASM's ClassNode.version is minor << 16 | major: 52.1 is 65588) would take it for a module's file.
        // S36: S32's p/Sub at 52.1, in a directory.
        a = dir("s36");
        Build2a.javac(a, src("p/Base.java", BASE, "p/Use.java", USE), List.of());
        Build2a.write(a, m("p/Sub", Build2a.done(Build2a.begin(1 << 16 | Opcodes.V1_8, "p/Sub", "p/Base", PUB | Opcodes.ACC_MODULE))));
        Review2a.classSet("S36-module-flag-at-52-1", List.of(a), List.of(GET), List.of("p.Base", "p.Sub"), Map.of(GET, "lifted"), Map.of(GET, open), null);
        jvmMakes("S36", List.of(a), "p.Sub");
        // S37: S33's p/module-info at 52.1, in a jar.
        a = dir("s37");
        Build2a.javac(a, src("p/Base.java", BASE, "p/Use.java", USE), List.of());
        Path mContent37 = dir("s37content");
        Build2a.write(mContent37, m("p/module-info", Build2a.done(Build2a.begin(1 << 16 | Opcodes.V1_8, "p/module-info", "p/Base", PUB | FIN | Opcodes.ACC_MODULE))));
        Path mJar37 = Build2a.jar(dir("s37jar").resolve("k.jar"), mContent37, null);
        Review2a.classSet("S37-module-info-module-flag-at-52-1-in-jar", List.of(a, mJar37), List.of(GET), List.of("p.Base", "p.module-info"), Map.of(GET, "lifted"), Map.of(GET, open), null);
        jvmMakes("S37", List.of(a, mJar37), "p.module-info");
    }

    /** A note: the JVM's class-path loader loads {@code name} from {@code roots}, its superclass, and an object of it. */
    static void jvmMakes(String tag, List<Path> roots, String name) {
        try (var cl = Build2a.loader(roots)) {
            Class<?> k = Class.forName(name, false, cl);
            Review2a.note(tag + ": the JVM's class-path loader loads " + k.getName() + " from " + k.getProtectionDomain().getCodeSource().getLocation().getPath()
                    .replace(Review2a.scratch.toString(), "<scratch>") + " with the superclass " + k.getSuperclass().getName() + ", and makes one: "
                    + k.getConstructor().newInstance().getClass().getName());
        } catch (Throwable t) { Review2a.note(tag + ": the JVM's class-path loader does not make " + name + ": " + t); }
    }

    /** A {@code module-info.class}: the module {@code m.probe}, which requires {@code java.base}. */
    static byte[] moduleInfo() {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(Opcodes.V17, Opcodes.ACC_MODULE, "module-info", null, null, null);
        ModuleVisitor mv = cw.visitModule("m.probe", 0, null);
        mv.visitRequire("java.base", Opcodes.ACC_MANDATED, null);
        mv.visitEnd();
        cw.visitEnd();
        return cw.toByteArray();
    }

    /** {@code public final class <name> { public static int h(<param> o) { return 1; } }} (javac's shape, written with ASM). */
    static byte[] useOf(String name, String param) {
        ClassWriter cw = Build2a.begin(name, "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL);
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "h", "(L" + param + ";)I", null, null);
        mv.visitCode();
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        return Build2a.done(cw);
    }

    // ------------------------------------------------------------------ section 2

    static ClassWriter cls(String name, String sup, int access, String... itfs) { return Build2a.begin(name, sup, access, itfs); }

    static byte[] caller(String owner, boolean itf) { return caller(owner, owner, itf); }

    /** {@code call(param)} with an {@code invokevirtual} or {@code invokeinterface} that names {@code owner}. */
    static byte[] caller(String param, String owner, boolean itf) {
        ClassWriter cw = cls("p/Caller", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL);
        Build2a.caller(cw, param, owner, "m", itf ? Opcodes.INVOKEINTERFACE : Opcodes.INVOKEVIRTUAL);
        return Build2a.done(cw);
    }

    static byte[] withM(String name, String sup, int access, int mAccess, int k, String... itfs) {
        ClassWriter cw = cls(name, sup, access, itfs);
        if (k == Integer.MIN_VALUE) Build2a.abstractMethod(cw, mAccess, "m");
        else Build2a.constant(cw, mAccess, "m", k);
        return Build2a.done(cw);
    }

    static byte[] plainClass(String name, String sup, int access, String... itfs) { return Build2a.done(cls(name, sup, access, itfs)); }

    static Map<String, byte[]> m(Object... pairs) {
        Map<String, byte[]> out = new LinkedHashMap<>();
        for (int i = 0; i < pairs.length; i += 2) out.put((String) pairs[i], (byte[]) pairs[i + 1]);
        return out;
    }

    static Map<String, Integer> k(Object... pairs) {
        Map<String, Integer> out = new LinkedHashMap<>();
        for (int i = 0; i < pairs.length; i += 2) out.put((String) pairs[i], (Integer) pairs[i + 1]);
        return out;
    }

    static final int PUB = Opcodes.ACC_PUBLIC, FIN = Opcodes.ACC_FINAL, ABS = Opcodes.ACC_ABSTRACT, ITF = Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT;

    static void dispatch() throws Exception {
        // D1: one concrete class, its own method: cha (the class is not final, the method neither).
        Review2a.dispatch("D1-one-class", m("p/A", withM("p/A", "java/lang/Object", PUB, PUB, 1), "p/Caller", caller("p/A", false)),
                "p/A", k("p.A#m()I", 1), "lifted cha p.A#m()I", null);
        // D2: a subclass that overrides, which no method references: two selections, UNRESOLVED_DISPATCH (L34 step 2) at the invokevirtual (1).
        Review2a.dispatch("D2-override", m("p/A", withM("p/A", "java/lang/Object", PUB, PUB, 1), "p/B", withM("p/B", "p/A", PUB, PUB, 2), "p/Caller", caller("p/A", false)),
                "p/A", k("p.A#m()I", 1, "p.B#m()I", 2), "UNRESOLVED_DISPATCH@1", null);
        // D3: a subclass that does not override: both selections are A.m, one method: cha.
        Review2a.dispatch("D3-no-override", m("p/A", withM("p/A", "java/lang/Object", PUB, PUB, 1), "p/B", plainClass("p/B", "p/A", PUB), "p/Caller", caller("p/A", false)),
                "p/A", k("p.A#m()I", 1), "lifted cha p.A#m()I", null);
        // D4: the class named is final: exact. D5: the method is final: exact, whatever subclasses there are.
        Review2a.dispatch("D4-final-class", m("p/A", withM("p/A", "java/lang/Object", PUB | FIN, PUB, 1), "p/Caller", caller("p/A", false)),
                "p/A", k("p.A#m()I", 1), "lifted exact p.A#m()I", null);
        Review2a.dispatch("D5-final-method", m("p/A", withM("p/A", "java/lang/Object", PUB, PUB | FIN, 1), "p/B", plainClass("p/B", "p/A", PUB), "p/Caller", caller("p/A", false)),
                "p/A", k("p.A#m()I", 1), "lifted exact p.A#m()I", null);
        // D6: a package-private A.m (A abstract, in p) and a public C.m in q, C extends A: C.m does not override A.m (JVMS 5.4.5: other run-time
        // package, no method between them), so selection for a C is A.m: cha A.m, and the JVM returns 1.
        Review2a.dispatch("D6-package-private", m("p/A", withM("p/A", "java/lang/Object", PUB | ABS, 0, 1), "q/C", withM("q/C", "p/A", PUB, PUB, 3), "p/Caller", caller("p/A", false)),
                "p/A", k("p.A#m()I", 1, "q.C#m()I", 3), "lifted cha p.A#m()I", null);
        // D7: the same with a public S.m above A (S in p, A's superclass): S.m is no method between C and A, so C.m still overrides neither A.m
        // (JVMS 5.4.5) nor does it become A.m's selection: the selection for a C is A.m. (An override of S.m by C.m is not one of A.m.)
        Review2a.dispatch("D7-public-above", m("p/S", withM("p/S", "java/lang/Object", PUB, PUB, 0), "p/A", withM("p/A", "p/S", PUB | ABS, 0, 1),
                "q/C", withM("q/C", "p/A", PUB, PUB, 3), "p/Caller", caller("p/A", false)),
                "p/A", k("p.S#m()I", 0, "p.A#m()I", 1, "q.C#m()I", 3), "lifted cha p.A#m()I", null);   // F2, fixed in round 1
        // D8: transitive overriding: B.m (public, in p) overrides A.m (package-private, in p), and C.m (in q) overrides B.m, so C.m overrides A.m.
        Review2a.dispatch("D8-transitive", m("p/A", withM("p/A", "java/lang/Object", PUB | ABS, 0, 1), "p/B", withM("p/B", "p/A", PUB | ABS, PUB, 2),
                "q/C", withM("q/C", "p/B", PUB, PUB, 3), "p/Caller", caller("p/A", false)),
                "p/A", k("p.A#m()I", 1, "p.B#m()I", 2, "q.C#m()I", 3), "lifted cha q.C#m()I", null);
        // D9: an interface's abstract method and a default in a subinterface: the maximally specific method is J.m: cha J.m. The receiver is a
        // value of the class C (L34 (e): an object class that implements I); D9i passes it as an I, which (e) does not take: UNKNOWN_EXTERNAL.
        Map<String, byte[]> d9 = m("p/I", withM("p/I", "java/lang/Object", PUB | ITF, PUB, Integer.MIN_VALUE), "p/J", withM("p/J", "java/lang/Object", PUB | ITF, PUB, 2, "p/I"),
                "p/C", plainClass("p/C", "java/lang/Object", PUB | FIN, "p/J"));
        Map<String, byte[]> d9c = new LinkedHashMap<>(d9);
        d9c.put("p/Caller", caller("p/C", "p/I", true));
        Review2a.dispatch("D9-default", d9c, "p/C", k("p.J#m()I", 2), "lifted cha p.J#m()I", null);
        d9.put("p/Caller", caller("p/I", true));
        Review2a.dispatch("D9i-default-interface-receiver", d9, "p/I", k("p.J#m()I", 2), "UNKNOWN_EXTERNAL:p.J#m()I@1", null);
        // D10: two maximally specific methods, one abstract (I1.m) and one default (I2.m): exactly one that is not abstract (JVMS 5.4.6): I2.m.
        Review2a.dispatch("D10-abstract-and-default", m("p/I1", withM("p/I1", "java/lang/Object", PUB | ITF, PUB, Integer.MIN_VALUE),
                "p/I2", withM("p/I2", "java/lang/Object", PUB | ITF, PUB, 2), "p/C", plainClass("p/C", "java/lang/Object", PUB | FIN, "p/I1", "p/I2"), "p/Caller", caller("p/C", "p/I1", true)),
                "p/C", k("p.I2#m()I", 2), "lifted cha p.I2#m()I", null);
        // D11: two defaults and no override: no selection (the JVM: IncompatibleClassChangeError), UNRESOLVED_DISPATCH.
        Review2a.dispatch("D11-two-defaults", m("p/I1", withM("p/I1", "java/lang/Object", PUB | ITF, PUB, 1), "p/I2", withM("p/I2", "java/lang/Object", PUB | ITF, PUB, 2),
                "p/C", plainClass("p/C", "java/lang/Object", PUB | FIN, "p/I1", "p/I2"), "p/Caller", caller("p/I1", true)),
                "p/I1", k("p.I1#m()I", 1, "p.I2#m()I", 2), "UNRESOLVED_DISPATCH@1", null);
        // D12: a static m in the subclass overrides nothing (selection reads instance methods): A.m. D13: a private m likewise.
        Review2a.dispatch("D12-static-in-subclass", m("p/A", withM("p/A", "java/lang/Object", PUB | ABS, PUB, 1), "p/C", withM("p/C", "p/A", PUB, PUB | Opcodes.ACC_STATIC, 3), "p/Caller", caller("p/A", false)),
                "p/A", k("p.A#m()I", 1), "lifted cha p.A#m()I", null);
        Review2a.dispatch("D13-private-in-subclass", m("p/A", withM("p/A", "java/lang/Object", PUB | ABS, PUB, 1), "p/C", withM("p/C", "p/A", PUB, Opcodes.ACC_PRIVATE, 3), "p/Caller", caller("p/A", false)),
                "p/A", k("p.A#m()I", 1), "lifted cha p.A#m()I", null);
        // D14, D15: the one implementation of I is a class that cannot be written (its name; two fields of one name): L34 step 2, UNRESOLVED_DISPATCH.
        Review2a.dispatch("D14-unwritable-implementor-name", m("p/I", withM("p/I", "java/lang/Object", PUB | ITF, PUB, Integer.MIN_VALUE),
                "p/Bad#X", withM("p/Bad#X", "java/lang/Object", PUB | FIN, PUB, 3, "p/I"), "p/Caller", caller("p/I", true)),
                "p/I", k(), "UNRESOLVED_DISPATCH@1", null);   // F3, fixed in round 1
        ClassWriter dup = cls("p/Dup", "java/lang/Object", PUB | FIN, "p/I");
        dup.visitField(PUB, "d", "I", null, null).visitEnd();
        dup.visitField(PUB, "d", "J", null, null).visitEnd();
        Build2a.constant(dup, PUB, "m", 3);
        Review2a.dispatch("D15-unwritable-implementor-fields", m("p/I", withM("p/I", "java/lang/Object", PUB | ITF, PUB, Integer.MIN_VALUE), "p/Dup", Build2a.done(dup), "p/Caller", caller("p/I", true)),
                "p/I", k("p.Dup#m()I", 3), "UNRESOLVED_DISPATCH@1", null);   // F3, fixed in round 1
        // D16: an overriding subclass of A that cannot be written: A cannot be written either (2.6), so call's parameter is refused at step 1, and
        // the call is UNRESOLVED_DISPATCH as well (step 4 asks every call, refused or not).
        Review2a.dispatch("D16-unwritable-subclass", m("p/A", withM("p/A", "java/lang/Object", PUB, PUB, 1), "p/Sub#Q", withM("p/Sub#Q", "p/A", PUB, PUB, 2), "p/Caller", caller("p/A", false)),
                "p/A", k("p.A#m()I", 1), "UNSUPPORTED_TYPE:Lp/A;, UNRESOLVED_DISPATCH@1", null);
        // D17: an invokeinterface on a value of the class C, whose selection is C's package-private m: the JVM throws IllegalAccessError (JVMS 6.5
        // invokeinterface: a selected method that is neither public nor private). L34's linking (a) to (e) all hold (the resolved method I.m is
        // public, C implements I), so the text would model the call; the product refuses it (UNKNOWN_EXTERNAL), the sound direction, which is
        // pinned here: docs/reviews/M4-T2a.md, note N2, for the text.
        Review2a.dispatch("D17-nonpublic-interface-selection", m("p/I", withM("p/I", "java/lang/Object", PUB | ITF, PUB, Integer.MIN_VALUE),
                "p/C", withM("p/C", "java/lang/Object", PUB | FIN, 0, 3, "p/I"), "p/Caller", caller("p/C", "p/I", true)),
                "p/C", k("p.C#m()I", 3), "UNKNOWN_EXTERNAL:p.C#m()I@1", null);
        // Round 1, around the F2 repair (an overriding declaration counts only below the class of the earlier one, except an interface's):
        // D18: an invokevirtual of p.O.m, where the abstract class O implements I and declares no m, so resolution finds I.m (JVMS 5.4.3.3 step
        // 3); q.C extends O with a package-private m, which can override I.m (public: JVMS 5.4.5), so selection for a C is C.m (5.4.6), and
        // invokevirtual asks no access of the selected method (6.5): the JVM returns 3. The earlier declaration is the interface's, which the
        // repair still lets any class's declaration override (no class above O declares m, or resolution would have found it): cha q.C#m()I.
        Review2a.dispatch("D18-interface-resolution-package-private-selection", m("p/I", withM("p/I", "java/lang/Object", PUB | ITF, PUB, Integer.MIN_VALUE),
                "p/O", plainClass("p/O", "java/lang/Object", PUB | ABS, "p/I"), "q/C", withM("q/C", "p/O", PUB, 0, 3), "p/Caller", caller("p/O", false)),
                "p/O", k("q.C#m()I", 3), "lifted cha q.C#m()I", null);
        // D19: D7's shape one level up: the public S.m (in p) above the package-private resolved A.m (in p), the public B.m (in q) between A and
        // C, and q.C.m: neither B.m nor C.m overrides A.m (another package, no method between them that overrides A.m: B.m does not), so the
        // selection for a B and for a C is A.m: cha p.A#m()I, the JVM 1 for both. S.m must not lend B.m the transitive step of 5.4.5 (b).
        Review2a.dispatch("D19-public-above-two-levels", m("p/S", withM("p/S", "java/lang/Object", PUB, PUB, 0), "p/A", withM("p/A", "p/S", PUB | ABS, 0, 1),
                "q/B", withM("q/B", "p/A", PUB, PUB, 2), "q/C", withM("q/C", "q/B", PUB, PUB, 3), "p/Caller", caller("p/A", false)),
                "p/A", k("p.S#m()I", 0, "p.A#m()I", 1, "q.B#m()I", 2, "q.C#m()I", 3), "lifted cha p.A#m()I", null);
        // Round 3, F13 (fixed in round 4): D2's shape, with B's class file at version 52.0 and the flag ACC_MODULE, which the pinned JDK ignores
        // below 53.0 (S32): the JVM makes a B and selects B.m for it (2). B is an analysed class that overrides A.m and that no method
        // references: two selections, UNRESOLVED_DISPATCH at the invokevirtual (1), as D2. Until round 4 the product left B out of the index
        // and took it for no concrete class (World.index, Dispatch's concrete classes): cha p.A#m()I, whose target returns 1.
        Review2a.dispatch("D20-module-flag-below-53", m("p/A", withM("p/A", "java/lang/Object", PUB, PUB, 1), "p/B", withMAt(Opcodes.V1_8, "p/B", "p/A", PUB | Opcodes.ACC_MODULE, PUB, 2),
                "p/Caller", caller("p/A", false)), "p/A", k("p.A#m()I", 1, "p.B#m()I", 2), "UNRESOLVED_DISPATCH@1", null);
        // D21 (round 4, around the F13 repair): D20 with B at 45.3 (ASM's V1_1, 3 << 16 | 45): the JVM loads it as a class and selects B.m (2),
        // so Dispatch must read the major version alone (S36).
        Review2a.dispatch("D21-module-flag-at-45-3", m("p/A", withM("p/A", "java/lang/Object", PUB, PUB, 1), "p/B", withMAt(Opcodes.V1_1, "p/B", "p/A", PUB | Opcodes.ACC_MODULE, PUB, 2),
                "p/Caller", caller("p/A", false)), "p/A", k("p.A#m()I", 1, "p.B#m()I", 2), "UNRESOLVED_DISPATCH@1", null);
    }

    static byte[] withMAt(int version, String name, String sup, int access, int mAccess, int k) {
        ClassWriter cw = Build2a.begin(version, name, sup, access);
        Build2a.constant(cw, mAccess, "m", k);
        return Build2a.done(cw);
    }

    // ------------------------------------------------------------------ section 3

    /** A static {@code (desc)I} method of {@code p/N} whose code {@code body} writes, ending with {@code ireturn}. */
    interface Body { void emit(MethodVisitor mv); }

    static void method(ClassWriter cw, String name, String desc, Body body) {
        MethodVisitor mv = cw.visitMethod(PUB | Opcodes.ACC_STATIC, name, desc, null, null);
        mv.visitCode();
        body.emit(mv);
        mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
    }

    static void call(MethodVisitor mv, String name, String desc) { mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/N", name, desc, false); }

    static void narrow() throws Exception {
        ClassWriter cw = cls("p/N", "java/lang/Object", PUB | FIN);
        for (String[] c : new String[][] {{"byteArg", "(B)I"}, {"charArg", "(C)I"}, {"shortArg", "(S)I"}, {"boolArg", "(Z)I"}}) {
            method(cw, c[0], c[1], mv -> mv.visitVarInsn(Opcodes.ILOAD, 0));
        }
        method(cw, "retB", "(I)B", mv -> { mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.I2B); });
        method(cw, "retS", "(I)S", mv -> { mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.I2S); });
        Map<String, String> want = new LinkedHashMap<>();   // method -> "lifted" or the callee of its one UNKNOWN_EXTERNAL
        String B = "p.N#byteArg(B)I", C = "p.N#charArg(C)I", S = "p.N#shortArg(S)I", Z = "p.N#boolArg(Z)I";
        // the argument is the int parameter as it is: no rule shows it in range (an I parameter is in no T-local set)
        method(cw, "n1", "(I)I", mv -> { mv.visitVarInsn(Opcodes.ILOAD, 0); call(mv, "byteArg", "(B)I"); });                         want.put("n1", B);
        method(cw, "n2", "(I)I", mv -> { mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.I2B); call(mv, "byteArg", "(B)I"); });   want.put("n2", "lifted");
        method(cw, "n3", "(I)I", mv -> { mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.I2S); call(mv, "byteArg", "(B)I"); });   want.put("n3", B);
        // rule 4: iand with a constant 0 <= c in the range of T
        method(cw, "n4", "(I)I", mv -> { mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitIntInsn(Opcodes.BIPUSH, 127); mv.visitInsn(Opcodes.IAND); call(mv, "byteArg", "(B)I"); }); want.put("n4", "lifted");
        method(cw, "n5", "(I)I", mv -> { mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitIntInsn(Opcodes.SIPUSH, 255); mv.visitInsn(Opcodes.IAND); call(mv, "byteArg", "(B)I"); }); want.put("n5", B);
        method(cw, "n6", "(I)I", mv -> { mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitIntInsn(Opcodes.SIPUSH, 255); mv.visitInsn(Opcodes.IAND); call(mv, "charArg", "(C)I"); }); want.put("n6", "lifted");
        method(cw, "n7", "(I)I", mv -> { mv.visitInsn(Opcodes.ICONST_M1); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IAND); call(mv, "byteArg", "(B)I"); }); want.put("n7", B);
        // a stack variable that holds 1 or 0 is in range of Z; one that holds 1 or 2 is not (but is in range of B)
        method(cw, "n8", "(I)I", mv -> { joinOf(mv, Opcodes.ICONST_1, Opcodes.ICONST_0); call(mv, "boolArg", "(Z)I"); });           want.put("n8", "lifted");
        method(cw, "n9", "(I)I", mv -> { joinOf(mv, Opcodes.ICONST_2, Opcodes.ICONST_0); call(mv, "boolArg", "(Z)I"); });           want.put("n9", Z);
        method(cw, "n9b", "(I)I", mv -> { joinOf(mv, Opcodes.ICONST_2, Opcodes.ICONST_0); call(mv, "byteArg", "(B)I"); });          want.put("n9b", "lifted");
        // a local: every assignment must be in range (v = (byte) x; v = v + 1 is not; v = (byte)(v + 1) is)
        method(cw, "n10", "(I)I", mv -> { mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.I2B); mv.visitVarInsn(Opcodes.ISTORE, 1);
            mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.IADD); mv.visitVarInsn(Opcodes.ISTORE, 1);
            mv.visitVarInsn(Opcodes.ILOAD, 1); call(mv, "byteArg", "(B)I"); });                                                    want.put("n10", B);
        method(cw, "n11", "(I)I", mv -> { mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.I2B); mv.visitVarInsn(Opcodes.ISTORE, 1);
            mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.IADD); mv.visitInsn(Opcodes.I2B); mv.visitVarInsn(Opcodes.ISTORE, 1);
            mv.visitVarInsn(Opcodes.ILOAD, 1); call(mv, "byteArg", "(B)I"); });                                                    want.put("n11", "lifted");
        // rule 6: a call's narrow result (S does not lie in B; B lies in S)
        method(cw, "n12", "(I)I", mv -> { mv.visitVarInsn(Opcodes.ILOAD, 0); call(mv, "retS", "(I)S"); call(mv, "byteArg", "(B)I"); }); want.put("n12", B);
        method(cw, "n13", "(I)I", mv -> { mv.visitVarInsn(Opcodes.ILOAD, 0); call(mv, "retB", "(I)B"); call(mv, "shortArg", "(S)I"); }); want.put("n13", "lifted");
        // rule 7: an element of an array whose element type is narrow (the array's type decides: baload on a [Z reads a Z)
        method(cw, "n14", "([BI)I", mv -> { mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.BALOAD); call(mv, "byteArg", "(B)I"); }); want.put("n14", "lifted");
        method(cw, "n15", "([CI)I", mv -> { mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.CALOAD); call(mv, "byteArg", "(B)I"); }); want.put("n15", B);
        method(cw, "n16", "([ZI)I", mv -> { mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.BALOAD); call(mv, "byteArg", "(B)I"); }); want.put("n16", "lifted");
        // a narrow parameter's copy (L7) is in range of its type; an S parameter is not in range of B
        method(cw, "n17", "(B)I", mv -> { mv.visitVarInsn(Opcodes.ILOAD, 0); call(mv, "byteArg", "(B)I"); });                         want.put("n17", "lifted");
        method(cw, "n18", "(S)I", mv -> { mv.visitVarInsn(Opcodes.ILOAD, 0); call(mv, "byteArg", "(B)I"); });                         want.put("n18", B);
        // rule 3: xor of two values in range; xor with 128 is not (128 is outside B)
        method(cw, "n19", "(BB)I", mv -> { mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.IXOR); call(mv, "byteArg", "(B)I"); }); want.put("n19", "lifted");
        method(cw, "n20", "(B)I", mv -> { mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitIntInsn(Opcodes.SIPUSH, 128); mv.visitInsn(Opcodes.IXOR); call(mv, "byteArg", "(B)I"); }); want.put("n20", B);
        // rule 4 for Z (x & 1), and an ior that rule 3 does not take (x is in no range)
        method(cw, "n21", "(I)I", mv -> { mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.IAND); call(mv, "boolArg", "(Z)I"); }); want.put("n21", "lifted");
        method(cw, "n22", "(I)I", mv -> { mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.IOR); call(mv, "boolArg", "(Z)I"); }); want.put("n22", Z);
        // i2c is in range of C and not of S
        method(cw, "n23", "(I)I", mv -> { mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.I2C); call(mv, "charArg", "(C)I"); }); want.put("n23", "lifted");
        method(cw, "n24", "(I)I", mv -> { mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.I2C); call(mv, "shortArg", "(S)I"); }); want.put("n24", S);
        // rule 7 for a field: a byte field into a byte parameter, and into a char parameter (not)
        method(cw, "n25", "(Lp/F;)I", mv -> { mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitFieldInsn(Opcodes.GETFIELD, "p/F", "b", "B"); call(mv, "byteArg", "(B)I"); }); want.put("n25", "lifted");
        method(cw, "n26", "(Lp/F;)I", mv -> { mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitFieldInsn(Opcodes.GETFIELD, "p/F", "b", "B"); call(mv, "charArg", "(C)I"); }); want.put("n26", C);
        // an instance call (L34 (d)) and a constructor (L33) with a narrow parameter
        method(cw, "n27", "(Lp/G;I)I", mv -> { mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitMethodInsn(Opcodes.INVOKEVIRTUAL, "p/G", "take", "(B)I", false); }); want.put("n27", "p.G#take(B)I");
        method(cw, "n28", "(Lp/G;I)I", mv -> { mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.I2B); mv.visitMethodInsn(Opcodes.INVOKEVIRTUAL, "p/G", "take", "(B)I", false); }); want.put("n28", "lifted");
        method(cw, "n29", "(I)I", mv -> { mv.visitTypeInsn(Opcodes.NEW, "p/H"); mv.visitInsn(Opcodes.DUP); mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "p/H", "<init>", "(B)V", false); mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.ICONST_0); }); want.put("n29", "p.H#<init>(B)V");
        method(cw, "n30", "(I)I", mv -> { mv.visitTypeInsn(Opcodes.NEW, "p/H"); mv.visitInsn(Opcodes.DUP); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.I2B);
            mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "p/H", "<init>", "(B)V", false); mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.ICONST_0); }); want.put("n30", "lifted");
        ClassWriter f = cls("p/F", "java/lang/Object", PUB | FIN);
        f.visitField(PUB, "b", "B", null, null).visitEnd();
        ClassWriter g = cls("p/G", "java/lang/Object", PUB | FIN);
        MethodVisitor take = g.visitMethod(PUB, "take", "(B)I", null, null);
        take.visitCode(); take.visitVarInsn(Opcodes.ILOAD, 1); take.visitInsn(Opcodes.IRETURN); take.visitMaxs(0, 0); take.visitEnd();
        ClassWriter hw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
        hw.visit(Opcodes.V17, PUB | FIN | Opcodes.ACC_SUPER, "p/H", null, "java/lang/Object", null);
        MethodVisitor ctor = hw.visitMethod(PUB, "<init>", "(B)V", null, null);
        ctor.visitCode(); ctor.visitVarInsn(Opcodes.ALOAD, 0); ctor.visitMethodInsn(Opcodes.INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
        ctor.visitInsn(Opcodes.RETURN); ctor.visitMaxs(0, 0); ctor.visitEnd();
        Path dir = dir("narrow");
        Build2a.write(dir, m("p/N", Build2a.done(cw), "p/F", Build2a.done(f), "p/G", Build2a.done(g), "p/H", Build2a.done(hw)));
        List<String> entries = new java.util.ArrayList<>();
        Map<String, String> wantById = new LinkedHashMap<>();
        for (var e : want.entrySet()) {
            String desc = switch (e.getKey()) {
                case "n14" -> "([BI)I"; case "n15" -> "([CI)I"; case "n16" -> "([ZI)I"; case "n17" -> "(B)I"; case "n18" -> "(S)I"; case "n19" -> "(BB)I";
                case "n20" -> "(B)I"; case "n25", "n26" -> "(Lp/F;)I"; case "n27", "n28" -> "(Lp/G;I)I"; default -> "(I)I";
            };
            String id = "p.N#" + e.getKey() + desc;
            entries.add(id);
            wantById.put(id, e.getValue());
        }
        Review2a.Lift l = Review2a.lift(List.of(dir), entries, "assembler");
        if (l.failure() != null) { Review2a.fail("narrow: the lifter fails: " + l.failure()); return; }
        var recs = Review2a.records(l.json());
        int good = 0;
        for (var e : wantById.entrySet()) {
            String v = Review2a.verdict(recs.get(e.getKey()));
            boolean match = e.getValue().equals("lifted") ? v.equals("lifted") : v.matches("UNKNOWN_EXTERNAL:" + java.util.regex.Pattern.quote(e.getValue()) + "@\\d+");
            if (match) good++;
            else Review2a.fail("narrow " + e.getKey() + ": " + v + ", the text gives " + (e.getValue().equals("lifted") ? "a lifted method (the argument is in range, 3.2.3)" : "UNKNOWN_EXTERNAL:" + e.getValue() + " alone (L19 (d): not in range)"));
        }
        Range2a.Result r = Range2a.judge(l.json());
        for (String p : r.problems()) Review2a.fail("narrow: Range2a: " + p);
        if (good == wantById.size()) Review2a.ok("narrow: " + good + " methods have the verdict of 3.2.3 and L19 (d) (" + r.calls() + " narrow arguments of lifted calls in range by Range2a)");
        Review2a.pin("N-narrow", l.text(), null);
    }

    /** {@code x > 0 ? a : b} on the stack (a join of two constants), x the int parameter 0. */
    static void joinOf(MethodVisitor mv, int a, int b) {
        Label els = new Label(), join = new Label();
        mv.visitVarInsn(Opcodes.ILOAD, 0);
        mv.visitJumpInsn(Opcodes.IFLE, els);
        mv.visitInsn(a);
        mv.visitJumpInsn(Opcodes.GOTO, join);
        mv.visitLabel(els);
        mv.visitInsn(b);
        mv.visitLabel(join);
    }

    // ------------------------------------------------------------------ section 4

    static void index() throws Exception {
        // I1, I2: a file called *.class that is not a class file, in a directory and in a jar: a failure of the tool for the whole run (2.6).
        Path a = dir("i1");
        Build2a.javac(a, src("p/Base.java", BASE, "p/Use.java", USE), List.of());
        Files.writeString(a.resolve("p/Junk.class"), "not a class file");
        Review2a.Lift l = Review2a.lift(List.of(a), List.of(Scenarios.GET), "javac");
        if (l.failure() != null && l.failure().contains("Junk")) Review2a.ok("index I1: a class file that cannot be parsed in a directory stops the run: " + l.failure().lines().findFirst().orElse(""));
        else Review2a.fail("index I1: a class file that cannot be parsed in a directory: " + (l.failure() == null ? "a document is written" : l.failure()));
        Path j = dir("i2");
        Files.createDirectories(j.resolve("p"));
        Files.writeString(j.resolve("p/Junk.class"), "not a class file");
        Path jar = Build2a.jar(dir("i2jar").resolve("junk.jar"), j, null);
        Path base = dir("i2base");
        Build2a.javac(base, src("p/Base.java", BASE, "p/Use.java", USE), List.of());
        l = Review2a.lift(List.of(base, jar), List.of(Scenarios.GET), "javac");
        if (l.failure() != null && l.failure().contains("Junk")) Review2a.ok("index I2: a class file that cannot be parsed in a jar stops the run: " + l.failure().lines().findFirst().orElse(""));
        else Review2a.fail("index I2: a class file that cannot be parsed in a jar: " + (l.failure() == null ? "a document is written" : l.failure()));
        // I3: module-info.class declares a module and no class: no class, no failure, Base a leaf as without it.
        Path mi = dir("i3");
        Build2a.javac(mi, src("p/Base.java", BASE, "p/Use.java", USE), List.of());
        Files.write(mi.resolve("module-info.class"), moduleInfo());
        Review2a.classSet("I3-module-info", List.of(mi), List.of(GET), List.of("p.Base"), Map.of(GET, "lifted"), Map.of(GET, "ACCEPTED"), null);
        // K1: a class of the user's called kotlin.jvm.internal.Intrinsics, on the class path (an analysed class: 2.6, "Where a class was read
        // from decides it, never its name"), whose checkNotNull writes 42 into the int[] it gets. L29's check.nonnull is sound for the pinned
        // standard library's function ("checked on the stdlib that the pin names"); for this class the call is an ordinary call (L19) of a
        // callee whose parameter is an Object, so f has no model: UNKNOWN_EXTERNAL. With L29 read by name alone, f is lifted with one more
        // check.nonnull and accepted with writes [], and its model returns 7 where the JVM returns 42 and writes the array.
        Path k = dir("k1");
        ClassWriter in = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
        in.visit(Opcodes.V17, PUB | FIN | Opcodes.ACC_SUPER, "kotlin/jvm/internal/Intrinsics", null, "java/lang/Object", null);
        MethodVisitor cn = in.visitMethod(PUB | Opcodes.ACC_STATIC, "checkNotNull", "(Ljava/lang/Object;)V", null, null);
        cn.visitCode(); cn.visitVarInsn(Opcodes.ALOAD, 0); cn.visitTypeInsn(Opcodes.CHECKCAST, "[I"); cn.visitInsn(Opcodes.ICONST_0); cn.visitIntInsn(Opcodes.BIPUSH, 42);
        cn.visitInsn(Opcodes.IASTORE); cn.visitInsn(Opcodes.RETURN); cn.visitMaxs(0, 0); cn.visitEnd();
        ClassWriter kw = cls("p/K", "java/lang/Object", PUB | FIN);
        method(kw, "f", "([I)I", mv2 -> { mv2.visitVarInsn(Opcodes.ALOAD, 0);
            mv2.visitMethodInsn(Opcodes.INVOKESTATIC, "kotlin/jvm/internal/Intrinsics", "checkNotNull", "(Ljava/lang/Object;)V", false);
            mv2.visitVarInsn(Opcodes.ALOAD, 0); mv2.visitInsn(Opcodes.ICONST_0); mv2.visitInsn(Opcodes.IALOAD); });
        Build2a.write(k, m("kotlin/jvm/internal/Intrinsics", Build2a.done(in), "p/K", Build2a.done(kw)));
        Review2a.Lift kl = Review2a.lift(List.of(k), List.of("p.K#f([I)I"), "kotlinc");
        String kv = kl.failure() != null ? kl.failure() : Review2a.verdict(Review2a.records(kl.json()).get("p.K#f([I)I"));
        int jvm;
        try (var cl = Build2a.loader(List.of(k))) {
            int[] arr = {7};
            jvm = (Integer) Class.forName("p.K", true, cl).getMethod("f", int[].class).invoke(null, (Object) arr);
        }
        String want = "UNKNOWN_EXTERNAL:kotlin.jvm.internal.Intrinsics#checkNotNull(Ljava/lang/Object;)V@1";
        if (kv.equals(want)) Review2a.ok("K1: a user's kotlin.jvm.internal.Intrinsics is an ordinary callee (" + kv + "; the JVM's f({7}) is " + jvm + ")");
        else Review2a.fail("K1 (F7): a class of the user's called kotlin.jvm.internal.Intrinsics (analysed, not the pinned library's): f is " + kv + " and the checker says "
                + (kl.doc() == null ? "nothing" : Review2a.status(kl.doc(), "p.K#f([I)I")) + "; the JVM's f({7}) returns " + jvm + " and writes 42 into the array (the text's soundness of L29 is the pinned library's: " + want + ")");

        // I4: a class file at another place than its name says (p/Wrong.class holds q/Other): the JVM cannot load p.Wrong from it. Noted
        // until M6-T2a's text; since it a check: 2.6's CP4 ("A class file says its name ... The JVM defines no wrong-named file") stops the
        // run, naming the element and the entry, as the index did before by the class's name (M6-T2g's reviewer step).
        Path w = dir("i4");
        Build2a.javac(w, src("p/Base.java", BASE, "p/Use.java", USE), List.of());
        Files.write(w.resolve("p/Wrong.class"), Build2a.done(cls("q/Other", "p/Base", PUB)));
        Review2a.stop("I4-wrong-place", List.of(w), List.of(Scenarios.GET), "CP4", w, "p/Wrong.class");

        // I5 (round 1, F9): module-info.class at another place than the root of a directory: META-INF/versions/9/module-info.class, where a
        // multi-release build writes it (the jar's layout, unpacked, or a build's output directory). 2.6: "module-info.class declares a module and
        // no class, so it is no analysed class"; docs/scan.md section 2: "module-info.class is skipped". So the run is I3's: classes [p.Base],
        // get accepted. Before the F4 repair the index skipped META-INF/ in a directory; now it takes the file for the class
        // META-INF.versions.9.module-info and stops the run on it ("the class file says it is module-info").
        Path vmi = dir("i5");
        Build2a.javac(vmi, src("p/Base.java", BASE, "p/Use.java", USE), List.of());
        Files.createDirectories(vmi.resolve("META-INF/versions/9"));
        Files.write(vmi.resolve("META-INF/versions/9/module-info.class"), moduleInfo());
        Review2a.classSet("I5-versioned-module-info", List.of(vmi), List.of(GET), List.of("p.Base"), Map.of(GET, "lifted"), Map.of(GET, "ACCEPTED"), null);   // F9, fixed in round 2
        // I6: the same directory with a versioned class file at another place than its name (META-INF/versions/9/p/Sub.class says p/Sub), as
        // a multi-release build's output directory holds: the JVM's loader never loads it (a directory is read flat: p.Sub is p/Sub.class).
        // Noted (N6) until M6-T2a's text; since it a check: CP1 "also stops a directory's such file (I6)", with CP1's diagnostic, before CP4's.
        Path vdir = dir("i6");
        Build2a.javac(vdir, src("p/Base.java", BASE, "p/Use.java", USE, "p/Sub.java", "package p;\npublic class Sub { }\n"), List.of());
        Files.createDirectories(vdir.resolve("META-INF/versions/9/p"));
        Files.copy(vdir.resolve("p/Sub.class"), vdir.resolve("META-INF/versions/9/p/Sub.class"), java.nio.file.StandardCopyOption.REPLACE_EXISTING);
        Review2a.stop("I6-versioned-directory", List.of(vdir), List.of(Scenarios.GET), "CP1", vdir, "META-INF/versions/9/p/Sub.class");
    }
}
