package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import com.sun.source.tree.*;
import com.sun.source.util.JavacTask;
import com.sun.source.util.TreeScanner;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import javax.tools.Diagnostic;
import javax.tools.DiagnosticCollector;
import javax.tools.JavaFileObject;
import javax.tools.ToolProvider;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** R7: pin every catch and the syntax boundary of each L13 API answer. */
@Tag("fast")
class CatchCensusTest {
    @TempDir Path scratch;
    private record Site(String signature, TryTree scope) {}
    private record Entry(String signature, String form) {}

    @Test
    void everyCatchHasItsRecordedForm() throws Exception {
        check(sourceRoot(), entries());
    }

    private static Path sourceRoot() {
        String sourcePath = System.getenv("ACHATES_CATCH_SOURCES");
        assertNotNull(sourcePath, "Gradle supplies the declared source input");
        return Path.of(sourcePath);
    }

    private List<Entry> entries() throws Exception {
        List<Entry> expected = new ArrayList<>();
        try (var resource = getClass().getResourceAsStream("/catch-census.txt")) {
            assertNotNull(resource);
            for (String line : new String(resource.readAllBytes(), StandardCharsets.UTF_8).lines().toList()) {
                if (line.isBlank() || line.startsWith("#")) { continue; }
                String[] fields = line.split("\t", 2);
                assertEquals(2, fields.length, line);
                assertTrue(fields[1].matches("((decided|crash form|closed form|preserved|outside)|answer [A-Za-z.]+): .+"), line);
                expected.add(new Entry(fields[0], fields[1]));
            }
        }
        // Stable sorting keeps duplicate signatures in source order (the five answers, then the walk).
        return expected.stream().sorted(Comparator.comparing(Entry::signature)).toList();
    }

    private static void check(Path root, List<Entry> expected) throws Exception {
        List<Site> actual = catches(root);
        assertEquals(expected.stream().map(Entry::signature).toList(), actual.stream().map(Site::signature).toList());
        for (int i = 0; i < expected.size(); i++) {
            String form = expected.get(i).form();
            if (form.startsWith("answer ")) {
                answerScope(actual.get(i).scope(), form.substring(7, form.indexOf(':')));
            }
        }
    }

    private static MethodInvocationTree call(ExpressionTree expression) {
        return assertInstanceOf(MethodInvocationTree.class, expression, "one direct call alone");
    }

    private static void answerScope(TryTree scope, String name) {
        assertTrue(scope.getResources().isEmpty(), "no resource code in an answer try");
        assertNull(scope.getFinallyBlock(), "no finally code in an answer try");
        assertEquals(1, scope.getBlock().getStatements().size(), "one call alone in an answer try");
        ExpressionTree expression = assertInstanceOf(ExpressionStatementTree.class, scope.getBlock().getStatements().getFirst()).getExpression();
        if (expression instanceof AssignmentTree assignment) {
            assertInstanceOf(IdentifierTree.class, assignment.getVariable(), "assignment only to a local");
            expression = assignment.getExpression();
        }
        MethodInvocationTree invocation = call(expression);
        assertEquals(name, invocation.getMethodSelect().toString());
        MemberSelectTree select = assertInstanceOf(MemberSelectTree.class, invocation.getMethodSelect());
        assertInstanceOf(IdentifierTree.class, select.getExpression(), "local receiver or JDK class name");
        assertTrue(invocation.getTypeArguments().isEmpty());
        for (ExpressionTree argument : invocation.getArguments()) {
            assertTrue(argument instanceof IdentifierTree || argument instanceof LiteralTree && argument.getKind() != Tree.Kind.NULL_LITERAL,
                    "operands must be local names or non-null literals: " + argument);
        }
    }

