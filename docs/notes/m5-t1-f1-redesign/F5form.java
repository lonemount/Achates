// F5form: what Link's form returns for "not linked" in the pinned JVM (M5-T1-f1, step 0's round 2, F5).
// A measurement, not the lifter. Each target is loaded with Class.forName(name, false, loader) in a fresh loader whose parent is
// the platform loader, then linked by one of two forms: MethodHandles' findVirtual(c, "getClass") (JvmVerifier.linkClass on main)
// or Class.getDeclaredMethods(). It prints the kind at the top of the thread, its cause one level down, and the names the loader was
// asked for after the load. Run: see docs/notes/m5-t1-f1-redesign.md, section 9.
import java.lang.invoke.MethodHandles;
import java.lang.invoke.MethodType;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;

public class F5form {
    static final class Loader extends ClassLoader {
        final Path dir; final List<String> asked = new ArrayList<>();
        Loader(Path dir) { super(ClassLoader.getPlatformClassLoader()); this.dir = dir; }
        @Override protected Class<?> findClass(String name) throws ClassNotFoundException {
            asked.add(name);
            Path f = dir.resolve(name.replace('.', '/') + ".class");
            if (!Files.exists(f)) throw new ClassNotFoundException(name);
            try { byte[] b = Files.readAllBytes(f); return defineClass(name, b, 0, b.length); }
            catch (java.io.IOException e) { throw new ClassNotFoundException(name, e); }
        }
    }

    public static void main(String[] args) throws Exception {
        Path dir = Path.of(args[0]);
        String[] targets = {"Good", "BadV", "NoSuper", "Asg", "Desc"};
        String[] what = {"verifies", "a method that does not verify (ireturn patched to areturn)", "extends Gone, which is missing",
            "g(Sub) returns a Base; the verifier must load Sub, which is missing", "m(Other), Other missing: named by the descriptor only"};
        for (String form : new String[]{"findVirtual(c, \"getClass\")", "getDeclaredMethods()"}) {
            System.out.println("== form: " + form);
            for (int i = 0; i < targets.length; i++) {
                Loader loader = new Loader(dir);
                String top = "none", cause = "none";
                try {
                    Class<?> c = Class.forName(targets[i], false, loader);
                    if (form.startsWith("findVirtual"))
                        MethodHandles.privateLookupIn(c, MethodHandles.lookup()) // as JvmVerifier.linkClass on main
                            .findVirtual(c, "getClass", MethodType.methodType(Class.class));
                    else
                        c.getDeclaredMethods();
                } catch (Throwable t) {
                    top = t.getClass().getSimpleName();
                    cause = t.getCause() == null ? "none" : t.getCause().getClass().getSimpleName();
                }
                System.out.println(targets[i] + " (" + what[i] + "): top " + top + "; cause " + cause
                    + "; names the loader was asked: " + loader.asked);
            }
        }
    }
}
