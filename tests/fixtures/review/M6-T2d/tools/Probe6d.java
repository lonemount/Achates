package achates.jdkclosure;

import com.sun.jdi.Bootstrap;
import com.sun.jdi.Method;
import com.sun.jdi.StringReference;
import com.sun.jdi.ThreadReference;
import com.sun.jdi.VMDisconnectedException;
import com.sun.jdi.VirtualMachine;
import com.sun.jdi.connect.Connector;
import com.sun.jdi.connect.LaunchingConnector;
import com.sun.jdi.event.BreakpointEvent;
import com.sun.jdi.event.ClassPrepareEvent;
import com.sun.jdi.event.Event;
import com.sun.jdi.event.EventSet;
import com.sun.jdi.event.MethodEntryEvent;
import com.sun.jdi.event.VMDeathEvent;
import com.sun.jdi.event.VMDisconnectEvent;
import com.sun.jdi.request.BreakpointRequest;
import com.sun.jdi.request.ClassPrepareRequest;
import com.sun.jdi.request.EventRequest;
import com.sun.jdi.request.EventRequestManager;
import com.sun.jdi.request.MethodEntryRequest;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import java.util.jar.Attributes;
import java.util.jar.Manifest;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import java.util.zip.ZipOutputStream;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.ConstantDynamic;
import org.objectweb.asm.Handle;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.InsnList;
import org.objectweb.asm.tree.InsnNode;
import org.objectweb.asm.tree.InvokeDynamicInsnNode;
import org.objectweb.asm.tree.LdcInsnNode;
import org.objectweb.asm.tree.FieldInsnNode;
import org.objectweb.asm.tree.MethodInsnNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.TypeInsnNode;
import review6d.Facts6d;
import review6d.Raw6d;

/**
 * Reviewer probes of M6-T2d (docs/reviews/M6-T2d.md): the closure listing with KU1's J rows in the image's root set and the pinned
 * kotlin-stdlib jar as a second root set with the K rows, and the Kotlin facts for review (plan/M6-tasks.md, "Task 2: the design",
 * KU1 to KU3 with N12, and M6-T2d; docs/ir-spec.md 7.2 on branch M6-T2a; L29 of docs/ir-spec.md on this branch).
 *
 * Each check prints "ok ..." or "FAIL ...":
 * 1. texts: the branch's tables against the rows the texts write (KU1's seven J and seven K descriptors); the reach's roots
 *    against the trusted calls the texts name: the K rows, every exact signature of L29 and every constructor of KS4's modeled
 *    library exceptions as docs/ir-spec.md words them (finding F1: since M6-T1a's and M6-T4a's texts merged, L29 has four
 *    signatures and KS4 models five classes, nine constructors; the listing reaches from the plan's eleven roots).
 * 2. pinned: the branch's render of its 49 roots over the pinned jar against the reviewer's second reading: G's lines
 *    (tools/Raw6d.java), the jar's facts and each initializer's counts (tools/Facts6d.java), the reach (Facts6d's walk from the
 *    branch's own roots, then from the texts' roots).
 * 3. jvm: the pinned JVM under JDI, the jar on its application class path, runs each root of the reach (the K rows on edge values,
 *    the four L29 calls on a reference and on null, KS4's constructors): every method of the jar that it enters must be a
 *    "reach method" of the listing; and each K row: every method it enters from the driver or from an in-G method of the row's
 *    closure must be a closure method or the initializer of a class of the row's initialize facts.
 * 4. plants: copies of the pinned jar with one change each, built here with ASM, rendered by the branch and read by the reviewer
 *    (equal, or both stop), each with the facts the texts give it; four of them also run on the pinned JVM (a child process)
 *    to show what the JVM does with them (findings F2, F3, F4 and their controls). Round 2 adds 13 plants in which uintCompare
 *    first calls a new class of the jar, each run by a child JVM through review6d.Call6d's own invokestatic: a class in a package
 *    of a module of the boot layer or in java/ (finding F5), and a class the pinned JVM does not derive or link, or uintCompare's
 *    own class not verifying (finding F6); the listing must not admit a row that the JVM ends in an exception there.
 *
 * Usage: Probe6d <work dir> <app dir> <docs/ir-spec.md> <pinned kotlin-stdlib jar> [--deep]. The app dir holds review6d.Gate,
 * Debuggee, Run, Marker and Marker2 (compiled by run.sh); the drivers are written there. --deep also compares the two readings
 * on every static method of the jar, in batches of 63 roots.
 */
public final class Probe6d {
    private Probe6d() {}

    private static int oks, fails;
    private static void ok(String label, String what) { oks++; System.out.println("ok " + label + ": " + what); }
    private static void fail(String label, String what) { fails++; System.out.println("FAIL " + label + ": " + what); }
    private static void check(boolean good, String label, String what) { if (good) ok(label, what); else fail(label, what); }

    // ---- the texts' rows ------------------------------------------------------------------------------------------------

    /** KU1's J rows (plan/M6-tasks.md, "Task 2: the design", KU1; ir-spec 7.2 on branch M6-T2a). */
    static final List<String> J7 = List.of("java/lang/Integer#divideUnsigned(II)I", "java/lang/Integer#remainderUnsigned(II)I",
            "java/lang/Integer#compareUnsigned(II)I", "java/lang/Integer#toUnsignedLong(I)J", "java/lang/Long#divideUnsigned(JJ)J",
            "java/lang/Long#remainderUnsigned(JJ)J", "java/lang/Long#compareUnsigned(JJ)I");
    /** KU1's K rows. */
    static final List<String> K7 = List.of("kotlin/UInt#constructor-impl(I)I", "kotlin/ULong#constructor-impl(J)J",
            "kotlin/UByte#constructor-impl(B)B", "kotlin/UShort#constructor-impl(S)S", "kotlin/jvm/internal/Intrinsics#compare(II)I",
            "kotlin/UnsignedKt#uintCompare(II)I", "kotlin/UnsignedKt#ulongCompare(JJ)I");
    /** The constructor of plan/M6-tasks.md's N12 ("KS4's constructor"): kotlin.NoWhenBranchMatchedException(), of an exhaustive when. */
    static final String KS4 = "kotlin/NoWhenBranchMatchedException#<init>()V";
    static final String INTR = "kotlin/jvm/internal/Intrinsics";

    static MethodId id(String s) {
        int h = s.indexOf('#'), p = s.indexOf('(', h);
        return new MethodId(s.substring(0, h), s.substring(h + 1, p), s.substring(p));
    }

    static Path work, app, pinned;
    static List<String> l29 = List.of(), ks4 = List.of();

    public static void main(String[] args) throws Exception {
        work = Path.of(args[0]);
        app = Path.of(args[1]);
        Path irSpec = Path.of(args[2]);
        pinned = Path.of(args[3]);
        boolean deep = args.length > 4 && args[4].equals("--deep");
        texts(irSpec);
        String listing = pinnedChecks();
        jvm(listing);
        plants();
        if (deep) deep();
        System.out.println("checks " + oks + " ok, " + fails + " FAIL");
        System.exit(fails == 0 ? 0 : 1);
    }

    static List<String> sorted(List<String> l) { return l.stream().sorted().distinct().toList(); }
    static List<String> strs(List<MethodId> l) { return l.stream().map(MethodId::toString).sorted().toList(); }

    /** The roots the CLI renders (JdkClosureCommand: ModelRoots.all() then ModelRoots.kotlin()). */
    static List<MethodId> cliRoots() {
        List<MethodId> r = new ArrayList<>(ModelRoots.all());
        r.addAll(ModelRoots.kotlin());
        return r;
    }

    /**
     * The texts' reach roots, the calls whose pinned code a model stands for (KU3's trusted names): the K rows, L29's exact
     * signatures and the constructors of KS4's modeled library exceptions, as docs/ir-spec.md on this branch words them.
     */
    static List<String> textReachRoots() {
        List<String> r = new ArrayList<>(K7);
        r.addAll(l29);
        r.addAll(ks4);
        r.add(KS4);
        return sorted(r);
    }

    // ---- 1. the texts -------------------------------------------------------------------------------------------------

    static void texts(Path irSpec) throws IOException {
        String label = "texts";
        check(strs(ModelRoots.unsignedJdk()).equals(sorted(J7)), label, "ModelRoots.unsignedJdk() is KU1's seven J rows");
        check(strs(ModelRoots.kotlin()).equals(sorted(K7)), label, "ModelRoots.kotlin() is KU1's seven K rows");
        List<String> all = strs(ModelRoots.all());
        check(all.size() == 42 && all.containsAll(J7) && all.stream().distinct().count() == 42 && all.stream().noneMatch(K7::contains),
                label, "ModelRoots.all() holds E1's 35 and the seven J rows (42, distinct), and no K row");
        // L29 as the text on this branch words it: the paragraph from "**L29." to "**L30.".
        String spec = Files.readString(irSpec);
        int a = spec.indexOf("**L29. "), b = spec.indexOf("**L30. ", Math.max(a, 0));
        String l29Text = a < 0 || b < 0 ? "" : spec.substring(a, b);
        Matcher m = Pattern.compile("(?:kotlin/jvm/internal/)?Intrinsics\\.(checkNotNull\\w*)(\\(L[^)`]*\\)V)").matcher(l29Text);
        TreeSet<String> found = new TreeSet<>();
        while (m.find()) found.add(INTR + "#" + m.group(1) + m.group(2));
        l29 = List.copyOf(found);
        boolean four = l29.equals(sorted(List.of(INTR + "#checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V",
                INTR + "#checkNotNull(Ljava/lang/Object;)V", INTR + "#checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V",
                INTR + "#checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V")));
        check(four && l29Text.contains("These four signatures"), label, "docs/ir-spec.md's L29 names four exact signatures (M6 adds "
                + "checkNotNull(Object,String)V, \"These four signatures\"): " + l29);
        // KS4 as the text on this branch words it: "On the pinned library this models five classes: `kotlin.…`, …", each class's
        // constructors of L35's descriptors, ()V and (Ljava/lang/String;)V, that the pinned jar declares.
        int k = spec.indexOf("**Kotlin library exceptions (KS4).**"), e = spec.indexOf("On the pinned library this models ", Math.max(k, 0));
        String ks4Text = k < 0 || e < 0 ? "" : spec.substring(e, spec.indexOf(". ", e) + 1);
        Matcher c = Pattern.compile("`(kotlin\\.[A-Za-z0-9_.]+)`").matcher(ks4Text);
        List<String> classes = new ArrayList<>(), ctors = new ArrayList<>();
        while (c.find()) classes.add(c.group(1).replace('.', '/'));
        try {
            Raw6d r = new Raw6d(pinned);
            for (String cls : classes) {
                for (String d : List.of("()V", "(Ljava/lang/String;)V")) {
                    try {
                        r.method(cls + "#<init>" + d);
                        ctors.add(cls + "#<init>" + d);
                    } catch (Raw6d.Stop absent) {
                        // the class does not declare it
                    }
                }
            }
        } catch (IOException x) {
            throw new IllegalStateException(x);
        }
        ks4 = List.copyOf(ctors);
        check(ks4Text.contains("five classes") && classes.size() == 5 && classes.contains("kotlin/NoWhenBranchMatchedException")
                && ks4.size() == 9, label, "docs/ir-spec.md's KS4 models five library exception classes, whose constructors of L35's two "
                + "descriptors the pinned jar declares " + ks4.size() + " times: " + ks4);
        // Since M6-T2d-f1 the reach's KS4 constructors are read from the jar through the lifter's function: ask it on the pinned jar.
        List<String> reach = strs(ModelRoots.reach(JdkImage.withKotlin(pinned)));
        check(reach.equals(textReachRoots()), label, "the reach's roots are the trusted calls the texts name: the seven K rows, L29's "
                + l29.size() + " calls, KS4's " + ks4.size() + " constructors (" + textReachRoots().size() + ")" + (reach.equals(textReachRoots()) ? ""
                : "; the branch's ModelRoots.reach(image) has " + reach.size() + ", missing " + minus(textReachRoots(), reach)
                + (minus(reach, textReachRoots()).isEmpty() ? "" : ", extra " + minus(reach, textReachRoots()))));
    }

