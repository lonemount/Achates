import java.io.File;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.net.URL;
import java.net.URLClassLoader;
import java.util.ArrayList;
import java.util.List;

/**
 * The reviewer's JVM oracle for M6-F2's three group-none stems, independent of the witnesses and of `achates evidence`: in a fresh
 * loader per build (the build's classes, then the Kotlin standard library; parent the platform loader), it calls the judged
 * method by reflection and compares references by identity, as PLAN §9.2's checks (1) and (3) do:
 *   OwnKtCtorPropParam#<init>([I)V   the field `cells` of the object built is the argument            (ALIAS_STORE)
 *   OwnKtGetterArray#getCells()[I     the result is the object's field `cells`                         (ALIAS_RETURN)
 *   OwnKtVarProperty#getW()[I         the result is the object's field `w`                             (ALIAS_RETURN)
 *   OwnKtVarProperty#setW([I)V        after the call the field `w` is the argument                     (ALIAS_STORE)
 * Each must hold in every build: the sharing that the reasons name is there on the JVM. The controls are the probe's copying
 * classes (CopyCells, CopyView, CopySet), where the same comparison must find no sharing, so the oracle can tell the two apart.
 * Usage: java Share8.java <stdlib jar> --shared <stem>=<build dir>... --copied <probe build dir>
 * Prints one line per comparison and `ok   <n> shared, <m> copied` when all hold; exit 1 otherwise.
 */
public final class Share8 {
    private static int fails;

    private static void check(boolean cond, String what) {
        System.out.println((cond ? "     " : "FAIL ") + what);
        if (!cond) fails++;
    }

    private static Object field(Object o, String name) throws Exception {
        Field f = o.getClass().getDeclaredField(name);
        f.setAccessible(true);
        return f.get(o);
    }

    private static Object call(Object o, String name, Class<?>[] types, Object... args) throws Exception {
        Method m = o.getClass().getDeclaredMethod(name, types);
        m.setAccessible(true);
        return m.invoke(o, args);
    }

    private static Object make(Class<?> c, Class<?>[] types, Object... args) throws Exception {
        Constructor<?> k = c.getDeclaredConstructor(types);
        k.setAccessible(true);
        return k.newInstance(args);
    }

    private static ClassLoader loader(String dir, String stdlib) throws Exception {
        return new URLClassLoader(new URL[] {new File(dir).toURI().toURL(), new File(stdlib).toURI().toURL()}, ClassLoader.getPlatformClassLoader());
    }

    public static void main(String[] args) throws Exception {
        String stdlib = args[0];
        List<String> shared = new ArrayList<>();
        String copied = null;
        for (int i = 1; i < args.length; i++) {
            if (args[i].equals("--shared")) continue;
            if (args[i].equals("--copied")) { copied = args[++i]; continue; }
            shared.add(args[i]);
        }
        int nShared = 0, nCopied = 0;
        Class<?>[] none = {};
        Class<?>[] ia = {int[].class};
        for (String s : shared) {
            String stem = s.substring(0, s.indexOf('=')), dir = s.substring(s.indexOf('=') + 1);
            Class<?> c = Class.forName("ownership." + stem, true, loader(dir, stdlib));
            switch (stem) {
                case "OwnKtCtorPropParam": {
                    int[] a = new int[3];
                    Object o = make(c, ia, (Object) a);
                    check(field(o, "cells") == a, dir + ": <init>([I)V keeps the argument as `cells`");
                    nShared++;
                    break;
                }
                case "OwnKtGetterArray": {
                    Object o = make(c, new Class<?>[] {int.class}, 3);
                    check(call(o, "getCells", none) == field(o, "cells"), dir + ": getCells()[I returns `cells`");
                    nShared++;
                    break;
                }
                case "OwnKtVarProperty": {
                    Object o = make(c, none);
                    check(call(o, "getW", none) == field(o, "w"), dir + ": getW()[I returns `w`");
                    int[] a = new int[4];
                    call(o, "setW", ia, (Object) a);
                    check(field(o, "w") == a, dir + ": setW([I)V keeps the argument as `w`");
                    nShared += 2;
                    break;
                }
                default:
                    check(false, "unknown stem " + stem);
            }
        }
        if (copied != null) {
            ClassLoader l = loader(copied, stdlib);
            int[] a = new int[3];
            Object o = make(Class.forName("ownership.CopyCells", true, l), ia, (Object) a);
            check(field(o, "cells") != a, copied + ": CopyCells#<init>([I)V keeps a copy");
            Object v = make(Class.forName("ownership.CopyView", true, l), new Class<?>[] {int.class}, 3);
            check(call(v, "getView", none) != field(v, "w"), copied + ": CopyView#getView()[I returns a copy");
            Object s = make(Class.forName("ownership.CopySet", true, l), none);
            int[] b = new int[4];
            call(s, "setW", ia, (Object) b);
            check(field(s, "w") != b, copied + ": CopySet#setW([I)V keeps a copy");
            check(call(s, "getW", none) == field(s, "w"), copied + ": CopySet#getW()[I returns `w` (as the probe's pin says)");
            nCopied += 3;
        }
        if (fails == 0) System.out.println("ok   " + nShared + " shared, " + nCopied + " copied");
        System.exit(fails == 0 ? 0 : 1);
    }
}
