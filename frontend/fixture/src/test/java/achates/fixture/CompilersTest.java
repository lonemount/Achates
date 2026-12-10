package achates.fixture;

import static achates.fixture.TreeSupport.copyTree;
import static achates.fixture.TreeSupport.edit;
import static achates.fixture.TreeSupport.write;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** The three compilers of the build, and the memo of a compile (docs/fixture-format.md section 5). */
@Tag("fast")
class CompilersTest {
  @TempDir Path tmp;

  private static final String JAVA =
      "package p;\npublic class A {\n  static int f(int x) {\n    int s = 0;\n    for (int i = 0; i < x; i++) { s += i % 3 == 0 ? i : -i; }\n    return s;\n  }\n}\n";

  private static final String KOTLIN_HEADER =
      "// achates-fixture\n// source: jvm-spec\n// feature: KtAdd\n// compilers: kotlinc\n// milestone: M2\n// verdict: ACCEPT\n// evidence: diff+monitor\n";

  private Path compileWith(String compiler, String name, String source) throws IOException {
    Path src = tmp.resolve("src-" + compiler).resolve(name);
    Files.createDirectories(src.getParent());
    Files.writeString(src, source);
    Path out = Files.createDirectories(tmp.resolve("out-" + compiler));
    assertEquals(List.of(), Compilers.compile(compiler, src, out));
    return out;
  }

  @Test
  void ecjAndJavacWriteDifferentClassFilesForOneSource() throws IOException {
    byte[] j = Files.readAllBytes(compileWith("javac", "A.java", JAVA).resolve("p/A.class"));
    byte[] e = Files.readAllBytes(compileWith("ecj", "A.java", JAVA).resolve("p/A.class"));
    // the same Java 21 class-file version, written by two compilers: a build that ran javac under ecj's name would make these equal
    assertEquals(65, ((e[6] & 0xff) << 8) | (e[7] & 0xff));
    assertEquals(65, ((j[6] & 0xff) << 8) | (j[7] & 0xff));
    assertNotEquals(List.of(j.length, java.util.Arrays.hashCode(j)), List.of(e.length, java.util.Arrays.hashCode(e)));
  }

  @Test
  void kotlincWritesClassFilesWithItsOwnLibraryOnTheClassPath() throws IOException {
    Path out = compileWith("kotlinc", "KtA.kt", "package p\nfun f(x: Int): Int { var s = 0; for (i in 0 until x) { s += if (i % 3 == 0) i else -i }; return s }\n");
    assertTrue(Files.isRegularFile(out.resolve("p/KtAKt.class")));
    assertEquals(65, ((Files.readAllBytes(out.resolve("p/KtAKt.class"))[6] & 0xff) << 8) | (Files.readAllBytes(out.resolve("p/KtAKt.class"))[7] & 0xff));
    assertTrue(Files.isRegularFile(Compilers.kotlinStdlib()), Compilers.kotlinStdlib().toString());
    assertEquals(List.of(out, Compilers.kotlinStdlib()), Compilers.classPath("kotlinc", out));
    assertEquals(List.of(out), Compilers.classPath("javac", out));
  }

  @Test
  void theVersionsArePinned() {
    assertEquals("ecj 3.46.100", Compilers.version("ecj"));
    assertEquals("kotlinc 2.4.20", Compilers.version("kotlinc"));
    assertTrue(Compilers.version("javac").startsWith("javac 21."), Compilers.version("javac"));
  }

  @Test
  void aCompileErrorHasItsLineUnderEveryCompiler() throws IOException {
    for (String c : List.of("javac", "ecj")) {
      Path src = Files.writeString(Files.createDirectories(tmp.resolve("e-" + c)).resolve("B.java"), "package p;\npublic class B {\n  static int f() { return 1 +; }\n}\n");
      List<Compilers.Problem> ps = Compilers.compile(c, src, Files.createDirectories(tmp.resolve("eo-" + c)));
      assertFalse(ps.isEmpty(), c);
      assertEquals(3, ps.get(0).line(), c + " " + ps);
    }
    Path kt = Files.writeString(Files.createDirectories(tmp.resolve("e-kt")).resolve("B.kt"), "package p\nfun f(): Int {\n  return 1 +\n}\n");
    List<Compilers.Problem> ps = Compilers.compile("kotlinc", kt, Files.createDirectories(tmp.resolve("eo-kt")));
    assertFalse(ps.isEmpty());
    assertTrue(ps.get(0).line() >= 3, ps.toString());
  }

  @Test
  void theMemoKeyChangesWithTheBytesTheNameAndTheCompiler() throws IOException {
    Path a = Files.writeString(Files.createDirectories(tmp.resolve("k")).resolve("A.java"), JAVA);
    String k = CompileCache.key("javac", a);
    assertEquals(k, CompileCache.key("javac", a));
    assertNotEquals(k, CompileCache.key("ecj", a));
    Files.writeString(a, JAVA + " ");
    assertNotEquals(k, CompileCache.key("javac", a));
    Path other = Files.writeString(tmp.resolve("k/A2.java"), JAVA + " ");
    assertNotEquals(CompileCache.key("javac", a), CompileCache.key("javac", other));
  }