    static List<String> minus(List<String> a, List<String> b) { return a.stream().filter(x -> !b.contains(x)).toList(); }

    // ---- renders --------------------------------------------------------------------------------------------------------

    /**
     * M12-S3a (P8 of the test review, docs/notes/m12-s3-test-review.md): the image whose hash the renders of {@link #branch} share.
     * {@code JdkImage.withKotlin(jar)} hashes the JDK's 142 MB lib/modules for each image it makes, and {@code branch} made one per
     * render (the pinned jar twice, then each plant's jar). The hash is of lib/modules, which no jar touches and which does not
     * change while this JVM runs, so every render has the same one: it is computed once here, by the same constructor, and the
     * other images take it through JdkImage's overload for another jar over an image already hashed.
     */
    private static JdkImage hashed;

    /** The branch's listing over a jar, or "STOP <why>". */
    static String branch(Path jar, List<MethodId> roots) {
        try {
            if (hashed == null) hashed = new JdkImage();
            return new String(new ClosureListing(JdkImage.withKotlin(jar, hashed)).render(roots), StandardCharsets.UTF_8);
        } catch (IOException | RuntimeException e) {
            return "STOP " + e;
        }
    }

    static final Pattern G = Pattern.compile("^(format|jdk|vendor|image-sha256|root|method|clone|initialize|verdict) .*");

    static String gLines(String listing) {
        return listing.lines().filter(l -> G.matcher(l).matches()).reduce("", (x, y) -> x + y + "\n");
    }

    static List<String> prefixed(String listing, String... prefixes) {
        return listing.lines().filter(l -> { for (String p : prefixes) if (l.startsWith(p)) return true; return false; }).toList();
    }

    static String raw(Raw6d r, List<MethodId> roots) {
        try {
            return r.render(roots.stream().map(MethodId::toString).toList());
        } catch (Raw6d.Stop | RuntimeException e) {
            return "STOP " + e;
        }
    }

    static String diff(String a, String b) {
        Set<String> la = new TreeSet<>(a.lines().toList()), lb = new TreeSet<>(b.lines().toList());
        StringBuilder out = new StringBuilder();
        int n = 0;
        for (String l : la) if (!lb.contains(l) && n++ < 10) out.append("\n    branch only: ").append(l);
        for (String l : lb) if (!la.contains(l) && n++ < 20) out.append("\n    reviewer only: ").append(l);
        return out.isEmpty() ? " (same lines, other bytes)" : out.toString();
    }

    static String row(String listing, String root) {
        Matcher m = Pattern.compile("(?m)^root (\\d\\d) " + Pattern.quote(root) + " ").matcher(listing);
        return m.find() ? m.group(1) : null;
    }

    // ---- 2. the pinned jar --------------------------------------------------------------------------------------------

    static String pinnedChecks() throws Exception {
        String label = "pinned";
        List<MethodId> roots = cliRoots();
        String listing = branch(pinned, roots);
        if (listing.startsWith("STOP")) { fail(label, "the branch's render stops: " + listing); return ""; }
        Raw6d r = new Raw6d(pinned);
        String mine = raw(r, roots);
        String g = gLines(listing);
        check(g.equals(mine), label, "the G lines of the branch's render of its " + roots.size() + " roots equal the second reading byte "
                + "for byte" + (g.equals(mine) ? " (" + g.lines().count() + " lines)" : ":" + diff(g, mine)));
        for (String k : sorted(K7)) {
            String n = row(listing, k);
            boolean good = n != null;
            String flags = "";
            if (good) {
                String line = prefixed(listing, "root " + n + " ").get(0);
                int mf = Integer.decode(line.replaceAll(".*method-flags=(\\S+).*", "$1"));
                flags = line.replaceAll(".*(class-flags=\\S+ method-flags=\\S+).*", "$1");
                good = (mf & 0x0009) == 0x0009 && listing.contains("\nverdict " + n + " admitted\n")
                        && prefixed(listing, "method " + n + " ").stream().allMatch(l -> l.endsWith(" in-G"));
            }
            check(good, label, "K row " + k + ": its own owner, public static (" + flags + "), every closure method in-G, admitted");
        }
        // The jar's facts.
        Facts6d.JarFacts jf = Facts6d.jar(pinned);
        List<String> jl = prefixed(listing, "kotlin-sha256 ", "kotlin-manifest ", "kotlin-package ", "kotlin-versioned ", "kotlin-jar-counts ",
                "kotlin-duplicate ", "kotlin-wrong-name ");
        check(jl.equals(jf.lines()) && jf.stop() == null, label, "the jar's facts (SHA-256, manifest, " + prefixed(listing, "kotlin-package ").size()
                + " packages, versioned entries, counts) equal the reviewer's reading of the central directory" + (jl.equals(jf.lines()) ? ""
                : ":" + diff(String.join("\n", jl), String.join("\n", jf.lines()))));
        check(listing.contains("\nkotlin-versioned \"META-INF/versions/9/module-info.class\" module-descriptor\n")
                && listing.contains("\nkotlin-manifest Class-Path absent\n") && listing.contains("\nkotlin-manifest Multi-Release present \"true\"\n")
                && listing.contains("\nkotlin-jar-counts classes=994 packages=47 versioned=1 duplicate-names=0 wrong-names=0\n"), label,
                "the jar's facts at the pin are the r2 note's (the module descriptor alone, no Class-Path, Multi-Release true, 994 classes "
                + "in 47 packages, no name twice, none misnamed)");
        initializerChecks(label, listing, r);
        // The reach: the reviewer's walk from the branch's own roots, then from the texts' roots.
        List<String> branchReach = prefixed(listing, "reach ");
        List<String> ownRoots = prefixed(listing, "reach root ").stream().map(l -> l.substring("reach root ".length())).toList();
        List<String> mineOwn = new Facts6d.Reach(r).render(ownRoots);
        check(branchReach.equals(mineOwn), label, "the reach from the branch's own " + ownRoots.size() + " roots equals the reviewer's walk ("
                + prefixed(listing, "reach method ").size() + " methods, " + prefixed(listing, "reach class ").size() + " classes)"
                + (branchReach.equals(mineOwn) ? "" : ":" + diff(String.join("\n", branchReach), String.join("\n", mineOwn))));
        Facts6d.Reach text = new Facts6d.Reach(r);
        List<String> mineText = text.render(textReachRoots());
        check(branchReach.equals(mineText), label, "the reach the listing renders is the reach of the texts' " + textReachRoots().size()
                + " roots" + (branchReach.equals(mineText) ? "" : " (F1): the trusted code it leaves out:"
                + diff(String.join("\n", branchReach), String.join("\n", mineText))));
        check(text.condy.isEmpty() && text.resolvedLoaders.isEmpty(), label, "at the pin the texts' reach holds no dynamic constant and no "
                + "loader reached through another class's name");
        check(listing.equals(Files.readString(pinnedListingPath)), label, "the fresh render equals the committed docs/jdk-model-closure.txt");
        return listing;
    }

    // M6-T2d-f1 (round 4): an environment variable, not a -D property: the branch renders only in a JVM whose input arguments are on its
    // allow-list (RendererArguments), and a property of this probe is not.
    static Path pinnedListingPath = Path.of(System.getenv().getOrDefault("PROBE6D_LISTING", "docs/jdk-model-closure.txt"));

    /** Each K row's initialize classes have a kotlin-initializer line, and every such line's counts are the reviewer's. */
    static void initializerChecks(String label, String listing, Raw6d r) throws Raw6d.Stop {
        int lines = 0;
        boolean covered = true, counts = true;
        List<String> bad = new ArrayList<>();
        for (String k : K7) {
            String n = row(listing, k);
            if (n == null) { covered = false; continue; }
            for (String l : prefixed(listing, "initialize " + n + " ")) {
                String c = l.substring(("initialize " + n + " ").length());
                if (!listing.contains("\nkotlin-initializer " + n + " " + c + " ")) { covered = false; bad.add("no line for " + n + " " + c); }
            }
        }
        for (String l : prefixed(listing, "kotlin-initializer ")) {
            lines++;
            String[] w = l.split(" ");
            String expect = Facts6d.clinit(r, w[2]).line(w[1], w[2]);
            if (!l.equals(expect)) { counts = false; bad.add(l + " / reviewer: " + expect); }
        }
        check(covered && counts && lines > 0, label, "every class of a K row's initialize facts has a kotlin-initializer line, and the "
                + lines + " lines' counts are the reviewer's" + (bad.isEmpty() ? "" : ": " + bad.subList(0, Math.min(6, bad.size()))));
    }

