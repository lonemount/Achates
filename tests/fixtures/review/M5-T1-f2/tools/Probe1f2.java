package review;

import achates.ir.Ir;
import achates.lift.ClassPath;
import achates.lift.LiftFailure;
import achates.lift.Lifter;
import achates.structure.Structurer;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.lang.reflect.Field;
import java.net.URI;
import java.nio.charset.StandardCharsets;
import java.nio.file.FileSystem;
import java.nio.file.FileSystems;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;
import java.util.Set;
import java.util.TreeMap;
import java.util.jar.JarEntry;
import java.util.jar.JarFile;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;
import javax.tools.JavaCompiler;
import javax.tools.JavaFileObject;
import javax.tools.SimpleJavaFileObject;
import javax.tools.StandardJavaFileManager;
import javax.tools.ToolProvider;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.tree.ClassNode;

/**
 * The reviewer's probes of M5-T1-f2, the class-file reader's checks CF1 to CF4 (docs/reviews/M5-T1-f2.md). Usage:
 * {@code java review.Probe1f2 <repo root> <scratch> [--deep]}. Lines: {@code ok …}, {@code FAIL …}, {@code note …}, and {@code sum …},
 * which are also written to {@code <scratch>/summary.txt} for run.sh to compare with the pin. The judges:
 * <ol>
 *   <li>CF1 against HotSpot and the second reading ({@link Reader2}): an unused CONSTANT_Utf8 entry of every byte string of a sample
 *       (all one-byte strings, every second byte after thirteen leads, three-byte forms around the boundaries, surrogate pairs, seeded
 *       random strings), at 45.3, 47.0, 48.0 and 65.0. The product stops exactly when the second reading says the entry is not
 *       standard; from 48 HotSpot's {@code defineClass} accepts exactly the standard ones (its own check, JVMS 4.4.7 with
 *       {@code version_leq_47} off); at 47 and below it accepts some that are not (the overlong forms), and those the product stops: CF1
 *       is the only guard there.
 *   <li>CF1 at a name that is used: F7's twin (two fields "A", one of them overlong) at 47, which HotSpot loads as two fields.
 *   <li>CF2 against HotSpot: two members of one name and descriptor whatever their flags (HotSpot's {@code ClassFormatError} "Duplicate
 *       …"), and the controls of another descriptor or name; the product, the second reading and HotSpot agree on each.
 *   <li>CF4, the 30 attributes of Table 4.7-B in each of the five tables (class, field, method, Code, record component), just below their
 *       version (minor 0 and 65535 where the major is below) and at it: the product against the second reading's own copy of the table.
 *   <li>CF3: five bad classes (an overlong name at 47, a field twice, NestHost at 54, Code at 45.2, StackMapTable at 49) as an unrelated
 *       class, as the entry's class and as a callee's class, through every entrance of the lifter (the straight-line API, the block form and
 *       the document, M3 and M4, closure off and on) and over in-memory, directory and (deep) jar class paths: each run stops with a
 *       {@code LiftFailure} that names the bad class first; the same runs with a standard class in its place do not fail.
 *   <li>CF3 by name (round 2): a class-path file with a field twice, named like a class of the image, like a class of an incubator module
 *       that the boot layer does not resolve, like no class in a package of a module, like a class of the tool, and p.Bad, against a plain
 *       {@code java -cp} JVM's application loader ({@link AppLoad}): each file that loader reads stops every entrance, naming it.
 *   <li>Mutations of real class files (javac at releases 8, 11, 17 and 21, classes of the JDK's image, of the pinned Kotlin standard
 *       library): truncations, flipped bytes, overwritten u2s, and every version from 44 to 66 with minors 0, 1, 2, 3 and 65535. Whatever
 *       the product accepts the second reading accepts; whatever the second reading accepts and the product stops, ASM alone cannot read;
 *       nothing but a parse or a {@code LiftFailure} comes out.
 * </ol>
 */
public final class Probe1f2 {
    private static int oks;
    private static int fails;
    private static final List<String> sums = new ArrayList<>();
    private static boolean deep;
    private static Path tmp;

    private static final int PUBLIC_SUPER = 0x0021;
    private static final int STATIC = 0x0008;
    private static final int PUBLIC = 0x0001;
    private static final int PRIVATE = 0x0002;
    private static final int ABSTRACT = 0x0400;

    private Probe1f2() {}

    public static void main(String[] args) throws Exception {
        Path root = Path.of(args[0]).toAbsolutePath().normalize();
        tmp = Path.of(args[1]).toAbsolutePath().normalize();
        deep = Arrays.asList(args).contains("--deep");
        System.out.println("== 1. CF1 against HotSpot and the second reading (an unused CONSTANT_Utf8 entry)");
        cf1();
        System.out.println("== 2. CF1 at a used name: F7's twin");
        twin();
        System.out.println("== 3. CF2 against HotSpot and the second reading");
        cf2();
        System.out.println("== 4. CF4: Table 4.7-B in the five tables, just below and at each version");
        cf4();
        System.out.println("== 5. CF3: every entrance, every placement, in-memory, directory" + (deep ? " and jar" : "") + " class paths");
        cf3();
        System.out.println("== 5b. CF3's reach by name: the index's skip of the image's names against the program's application loader");
        jdkNames();
        System.out.println("== 6. mutations of real class files against the second reading and ASM");
        mutations(root);
        System.out.println("== 7. note N2: ASM reads the attribute StackMap (CLDC's, outside Table 4.7-B) as frames; HotSpot reads no StackMap");
        stackMap();
        Files.write(tmp.resolve("summary.txt"), (String.join("\n", sums) + "\n").getBytes(StandardCharsets.UTF_8));
        System.out.println(oks + " ok, " + fails + " FAIL");
        System.exit(fails == 0 ? 0 : 1);
    }

    private static void ok(String what) {
        oks++;
        System.out.println("ok   " + what);
    }

    private static void fail(String what) {
        fails++;
        System.out.println("FAIL " + what);
    }

    private static void sum(String line) {
        sums.add(line);
        System.out.println("sum  " + line);
    }

    // ---- the product's reader, HotSpot's ----

    /** The product's outcome on one class file read alone: null when it parses, else the failure's message. */
    private static String product(String binaryName, byte[] bytes) {
        try {
            Lifter.methods(ClassPath.ofClasses(Map.of(binaryName, bytes)), binaryName);
            return null;
        } catch (LiftFailure e) {
            return e.getMessage();
        } catch (Exception | StackOverflowError e) {
            return "OTHER " + e;
        }
    }

    /** A loader whose parent is the bootstrap loader; each class it defines has its own name. */
    private static final class Loader extends ClassLoader {
        Loader() {
            super(null);
        }

