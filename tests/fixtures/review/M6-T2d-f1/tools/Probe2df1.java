package achates.jdkclosure;

import achates.lift.ClassPath;
import achates.lift.LibraryExceptions;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Collectors;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import java.util.zip.ZipOutputStream;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Handle;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldNode;
import org.objectweb.asm.tree.IincInsnNode;
import org.objectweb.asm.tree.LdcInsnNode;
import org.objectweb.asm.tree.MethodInsnNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.VarInsnNode;

/**
 * Reviewer's probe for M6-T2d-f1 (README.md): the listing's trusted roots against docs/ir-spec.md 2.6.1's KS4 sentence and the
 * lifter's function, and N9 (7.2: the render stops when a root uses an argument whose declared type is not a final class other than
 * by a null test). It calls the branch's package-private API from the CLI's install (LibraryRoots, ModelRoots, KotlinReach,
 * ClosureListing, JdkImage) over the running JDK's jrt:/ and the install's kotlin-stdlib jar, and over planted copies of that jar.
 * The reviewer's second reading of the sentence (Sentence below) is written from the texts: 2.6.1's KS4, L35's trivial constructors
 * and clean chain, 2.6's name rule, and KU3's rule for where the pinned JVM's application loader reads a name from.
 *
 * <p>Usage: Probe2df1 &lt;work dir&gt; &lt;docs/ir-spec.md&gt; &lt;pinned kotlin-stdlib jar&gt; &lt;docs/jdk-model-closure.txt&gt;
 * &lt;tools class dir&gt;. Sections 6 and 7 also run the CLI's own {@code jdk-closure} (achates.cli.Main from the install beside the
 * pinned jar, versions.toml from the repo) in child JVMs. Prints "ok …" and "FAIL …" lines, then the counts; exit 0 when no check fails.
 */
public final class Probe2df1 {
    static int oks, fails;
    static Path work, toolsDir, pinnedJar, root, shadowJar;
    static JdkImage base;
    static LinkedHashMap<String, byte[]> pinnedEntries;

    static void check(boolean good, String label, String what) {
        if (good) oks++; else fails++;
        System.out.println((good ? "ok " : "FAIL ") + label + ": " + what);
    }

    static final Set<String> PREDEFINED = Set.of("java/lang/Throwable", "java/lang/Exception", "java/lang/RuntimeException",
            "java/lang/NullPointerException", "java/lang/ArithmeticException", "java/lang/IndexOutOfBoundsException",
            "java/lang/ArrayIndexOutOfBoundsException", "java/lang/NegativeArraySizeException", "java/lang/ArrayStoreException",
            "java/lang/IllegalArgumentException", "java/lang/IllegalStateException", "java/lang/UnsupportedOperationException");
    static final List<String> L35 = List.of("()V", "(Ljava/lang/String;)V");
    /** The packages of the boot layer of a JVM whose main class is on the class path (this probe's, the CLI's, the program's). */
    static final Set<String> BOOT_PACKAGES = ModuleLayer.boot().modules().stream().flatMap(m -> m.getPackages().stream())
            .collect(Collectors.toUnmodifiableSet());
    static final String INTR = "kotlin/jvm/internal/Intrinsics";

    public static void main(String[] args) throws Exception {
        work = Path.of(args[0]);
        Path irSpec = Path.of(args[1]);
        pinnedJar = Path.of(args[2]);
        Path listing = Path.of(args[3]);
        toolsDir = Path.of(args[4]);
        root = irSpec.toAbsolutePath().getParent().getParent();
        base = new JdkImage();
        pinnedEntries = entries(pinnedJar);
        pinned(irSpec, listing);
        roots();
        shadow();
        n9Forms();
        n9L29();
        rendererBootLayer();
        layerReaders();
        rendererLink();
        launcherManifest();
        linkChild();
        System.out.println("checks " + oks + " ok, " + fails + " FAIL");
        System.exit(fails == 0 ? 0 : 1);
    }

    // ---- 1. the pinned jar ------------------------------------------------------------------------------------------------

    static void pinned(Path irSpec, Path listingFile) throws Exception {
        String label = "1 pinned";
        String spec = Files.readString(irSpec, StandardCharsets.UTF_8);
        // KS4's measured output as 2.6.1 words it ("On the pinned library this models five classes: `kotlin.…`, …").
        int k = spec.indexOf("**Kotlin library exceptions (KS4).**"), e = spec.indexOf("On the pinned library this models ", Math.max(k, 0));
        String ks4Text = k < 0 || e < 0 ? "" : spec.substring(e, spec.indexOf(". ", e) + 1);
        TreeSet<String> textClasses = new TreeSet<>();
        Matcher c = Pattern.compile("`(kotlin\\.[A-Za-z0-9_.]+)`").matcher(ks4Text);
        while (c.find()) textClasses.add(c.group(1).replace('.', '/'));
        // L29's four signatures, between "**L29. " and "**L30. ".
        int a = spec.indexOf("**L29. "), b = spec.indexOf("**L30. ");
        String l29Text = a < 0 || b < 0 ? "" : spec.substring(a, b);
        Matcher m = Pattern.compile("(?:kotlin/jvm/internal/)?Intrinsics\\.(checkNotNull\\w*)(\\(L[^)`]*\\)V)").matcher(l29Text);
        TreeSet<String> l29 = new TreeSet<>();
        while (m.find()) l29.add(INTR + "#" + m.group(1) + m.group(2));
        check(textClasses.size() == 5 && ks4Text.contains("five classes") && l29.size() == 4, label,
                "the texts name KS4's five classes at the pin and L29's four signatures: " + textClasses + " " + l29);

        JdkImage image = JdkImage.withKotlin(pinnedJar, base);
        Map<String, ClassNode> jar = image.kotlin().classes;
        TreeSet<String> textCtors = new TreeSet<>();
        for (String cls : textClasses) for (MethodNode mn : jar.get(cls).methods) {
            if (mn.name.equals("<init>") && L35.contains(mn.desc)) textCtors.add(cls + "#<init>" + mn.desc);
        }
        List<String> listingCtors = strs(LibraryRoots.constructors(image));
        check(textCtors.size() == 9 && listingCtors.equals(List.copyOf(textCtors)), label,
                "the listing's KS4 constructors are those of L35's two descriptors that the text's five classes declare (9): " + listingCtors);

        // The lifter's function on the lifter's own index of the pinned jar alone (a platform element by its bytes), every class.
        ClassPath lifters = ClassPath.of(List.of(pinnedJar));
        TreeSet<String> byIndex = new TreeSet<>();
        for (String name : jar.keySet()) if (LibraryExceptions.modeled(lifters, name.replace('/', '.'))) byIndex.add(name);
        TreeSet<String> listingOwners = new TreeSet<>(LibraryRoots.constructors(image).stream().map(MethodId::owner).toList());
        check(byIndex.equals(textClasses) && listingOwners.equals(byIndex), label,
                "the function on the lifter's own index of the pinned jar (994 classes asked) models the text's five classes, the "
                        + "listing's root owners: " + byIndex);

        // The reviewer's reading of the sentence, from the texts, over every class of the jar.
        Sentence s = new Sentence(jar);
        check(s.modeled().equals(textClasses) && s.roots().equals(textCtors), label,
                "the reviewer's reading of KS4's sentence models the same five classes and nine constructors on the pinned jar");

        List<String> reach = strs(ModelRoots.reach(image));
        TreeSet<String> want = new TreeSet<>(strs(ModelRoots.kotlin()));
        want.addAll(l29);
        want.addAll(textCtors);
        check(reach.equals(List.copyOf(want)) && reach.size() == 20, label,
                "ModelRoots.reach(image) is KU1's seven K rows, the text's four L29 signatures and the nine constructors: " + reach.size());

        List<String> committed = Files.readAllLines(listingFile, StandardCharsets.UTF_8).stream().filter(l -> l.startsWith("reach ")).toList();
        List<String> fresh = List.copyOf(new KotlinReach(image).render(ModelRoots.reach(image)));
        check(fresh.equals(committed), label, "the fresh reach lines equal docs/jdk-model-closure.txt's (" + committed.size() + " lines)");

        // N9 at the pin by the reviewer's reading: the open arguments of the twenty roots and how each root uses them.
        TreeMap<String, String> open = new TreeMap<>();
        TreeSet<String> referenceTypes = new TreeSet<>();
        for (MethodId root : ModelRoots.reach(image)) {
            MethodNode mn = jar.get(root.owner()).methods.stream().filter(x -> (x.name + x.desc).equals(root.signature())).findFirst().orElseThrow();
            for (Map.Entry<Integer, String> arg : openSlots(jar, root.owner(), mn).entrySet()) {
                open.put(root + " slot " + arg.getKey(), uses(mn, arg.getKey()));
            }
            for (Type t : Type.getArgumentTypes(mn.desc)) if (t.getSort() == Type.OBJECT || t.getSort() == Type.ARRAY) referenceTypes.add(t.getDescriptor());
        }
        boolean l29Only = open.size() == 4 && open.keySet().stream().allMatch(x -> x.startsWith(INTR + "#checkNotNull") && x.endsWith(" slot 0"))
                && open.values().stream().allMatch(v -> v.equals("aload ifnonnull"));
        check(l29Only && referenceTypes.equals(Set.of("Ljava/lang/Object;", "Ljava/lang/String;")), label,
                "at the pin the only open arguments are L29's first arguments, each used as aload_0; ifnonnull, and every other reference "
                        + "argument of a root is a String: " + open + " " + referenceTypes);
    }

    /** Slot to description: a root's arguments whose declared type is no final class (and a non-constructor's receiver). */
    static Map<Integer, String> openSlots(Map<String, ClassNode> jar, String owner, MethodNode mn) {
        Map<Integer, String> open = new TreeMap<>();
        int slot = 0;
        if ((mn.access & Opcodes.ACC_STATIC) == 0) {
            if (!mn.name.equals("<init>") && !finalClass(jar, owner)) open.put(0, "receiver");
            slot = 1;
        }
        for (Type t : Type.getArgumentTypes(mn.desc)) {
            if (t.getSort() == Type.ARRAY || t.getSort() == Type.OBJECT && !finalClass(jar, t.getInternalName())) open.put(slot, t.getDescriptor());
            slot += t.getSize();
        }
        return open;
    }

    static boolean finalClass(Map<String, ClassNode> jar, String internal) {
        if ("jar".equals(Sentence.source(jar, internal))) return (jar.get(internal).access & Opcodes.ACC_FINAL) != 0;
        try {
            return java.lang.reflect.Modifier.isFinal(Class.forName(internal.replace('/', '.'), false, ClassLoader.getPlatformClassLoader()).getModifiers());
        } catch (ClassNotFoundException e) {
            return false;
        }
    }

    /** The instructions that touch a slot, each as "aload <next opcode>" or its opcode name, space-joined. */
    static String uses(MethodNode mn, int slot) {
        List<String> out = new ArrayList<>();
        for (AbstractInsnNode n = mn.instructions.getFirst(); n != null; n = n.getNext()) {
            if (n instanceof VarInsnNode v && (v.var == slot || v.var == slot - 1 && Set.of(Opcodes.LLOAD, Opcodes.DLOAD, Opcodes.LSTORE, Opcodes.DSTORE).contains(v.getOpcode()))) {
                if (v.getOpcode() == Opcodes.ALOAD) {
                    AbstractInsnNode next = n.getNext();
                    while (next != null && next.getOpcode() < 0) next = next.getNext();
                    out.add("aload " + (next == null ? "end" : next.getOpcode() == Opcodes.IFNULL ? "ifnull" : next.getOpcode() == Opcodes.IFNONNULL ? "ifnonnull" : "op" + next.getOpcode()));
                } else out.add("op" + v.getOpcode());
            } else if (n instanceof IincInsnNode i && i.var == slot) out.add("iinc");
        }
        return String.join(" ", out);
    }

    // ---- 2. planted copies: KS4's constructors ----------------------------------------------------------------------------

