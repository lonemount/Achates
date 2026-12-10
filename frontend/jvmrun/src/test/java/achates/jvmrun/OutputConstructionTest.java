package achates.jvmrun;

import static org.junit.jupiter.api.Assertions.*;

import com.sun.source.tree.*;
import com.sun.source.util.JavacTask;
import com.sun.source.util.TreePath;
import com.sun.source.util.TreePathScanner;
import com.sun.source.util.TreeScanner;
import java.net.URI;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.HashSet;
import java.util.Set;
import javax.tools.Diagnostic;
import javax.tools.DiagnosticCollector;
import javax.tools.JavaFileObject;
import javax.tools.SimpleJavaFileObject;
import javax.tools.ToolProvider;
import javax.lang.model.element.Modifier;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * FR3 source census: a bounded Java syntax check of main sources in jvmrun, conformance, diff and verify.
 * Parses names, not attributed types or data flow: getInputStream/getErrorStream/inputReader/errorReader;
 * redirectOutput/redirectError/redirectErrorStream; one-argument to/appendTo; ChildLines/ChildOutput/
 * EvidenceChannel/EvidenceFrames; SocketChannel/ServerSocketChannel/Socket/ServerSocket/Channels;
 * openSocketChannel/openServerSocketChannel; startPipeline; diagnostics; every declared EvidenceChannel
 * field (EvidenceChannel must be a class without an explicit superclass); literal fd path components
 * (including /proc/<pid>/fd paths); and ChildOutput's unqualified
 * read/drain. Direct calls (including receivers declared with var),
 * qualified names, Unicode escapes and comments between tokens are parsed. Listed accessor/redirect/
 * factory method references and static reader imports are refused. Ordinary imports name types only;
 * a helper imported from ChildOutput is guarded at its unqualified read/drain call inside that file.
 * Exceptions require a full top-level declaring type, module/source path and exact parsed parameter
 * types in SITES (plus LeanRunClient.request(Path, String[]) and request(Path, long, String[])).
 * Each constructor and overload is checked separately. Named reader/drain thread lambdas, EvidenceChannel.connect's
 * drains.add(drainDiagnostics(process accessor)) shape, and BatchProcess.attempt's initial JVM dispatch.
 * Other overloads, nested classes and added helper methods do not inherit those exceptions.
 * Comments are ignored; strings are checked only for the reserved fd path component, regardless of the
 * opening API, including concatenated paths, format templates and separate Path.resolve components.
 * Limits: no type attribution or general data flow, including aliases across files, inherited APIs,
 * cross-file shadow types/constants, or paths assembled without a literal fd component (characters,
 * encoded/computed fragments, external input or an alternate procfs mount path without that component).
 * Reflection/MethodHandle lookups and dynamic linkage that hide the listed names, native code, runtime
 * generated code, external commands (including shell pipelines/descriptor reopening), and unlisted JDK
 * or library acquisition APIs are outside this finite syntax inventory, whether existing or future.
 * Ordinary lambdas and method references with listed names are checked, including constructor references.
 * Allowed signatures' bodies, arguments, helpers, named thread lambdas and drain/discard expressions
 * are not proved to preserve their roles (e.g. a named Lean reader given a JVM command). Arbitrary
 * aliases are not resolved. The census alone does not close FR3's class.
 * The framed replies and private socket by construction, and plants P1 to P10 against the real runner,
 * also guard that class; see docs/notes/m6-p1-f1-launchers.md for the inventory and limits.
 */
