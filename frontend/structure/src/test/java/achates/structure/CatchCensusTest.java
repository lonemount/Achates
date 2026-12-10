package achates.structure;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.sun.source.tree.CatchTree;
import com.sun.source.tree.CompilationUnitTree;
import com.sun.source.tree.MethodTree;
import com.sun.source.util.JavacTask;
import com.sun.source.util.TreeScanner;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import javax.tools.Diagnostic;
import javax.tools.DiagnosticCollector;
import javax.tools.JavaFileObject;
import javax.tools.ToolProvider;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** R7: a new or changed catch must be classified by a trusted change before it can pass the tests. */
@Tag("fast")
class CatchCensusTest {
    @Test
    void everyCatchHasItsRecordedForm() throws Exception {
        String sourcePath = System.getenv("ACHATES_CATCH_SOURCES");
        assertNotNull(sourcePath, "Gradle supplies the declared source input");
        Path root = Path.of(sourcePath);
        List<String> actual = catches(root);
        List<String> expected = new ArrayList<>();
        try (var resource = getClass().getResourceAsStream("/catch-census.txt")) {
            assertNotNull(resource);
            for (String line : new String(resource.readAllBytes(), StandardCharsets.UTF_8).lines().toList()) {
                if (line.isBlank() || line.startsWith("#")) { continue; }
                String[] fields = line.split("\t", 2);
                assertEquals(2, fields.length, line);
                assertTrue(fields[1].matches("(decided|crash form|closed form|preserved|outside): .+"), line);
                expected.add(fields[0]);
            }
        }
        assertEquals(expected.stream().sorted().toList(), actual);
    }

    private static List<String> catches(Path root) throws Exception {
        var compiler = ToolProvider.getSystemJavaCompiler();
        assertNotNull(compiler, "the pinned JDK supplies javac's parser");
        DiagnosticCollector<JavaFileObject> diagnostics = new DiagnosticCollector<>();
        List<String> result = new ArrayList<>();
        try (var files = Files.walk(root); var manager = compiler.getStandardFileManager(diagnostics, null, StandardCharsets.UTF_8)) {
            List<Path> sources = files.filter(p -> p.toString().endsWith(".java")).sorted().toList();
            assertTrue(!sources.isEmpty());
            JavacTask task = (JavacTask) compiler.getTask(null, manager, diagnostics, List.of("-proc:none"), null,
                    manager.getJavaFileObjectsFromPaths(sources));
            for (CompilationUnitTree unit : task.parse()) {
                String file = root.relativize(Path.of(unit.getSourceFile().toUri())).toString().replace('\\', '/');
                new TreeScanner<Void, String>() {
                    @Override public Void visitMethod(MethodTree node, String method) {
                        return super.visitMethod(node, node.getName().toString());
                    }
                    @Override public Void visitCatch(CatchTree node, String method) {
                        result.add(file + " " + (method == null ? "<initializer>" : method) + " " + node.getParameter().getType());
                        return super.visitCatch(node, method);
                    }
                }.scan(unit, null);
            }
        }
        assertTrue(diagnostics.getDiagnostics().stream().noneMatch(d -> d.getKind() == Diagnostic.Kind.ERROR), diagnostics.getDiagnostics().toString());
        return result.stream().sorted().toList();
    }
}