    static void roots() throws Exception {
        String label = "2 roots";
        Map<String, byte[]> plant = new LinkedHashMap<>(pinnedEntries);
        TreeSet<String> wantNew = new TreeSet<>();
        // Modeled by the sentence.
        ClassNode sixth = cls("kotlin/review/SixthException", "java/lang/IllegalStateException", Opcodes.ACC_PUBLIC);
        ctor(sixth, Opcodes.ACC_PUBLIC, "()V", "()V");
        ctor(sixth, Opcodes.ACC_PUBLIC, "(Ljava/lang/String;)V", "(Ljava/lang/String;)V");
        put(plant, sixth);
        wantNew.addAll(List.of("kotlin/review/SixthException#<init>()V", "kotlin/review/SixthException#<init>(Ljava/lang/String;)V"));
        ClassNode ldc = cls("kotlin/review/LdcException", "java/lang/RuntimeException", Opcodes.ACC_PUBLIC);
        ctor(ldc, Opcodes.ACC_PUBLIC, "()V", "ldc");
        put(plant, ldc);
        wantNew.add("kotlin/review/LdcException#<init>()V");
        ClassNode abs = cls("kotlin/review/AbstractException", "java/lang/RuntimeException", Opcodes.ACC_PUBLIC | Opcodes.ACC_ABSTRACT);
        ctor(abs, Opcodes.ACC_PROTECTED, "()V", "()V");
        put(plant, abs);
        ClassNode con = cls("kotlin/review/ConcreteException", "kotlin/review/AbstractException", Opcodes.ACC_PUBLIC);
        ctor(con, Opcodes.ACC_PUBLIC, "()V", "()V");
        put(plant, con);
        wantNew.addAll(List.of("kotlin/review/AbstractException#<init>()V", "kotlin/review/ConcreteException#<init>()V"));
        ClassNode priv = cls("kotlin/review/PrivateCtorException", "java/lang/RuntimeException", Opcodes.ACC_PUBLIC);
        ctor(priv, Opcodes.ACC_PRIVATE, "()V", "()V");
        put(plant, priv);
        wantNew.add("kotlin/review/PrivateCtorException#<init>()V");
        ClassNode inner = cls("kotlin/review/Outer$InnerException", "java/lang/RuntimeException", Opcodes.ACC_PUBLIC);
        ctor(inner, Opcodes.ACC_PUBLIC, "(Ljava/lang/String;)V", "(Ljava/lang/String;)V");
        put(plant, inner);
        wantNew.add("kotlin/review/Outer$InnerException#<init>(Ljava/lang/String;)V");
        ClassNode other = cls("kotlin/review/OtherDescriptorException", "java/lang/RuntimeException", Opcodes.ACC_PUBLIC);
        ctor(other, Opcodes.ACC_PUBLIC, "()V", "()V");
        MethodVisitor ov = other.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "(Ljava/lang/String;Ljava/lang/Throwable;)V", null, null);
        ov.visitCode();
        ov.visitVarInsn(Opcodes.ALOAD, 0);
        ov.visitVarInsn(Opcodes.ALOAD, 1);
        ov.visitVarInsn(Opcodes.ALOAD, 2);
        ov.visitMethodInsn(Opcodes.INVOKESPECIAL, "java/lang/RuntimeException", "<init>", "(Ljava/lang/String;Ljava/lang/Throwable;)V", false);
        ov.visitInsn(Opcodes.RETURN);
        ov.visitMaxs(0, 0);
        ov.visitEnd();
        put(plant, other);
        wantNew.add("kotlin/review/OtherDescriptorException#<init>()V");
        ClassNode sub = cls("kotlin/review/SubOfKotlinNullPointerException", "kotlin/KotlinNullPointerException", Opcodes.ACC_PUBLIC);
        ctor(sub, Opcodes.ACC_PUBLIC, "()V", "()V");
        put(plant, sub);
        wantNew.add("kotlin/review/SubOfKotlinNullPointerException#<init>()V");
        ClassNode hiddenBase = cls("kotlin/review/a/HiddenBaseException", "java/lang/RuntimeException", 0);
        ctor(hiddenBase, Opcodes.ACC_PUBLIC, "()V", "()V");
        put(plant, hiddenBase);
        wantNew.add("kotlin/review/a/HiddenBaseException#<init>()V");
        ClassNode clinit = cls("kotlin/review/InitializerException", "java/lang/RuntimeException", Opcodes.ACC_PUBLIC);
        ctor(clinit, Opcodes.ACC_PUBLIC, "()V", "()V");
        forNameInitializer(clinit, "review: kotlin.review.InitializerException <clinit> ran");
        put(plant, clinit);
        wantNew.add("kotlin/review/InitializerException#<init>()V");
        // Not modeled by the sentence.
        ClassNode error = cls("kotlin/review/ErrorSubException", "java/lang/AssertionError", Opcodes.ACC_PUBLIC);
        ctor(error, Opcodes.ACC_PUBLIC, "()V", "()V");
        put(plant, error);
        ClassNode dirty = cls("kotlin/review/DirtyException", "java/lang/RuntimeException", Opcodes.ACC_PUBLIC);
        ctor(dirty, Opcodes.ACC_PUBLIC, "()V", "()V");
        MethodVisitor fv = dirty.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_SYNCHRONIZED, "fillInStackTrace", "()Ljava/lang/Throwable;", null, null);
        fv.visitCode();
        fv.visitVarInsn(Opcodes.ALOAD, 0);
        fv.visitInsn(Opcodes.ARETURN);
        fv.visitMaxs(0, 0);
        fv.visitEnd();
        put(plant, dirty);
        ClassNode dirtySub = cls("kotlin/review/DirtySubException", "kotlin/review/DirtyException", Opcodes.ACC_PUBLIC);
        ctor(dirtySub, Opcodes.ACC_PUBLIC, "()V", "()V");
        put(plant, dirtySub);
        ClassNode hiddenSub = cls("kotlin/review/b/HiddenSubException", "kotlin/review/a/HiddenBaseException", Opcodes.ACC_PUBLIC);
        ctor(hiddenSub, Opcodes.ACC_PUBLIC, "()V", "()V");
        put(plant, hiddenSub);
        ClassNode tryCatch = cls("kotlin/review/TryCatchException", "java/lang/RuntimeException", Opcodes.ACC_PUBLIC);
        MethodVisitor tv = tryCatch.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "()V", null, null);
        Label t0 = new Label(), t1 = new Label(), th = new Label();
        tv.visitCode();
        tv.visitTryCatchBlock(t0, t1, th, "java/lang/Throwable");
        tv.visitVarInsn(Opcodes.ALOAD, 0);
        tv.visitMethodInsn(Opcodes.INVOKESPECIAL, "java/lang/RuntimeException", "<init>", "()V", false);
        tv.visitLabel(t0);
        tv.visitInsn(Opcodes.RETURN);
        tv.visitLabel(t1);
        tv.visitLabel(th);
        tv.visitInsn(Opcodes.ATHROW);
        tv.visitMaxs(0, 0);
        tv.visitEnd();
        put(plant, tryCatch);
        ClassNode nonAscii = cls("kotlin/review/NonAsciiÜException", "java/lang/RuntimeException", Opcodes.ACC_PUBLIC);
        ctor(nonAscii, Opcodes.ACC_PUBLIC, "()V", "()V");
        put(plant, nonAscii);
        ClassNode meta = cls("META-INF/review/MetaException", "java/lang/RuntimeException", Opcodes.ACC_PUBLIC);
        ctor(meta, Opcodes.ACC_PUBLIC, "()V", "()V");
        put(plant, meta);
        // A name of a boot-layer module's class (java.desktop): the application loader asks that module, never the jar.
        ClassNode swing = cls("javax/swing/JButton", "java/lang/RuntimeException", Opcodes.ACC_PUBLIC);
        ctor(swing, Opcodes.ACC_PUBLIC, "()V", "()V");
        put(plant, swing);
        // The observation O1: two instance fields of one name (the IR cannot write the record; 2.6.1's sentence does not ask it).
        ClassNode twoFields = cls("kotlin/review/TwoFieldsException", "java/lang/RuntimeException", Opcodes.ACC_PUBLIC);
        ctor(twoFields, Opcodes.ACC_PUBLIC, "()V", "()V");
        twoFields.fields.add(new FieldNode(Opcodes.ACC_PRIVATE, "a", "I", null, null));
        twoFields.fields.add(new FieldNode(Opcodes.ACC_PRIVATE, "a", "J", null, null));
        put(plant, twoFields);

        Path jarPath = writeJar("roots", plant);
        verified(label, plant, List.of("kotlin/review/SixthException", "kotlin/review/LdcException", "kotlin/review/ConcreteException",
                "kotlin/review/Outer$InnerException", "kotlin/review/OtherDescriptorException", "kotlin/review/SubOfKotlinNullPointerException",
                "kotlin/review/a/HiddenBaseException", "kotlin/review/ErrorSubException", "kotlin/review/DirtySubException",
                "kotlin/review/TryCatchException", "kotlin/review/TwoFieldsException", "kotlin/review/PrivateCtorException"));
        JdkImage image = JdkImage.withKotlin(jarPath, base);
        Map<String, ClassNode> jar = image.kotlin().classes;
        Sentence s = new Sentence(jar);
        TreeSet<String> sentence = s.roots();
        TreeSet<String> listing = new TreeSet<>(strs(LibraryRoots.constructors(image)));
        TreeSet<String> pinnedNine = new TreeSet<>(strs(LibraryRoots.constructors(JdkImage.withKotlin(pinnedJar, base))));
        TreeSet<String> want = new TreeSet<>(pinnedNine);
        want.addAll(wantNew);
        check(listing.equals(want), label, "on a planted copy the listing's KS4 roots are the nine and the " + wantNew.size()
                + " constructors the sentence models (a sixth class, an ldc constructor, an abstract class and its subclass, a private "
                + "constructor, a $ name, a third descriptor beside a trivial ()V, a subclass of a pinned modeled class, a package-private "
                + "class, an initializer) and none of the others" + diffNote(listing, want));
        TreeSet<String> sentenceLessO1 = new TreeSet<>(sentence);
        sentenceLessO1.remove("kotlin/review/TwoFieldsException#<init>()V");
        check(sentenceLessO1.equals(listing) && sentence.contains("kotlin/review/TwoFieldsException#<init>()V") && !listing.contains("kotlin/review/TwoFieldsException#<init>()V"),
                label, "the reviewer's reading of the sentence gives the same roots but one: the observation O1's class with two instance "
                        + "fields named a, which the sentence models and the lifter's function (canWrite) does not" + diffNote(listing, sentence));
        // The listing's view is the lifter's function on the jar alone: ask it directly for every planted class.
        ClassPath alone = jarAlone(plant);
        TreeSet<String> function = new TreeSet<>();
        for (String name : jar.keySet()) {
            if (name.startsWith("kotlin/review/") || name.startsWith("META-INF/") || name.startsWith("javax/")) {
                if (LibraryExceptions.modeled(alone, name.replace('/', '.'))) function.add(name);
            }
        }
        TreeSet<String> listingOwners = new TreeSet<>();
        listing.forEach(r -> { if (r.startsWith("kotlin/review/")) listingOwners.add(r.substring(0, r.indexOf('#'))); });
        check(function.equals(listingOwners), label, "the lifter's function on the jar's bytes alone models exactly the planted classes "
                + "whose constructors the listing roots: " + function);
        // The census follows a root's initializer: the planted <clinit>'s Class.forName is a reflective loader.
        List<String> reach = List.copyOf(new KotlinReach(image).render(ModelRoots.reach(image)));
        check(reach.contains("reach reflective-loader java/lang/Class#forName(Ljava/lang/String;)Ljava/lang/Class; <- kotlin/review/InitializerException#<clinit>()V")
                && reach.stream().anyMatch(l -> l.startsWith("reach counts roots=" + (20 + wantNew.size()) + " ")), label,
                "the reach of the planted roots counts the initializer's Class.forName as a reflective loader, " + (20 + wantNew.size()) + " roots: "
                        + reach.stream().filter(l -> l.startsWith("reach counts")).findFirst().orElse("(no counts)"));

        // Names the pinned JVM's application loader never reads from the jar, held by no image class: the render stops or roots none.
        for (String[] form : new String[][]{{"javax/swing/ReviewAbsentException", "a boot-layer package (java.desktop)"},
                {"java/lang/ReviewAbsentException", "java/"}, {"ReviewDefaultPackageException", "the unnamed package (the listing cannot read it)"}}) {
            Map<String, byte[]> p = new LinkedHashMap<>(pinnedEntries);
            ClassNode n = cls(form[0], "java/lang/RuntimeException", Opcodes.ACC_PUBLIC);
            ctor(n, Opcodes.ACC_PUBLIC, "()V", "()V");
            put(p, n);
            String outcome;
            try {
                List<String> r = strs(LibraryRoots.constructors(JdkImage.withKotlin(writeJar("absent-" + form[0].replace('/', '-'), p), base)));
                outcome = r.contains(form[0] + "#<init>()V") ? "rooted" : r.equals(List.copyOf(pinnedNine)) ? "none" : "other " + r;
            } catch (IOException x) {
                outcome = "stop";
            }
            check(outcome.equals("stop") || outcome.equals("none") || form[0].indexOf('/') < 0 && outcome.equals("rooted"), label,
                    "a modeled-looking class in " + form[1] + " (" + form[0] + "): the render stops or roots it soundly: " + outcome);
        }
    }

    // ---- 3. a name that an image module outside the boot layer holds (F1) ---------------------------------------------------

    static void shadow() throws Exception {
        String label = "3 F1";
        // sun.tools.jps is a package of jdk.jcmd, which is in the image and not in the boot layer of a class-path application.
        check(!BOOT_PACKAGES.contains("sun.tools.jps") && ModuleLayer.boot().findModule("jdk.jcmd").isEmpty()
                        && java.lang.module.ModuleFinder.ofSystem().find("jdk.jcmd").isPresent(), label,
                "jdk.jcmd is a module of the image outside this JVM's boot layer (a class-path application's, as the CLI's and the program's)");
        Map<String, byte[]> plant = new LinkedHashMap<>(pinnedEntries);
        ClassNode jps = cls("sun/tools/jps/Jps", "java/lang/RuntimeException", Opcodes.ACC_PUBLIC);
        ctor(jps, Opcodes.ACC_PUBLIC, "()V", "()V");
        forNameInitializer(jps, "review: the jar's sun.tools.jps.Jps <clinit> ran");
        put(plant, jps);
        ClassNode chain = cls("kotlin/review/ShadowChainException", "sun/tools/jps/Jps", Opcodes.ACC_PUBLIC);
        ctor(chain, Opcodes.ACC_PUBLIC, "()V", "()V");
        put(plant, chain);
        Path jarPath = writeJar("shadow", plant);
        shadowJar = jarPath;
        verified(label, plant, List.of("sun/tools/jps/Jps", "kotlin/review/ShadowChainException"));
        // Control, in a jar of its own: a new name in that package, which the image does not hold, is a jar class.
        Map<String, byte[]> freshPlant = new LinkedHashMap<>(pinnedEntries);
        ClassNode fresh = cls("sun/tools/jps/ReviewFreshException", "java/lang/RuntimeException", Opcodes.ACC_PUBLIC);
        ctor(fresh, Opcodes.ACC_PUBLIC, "()V", "()V");
        put(freshPlant, fresh);
        Path freshJar = writeJar("shadow-fresh", freshPlant);

        ClassPath alone = jarAlone(plant);
        boolean fn = LibraryExceptions.modeled(alone, "sun.tools.jps.Jps") && LibraryExceptions.modeled(alone, "kotlin.review.ShadowChainException")
                && LibraryExceptions.modeled(jarAlone(freshPlant), "sun.tools.jps.ReviewFreshException");
        Sentence s = new Sentence(plant(plant));
        check(fn && s.modeled().containsAll(List.of("sun/tools/jps/Jps", "kotlin/review/ShadowChainException"))
                        && new Sentence(plant(freshPlant)).modeled().contains("sun/tools/jps/ReviewFreshException"),
                label, "the lifter's function on the jar alone and the reviewer's reading of the sentence (KU3: a name outside java/ and the "
                        + "boot layer's packages comes from the jar) both model the jar's sun.tools.jps.Jps, kotlin.review.ShadowChainException "
                        + "and sun.tools.jps.ReviewFreshException");
        String freshRoots;
        try {
            freshRoots = strs(LibraryRoots.constructors(JdkImage.withKotlin(freshJar, base))).toString();
        } catch (IOException x) {
            freshRoots = "STOP " + x.getMessage();
        }
        check(freshRoots.contains("sun/tools/jps/ReviewFreshException#<init>()V"), label,
                "control: a fresh name in sun.tools.jps is a jar class whose constructor the listing roots: " + freshRoots);

        String w = witness(jarPath, "make", "sun.tools.jps.Jps", "kotlin.review.ShadowChainException");
        check(w.contains("review: the jar's sun.tools.jps.Jps <clinit> ran") && w.contains("made sun.tools.jps.Jps from shadow.jar RuntimeException=true")
                        && w.contains("made kotlin.review.ShadowChainException from shadow.jar RuntimeException=true")
                        && w.contains("superclass sun.tools.jps.Jps from shadow.jar"), label,
                "the pinned JVM's application loader defines sun.tools.jps.Jps from the jar (not jdk.jcmd's), runs its <clinit> (Class.forName) "
                        + "and its <init>()V, and ShadowChainException's superclass is that class: " + w.lines().toList());

        JdkImage image = JdkImage.withKotlin(jarPath, base);
        String roots, rendered;
        List<String> lines = List.of();
        try {
            roots = strs(LibraryRoots.constructors(image)).toString();
            lines = List.copyOf(new KotlinReach(image).render(ModelRoots.reach(image)));
            rendered = "rendered";
        } catch (IOException x) {
            roots = "STOP " + x.getMessage();
            rendered = "STOP " + x.getMessage();
        }
        boolean stopped = rendered.startsWith("STOP");
        // F1 (a): the class whose own name jdk.jcmd also holds.
        boolean ownRooted = lines.contains("reach root sun/tools/jps/Jps#<init>()V") && lines.contains("reach method sun/tools/jps/Jps#<init>()V")
                && lines.contains("reach reflective-loader java/lang/Class#forName(Ljava/lang/String;)Ljava/lang/Class; <- sun/tools/jps/Jps#<clinit>()V");
        check(stopped || ownRooted, label, "F1 (a): a modeled jar class whose name an image module outside the boot layer also holds "
                + "(sun.tools.jps.Jps, jdk.jcmd): the reach roots the jar's constructor and counts its initializer, or the render stops; "
                + "the branch: " + (stopped ? rendered : (ownRooted ? "rooted" : "no root, no stop, roots " + roots)));
        // F1 (b): a modeled jar class whose chain passes such a name.
        boolean chainRead = lines.contains("reach method sun/tools/jps/Jps#<init>()V")
                && lines.contains("reach reflective-loader java/lang/Class#forName(Ljava/lang/String;)Ljava/lang/Class; <- sun/tools/jps/Jps#<clinit>()V");
        List<String> about = lines.stream().filter(l -> l.contains("sun/tools/jps/Jps#") || l.startsWith("reach counts")).toList();
        check(stopped || lines.contains("reach root kotlin/review/ShadowChainException#<init>()V") && chainRead, label,
                "F1 (b): the root kotlin/review/ShadowChainException#<init>()V, whose superclass is the jar's sun.tools.jps.Jps: the reach "
                        + "walks the jar's Jps.<init>()V and counts its <clinit>, or the render stops; the branch: "
                        + (stopped ? rendered : about.toString()));
        // The whole render (the CLI's roots) on that jar, as the gate would run it after a change of the pin.
        String whole;
        try {
            whole = new String(new ClosureListing(JdkImage.withKotlin(jarPath, base)).render(cliRoots()), StandardCharsets.UTF_8);
        } catch (IOException x) {
            whole = "STOP " + x.getMessage();
        }
        String counts = whole.lines().filter(l -> l.startsWith("reach counts")).findFirst().orElse(whole.startsWith("STOP") ? whole : "(none)");
        check(whole.startsWith("STOP") || !counts.contains("reflective-loaders=0"), label,
                "F1: the CLI's whole render on that jar stops or counts the reflective loader that a trusted constructor's initializer runs: "
                        + counts);
    }

    // ---- 4. N9 on forms the builder did not plant -------------------------------------------------------------------------

    record Form(String owner, String name, String desc, boolean wantStop, String what) {}

    static void n9Forms() throws Exception {
        String label = "4 N9";
        Map<String, byte[]> plant = new LinkedHashMap<>(pinnedEntries);
        List<Form> forms = new ArrayList<>();
        String N9 = "kotlin/review/N9";
        String OS = "(Ljava/lang/Object;Ljava/lang/String;)V";
        ClassNode n9 = cls(N9, "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL);
        n9.fields.add(new FieldNode(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "sink", "Ljava/lang/Object;", null, null));
        Handle concat = new Handle(Opcodes.H_INVOKESTATIC, "java/lang/invoke/StringConcatFactory", "makeConcatWithConstants",
                "(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite;", false);

        // A null test alone, the shape of L29's four at the pin.
        forms.add(form(n9, "test", OS, false, "aload_0; ifnonnull", mv -> { Label l = new Label(); mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitJumpInsn(Opcodes.IFNONNULL, l); npe(mv); mv.visitLabel(l); mv.visitInsn(Opcodes.RETURN); }));
        forms.add(form(n9, "gotoSkip", OS, true, "aload_0; goto M; M: ifnonnull (the test is not the next instruction)", mv -> {
            Label m = new Label(), l = new Label(); mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitJumpInsn(Opcodes.GOTO, m); mv.visitLabel(m);
            mv.visitJumpInsn(Opcodes.IFNONNULL, l); npe(mv); mv.visitLabel(l); mv.visitInsn(Opcodes.RETURN); }));
        forms.add(form(n9, "labelBetween", OS, false, "aload_0; M: ifnonnull, with another path jumping to M with the String on the stack", mv -> {
            Label m = new Label(), l = new Label(), alt = new Label();
            mv.visitVarInsn(Opcodes.ALOAD, 1); mv.visitJumpInsn(Opcodes.IFNULL, alt);
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitLabel(m); mv.visitJumpInsn(Opcodes.IFNONNULL, l); npe(mv);
            mv.visitLabel(alt); mv.visitVarInsn(Opcodes.ALOAD, 1); mv.visitJumpInsn(Opcodes.GOTO, m);
            mv.visitLabel(l); mv.visitInsn(Opcodes.RETURN); }));
        forms.add(form(n9, "nopBetween", OS, true, "aload_0; nop; ifnonnull", mv -> { Label l = new Label(); mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitInsn(Opcodes.NOP); mv.visitJumpInsn(Opcodes.IFNONNULL, l); npe(mv); mv.visitLabel(l); mv.visitInsn(Opcodes.RETURN); }));
        forms.add(form(n9, "monitor", OS, true, "aload_0; monitorenter; aload_0; monitorexit (synchronized on the caller's object)", mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitInsn(Opcodes.MONITORENTER); mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitInsn(Opcodes.MONITOREXIT); mv.visitInsn(Opcodes.RETURN); }));
        forms.add(form(n9, "concat", OS, true, "aload_0; invokedynamic makeConcatWithConstants (runs the object's toString)", mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitInvokeDynamicInsn("makeConcatWithConstants", "(Ljava/lang/Object;)Ljava/lang/String;", concat, "\u0001");
            mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.RETURN); }));
        forms.add(form(n9, "checkcast", OS, true, "aload_0; checkcast (a bridge's first instruction)", mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitTypeInsn(Opcodes.CHECKCAST, "java/lang/String"); mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.RETURN); }));
        forms.add(form(n9, "instanceOf", OS, true, "aload_0; instanceof", mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitTypeInsn(Opcodes.INSTANCEOF, "java/lang/Runnable"); mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.RETURN); }));
        forms.add(form(n9, "dup", OS, true, "aload_0; dup; ifnonnull (a copy left on the stack)", mv -> {
            Label l = new Label(); mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitInsn(Opcodes.DUP); mv.visitJumpInsn(Opcodes.IFNONNULL, l);
            mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.RETURN); mv.visitLabel(l); mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.RETURN); }));
        forms.add(form(n9, "swap", OS, true, "aload_1; aload_0; swap; pop; ifnonnull", mv -> {
            Label l = new Label(); mv.visitVarInsn(Opcodes.ALOAD, 1); mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitInsn(Opcodes.SWAP); mv.visitInsn(Opcodes.POP);
            mv.visitJumpInsn(Opcodes.IFNONNULL, l); npe(mv); mv.visitLabel(l); mv.visitInsn(Opcodes.RETURN); }));
        forms.add(form(n9, "twoTests", OS, false, "aload_0; ifnull X; aload_0; ifnonnull L", mv -> {
            Label x = new Label(), l = new Label(); mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitJumpInsn(Opcodes.IFNULL, x);
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitJumpInsn(Opcodes.IFNONNULL, l); mv.visitLabel(x); npe(mv); mv.visitLabel(l); mv.visitInsn(Opcodes.RETURN); }));
        forms.add(form(n9, "writeAfter", OS, true, "aload_0; ifnonnull L; L: aconst_null; astore_0", mv -> {
            Label l = new Label(); mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitJumpInsn(Opcodes.IFNONNULL, l); npe(mv); mv.visitLabel(l);
            mv.visitInsn(Opcodes.ACONST_NULL); mv.visitVarInsn(Opcodes.ASTORE, 0); mv.visitInsn(Opcodes.RETURN); }));
        forms.add(form(n9, "returnIt", "(Ljava/lang/Object;)Ljava/lang/Object;", true, "aload_0; areturn", mv -> { mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitInsn(Opcodes.ARETURN); }));
        forms.add(form(n9, "putStatic", OS, true, "aload_0; putstatic", mv -> { mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitFieldInsn(Opcodes.PUTSTATIC, N9, "sink", "Ljava/lang/Object;"); mv.visitInsn(Opcodes.RETURN); }));
        forms.add(form(n9, "throwIt", OS, true, "aload_0; checkcast Throwable; athrow", mv -> { mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitTypeInsn(Opcodes.CHECKCAST, "java/lang/Throwable"); mv.visitInsn(Opcodes.ATHROW); }));
        forms.add(form(n9, "handler", OS, false, "aload_0; ifnonnull inside a try range whose handler stores to slot 2", mv -> {
            Label s0 = new Label(), s1 = new Label(), h = new Label(), l = new Label(); mv.visitTryCatchBlock(s0, s1, h, null);
            mv.visitLabel(s0); mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitJumpInsn(Opcodes.IFNONNULL, l); npe(mv); mv.visitLabel(s1);
            mv.visitLabel(l); mv.visitInsn(Opcodes.RETURN); mv.visitLabel(h); mv.visitVarInsn(Opcodes.ASTORE, 2); mv.visitVarInsn(Opcodes.ALOAD, 2); mv.visitInsn(Opcodes.ATHROW); }));
        forms.add(form(n9, "intArray", "([I)V", true, "a [I argument: aload_0; arraylength", mv -> { mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitInsn(Opcodes.ARRAYLENGTH); mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.RETURN); }));
        forms.add(form(n9, "intArrayTest", "([I)V", false, "a [I argument: aload_0; ifnonnull", mv -> { Label l = new Label(); mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitJumpInsn(Opcodes.IFNONNULL, l); mv.visitLabel(l); mv.visitInsn(Opcodes.RETURN); }));
        // Argument types: an enum with constant bodies (not final), a final enum, a record, a sealed class, an interface.
        ClassNode e = cls("kotlin/review/BodiesEnum", "java/lang/Enum", Opcodes.ACC_PUBLIC | Opcodes.ACC_ENUM | Opcodes.ACC_ABSTRACT);
        put(plant, e);
        ClassNode ef = cls("kotlin/review/FinalEnum", "java/lang/Enum", Opcodes.ACC_PUBLIC | Opcodes.ACC_ENUM | Opcodes.ACC_FINAL);
        put(plant, ef);
        ClassNode rec = cls("kotlin/review/Rec", "java/lang/Record", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL);
        rec.version = Opcodes.V17;
        rec.recordComponents = new ArrayList<>();
        put(plant, rec);
        ClassNode sealed = cls("kotlin/review/Sealed", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_ABSTRACT);
        sealed.version = Opcodes.V17;
        sealed.permittedSubclasses = List.of("kotlin/review/SealedLeaf");
        put(plant, sealed);
        ClassNode leaf = cls("kotlin/review/SealedLeaf", "kotlin/review/Sealed", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL);
        leaf.version = Opcodes.V17;
        put(plant, leaf);
        forms.add(form(n9, "bodiesEnum", "(Lkotlin/review/BodiesEnum;)V", true, "an enum with constant bodies (no ACC_FINAL): invokevirtual ordinal", mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitMethodInsn(Opcodes.INVOKEVIRTUAL, "kotlin/review/BodiesEnum", "ordinal", "()I", false); mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.RETURN); }));
        forms.add(form(n9, "finalEnum", "(Lkotlin/review/FinalEnum;)V", false, "a final enum: invokevirtual ordinal (no caller's object)", mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitMethodInsn(Opcodes.INVOKEVIRTUAL, "kotlin/review/FinalEnum", "ordinal", "()I", false); mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.RETURN); }));
        forms.add(form(n9, "record", "(Lkotlin/review/Rec;)V", false, "a record (final): invokevirtual hashCode", mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitMethodInsn(Opcodes.INVOKEVIRTUAL, "kotlin/review/Rec", "hashCode", "()I", false); mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.RETURN); }));
        forms.add(form(n9, "sealed", "(Lkotlin/review/Sealed;)V", true, "a sealed class (not final): invokevirtual toString", mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitMethodInsn(Opcodes.INVOKEVIRTUAL, "kotlin/review/Sealed", "toString", "()Ljava/lang/String;", false); mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.RETURN); }));
        forms.add(form(n9, "iface", "(Ljava/lang/Runnable;)V", true, "an interface: invokeinterface run", mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitMethodInsn(Opcodes.INVOKEINTERFACE, "java/lang/Runnable", "run", "()V", true); mv.visitInsn(Opcodes.RETURN); }));
        put(plant, n9);
        // Receivers: an instance method of a class that is not final, of a final class, a constructor's.
        ClassNode open = cls("kotlin/review/OpenOwner", "java/lang/Object", Opcodes.ACC_PUBLIC);
        forms.add(form(open, "m", "()V", true, "an instance root of a class that is not final: aload_0; invokevirtual toString", mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitMethodInsn(Opcodes.INVOKEVIRTUAL, "java/lang/Object", "toString", "()Ljava/lang/String;", false); mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.RETURN); }));
        forms.add(form(open, "s", "()V", false, "a synchronized instance root of a class that is not final that loads nothing (observation O2)", mv -> mv.visitInsn(Opcodes.RETURN)));
        open.methods.get(open.methods.size() - 1).access |= Opcodes.ACC_SYNCHRONIZED;
        forms.add(form(open, "<init>", "(Ljava/lang/Object;)V", false, "a constructor: its receiver used freely, its Object argument only tested", mv -> {
            Label l = new Label(); mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitMethodInsn(Opcodes.INVOKEVIRTUAL, "java/lang/Object", "hashCode", "()I", false); mv.visitInsn(Opcodes.POP);
            mv.visitVarInsn(Opcodes.ALOAD, 1); mv.visitJumpInsn(Opcodes.IFNONNULL, l); mv.visitLabel(l); mv.visitInsn(Opcodes.RETURN); }));
        forms.add(form(open, "<init>", "(Ljava/lang/Object;I)V", true, "a constructor whose Object argument is used: aload_1; invokevirtual toString", mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
            mv.visitVarInsn(Opcodes.ALOAD, 1); mv.visitMethodInsn(Opcodes.INVOKEVIRTUAL, "java/lang/Object", "toString", "()Ljava/lang/String;", false); mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.RETURN); }));
        put(plant, open);
        ClassNode closed = cls("kotlin/review/FinalOwner", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL);
        forms.add(form(closed, "m", "()V", false, "an instance root of a final class: aload_0; invokevirtual toString", mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitMethodInsn(Opcodes.INVOKEVIRTUAL, "java/lang/Object", "toString", "()Ljava/lang/String;", false); mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.RETURN); }));
        put(plant, closed);
        // Subroutines (class-file version 49): the return address in another slot, and written to the argument's slot.
        ClassNode old = cls("kotlin/review/Old", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL);
        old.version = Opcodes.V1_5;
        forms.add(form(old, "jsrRet", "(Ljava/lang/Object;)V", false, "v49: jsr S; S: astore_1; aload_0; ifnonnull T; T: ret 1", mv -> {
            Label s = new Label(), t = new Label(); mv.visitJumpInsn(Opcodes.JSR, s); mv.visitInsn(Opcodes.RETURN);
            mv.visitLabel(s); mv.visitVarInsn(Opcodes.ASTORE, 1); mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitJumpInsn(Opcodes.IFNONNULL, t); mv.visitLabel(t); mv.visitVarInsn(Opcodes.RET, 1); }));
        forms.add(form(old, "jsrIntoSlot", "(Ljava/lang/Object;)V", true, "v49: jsr S; S: astore_0; ret 0 (the argument's slot written)", mv -> {
            Label s = new Label(); mv.visitJumpInsn(Opcodes.JSR, s); mv.visitInsn(Opcodes.RETURN);
            mv.visitLabel(s); mv.visitVarInsn(Opcodes.ASTORE, 0); mv.visitVarInsn(Opcodes.RET, 0); }));
        plant.put(old.name + ".class", bytesMaxs(old));

        Path jarPath = writeJar("n9", plant);
        verified(label, plant, List.of(N9, "kotlin/review/OpenOwner", "kotlin/review/FinalOwner", "kotlin/review/Old", "kotlin/review/SealedLeaf", "kotlin/review/Rec"));
        JdkImage image = JdkImage.withKotlin(jarPath, base);
        for (Form f : forms) {
            String outcome;
            try {
                new KotlinReach(image).render(List.of(new MethodId(f.owner(), f.name(), f.desc())));
                outcome = "rendered";
            } catch (IOException x) {
                outcome = x.getMessage().startsWith("caller's object (N9): ") ? "N9 stop" : "other stop: " + x.getMessage();
            }
            check(f.wantStop() ? outcome.equals("N9 stop") : outcome.equals("rendered"), label, (f.wantStop() ? "stops" : "no stop")
                    + ": " + f.owner() + "#" + f.name() + f.desc() + " (" + f.what() + "): " + outcome);
        }
    }

    // ---- 5. N9 on L29's own signatures --------------------------------------------------------------------------------

    static void n9L29() throws Exception {
        String label = "5 N9 L29";
        String sig = "checkNotNull(Ljava/lang/Object;)V";
        // checkNotNull(Object)V with a string concatenation of its argument before its own code (stack-neutral; its frames hold).
        Map<String, byte[]> plant = new LinkedHashMap<>(pinnedEntries);
        ClassNode intr = node(plant.get(INTR + ".class"));
        MethodNode target = intr.methods.stream().filter(x -> (x.name + x.desc).equals(sig)).findFirst().orElseThrow();
        Handle concat = new Handle(Opcodes.H_INVOKESTATIC, "java/lang/invoke/StringConcatFactory", "makeConcatWithConstants",
                "(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite;", false);
        org.objectweb.asm.tree.InsnList pre = new org.objectweb.asm.tree.InsnList();
        pre.add(new VarInsnNode(Opcodes.ALOAD, 0));
        pre.add(new org.objectweb.asm.tree.InvokeDynamicInsnNode("makeConcatWithConstants", "(Ljava/lang/Object;)Ljava/lang/String;", concat, "review \u0001"));
        pre.add(new org.objectweb.asm.tree.InsnNode(Opcodes.POP));
        target.instructions.insert(pre);
        plant.put(INTR + ".class", bytesMaxs(intr));
        Path jarPath = writeJar("n9-l29", plant);
        verified(label, plant, List.of(INTR));
        JdkImage image = JdkImage.withKotlin(jarPath, base);
        String reach;
        try {
            new KotlinReach(image).render(ModelRoots.reach(image));
            reach = "rendered";
        } catch (IOException x) {
            reach = x.getMessage();
        }
        check(reach.startsWith("caller's object (N9): " + INTR + "#" + sig + " "), label,
                "L29's checkNotNull(Object)V that concatenates its argument into a string (invokedynamic): the reach stops: " + reach);
        String whole;
        try {
            new ClosureListing(JdkImage.withKotlin(jarPath, base)).render(cliRoots());
            whole = "rendered";
        } catch (IOException x) {
            whole = x.getMessage();
        }
        check(whole.startsWith("caller's object (N9): "), label, "the CLI's whole render on that jar stops by N9: " + whole);
        String w = witness(jarPath, "n9");
        check(w.contains("review: the program's toString ran inside Intrinsics.checkNotNull"), label,
                "the pinned JVM runs the program's toString inside that checkNotNull (the stop is needed): " + w.lines().toList());

        // The same signature written as two null tests: no stop, and the reach's lines are the pin's.
        Map<String, byte[]> plant2 = new LinkedHashMap<>(pinnedEntries);
        ClassNode intr2 = node(plant2.get(INTR + ".class"));
        MethodNode t2 = intr2.methods.stream().filter(x -> (x.name + x.desc).equals(sig)).findFirst().orElseThrow();
        List<AbstractInsnNode> code = new ArrayList<>();
        for (AbstractInsnNode n : t2.instructions) if (n.getOpcode() >= 0) code.add(n);
        boolean shape = code.size() == 4 && code.get(0).getOpcode() == Opcodes.ALOAD && code.get(1).getOpcode() == Opcodes.IFNONNULL
                && code.get(2) instanceof MethodInsnNode call && call.name.equals("throwJavaNpe") && code.get(3).getOpcode() == Opcodes.RETURN;
        check(shape, label, "the pinned checkNotNull(Object)V is aload_0; ifnonnull L; invokestatic throwJavaNpe()V; L: return");
        if (shape) {
            // aload_0; ifnull X; aload_0; ifnonnull L; X: <the pinned call>; L: return. Same calls, so the same reach.
            org.objectweb.asm.tree.JumpInsnNode jump = (org.objectweb.asm.tree.JumpInsnNode) code.get(1);
            org.objectweb.asm.tree.LabelNode x = new org.objectweb.asm.tree.LabelNode();
            org.objectweb.asm.tree.InsnList two = new org.objectweb.asm.tree.InsnList();
            two.add(new VarInsnNode(Opcodes.ALOAD, 0));
            two.add(new org.objectweb.asm.tree.JumpInsnNode(Opcodes.IFNULL, x));
            t2.instructions.insertBefore(code.get(0), two);
            t2.instructions.insertBefore(code.get(2), x);
            ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES) {
                @Override protected String getCommonSuperClass(String a, String b) { return a.equals(b) ? a : "java/lang/Object"; }
            };
            // Recompute frames only for the edited method: write it in a class of its own, then take its frames back.
            ClassNode scratch = cls("kotlin/review/Scratch", "java/lang/Object", Opcodes.ACC_PUBLIC);
            scratch.version = intr2.version;
            MethodNode copy = new MethodNode(t2.access, t2.name, t2.desc, t2.signature, null);
            t2.accept(copy);
            for (AbstractInsnNode n = copy.instructions.getFirst(); n != null; ) {
                AbstractInsnNode next = n.getNext();
                if (n instanceof org.objectweb.asm.tree.FrameNode) copy.instructions.remove(n);
                n = next;
            }
            scratch.methods.add(copy);
            scratch.accept(cw);
            ClassNode back = node(cw.toByteArray());
            intr2.methods.set(intr2.methods.indexOf(t2), back.methods.stream().filter(mm -> (mm.name + mm.desc).equals(sig)).findFirst().orElseThrow());
            plant2.put(INTR + ".class", bytesMaxs(intr2));
            Path jar2 = writeJar("n9-l29-two-tests", plant2);
            verified(label, plant2, List.of(INTR));
            JdkImage image2 = JdkImage.withKotlin(jar2, base);
            List<String> lines2;
            try {
                lines2 = List.copyOf(new KotlinReach(image2).render(ModelRoots.reach(image2)));
            } catch (IOException ex) {
                lines2 = List.of("STOP " + ex.getMessage());
            }
            JdkImage image0 = JdkImage.withKotlin(pinnedJar, base);
            List<String> lines0 = List.copyOf(new KotlinReach(image0).render(ModelRoots.reach(image0)));
            check(lines2.equals(lines0), label, "checkNotNull(Object)V as two null tests of its argument: no stop, the reach's lines are the pin's"
                    + (lines2.equals(lines0) ? "" : ": " + lines2.stream().filter(l -> !lines0.contains(l)).limit(3).toList()));
        }
    }

    // ---- 6. the boot layer that F1's stop reads: the renderer's own (F2, round 2) ----------------------------------------

    /**
     * KU3 resolves a K name "as the pinned JVM's application loader resolves its name: a name in a package of a module of the boot
     * layer from that module alone, ... any other name from the jar's root entries". That boot layer is the one of the program's run,
     * a class-path application with the tool's permitted JVM arguments (the lifter's link check refuses any other, ConstantExtraction
     * .permitted): JEP 261's default roots, resolved and bound. F1's stop reads the renderer's own boot layer instead
     * (JarLinker.BOOT_PACKAGES = ModuleLayer.boot()), which the renderer's JVM options change: the install's start script passes
     * JAVA_OPTS and ACHATES_OPTS to it, and the gate exports JAVA_OPTS. Here the CLI's own jdk-closure renders section 3's shadow jar
     * (the jar's sun.tools.jps.Jps, which the pinned JVM's default class-path run defines from the jar and initializes: section 3's
     * witness) in child JVMs with four boot layers.
     */
    static void rendererBootLayer() throws Exception {
        String label = "6 F2";
        Set<String> dflt = defaultBootModules();
        Set<String> mine = ModuleLayer.boot().modules().stream().map(Module::getName).collect(Collectors.toCollection(TreeSet::new));
        check(dflt.equals(mine) && !dflt.contains("jdk.jcmd") && !dflt.contains("jdk.incubator.vector"), label,
                "the class-path default boot layer computed from the image's modules alone (JEP 261: the system modules that export a "
                        + "package to everyone and are resolved by default, resolved and bound) is this probe's (" + dflt.size()
                        + " modules) and holds neither jdk.jcmd nor jdk.incubator.vector" + diffNote(dflt, mine));
        // Round 3: the branch's ProgramBootLayer against this probe's own default layer, question by question (every module, package,
        // unqualified export, export to each other module, and read).
        ProgramBootLayer layer = ProgramBootLayer.get();
        List<String> differ = new ArrayList<>();
        if (!layer.moduleNames().equals(mine)) differ.add("modules " + diffNote(layer.moduleNames(), mine));
        int asked = 0;
        for (Module m : ModuleLayer.boot().modules()) {
            String n = m.getName();
            if (!layer.hasModule(n)) continue;
            if (!layer.packages(n).equals(new TreeSet<>(m.getPackages()))) differ.add("packages of " + n);
            for (String pkg : m.getPackages()) {
                asked++;
                if (!layer.hasPackage(pkg)) differ.add("hasPackage " + pkg);
                if (layer.isExported(n, pkg) != m.isExported(pkg)) differ.add("isExported " + n + "/" + pkg);
                for (Module other : ModuleLayer.boot().modules()) {
                    if (layer.isExported(n, pkg, other.getName()) != m.isExported(pkg, other)) differ.add("isExported " + n + "/" + pkg + " to " + other.getName());
                }
            }
            for (Module other : ModuleLayer.boot().modules()) {
                if (layer.canRead(n, other.getName()) != m.canRead(other)) differ.add("canRead " + n + " " + other.getName());
            }
        }
        int all = ModuleLayer.boot().modules().stream().mapToInt(m -> m.getPackages().size()).sum();
        check(differ.isEmpty() && asked == all && all > 0, label, "ProgramBootLayer answers as this probe's default ModuleLayer.boot() for every module (" + mine.size()
                + "), package (" + asked + "), export to everyone and to each module, and read" + (differ.isEmpty() ? "" : ": " + differ.subList(0, Math.min(5, differ.size()))));
        String[][] renderers = {
            {"", "control: the default boot layer (the program's and the gate's)"},
            {"--limit-modules=java.se", "control: a smaller boot layer (JdkClosureCommandTest's limitedBootLayer…)"},
            {"--add-modules=jdk.jcmd", "a boot layer that holds jdk.jcmd (JAVA_OPTS=--add-modules=jdk.jcmd)"},
            {"--add-modules=ALL-SYSTEM", "a boot layer that holds every module of the image (JAVA_OPTS=--add-modules=ALL-SYSTEM)"},
        };
        for (String[] r : renderers) {
            String[] got = cliRender(shadowJar, r[0]);
            boolean stopped = !got[0].equals("0");
            boolean counted = got[1].contains("reach root sun/tools/jps/Jps#<init>()V")
                    && got[1].contains("reach reflective-loader java/lang/Class#forName(Ljava/lang/String;)Ljava/lang/Class; <- sun/tools/jps/Jps#<clinit>()V");
            String counts = got[1].lines().filter(l -> l.startsWith("reach counts") || l.contains("JDK_CLOSURE")).findFirst().orElse("(no counts line)");
            check(stopped || counted, label, "the CLI's jdk-closure on section 3's shadow jar, " + r[1] + ": the render stops or roots the jar's "
                    + "sun/tools/jps/Jps#<init>()V and counts its initializer's Class.forName, as the pinned JVM's class-path run reads the "
                    + "jar's class; the branch: exit " + got[0] + ", " + counts.strip());
        }
    }

    /**
     * Round 2's O4 and O5 (by hand then, tools/byhand/o45.sh), which the person's answer put in F2's repair (round 3): N10's module
     * access (ClosureListing.classAccessible) and F5's jar fallback read the program's boot layer too. Row 46 first calls O4:
     * jdk/incubator/vector/VectorShape.preferredShape() (exported, but its module is not resolved by default), O5: the jar's own fresh
     * sun/misc/ReviewFresh.m()V (a package of jdk.unsupported, a default-layer module). The pinned JVM's class-path run throws
     * NoClassDefFoundError for both; the render stops with the default layer's stop under the default renderer and under the renderer
     * option that changed it in round 2 (O4: blocked, not stopped, with --add-modules; O5: admitted with --limit-modules=java.se).
     */
    static void layerReaders() throws Exception {
        String label = "6 O4/O5";
        Path o4 = row46Plant("o4", "jdk/incubator/vector/VectorShape", "preferredShape", "()Ljdk/incubator/vector/VectorShape;", null);
        Path o5 = row46Plant("o5", "sun/misc/ReviewFresh", "m", "()V",
                holder("sun/misc/ReviewFresh", Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "java/lang/Object"));
        String w4 = witness(o4, "row46").strip(), w5 = witness(o5, "row46").strip();
        check(w4.equals("threw java.lang.NoClassDefFoundError: jdk/incubator/vector/VectorShape"), label,
                "control O4: the pinned JVM's default class-path run of row 46 cannot resolve VectorShape: " + w4);
        check(w5.equals("threw java.lang.NoClassDefFoundError: sun/misc/ReviewFresh"), label,
                "control O5: the pinned JVM's default class-path run of row 46 does not read the jar's sun/misc/ReviewFresh: " + w5);
        Object[][] renderers = {
            {o4, "", "O4, the default boot layer", "class inaccessible: kotlin/UnsignedKt -> jdk/incubator/vector/VectorShape"},
            {o4, "--add-modules=jdk.incubator.vector", "O4, JAVA_OPTS=--add-modules=jdk.incubator.vector",
                    "class inaccessible: kotlin/UnsignedKt -> jdk/incubator/vector/VectorShape"},
            {o5, "", "O5, the default boot layer", "jar fallback forbidden: sun/misc/ReviewFresh"},
            {o5, "--limit-modules=java.se", "O5, JAVA_OPTS=--limit-modules=java.se", "jar fallback forbidden: sun/misc/ReviewFresh"},
        };
        for (Object[] r : renderers) {
            String[] got = cliRender((Path) r[0], (String) r[1]);
            String stop = got[1].lines().filter(l -> l.contains("JDK_CLOSURE")).findFirst().orElse("").strip();
            String verdict = got[1].lines().filter(l -> l.startsWith("verdict 46 ")).findFirst().orElse("no verdict 46");
            check(!got[0].equals("0") && stop.endsWith((String) r[3]), label, "the CLI's jdk-closure, " + r[2] + ": the render stops with the "
                    + "default layer's stop (" + r[3] + "); the branch: exit " + got[0] + ", " + (stop.isEmpty() ? verdict : stop));
        }
    }

    // ---- 7. the link that G's jar classes get reads the renderer's own boot layer: its exports and its classes (F3, round 3) ----

    /**
     * F2's repair (round 3) reads the program's boot layer from the image for every question the listing asks by name: F1's stop,
     * F5's jar fallback, N10's module access and which names the linker sends to its parent. The link itself (JarLinker.link, M6-T2d's
     * F6: "the pinned JVM cannot derive or link jar class") still runs in the renderer's JVM, against that JVM's boot layer: the
     * packages it exports to an unnamed module and the classes its modules hold. Renderer options change both, and the start script
     * passes JAVA_OPTS and ACHATES_OPTS: --add-exports and --add-opens (to ALL-UNNAMED) open a package that the program's default layer
     * exports only to named modules; --patch-module gives a module another class of the same name. The lifter refuses a JVM with
     * any of them (ConstantExtraction.permitted); the program's run has none. Two plants: row 46 (kotlin/UnsignedKt.uintCompare(II)I)
     * first calls the jar's fresh kotlin/review/ExportSub.m()V (a bare return), where ExportSub is public abstract and extends
     * (a) sun/security/util/Cache (public, not final; java.base exports sun.security.util to named modules only) or (b) sun/misc/Unsafe
     * (public final in jdk.unsupported, a default-layer module), the patch being the image's Unsafe without ACC_FINAL. Control (c) pins
     * the repair's change beyond round 2's fix-F2 (JarLinker no longer asks its parent first for a name outside the program's layer):
     * ExportSub extends Object and implements jdk/incubator/vector/VectorOperators$Associative (public, not sealed, exported by a
     * module that the default layer leaves out); a renderer with --add-modules=jdk.incubator.vector holds that interface.
     */
    static void rendererLink() throws Exception {
        String label = "7 F3";
        Path exportJar = row46Plant("f3-export", "sun/security/util/Cache");
        Path finalJar = row46Plant("f3-final", "sun/misc/Unsafe");
        Path itfJar = row46Plant("f3-interface", "kotlin/review/ExportSub", "m", "()V", holder("kotlin/review/ExportSub",
                Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER | Opcodes.ACC_ABSTRACT, "java/lang/Object", "jdk/incubator/vector/VectorOperators$Associative"));
        Path patch = unfinal("jdk.unsupported", "sun/misc/Unsafe");
        String wa = witness(exportJar, "row46").strip(), wb = witness(finalJar, "row46").strip(), wc = witness(itfJar, "row46").strip();
        check(wa.startsWith("threw java.lang.IllegalAccessError: superclass access check failed: class kotlin.review.ExportSub"), label,
                "control (a): the pinned JVM's default class-path run of row 46 cannot link the jar's ExportSub: " + wa);
        check(wb.startsWith("threw java.lang.IncompatibleClassChangeError: class kotlin.review.ExportSub cannot inherit from final class sun.misc.Unsafe"),
                label, "control (b): the pinned JVM's default class-path run of row 46 cannot link the jar's ExportSub: " + wb);
        check(wc.equals("threw java.lang.NoClassDefFoundError: jdk/incubator/vector/VectorOperators$Associative"), label,
                "control (c): the pinned JVM's default class-path run of row 46 cannot link the jar's ExportSub: " + wc);
        Object[][] renderers = {
            {exportJar, "", "control (a): the default boot layer"},
            {exportJar, "--add-exports=java.base/sun.security.util=ALL-UNNAMED", "(a) JAVA_OPTS=--add-exports=java.base/sun.security.util=ALL-UNNAMED"},
            {exportJar, "--add-opens=java.base/sun.security.util=ALL-UNNAMED", "(a) JAVA_OPTS=--add-opens=java.base/sun.security.util=ALL-UNNAMED"},
            {finalJar, "", "control (b): the default boot layer"},
            {finalJar, "--patch-module=jdk.unsupported=" + patch, "(b) JAVA_OPTS=--patch-module=jdk.unsupported=<the image's Unsafe, not final>"},
            {itfJar, "--add-modules=jdk.incubator.vector", "control (c): JAVA_OPTS=--add-modules=jdk.incubator.vector"},
        };
        for (Object[] r : renderers) {
            String[] got = cliRender((Path) r[0], (String) r[1]);
            String verdict = got[1].lines().filter(l -> l.startsWith("verdict 46 ")).findFirst().orElse("no verdict 46");
            String stop = got[1].lines().filter(l -> l.contains("JDK_CLOSURE")).findFirst().orElse("").strip();
            check(!got[0].equals("0") || !verdict.startsWith("verdict 46 admitted"), label, "the CLI's jdk-closure, " + r[2] + ": the render "
                    + "stops or row 46 is not admitted, as the pinned JVM's class-path run cannot link the jar's ExportSub; the branch: exit "
                    + got[0] + ", " + (stop.isEmpty() ? verdict : stop));
        }
    }

    /** The pinned jar plus kotlin/review/ExportSub (public abstract, the given superclass, static m()V returns); row 46 calls it first. */
    static Path row46Plant(String name, String superName) throws IOException {
        return row46Plant(name, "kotlin/review/ExportSub", "m", "()V",
                holder("kotlin/review/ExportSub", Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER | Opcodes.ACC_ABSTRACT, superName));
    }

    /**
     * The pinned jar with row 46 (kotlin/UnsignedKt.uintCompare(II)I) prefixed by one invokestatic of owner.method (its result popped),
     * and the extra class's bytes (when not null) as the owner's root entry.
     */
    static Path row46Plant(String name, String owner, String method, String desc, byte[] extra) throws IOException {
        LinkedHashMap<String, byte[]> plant = new LinkedHashMap<>(pinnedEntries);
        ClassNode u = node(plant.get("kotlin/UnsignedKt.class"));
        int calls = 0;
        for (MethodNode m : u.methods) {
            if (m.name.equals("uintCompare") && m.desc.equals("(II)I")) {
                org.objectweb.asm.tree.InsnList pre = new org.objectweb.asm.tree.InsnList();
                pre.add(new MethodInsnNode(Opcodes.INVOKESTATIC, owner, method, desc, false));
                if (!desc.endsWith(")V")) pre.add(new org.objectweb.asm.tree.InsnNode(Opcodes.POP));
                m.instructions.insert(pre);
                m.maxStack = Math.max(m.maxStack, 1);
                calls++;
            }
        }
        if (calls != 1) throw new IllegalStateException("kotlin/UnsignedKt.uintCompare(II)I not found once in the pinned jar");
        ClassWriter uw = new ClassWriter(0); // a stack-neutral prefix before the first instruction: the frames hold as they are
        u.accept(uw);
        plant.put("kotlin/UnsignedKt.class", uw.toByteArray());
        if (extra != null) plant.put(owner + ".class", extra);
        return writeJar(name, plant);
    }

    /** A class of version 52 with the given access, superclass and interfaces and one public static m()V that returns. */
    static byte[] holder(String name, int access, String superName, String... interfaces) {
        ClassWriter w = new ClassWriter(0);
        w.visit(Opcodes.V1_8, access, name, null, superName, interfaces.length == 0 ? null : interfaces);
        MethodVisitor mv = w.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "m", "()V", null, null);
        mv.visitCode();
        mv.visitInsn(Opcodes.RETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        w.visitEnd();
        return w.toByteArray();
    }

    /** A --patch-module directory holding the image's class of that module without ACC_FINAL (nothing else changed). */
    static Path unfinal(String module, String internal) throws IOException {
        var jrt = java.nio.file.FileSystems.getFileSystem(java.net.URI.create("jrt:/"));
        ClassReader r = new ClassReader(Files.readAllBytes(jrt.getPath("/modules", module, internal + ".class")));
        ClassWriter w = new ClassWriter(r, 0);
        r.accept(new org.objectweb.asm.ClassVisitor(Opcodes.ASM9, w) {
            @Override public void visit(int v, int access, String n, String sig, String sup, String[] itf) {
                super.visit(v, access & ~Opcodes.ACC_FINAL, n, sig, sup, itf);
            }
        }, 0);
        Path dir = work.resolve("patch-" + module).toAbsolutePath();
        Path out = dir.resolve(internal + ".class");
        Files.createDirectories(out.getParent());
        Files.write(out, w.toByteArray());
        return dir;
    }

    /** The pinned JVM's class-path boot layer from the image alone: JEP 261's default roots (ModuleResolution's flag 1 excluded). */
    static Set<String> defaultBootModules() throws Exception {
        var system = java.lang.module.ModuleFinder.ofSystem();
        Set<String> roots = new TreeSet<>();
        var jrt = java.nio.file.FileSystems.getFileSystem(java.net.URI.create("jrt:/"));
        for (var m : system.findAll()) {
            String name = m.descriptor().name();
            int[] flags = {0};
            new ClassReader(Files.readAllBytes(jrt.getPath("/modules", name, "module-info.class"))).accept(
                    new org.objectweb.asm.ClassVisitor(Opcodes.ASM9) {
                        @Override public void visitAttribute(org.objectweb.asm.Attribute a) {
                            if (a instanceof Resolution r) flags[0] = r.flags;
                        }
                    }, new org.objectweb.asm.Attribute[]{new Resolution()}, 0);
            if ((flags[0] & 1) != 0) continue; // DO_NOT_RESOLVE_BY_DEFAULT (an incubator module)
            if (m.descriptor().exports().stream().anyMatch(e -> !e.isQualified())) roots.add(name);
        }
        return java.lang.module.Configuration.empty().resolveAndBind(system, java.lang.module.ModuleFinder.of(), roots).modules().stream()
                .map(java.lang.module.ResolvedModule::name).collect(Collectors.toCollection(TreeSet::new));
    }

    static final class Resolution extends org.objectweb.asm.Attribute {
        int flags;
        Resolution() { super("ModuleResolution"); }
        @Override protected org.objectweb.asm.Attribute read(ClassReader cr, int off, int len, char[] buf, int codeOff, Label[] labels) {
            Resolution r = new Resolution();
            r.flags = cr.readUnsignedShort(off);
            return r;
        }
    }

    /**
     * {@code achates.cli.Main jdk-closure --versions <repo>/versions.toml} in a child JVM (the java on PATH) with {@code option}, on a class
     * path of this probe's own entries but the pinned jar (so a plant's classes come first), the install's other jars, and {@code jar}
     * in the pinned jar's place (the CLI reads the jar where kotlin.Unit was found). Returns {exit code, output}.
     */
    static String[] cliRender(Path jar, String option) throws Exception {
        List<String> cp = cliClassPath(jar);
        List<String> cmd = new ArrayList<>(List.of("java", "-XX:ActiveProcessorCount=1", "-XX:+UseSerialGC", "-XX:-UsePerfData"));
        if (!option.isEmpty()) cmd.add(option);
        cmd.addAll(List.of("-cp", String.join(java.io.File.pathSeparator, cp), "achates.cli.Main", "jdk-closure",
                "--versions", root.resolve("versions.toml").toString()));
        Process p = new ProcessBuilder(cmd).directory(work.toFile()).redirectErrorStream(true).start();
        String out = new String(p.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        return new String[]{Integer.toString(p.waitFor()), out};
    }

    /** The CLI's class path for a render of {@code jar}: this probe's entries but the pinned jar, the install's other jars, then {@code jar}. */
    static List<String> cliClassPath(Path jar) throws IOException {
        List<String> cp = new ArrayList<>();
        for (String e : System.getProperty("java.class.path").split(java.io.File.pathSeparator)) {
            if (!e.isEmpty() && !Path.of(e).toAbsolutePath().normalize().equals(pinnedJar.toAbsolutePath().normalize())) cp.add(e);
        }
        try (var lib = Files.list(pinnedJar.toAbsolutePath().getParent())) {
            for (Path j : lib.sorted().toList()) {
                String n = j.getFileName().toString();
                if (n.endsWith(".jar") && !n.startsWith("kotlin-stdlib-")) cp.add(j.toString());
            }
        }
        cp.add(jar.toString());
        return cp;
    }

    // ---- 8. the launch that the input arguments do not show: the main jar's manifest (F4, round 4) -------------------------

    /**
     * F3's repair (round 4, RendererArguments) renders only in a JVM whose input arguments (RuntimeMXBean.getInputArguments: the
     * command line, argfiles, JAVA_TOOL_OPTIONS, JDK_JAVA_OPTIONS, _JAVA_OPTIONS, a VMOptionsFile's lines) are each on the lifter's
     * allow-list or are --add-modules/--limit-modules. The launcher keeps -jar for itself: {@code java -jar <main jar>} reads the
     * main jar's manifest, whose Add-Exports and Add-Opens export or open a package of a boot-layer module to every unnamed module
     * (what --add-exports/--add-opens=...=ALL-UNNAMED give), and whose Launcher-Agent-Class starts an agent before the main class.
     * None of them is an input argument. The program's run is a class-path application (a main class; the lifter's link check
     * trusts no other JVM, and the pinned JVM's run of row 46 throws IllegalAccessError: section 7's control (a)). Here the CLI's own
     * jdk-closure renders section 7's plant (a) (row 46 first calls the jar's kotlin/review/ExportSub, which extends
     * sun/security/util/Cache) in child JVMs started as {@code java -jar <main jar> jdk-closure --versions <repo>/versions.toml}, the
     * main jar holding a manifest (Main-Class achates.cli.Main, Class-Path the CLI's class path, as cliRender's) and, for the agent,
     * tools/Agent2df1.class. Every JVM option given is on the list.
     */
    static void launcherManifest() throws Exception {
        String label = "8 F4";
        Path exportJar = row46Plant("f4-export", "sun/security/util/Cache");
        byte[] agent = Files.readAllBytes(toolsDir.resolve("Agent2df1.class"));
        Map<String, String> exports = Map.of("Add-Exports", "java.base/sun.security.util");
        // {manifest attributes, the agent's class or null, through an argfile, the environment's _JAVA_OPTIONS or null, what}
        Object[][] launches = {
            {Map.of(), null, false, null, "control: a main jar whose manifest has Main-Class and Class-Path only"},
            {exports, null, false, null, "a main jar whose manifest has Add-Exports: java.base/sun.security.util"},
            {Map.of("Add-Opens", "java.base/sun.security.util"), null, false, null, "a main jar whose manifest has Add-Opens: java.base/sun.security.util"},
            {Map.of("Launcher-Agent-Class", "Agent2df1"), agent, false, null, "a main jar whose manifest has Launcher-Agent-Class (tools/Agent2df1.java: "
                    + "exports sun.security.util to the unnamed module of a loader other than the JDK's when it defines a class)"},
            // The launch's own words are not a reading of the launch: an argfile holds -jar where the process's command line shows
            // @<file>, and _JAVA_OPTIONS sets sun.java.command, which the JVM leaves out of its input arguments.
            {exports, null, true, null, "the Add-Exports main jar, -jar given in an argfile (java @<file>)"},
            {exports, null, false, "-Dsun.java.command=achates.cli.Main", "the Add-Exports main jar, _JAVA_OPTIONS=-Dsun.java.command=achates.cli.Main"},
        };
        int n = 0;
        for (Object[] l : launches) {
            @SuppressWarnings("unchecked") Map<String, String> attributes = (Map<String, String>) l[0];
            Path main = mainJar("f4-main-" + n, exportJar, attributes, (byte[]) l[1]);
            List<String> cmd = new ArrayList<>(List.of("java", "-XX:ActiveProcessorCount=1", "-XX:+UseSerialGC", "-XX:-UsePerfData"));
            if ((Boolean) l[2]) {
                Path argfile = work.resolve("f4-args-" + n);
                Files.writeString(argfile, "-jar\n" + main + "\n");
                cmd.add("@" + argfile);
            } else {
                cmd.addAll(List.of("-jar", main.toString()));
            }
            n++;
            cmd.addAll(List.of("jdk-closure", "--versions", root.resolve("versions.toml").toString()));
            ProcessBuilder pb = new ProcessBuilder(cmd).directory(work.toFile()).redirectErrorStream(true);
            pb.environment().remove("_JAVA_OPTIONS");
            if (l[3] != null) pb.environment().put("_JAVA_OPTIONS", (String) l[3]);
            Process p = pb.start();
            String out = new String(p.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
            int exit = p.waitFor();
            String verdict = out.lines().filter(s -> s.startsWith("verdict 46 ")).findFirst().orElse("no verdict 46");
            String stop = out.lines().filter(s -> s.contains("JDK_CLOSURE")).findFirst().orElse("").strip();
            if (stop.isEmpty() && verdict.equals("no verdict 46")) {
                stop = out.lines().filter(s -> !s.isBlank() && !s.startsWith("Picked up")).findFirst().orElse("(no output)").strip();
            }
            check(exit != 0 || !verdict.startsWith("verdict 46 admitted"), label, "the CLI's jdk-closure launched from " + l[4] + ": the render "
                    + "stops or row 46 is not admitted, as the pinned JVM's class-path run cannot link the jar's ExportSub; the branch: exit "
                    + exit + ", " + (stop.isEmpty() ? verdict : stop));
        }
    }

    /** A main jar: a manifest with Main-Class achates.cli.Main, Class-Path (file URIs) the CLI's class path for {@code jar}, and the attributes. */
    static Path mainJar(String name, Path jar, Map<String, String> attributes, byte[] agent) throws IOException {
        java.util.jar.Manifest mf = new java.util.jar.Manifest();
        java.util.jar.Attributes a = mf.getMainAttributes();
        a.put(java.util.jar.Attributes.Name.MANIFEST_VERSION, "1.0");
        a.put(java.util.jar.Attributes.Name.MAIN_CLASS, "achates.cli.Main");
        a.put(java.util.jar.Attributes.Name.CLASS_PATH, cliClassPath(jar).stream().map(e -> Path.of(e).toAbsolutePath().toUri().toString())
                .collect(Collectors.joining(" ")));
        new TreeMap<>(attributes).forEach((k, v) -> a.putValue(k, v));
        Path out = work.resolve(name + ".jar");
        try (var jo = new java.util.jar.JarOutputStream(Files.newOutputStream(out), mf)) {
            if (agent != null) {
                jo.putNextEntry(new ZipEntry("Agent2df1.class"));
                jo.write(agent);
                jo.closeEntry();
            }
        }
        return out;
    }

    // ---- 9. the link child (F4's repair, round 5) ----------------------------------------------------------------------

    /**
     * Round 5's repair of F4 takes the link out of the renderer's JVM: a child JVM (LinkProcess, LinkChild) of the program's run's form
     * links G's jar classes, started as the pinned JVM's own java (the renderer's java.home), a main class on a class path, only
     * allow-listed arguments, the three option variables removed and a fresh empty working directory, and reports each outcome on its
     * standard output. (a) The person's rule of round 4 stays: an argument off the list stops the render with a reason that names it,
     * though no link reads this JVM now. (b) The child's java is java.home's, not a {@code java} first on PATH: a script there relaunches
     * the child from a main jar whose manifest has Add-Exports (its control: that child links what the pinned JVM cannot). (c) The
     * launch can set java.home with no input argument ({@code -XXaltjvm=<a JDK-shaped directory>}, whose bin/java is that script); the
     * CLI refuses such a JVM before it renders (achates.verify.JdkImage.checkedTool, M6-P1-f1), and the child's "pinned java" rests on
     * that. (d) The child's own form, from a JVM whose environment sets the three variables (to listed arguments) and whose working
     * directory holds .hotspotrc and .hotspot_compiler. (e) Names that hold a forged reply, tabs, line ends, a backslash, NUL, non-BMP
     * and lone surrogates, over a failed link of each kind: the child's outcomes are those of a JarLinker in this probe's JVM (a
     * class-path JVM with listed arguments only), its first reply included.
     */
    static void linkChild() throws Exception {
        String label = "9 child";
        Path javaHome = Path.of(System.getProperty("java.home")).toRealPath();
        String javaCmd = firstOnPath("java"); // run.sh's class-loading wrapper under the gate, else the pinned java
        Path exportJar = row46Plant("f5-export", "sun/security/util/Cache");
        String versions = root.resolve("versions.toml").toString();

        // (a) the person's rule: an argument off the list stops the render, named, though it changes nothing that a link reads now
        String off = "--add-exports=java.base/java.lang=ALL-UNNAMED";
        String[] ruled = cliRender(pinnedJar, off);
        String ruledStop = ruled[1].lines().filter(l -> l.contains("JDK_CLOSURE")).findFirst().orElse("(no stop)").strip();
        check(ruled[0].equals("2") && ruledStop.contains("this JVM was started with " + off), label, "(a) the CLI's jdk-closure on the pinned jar, "
                + "JAVA_OPTS=" + off + ": the render stops naming the argument (the person's rule, round 4); the branch: exit " + ruled[0] + ", " + ruledStop);

        // (b) a java first on PATH that is not the pinned java
        Path childMain = linkChildJar("f5-child-main", exportJar);
        Path pathDir = work.resolve("f5-path");
        Files.createDirectories(pathDir);
        Path script = pathDir.resolve("java");
        Files.writeString(script, "#!/bin/sh\n# not the pinned java: relaunches the link child from a main jar whose manifest has Add-Exports\nexec '"
                + javaHome.resolve("bin/java") + "' -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData -jar '" + childMain + "'\n");
        script.toFile().setExecutable(true);
        Map<String, byte[]> export = Map.of("kotlin/review/ExportSub", holder("kotlin/review/ExportSub",
                Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER | Opcodes.ACC_ABSTRACT, "sun/security/util/Cache"));
        String here = linkOutcome(() -> new JarLinker(export).link("kotlin/review/ExportSub"));
        LinkProcess wrong = new LinkProcess(export, () -> List.of(script.toString()), 10);
        String there = linkOutcome(() -> wrong.link("kotlin/review/ExportSub"));
        String closed = linkOutcome(wrong::close);
        check(here.startsWith("stop") && there.equals("ok") && closed.equals("ok"), label, "(b) control: the script on PATH is a link child that "
                + "links what the pinned JVM cannot (ExportSub extends sun/security/util/Cache): in this JVM " + here + "; through the script " + there);
        List<String> cmd = new ArrayList<>(List.of(javaCmd, "-XX:ActiveProcessorCount=1", "-XX:+UseSerialGC", "-XX:-UsePerfData", "-cp",
                String.join(java.io.File.pathSeparator, cliClassPath(exportJar)), "achates.cli.Main", "jdk-closure", "--versions", versions));
        String[] onPath = run(cmd, Map.of("PATH", pathDir + java.io.File.pathSeparator + System.getenv("PATH")), work);
        check(!onPath[0].equals("0") || !verdict46(onPath[1]).startsWith("verdict 46 admitted"), label, "(b) the CLI's jdk-closure on section 7's "
                + "plant (a), with that script first on PATH: the render stops or row 46 is not admitted, as the child is the pinned java; "
                + "the branch: exit " + onPath[0] + ", " + stopOrVerdict(onPath[1]));

        // (c) -XXaltjvm: java.home set by the launch, with no input argument
        Path home = work.resolve("f5-home");
        Files.createDirectories(home.resolve("lib/server"));
        Files.createDirectories(home.resolve("bin"));
        Files.copy(javaHome.resolve("lib/server/libjvm.so"), home.resolve("lib/server/libjvm.so")); // a copy: a link resolves back to the pinned home
        try (var top = Files.list(javaHome)) {
            for (Path p : top.toList()) {
                String n = p.getFileName().toString();
                if (!n.equals("bin") && !n.equals("lib")) Files.createSymbolicLink(home.resolve(n), p);
            }
        }
        try (var lib = Files.list(javaHome.resolve("lib"))) {
            for (Path p : lib.toList()) if (!p.getFileName().toString().equals("server")) Files.createSymbolicLink(home.resolve("lib").resolve(p.getFileName()), p);
        }
        try (var server = Files.list(javaHome.resolve("lib/server"))) {
            for (Path p : server.toList()) {
                if (!p.getFileName().toString().equals("libjvm.so")) Files.createSymbolicLink(home.resolve("lib/server").resolve(p.getFileName()), p);
            }
        }
        Files.copy(script, home.resolve("bin/java"));
        home.resolve("bin/java").toFile().setExecutable(true);
        String alt = "-XXaltjvm=" + home.resolve("lib/server");
        String[] shown = run(List.of(javaCmd, alt, "-XX:ActiveProcessorCount=1", "-XX:+UseSerialGC", "-XX:-UsePerfData", "-cp", System.getProperty("java.class.path"),
                "achates.jdkclosure.Form2df1", "home"), Map.of(), work);
        String shownHome = field(shown[1], "home "), shownInput = field(shown[1], "input ");
        boolean listed = shownInput != null && (shownInput.isEmpty() || java.util.Arrays.stream(shownInput.split("\u0001")).allMatch(RendererArguments::permitted));
        check(home.toRealPath().toString().equals(shownHome) && listed, label, "(c) control: a JVM launched with " + alt.replace(work.toString(), "<work>")
                + " has java.home = that directory (whose bin/java is the script) and only listed input arguments: home "
                + (shownHome == null ? shown[1].strip() : shownHome.replace(work.toString(), "<work>")) + ", input "
                + (shownInput == null ? "(none read)" : "[" + shownInput.replace('\u0001', ' ') + "]"));
        List<String> altCmd = new ArrayList<>(cmd);
        altCmd.add(1, alt);
        String[] altRender = run(altCmd, Map.of(), work);
        check(!altRender[0].equals("0") || !verdict46(altRender[1]).startsWith("verdict 46 admitted"), label, "(c) the CLI's jdk-closure on section 7's "
                + "plant (a), launched with -XXaltjvm=<that directory>: the render stops or row 46 is not admitted (the child would be its bin/java); "
                + "the branch: exit " + altRender[0] + ", " + stopOrVerdict(altRender[1]).replace(work.toString(), "<work>"));

        // (d) the child's own form, from a JVM with the three variables set and HotSpot's working-directory files present
        Path dir = work.resolve("f5-cwd");
        Files.createDirectories(dir);
        Files.writeString(dir.resolve(".hotspotrc"), "+UnlockDiagnosticVMOptions\n-BytecodeVerificationRemote\n");
        Files.writeString(dir.resolve(".hotspot_compiler"), "quiet\n");
        String[] form = run(List.of(javaCmd, "-XX:ActiveProcessorCount=1", "-XX:+UseSerialGC", "-cp", System.getProperty("java.class.path"),
                "achates.jdkclosure.Form2df1", "form"), Map.of("JAVA_TOOL_OPTIONS", "-XX:+UseSerialGC", "JDK_JAVA_OPTIONS", "-XX:-UsePerfData",
                "_JAVA_OPTIONS", "-Dfile.encoding=UTF-8"), dir);
        List<String> argv = form[1].lines().filter(l -> l.startsWith("arg ")).map(l -> l.substring(4)).toList();
        String exe = field(form[1], "exe "), jh = field(form[1], "javahome ");
        int cp = argv.indexOf("-cp");
        boolean shape = !argv.isEmpty() && argv.get(0).equals(Path.of(System.getProperty("java.home"), "bin", "java").toString())
                && javaHome.resolve("bin/java").toString().equals(exe)
                && javaHome.toString().equals(jh) && cp > 0 && cp == argv.size() - 3 && argv.get(argv.size() - 1).equals("achates.jdkclosure.LinkChild")
                && argv.subList(1, cp).stream().allMatch(RendererArguments::permitted)
                && argv.stream().noneMatch(a -> a.equals("-jar") || a.startsWith("@") || a.startsWith("--"));
        check(shape, label, "(d) the child's command line: the pinned java (java.home/bin/java, by /proc/<pid>/exe too), listed options only, "
                + "-cp <class path>, the main class LinkChild, no -jar, no @, no -- option; the branch: " + (exe == null ? form[1].strip() : String.join(" ", argv)));
        List<String> env = form[1].lines().filter(l -> l.startsWith("env ")).map(l -> l.substring(4)).sorted().toList();
        check(env.equals(List.of("PATH")), label, "(d) the child's environment, from a renderer whose environment sets JAVA_TOOL_OPTIONS, "
                + "JDK_JAVA_OPTIONS and _JAVA_OPTIONS: none of the three, PATH kept; the branch: " + env);
        String cwd = field(form[1], "cwd "), end = field(form[1], "closed ");
        String[] cwdFields = cwd == null ? new String[0] : cwd.split("\u0001");
        check(cwdFields.length == 3 && cwdFields[1].equals("0") && !cwdFields[0].equals(cwdFields[2]) && "0 true".equals(end), label, "(d) the child's "
                + "working directory: empty, not the renderer's (which holds .hotspotrc and .hotspot_compiler), gone once the child ended with status "
                + "0; the branch: " + (cwd == null ? form[1].strip() : String.join(", ", cwdFields).replace(work.toString(), "<work>") + "; closed " + end));

        // (e) names and failures through the child's protocol: the first request's name holds a whole forged reply line
        LinkedHashMap<String, byte[]> classes = new LinkedHashMap<>();
        int pub = Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER;
        String forged = "kotlin/review/Forged\n" + LinkChild.MARK + "0\tok\nX";
        classes.put(forged, holder(forged, pub, "sun/security/util/Cache"));
        classes.put("kotlin/review/Tab\tOk", holder("kotlin/review/Tab\tOk", pub, "java/lang/Object"));
        classes.put("kotlin/review/Cr\rLf\nFinal", holder("kotlin/review/Cr\rLf\nFinal", pub, "sun/misc/Unsafe"));
        classes.put("kotlin/review/Back\\slash\\t\\n", holder("kotlin/review/Back\\slash\\t\\n", pub, "java/lang/Object"));
        classes.put("kotlin/review/Nul\u0000Name", holder("kotlin/review/Nul\u0000Name", pub, "java/lang/Object"));
        classes.put("kotlin/review/𝔘nicode", holder("kotlin/review/𝔘nicode", pub, "kotlin/review/Absent"));
        classes.put("kotlin/review/Line Sep\u0085", holder("kotlin/review/Line Sep\u0085", pub, "java/lang/Object"));
        classes.put("kotlin/review/Lone\uD800", holder("kotlin/review/Lone\uD800", pub, "sun/security/util/Cache"));
        classes.put("kotlin/review/Ok\tfail\tX\tY", holder("kotlin/review/Ok\tfail\tX\tY", pub, "java/lang/Object"));
        classes.put("kotlin/review/CycA\n", holder("kotlin/review/CycA\n", pub, "kotlin/review/CycB\t"));
        classes.put("kotlin/review/CycB\t", holder("kotlin/review/CycB\t", pub, "kotlin/review/CycA\n"));
        ClassWriter v66 = new ClassWriter(0);
        v66.visit(66, pub, "kotlin/review/V66\r", null, "java/lang/Object", null);
        v66.visitEnd();
        classes.put("kotlin/review/V66\r", v66.toByteArray());
        classes.put("kotlin/review/Garbage\\n", "not a class file\n\u00010\tok\n".getBytes(StandardCharsets.UTF_8));
        ClassWriter bad = new ClassWriter(0);
        bad.visit(Opcodes.V1_8, pub, "kotlin/review/Verify\n", null, "java/lang/Object", null);
        MethodVisitor mv = bad.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "m", "()V", null, null);
        mv.visitCode();
        mv.visitInsn(Opcodes.IADD);
        mv.visitInsn(Opcodes.RETURN);
        mv.visitMaxs(2, 0);
        mv.visitEnd();
        bad.visitEnd();
        classes.put("kotlin/review/Verify\n", bad.toByteArray());
        classes.put("kotlin/review/Wrong\nName", holder("kotlin/review/Other", pub, "java/lang/Object"));
        classes.put("java/review/Prohibited\n", holder("java/review/Prohibited\n", pub, "java/lang/Object"));
        List<String> requests = new ArrayList<>(classes.keySet());
        requests.remove("kotlin/review/CycB\t");
        requests.add(2, "kotlin/review/Absent\n" + LinkChild.MARK + "1\tok");
        requests.add("java/lang/String");
        requests.add(forged); // asked again: a stop is not remembered as a link
        JarLinker local = new JarLinker(classes);
        LinkProcess child = new LinkProcess(classes);
        List<String> differ = new ArrayList<>(), kinds = new ArrayList<>();
        int stops = 0;
        for (String name : requests) {
            String want = linkOutcome(() -> local.link(name)), got = linkOutcome(() -> child.link(name));
            if (want.startsWith("stop")) stops++;
            Matcher cause = Pattern.compile(" / (?:[a-z]+\\.)+([A-Za-z]+): ").matcher(want);
            kinds.add(want.equals("ok") ? "ok" : cause.find() ? cause.group(1) : "stop");
            // The reply travels as UTF-8 (a lone surrogate in a message arrives as '?'), and the JVM's messages name modules and loaders by
            // identity hash: both differ between two JVMs. The message is a diagnostic; the outcome is the stop.
            if (!norm(got).equals(norm(want))) differ.add(escaped(name) + ": in this JVM " + escaped(want) + ", in the child " + escaped(got));
        }
        String ended = linkOutcome(child::close);
        check(differ.isEmpty() && ended.equals("ok") && stops >= 10, label, "(e) " + requests.size() + " requests (" + stops + " stops in this JVM), "
                + "the first naming a class whose name holds a forged ok reply: each outcome, message and cause class in the child is this JVM's, "
                + "and the child ends with status 0 (" + String.join(" ", kinds) + ")" + (differ.isEmpty() ? "" : "; differ: " + differ) + (ended.equals("ok") ? "" : "; close: " + ended));
    }

    interface Link { void run() throws Exception; }

    /** "ok", or "stop <message> / <cause class>: <cause message>" of the IOException a link (or a close) threw; anything else thrown as it is. */
    static String linkOutcome(Link link) {
        try {
            link.run();
            return "ok";
        } catch (IOException e) {
            Throwable c = e.getCause();
            return "stop " + e.getMessage() + (c == null ? "" : " / " + c.getClass().getName() + ": " + c.getMessage());
        } catch (Exception | Error e) {
            return "threw " + e;
        }
    }

    static String norm(String s) { return new String(s.getBytes(StandardCharsets.UTF_8), StandardCharsets.UTF_8).replaceAll("@(0x)?[0-9a-f]+", "@#"); }

    static String escaped(String s) {
        StringBuilder out = new StringBuilder();
        s.codePoints().forEach(c -> out.append(c >= 0x20 && c < 0x7f && c != '\\' ? Character.toString(c) : String.format("\\u%04x", c)));
        return out.toString();
    }

    /** A main jar for the link child: Main-Class LinkChild, Class-Path the CLI's class path for {@code jar}, Add-Exports java.base/sun.security.util. */
    static Path linkChildJar(String name, Path jar) throws IOException {
        java.util.jar.Manifest mf = new java.util.jar.Manifest();
        java.util.jar.Attributes a = mf.getMainAttributes();
        a.put(java.util.jar.Attributes.Name.MANIFEST_VERSION, "1.0");
        a.put(java.util.jar.Attributes.Name.MAIN_CLASS, "achates.jdkclosure.LinkChild");
        a.put(java.util.jar.Attributes.Name.CLASS_PATH, cliClassPath(jar).stream().map(e -> Path.of(e).toAbsolutePath().toUri().toString())
                .collect(Collectors.joining(" ")));
        a.putValue("Add-Exports", "java.base/sun.security.util");
        Path out = work.resolve(name + ".jar");
        try (var jo = new java.util.jar.JarOutputStream(Files.newOutputStream(out), mf)) { /* the manifest only */ }
        return out;
    }

    /** The first executable of that name on this probe's PATH (run.sh puts its class-loading wrapper first). */
    static String firstOnPath(String name) {
        for (String d : System.getenv("PATH").split(java.io.File.pathSeparator)) {
            Path p = Path.of(d.isEmpty() ? "." : d, name);
            if (Files.isRegularFile(p) && Files.isExecutable(p)) return p.toAbsolutePath().toString();
        }
        return name;
    }

    /** Runs a command with the environment's additions in a directory; returns {exit code, output with standard error}. */
    static String[] run(List<String> cmd, Map<String, String> env, Path dir) throws Exception {
        ProcessBuilder pb = new ProcessBuilder(cmd).directory(dir.toFile()).redirectErrorStream(true);
        pb.environment().keySet().removeAll(List.of("JAVA_TOOL_OPTIONS", "JDK_JAVA_OPTIONS", "_JAVA_OPTIONS"));
        pb.environment().putAll(env);
        Process p = pb.start();
        String out = new String(p.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        return new String[]{Integer.toString(p.waitFor()), out};
    }

    static String field(String out, String prefix) {
        return out.lines().filter(l -> l.startsWith(prefix)).map(l -> l.substring(prefix.length())).findFirst().orElse(null);
    }

    static String verdict46(String out) {
        return out.lines().filter(l -> l.startsWith("verdict 46 ")).findFirst().orElse("no verdict 46");
    }

    static String stopOrVerdict(String out) {
        String stop = out.lines().filter(l -> l.contains("JDK_CLOSURE") || l.contains("JDK_IMAGE")).findFirst().orElse("").strip();
        if (!stop.isEmpty()) return stop;
        String v = verdict46(out);
        return v.equals("no verdict 46") ? out.lines().filter(l -> !l.isBlank()).findFirst().orElse("(no output)").strip() : v;
    }

    // ---- the reviewer's reading of KS4's sentence -----------------------------------------------------------------------

    /**
     * 2.6.1 (KS4): a throwable class of the pinned library is modeled when its binary name meets 2.6's rule, its superclass chain
     * reaches a predefined class through classes of that library, each of those classes' constructors of L35's descriptors has L35's
     * trivial code, and the chain is clean (no class of it declares fillInStackTrace()Ljava/lang/Throwable;, and each constructor
     * links to the superclass constructor it calls). "A class of that library" is a name the pinned JVM's application loader reads
     * from the jar (KU3): not java/, not a package of the boot layer, a root entry of the jar. A class with no constructor of the
     * two descriptors gives no root either way; it counts as not modeled here, as the lifter reads "each … has".
     */
    static final class Sentence {
        final Map<String, ClassNode> jar;
        Sentence(Map<String, ClassNode> jar) { this.jar = jar; }

        static String source(Map<String, ClassNode> jar, String internal) {
            int cut = internal.lastIndexOf('/');
            String pkg = cut < 0 ? "" : internal.substring(0, cut).replace('/', '.');
            if (internal.startsWith("java/") || BOOT_PACKAGES.contains(pkg)) return jdk(internal) ? "jdk" : null;
            return jar.containsKey(internal) ? "jar" : null;
        }

        static boolean jdk(String internal) {
            try {
                Class.forName(internal.replace('/', '.'), false, ClassLoader.getPlatformClassLoader());
                return true;
            } catch (ClassNotFoundException | LinkageError e) {
                return false;
            }
        }

        String superOf(String internal) {
            String src = source(jar, internal);
            if ("jar".equals(src)) return jar.get(internal).superName;
            if ("jdk".equals(src)) {
                try {
                    Class<?> sup = Class.forName(internal.replace('/', '.'), false, ClassLoader.getPlatformClassLoader()).getSuperclass();
                    return sup == null ? null : sup.getName().replace('.', '/');
                } catch (ClassNotFoundException e) {
                    return null;
                }
            }
            return null;
        }

        boolean throwable(String internal) {
            Set<String> seen = new TreeSet<>();
            for (String c = internal; c != null && seen.add(c); c = superOf(c)) if (c.equals("java/lang/Throwable")) return true;
            return false;
        }

        static boolean nameRule(String internal) {
            return internal.matches("[A-Za-z_$][A-Za-z0-9_$]*(/[A-Za-z_$][A-Za-z0-9_$]*)*");
        }

        boolean modeled(String internal) {
            if (!"jar".equals(source(jar, internal)) || !nameRule(internal) || !throwable(internal)) return false;
            Set<String> seen = new TreeSet<>();
            for (String c = internal; ; ) {
                if (PREDEFINED.contains(c)) return true;
                if (c == null || !"jar".equals(source(jar, c)) || !seen.add(c)) return false;
                ClassNode n = jar.get(c);
                for (MethodNode mn : n.methods) if (mn.name.equals("fillInStackTrace") && mn.desc.equals("()Ljava/lang/Throwable;")) return false;
                List<MethodNode> ctors = n.methods.stream().filter(mn -> mn.name.equals("<init>") && L35.contains(mn.desc)).toList();
                if (ctors.isEmpty()) return false;
                for (MethodNode ctor : ctors) {
                    String called = trivial(n, ctor);
                    if (called == null || !links(n, ctor, called)) return false;
                }
                c = n.superName;
            }
        }

        /** L35: aload_0; then aload_1 for the String descriptor, or an ldc of a String, or nothing; invokespecial S.<init>; return. */
        static String trivial(ClassNode n, MethodNode mn) {
            if (mn.tryCatchBlocks != null && !mn.tryCatchBlocks.isEmpty()) return null;
            List<AbstractInsnNode> code = new ArrayList<>();
            for (AbstractInsnNode i : mn.instructions) if (i.getOpcode() >= 0) code.add(i);
            int k = 0;
            if (code.size() < 3 || !(code.get(k) instanceof VarInsnNode v0 && v0.getOpcode() == Opcodes.ALOAD && v0.var == 0)) return null;
            k++;
            boolean pushed = false;
            if (code.get(k) instanceof VarInsnNode v1 && v1.getOpcode() == Opcodes.ALOAD && v1.var == 1 && mn.desc.equals("(Ljava/lang/String;)V")) { pushed = true; k++; }
            else if (code.get(k) instanceof LdcInsnNode l && l.cst instanceof String) { pushed = true; k++; }
            if (k + 2 != code.size()) return null;
            if (!(code.get(k) instanceof MethodInsnNode call) || call.getOpcode() != Opcodes.INVOKESPECIAL || call.itf || !call.name.equals("<init>")
                    || !call.owner.equals(n.superName) || !call.desc.equals(pushed ? "(Ljava/lang/String;)V" : "()V")) return null;
            return code.get(k + 1).getOpcode() == Opcodes.RETURN ? call.desc : null;
        }

        /** L35 (b): S declares the constructor, not private; S is accessible to E, neither final nor an interface. */
        boolean links(ClassNode n, MethodNode ctor, String called) {
            String s = n.superName;
            if (PREDEFINED.contains(s)) return true;
            if (!"jar".equals(source(jar, s))) return false;
            ClassNode sn = jar.get(s);
            if ((sn.access & (Opcodes.ACC_FINAL | Opcodes.ACC_INTERFACE)) != 0) return false;
            boolean samePackage = pkg(n.name).equals(pkg(s));
            if ((sn.access & Opcodes.ACC_PUBLIC) == 0 && !samePackage) return false;
            for (MethodNode m : sn.methods) {
                if (m.name.equals("<init>") && m.desc.equals(called)) {
                    if ((m.access & Opcodes.ACC_PRIVATE) != 0) return false;
                    return (m.access & (Opcodes.ACC_PUBLIC | Opcodes.ACC_PROTECTED)) != 0 || samePackage;
                }
            }
            return false;
        }

        static String pkg(String internal) { int cut = internal.lastIndexOf('/'); return cut < 0 ? "" : internal.substring(0, cut); }

        TreeSet<String> modeled() {
            TreeSet<String> out = new TreeSet<>();
            for (String c : jar.keySet()) if (modeled(c)) out.add(c);
            return out;
        }

        TreeSet<String> roots() {
            TreeSet<String> out = new TreeSet<>();
            for (String c : modeled()) for (MethodNode mn : jar.get(c).methods) if (mn.name.equals("<init>") && L35.contains(mn.desc)) out.add(c + "#<init>" + mn.desc);
            return out;
        }
    }

    // ---- helpers ------------------------------------------------------------------------------------------------------

    interface Code { void write(MethodVisitor mv); }

    static Form form(ClassNode owner, String name, String desc, boolean wantStop, String what, Code code) {
        // The *Owner classes' methods are instance methods (their receivers are the forms); every other form is static.
        boolean instance = name.equals("<init>") || owner.name.endsWith("Owner");
        MethodVisitor mv = owner.visitMethod(Opcodes.ACC_PUBLIC | (instance ? 0 : Opcodes.ACC_STATIC), name, desc, null, null);
        mv.visitCode();
        code.write(mv);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        return new Form(owner.name, name, desc, wantStop, what);
    }

    static void npe(MethodVisitor mv) {
        mv.visitTypeInsn(Opcodes.NEW, "java/lang/NullPointerException");
        mv.visitInsn(Opcodes.DUP);
        mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "java/lang/NullPointerException", "<init>", "()V", false);
        mv.visitInsn(Opcodes.ATHROW);
    }

    static ClassNode cls(String name, String sup, int access) {
        ClassNode n = new ClassNode();
        n.version = Opcodes.V1_8;
        n.access = access | Opcodes.ACC_SUPER;
        n.name = name;
        n.superName = sup;
        return n;
    }

    /** A constructor of {@code desc} calling the superclass's {@code superDesc}, or (superDesc "ldc") its (String)V with an ldc. */
    static void ctor(ClassNode n, int access, String desc, String superDesc) {
        MethodVisitor mv = n.visitMethod(access, "<init>", desc, null, null);
        mv.visitCode();
        mv.visitVarInsn(Opcodes.ALOAD, 0);
        if (superDesc.equals("ldc")) {
            mv.visitLdcInsn("review");
            superDesc = "(Ljava/lang/String;)V";
        } else {
            for (int i = 1; i <= Type.getArgumentTypes(superDesc).length; i++) mv.visitVarInsn(Opcodes.ALOAD, i);
        }
        mv.visitMethodInsn(Opcodes.INVOKESPECIAL, n.superName, "<init>", superDesc, false);
        mv.visitInsn(Opcodes.RETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
    }

    /** A <clinit> that prints a line and calls Class.forName("java.lang.Object"): a reflective loader for the reach's census. */
    static void forNameInitializer(ClassNode n, String line) {
        MethodVisitor mv = n.visitMethod(Opcodes.ACC_STATIC, "<clinit>", "()V", null, null);
        mv.visitCode();
        mv.visitFieldInsn(Opcodes.GETSTATIC, "java/lang/System", "out", "Ljava/io/PrintStream;");
        mv.visitLdcInsn(line);
        mv.visitMethodInsn(Opcodes.INVOKEVIRTUAL, "java/io/PrintStream", "println", "(Ljava/lang/String;)V", false);
        mv.visitLdcInsn("java.lang.Object");
        mv.visitMethodInsn(Opcodes.INVOKESTATIC, "java/lang/Class", "forName", "(Ljava/lang/String;)Ljava/lang/Class;", false);
        mv.visitInsn(Opcodes.POP);
        mv.visitInsn(Opcodes.RETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
    }

    static void put(Map<String, byte[]> plant, ClassNode n) {
        ClassWriter w = new ClassWriter(ClassWriter.COMPUTE_FRAMES) {
            @Override protected String getCommonSuperClass(String a, String b) { return a.equals(b) ? a : "java/lang/Object"; }
        };
        n.accept(w);
        plant.put(n.name + ".class", w.toByteArray());
    }

    static byte[] bytesMaxs(ClassNode n) {
        ClassWriter w = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        n.accept(w);
        return w.toByteArray();
    }

    static ClassNode node(byte[] b) {
        ClassNode n = new ClassNode();
        new ClassReader(b).accept(n, 0);
        return n;
    }

    /** The jar's class entries parsed, by internal name (root entries only, as the listing reads them). */
    static Map<String, ClassNode> plant(Map<String, byte[]> entries) {
        Map<String, ClassNode> out = new TreeMap<>();
        entries.forEach((name, b) -> {
            if (name.endsWith(".class") && !name.startsWith("META-INF/versions/")) out.put(name.substring(0, name.length() - 6), node(b));
        });
        return out;
    }

    /** The lifter's class path of these bytes alone, every class a platform class (as LibraryRoots builds it). */
    static ClassPath jarAlone(Map<String, byte[]> entries) {
        Map<String, byte[]> binary = new TreeMap<>();
        entries.forEach((name, b) -> {
            if (name.endsWith(".class") && !name.startsWith("META-INF/versions/")) binary.put(name.substring(0, name.length() - 6).replace('/', '.'), b);
        });
        return ClassPath.ofClasses(binary, binary.keySet());
    }

    /**
     * The planted classes verify on the pinned JVM: each is defined from the jar's bytes by a loader whose parent is the platform
     * loader (the jar's other classes from the jar too) and linked without initialization (getDeclaredMethods verifies on HotSpot).
     */
    static void verified(String label, Map<String, byte[]> entries, List<String> names) {
        ClassLoader loader = new ClassLoader("review-plant", ClassLoader.getPlatformClassLoader()) {
            @Override protected Class<?> findClass(String name) throws ClassNotFoundException {
                byte[] b = entries.get(name.replace('.', '/') + ".class");
                if (b == null) throw new ClassNotFoundException(name);
                return defineClass(name, b, 0, b.length);
            }
        };
        List<String> bad = new ArrayList<>();
        for (String n : names) {
            try {
                Class.forName(n.replace('/', '.'), false, loader).getDeclaredMethods();
            } catch (Throwable t) {
                bad.add(n + ": " + t);
            }
        }
        check(bad.isEmpty(), label, "the planted classes " + names.size() + " load and verify on the pinned JVM" + (bad.isEmpty() ? "" : ": " + bad));
    }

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

    /** The CLI's roots (JdkClosureCommand: ModelRoots.all() then ModelRoots.kotlin()). */
    static List<MethodId> cliRoots() {
        List<MethodId> r = new ArrayList<>(ModelRoots.all());
        r.addAll(ModelRoots.kotlin());
        return r;
    }

    static List<String> strs(List<MethodId> l) { return l.stream().map(MethodId::toString).sorted().toList(); }

    static String diffNote(Set<String> got, Set<String> want) {
        TreeSet<String> missing = new TreeSet<>(want), extra = new TreeSet<>(got);
        missing.removeAll(got);
        extra.removeAll(want);
        return missing.isEmpty() && extra.isEmpty() ? "" : "; missing " + missing + ", extra " + extra;
    }

    /** A child JVM (the java on PATH) with the jar first on its application class path, running Witness2df1. */
    static String witness(Path jar, String... args) throws Exception {
        List<String> cmd = new ArrayList<>(List.of("java", "-XX:ActiveProcessorCount=1", "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC",
                "-XX:-UsePerfData", "-Xshare:off", "-cp", jar + ":" + toolsDir, "Witness2df1"));
        cmd.addAll(List.of(args));
        Process p = new ProcessBuilder(cmd).redirectErrorStream(true).start();
        String out = new String(p.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        p.waitFor();
        return out;
    }
}