@Tag("fast")
class OutputConstructionTest {
  private static final Set<String> STREAMS = Set.of("getInputStream", "getErrorStream", "inputReader", "errorReader");
  private static final Set<String> REDIRECTS = Set.of("redirectOutput", "redirectError", "redirectErrorStream");
  private static final Set<String> READERS = Set.of("ChildLines", "ChildOutput", "EvidenceChannel", "EvidenceFrames",
      "SocketChannel", "ServerSocketChannel", "Socket", "ServerSocket", "Channels");
  // Parsed parameter types, including generic arguments and arrays (javac represents varargs as arrays).
  // Every exception names one signature; adding an overload never grants that overload a role.
  private static final Map<String, List<String>> SITES = Map.ofEntries(
      Map.entry("achates.jvmrun.Worker#<init>", List.of("List<Path>", "List<String>")),
      Map.entry("achates.jvmrun.Worker#request", List.of("String", "long")),
      Map.entry("achates.jvmrun.WorkerMain#main", List.of("String[]")),
      Map.entry("achates.jvmrun.HeapMonitor#computeCodeHash", List.of()),
      Map.entry("achates.conformance.Harness#capture", List.of("Path", "String[]")),
      Map.entry("achates.conformance.Harness#buildRunner", List.of()),
      Map.entry("achates.conformance.Harness#runVectors", List.of()),
      Map.entry("achates.conformance.BatchProcess#attempt", List.of("List<String>", "Path", "List<String>", "int", "long", "long", "boolean")),
      Map.entry("achates.conformance.BatchProcess#attemptJvm", List.of("List<String>", "Path", "List<String>", "int", "long", "long")),
      Map.entry("achates.conformance.Hashes#jarContents", List.of("Path")),
      Map.entry("achates.conformance.JvmBatch#main", List.of("String[]")),
      Map.entry("achates.diff.Fingerprints#capture", List.of("Path", "String[]")),
      Map.entry("achates.verify.ChildLines#<init>", List.of("Process")),
      Map.entry("achates.verify.ChildOutput#read", List.of("Process", "List<String>", "BiPredicate<Integer, String>")),
      Map.entry("achates.verify.ChildOutput#drain", List.of("Process")),
      Map.entry("achates.verify.EvidenceChannel#<init>", List.of()),
      Map.entry("achates.verify.EvidenceChannel#connect", List.of("Process", "long")),
      Map.entry("achates.verify.EvidenceChannel#await", List.of("Selector", "long", "String", "Process")),
      Map.entry("achates.verify.EvidenceChannel#drainDiagnostics", List.of("InputStream")),
      Map.entry("achates.verify.EvidenceChannel#diagnostics", List.of()),
      Map.entry("achates.verify.EvidenceChannel#joinDrains", List.of()),
      Map.entry("achates.verify.EvidenceChannel#close", List.of()));

  @Test
  void childStandardOutputIsReadOnlyInsideTheConstructions() throws Exception {
    var sources = new ArrayList<JavaFileObject>();
    for (String module : List.of("jvmrun", "conformance", "diff", "verify")) {
      Path directory = Path.of(System.getProperty("achates.output." + module + ".sources"));
      try (var files = Files.walk(directory)) {
        for (Path file : files.filter(p -> p.toString().endsWith(".java")).sorted().toList()) {
          sources.add(source(module + "/" + directory.relativize(file), Files.readString(file)));
        }
      }
    }
    census(sources);
  }

  @Test
  void everyAcquisitionApiIsRestrictedAcrossTheModules() throws Exception {
    var forbidden = new ArrayList<String>();
    for (String api : STREAMS) {
      forbidden.add("p." + api + "();");
      forbidden.add("var deferred = p::" + api + ";");
      forbidden.add("p./* split token boundary */" + api + "();");
      forbidden.add("p." + "\\" + "u" + String.format("%04x", (int) api.charAt(0)) + api.substring(1) + "();");
    }
    for (String api : List.of("redirectOutput", "redirectError")) {
      for (String target : List.of("file", "path", "path.toFile()", "redirect", "Redirect.to(file)", "Redirect.appendTo(file)"))
        forbidden.add("builder." + api + "(" + target + ");");
      forbidden.add("var deferred = builder::" + api + ";");
    }
    forbidden.addAll(List.of("builder.redirectErrorStream(true);", "builder.redirectErrorStream(merge);",
        "p.inputReader(java.nio.charset.StandardCharsets.UTF_8);", "p.errorReader(\"UTF-8\");",
        "var deferred = builder::redirectErrorStream;", "Redirect.to(file);", "Redirect.appendTo(file);",
        "var deferred = Redirect::to;", "var deferred = Redirect::appendTo;",
        "new achates.verify.ChildLines(p);", "achates.verify.ChildOutput.read(p, command, closing);",
        "achates.verify.ChildOutput.drain(p);", "var deferred = achates.verify.ChildOutput::drain;",
        "new achates.verify.EvidenceChannel();", "new achates.value.EvidenceFrames(socket);",
        "java.nio.channels.SocketChannel.open();", "java.nio.channels.ServerSocketChannel.open();",
        "new java.net.Socket();", "new java.net.ServerSocket();", "java.nio.channels.Channels.newInputStream(channel);"));
    for (String module : List.of("jvmrun", "conformance", "diff", "verify")) {
      for (String body : forbidden) {
        var input = source(module + "/achates/Probe.java", "package achates; class Probe { void probe() { " + body + " } }");
        AssertionError caught = assertThrows(AssertionError.class, () -> census(List.of(input)), module + ": " + body);
        assertTrue(caught.getMessage().startsWith("child-output API outside its named construction role:"), caught.getMessage());
      }
      census(List.of(source(module + "/achates/Probe.java", """
          package achates;
          import static java.lang.ProcessBuilder.Redirect.DISCARD;
          class Probe { void diagnostics() {
            builder.redirectOutput(ProcessBuilder.Redirect.DISCARD);
            builder.redirectError(DISCARD);
            builder.redirectError(java.lang.ProcessBuilder.Redirect.INHERIT);
            builder.redirectErrorStream(false);
            String example = "p.getInputStream()"; // p.errorReader() is only a comment
          } }
          """)));
    }
  }

