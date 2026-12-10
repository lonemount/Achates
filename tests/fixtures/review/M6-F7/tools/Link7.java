import java.io.*;
import java.lang.invoke.*;
import java.lang.reflect.*;
import java.nio.file.*;
import java.util.*;

/**
 * M6-F7 review: the JVM's side of the three AllStatic fixtures, independent of the tool (no achates class is loaded).
 *
 *   java tools/Link7.java <spec dir of the fixtures' build> [<spec dir of the near misses' build> <expected/link-near.tsv>]
 *
 * <spec dir> holds <Stem>/spec/<C>.class as `achates fixtures build` writes them (<out>/assembler/java/spec). Checks:
 *  1. the class file of each all-static class: version 61.0, ACC_PUBLIC|ACC_SUPER and nothing else, super java/lang/Object, the eleven
 *     names and descriptors of Object's methods each declared once, each ACC_PUBLIC|ACC_STATIC (read by this file's own reader);
 *  2. Link(T) of docs/ir-spec.md L12, in its own form: a fresh loader whose parent is the platform loader and which defines the
 *     class-path names from the bytes, Class.forName(T, false, loader), then privateLookupIn(T).findStatic(T, "achates;link", ()V):
 *     linked is NoSuchMethodException whose immediate cause is NoSuchMethodError; not linked is a LinkageError of the load, or
 *     IllegalAccessException whose immediate cause is a LinkageError; anything else is the tool's; no VirtualMachineError anywhere;
 *  3. the methods on the JVM: hashCode()I is 7 by invokestatic, inc adds one with wraparound, make returns its argument, read returns
 *     the field the constructor stored; and the instance methods of Object on an object of the class are Object's own (a static method
 *     overrides nothing, JVMS 5.4.5): identity hash, `C@hex`, equals by identity, getClass the class;
 *  4. the power of the fixtures: a link that looked up one of the eleven names instead of `achates;link` ends with a handle (a normal
 *     return, L12's "the tool's") on every all-static class, so each fixture tells such a link apart from L12's;
 *  5. (with the near misses of tools/listings7.py) each near-miss class's Link outcome against its pin: one of Object's final methods
 *     (getClass, notify, notifyAll, wait x3) declared as an instance method makes the class not linked; one of the five others links.
 * Not product code; it loads no class of the tool.
 * Prints `ok   ...` / `FAIL ...` lines and a last line `Link7: N checks, F failed`; exit 1 on a failure.
 */
public class Link7 {
    static int checks = 0, failed = 0;

    static void ok(String m) { checks++; System.out.println("ok   " + m); }
    static void fail(String m) { checks++; failed++; System.out.println("FAIL " + m); }
    static void check(boolean c, String m) { if (c) ok(m); else fail(m); }

    static final String[][] OBJ = {
        {"getClass", "()Ljava/lang/Class;"}, {"hashCode", "()I"}, {"equals", "(Ljava/lang/Object;)Z"}, {"clone", "()Ljava/lang/Object;"},
        {"toString", "()Ljava/lang/String;"}, {"notify", "()V"}, {"notifyAll", "()V"}, {"wait", "()V"}, {"wait", "(J)V"},
        {"wait", "(JI)V"}, {"finalize", "()V"}};

    // ---- a class-file reader of its own: version, access, this, super, methods (name, descriptor, access)
    record Method(String name, String desc, int access) {}
    record ClassFile(int minor, int major, int access, String name, String sup, List<Method> methods) {}

    static ClassFile read(byte[] b) throws IOException {
        DataInputStream in = new DataInputStream(new ByteArrayInputStream(b));
        if (in.readInt() != 0xCAFEBABE) throw new IOException("magic");
        int minor = in.readUnsignedShort(), major = in.readUnsignedShort();
        int n = in.readUnsignedShort();
        Object[] cp = new Object[n];
        for (int i = 1; i < n; i++) {
            int tag = in.readUnsignedByte();
            switch (tag) {
                case 1 -> cp[i] = in.readUTF();
                case 7, 8, 16, 19, 20 -> cp[i] = new int[] {tag, in.readUnsignedShort()};
                case 3, 4 -> in.readInt();
                case 5, 6 -> { in.readLong(); i++; }
                case 9, 10, 11, 12, 17, 18 -> { in.readUnsignedShort(); in.readUnsignedShort(); }
                case 15 -> { in.readUnsignedByte(); in.readUnsignedShort(); }
                default -> throw new IOException("tag " + tag);
            }
        }
        int access = in.readUnsignedShort();
        String name = (String) cp[((int[]) cp[in.readUnsignedShort()])[1]];
        int si = in.readUnsignedShort();
        String sup = si == 0 ? null : (String) cp[((int[]) cp[si])[1]];
        int ni = in.readUnsignedShort();
        for (int i = 0; i < ni; i++) in.readUnsignedShort();
        int nf = in.readUnsignedShort();
        for (int i = 0; i < nf; i++) { in.readUnsignedShort(); in.readUnsignedShort(); in.readUnsignedShort(); skipAttrs(in); }
        int nm = in.readUnsignedShort();
        List<Method> ms = new ArrayList<>();
        for (int i = 0; i < nm; i++) {
            int a = in.readUnsignedShort();
            String mn = (String) cp[in.readUnsignedShort()], md = (String) cp[in.readUnsignedShort()];
            skipAttrs(in);
            ms.add(new Method(mn, md, a));
        }
        return new ClassFile(minor, major, access, name, sup, ms);
    }

