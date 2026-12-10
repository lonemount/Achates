import java.lang.reflect.*;
import java.net.*;
import java.nio.file.*;
/**
 * Round 2 of the M4-T3a review: runs the static methods of ValueFinalWrites.asm and CtorChainBefore.asm on the classes that the
 * product's assembler wrote (one directory per listing, given as the arguments), in a fresh loader each, under -Xverify:all, so
 * that the listings are shown to verify and the JVM's values are printed. run.sh checks the lines:
 *   chainLeak = 5     this(v, w, 0) that leaks the receiver into w.pt, then this.y = 5: the JVM writes the shared object
 *   freshShared = 4   a fresh Pt stored into w.pt and then written (a final field, in a constructor of its class)
 *   loopWrite = 1     a final field written on each pass of a loop around a leak
 *   otherSeg = 7      Seg(p, s) writes s.a (a final field of another instance) while h.s is the same object
 *   chainOk = 3       the accept beside them
 *   boxBefore = 9     Box(long) writes x = 7 before this((int) n): the JVM's object keeps x = 7 (n = 2: 7 + 2)
 *   ptBefore = 18     Pt(long, Wrap) writes y = 9 before this(...), whose callee leaks the receiver: w.pt.y + q.y
 */
public class Facts2 {
    static Class<?> load(URLClassLoader cl, String n) throws Exception { return Class.forName(n, true, cl); }
    static URLClassLoader loader(String dir) throws Exception { return new URLClassLoader(new URL[]{Path.of(dir).toUri().toURL()}, null); }
    static Object call(Class<?> c, String name, Object... args) throws Exception {
        for (Method m : c.getDeclaredMethods()) if (m.getName().equals(name) && m.getParameterCount() == args.length) { m.setAccessible(true); return m.invoke(null, args); }
        throw new NoSuchMethodException(name);
    }
    public static void main(String[] a) throws Exception {
        try (URLClassLoader cl = loader(a[0])) {       // ValueFinalWrites
            Class<?> G = load(cl, "review.ValueFinalWrites"), W = load(cl, "review.Wrap"), H = load(cl, "review.Hold"), P = load(cl, "review.Pt"), S = load(cl, "review.Seg");
            Object w1 = W.getConstructor().newInstance(), w2 = W.getConstructor().newInstance(), w3 = W.getConstructor().newInstance(), w4 = W.getConstructor().newInstance();
            System.out.println("chainLeak = " + call(G, "chainLeak", w1, 3));
            System.out.println("freshShared = " + call(G, "freshShared", w2, 4));
            System.out.println("loopWrite = " + call(G, "loopWrite", w3, 1));
            System.out.println("chainOk = " + call(G, "chainOk", w4, 3));
            Object h = H.getConstructor().newInstance(), s = call(S, "gen", 2), p = call(P, "gen", 7);
            System.out.println("otherSeg = " + call(G, "otherSeg", h, s, p));
        }
        try (URLClassLoader cl = loader(a[1])) {       // CtorChainBefore
            Class<?> G = load(cl, "review.CtorChainBefore"), W = load(cl, "review.Wrap");
            System.out.println("boxBefore = " + call(G, "boxBefore", 2));
            System.out.println("ptBefore = " + call(G, "ptBefore", W.getConstructor().newInstance(), 3));
        }
    }
}