        /** Null when HotSpot defines the class, else the error's text. */
        String define(String name, byte[] b) {
            try {
                defineClass(name, b, 0, b.length);
                return null;
            } catch (LinkageError e) {
                return e.getClass().getSimpleName() + ": " + e.getMessage();
            }
        }
    }

    private static int serial;

    private static String fresh(String stem) {
        return stem + (serial++);
    }

    // ---- 1. CF1 ----

    private static void cf1() {
        List<byte[]> inputs = new ArrayList<>();
        for (int a = 0; a < 256; a++) {
            inputs.add(Raw.bytes(a));
        }
        int[] leads = {0x00, 0x01, 0x7f, 0x80, 0xbf, 0xc0, 0xc1, 0xc2, 0xdf, 0xe0, 0xef, 0xf0, 0xff};
        for (int a = deep ? 0 : -1; a < (deep ? 256 : 0); a++) {
            for (int b = 0; b < 256; b++) {
                inputs.add(Raw.bytes(a, b));
            }
        }
        if (!deep) {
            for (int a : leads) {
                for (int b = 0; b < 256; b++) {
                    inputs.add(Raw.bytes(a, b));
                }
            }
        }
        int[] threeLeads = deep ? range(0xe0, 0xef) : new int[] {0xe0, 0xe1, 0xec, 0xed, 0xee, 0xef, 0xc0, 0xc2, 0xf0};
        int[] seconds = deep ? range(0x00, 0xff) : new int[] {0x00, 0x7f, 0x80, 0x9f, 0xa0, 0xbf, 0xc0, 0xff};
        for (int a : threeLeads) {
            for (int b : seconds) {
                for (int c : new int[] {0x00, 0x7f, 0x80, 0xbf, 0xc0, 0xff}) {
                    inputs.add(Raw.bytes(a, b, c));
                }
            }
        }
        inputs.add(Raw.bytes(0xed, 0xa0, 0x80, 0xed, 0xb0, 0x80));       // a supplementary character's surrogate pair
        inputs.add(Raw.bytes(0xed, 0xaf, 0xbf, 0xed, 0xbf, 0xbf));
        inputs.add(Raw.bytes(0xed, 0xb0, 0x80, 0xed, 0xa0, 0x80));       // the pair reversed: two lone surrogates
        inputs.add(Raw.bytes(0xf0, 0x90, 0x80, 0x80));                   // standard UTF-8 of U+10000: not modified UTF-8
        inputs.add(Raw.bytes(0x41, 0xc0, 0x80, 0x42));                   // U+0000 inside
        inputs.add(Raw.bytes(0x41, 0xc2));                               // cut short at the end of the entry
        inputs.add(Raw.bytes(0x41, 0xe1, 0x80));
        inputs.add(Raw.bytes());                                         // the empty string
        Random random = new Random(20261009L);
        int[] alphabet = {0x00, 0x01, 0x41, 0x7f, 0x80, 0x81, 0x9f, 0xa0, 0xaf, 0xb0, 0xbf, 0xc0, 0xc1, 0xc2, 0xdf, 0xe0, 0xe1, 0xed, 0xef,
                0xf0, 0xf8, 0xff};
        for (int i = 0; i < (deep ? 40000 : 2000); i++) {
            byte[] s = new byte[1 + random.nextInt(7)];
            for (int j = 0; j < s.length; j++) {
                s[j] = (byte) (random.nextInt(4) == 0 ? random.nextInt(256) : alphabet[random.nextInt(alphabet.length)]);
            }
            inputs.add(s);
        }
        int[][] versions = {{45, 3}, {47, 0}, {48, 0}, {65, 0}};
        for (int[] v : versions) {
            Loader loader = new Loader();
            int standard = 0;
            int stops = 0;
            int hotspot = 0;
            int onlyGuard = 0;
            int bad = 0;
            int defined = 0;
            for (byte[] input : inputs) {
                if (++defined % 5000 == 0) {
                    loader = new Loader(); // the classes of the last loader can be unloaded
                }
                String name = fresh("p.U");
                Raw r = new Raw();
                r.rawUtf(input);
                byte[] cf = r.build(v[0], v[1], PUBLIC_SUPER, name.replace('.', '/'), "java/lang/Object");
                boolean std = Reader2.standard(input, 0, input.length);
                String p = product(name, cf);
                String h = loader.define(name, cf);
                standard += std ? 1 : 0;
                stops += p != null ? 1 : 0;
                hotspot += h == null ? 1 : 0;
                String what = "CF1 " + v[0] + "." + v[1] + " " + hex(input);
                if (p != null && p.startsWith("OTHER ")) {
                    bad++;
                    if (bad <= 5) {
                        fail(what + ": the product ends with " + p);
                    }
                } else if ((p == null) != std) {
                    bad++;
                    if (bad <= 5) {
                        fail(what + ": the second reading says " + (std ? "standard" : "not standard") + ", the product " + (p == null ? "parses" : "stops: " + p));
                    }
                } else if (p != null && !p.startsWith(name + "#*: ")) {
                    bad++;
                    if (bad <= 5) {
                        fail(what + ": the failure does not name the class first: " + p);
                    }
                }
                if (h != null && !(h.startsWith("ClassFormatError: Illegal UTF8 string in constant pool"))) {
                    bad++;
                    if (bad <= 5) {
                        fail(what + ": HotSpot refuses the probe class for another reason: " + h);
                    }
                } else if (v[0] >= 48 && (h == null) != std) {
                    bad++;
                    if (bad <= 5) {
                        fail(what + ": HotSpot at " + v[0] + " " + (h == null ? "accepts" : "refuses") + " what the second reading calls " + (std ? "standard" : "not standard"));
                    }
                } else if (v[0] < 48 && std && h != null) {
                    bad++;
                    if (bad <= 5) {
                        fail(what + ": HotSpot at " + v[0] + " refuses a standard string: " + h);
                    }
                } else if (v[0] < 48 && !std && h == null) {
                    onlyGuard++;
                }
            }
            if (bad == 0) {
                ok("CF1 at " + v[0] + "." + v[1] + ": " + inputs.size() + " entries: the product stops exactly the " + (inputs.size() - standard)
                        + " that are not standard, naming the class; HotSpot " + (v[0] >= 48 ? "accepts exactly the standard ones"
                        : "accepts every standard one and " + onlyGuard + " that are not (overlong: CF1 is the only guard)"));
            } else {
                fail("CF1 at " + v[0] + "." + v[1] + ": " + bad + " entries judged otherwise (the first five above)");
            }
            if (v[0] < 48 && onlyGuard == 0) {
                fail("CF1 at " + v[0] + "." + v[1] + ": HotSpot accepted no non-standard entry, so the sample shows nothing of CF1 below 48");
            }
            sum("cf1 " + v[0] + "." + v[1] + ": " + inputs.size() + " entries, " + standard + " standard, " + stops + " stopped, " + hotspot
                    + " defined by HotSpot, " + onlyGuard + " overlong defined by HotSpot and stopped");
        }
    }