    static void skipAttrs(DataInputStream in) throws IOException {
        int n = in.readUnsignedShort();
        for (int i = 0; i < n; i++) { in.readUnsignedShort(); in.skipNBytes(in.readInt() & 0xFFFFFFFFL); }
    }

    // ---- L12's loader: platform parent; a non-image name outside java/ from the directory's bytes; otherwise not found
    static final class World extends ClassLoader {
        final Path dir;
        World(Path dir) { super("review-m6-f7", ClassLoader.getPlatformClassLoader()); this.dir = dir; }
        @Override protected Class<?> loadClass(String n, boolean resolve) throws ClassNotFoundException {
            synchronized (getClassLoadingLock(n)) {
                Class<?> c = findLoadedClass(n);
                if (c == null) {
                    try { c = getParent().loadClass(n); }
                    catch (ClassNotFoundException e) { c = findClass(n); }
                }
                return c;
            }
        }
        @Override protected Class<?> findClass(String n) throws ClassNotFoundException {
            if (n.startsWith("java.")) throw new ClassNotFoundException(n);
            Path p = dir.resolve(n.replace('.', '/') + ".class");
            if (!Files.isRegularFile(p)) throw new ClassNotFoundException(n);
            try { byte[] b = Files.readAllBytes(p); return defineClass(n, b, 0, b.length); }
            catch (IOException e) { throw new ClassNotFoundException(n, e); }
        }
    }

    static boolean vmError(Throwable t, Set<Throwable> seen) {
        if (t == null || !seen.add(t)) return false;
        if (t instanceof VirtualMachineError) return true;
        for (Throwable s : t.getSuppressed()) if (vmError(s, seen)) return true;
        return vmError(t.getCause(), seen);
    }

    /** L12's outcome of Link(T) for the class T whose bytes are under dir: "linked", "not linked: ..." or "tool: ...". */
    static String link(Path dir, String t, String lookupName, MethodType type) {
        World w = new World(dir);
        Class<?> c;
        try { c = Class.forName(t, false, w); }
        catch (ClassNotFoundException | LinkageError e) {
            return vmError(e, Collections.newSetFromMap(new IdentityHashMap<>())) ? "tool: " + e : "not linked: load " + e;
        }
        try {
            MethodHandles.privateLookupIn(c, MethodHandles.lookup()).findStatic(c, lookupName, type);
            return "tool: a normal return (a handle)";
        } catch (NoSuchMethodException e) {
            if (e.getCause() instanceof NoSuchMethodError && !vmError(e, Collections.newSetFromMap(new IdentityHashMap<>()))) return "linked";
            return "tool: " + e + " cause " + e.getCause();
        } catch (IllegalAccessException e) {
            if (e.getCause() instanceof LinkageError && !vmError(e, Collections.newSetFromMap(new IdentityHashMap<>())))
                return "not linked: " + e.getCause().getClass().getName() + ": " + e.getCause().getMessage();
            return "tool: " + e + " cause " + e.getCause();
        } catch (Throwable e) {
            return "tool: " + e;
        }
    }

    static String link(Path dir, String t) { return link(dir, t, "achates;link", MethodType.methodType(void.class)); }

    static MethodType type(String desc) { return MethodType.fromMethodDescriptorString(desc, null); }