    private static void onlyD(ClassTree loader) {
        assertEquals("ClassLoader", loader.getExtendsClause().toString());
        assertTrue(loader.getImplementsClause().isEmpty());
        assertEquals(7, loader.getMembers().size(), "L38.4: three indexed-data fields, two constructors, define and loadClass only");
        assertEquals(List.of("binary", "bytes", "definitions"), loader.getMembers().stream().filter(VariableTree.class::isInstance)
                .map(VariableTree.class::cast).map(v -> v.getName().toString()).toList());
        List<MethodTree> methods = loader.getMembers().stream().filter(MethodTree.class::isInstance).map(MethodTree.class::cast).toList();
        assertEquals(List.of("<init>", "<init>", "define", "loadClass"), methods.stream().map(m -> m.getName().toString()).toList());
        MethodTree define = methods.get(2);
        assertTrue(define.getParameters().isEmpty());
        assertEquals(1, define.getBody().getStatements().size());
        MethodInvocationTree invocation = call(assertInstanceOf(ReturnTree.class, define.getBody().getStatements().getFirst()).getExpression());
        assertEquals("defineClass", invocation.getMethodSelect().toString());
        assertEquals(List.of("binary", "bytes", "0", "bytes.length"), invocation.getArguments().stream().map(Object::toString).toList());
        MethodTree load = methods.getLast();
        List<String> calls = new ArrayList<>();
        new TreeScanner<Void, Void>() {
            @Override public Void visitMethodInvocation(MethodInvocationTree n, Void unused) {
                calls.add(n.getMethodSelect().toString());
                return super.visitMethodInvocation(n, unused);
            }
        }.scan(load.getBody(), null);
        assertEquals(List.of("getClassLoadingLock", "definitions.containsKey", "super.loadClass", "findLoadedClass", "definitions.get", "defineClass", "resolveClass"), calls);
        String body = load.getBody().toString().replaceAll("\\s+", " ");
        assertTrue(body.contains("if (!definitions.containsKey(name)) return super.loadClass(name, resolve);"), body);
        assertTrue(body.contains("byte[] bytes = definitions.get(name);"), body);
        assertTrue(body.contains("c = defineClass(name, bytes, 0, bytes.length);"), body);
        assertTrue(body.contains("if (c == null)"), body);

    }

    private static List<Site> catches(Path root) throws Exception {
        var compiler = ToolProvider.getSystemJavaCompiler();
        assertNotNull(compiler, "the pinned JDK supplies javac's parser");
        DiagnosticCollector<JavaFileObject> diagnostics = new DiagnosticCollector<>();
        List<Site> result = new ArrayList<>();
        try (var files = Files.walk(root); var manager = compiler.getStandardFileManager(diagnostics, null, StandardCharsets.UTF_8)) {
            List<Path> sources = files.filter(p -> p.toString().endsWith(".java")).sorted().toList();
            assertFalse(sources.isEmpty());
            JavacTask task = (JavacTask) compiler.getTask(null, manager, diagnostics, List.of("-proc:none"), null,
                    manager.getJavaFileObjectsFromPaths(sources));
            for (CompilationUnitTree unit : task.parse()) {
                String file = root.relativize(Path.of(unit.getSourceFile().toUri())).toString().replace('\\', '/');
                int[] loaders = {0};
                new TreeScanner<Void, String>() {
                    @Override public Void visitClass(ClassTree node, String method) {
                        if (file.equals("achates/lift/ConstantExtraction.java") && node.getSimpleName().contentEquals("OnlyD")) {
                            loaders[0]++;
                            onlyD(node);
                        }
                        return super.visitClass(node, method);
                    }
                    @Override public Void visitMethod(MethodTree node, String method) {
                        return super.visitMethod(node, node.getName().toString());
                    }
                    @Override public Void visitTry(TryTree node, String method) {
                        for (CatchTree caught : node.getCatches()) {
                            result.add(new Site(file + " " + (method == null ? "<initializer>" : method) + " " + caught.getParameter().getType(), node));
                        }
                        return super.visitTry(node, method);
                    }
                }.scan(unit, null);
                if (file.equals("achates/lift/ConstantExtraction.java")) { assertEquals(1, loaders[0], "the declared OnlyD must exist exactly once"); }
            }
        }
        assertTrue(diagnostics.getDiagnostics().stream().noneMatch(d -> d.getKind() == Diagnostic.Kind.ERROR), diagnostics.getDiagnostics().toString());
        return result.stream().sorted(Comparator.comparing(Site::signature)).toList();
    }

    @Test
    void whereCheckRejectsExtraCallsAndLoaderOverrides() throws Exception {
        String relative = "achates/lift/ConstantExtraction.java";
        String source = Files.readString(sourceRoot().resolve(relative));
        Path copy = scratch.resolve(relative);
        Files.createDirectories(copy.getParent());
        List<Entry> expected = entries().stream().filter(e -> e.signature().startsWith(relative + " ")).toList();
        Files.writeString(copy, source);
        check(scratch, expected);
        for (String bad : List.of(
                source.replace("loader.define();\n            } catch", "loader.define(); MethodHandles.lookup();\n            } catch"),
                source.replace("lookup.findStaticGetter(c, name, type)", "lookup.findStaticGetter(c, key.name(), type)"),
                source.replace("Class<?> define() {", "@Override protected Class<?> loadClass(String name, boolean resolve) { return null; }\n        Class<?> define() {"),
                source.replace("OnlyD", "AnotherLoader"),
                source.replace("return defineClass(binary, bytes, 0, bytes.length);", "MethodHandles.lookup(); return defineClass(binary, bytes, 0, bytes.length);"))) {
            assertNotEquals(source, bad, "the plant must change the scratch source");
            Files.writeString(copy, bad);
            assertThrows(AssertionError.class, () -> check(scratch, expected));
        }
    }
}
