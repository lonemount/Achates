import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;

/**
 * The JVM's own verdict for M7-T8's review (O7): started with no option but {@code -cp <copies>:<this>}, the program's default
 * boot layer, this asks the application class loader for each name of the list without initializing it. A class-path copy of every
 * name is on the class path, so the answer is {@code jdk} when the loaded class is in a named module (a module of the boot layer
 * holds the package and the class), {@code path} when the copy was defined (no module of the layer holds the package), and
 * {@code none <throwable>} when the name loads from neither (a package of the layer without that class). No reviewer reading
 * of JEP 261 is in it.
 *
 *   java -cp <copies>:<classes> Oracle8 <names file>
 */
public final class Oracle8 {
    public static void main(String[] args) throws Exception {
        List<String> names = Files.readAllLines(Path.of(args[0]));
        ClassLoader app = ClassLoader.getSystemClassLoader();
        StringBuilder out = new StringBuilder();
        for (String name : names) {
            String verdict;
            try {
                Class<?> c = Class.forName(name.replace('/', '.'), false, app);
                verdict = c.getModule().isNamed() ? "jdk " + c.getModule().getName() : "path";
            } catch (Throwable t) {
                verdict = "none " + t.getClass().getName();
            }
            out.append(name).append('\t').append(verdict).append('\n');
        }
        System.out.print(out);
    }
}