  @Test
  void constructionNamesDoNotExemptOtherMethodsOrOverloads() {
    for (String owner : List.of("ChildLines", "ChildOutput", "EvidenceChannel", "LeanRunClient")) {
      var input = source("verify/achates/verify/" + owner + ".java",
          "package achates.verify; class " + owner + " { void extra(Process p) { p.getInputStream(); } }");
      assertThrows(AssertionError.class, () -> census(List.of(input)), owner);
    }
    var overload = source("diff/achates/diff/Fingerprints.java", """
        package achates.diff; class Fingerprints {
          void capture(Process p) { ChildOutput.drain(p); }
          void capture(String s) {}
        }
        """);
    assertThrows(AssertionError.class, () -> census(List.of(overload)));
    var shadow = source("verify/achates/verify/Probe.java", """
        package achates.verify;
        import static java.lang.ProcessBuilder.Redirect.DISCARD;
        class Probe { void output(ProcessBuilder builder, java.io.File DISCARD) { builder.redirectOutput(DISCARD); } }
        """);
    assertThrows(AssertionError.class, () -> census(List.of(shadow)));
    var socket = source("verify/achates/verify/EvidenceChannel.java", """
        package achates.verify; class EvidenceChannel { void extra() { connection.read(buffer); } }
        """);
    assertThrows(AssertionError.class, () -> census(List.of(socket)));
  }

  @Test
  void fullDeclaringTypesAndParameterTypesSelectEachSite() throws Exception {
    // The genuine constructor keeps its role even with a harmless added overload.
    census(List.of(source("verify/achates/verify/ChildLines.java", """
        package achates.verify; class ChildLines {
          ChildLines(Process p) { p.getInputStream(); }
          ChildLines(String label) {}
        }
        """)));
    for (String parameters : List.of("String p", "Process p, int n", "java.lang.Process p")) {
      assertThrows(AssertionError.class, () -> census(List.of(source("verify/achates/verify/ChildLines.java",
          "package achates.verify; class ChildLines { ChildLines(" + parameters + ") { p.getInputStream(); } }"))));
    }
    for (String declaration : List.of(
        "package achates.conformance; class Other { static class Harness { static void capture(Path p, String... a) { ChildOutput.drain(p); } } }",
        "package another; class Harness { static void capture(Path p, String... a) { ChildOutput.drain(p); } }",
        "package achates.conformance; class Harness { static void capture(Path p, Set<String> a) { ChildOutput.drain(p); } }",
        "package achates.conformance; class Harness { static void capture(Path p, List<String> c) { ChildOutput.drain(p); } }")) {
      assertThrows(AssertionError.class, () -> census(List.of(source("conformance/achates/conformance/Harness.java", declaration))));
    }
  }