    // ---- 2. F7's twin ----

    private static void twin() throws Exception {
        for (int major : new int[] {47, 48}) {
            String name = fresh("p.Twin");
            Raw r = new Raw();
            r.fields.add(new Raw.Member(PUBLIC | STATIC, r.utf("A"), r.utf("[I"), List.of()));
            r.fields.add(new Raw.Member(PUBLIC | STATIC, r.rawUtf(Raw.bytes(0xc1, 0x81)), r.utf("[I"), List.of()));
            byte[] cf = r.build(major, 0, PUBLIC_SUPER, name.replace('.', '/'), "java/lang/Object");
            Loader loader = new Loader();
            String h = loader.define(name, cf);
            String hs;
            if (h == null) {
                Field[] fs = Class.forName(name, false, loader).getDeclaredFields();
                hs = "HotSpot loads " + fs.length + " fields named " + Arrays.stream(fs).map(Field::getName).toList();
            } else {
                hs = "HotSpot: " + h.replaceAll(" in class file .*", "");
            }
            String p = product(name, cf);
            Reader2.Verdict v = Reader2.read(cf);
            if (p != null && p.contains("CF1") && v.kind() == Reader2.Kind.CF1 && (major == 47) == (h == null)) {
                ok("twin at " + major + ": the product stops (CF1); " + hs);
            } else {
                fail("twin at " + major + ": product " + p + ", second reading " + v + ", " + hs);
            }
            sum("twin " + major + ": " + hs + "; product " + (p == null ? "parses" : "stops (CF1)"));
        }
    }

    // ---- 3. CF2 ----

    private record Spec(String what, int major, boolean abstractClass, List<String[]> fields, List<String[]> methods) {}

    private static void cf2() {
        List<Spec> specs = new ArrayList<>();
        for (int major : new int[] {45, 47, 52, 65}) {
            specs.add(new Spec("field x:I twice", major, false, List.of(f(PUBLIC, "x", "I"), f(PUBLIC, "x", "I")), List.of()));
            specs.add(new Spec("field x:I, static and instance", major, false, List.of(f(PUBLIC, "x", "I"), f(PRIVATE | STATIC, "x", "I")), List.of()));
            specs.add(new Spec("field x:I, y:I, x:I", major, false, List.of(f(PUBLIC, "x", "I"), f(PUBLIC, "y", "I"), f(PUBLIC, "x", "I")), List.of()));
            specs.add(new Spec("field x:I and x:J (control)", major, false, List.of(f(PUBLIC, "x", "I"), f(PUBLIC, "x", "J")), List.of()));
            specs.add(new Spec("field x:I and X:I (control)", major, false, List.of(f(PUBLIC, "x", "I"), f(PUBLIC, "X", "I")), List.of()));
            specs.add(new Spec("field m:I and method m()I (control)", major, false, List.<String[]>of(f(PUBLIC, "m", "I")), List.<String[]>of(f(PUBLIC | STATIC, "m", "()I"))));
            specs.add(new Spec("method m()V twice, static", major, false, List.of(), List.of(f(PUBLIC | STATIC, "m", "()V"), f(PUBLIC | STATIC, "m", "()V"))));
            specs.add(new Spec("method m()V, static and instance", major, false, List.of(), List.of(f(PUBLIC | STATIC, "m", "()V"), f(PUBLIC, "m", "()V"))));
            specs.add(new Spec("method m()V twice, abstract", major, true, List.of(), List.of(f(PUBLIC | ABSTRACT, "m", "()V"), f(PUBLIC | ABSTRACT, "m", "()V"))));
            specs.add(new Spec("method <init>()V twice", major, false, List.of(), List.of(f(PUBLIC, "<init>", "()V"), f(PRIVATE, "<init>", "()V"))));
            specs.add(new Spec("method <clinit>()V twice", major, false, List.of(), List.of(f(STATIC, "<clinit>", "()V"), f(STATIC, "<clinit>", "()V"))));
            specs.add(new Spec("method m()V and m()I (control)", major, false, List.of(), List.of(f(PUBLIC | STATIC, "m", "()V"), f(PUBLIC | STATIC, "m", "()I"))));
            specs.add(new Spec("method m(I)V and m(J)V (control)", major, false, List.of(), List.of(f(PUBLIC | STATIC, "m", "(I)V"), f(PUBLIC | STATIC, "m", "(J)V"))));
        }
        int dups = 0;
        int bad = 0;
        for (Spec s : specs) {
            String name = fresh("p.D");
            Raw r = new Raw();
            for (String[] x : s.fields()) {
                r.fields.add(new Raw.Member(Integer.parseInt(x[0]), r.utf(x[1]), r.utf(x[2]), List.of()));
            }
            for (String[] x : s.methods()) {
                int access = Integer.parseInt(x[0]);
                List<Raw.Attr> attrs = new ArrayList<>();
                if ((access & ABSTRACT) == 0) {
                    byte[] code = x[2].endsWith("I") ? Raw.bytes(0x03, 0xac) : Raw.bytes(0xb1); // iconst_0; ireturn, or return
                    int locals = ((access & STATIC) != 0 ? 0 : 1) + (x[2].startsWith("(J") ? 2 : x[2].startsWith("(I") ? 1 : 0);
                    if (x[1].equals("<init>")) {
                        code = Raw.bytes(0x2a, 0xb7, 0, 0, 0xb1); // aload_0; invokespecial Object.<init>; return
                        int ref = r.methodRef("java/lang/Object", "<init>", "()V");
                        code[2] = (byte) (ref >> 8);
                        code[3] = (byte) ref;
                    }
                    attrs.add(r.attr("Code", Raw.code(1, Math.max(locals, 1), code, List.of())));
                }
                r.methods.add(new Raw.Member(access, r.utf(x[1]), r.utf(x[2]), attrs));
            }
            byte[] cf = r.build(s.major(), s.major() == 45 ? 3 : 0, PUBLIC_SUPER | (s.abstractClass() ? ABSTRACT : 0), name.replace('.', '/'), "java/lang/Object");
            boolean dup = !s.what().endsWith("(control)");
            dups += dup ? 1 : 0;
            String h = new Loader().define(name, cf);
            String p = product(name, cf);
            Reader2.Verdict v = Reader2.read(cf);
            boolean hs = h != null && h.startsWith("ClassFormatError: Duplicate " + (s.what().startsWith("field") ? "field" : "method") + " name");
            boolean ps = p != null && p.startsWith(name + "#*: ") && p.contains("CF2");
            boolean rs = v.kind() == Reader2.Kind.CF2;
            String what = "CF2 " + s.major() + " " + s.what();
            if (hs == dup && ps == dup && rs == dup && (dup || (h == null && p == null && v.kind() == Reader2.Kind.ACCEPT))) {
                ok(what + ": " + (dup ? "HotSpot, the second reading and the product stop" : "HotSpot defines it, both readers parse it"));
            } else {
                bad++;
                fail(what + ": HotSpot " + h + "; product " + p + "; second reading " + v);
            }
        }
        sum("cf2: " + specs.size() + " classes, " + dups + " with a member twice, " + bad + " judged otherwise");
    }

