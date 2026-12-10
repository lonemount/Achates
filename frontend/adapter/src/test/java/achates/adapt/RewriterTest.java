package achates.adapt;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** {@code main} to {@code entry(parameters)}: what the rewrite writes, and what it refuses. */
@Tag("fast")
class RewriterTest {
  private static Rewriter.Result rw(String source) throws IOException {
    return Rewriter.rewrite(source, "Foo");
  }

  private static String skipCode(String source) throws IOException {
    Rewriter.Result r = rw(source);
    assertTrue(r.skip() != null, "expected a skip, got " + r.body());
    return r.skip().code();
  }

  private static String program(String body) {
    return "import org.sosy_lab.sv_benchmarks.Verifier;\n\npublic class Main {\n  public static void main(String[] args) {\n" + body.lines().map(l -> "    " + l).collect(java.util.stream.Collectors.joining("\n")) + "\n  }\n}\n";
  }

  @Test
  void nondeterministicCallsAreParametersInSourceOrderAndAssertionsThrow() throws IOException {
    Rewriter.Result r = rw(program("""
            int i = Verifier.nondetInt();
            boolean b = Verifier.nondetBoolean();
            Verifier.assume(i > 0 && Verifier.nondetInt() < 5);
            assert i != 0 : "zero";
            assert b;"""));
    assertNull(r.skip());
    assertEquals("""


        public class Foo {
          public static void entry(int nondet0, boolean nondet1, int nondet2) {
            int i = nondet0;
            boolean b = nondet1;
            { if (!(i > 0 && nondet2 < 5)) return; }
            { if (!(i != 0)) throw new AssertionError("zero"); }
            { if (!(b)) throw new AssertionError(); }
          }
        }
        """, r.body());
    assertEquals(List.of("int", "boolean", "int"), r.params().stream().map(Rewriter.Param::type).toList());
    assertEquals(2, r.asserts());
    assertEquals(1, r.assumes());
    assertEquals(1, r.renames());
  }

  @Test
  void aNondetCallInsideAnAssertionIsAParameterToo() throws IOException {
    Rewriter.Result r = rw(program("assert Verifier.nondetLong() != 0L : Verifier.nondetInt();"));
    assertNull(r.skip());
    assertTrue(r.body().contains("{ if (!(nondet0 != 0L)) throw new AssertionError(nondet1); }"), r.body());
    assertEquals(List.of("long", "int"), r.params().stream().map(Rewriter.Param::type).toList());
  }

  @Test
  void anAssertionInAHelperAndInsideAnIfWithoutBracesIsWrappedInBraces() throws IOException {
    Rewriter.Result r = rw("""
        public class Main {
          static void f(int x) {
            if (x > 0) assert x < 10; else x++;
          }
          public static void main(String[] args) { f(1); }
        }
        """);
    assertNull(r.skip());
    assertTrue(r.body().contains("if (x > 0) { if (!(x < 10)) throw new AssertionError(); } else x++;"), r.body());
  }

  @Test
  void theClassNameIsRenamedInCodeAndNotInStringsOrComments() throws IOException {
    Rewriter.Result r = rw("""
        // Main is the class
        public class Main {
          static int Y = 1;
          static String s = "Main";
          static int g() { return Main.Y; }
          public static void main(String[] args) { Main.g(); }
        }
        """);
    assertNull(r.skip());
    assertTrue(r.body().contains("// Main is the class"));
    assertTrue(r.body().contains("public class Foo {"));
    assertTrue(r.body().contains("\"Main\""));
    assertTrue(r.body().contains("return Foo.Y;"));
    assertTrue(r.body().contains("Foo.g();"));
    assertEquals(3, r.renames());
  }

  @Test
  void aVarargsOrCStyleOrFinalMainIsRecognised() throws IOException {
    for (String sig : List.of("String... args", "String args[]", "final String[] args", "java.lang.String[] args")) {
      Rewriter.Result r = rw("public class Main { public static void main(" + sig + ") throws Exception { } }");
      assertNull(r.skip(), sig);
      assertTrue(r.body().contains("public static void entry() throws Exception"), r.body());
    }
  }