  @Test
  void aBuildAnswersFromTheMemoStoreAndRecompilesAChangedFile() throws IOException {
    copyTree(tmp);
    FixtureSet set = FixtureSet.load(tmp, List.of());
    Path store = tmp.resolve("store");
    FixtureBuild.Report first = FixtureBuild.build(set, 2, tmp.resolve("out1"), store);
    assertEquals(List.of(), first.errors());
    assertEquals(0, first.cached());
    assertTrue(first.compiled() > 0);
    FixtureBuild.Report second = FixtureBuild.build(set, 2, tmp.resolve("out2"), store);
    assertEquals(List.of(), second.errors());
    assertEquals(0, second.compiled(), second.lines().toString());
    assertEquals(first.compiled(), second.cached());
    assertEquals(first.built(), second.built());
    byte[] a = Files.readAllBytes(tmp.resolve("out1/ecj/java/spec/Implicit/spec/Implicit.class"));
    assertTrue(java.util.Arrays.equals(a, Files.readAllBytes(tmp.resolve("out2/ecj/java/spec/Implicit/spec/Implicit.class"))));
    edit(tmp, "java/spec/Implicit.java", "return a[1]; }", "return a[1] + 0; }");
    FixtureBuild.Report third = FixtureBuild.build(FixtureSet.load(tmp, List.of()), 2, tmp.resolve("out3"), store);
    assertEquals(2, third.compiled(), "Implicit under javac and ecj: " + third.lines());
    assertEquals(first.compiled() - 2, third.cached());
  }

  @Test
  void ecjFixturesAreBuiltByEcjNotByJavac() throws IOException {
    copyTree(tmp);
    FixtureBuild.Report r = FixtureBuild.build(FixtureSet.load(tmp, List.of()), 2, tmp.resolve("out"));
    assertEquals(List.of(), r.errors());
    byte[] j = Files.readAllBytes(tmp.resolve("out/javac/java/spec/Implicit/spec/Implicit.class"));
    byte[] e = Files.readAllBytes(tmp.resolve("out/ecj/java/spec/Implicit/spec/Implicit.class"));
    assertFalse(java.util.Arrays.equals(j, e), "the ecj variant is javac's class file under another name");
  }

  @Test
  void aKotlinFixtureBuildsWithItsLibraryAndFindsItsFacadeClass() throws IOException {
    write(tmp, "kotlin/spec/KtAdd.kt", KOTLIN_HEADER + "// method: add(II)I\n\npackage spec\n\nfun add(a: Int, b: Int): Int = a + b\n");
    FixtureSet set = FixtureSet.load(tmp, List.of());
    assertEquals(List.of(), set.errors());
    FixtureBuild.Report r = FixtureBuild.build(set, 2, tmp.resolve("out"));
    assertEquals(List.of(), r.errors());
    assertTrue(r.lines().stream().anyMatch(l -> l.startsWith("built kotlinc kotlin/spec/KtAdd.kt: ") && l.contains("1 judged method")), r.lines().toString());
    assertTrue(Files.isRegularFile(tmp.resolve("out/kotlinc/kotlin/spec/KtAdd/spec/KtAddKt.class")));
    // at M1 the fixture (milestone M2) waits
    FixtureBuild.Report m1 = FixtureBuild.build(set, 1, tmp.resolve("out-m1"));
    assertTrue(m1.lines().contains("deferred kotlin/spec/KtAdd.kt::add(II)I (M2)"), m1.lines().toString());
    assertEquals(0, m1.built());
  }

  @Test
  void aKotlinClassNamedAfterTheFileIsThePrimaryClass() throws IOException {
    write(tmp, "kotlin/spec/KtBox.kt", KOTLIN_HEADER.replace("KtAdd", "KtBox") + "// method: KtBox#inc(I)I\n\npackage spec\n\nclass KtBox {\n  companion object { @JvmStatic fun inc(a: Int): Int = a + 1 }\n}\n");
    FixtureSet set = FixtureSet.load(tmp, List.of());
    assertEquals(List.of(), set.errors());
    FixtureBuild.Report r = FixtureBuild.build(set, 2, tmp.resolve("out"));
    assertEquals(List.of(), r.errors());
    assertTrue(Files.isRegularFile(tmp.resolve("out/kotlinc/kotlin/spec/KtBox/spec/KtBox.class")));
  }

  @Test
  void aWitnessInKotlinRunsAgainstThePinnedLibrary() throws IOException {
    Path out = compileWith("kotlinc", "Drv.kt", "package p\nobject Drv {\n  @JvmStatic fun run() { check(intArrayOf(1, 2).toList().size == 2) }\n}\n");
    assertEquals(null, WitnessRunner.run(Compilers.classPath("kotlinc", out), "p/Drv", "run", "()V", null));
    // without the library on the class path the same witness fails to run, which is why section 5 puts it there
    assertTrue(WitnessRunner.run(List.of(out), "p/Drv", "run", "()V", null).contains("NoClassDefFoundError"));
  }
}