    public static void main(String[] a) throws Throwable {
        Path spec = Paths.get(a[0]);
        // stem -> (dir of its build, the all-static class, the other classes of the listing)
        String[][] stems = {{"AllStaticLink", "spec.AllStaticLink"}, {"AllStaticNew", "spec.AllStaticNewT", "spec.AllStaticNew"},
                            {"AllStaticField", "spec.AllStaticFieldT", "spec.AllStaticField"}};
        for (String[] s : stems) {
            Path dir = spec.resolve(s[0]);
            String t = s[1];
            ClassFile cf = read(Files.readAllBytes(dir.resolve(t.replace('.', '/') + ".class")));
            check(cf.major() == 61 && cf.minor() == 0, s[0] + ": " + t + " is at version 61.0 (" + cf.major() + "." + cf.minor() + ")");
            check(cf.access() == 0x0021, s[0] + ": " + t + " has ACC_PUBLIC|ACC_SUPER only, so not final: a leaf class (0x" + Integer.toHexString(cf.access()) + ")");
            check("java/lang/Object".equals(cf.sup()), s[0] + ": " + t + "'s super_class is java/lang/Object");
            int found = 0;
            for (String[] o : OBJ) {
                List<Method> m = cf.methods().stream().filter(x -> x.name().equals(o[0]) && x.desc().equals(o[1])).toList();
                if (m.size() == 1 && m.get(0).access() == 0x0009) found++;
                else fail(s[0] + ": " + t + " declares " + o[0] + o[1] + " " + m.size() + " time(s), access " + m.stream().map(x -> "0x" + Integer.toHexString(x.access())).toList());
            }
            check(found == 11, s[0] + ": " + t + " declares the eleven names and descriptors of Object's methods once each, every one ACC_PUBLIC|ACC_STATIC (" + found + ")");
            for (int i = 1; i < s.length; i++) {
                String out = link(dir, s[i]);
                check(out.equals("linked"), s[0] + ": Link(" + s[i] + ") by L12's form is linked (" + out + ")");
            }
            // 4. the power: a link through one of the eleven names ends otherwise on the all-static class
            int handles = 0;
            for (String[] o : OBJ) {
                String out = link(dir, t, o[0], type(o[1]));
                if (out.equals("tool: a normal return (a handle)")) handles++;
                else fail(s[0] + ": a link of " + t + " through " + o[0] + o[1] + " ended " + out);
            }
            check(handles == 11, s[0] + ": a link of " + t + " through any of the eleven names ends with a handle, not L12's NoSuchMethodException (" + handles + " of 11)");
        }

        // 3. the methods on the JVM, in one loader per listing
        int[] edges = {Integer.MIN_VALUE, -1, 0, 1, 7, Integer.MAX_VALUE};
        {
            Class<?> c = Class.forName("spec.AllStaticLink", true, new World(spec.resolve("AllStaticLink")));
            Object h = c.getDeclaredMethod("hashCode").invoke(null);
            check(Integer.valueOf(7).equals(h), "AllStaticLink: hashCode() by invokestatic is 7 (" + h + ")");
            boolean all = true;
            for (int x : edges) {
                Object r = c.getDeclaredMethod("inc", int.class).invoke(null, x);
                if (!Integer.valueOf(x + 1).equals(r)) { all = false; fail("AllStaticLink: inc(" + x + ") = " + r); }
            }
            check(all, "AllStaticLink: inc(x) = x + 1 with wraparound at " + Arrays.toString(edges));
        }
        for (String[] s : new String[][] {{"AllStaticNew", "spec.AllStaticNewT", "spec.AllStaticNew", "make"},
                                          {"AllStaticField", "spec.AllStaticFieldT", "spec.AllStaticField", "read"}}) {
            World w = new World(spec.resolve(s[0]));
            Class<?> t = Class.forName(s[1], true, w), caller = Class.forName(s[2], true, w);
            boolean all = true;
            for (int x : edges) {
                Object o = t.getDeclaredConstructor(int.class).newInstance(x);
                Object v = t.getField("v").get(o);
                Object r = s[3].equals("make") ? caller.getDeclaredMethod("make", int.class).invoke(null, x)
                                               : caller.getDeclaredMethod("read", t).invoke(null, o);
                if (!Integer.valueOf(x).equals(v) || !Integer.valueOf(x).equals(r)) { all = false; fail(s[0] + ": at " + x + " v = " + v + ", " + s[3] + " = " + r); }
                // Object's own instance methods, whatever the class declares static (JVMS 5.4.5)
                if (o.hashCode() != System.identityHashCode(o)) { all = false; fail(s[0] + ": hashCode() on an object is not the identity hash"); }
                String str = o.toString();
                if (!str.equals(s[1] + "@" + Integer.toHexString(System.identityHashCode(o)))) { all = false; fail(s[0] + ": toString() on an object is " + str); }
                if (!o.equals(o) || o.getClass() != t) { all = false; fail(s[0] + ": equals/getClass on an object are not Object's"); }
            }
            Object sh = t.getDeclaredMethod("hashCode").invoke(null), se = t.getDeclaredMethod("equals", Object.class).invoke(null, (Object) null);
            check(all && Integer.valueOf(7).equals(sh) && Boolean.FALSE.equals(se),
                  s[0] + ": " + s[3] + " and the constructor at " + Arrays.toString(edges) + "; on its objects hashCode, toString, equals and getClass are Object's, the static ones answer 7 and false");
        }

        // 5. the near misses
        if (a.length > 2) {
            Path nm = Paths.get(a[1]);
            int n = 0;
            for (String line : Files.readAllLines(Paths.get(a[2]))) {
                if (line.isBlank() || line.startsWith("#")) continue;
                String[] f = line.split("\t");      // listing, class, wanted (linked | not linked)
                String out = link(nm.resolve(f[0]), f[1]);
                boolean want = f[2].equals("linked") ? out.equals("linked") : out.startsWith("not linked");
                check(want, "near miss " + f[0] + ": Link(" + f[1] + ") is " + f[2] + " (" + out + ")");
                n++;
            }
            check(n > 0, "near misses: " + n + " read");
        }
        System.out.println("Link7: " + checks + " checks, " + failed + " failed");
        System.exit(failed == 0 ? 0 : 1);
    }
}