    // ---- 3. the JVM ------------------------------------------------------------------------------------------------------

    /** One window: label, the root, the argument lists (each a call; a call of a reference type may be null). */
    record Window(String label, String root, List<Object[]> calls, boolean all) {}

    static List<Window> windows() {
        List<Window> w = new ArrayList<>();
        Map<String, List<Object[]>> k = new LinkedHashMap<>();
        k.put("kotlin/UByte#constructor-impl(B)B", List.of(new Object[] {(byte) -128}, new Object[] {(byte) 0}, new Object[] {(byte) 127}));
        k.put("kotlin/UShort#constructor-impl(S)S", List.of(new Object[] {(short) -32768}, new Object[] {(short) 32767}));
        k.put("kotlin/UInt#constructor-impl(I)I", List.of(new Object[] {Integer.MIN_VALUE}, new Object[] {-1}));
        k.put("kotlin/ULong#constructor-impl(J)J", List.of(new Object[] {Long.MIN_VALUE}, new Object[] {-1L}));
        k.put(INTR + "#compare(II)I", List.of(new Object[] {1, 2}, new Object[] {2, 1}, new Object[] {3, 3}));
        k.put("kotlin/UnsignedKt#uintCompare(II)I", List.of(new Object[] {-1, 0}, new Object[] {0, -1}, new Object[] {5, 5}));
        k.put("kotlin/UnsignedKt#ulongCompare(JJ)I", List.of(new Object[] {-1L, 0L}, new Object[] {0L, -1L}, new Object[] {5L, 5L}));
        for (String root : textReachRoots()) {
            List<Object[]> calls = k.get(root);
            if (calls == null && root.contains("#<init>(")) {
                calls = List.<Object[]>of(root.endsWith("#<init>()V") ? new Object[0] : new Object[] {"m"});
            }
            if (calls == null) { // L29: a reference and null
                int n = Type.getArgumentTypes(root.substring(root.indexOf('('))).length;
                Object[] some = new Object[n], none = new Object[n];
                some[0] = "x";
                if (n == 2) { some[1] = "m"; none[1] = "m"; }
                calls = List.of(some, none);
            }
            w.add(new Window("reach-" + w.size(), root, calls, false));
        }
        for (String root : K7) w.add(new Window("g-" + w.size(), root, k.get(root), true));
        return w;
    }

    static String driverName(Window w) { return "review6d/Drive_" + w.label().replace('-', '_'); }

    /** A driver of class-file version 49 (no frames needed for its handlers): every argument made, Gate.open, the calls, close. */
    static byte[] driver(Window w) {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        cw.visit(Opcodes.V1_5, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, driverName(w), null, "java/lang/Object", null);
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "go", "()V", null, null);
        mv.visitCode();
        MethodId root = id(w.root());
        Type[] ts = Type.getArgumentTypes(root.descriptor());
        mv.visitLdcInsn(w.label());
        mv.visitMethodInsn(Opcodes.INVOKESTATIC, "review6d/Gate", "open", "(Ljava/lang/String;)V", false);
        for (Object[] call : w.calls()) {
            Label start = new Label(), end = new Label(), handler = new Label(), after = new Label();
            mv.visitTryCatchBlock(start, end, handler, "java/lang/Throwable");
            mv.visitLabel(start);
            if (root.name().equals("<init>")) {
                mv.visitTypeInsn(Opcodes.NEW, root.owner());
                mv.visitInsn(Opcodes.DUP);
                for (Object v : call) mv.visitLdcInsn(v);
                mv.visitMethodInsn(Opcodes.INVOKESPECIAL, root.owner(), "<init>", root.descriptor(), false);
                mv.visitInsn(Opcodes.POP);
            } else {
                for (int i = 0; i < ts.length; i++) {
                    Object v = call[i];
                    if (v == null) mv.visitInsn(Opcodes.ACONST_NULL);
                    else if (v instanceof Byte b) mv.visitIntInsn(Opcodes.BIPUSH, b);
                    else if (v instanceof Short s) mv.visitIntInsn(Opcodes.SIPUSH, s);
                    else mv.visitLdcInsn(v);
                }
                mv.visitMethodInsn(Opcodes.INVOKESTATIC, root.owner(), root.name(), root.descriptor(), false);
                Type ret = Type.getReturnType(root.descriptor());
                if (ret.getSize() == 2) mv.visitInsn(Opcodes.POP2);
                else if (ret.getSize() == 1) mv.visitInsn(Opcodes.POP);
            }
            mv.visitLabel(end);
            mv.visitJumpInsn(Opcodes.GOTO, after);
            mv.visitLabel(handler);
            mv.visitInsn(Opcodes.POP);
            mv.visitLabel(after);
        }
        mv.visitMethodInsn(Opcodes.INVOKESTATIC, "review6d/Gate", "close", "()V", false);
        mv.visitInsn(Opcodes.RETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        cw.visitEnd();
        return cw.toByteArray();
    }

    static String jdiId(Method m) { return m.declaringType().name().replace('.', '/') + "#" + m.name() + m.signature(); }

    static void jvm(String listing) throws Exception {
        if (listing.isEmpty()) { fail("jvm", "no listing to judge"); return; }
        List<Window> ws = windows();
        for (Window w : ws) write(app, driverName(w), driver(w));
        TreeSet<String> preload = new TreeSet<>(List.of("review6d.Gate", "java.lang.Throwable", "java.lang.String", "java.lang.Object"));
        for (Window w : ws) preload.add(w.root().substring(0, w.root().indexOf('#')).replace('/', '.'));
        Files.write(app.resolve("review6d/preload.txt"), preload);
        Map<String, List<String[]>> seen = witness(ws, pinned);
        String nl = "\n" + listing;
        Map<String, String> missing = new LinkedHashMap<>();
        for (Window w : ws) {
            List<String[]> e = seen.get(w.label());
            if (e == null) { fail("jvm " + w.label(), "no window for " + w.root()); continue; }
            TreeSet<String> jar = new TreeSet<>(), unlisted = new TreeSet<>();
            for (String[] x : e) if (x[0].startsWith("kotlin/")) jar.add(x[0]);
            for (String x : jar) if (!nl.contains("\nreach method " + x + "\n")) unlisted.add(x);
            check(jar.contains(w.root()), "jvm " + w.label(), "the JVM entered the root " + w.root());
            check(unlisted.isEmpty(), "jvm " + w.label(), w.calls().size() + " call(s) of " + w.root() + ": the JVM entered " + jar.size()
                    + " method(s) of the jar, each a reach method of the listing" + (unlisted.isEmpty() ? "" : " - not listed: " + unlisted));
            if (!unlisted.isEmpty()) missing.put(w.label(), unlisted.first());
            if (w.all()) {
                List<String> m = gMisses(listing, w, e);
                check(m.isEmpty(), "jvm " + w.label(), "G's judge on the K row " + w.root() + ": " + e.size() + " entries, every judged one "
                        + "a closure method or a listed initializer" + (m.isEmpty() ? "" : " - " + m));
            }
        }
        // Power: the judge reports a reach method that the listing loses.
        String any = seen.keySet().stream().filter(l -> l.startsWith("reach-")).filter(l -> seen.get(l).stream()
                .anyMatch(x -> x[0].equals(INTR + "#sanitizeStackTrace(Ljava/lang/Throwable;)Ljava/lang/Throwable;"))).findFirst().orElse(null);
        String gone = "\nreach method " + INTR + "#sanitizeStackTrace(Ljava/lang/Throwable;)Ljava/lang/Throwable;\n";
        check(any != null && nl.contains(gone) && !nl.replace(gone, "\n").contains(gone), "jvm power", "a window (" + any + ") entered "
                + "Intrinsics#sanitizeStackTrace(Throwable), which the judge would report were its reach line gone");
    }

    /** Entries from the driver or an in-G closure method must be closure methods or initializers of initialize classes. */
    static List<String> gMisses(String listing, Window w, List<String[]> entries) {
        String n = row(listing, w.root());
        List<String> out = new ArrayList<>();
        if (n == null) { out.add("no row"); return out; }
        String nl = "\n" + listing;
        for (String[] e : entries) {
            String entered = e[0], caller = e[1];
            if (entered.startsWith("review6d/Gate#")) continue;
            boolean judged = caller.startsWith(driverName(w) + "#") || nl.contains("\nmethod " + n + " " + caller + " in-G\n");
            if (!judged) continue;
            boolean listed = nl.contains("\nmethod " + n + " " + entered + " ")
                    || entered.endsWith("#<clinit>()V") && nl.contains("\ninitialize " + n + " " + entered.substring(0, entered.indexOf('#')) + "\n");
            if (!listed) out.add(entered + " from " + caller);
        }
        return out;
    }