  @Test
  void pipelinesDescriptorPathsAndRenamedChannelFieldsAreRestricted() throws Exception {
    for (String module : List.of("jvmrun", "conformance", "diff", "verify")) {
      for (String body : List.of("ProcessBuilder.startPipeline(builders);", "startPipeline(builders);",
          "var later = ProcessBuilder::startPipeline;",
          "new java.io.FileInputStream(\"/proc/\" + child.pid() + \"/fd/1\");",
          "Files.newInputStream(Path.of(String.format(\"/proc/%d/fd/2\", pid)));",
          "Files.readAllLines(Path.of(\"/proc\", pid, \"fd\", \"1\"));",
          "var path = root.resolve(\"fd\").resolve(number);")) {
        assertThrows(AssertionError.class, () -> census(List.of(source(module + "/achates/Probe.java",
            "package achates; class Probe { void probe() { " + body + " } }"))), body);
      }
    }
    for (String member : List.of(
        "Object anotherName() { return this.saved; }",
        "EvidenceChannel(Object out) { out.accept(() -> saved); }",
        "Object alias = saved;",
        "class Nested { Object anotherName() { return saved; } }")) {
      assertThrows(AssertionError.class, () -> census(List.of(source("verify/achates/verify/EvidenceChannel.java",
          "package achates.verify; class EvidenceChannel { private final Object saved = new Object(); " + member + " }"))), member);
    }
  }

  @Test
  void channelCannotExposeStateThroughImplicitOrInheritedMembers() throws Exception {
    census(List.of(source("verify/achates/verify/EvidenceChannel.java",
        "package achates.verify; class EvidenceChannel { private StringBuilder tail; }")));
    for (String declaration : List.of(
        "record EvidenceChannel(StringBuilder tail) {}",
        "abstract class ChannelBase { protected StringBuilder tail; } "
            + "class EvidenceChannel extends ChannelBase { StringBuilder lastText() { return tail; } }")) {
      AssertionError caught = assertThrows(AssertionError.class, () -> census(List.of(source(
          "verify/achates/verify/EvidenceChannel.java", "package achates.verify; " + declaration))));
      assertTrue(caught.getMessage().startsWith("child-output API outside its named construction role:"), caught.getMessage());
    }
  }

  private static JavaFileObject source(String name, String text) {
    return new SimpleJavaFileObject(URI.create("string:///" + name), JavaFileObject.Kind.SOURCE) {
      @Override public CharSequence getCharContent(boolean ignoreEncodingErrors) { return text; }
    };
  }

  private static void census(List<JavaFileObject> sources) throws Exception {
    var compiler = ToolProvider.getSystemJavaCompiler();
    assertNotNull(compiler, "the census requires the pinned JDK's Java parser");
    var diagnostics = new DiagnosticCollector<JavaFileObject>();
    try (var files = compiler.getStandardFileManager(diagnostics, null, null)) {
      var task = (JavacTask) compiler.getTask(null, files, diagnostics, List.of("-proc:none", "--release", "21"), null, sources);
      // Parse, without attribution: no product classpath or execution, including for new source files.
      // The parser decodes Unicode escapes and handles comments, literals, lambdas and method references.
      for (var unit : task.parse()) new Census(unit).scan(unit, null);
      assertTrue(diagnostics.getDiagnostics().stream().noneMatch(d -> d.getKind() == Diagnostic.Kind.ERROR),
          () -> "unparseable census input: " + diagnostics.getDiagnostics());
    }
  }

  private static final class Census extends TreePathScanner<Void, Void> {
    private final CompilationUnitTree unit;
    private final String file;
    private final Set<String> declarations = new HashSet<>();
    private final Set<String> channelFields = new HashSet<>();
    Census(CompilationUnitTree unit) {
      this.unit = unit;
      file = unit.getSourceFile().getName();
      // A File named DISCARD, or a user-defined Redirect, is not the JDK constant.
      new TreeScanner<Void, Void>() {
        @Override public Void visitClass(ClassTree tree, Void unused) {
          declarations.add(tree.getSimpleName().toString());
          return super.visitClass(tree, unused);
        }
        @Override public Void visitVariable(VariableTree tree, Void unused) {
          declarations.add(tree.getName().toString());
          return super.visitVariable(tree, unused);
        }
        @Override public Void visitTypeParameter(TypeParameterTree tree, Void unused) {
          declarations.add(tree.getName().toString());
          return super.visitTypeParameter(tree, unused);
        }
      }.scan(unit, null);
      for (Tree type : unit.getTypeDecls()) if (type instanceof ClassTree c
          && declaringType(c, "achates.verify.EvidenceChannel")) {
        require(c.getKind() == Tree.Kind.CLASS, "EvidenceChannel declared as a " + c.getKind() + " (implicit members)");
        require(c.getExtendsClause() == null, "EvidenceChannel has an explicit superclass (inherited state)");
        for (Tree member : c.getMembers()) if (member instanceof VariableTree field) {
          require(field.getModifiers().getFlags().contains(Modifier.PRIVATE), "non-private channel field " + field.getName());
          channelFields.add(field.getName().toString());
        }
      }
    }