    private static String[] f(int access, String name, String descriptor) {
        return new String[] {String.valueOf(access), name, descriptor};
    }

    // ---- 4. CF4 ----

    private static final List<String> LOCATIONS = List.of("class", "field", "method", "Code", "component");

    /** A payload of the attribute that ASM reads without failing where it reads it (JVMS 4.7's layouts, all counts zero). */
    private static byte[] payload(String attribute, Raw r) {
        return switch (attribute) {
            case "ConstantValue" -> Raw.u2s(r.integer(1));
            case "Code" -> Raw.code(0, 0, Raw.bytes(0xb1), List.of());
            case "SourceFile" -> Raw.u2s(r.utf("S.java"));
            case "EnclosingMethod" -> Raw.u2s(r.cls("p/Outer"), 0);
            case "Signature" -> Raw.u2s(r.utf("Ljava/lang/Object;"));
            case "SourceDebugExtension" -> Raw.bytes(0x78);
            case "RuntimeVisibleParameterAnnotations", "RuntimeInvisibleParameterAnnotations", "MethodParameters" -> Raw.bytes(0);
            case "AnnotationDefault" -> {
                int i = r.integer(1);
                yield Raw.bytes('I', i >> 8, i & 0xff);
            }
            case "Module" -> Raw.u2s(r.module("m"), 0, 0, 0, 0, 0, 0, 0);
            case "ModuleMainClass" -> Raw.u2s(r.cls("p/Main"));
            case "NestHost" -> Raw.u2s(r.cls("p/Host"));
            case "Synthetic", "Deprecated" -> new byte[0];
            default -> Raw.u2s(0); // Exceptions, LineNumberTable, LocalVariable(Type)Table, InnerClasses, the annotations, StackMapTable,
                                   // BootstrapMethods, the type annotations, ModulePackages, NestMembers, Record, PermittedSubclasses
        };
    }

    /** A class with the attribute {@code attribute} in the table {@code location}, at {@code major.minor}. */
    private static byte[] cf4Class(String name, String attribute, String location, int major, int minor) {
        Raw r = new Raw();
        Raw.Attr probe = r.attr(attribute, payload(attribute, r));
        List<Raw.Attr> field = location.equals("field") ? List.of(probe) : List.of();
        r.fields.add(new Raw.Member(PUBLIC | STATIC, r.utf("f"), r.utf("I"), field));
        boolean concrete = location.equals("Code") || (location.equals("method") && attribute.equals("Code"));
        List<Raw.Attr> method = new ArrayList<>();
        if (location.equals("Code")) {
            method.add(r.attr("Code", Raw.code(0, 0, Raw.bytes(0xb1), List.of(probe))));
        } else if (location.equals("method")) {
            method.add(probe);
        }
        r.methods.add(new Raw.Member(PUBLIC | STATIC | (concrete ? 0 : ABSTRACT), r.utf("m"), r.utf("()V"), method));
        if (location.equals("class")) {
            r.attributes.add(probe);
        } else if (location.equals("component")) {
            ByteArrayOutputStream rec = new ByteArrayOutputStream();
            Raw.u2(rec, 1);
            Raw.u2(rec, r.utf("c"));
            Raw.u2(rec, r.utf("I"));
            Raw.attributes(rec, List.of(probe));
            r.attributes.add(r.attr("Record", rec.toByteArray()));
        }
        return r.build(major, minor, PUBLIC_SUPER | (concrete ? 0 : ABSTRACT), name.replace('.', '/'), "java/lang/Object");
    }

    private static void cf4() {
        int cases = 0;
        int stops = 0;
        int bad = 0;
        List<String> names = new ArrayList<>(Reader2.TABLE.keySet());
        Collections.sort(names);
        for (String a : names) {
            int[] first = Reader2.TABLE.get(a);
            for (String location : LOCATIONS) {
                List<int[]> versions = new ArrayList<>(); // {major, minor, 1 when the version is below the attribute's}
                int[] floor = location.equals("component") ? new int[] {60, 0} : new int[] {45, 3};
                int[] at = before(first, floor) ? floor : first;
                versions.add(new int[] {at[0], at[1], 0});
                if (first[1] == 3) {
                    versions.add(new int[] {45, 2, 1});
                    versions.add(new int[] {45, 0, 1});
                } else {
                    versions.add(new int[] {first[0] - 1, 0, 1});
                    versions.add(new int[] {first[0] - 1, 65535, 1});
                }
                for (int[] v : versions) {
                    if (v[2] == 1 && before(new int[] {v[0], v[1]}, floor) && location.equals("component")) {
                        continue; // no Record below 60: a component table cannot stand below the floor
                    }
                    cases++;
                    String name = fresh("p.A");
                    byte[] cf = cf4Class(name, a, location, v[0], v[1]);
                    Reader2.Verdict r2 = Reader2.read(cf);
                    String p = product(name, cf);
                    boolean expectStop = v[2] == 1 || r2.kind() != Reader2.Kind.ACCEPT;
                    String what = "CF4 " + a + " in " + location + " at " + v[0] + "." + v[1];
                    stops += p != null ? 1 : 0;
                    boolean agree = (p == null) == (r2.kind() == Reader2.Kind.ACCEPT) && (r2.kind() == Reader2.Kind.ACCEPT || r2.kind() == Reader2.Kind.CF4)
                            && (p == null || (p.startsWith(name + "#*: ") && p.contains("CF4") && p.contains(r2.detail().substring(0, r2.detail().indexOf(' ')))))
                            && (v[2] == 1) == (p != null);
                    if (!agree || !expectStop == (p != null)) {
                        bad++;
                        fail(what + ": second reading " + r2 + ", product " + (p == null ? "parses" : p));
                    }
                }
            }
        }
        if (bad == 0) {
            ok("CF4: " + cases + " class files (30 attributes, five tables, below and at): the product stops exactly the " + stops
                    + " below their version, naming the attribute, and parses the others");
        }
        sum("cf4: " + cases + " class files, " + stops + " stopped, " + bad + " judged otherwise");
    }

    private static boolean before(int[] v, int[] w) {
        return v[0] < w[0] || (v[0] == w[0] && v[1] < w[1]);
    }

    // ---- 5. CF3 ----

    private static final String[] KINDS = {"ovl47", "dup", "nest54", "code452", "smt49"};