    /** label -> (entered, caller) for each method entry of the driver's thread in the window (reach windows: classes kotlin.*). */
    static Map<String, List<String[]>> witness(List<Window> ws, Path jar) throws Exception {
        LaunchingConnector connector = Bootstrap.virtualMachineManager().defaultConnector();
        Map<String, Connector.Argument> args = connector.defaultArguments();
        args.get("options").setValue("-cp " + app + ":" + jar + " -Xshare:off -XX:+UseSerialGC -XX:TieredStopAtLevel=1"
                + " -XX:ActiveProcessorCount=1 -XX:-UsePerfData");
        StringBuilder main = new StringBuilder("review6d.Debuggee " + app);
        for (Window w : ws) main.append(' ').append(driverName(w).replace('/', '.'));
        args.get("main").setValue(main.toString());
        VirtualMachine vm = connector.launch(args);
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        Thread a = drain(vm.process().getInputStream(), out), b = drain(vm.process().getErrorStream(), out);
        EventRequestManager erm = vm.eventRequestManager();
        ClassPrepareRequest prepare = erm.createClassPrepareRequest();
        prepare.addClassFilter("review6d.Gate");
        prepare.setSuspendPolicy(EventRequest.SUSPEND_ALL);
        prepare.enable();
        Map<String, List<String[]>> seen = new LinkedHashMap<>();
        MethodEntryRequest entry = null;
        String current = null;
        vm.resume();
        try {
            loop:
            while (true) {
                EventSet set = vm.eventQueue().remove(120_000);
                if (set == null) throw new IOException("the JVM witness timed out");
                for (Event e : set) {
                    if (e instanceof ClassPrepareEvent cp) {
                        for (String name : List.of("open", "close")) {
                            for (Method m : cp.referenceType().methodsByName(name)) {
                                BreakpointRequest br = erm.createBreakpointRequest(m.location());
                                br.setSuspendPolicy(EventRequest.SUSPEND_EVENT_THREAD);
                                br.enable();
                            }
                        }
                    } else if (e instanceof BreakpointEvent be) {
                        ThreadReference t = be.thread();
                        if (be.location().method().name().equals("open")) {
                            current = ((StringReference) t.frame(0).getArgumentValues().get(0)).value();
                            seen.put(current, new ArrayList<>());
                            entry = erm.createMethodEntryRequest();
                            entry.addThreadFilter(t);
                            if (current.startsWith("reach-")) entry.addClassFilter("kotlin.*");
                            entry.setSuspendPolicy(EventRequest.SUSPEND_EVENT_THREAD);
                            entry.enable();
                        } else {
                            if (entry != null) erm.deleteEventRequest(entry);
                            entry = null;
                            current = null;
                        }
                    } else if (e instanceof MethodEntryEvent me && current != null) {
                        ThreadReference t = me.thread();
                        String caller = t.frameCount() > 1 ? jdiId(t.frame(1).location().method()) : "-";
                        seen.get(current).add(new String[] {jdiId(me.method()), caller});
                    } else if (e instanceof VMDeathEvent || e instanceof VMDisconnectEvent) {
                        break loop;
                    }
                }
                set.resume();
            }
        } catch (VMDisconnectedException done) {
            // the debuggee ended
        }
        vm.process().waitFor();
        a.join();
        b.join();
        String log = out.toString(StandardCharsets.UTF_8);
        for (Window w : ws) {
            String d = driverName(w).replace('/', '.');
            check(log.contains("ran " + d + "\n"), "jvm " + w.label(), log.contains("ran " + d + "\n") ? "the driver ran to its end"
                    : "the driver did not complete: " + log.lines().filter(l -> l.contains(d)).toList());
        }
        return seen;
    }

    static Thread drain(InputStream in, ByteArrayOutputStream out) {
        return Thread.ofPlatform().start(() -> {
            try {
                byte[] buf = new byte[8192];
                for (int n; (n = in.read(buf)) >= 0; ) synchronized (out) { out.write(buf, 0, n); }
            } catch (IOException ignored) {
                // closed
            }
        });
    }

    static void write(Path dir, String internal, byte[] bytes) throws IOException {
        Path p = dir.resolve(internal + ".class");
        Files.createDirectories(p.getParent());
        Files.write(p, bytes);
    }

    // ---- 4. plants ---------------------------------------------------------------------------------------------------------

    /** The pinned jar's entries in order (the manifest included as its entry). */
    static LinkedHashMap<String, byte[]> entries(Path jar) throws IOException {
        LinkedHashMap<String, byte[]> out = new LinkedHashMap<>();
        try (ZipInputStream in = new ZipInputStream(Files.newInputStream(jar))) {
            for (ZipEntry e; (e = in.getNextEntry()) != null; ) out.put(e.getName(), in.readAllBytes());
        }
        return out;
    }

    static Path writeJar(String name, Map<String, byte[]> entries) throws IOException {
        Path p = work.resolve(name + ".jar");
        try (ZipOutputStream out = new ZipOutputStream(Files.newOutputStream(p))) {
            for (var e : entries.entrySet()) {
                out.putNextEntry(new ZipEntry(e.getKey()));
                out.write(e.getValue());
                out.closeEntry();
            }
        }
        return p;
    }

    static ClassNode node(byte[] b) {
        ClassNode n = new ClassNode();
        new ClassReader(b).accept(n, 0);
        return n;
    }

    static byte[] bytes(ClassNode n) {
        ClassWriter w = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        n.accept(w);
        return w.toByteArray();
    }

    static MethodNode method(ClassNode n, String nameDesc) {
        for (MethodNode m : n.methods) if ((m.name + m.desc).equals(nameDesc)) return m;
        throw new IllegalStateException("no " + n.name + "#" + nameDesc);
    }

    /** Puts the instructions first in the method (stack-neutral, no locals: every frame stays right). */
    static void prepend(ClassNode n, String nameDesc, AbstractInsnNode... insns) {
        InsnList l = new InsnList();
        for (AbstractInsnNode i : insns) l.add(i);
        method(n, nameDesc).instructions.insert(l);
    }

    static byte[] change(Map<String, byte[]> e, String cls, java.util.function.Consumer<ClassNode> f) {
        ClassNode n = node(e.get(cls + ".class"));
        f.accept(n);
        byte[] b = bytes(n);
        e.put(cls + ".class", b);
        return b;
    }

    static final String NPE0 = "throwJavaNpe()V";

    record Plant(String name, Path jar, String what) {}