    private boolean redirectConstant(String target) {
      if (!target.endsWith(".DISCARD") && !target.endsWith(".INHERIT")
          && !Set.of("DISCARD", "INHERIT").contains(target)) return false;
      String first = target.split("\\.")[0];
      if (declarations.contains(first)) return false;
      return switch (first) {
        case "java" -> target.startsWith("java.lang.ProcessBuilder.Redirect.");
        case "ProcessBuilder" -> target.startsWith("ProcessBuilder.Redirect.")
            && unit.getImports().stream().noneMatch(i -> i.getQualifiedIdentifier().toString().endsWith(".ProcessBuilder")
                && !i.getQualifiedIdentifier().toString().equals("java.lang.ProcessBuilder"));
        case "Redirect" -> unit.getImports().stream().anyMatch(i -> !i.isStatic()
            && i.getQualifiedIdentifier().toString().equals("java.lang.ProcessBuilder.Redirect"));
        case "DISCARD", "INHERIT" -> unit.getImports().stream().anyMatch(i -> i.isStatic()
            && i.getQualifiedIdentifier().toString().equals("java.lang.ProcessBuilder.Redirect." + target));
        default -> false;
      };
    }

    private boolean declaringType(ClassTree type, String owner) {
      String module = owner.split("\\.")[1];
      return file.endsWith("/" + module + "/" + owner.replace('.', '/') + ".java")
          && unit.getTypeDecls().contains(type)
          && (unit.getPackageName() + "." + type.getSimpleName()).equals(owner);
    }

    private boolean site(String owner, String method) {
      List<String> parameters = SITES.get(owner + "#" + method);
      if (parameters == null) return false;
      return site(owner, method, parameters);
    }

    private boolean signature(MethodTree method, String name, List<String> parameters) {
      return method.getName().contentEquals(name)
          && method.getParameters().stream().map(p -> p.getType().toString()).toList().equals(parameters);
    }

    private boolean site(String owner, String method, List<String> parameters) {
      for (TreePath p = getCurrentPath(); p != null; p = p.getParentPath()) {
        if (p.getLeaf() instanceof MethodTree m) {
          Tree parent = p.getParentPath().getLeaf();
          return signature(m, method, parameters) && parent instanceof ClassTree c && declaringType(c, owner)
              && c.getMembers().stream().filter(t -> t instanceof MethodTree other
                  && signature(other, method, parameters)).count() == 1;
        }
        if (p.getLeaf() instanceof ClassTree) return false;
      }
      return false;
    }

    private boolean leanOutput() {
      return site("achates.conformance.Harness", "capture") || site("achates.conformance.Harness", "buildRunner")
          || site("achates.conformance.Harness", "runVectors") || site("achates.diff.Fingerprints", "capture");
    }

    private boolean batchLean() { return site("achates.conformance.BatchProcess", "attempt"); }

    private boolean leanRunClient() {
      return site("achates.verify.LeanRunClient", "request", List.of("Path", "String[]"))
          || site("achates.verify.LeanRunClient", "request", List.of("Path", "long", "String[]"));
    }

    private void require(boolean permitted, String api) {
      assertTrue(permitted, () -> "child-output API outside its named construction role: " + api + " in " + file);
    }

    // An exemption follows the method and the actual acquisition expression, never a whole source file.
    private boolean thread(String name) {
      boolean lambda = false;
      for (TreePath p = getCurrentPath(); p != null; p = p.getParentPath()) {
        if (p.getLeaf() instanceof LambdaExpressionTree) lambda = true;
        if (lambda && p.getLeaf() instanceof VariableTree v) return v.getName().contentEquals(name)
            && v.getInitializer() instanceof MethodInvocationTree start && method(start).equals("start");
        if (p.getLeaf() instanceof MethodTree || p.getLeaf() instanceof ClassTree) return false;
      }
      return false;
    }