    /** p/Bad of a kind (or "good"), with a static h()I that returns 1 wherever the version allows code. */
    private static byte[] bad(String kind) {
        Raw r = new Raw();
        int major = switch (kind) {
            case "ovl47" -> 47;
            case "nest54" -> 54;
            case "code452" -> 45;
            case "smt49" -> 49;
            default -> 52;
        };
        int minor = kind.equals("code452") ? 2 : 0;
        if (kind.equals("ovl47")) {
            r.fields.add(new Raw.Member(PUBLIC | STATIC, r.rawUtf(Raw.bytes(0xc1, 0x81)), r.utf("I"), List.of()));
        }
        if (kind.equals("dup")) {
            r.fields.add(new Raw.Member(PUBLIC | STATIC, r.utf("x"), r.utf("I"), List.of()));
            r.fields.add(new Raw.Member(PUBLIC | STATIC, r.utf("x"), r.utf("I"), List.of()));
        }
        List<Raw.Attr> inner = kind.equals("smt49") ? List.of(r.attr("StackMapTable", Raw.u2s(0))) : List.of();
        r.methods.add(new Raw.Member(PUBLIC | STATIC, r.utf("h"), r.utf("()I"), List.of(r.attr("Code", Raw.code(1, 0, Raw.bytes(0x04, 0xac), inner)))));
        if (kind.equals("nest54")) {
            r.attributes.add(r.attr("NestHost", Raw.u2s(r.cls("p/Host"))));
        }
        return r.build(major, minor, PUBLIC_SUPER, "p/Bad", "java/lang/Object");
    }

    /** p/Entry: f()I returns 1; g()I returns p.Bad.h(). */
    private static byte[] entry() {
        Raw r = new Raw();
        r.methods.add(new Raw.Member(PUBLIC | STATIC, r.utf("f"), r.utf("()I"), List.of(r.attr("Code", Raw.code(1, 0, Raw.bytes(0x04, 0xac), List.of())))));
        int ref = r.methodRef("p/Bad", "h", "()I");
        r.methods.add(new Raw.Member(PUBLIC | STATIC, r.utf("g"), r.utf("()I"),
                List.of(r.attr("Code", Raw.code(1, 0, Raw.bytes(0xb8, ref >> 8, ref & 0xff, 0xac), List.of())))));
        return r.build(52, 0, PUBLIC_SUPER, "p/Entry", "java/lang/Object");
    }

    private interface Entrance {
        void run(ClassPath cp, List<String> entries) throws Exception;
    }

    private static final Map<String, Entrance> ENTRANCES = new LinkedHashMap<>();

    static {
        ENTRANCES.put("lift", (cp, e) -> Lifter.lift(cp, e, Ir.Compiler.javac));
        for (Lifter.Dialect d : Lifter.Dialect.values()) {
            for (boolean closure : new boolean[] {false, true}) {
                ENTRANCES.put("liftBlocks " + d + (closure ? " closure" : ""), (cp, e) -> Lifter.liftBlocks(cp, e, Ir.Compiler.javac, closure, d));
                ENTRANCES.put("liftDocument " + d + (closure ? " closure" : ""),
                        (cp, e) -> Lifter.liftDocument(cp, e, Ir.Compiler.javac, closure, Structurer::structure, d));
            }
        }
    }

    private static void cf3() throws Exception {
        Map<String, String> placements = new LinkedHashMap<>();
        placements.put("unrelated", "p.Entry#f()I");
        placements.put("entry", "p.Bad#h()I");
        placements.put("callee", "p.Entry#g()I");
        List<String> kinds = new ArrayList<>(List.of(KINDS));
        kinds.add("good");
        int runs = 0;
        int stops = 0;
        int bad = 0;
        List<String> cpKinds = deep ? List.of("memory", "dir", "jar") : List.of("memory", "dir");
        for (String cpKind : cpKinds) {
            for (String kind : kinds) {
                Map<String, byte[]> classes = new TreeMap<>(Map.of("p.Entry", entry(), "p.Bad", bad(kind)));
                ClassPath cp = classPath(cpKind, kind, classes);
                for (Map.Entry<String, String> pl : placements.entrySet()) {
                    for (Map.Entry<String, Entrance> en : ENTRANCES.entrySet()) {
                        runs++;
                        String what = "CF3 " + cpKind + " " + kind + " " + pl.getKey() + " " + en.getKey();
                        String outcome;
                        try {
                            en.getValue().run(cp, List.of(pl.getValue()));
                            outcome = null;
                        } catch (LiftFailure e) {
                            outcome = e.getMessage();
                        } catch (Exception | StackOverflowError e) {
                            outcome = "OTHER " + e;
                        }
                        if (kind.equals("good")) {
                            if (outcome != null) {
                                bad++;
                                fail(what + ": the control fails: " + outcome);
                            }
                            continue;
                        }
                        stops += outcome != null ? 1 : 0;
                        if (outcome == null || !(outcome.startsWith("p.Bad: ") || outcome.startsWith("p.Bad#"))
                                || !(outcome.contains("CF1") || outcome.contains("CF2") || outcome.contains("CF4"))) {
                            bad++;
                            fail(what + ": " + (outcome == null ? "the run does not stop" : "the run stops otherwise: " + outcome));
                        }
                    }
                }
            }
        }
        if (bad == 0) {
            ok("CF3: " + runs + " runs (" + cpKinds + ", five bad classes and a standard one, three placements, " + ENTRANCES.size()
                    + " entrances): each run with a bad class stops naming it, by its rule; each control runs");
        }
        sum("cf3: " + runs + " runs, " + stops + " stopped, " + bad + " judged otherwise");
        // The pinned Kotlin standard library is a platform element: the index leaves it out, and a class of it is read when a rule
        // reads it. A note, not a check of the text (the pinned jar is byte-equal to the one measured, 995 classes, none stops).
        for (String placement : List.of("unrelated", "callee")) {
            Map<String, byte[]> classes = new TreeMap<>(Map.of("p.Entry", entry(), "p.Bad", bad("dup")));
            String outcome;
            try {
                Lifter.liftDocument(ClassPath.ofClasses(classes, Set.of("p.Bad")), List.of(placements.get(placement)), Ir.Compiler.javac, true,
                        Structurer::structure, Lifter.Dialect.M4);
                outcome = "the run does not stop";
            } catch (LiftFailure e) {
                outcome = "stops: " + e.getMessage();
            }
            sum("cf3 platform dup " + placement + ": " + outcome);
        }
    }

