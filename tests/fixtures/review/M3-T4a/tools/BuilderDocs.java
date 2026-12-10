import achates.ir.Ir;
import achates.ir.IrWriter;
import java.lang.reflect.Method;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;

/**
 * M4-T4b reviewer step: the hand-written IR documents of the builder's module tests on this branch (frontend/emit/src/test/java/achates/emit:
 * ObjectPathsRunTest#document, NodesOfM4Test#objects, #calls, #throwing), built by the test classes themselves (compiled here from their
 * source against the install's jars and the JUnit API) and written with the product's IR writer, so that Flow objects judges the emitter on
 * them. A method that is missing or renamed is an error: the set names what it reads.
 *
 * <pre>  BuilderDocs <out dir></pre>
 */
public final class BuilderDocs {
    static final List<String[]> DOCS = List.of(
            new String[] {"achates.emit.ObjectPathsRunTest", "document", "builder-ObjectPaths"},
            new String[] {"achates.emit.NodesOfM4Test", "objects", "builder-NodesObjects"},
            new String[] {"achates.emit.NodesOfM4Test", "calls", "builder-NodesCalls"},
            new String[] {"achates.emit.NodesOfM4Test", "throwing", "builder-NodesThrowing"});

    public static void main(String[] a) throws Exception {
        Path out = Path.of(a[0]);
        Files.createDirectories(out);
        for (String[] d : DOCS) {
            Method m = Class.forName(d[0]).getDeclaredMethod(d[1]);
            m.setAccessible(true);
            Files.write(out.resolve(d[2] + ".ir.json"), IrWriter.write((Ir.Document) m.invoke(null)));
        }
        System.out.println("builder documents: " + DOCS.size());
    }
}