    static List<Plant> buildPlants() throws IOException {
        List<Plant> out = new ArrayList<>();
        LinkedHashMap<String, byte[]> base = entries(pinned);
        out.add(new Plant("none", writeJar("none", base), "the pinned jar's entries written again (other bytes, the same classes)"));
        // CP3: a name twice in the central directory (patched in the bytes: no zip writer makes one).
        {
            LinkedHashMap<String, byte[]> e = new LinkedHashMap<>(base);
            e.put("kotlin/UInt.clasX", e.get("kotlin/UInt.class"));
            Path p = writeJar("dup-name", e);
            byte[] b = Files.readAllBytes(p);
            byte[] from = "kotlin/UInt.clasX".getBytes(StandardCharsets.UTF_8), to = "kotlin/UInt.class".getBytes(StandardCharsets.UTF_8);
            for (int i = 0; i + from.length <= b.length; i++) {
                if (java.util.Arrays.equals(b, i, i + from.length, from, 0, from.length)) System.arraycopy(to, 0, b, i, to.length);
            }
            Files.write(p, b);
            out.add(new Plant("dup-name", p, "kotlin/UInt.class twice in the central directory (CP3)"));
        }
        {
            // CP3 is about every entry name, a resource's too: the zip reader's choice between two entries of one name.
            LinkedHashMap<String, byte[]> e = new LinkedHashMap<>(base);
            e.put("kotlin/x6d.kotlin_builtinX", "first".getBytes(StandardCharsets.UTF_8));
            e.put("kotlin/x6d.kotlin_builtinY", "other".getBytes(StandardCharsets.UTF_8));
            Path p = writeJar("dup-resource", e);
            byte[] b = Files.readAllBytes(p);
            byte[] from = "kotlin/x6d.kotlin_builtinY".getBytes(StandardCharsets.UTF_8), to = "kotlin/x6d.kotlin_builtinX".getBytes(StandardCharsets.UTF_8);
            for (int i = 0; i + from.length <= b.length; i++) {
                if (java.util.Arrays.equals(b, i, i + from.length, from, 0, from.length)) System.arraycopy(to, 0, b, i, to.length);
            }
            Files.write(p, b);
            out.add(new Plant("dup-resource", p, "a resource, kotlin/x6d.kotlin_builtinX, twice in the central directory (CP3)"));
        }
        {
            LinkedHashMap<String, byte[]> e = new LinkedHashMap<>(base);
            change(e, INTR, n -> prepend(n, NPE0, new FieldInsnNode(Opcodes.GETSTATIC, "kotlin/Unit", "INSTANCE", "Lkotlin/Unit;"),
                    new InsnNode(Opcodes.POP)));
            out.add(new Plant("field-init", writeJar("field-init", e), "Intrinsics.throwJavaNpe() starts with getstatic Unit.INSTANCE; pop"));
        }
        {
            LinkedHashMap<String, byte[]> e = new LinkedHashMap<>(base);
            ClassNode n = new ClassNode();
            n.version = Opcodes.V1_8;
            n.access = Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER;
            n.name = "kotlin/Other6d";
            n.superName = "java/lang/Object";
            e.put("kotlin/Extra6d.class", bytes(n));
            out.add(new Plant("wrong-name", writeJar("wrong-name", e), "kotlin/Extra6d.class declares kotlin/Other6d (CP4)"));
        }
        {
            LinkedHashMap<String, byte[]> e = new LinkedHashMap<>(base);
            e.put("META-INF/versions/11/kotlin/UInt.class", e.get("kotlin/UInt.class"));
            out.add(new Plant("versioned-class", writeJar("versioned-class", e), "META-INF/versions/11/kotlin/UInt.class, a class (CP1)"));
        }
        {
            LinkedHashMap<String, byte[]> e = new LinkedHashMap<>(base);
            Manifest mf = new Manifest(new java.io.ByteArrayInputStream(e.get("META-INF/MANIFEST.MF")));
            mf.getMainAttributes().put(new Attributes.Name("Class-Path"), "other6d.jar");
            ByteArrayOutputStream o = new ByteArrayOutputStream();
            mf.write(o);
            e.put("META-INF/MANIFEST.MF", o.toByteArray());
            out.add(new Plant("class-path", writeJar("class-path", e), "the manifest's main section names Class-Path: other6d.jar (CP2)"));
        }
        {
            LinkedHashMap<String, byte[]> e = new LinkedHashMap<>(base);
            change(e, "kotlin/UInt", n -> prepend(n, "constructor-impl(I)I",
                    new FieldInsnNode(Opcodes.GETSTATIC, "java/lang/System", "out", "Ljava/io/PrintStream;"), new InsnNode(Opcodes.POP)));
            out.add(new Plant("blocked-k", writeJar("blocked-k", e), "UInt.constructor-impl starts with getstatic System.out; pop"));
        }
        {
            LinkedHashMap<String, byte[]> e = new LinkedHashMap<>(base);
            change(e, "kotlin/UnsignedKt", n -> {
                for (AbstractInsnNode i : method(n, "uintCompare(II)I").instructions) {
                    if (i instanceof MethodInsnNode c && c.name.equals("compare")) c.name = "compareX6d";
                }
            });
            out.add(new Plant("missing-edge", writeJar("missing-edge", e), "uintCompare calls Intrinsics.compareX6d(II)I, which no class declares"));
        }
        {
            LinkedHashMap<String, byte[]> e = new LinkedHashMap<>(base);
            change(e, "kotlin/UInt", n -> prepend(n, "<clinit>()V", new LdcInsnNode("x6d"), new InsnNode(Opcodes.POP)));
            out.add(new Plant("clinit-ldc", writeJar("clinit-ldc", e), "UInt.<clinit> starts with ldc \"x6d\"; pop"));
        }
        {
            LinkedHashMap<String, byte[]> e = new LinkedHashMap<>(base);
            change(e, INTR, n -> prepend(n, NPE0, new LdcInsnNode("review6d.Marker"), new MethodInsnNode(Opcodes.INVOKESTATIC,
                    "java/lang/Class", "forName", "(Ljava/lang/String;)Ljava/lang/Class;", false), new InsnNode(Opcodes.POP)));
            out.add(new Plant("loader", writeJar("loader", e), "Intrinsics.throwJavaNpe() starts with Class.forName(\"review6d.Marker\")"));
        }
        {
            LinkedHashMap<String, byte[]> e = new LinkedHashMap<>(base);
            change(e, INTR, n -> {
                MethodNode bsm = new MethodNode(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "bsm6i",
                        "(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite;", null, null);
                bsm.instructions.add(new InsnNode(Opcodes.ACONST_NULL));
                bsm.instructions.add(new InsnNode(Opcodes.ARETURN));
                n.methods.add(bsm);
                prepend(n, NPE0, new InvokeDynamicInsnNode("x6d", "()V", new Handle(Opcodes.H_INVOKESTATIC, INTR, bsm.name, bsm.desc, false)));
            });
            out.add(new Plant("indy", writeJar("indy", e), "Intrinsics.throwJavaNpe() starts with an invokedynamic"));
        }
        {
            LinkedHashMap<String, byte[]> e = new LinkedHashMap<>(base);
            change(e, INTR, n -> prepend(n, NPE0,
                    new MethodInsnNode(Opcodes.INVOKESTATIC, "java/lang/ClassLoader", "getSystemClassLoader", "()Ljava/lang/ClassLoader;", false),
                    new TypeInsnNode(Opcodes.CHECKCAST, "java/security/SecureClassLoader"), new LdcInsnNode("review6d.Marker"),
                    new MethodInsnNode(Opcodes.INVOKEVIRTUAL, "java/security/SecureClassLoader", "loadClass",
                            "(Ljava/lang/String;)Ljava/lang/Class;", false), new InsnNode(Opcodes.POP)));
            out.add(new Plant("loader-subclass", writeJar("loader-subclass", e), "Intrinsics.throwJavaNpe() starts with "
                    + "((SecureClassLoader) ClassLoader.getSystemClassLoader()).loadClass(\"review6d.Marker\"), which resolves to "
                    + "ClassLoader.loadClass(String) (F4)"));
        }
        {
            LinkedHashMap<String, byte[]> e = new LinkedHashMap<>(base);
            change(e, INTR, n -> {
                n.version = Opcodes.V11; // CONSTANT_Dynamic needs 55.0
                MethodNode bsm = new MethodNode(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "bsm6d",
                        "(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;", null, null);
                bsm.instructions.add(new LdcInsnNode("review6d.Marker2"));
                bsm.instructions.add(new MethodInsnNode(Opcodes.INVOKESTATIC, "java/lang/Class", "forName",
                        "(Ljava/lang/String;)Ljava/lang/Class;", false));
                bsm.instructions.add(new InsnNode(Opcodes.ARETURN));
                n.methods.add(bsm);
                prepend(n, NPE0, new LdcInsnNode(new ConstantDynamic("c6d", "Ljava/lang/Object;",
                        new Handle(Opcodes.H_INVOKESTATIC, INTR, bsm.name, bsm.desc, false))), new InsnNode(Opcodes.POP));
            });
            out.add(new Plant("condy", writeJar("condy", e), "Intrinsics (55.0) throwJavaNpe() starts with an ldc of a dynamic constant "
                    + "whose bootstrap, a new method of Intrinsics, calls Class.forName(\"review6d.Marker2\") (F3)"));
        }
        {
            // The image first: uintCompare calls SwingUtilities.isEventDispatchThread(), which the image (java.desktop) holds with
            // code outside G, and the jar holds a copy whose body is in G. The application loader delegates: the image's runs.
            LinkedHashMap<String, byte[]> e = new LinkedHashMap<>(base);
            ClassNode n = new ClassNode();
            n.version = Opcodes.V1_8;
            n.access = Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER;
            n.name = "javax/swing/SwingUtilities";
            n.superName = "java/lang/Object";
            MethodNode m = new MethodNode(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "isEventDispatchThread", "()Z", null, null);
            m.instructions.add(new InsnNode(Opcodes.ICONST_1));
            m.instructions.add(new InsnNode(Opcodes.IRETURN));
            n.methods.add(m);
            e.put("javax/swing/SwingUtilities.class", bytes(n));
            change(e, "kotlin/UnsignedKt", c -> prepend(c, "uintCompare(II)I", new MethodInsnNode(Opcodes.INVOKESTATIC,
                    "javax/swing/SwingUtilities", "isEventDispatchThread", "()Z", false), new InsnNode(Opcodes.POP)));
            out.add(new Plant("image-first", writeJar("image-first", e), "uintCompare calls SwingUtilities.isEventDispatchThread(), "
                    + "which the image holds and the jar holds again with a body in G"));
        }
        {
            LinkedHashMap<String, byte[]> e = new LinkedHashMap<>(base);
            change(e, "kotlin/UnsignedKt", c -> prepend(c, "uintCompare(II)I", new MethodInsnNode(Opcodes.INVOKESTATIC,
                    "jdk/internal/misc/VM", "isBooted", "()Z", false), new InsnNode(Opcodes.POP)));
            out.add(new Plant("unexported", writeJar("unexported", e), "uintCompare calls jdk.internal.misc.VM.isBooted(), public in a "
                    + "package java.base does not export to the jar's unnamed module"));
        }
        for (int version : new int[] {Opcodes.V1_8, Opcodes.V11}) {
            LinkedHashMap<String, byte[]> e = new LinkedHashMap<>(base);
            String name = version == Opcodes.V1_8 ? "nest52" : "nest55";
            change(e, "kotlin/UInt", n -> {
                n.version = version;
                n.nestMembers = new ArrayList<>(List.of("kotlin/UnsignedKt"));
                MethodNode m = new MethodNode(Opcodes.ACC_PRIVATE | Opcodes.ACC_STATIC, "cmp6d", "(II)I", null, null);
                m.instructions.add(new org.objectweb.asm.tree.VarInsnNode(Opcodes.ILOAD, 0));
                m.instructions.add(new org.objectweb.asm.tree.VarInsnNode(Opcodes.ILOAD, 1));
                m.instructions.add(new InsnNode(Opcodes.ISUB));
                m.instructions.add(new InsnNode(Opcodes.IRETURN));
                n.methods.add(m);
            });
            change(e, "kotlin/UnsignedKt", n -> {
                n.version = version;
                n.nestHostClass = "kotlin/UInt";
                for (AbstractInsnNode i : method(n, "uintCompare(II)I").instructions) {
                    if (i instanceof MethodInsnNode c && c.name.equals("compare")) { c.owner = "kotlin/UInt"; c.name = "cmp6d"; }
                }
            });
            out.add(new Plant(name, writeJar(name, e), "UInt (" + (version == Opcodes.V1_8 ? "52.0" : "55.0") + ") names UnsignedKt in "
                    + "NestMembers and UnsignedKt names UInt as NestHost; uintCompare calls UInt's new private static cmp6d(II)I"
                    + (version == Opcodes.V1_8 ? " (F2)" : " (F2's control)")));
        }
        // M6-T2d-f1's reviewer step: the listing now asks the lifter's KS4 function about every class of the jar, and the lifter's reader
        // stops nest52 (CF4: a nest attribute below 55.0) and wrong-name (the class file says another name) before F2's rule and CP4's
        // stop decide. The same forms under names that the function's name rule leaves unread (a '-' is no ASCII identifier character
        // of 2.6's rule; the JVM accepts it) keep those two rules in reach of the plants revert-F2 and no-wrong-name-stop.
        {
            LinkedHashMap<String, byte[]> e = new LinkedHashMap<>(base);
            ClassNode host = edgeClass("kotlin/NestHost-6d", "java/lang/Object", Opcodes.V1_8);
            host.methods.clear();
            MethodNode p = new MethodNode(Opcodes.ACC_PRIVATE | Opcodes.ACC_STATIC, "p", "()I", null, null);
            p.instructions.add(new InsnNode(Opcodes.ICONST_1));
            p.instructions.add(new InsnNode(Opcodes.IRETURN));
            host.methods.add(p);
            host.nestMembers = new ArrayList<>(List.of("kotlin/NestMember-6d"));
            e.put("kotlin/NestHost-6d.class", bytes(host));
            ClassNode member = edgeClass("kotlin/NestMember-6d", "java/lang/Object", Opcodes.V1_8);
            member.nestHostClass = "kotlin/NestHost-6d";
            MethodNode f = method(member, "f()I");
            f.instructions.clear();
            f.instructions.add(new MethodInsnNode(Opcodes.INVOKESTATIC, "kotlin/NestHost-6d", "p", "()I", false));
            f.instructions.add(new InsnNode(Opcodes.IRETURN));
            e.put("kotlin/NestMember-6d.class", bytes(member));
            callEdge(e, "kotlin/NestMember-6d");
            out.add(new Plant("nest52-unparsed", writeJar("nest52-unparsed", e), "uintCompare first calls kotlin/NestMember-6d.f()I, which "
                    + "calls the private p()I of kotlin/NestHost-6d; both 52.0 and naming each other as NestHost and NestMembers, under names "
                    + "that KS4's function leaves unread (F2)"));
        }
        {
            LinkedHashMap<String, byte[]> e = new LinkedHashMap<>(base);
            ClassNode n = new ClassNode();
            n.version = Opcodes.V1_8;
            n.access = Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER;
            n.name = "kotlin/Other6d";
            n.superName = "java/lang/Object";
            e.put("kotlin/Extra-6d.class", bytes(n));
            out.add(new Plant("wrong-name-unparsed", writeJar("wrong-name-unparsed", e), "kotlin/Extra-6d.class declares kotlin/Other6d "
                    + "(CP4), a path whose name KS4's function leaves unread"));
        }
        // Round 2. F5: uintCompare calls f()I of a new class of the jar, in a package that a module of the boot layer holds (the
        // application loader asks that module alone) or in a new java/ package (defineClass refuses it); its control is in a
        // package of the jar. F6: the class is the jar's, and the pinned JVM cannot derive or link it (or uintCompare's own class
        // fails verification).
        for (String[] f : new String[][] {{"split-package", "javax/swing/Foo6d"}, {"split-java", "java/lang/Foo6d"},
                {"java-package", "java/foo6d/Foo6d"}, {"jar-package", "kotlin/Foo6d"}}) {
            LinkedHashMap<String, byte[]> e = new LinkedHashMap<>(base);
            e.put(f[1] + ".class", bytes(edgeClass(f[1], "java/lang/Object", Opcodes.V1_8)));
            callEdge(e, f[1]);
            out.add(new Plant(f[0], writeJar(f[0], e), "uintCompare first calls the static f()I of a new class of the jar, " + f[1]
                    + (f[0].equals("jar-package") ? " (F5's control)" : " (F5)")));
        }
        edgePlant(out, base, "edge-version", "kotlin/Foo6d is a 66.0 class file", e -> change(e, "kotlin/Foo6d", n -> n.version = Opcodes.V22));
        edgePlant(out, base, "edge-sealed", "kotlin/Foo6d (52.0) implements the sealed interface java.lang.constant.ConstantDesc",
                e -> change(e, "kotlin/Foo6d", n -> n.interfaces.add("java/lang/constant/ConstantDesc")));
        edgePlant(out, base, "edge-final-super", "kotlin/Foo6d extends the final class java.lang.Integer",
                e -> change(e, "kotlin/Foo6d", n -> n.superName = "java/lang/Integer"));
        edgePlant(out, base, "edge-unexported-super", "kotlin/Foo6d extends jdk.internal.misc.VM, public in a package java.base does "
                + "not export", e -> change(e, "kotlin/Foo6d", n -> n.superName = "jdk/internal/misc/VM"));
        edgePlant(out, base, "edge-circular", "kotlin/Foo6d extends kotlin/Circ6d, which extends kotlin/Foo6d", e -> {
            change(e, "kotlin/Foo6d", n -> n.superName = "kotlin/Circ6d");
            ClassNode c = edgeClass("kotlin/Circ6d", "kotlin/Foo6d", Opcodes.V1_8);
            c.methods.clear();
            e.put("kotlin/Circ6d.class", bytes(c));
        });
        edgePlant(out, base, "edge-format", "kotlin/Foo6d also declares g()V both public and private (JVMS 4.6)",
                e -> change(e, "kotlin/Foo6d", n -> n.methods.add(returning("g", Opcodes.ACC_PUBLIC | Opcodes.ACC_PRIVATE | Opcodes.ACC_STATIC))));
        edgePlant(out, base, "edge-verify", "kotlin/Foo6d also declares h(), which returns an int as an Object (JVMS 4.10)",
                e -> change(e, "kotlin/Foo6d", n -> n.methods.add(unverifiable("h"))));
        edgePlant(out, base, "edge-symbolic", "the call names kotlin/Sub6d, a 66.0 class file that extends kotlin/Foo6d and inherits "
                + "f()I (the symbolic class is resolved first: JVMS 5.4.3.3)", e -> {
            ClassNode c = edgeClass("kotlin/Sub6d", "kotlin/Foo6d", Opcodes.V22);
            c.methods.clear();
            e.put("kotlin/Sub6d.class", bytes(c));
            change(e, "kotlin/UnsignedKt", n -> {
                for (AbstractInsnNode i : method(n, "uintCompare(II)I").instructions) {
                    if (i instanceof MethodInsnNode m && m.owner.equals("kotlin/Foo6d")) m.owner = "kotlin/Sub6d";
                }
            });
        });
        {
            LinkedHashMap<String, byte[]> e = new LinkedHashMap<>(base);
            change(e, "kotlin/UnsignedKt", n -> n.methods.add(unverifiable("h6d")));
            out.add(new Plant("root-verify", writeJar("root-verify", e), "UnsignedKt also declares h6d(), which returns an int as an "
                    + "Object (JVMS 4.10): the K row's own class fails verification (F6; round 1's note N1)"));
        }
        // Round 3, finding F7: G reads a nest host for a private call's access (JVMS 5.4.4), a class of the jar that is neither the
        // call's owner nor its symbolic class. The pinned JVM resolves the host (5.4.3.1); when it cannot derive it, each nestmate
        // is its own host and the private call fails its access check. The control's host derives.
        nestHostPlant(out, base, "nest-host", "kotlin/Host6d is a 55.0 class (F7's control)", h -> { });
        nestHostPlant(out, base, "nest-host-version", "kotlin/Host6d is a 66.0 class file (F7)", h -> h.version = Opcodes.V22);
        nestHostPlant(out, base, "nest-host-final-super", "kotlin/Host6d extends the final class java.lang.Integer (F7)",
                h -> h.superName = "java/lang/Integer");
        return out;
    }