    private static ClassPath classPath(String cpKind, String kind, Map<String, byte[]> classes) throws IOException {
        if (cpKind.equals("memory")) {
            return ClassPath.ofClasses(classes);
        }
        Path dir = Files.createDirectories(tmp.resolve("cf3").resolve(kind));
        for (Map.Entry<String, byte[]> e : classes.entrySet()) {
            Path f = dir.resolve(e.getKey().replace('.', '/') + ".class");
            Files.createDirectories(f.getParent());
            Files.write(f, e.getValue());
        }
        if (cpKind.equals("dir")) {
            return ClassPath.of(List.of(dir));
        }
        Path jar = tmp.resolve("cf3").resolve(kind + ".jar");
        try (ZipOutputStream z = new ZipOutputStream(Files.newOutputStream(jar))) {
            for (Map.Entry<String, byte[]> e : classes.entrySet()) {
                z.putNextEntry(new ZipEntry(e.getKey().replace('.', '/') + ".class"));
                z.write(e.getValue());
                z.closeEntry();
            }
        }
        return ClassPath.of(List.of(jar));
    }

    // ---- 5b. CF3's reach by name (round 2) ----

    /**
     * Class-path files that hold a field twice, named: like classes of the image in modules of the boot layer (java.base and java.desktop
     * to the boot loader, java.sql to the platform loader), like a class of the image in a module that the boot layer does not resolve (an
     * incubator), like no class of the image in a package of each, like a class of the tool's own class path, and p.Bad.
     */
    private static final String[] NAMES = {"java.lang.Math", "java.sql.Date", "javax.swing.JButton", "jdk.incubator.vector.IntVector",
        "jdk.incubator.vector.Mine", "java.lang.Mine", "javax.swing.Mine", "jdk.internal.misc.Mine", "org.objectweb.asm.ClassReader", "p.Bad"};

    /** A class {@code internalName} with the static field x:I twice. */
    private static byte[] dupNamed(String internalName) {
        Raw r = new Raw();
        r.fields.add(new Raw.Member(PUBLIC | STATIC, r.utf("x"), r.utf("I"), List.of()));
        r.fields.add(new Raw.Member(PUBLIC | STATIC, r.utf("x"), r.utf("I"), List.of()));
        return r.build(52, 0, PUBLIC_SUPER, internalName, "java/lang/Object");
    }

    private static void writeClasses(Path dir, Map<String, byte[]> classes) throws IOException {
        for (Map.Entry<String, byte[]> e : classes.entrySet()) {
            Path f = dir.resolve(e.getKey().replace('.', '/') + ".class");
            Files.createDirectories(f.getParent());
            Files.write(f, e.getValue());
        }
    }