    private boolean diagnostic(String api) {
      // Both evidence standard streams go directly into the bounded diagnostic drain, not a reply parser.
      TreePath select = getCurrentPath().getParentPath();
      TreePath call = select == null ? null : select.getParentPath();
      TreePath outerCall = call == null ? null : call.getParentPath();
      return site("achates.verify.EvidenceChannel", "connect")
          && (api.equals("getInputStream") || api.equals("getErrorStream"))
          && select.getLeaf() instanceof MethodInvocationTree stream && stream.getArguments().isEmpty()
          && call.getLeaf() instanceof MethodInvocationTree drain && drain.getMethodSelect().toString().equals("drainDiagnostics")
          && drain.getArguments().size() == 1 && drain.getArguments().getFirst() == stream
          && outerCall != null && outerCall.getLeaf() instanceof MethodInvocationTree add
          && add.getMethodSelect().toString().equals("drains.add") && add.getArguments().size() == 1;
    }

    private boolean stream(String api) {
      if (diagnostic(api)) return true;
      if (api.equals("getInputStream")) {
        if (site("achates.verify.ChildLines", "<init>") || site("achates.verify.ChildOutput", "drain")) return true;
        if (leanRunClient() && thread("reader")) return true;
        // These are jar-entry APIs, not Process APIs; scope both receiver and method.
        Tree leaf = getCurrentPath().getLeaf();
        return leaf instanceof MemberSelectTree s && (
            site("achates.jvmrun.HeapMonitor", "computeCodeHash") && s.getExpression().toString().equals("jar")
            || site("achates.conformance.Hashes", "jarContents") && s.getExpression().toString().equals("zip"))
            && getCurrentPath().getParentPath().getLeaf() instanceof MethodInvocationTree call
            && call.getArguments().size() == 1 && call.getArguments().getFirst().toString().equals("e");
      }
      return api.equals("getErrorStream") && (batchLean() && thread("drain")
          || leanRunClient() && thread("drain"));
    }

    private boolean reader(String name) {
      return switch (name) {
        case "ChildLines" -> batchLean();
        case "ChildOutput" -> leanOutput() || site("achates.verify.ChildOutput", "read")
            || site("achates.verify.ChildOutput", "drain");
        case "EvidenceChannel" -> site("achates.jvmrun.Worker", "<init>")
            || site("achates.conformance.BatchProcess", "attemptJvm");
        case "EvidenceFrames" -> site("achates.verify.EvidenceChannel", "connect")
            || site("achates.jvmrun.WorkerMain", "main") || site("achates.conformance.JvmBatch", "main");
        case "ServerSocketChannel" -> site("achates.verify.EvidenceChannel", "<init>");
        default -> false;
      };
    }

    @Override public Void visitImport(ImportTree tree, Void unused) {
      // Ordinary imports only name a type. Static imports could hide acquisition behind read()/drain()/to().
      if (tree.isStatic()) {
        String imported = tree.getQualifiedIdentifier().toString();
        require(READERS.stream().noneMatch(n -> imported.contains("." + n + "."))
            && (!imported.contains("ProcessBuilder.Redirect.")
                || imported.endsWith(".DISCARD") || imported.endsWith(".INHERIT")), "static import " + imported);
      }
      return null;
    }

    @Override public Void visitMethod(MethodTree tree, Void unused) {
      if (site("achates.conformance.BatchProcess", "attempt")) {
        assertNotNull(tree.getBody());
        assertFalse(tree.getBody().getStatements().isEmpty());
        assertEquals("if (evidenceJvm) return attemptJvm(command, directory, input, from, perCallMillis, startupMillis);",
            tree.getBody().getStatements().getFirst().toString(), "Lean reader must follow JVM dispatch");
      }
      return super.visitMethod(tree, unused);
    }

    @Override public Void visitVariable(VariableTree tree, Void unused) {
      // Uninitialized fields hold the constructed channel/frames; they acquire no output.
      if (tree.getInitializer() == null
          && getCurrentPath().getParentPath().getLeaf() instanceof ClassTree c && declaringType(c, "achates.jvmrun.Worker")
          && (tree.getName().contentEquals("channel") && tree.getType().toString().equals("EvidenceChannel")
              || tree.getName().contentEquals("frames") && tree.getType().toString().equals("EvidenceFrames"))) return null;
      if (tree.getInitializer() == null
          && getCurrentPath().getParentPath().getLeaf() instanceof ClassTree c && declaringType(c, "achates.verify.EvidenceChannel")
          && (tree.getName().contentEquals("connection") && tree.getType().toString().equals("SocketChannel")
              || tree.getName().contentEquals("listener") && tree.getType().toString().equals("ServerSocketChannel"))) return null;
      return super.visitVariable(tree, unused);
    }