    /**
     * F7: UInt and UnsignedKt (55.0) name a new class of the jar, kotlin/Host6d, as NestHost, and Host6d (55.0, then changed as
     * given) lists both in NestMembers; uintCompare first calls UInt's new private static cmp6d(II)I and drops it.
     */
    static void nestHostPlant(List<Plant> out, LinkedHashMap<String, byte[]> base, String name, String what,
            java.util.function.Consumer<ClassNode> host) throws IOException {
        LinkedHashMap<String, byte[]> e = new LinkedHashMap<>(base);
        ClassNode h = new ClassNode();
        h.version = Opcodes.V11;
        h.access = Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER;
        h.name = "kotlin/Host6d";
        h.superName = "java/lang/Object";
        h.nestMembers = new ArrayList<>(List.of("kotlin/UInt", "kotlin/UnsignedKt"));
        host.accept(h);
        e.put("kotlin/Host6d.class", bytes(h));
        change(e, "kotlin/UInt", n -> {
            n.version = Opcodes.V11;
            n.nestHostClass = "kotlin/Host6d";
            MethodNode m = new MethodNode(Opcodes.ACC_PRIVATE | Opcodes.ACC_STATIC, "cmp6d", "(II)I", null, null);
            m.instructions.add(new InsnNode(Opcodes.ICONST_0));
            m.instructions.add(new InsnNode(Opcodes.IRETURN));
            n.methods.add(m);
        });
        change(e, "kotlin/UnsignedKt", n -> {
            n.version = Opcodes.V11;
            n.nestHostClass = "kotlin/Host6d";
            prepend(n, "uintCompare(II)I", new InsnNode(Opcodes.ICONST_1), new InsnNode(Opcodes.ICONST_2),
                    new MethodInsnNode(Opcodes.INVOKESTATIC, "kotlin/UInt", "cmp6d", "(II)I", false), new InsnNode(Opcodes.POP));
        });
        out.add(new Plant(name, writeJar(name, e), "uintCompare first calls UInt's new private static cmp6d(II)I; UInt and UnsignedKt "
                + "(55.0) name kotlin/Host6d as NestHost, which lists both in NestMembers, and " + what));
    }

    /** A public 52.0 class with a public static f()I { return 1; } (in G). */
    static ClassNode edgeClass(String name, String sup, int version) {
        ClassNode n = new ClassNode();
        n.version = version;
        n.access = Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER;
        n.name = name;
        n.superName = sup;
        MethodNode m = new MethodNode(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "f", "()I", null, null);
        m.instructions.add(new InsnNode(Opcodes.ICONST_1));
        m.instructions.add(new InsnNode(Opcodes.IRETURN));
        n.methods.add(m);
        return n;
    }

    static MethodNode returning(String name, int access) {
        MethodNode m = new MethodNode(access, name, "()V", null, null);
        m.instructions.add(new InsnNode(Opcodes.RETURN));
        return m;
    }

    static MethodNode unverifiable(String name) {
        MethodNode m = new MethodNode(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, name, "()Ljava/lang/Object;", null, null);
        m.instructions.add(new InsnNode(Opcodes.ICONST_0));
        m.instructions.add(new InsnNode(Opcodes.ARETURN));
        return m;
    }

    /** uintCompare first calls owner.f()I and drops it (stack-neutral: every frame stays right). */
    static void callEdge(Map<String, byte[]> e, String owner) {
        change(e, "kotlin/UnsignedKt", c -> prepend(c, "uintCompare(II)I", new MethodInsnNode(Opcodes.INVOKESTATIC, owner, "f", "()I", false),
                new InsnNode(Opcodes.POP)));
    }

    /** F6: uintCompare first calls kotlin/Foo6d.f()I, a new class of the jar, changed as given. */
    static void edgePlant(List<Plant> out, LinkedHashMap<String, byte[]> base, String name, String what,
            java.util.function.Consumer<LinkedHashMap<String, byte[]>> change) throws IOException {
        LinkedHashMap<String, byte[]> e = new LinkedHashMap<>(base);
        e.put("kotlin/Foo6d.class", bytes(edgeClass("kotlin/Foo6d", "java/lang/Object", Opcodes.V1_8)));
        callEdge(e, "kotlin/Foo6d");
        change.accept(e);
        out.add(new Plant(name, writeJar(name, e), "uintCompare first calls kotlin/Foo6d.f()I, and " + what + " (F6)"));
    }

    /** Round 3, F7: the private call's access check fails when each nestmate is its own nest host (JVMS 5.4.4). */
    static final String NEST_IAE = "java.lang.IllegalAccessError: class kotlin.UnsignedKt tried to access private method "
            + "'int kotlin.UInt.cmp6d(int, int)'";

    /** Round 3, F7: why the pinned JVM cannot derive the nest host (the error HotSpot records for its resolution). */
    static final Map<String, String> NEST_WHY = Map.of("nest-host-version", "java.lang.UnsupportedClassVersionError: kotlin/Host6d",
            "nest-host-final-super", "java.lang.IncompatibleClassChangeError: class kotlin.Host6d cannot inherit from final class");