  @Test
  void anAssumeIsAllowedInALoopAndAFinallyFreeTry() throws IOException {
    Rewriter.Result r = rw(program("""
            int n = Verifier.nondetInt();
            while (n > 0) {
              Verifier.assume(n != 7);
              n--;
            }
            try { Verifier.assume(n == 0); } catch (RuntimeException e) { }"""));
    assertNull(r.skip(), String.valueOf(r.skip()));
    assertEquals(2, r.assumes());
  }

  @Test
  void whatIsNotAdaptedHasAReasonCode() throws IOException {
    assertEquals("NONDET_REPEATED", skipCode(program("for (int k = 0; k < 3; k++) { int i = Verifier.nondetInt(); }")));
    assertEquals("NONDET_REPEATED", skipCode(program("while (true) { int i = Verifier.nondetInt(); break; }")));
    assertEquals("NONDET_REPEATED", skipCode(program("Runnable r = () -> Verifier.nondetInt();")));
    assertEquals("NONDET_REPEATED", skipCode(program("Object o = new Object() { int f = Verifier.nondetInt(); };")));
    assertEquals("NONDET_REPEATED", skipCode("import org.sosy_lab.sv_benchmarks.Verifier;\npublic class Main { static int h() { return Verifier.nondetInt(); }"
        + " public static void main(String[] a) { h(); } }"));
    assertEquals("ASSUME_CONTEXT", skipCode("import org.sosy_lab.sv_benchmarks.Verifier;\npublic class Main { static void h() { Verifier.assume(false); }"
        + " public static void main(String[] a) { h(); } }"));
    assertEquals("ASSUME_CONTEXT", skipCode(program("try { Verifier.assume(false); } finally { }")));
    assertEquals("UNSUPPORTED_VERIFIER_API", skipCode(program("String s = Verifier.nondetString();")));
    assertEquals("UNSUPPORTED_VERIFIER_API", skipCode("import org.sosy_lab.sv_benchmarks.Verifier;\nimport org.sosy_lab.sv_benchmarks.ObjectFactory;\n"
        + "public class Main { public static void main(String[] a) { } }"));
    assertEquals("ARGS_USED", skipCode("public class Main { public static void main(String[] args) { int n = args.length; } }"));
    assertEquals("NO_MAIN", skipCode("public class Main { void main() { } }"));
    assertEquals("NO_MAIN", skipCode("public class Main { static void main(String[] a) { } }"));
    assertEquals("AMBIGUOUS_MAIN", skipCode("public class Main { public static void main(String[] a) { } }\nclass Other { public static void main(String[] a) { } }"));
    assertEquals("HAS_PACKAGE", skipCode("package p;\npublic class Main { public static void main(String[] a) { } }"));
    assertEquals("EXTERNAL_IMPORT", skipCode("import org.junit.Assert;\npublic class Main { public static void main(String[] a) { } }"));
    assertEquals("NAME_CLASH", skipCode("public class Main { static int nondet0; public static void main(String[] a) { } }"));
    assertEquals("NAME_CLASH", skipCode("public class Main { static void entry() { } public static void main(String[] a) { } }"));
    assertEquals("NAME_CLASH", skipCode("public class Main { static int Foo; public static void main(String[] a) { } }"));
    assertEquals("PARSE_ERROR", skipCode("public class Main { public static void main(String[] a) { int x = ; } }"));
  }

  @Test
  void theHeaderEndsAtTheFirstClassAndIncludesItsJavadoc() throws IOException {
    String src = "// lead\nimport java.util.List;\n/** doc */\npublic class Main { public static void main(String[] a) { } }\n";
    Rewriter.Result r = rw(src);
    assertNull(r.skip());
    assertEquals(src.indexOf("public class"), r.headerEnd());
  }

  @Test
  void javaImportsAreKept() throws IOException {
    Rewriter.Result r = rw("import java.util.Random;\nimport org.sosy_lab.sv_benchmarks.Verifier;\npublic class Main { public static void main(String[] a) { new Random(); } }\n");
    assertNull(r.skip());
    assertTrue(r.body().startsWith("import java.util.Random;\n\npublic class Foo"), r.body());
  }

  @Test
  void aDroppedNondetCallIsAnEmptyStatementAndAParameter() throws IOException {
    Rewriter.Result r = rw(program("Verifier.nondetInt();"));
    assertNull(r.skip());
    assertEquals(1, r.params().size());
    assertTrue(r.body().contains("entry(int nondet0) {\n    ;\n"), r.body());
  }
}