    private void channelField(String name) {
      // Collect every field, not just today's socket/tail names: renaming storage or adding an alias
      // must not grant a new constructor, getter, nested helper or initializer access to the data.
      if (channelFields.contains(name))
        require(List.of("<init>", "connect", "await", "close", "drainDiagnostics", "diagnostics", "joinDrains")
            .stream().anyMatch(m -> site("achates.verify.EvidenceChannel", m)), "the channel's private state " + name);
    }

    @Override public Void visitIdentifier(IdentifierTree tree, Void unused) {
      channelField(tree.getName().toString());
      if (READERS.contains(tree.getName().toString())) require(reader(tree.getName().toString()), tree.toString());
      return super.visitIdentifier(tree, unused);
    }

    @Override public Void visitMemberSelect(MemberSelectTree tree, Void unused) {
      String name = tree.getIdentifier().toString();
      channelField(name);
      if (STREAMS.contains(name)) require(stream(name), name);
      if (READERS.contains(name)) require(reader(name), name);
      return super.visitMemberSelect(tree, unused);
    }

    @Override public Void visitMemberReference(MemberReferenceTree tree, Void unused) {
      String name = tree.getName().toString();
      // A deferred accessor/redirect cannot establish the direct drain/discard shape at this site.
      require(!STREAMS.contains(name) && !REDIRECTS.contains(name)
          && !Set.of("to", "appendTo", "openSocketChannel", "openServerSocketChannel", "diagnostics", "startPipeline").contains(name),
          "method reference " + tree);
      return super.visitMemberReference(tree, unused);
    }

    @Override public Void visitMethodInvocation(MethodInvocationTree tree, Void unused) {
      String api = method(tree);
      if (api.equals("startPipeline")) require(false, "process pipeline " + api);
      if (STREAMS.contains(api) && tree.getMethodSelect() instanceof IdentifierTree) require(false, api);
      if (Set.of("openSocketChannel", "openServerSocketChannel").contains(api)) require(false, "socket factory " + api);
      if (api.equals("diagnostics"))
        require(site("achates.jvmrun.Worker", "request") || site("achates.conformance.BatchProcess", "attemptJvm"),
            "the drains' text outside an error or report");
      if (Set.of("drain", "read").contains(api) && tree.getMethodSelect() instanceof IdentifierTree
          && file.endsWith("/achates/verify/ChildOutput.java"))
        require(site("achates.verify.ChildOutput", "read"), "ChildOutput's reader outside its named methods");
      if (api.equals("read") && file.endsWith("/achates/verify/EvidenceChannel.java"))
        require(site("achates.verify.EvidenceChannel", "connect") || site("achates.verify.EvidenceChannel", "drainDiagnostics"),
            "raw channel/diagnostic read");
      if (REDIRECTS.contains(api)) {
        boolean permitted = false;
        if (tree.getArguments().size() == 1) {
          String target = tree.getArguments().getFirst().toString();
          if (api.equals("redirectErrorStream")) {
            permitted = target.equals("false") || target.equals("true") && leanOutput();
          } else {
            permitted = redirectConstant(target);
          }
        }
        // File/Path/Redirect variables, getters and references fail closed. No redirected output can be read back.
        require(permitted, api);
      }
      // Both Redirect factories take exactly one File. Reserve that signature regardless of receiver,
      // including a Redirect held in a variable. ObjectValues.to(Datum, ValueType) is a different API.
      if ((api.equals("to") || api.equals("appendTo")) && tree.getArguments().size() == 1)
        require(false, "redirect factory " + api);
      return super.visitMethodInvocation(tree, unused);
    }

    @Override public Void visitLiteral(LiteralTree tree, Void unused) {
      if (tree.getValue() instanceof String text)
        require(!java.util.regex.Pattern.compile("(^|/)fd(/|$)").matcher(text).find(),
            "descriptor path component (including /proc/<pid>/fd): " + text);
      return super.visitLiteral(tree, unused);
    }
  }

  private static String method(MethodInvocationTree call) {
    Tree select = call.getMethodSelect();
    return select instanceof MemberSelectTree s ? s.getIdentifier().toString() : select.toString();
  }
}