    /** Round 2: what the pinned JVM throws at uintCompare(1, 2) on each plant of F5, F6 and F7 (null: it returns -1). */
    static final Map<String, String> THROWS = Map.ofEntries(Map.entry("split-package", "java.lang.NoClassDefFoundError: javax/swing/Foo6d"),
            Map.entry("split-java", "java.lang.NoClassDefFoundError: java/lang/Foo6d"),
            Map.entry("java-package", "java.lang.SecurityException: Prohibited package name: java.foo6d"),
            Map.entry("edge-version", "java.lang.UnsupportedClassVersionError: kotlin/Foo6d"),
            Map.entry("edge-sealed", "java.lang.IncompatibleClassChangeError: class kotlin.Foo6d cannot implement sealed interface"),
            Map.entry("edge-final-super", "java.lang.IncompatibleClassChangeError: class kotlin.Foo6d cannot inherit from final class"),
            Map.entry("edge-unexported-super", "java.lang.IllegalAccessError: superclass access check failed: class kotlin.Foo6d"),
            Map.entry("edge-circular", "java.lang.ClassCircularityError: kotlin/"),
            Map.entry("edge-format", "java.lang.ClassFormatError: Method g in class kotlin/Foo6d has illegal modifiers"),
            Map.entry("edge-verify", "java.lang.VerifyError"), Map.entry("root-verify", "java.lang.VerifyError"),
            Map.entry("edge-symbolic", "java.lang.UnsupportedClassVersionError: kotlin/Sub6d"),
            Map.entry("nest-host-version", NEST_IAE), Map.entry("nest-host-final-super", NEST_IAE));