    /**
     * Since M6-T2g the index reads every class file of every element through the shared reader (2.6, "Stops and their order"; CP4 reads
     * every position), so a class-path file named like a class of the image stops the run too; before it the index skipped such a file
     * (World.jdkClass: a jrt resource of the tool's system loader). Judge by the program's own JVM: a plain {@code java -cp} JVM asks its
     * application loader for each name (tools/AppLoad.java).
     * Each file that loader reads (HotSpot's ClassFormatError of the duplicate, or the class defined from the class path) must stop every
     * entrance, naming the class first, by CF2: otherwise the program runs a class file that the index never parsed. Where the loader never
     * reads the file (a class of the image, or a package of a module of the boot layer), the outcome is pinned and not judged: a stop there
     * is the sound direction. The entrances must agree on every name.
     */
    private static void jdkNames() throws Exception {
        Path all = Files.createDirectories(tmp.resolve("names").resolve("all"));
        Map<String, byte[]> every = new TreeMap<>();
        for (String n : NAMES) {
            every.put(n, dupNamed(n.replace('.', '/')));
        }
        writeClasses(all, every);
        String tools = Path.of(Probe1f2.class.getProtectionDomain().getCodeSource().getLocation().toURI()).toString();
        List<String> command = new ArrayList<>(List.of(Path.of(System.getProperty("java.home"), "bin", "java").toString(),
                "-XX:ActiveProcessorCount=1", "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC", "-XX:-UsePerfData",
                "-cp", all + java.io.File.pathSeparator + tools, "review.AppLoad"));
        command.addAll(List.of(NAMES));
        Process p = new ProcessBuilder(command).redirectErrorStream(true).start();
        String out = new String(p.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        int exit = p.waitFor();
        Map<String, String> jvm = new LinkedHashMap<>();
        for (String line : out.split("\n")) {
            int tab = line.indexOf('\t');
            if (tab > 0) {
                jvm.put(line.substring(0, tab), line.substring(tab + 1));
            }
        }
        if (exit != 0 || !jvm.keySet().equals(new java.util.HashSet<>(List.of(NAMES)))) {
            fail("CF3 by name: the application loader's JVM did not answer for every name (exit " + exit + "): " + out.strip());
            return;
        }
        int bad = 0;
        int read = 0;
        for (String n : NAMES) {
            Path dir = Files.createDirectories(tmp.resolve("names").resolve(n));
            writeClasses(dir, new TreeMap<>(Map.of("p.Entry", entry(), n, every.get(n))));
            ClassPath cp = ClassPath.of(List.of(dir));
            Map<String, Integer> outcomes = new TreeMap<>();
            for (Map.Entry<String, Entrance> en : ENTRANCES.entrySet()) {
                String outcome;
                try {
                    en.getValue().run(cp, List.of("p.Entry#f()I"));
                    outcome = "runs";
                } catch (LiftFailure e) {
                    outcome = "stops: " + e.getMessage();
                } catch (Exception | StackOverflowError e) {
                    outcome = "OTHER " + e;
                }
                outcomes.merge(outcome, 1, Integer::sum);
            }
            String loader = jvm.get(n);
            boolean fromClassPath = loader.equals("class path") || loader.startsWith("ClassFormatError: ");
            String stop = "stops: " + n + ": the class file cannot be read: CF2: duplicate field x:I";
            if (outcomes.size() != 1) {
                bad++;
                fail("CF3 by name " + n + ": the entrances disagree: " + outcomes);
            } else if (fromClassPath && !outcomes.containsKey(stop)) {
                bad++;
                fail("CF3 by name " + n + ": the program's application loader reads the class path's file (" + loader + "), and the lifter "
                        + outcomes.keySet().iterator().next() + " (wanted: " + stop + ")");
            }
            read += fromClassPath ? 1 : 0;
            sum("names " + n + ": the application loader: " + loader + "; the lifter " + String.join(", ", outcomes.keySet()) + " ("
                    + ENTRANCES.size() + " entrances)");
        }
        if (bad == 0) {
            ok("CF3 by name: " + NAMES.length + " class-path files named like classes of the image, of its packages and of the tool: each of the "
                    + read + " that the program's application loader reads stops every entrance by CF2, naming it; the entrances agree");
        }
    }

    // ---- 6. mutations ----

    private static final String SOURCE8 = """
            package q;
            import java.util.*;
            import java.util.function.*;
            @Deprecated
            public class Shapes<T extends Comparable<T>> implements Iterable<T> {
                public static final int K = 7;
                private final List<T> items = new ArrayList<>();
                protected long count;
                @SuppressWarnings("unchecked") public <U> U cast(Object o) { return (U) o; }
                public Iterator<T> iterator() { return items.iterator(); }
                public int sum(int[] a) { int s = 0; for (int x : a) { s += x; } return s; }
                public String sw(String s) { switch (s) { case "a": return "A"; case "b": return "B"; default: return s; } }
                public int tc(int x) { try { return 10 / x; } catch (ArithmeticException e) { return -1; } finally { count++; } }
                public Supplier<Integer> lam(int x) { return () -> x + K; }
                class Inner { int v = K; }
                static class Nested { private int w; int peek(Shapes<?> s) { return s.new Inner().v + w; } }
                enum Color { RED, GREEN }
                @interface Tag { String value() default "t"; int[] ns() default {1, 2}; }
            }
            """;

    private static final String SOURCE17 = """
            package q;
            public sealed interface Shape permits Shape.Circle, Shape.Square {
                record Circle(double r) implements Shape { public Circle { if (r < 0) throw new IllegalArgumentException(); } }
                record Square(double s) implements Shape {}
                static double area(Shape s) { return s instanceof Circle c ? Math.PI * c.r() * c.r() : ((Square) s).s() * ((Square) s).s(); }
            }
            """;

    private static void mutations(Path root) throws Exception {
        Map<String, byte[]> bases = new TreeMap<>();
        for (int release : new int[] {8, 11, 17, 21}) {
            Map<String, byte[]> out = compile(release, release >= 17 ? List.of(SOURCE8, SOURCE17) : List.of(SOURCE8));
            out.forEach((k, v) -> bases.put("javac" + release + ":" + k, v));
        }
        FileSystem jrt = FileSystems.getFileSystem(URI.create("jrt:/"));
        for (String c : List.of("java.base/java/lang/String", "java.base/java/lang/Integer", "java.base/java/util/HashMap",
                "java.base/java/util/concurrent/ConcurrentHashMap", "java.base/java/lang/Record", "java.base/java/lang/invoke/MethodHandles$Lookup",
                "java.base/java/lang/Enum", "java.base/java/util/stream/Collectors", "java.base/module-info", "java.base/java/lang/Thread$State",
                "java.base/java/time/LocalDate", "java.base/java/util/Optional")) {
            int slash = c.indexOf('/');
            bases.put("jdk:" + c, Files.readAllBytes(jrt.getPath("modules", c.substring(0, slash), c.substring(slash + 1) + ".class")));
        }
        Path stdlib;
        try (var s = Files.list(root.resolve("frontend/cli/build/install/achates/lib"))) {
            stdlib = s.filter(p -> p.getFileName().toString().matches("kotlin-stdlib-[0-9.]+\\.jar")).findFirst().orElseThrow();
        }
        try (JarFile jar = new JarFile(stdlib.toFile())) {
            List<JarEntry> entries = Collections.list(jar.entries()).stream().filter(e -> e.getName().endsWith(".class")
                    && !e.getName().startsWith("META-INF/")).sorted((x, y) -> x.getName().compareTo(y.getName())).toList();
            int step = Math.max(1, entries.size() / (deep ? 120 : 12));
            for (int i = 0; i < entries.size(); i += step) {
                try (InputStream in = jar.getInputStream(entries.get(i))) {
                    bases.put("kotlin:" + entries.get(i).getName(), in.readAllBytes());
                }
            }
        }
        int baseAccepted = 0;
        for (Map.Entry<String, byte[]> e : bases.entrySet()) {
            String p = product("x.Base", e.getValue());
            Reader2.Verdict v = Reader2.read(e.getValue());
            if (p == null && v.kind() == Reader2.Kind.ACCEPT) {
                baseAccepted++;
            } else {
                fail("mutation base " + e.getKey() + ": product " + p + ", second reading " + v);
            }
        }
        if (baseAccepted == bases.size()) {
            ok("mutation bases: " + bases.size() + " class files (javac 8/11/17/21, the JDK's image, the Kotlin standard library) parse in both readers");
        }
        Random random = new Random(4242L);
        int perBase = deep ? 600 : 50;
        int[] tally = new int[6]; // both accept, both stop, R2 accepts and ASM alone fails, version sweep cases, kind disagreements, failures
        for (Map.Entry<String, byte[]> e : bases.entrySet()) {
            byte[] base = e.getValue();
            for (int i = 0; i < perBase; i++) {
                byte[] m = base.clone();
                switch (random.nextInt(4)) {
                    case 0 -> m = Arrays.copyOf(m, random.nextInt(m.length));
                    case 1 -> {
                        for (int k = 0, n = 1 + random.nextInt(3); k < n; k++) {
                            m[10 + random.nextInt(m.length - 10)] ^= (byte) (1 << random.nextInt(8));
                        }
                    }
                    case 2 -> {
                        int at = 8 + random.nextInt(m.length - 9);
                        int v = random.nextInt(4) == 0 ? random.nextInt(65536) : random.nextInt(8);
                        m[at] = (byte) (v >> 8);
                        m[at + 1] = (byte) v;
                    }
                    default -> {
                        m[4] = 0;
                        m[5] = (byte) new int[] {0, 1, 2, 3, 255}[random.nextInt(5)];
                        m[6] = 0;
                        m[7] = (byte) (44 + random.nextInt(23));
                    }
                }
                judgeMutant(e.getKey() + " #" + i, m, tally);
            }
            for (int major = 44; major <= 66; major++) {
                for (int minor : new int[] {0, 1, 2, 3, 65535}) {
                    byte[] m = base.clone();
                    m[4] = (byte) (minor >> 8);
                    m[5] = (byte) minor;
                    m[6] = 0;
                    m[7] = (byte) major;
                    tally[3]++;
                    judgeMutant(e.getKey() + " at " + major + "." + minor, m, tally);
                }
            }
        }
        if (tally[5] == 0) {
            ok("mutations: " + (tally[0] + tally[1] + tally[2]) + " class files: whatever the product parses the second reading accepts, and whatever the"
                    + " second reading accepts and the product stops ASM alone cannot read");
        }
        sum("mutations: " + bases.size() + " bases, " + (tally[0] + tally[1] + tally[2]) + " mutants (" + tally[3] + " of the version sweep): " + tally[0]
                + " parsed by both, " + tally[1] + " stopped by both, " + tally[2] + " accepted by the second reading that ASM alone cannot read, "
                + tally[4] + " stopped under another rule than the second reading's first, " + tally[5] + " judged otherwise");
    }

    private static void judgeMutant(String what, byte[] m, int[] tally) {
        String p = product("x.M", m);
        Reader2.Verdict v = Reader2.read(m);
        boolean accept = v.kind() == Reader2.Kind.ACCEPT;
        if (p != null && p.startsWith("OTHER ")) {
            tally[5]++;
            if (tally[5] <= 5) {
                fail("mutation " + what + ": the product ends with " + p);
            }
        } else if (p == null && !accept) {
            tally[5]++;
            if (tally[5] <= 5) {
                fail("mutation " + what + ": the product parses what the second reading stops: " + v);
            }
        } else if (p == null) {
            tally[0]++;
        } else if (!accept) {
            tally[1]++;
            String rule = v.kind() == Reader2.Kind.STRUCT ? null : v.kind().name();
            if (rule != null && !p.contains(rule + ":")) {
                tally[4]++;
                if (tally[4] <= 3) {
                    System.out.println("note mutation " + what + ": the second reading's first is " + v + ", the product stops: " + p);
                }
            }
        } else if (asmReads(m)) {
            tally[5]++;
            if (tally[5] <= 5) {
                fail("mutation " + what + ": the second reading and ASM accept it and the product stops: " + p);
            }
        } else {
            tally[2]++;
        }
    }

    // ---- 7. StackMap ----

    /**
     * {@code static int k(int x) { return x == 0 ? 1 : 2; }} at {@code major}, with the attributes of its Code in this order:
     * "SMT" a StackMapTable whose frame at 6 is the same frame (local 0 an int), "float" a StackMap (CLDC's layout, which ASM reads as
     * full frames: u2 count, then u2 offset, locals, stack) whose frame at 6 says local 0 is a float, "int" one that says an int.
     */
    private static byte[] stackMapClass(String name, int major, List<String> order) {
        Raw r = new Raw();
        List<Raw.Attr> code = new ArrayList<>();
        for (String a : order) {
            code.add(switch (a) {
                case "SMT" -> r.attr("StackMapTable", Raw.bytes(0, 1, 6));
                case "float" -> r.attr("StackMap", Raw.bytes(0, 1, 0, 6, 0, 1, 2, 0, 0));
                default -> r.attr("StackMap", Raw.bytes(0, 1, 0, 6, 0, 1, 1, 0, 0));
            });
        }
        byte[] body = Raw.bytes(0x1a, 0x9a, 0x00, 0x05, 0x04, 0xac, 0x05, 0xac); // iload_0; ifne +5; iconst_1; ireturn; iconst_2; ireturn
        r.methods.add(new Raw.Member(PUBLIC | STATIC, r.utf("k"), r.utf("(I)I"), List.of(r.attr("Code", Raw.code(1, 1, body, code)))));
        return r.build(major, 0, PUBLIC_SUPER, name.replace('.', '/'), "java/lang/Object");
    }

    private static void stackMap() {
        Object[][] cases = {{52, List.of("SMT")}, {52, List.of("SMT", "float")}, {52, List.of("float", "SMT")}, {52, List.of("SMT", "int")},
                {49, List.of("float")}, {49, List.of("int")}};
        for (Object[] c : cases) {
            int major = (Integer) c[0];
            @SuppressWarnings("unchecked")
            List<String> order = (List<String>) c[1];
            String name = fresh("p.SM");
            byte[] cf = stackMapClass(name, major, order);
            Loader loader = new Loader();
            String jvm;
            String h = loader.define(name, cf);
            if (h != null) {
                jvm = "HotSpot: " + h;
            } else {
                try {
                    Object k0 = Class.forName(name, false, loader).getMethod("k", int.class).invoke(null, 0);
                    Object k1 = Class.forName(name, false, loader).getMethod("k", int.class).invoke(null, 1);
                    jvm = "HotSpot verifies it and k(0), k(1) are " + k0 + ", " + k1;
                } catch (ReflectiveOperationException | LinkageError e) {
                    jvm = "HotSpot: " + (e.getCause() != null ? e.getCause() : e);
                }
            }
            String lift;
            try {
                Ir.Document d = Lifter.liftDocument(ClassPath.ofClasses(Map.of(name, cf)), List.of(name + "#k(I)I"), Ir.Compiler.javac, false,
                        Structurer::structure, Lifter.Dialect.M4);
                lift = d.methods().get(0) instanceof Ir.Lifted ? "lifted" : "refused " + ((Ir.Refused) d.methods().get(0)).reasons();
            } catch (LiftFailure e) {
                lift = "stops: " + e.getMessage().substring(e.getMessage().indexOf(": ") + 2);
            } catch (Exception e) {
                lift = "OTHER " + e;
                fail("StackMap " + major + " " + order + ": the product ends with " + e);
            }
            sum("stackmap " + major + " " + order + ": " + jvm + "; product " + lift);
        }
    }

    private static boolean asmReads(byte[] m) {
        try {
            new ClassReader(m).accept(new ClassNode(), ClassReader.EXPAND_FRAMES);
            return true;
        } catch (RuntimeException e) {
            return false;
        }
    }

    private static Map<String, byte[]> compile(int release, List<String> sources) throws IOException {
        JavaCompiler javac = ToolProvider.getSystemJavaCompiler();
        Path out = Files.createDirectories(tmp.resolve("javac" + release));
        List<JavaFileObject> units = new ArrayList<>();
        for (String s : sources) {
            java.util.regex.Matcher name = java.util.regex.Pattern.compile("public (?:sealed )?(?:class|interface) (\\w+)").matcher(s);
            if (!name.find()) {
                throw new IllegalStateException("no public type in a mutation base");
            }
            String simple = name.group(1);
            units.add(new SimpleJavaFileObject(URI.create("string:///q/" + simple + ".java"), JavaFileObject.Kind.SOURCE) {
                @Override
                public CharSequence getCharContent(boolean ignore) {
                    return s;
                }
            });
        }
        try (StandardJavaFileManager fm = javac.getStandardFileManager(null, null, StandardCharsets.UTF_8)) {
            List<String> options = List.of("-g", "-nowarn", "-proc:none", "--release", String.valueOf(release), "-d", out.toString());
            if (!javac.getTask(null, fm, null, options, null, units).call()) {
                throw new IllegalStateException("the mutation bases do not compile at release " + release);
            }
        }
        Map<String, byte[]> classes = new TreeMap<>();
        try (var s = Files.walk(out)) {
            for (Path f : s.filter(x -> x.toString().endsWith(".class")).sorted().toList()) {
                classes.put(out.relativize(f).toString(), Files.readAllBytes(f));
            }
        }
        return classes;
    }

    private static int[] range(int from, int to) {
        int[] r = new int[to - from + 1];
        for (int i = 0; i < r.length; i++) {
            r[i] = from + i;
        }
        return r;
    }

    private static String hex(byte[] x) {
        StringBuilder s = new StringBuilder();
        for (byte y : x) {
            s.append(String.format("%02x", y & 0xff));
        }
        return s.isEmpty() ? "(empty)" : s.toString();
    }
}