    /**
     * Round 2: a driver whose main calls kotlin.UnsignedKt.uintCompare(1, 2) by its own invokestatic, as a program's call site does
     * (resolution, then initialization and linking at the instruction), and prints the int; a throwable ends the child JVM with
     * "Exception in thread "main" <throwable>" (review6d.Run's method handle lookup links the class before the call and reports a
     * failed link as a missing method).
     */
    static void writeCallDriver() throws IOException {
        ClassWriter w = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        w.visit(Opcodes.V1_8, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "review6d/Call6d", null, "java/lang/Object", null);
        MethodVisitor m = w.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "main", "([Ljava/lang/String;)V", null, null);
        m.visitCode();
        m.visitFieldInsn(Opcodes.GETSTATIC, "java/lang/System", "out", "Ljava/io/PrintStream;");
        m.visitInsn(Opcodes.ICONST_1);
        m.visitInsn(Opcodes.ICONST_2);
        m.visitMethodInsn(Opcodes.INVOKESTATIC, "kotlin/UnsignedKt", "uintCompare", "(II)I", false);
        m.visitMethodInsn(Opcodes.INVOKEVIRTUAL, "java/io/PrintStream", "println", "(I)V", false);
        m.visitInsn(Opcodes.RETURN);
        m.visitMaxs(0, 0);
        m.visitEnd();
        w.visitEnd();
        write(app, "review6d/Call6d", w.toByteArray());
    }

    /** The pinned JVM runs review6d.Call6d with a jar on its application class path: its stdout and stderr. */
    static String call(Path jar) throws Exception {
        Process p = new ProcessBuilder(Path.of(System.getProperty("java.home"), "bin", "java").toString(), "-XX:ActiveProcessorCount=1",
                "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC", "-XX:-UsePerfData", "-Xshare:off", "-cp", app + ":" + jar, "review6d.Call6d")
                .redirectErrorStream(true).start();
        String out = new String(p.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        p.waitFor();
        return out;
    }

    static String first(String s) { return s.lines().filter(x -> !x.isBlank()).findFirst().orElse("(nothing)").replaceAll("(.{0,240}).*", "$1"); }

    /** The pinned JVM runs one method of a jar (review6d.Run in a child JVM): its stdout and stderr. */
    static String run(Path jar, String jvmOption, String... args) throws Exception {
        List<String> cmd = new ArrayList<>(List.of(Path.of(System.getProperty("java.home"), "bin", "java").toString(),
                "-XX:ActiveProcessorCount=1", "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC", "-XX:-UsePerfData", "-Xshare:off"));
        if (jvmOption != null) cmd.add(jvmOption);
        cmd.addAll(List.of("-cp", app + ":" + jar, "review6d.Run"));
        cmd.addAll(List.of(args));
        Process p = new ProcessBuilder(cmd).redirectErrorStream(true).start();
        String out = new String(p.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        p.waitFor();
        return out;
    }

    static String counts(String listing) {
        return prefixed(listing, "reach counts ").stream().findFirst().orElse("");
    }

    static int count(String countsLine, String field) {
        Matcher m = Pattern.compile("\\b" + field + "=(\\d+)").matcher(countsLine);
        return m.find() ? Integer.parseInt(m.group(1)) : -1;
    }

    static void plants() throws Exception {
        writeCallDriver();
        List<MethodId> roots = cliRoots();
        String pinnedListing = branch(pinned, roots);
        String pinnedCounts = counts(pinnedListing);
        for (Plant p : buildPlants()) {
            String label = "plant " + p.name();
            String b = branch(p.jar(), roots);
            Raw6d r = new Raw6d(p.jar());
            String g = raw(r, roots);
            Facts6d.JarFacts jf = Facts6d.jar(p.jar());
            boolean stops = g.startsWith("STOP") || jf.stop() != null;
            if (b.startsWith("STOP") || stops) {
                check(b.startsWith("STOP") && stops, label, p.what() + ": " + (b.startsWith("STOP") && stops ? "both readings stop (branch: "
                        + head(b) + "; reviewer: " + (jf.stop() != null ? jf.stop() : head(g)) + ")" : "branch " + (b.startsWith("STOP")
                        ? head(b) : "renders") + "; reviewer " + (stops ? (jf.stop() != null ? jf.stop() : head(g)) : "renders")));
            } else {
                String bg = gLines(b);
                List<String> jl = prefixed(b, "kotlin-sha256 ", "kotlin-manifest ", "kotlin-package ", "kotlin-versioned ", "kotlin-jar-counts ",
                        "kotlin-duplicate ", "kotlin-wrong-name ");
                check(bg.equals(g) && jl.equals(jf.lines()), label, p.what() + ": the G lines and the jar's facts equal the second reading"
                        + (bg.equals(g) ? "" : ":" + diff(bg, g)) + (jl.equals(jf.lines()) ? "" : ":" + diff(String.join("\n", jl),
                        String.join("\n", jf.lines()))));
            }
            if (!b.startsWith("STOP")) {
                List<String> own = prefixed(b, "reach root ").stream().map(l -> l.substring(11)).toList();
                try {
                    // The census lines (dynamic sites, reflective loaders) are F3's and F4's: here the branch's must hold the
                    // reviewer's by-name ones, and the rest of the walk must be equal.
                    List<String> mine = new Facts6d.Reach(r).render(own), theirs = prefixed(b, "reach ");
                    boolean same = core(theirs).equals(core(mine)) && theirs.containsAll(census(mine));
                    check(same, label, "the branch's reach equals the reviewer's walk from its " + own.size() + " roots" + (same ? ""
                            : ":" + diff(String.join("\n", core(theirs)), String.join("\n", core(mine)))));
                } catch (Raw6d.Stop x) {
                    fail(label, "the reviewer's walk stops where the branch's renders: " + x.getMessage());
                }
            }
            switch (p.name()) {
                case "field-init" -> check(b.contains("\nreach method kotlin/Unit#<clinit>()V\n")
                        && b.contains("\nreach class kotlin/Unit initialized=true\n"), label, "the getstatic initializes kotlin.Unit: its "
                        + "initializer is in the reach");
                case "none" -> {
                    List<String> own = prefixed(b, "reach root ").stream().map(l -> l.substring(11)).toList();
                    List<String> mine = new Facts6d.Reach(r).render(own);
                    check(prefixed(b, "reach ").equals(mine) && counts(b).equals(pinnedCounts)
                            && prefixed(b, "verdict ").equals(prefixed(pinnedListing, "verdict ")), label,
                            "the same reach, counts and verdicts as the pinned jar's, and the reviewer's walk equals the branch's");
                }
                case "versioned-class" -> check(b.contains("\nkotlin-versioned \"META-INF/versions/11/kotlin/UInt.class\" class kotlin/UInt\n")
                        && b.contains(" versioned=2 "), label, "the listing shows the versioned class (versioned=2)");
                case "class-path" -> check(b.contains("\nkotlin-manifest Class-Path present \"other6d.jar\"\n"), label,
                        "the listing shows the manifest's Class-Path");
                case "image-first" -> {
                    String n = row(b, "kotlin/UnsignedKt#uintCompare(II)I");
                    check(n != null && b.contains("\nverdict " + n + " blocked\n") && Pattern.compile("(?m)^method " + n
                            + " java/awt/EventQueue#isDispatchThread\\(\\)Z outside-G ").matcher(b).find(), label,
                            "the listing reads the image's SwingUtilities, whose call of EventQueue.isDispatchThread() is outside G, never "
                            + "the jar's copy: uintCompare's row blocked");
                }
                case "blocked-k" -> {
                    String n = row(b, "kotlin/UInt#constructor-impl(I)I");
                    check(n != null && b.contains("\nverdict " + n + " blocked\n") && b.contains("\nmethod " + n
                            + " kotlin/UInt#constructor-impl(I)I outside-G instruction=1 getstatic java/lang/System.out:Ljava/io/PrintStream;\n"),
                            label, "UInt's row is blocked at instruction 1, the getstatic");
                }
                case "clinit-ldc" -> {
                    String n = row(b, "kotlin/UInt#constructor-impl(I)I");
                    check(n != null && b.contains("\nkotlin-initializer " + n + " kotlin/UInt present=true ldc-string=1 ldc-class=0 invokedynamic=0\n"),
                            label, "UInt's initializer fact counts the string constant");
                    initializerChecks(label, b, r);
                }
                case "loader" -> {
                    check(count(counts(b), "reflective-loaders") == 1 && b.contains("\nreach reflective-loader java/lang/Class#forName"
                            + "(Ljava/lang/String;)Ljava/lang/Class; <- " + INTR + "#" + NPE0 + "\n"), label,
                            "the census counts the Class.forName (control of F4)");
                }
                case "indy" -> check(count(counts(b), "invokedynamic") == 1 && b.contains("\nreach invokedynamic x6d()V <- " + INTR + "#"
                        + NPE0 + "\n"), label, "the census counts the invokedynamic (control of F3)");
                case "loader-subclass" -> {
                    String jvm = run(p.jar(), "-Xlog:class+load=info", INTR.replace('/', '.'), "checkNotNull", "(Ljava/lang/Object;)V", "null");
                    check(jvm.contains("review6d.Marker source:"), label, "the pinned JVM, running checkNotNull(null), loads review6d.Marker "
                            + "through the call (-Xlog:class+load)" + (jvm.contains("review6d.Marker source:") ? "" : ": " + tail(jvm)));
                    Facts6d.Reach mine = new Facts6d.Reach(r);
                    mine.render(textReachRoots());
                    check(!mine.resolvedLoaders.isEmpty(), label, "the reviewer's walk finds the loader by the method the call resolves to: "
                            + mine.resolvedLoaders);
                    check(count(counts(b), "reflective-loaders") >= 1, label, "the census counts the reflective loader (F4): "
                            + counts(b));
                }
                case "condy" -> {
                    String jvm = run(p.jar(), null, INTR.replace('/', '.'), "checkNotNull", "(Ljava/lang/Object;)V", "null");
                    check(jvm.contains("marker2 initialized"), label, "the pinned JVM, running checkNotNull(null), runs the bootstrap, which "
                            + "loads and initializes review6d.Marker2" + (jvm.contains("marker2 initialized") ? "" : ": " + tail(jvm)));
                    Facts6d.Reach mine = new Facts6d.Reach(r);
                    mine.render(textReachRoots());
                    check(!mine.condy.isEmpty(), label, "the reviewer's walk finds the dynamic constant: " + mine.condy);
                    String c = counts(b);
                    boolean shown = count(c, "invokedynamic") > count(pinnedCounts, "invokedynamic")
                            || count(c, "reflective-loaders") > count(pinnedCounts, "reflective-loaders")
                            || Pattern.compile("\\b\\w*(dynamic|condy)\\w*=[1-9]").matcher(c.replace("invokedynamic=", "")).find();
                    check(shown, label, "the census shows the dynamic site or what its bootstrap loads (F3): " + c);
                }
                case "nest52", "nest55", "nest52-unparsed" -> {
                    String jvm = run(p.jar(), null, "kotlin.UnsignedKt", "uintCompare", "(II)I", "1", "2");
                    boolean v52 = p.name().startsWith("nest52");
                    String n = b.startsWith("STOP") ? null : row(b, "kotlin/UnsignedKt#uintCompare(II)I");
                    boolean admitted = n != null && b.contains("\nverdict " + n + " admitted\n");
                    if (v52) {
                        check(jvm.contains("threw java.lang.IllegalAccessError"), label, "the pinned JVM throws IllegalAccessError at "
                                + "uintCompare's call (it ignores nest attributes below 55.0): " + tail(jvm));
                        check(!admitted, label, "the listing does not admit uintCompare's row, which the JVM ends in an Error (F2): "
                                + (b.startsWith("STOP") ? head(b) : "verdict " + (admitted ? "admitted" : "blocked")));
                    } else {
                        check(jvm.contains("returned -1"), label, "the pinned JVM runs uintCompare(1, 2) to -1 at 55.0: " + tail(jvm));
                        check(admitted, label, "both readings admit uintCompare's row at 55.0");
                    }
                }
                case "nest-host" -> {
                    String jvm = call(p.jar());
                    String n = b.startsWith("STOP") ? null : row(b, "kotlin/UnsignedKt#uintCompare(II)I");
                    check(jvm.lines().anyMatch(l -> l.equals("-1")), label, "the pinned JVM derives kotlin/Host6d, UInt and UnsignedKt "
                            + "are nestmates, and uintCompare(1, 2) runs to -1 (review6d.Call6d's invokestatic): " + first(jvm));
                    check(n != null && b.contains("\nverdict " + n + " admitted\n") && b.contains("\nmethod " + n + " kotlin/UInt#cmp6d(II)I in-G\n"),
                            label, "the listing admits uintCompare's row with UInt's private cmp6d(II)I in its closure (F7's control)");
                }
                case "jar-package" -> {
                    String jvm = call(p.jar());
                    String n = b.startsWith("STOP") ? null : row(b, "kotlin/UnsignedKt#uintCompare(II)I");
                    check(jvm.lines().anyMatch(l -> l.equals("-1")), label, "the pinned JVM defines kotlin/Foo6d from the jar and runs "
                            + "uintCompare(1, 2) to -1 (review6d.Call6d's invokestatic): " + first(jvm));
                    check(n != null && b.contains("\nverdict " + n + " admitted\n") && b.contains("\nmethod " + n + " kotlin/Foo6d#f()I in-G\n"),
                            label, "the listing admits uintCompare's row with kotlin/Foo6d#f()I in its closure (F5's control)");
                }
                default -> {
                    String want = THROWS.get(p.name());
                    if (want == null) break;
                    String finding = p.name().startsWith("nest-host") ? "F7"
                            : p.name().startsWith("edge-") || p.name().equals("root-verify") ? "F6" : "F5";
                    String jvm = call(p.jar());
                    check(jvm.contains("Exception in thread \"main\" " + want), label, "the pinned JVM, running review6d.Call6d's "
                            + "invokestatic of uintCompare(1, 2), throws " + want + ": " + first(jvm));
                    if (finding.equals("F7")) {
                        // HotSpot appends the failed resolution of each nestmate's host to the access error (JVMS 5.4.4).
                        String why = NEST_WHY.get(p.name());
                        boolean both = jvm.contains("Nest host resolution of kotlin.UnsignedKt with host kotlin/Host6d failed: " + why)
                                && jvm.contains("Nest host resolution of kotlin.UInt with host kotlin/Host6d failed: " + why);
                        int at = jvm.indexOf("(Nest host");
                        check(both, label, "the pinned JVM cannot derive kotlin/Host6d (" + why + "), so UnsignedKt and UInt are "
                                + "each their own nest host: " + (at < 0 ? first(jvm) : jvm.substring(at).lines().findFirst().orElse("")
                                .replaceAll("(.{0,200}).*", "$1")));
                    }
                    String n = b.startsWith("STOP") ? null : row(b, "kotlin/UnsignedKt#uintCompare(II)I");
                    boolean admitted = n != null && b.contains("\nverdict " + n + " admitted\n");
                    check(!admitted, label, "the listing does not admit uintCompare's row, which the pinned JVM ends in "
                            + want.replaceAll(":.*", "") + " (" + finding + "): " + (b.startsWith("STOP") ? head(b) : "verdict "
                            + (admitted ? "admitted" : "blocked")));
                }
            }
        }
    }

    /** A reach's lines without its census (the invokedynamic and reflective-loader lines and counts). */
    static List<String> core(List<String> reach) {
        return reach.stream().filter(l -> !l.startsWith("reach invokedynamic ") && !l.startsWith("reach reflective-loader "))
                .map(l -> l.startsWith("reach counts ") ? l.replaceAll(" invokedynamic=\\d+| reflective-loaders=\\d+", "") : l).toList();
    }

    static List<String> census(List<String> reach) {
        return reach.stream().filter(l -> l.startsWith("reach invokedynamic ") || l.startsWith("reach reflective-loader ")).toList();
    }

    static String head(String s) { return s.lines().findFirst().orElse("").replaceAll("(.{0,200}).*", "$1"); }
    static String tail(String s) { List<String> l = s.lines().filter(x -> !x.isBlank()).toList(); return l.isEmpty() ? "(nothing)" : l.get(l.size() - 1); }

    // ---- --deep: every static method of the jar ------------------------------------------------------------------------------

    static void deep() throws Exception {
        Raw6d r = new Raw6d(pinned);
        List<String> statics = r.jarStatics();
        int batches = 0, equal = 0, stops = 0;
        JdkImage image = JdkImage.withKotlin(pinned);
        Raw6d mine = new Raw6d(pinned);
        for (int from = 0; from < statics.size(); from += 63) {
            List<String> batch = statics.subList(from, Math.min(statics.size(), from + 63));
            batches++;
            String a = render(image, batch), b = raw(mine, batch.stream().map(Probe6d::id).toList());
            String ag = a.startsWith("STOP") ? a : masked(gLines(a));
            if (ag.startsWith("STOP") && b.startsWith("STOP")) {
                for (String one : batch) {
                    String a1 = render(image, List.of(one)), b1 = raw(mine, List.of(id(one)));
                    String a1g = a1.startsWith("STOP") ? a1 : masked(gLines(a1));
                    if (a1g.startsWith("STOP")) stops++;
                    if (a1g.startsWith("STOP") != b1.startsWith("STOP") || !a1g.startsWith("STOP") && !a1g.equals(b1)) {
                        fail("deep", one + ": branch " + head(a1g) + "; reviewer " + head(b1));
                    }
                }
            } else if (ag.equals(b)) {
                equal++;
            } else {
                fail("deep", "batch at " + from + ": " + (ag.startsWith("STOP") || b.startsWith("STOP") ? "branch " + head(ag) + "; reviewer "
                        + head(b) : diff(ag, b)));
            }
        }
        ok("deep", "the jar's " + statics.size() + " static methods in " + batches + " batches: " + equal + " equal, " + stops
                + " roots stop in both");
        System.out.println("note deep: the branch's root flags carry ASM's ACC_DEPRECATED (0x20000) above the class file's 16 bits on "
                + pseudo + " root line(s) (review/M5-T2d's note N1); compared on the 16 bits here, exactly for the K rows above");
    }

    private static int pseudo;

    /** The branch's root lines with their flags cut to the class file's u2 (review/M5-T2d's note N1). */
    static String masked(String listing) {
        StringBuilder out = new StringBuilder();
        Matcher m = Pattern.compile("(?m)^(root \\d+ \\S+ class-flags=)0x([0-9a-f]+)( method-flags=)0x([0-9a-f]+)$").matcher(listing);
        while (m.find()) {
            int c = Integer.parseInt(m.group(2), 16), f = Integer.parseInt(m.group(4), 16);
            if (c > 0xffff || f > 0xffff) pseudo++;
            m.appendReplacement(out, Matcher.quoteReplacement(m.group(1) + String.format("0x%04x", c & 0xffff) + m.group(3)
                    + String.format("0x%04x", f & 0xffff)));
        }
        m.appendTail(out);
        return out.toString();
    }

    /** One render with a shared image (its caches only read class files). */
    static String render(JdkImage image, List<String> roots) {
        try {
            return new String(new ClosureListing(image).render(roots.stream().map(Probe6d::id).toList()), StandardCharsets.UTF_8);
        } catch (IOException | RuntimeException e) {
            return "STOP " + e;
        }
    }
}
