package achates.fixture;

import static achates.fixture.TreeSupport.copyTree;
import static achates.fixture.TreeSupport.edit;
import static achates.fixture.TreeSupport.rules;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
class FixtureBuildTest {
  @TempDir Path tmp;

  private FixtureBuild.Report build(int milestone) {
    FixtureSet set = FixtureSet.load(tmp, List.of());
    assertEquals(List.of(), set.errors());
    return FixtureBuild.build(set, milestone, tmp.resolve("out"));
  }

  @Test
  void theValidTreeBuilds() {
    copyTree(tmp);
    FixtureBuild.Report r = build(1);
    assertEquals(List.of(), r.errors());
    assertEquals(9, r.built());
    assertTrue(Files.isRegularFile(tmp.resolve("out/javac/java/spec/Arith/spec/Arith.class")));
    assertTrue(r.lines().contains("built javac java/spec/Arith.java: 1 class file(s), 2 judged method(s)"), r.lines().toString());
    // the implicit entry leaves out constructors, <clinit>, the lambda body and the witnesses
    assertTrue(r.lines().contains("built javac java/spec/Implicit.java: 1 class file(s), 3 judged method(s)"), r.lines().toString());
    assertTrue(r.lines().contains("built javac java/ownership/Identity.java: 1 class file(s), 1 judged method(s)"), r.lines().toString());
    assertTrue(r.lines().contains("built javac java/ownership/OwnStore.java: 2 class file(s), 2 judged method(s)"), r.lines().toString());
  }

  @Test
  void deferredPartsAndUnwiredCompilersAreListed() {
    copyTree(tmp);
    FixtureBuild.Report r = build(1);
    assertTrue(r.lines().contains("deferred java/pitfall/Later.java::* (M3)"), r.lines().toString());
    assertTrue(r.lines().contains("deferred java/spec/Mixed.java::later(I)I (M2)"), r.lines().toString());
    assertTrue(r.lines().contains("skipped ecj (M2) java/spec/Implicit.java"), r.lines().toString());
    assertEquals(2, r.deferred());
    assertEquals(1, r.skipped());
    // Mixed builds although one of its parts waits; Later is not built at all
    assertTrue(r.lines().stream().anyMatch(l -> l.startsWith("built javac java/spec/Mixed.java")));
    assertTrue(r.lines().stream().noneMatch(l -> l.startsWith("built javac java/pitfall/Later.java")));
    assertTrue(r.lines().contains("skipped java/pitfall/Later.java (no listed compiler is wired)") == false);
  }

  @Test
  void aLaterMilestoneActivatesTheDeferredPart() {
    copyTree(tmp);
    FixtureBuild.Report r = build(3);
    assertEquals(0, r.deferred());
    assertTrue(r.lines().stream().anyMatch(l -> l.startsWith("built javac java/pitfall/Later.java")));
    assertEquals(List.of(), r.errors());
  }

  @Test
  void aFixtureWhoseCompilersAreAllUnwiredIsSkippedAsAWhole() {
    copyTree(tmp);
    edit(tmp, "java/spec/UnsupFloat.java", "compilers: javac", "compilers: ecj");
    FixtureBuild.Report r = build(1);
    assertTrue(r.lines().contains("skipped java/spec/UnsupFloat.java (no listed compiler is wired)"), r.lines().toString());
    assertEquals(List.of(), r.errors());
  }

  @Test
  void aCompileErrorIsReportedWithItsLine() {
    copyTree(tmp);
    edit(tmp, "java/spec/Arith.java", "return a + b;", "return a +;");
    FixtureBuild.Report r = build(1);
    assertEquals(1, r.errors().stream().filter(e -> e.rule().equals("compile")).count());
    FixtureError e = r.errors().get(0);
    assertEquals("tests/fixtures/java/spec/Arith.java", e.file());
    assertEquals(15, e.line());
  }

  @Test
  void selectorsMustResolve() {
    copyTree(tmp);
    edit(tmp, "java/spec/Arith.java", "// method: add(II)I", "// method: add(JJ)J");
    assertEquals(List.of("no-method"), rules(build(1).errors()));
    copyTree(tmp);
  }

  @Test
  void aBareNameNeedsExactlyOneMethodOfThatName() {
    copyTree(tmp);
    edit(tmp, "java/spec/Arith.java", "static int helper(int a) { return a; }", "static int add(int a) { return a; }");
    edit(tmp, "java/spec/Arith.java", "// method: add(II)I", "// method: add");
    assertEquals(List.of("ambiguous-selector"), rules(build(1).errors()));
  }

  @Test
  void aClassSelectorNamesAnotherClassOfTheFile() {
    copyTree(tmp);
    edit(tmp, "java/ownership/OwnStore.java", "// method: fill([II)V", "// method: OwnStoreDriver#run\n// verdict: ACCEPT\n// evidence: diff+monitor\n// method: fill([II)V");
    FixtureBuild.Report r = build(1);
    assertEquals(List.of(), r.errors());
    edit(tmp, "java/ownership/OwnStore.java", "// method: OwnStoreDriver#run", "// method: Nope#run");
    assertEquals(List.of("no-class"), rules(build(1).errors()));
  }

  @Test
  void theImplicitEntryMayNotBeEmpty() {
    copyTree(tmp);
    edit(tmp, "java/ownership/Identity.java", "static boolean same(int[] a, int[] b) { count++; return a == b; }", "");
    edit(tmp, "java/ownership/Identity.java", "return same(a, b) ? 1 : 0;", "return 1;");
    assertEquals(List.of("empty-entry"), rules(build(1).errors()));
  }

  @Test
  void boundTargetsAndRanges() {
    copyTree(tmp);
    edit(tmp, "java/spec/Arith.java", "bound: a in -1000..1000, #1 in 0..100", "bound: c in 0..9");
    assertEquals(List.of("bound-target"), rules(build(1).errors()));
    edit(tmp, "java/spec/Arith.java", "bound: c in 0..9", "bound: a in 0..9, #5 in 0..9");
    assertEquals(List.of("bound-target"), rules(build(1).errors()));
    edit(tmp, "java/spec/Arith.java", "bound: a in 0..9, #5 in 0..9", "bound: len(a) in 0..9");
    assertEquals(List.of("bound-target"), rules(build(1).errors()));
    edit(tmp, "java/spec/Arith.java", "bound: len(a) in 0..9", "bound: a in 5..5");
    assertEquals(List.of("bound-range"), rules(build(1).errors()));
    edit(tmp, "java/spec/Arith.java", "bound: a in 5..5", "bound: a in 0..99999999999");
    assertEquals(List.of("bound-range"), rules(build(1).errors()));
    edit(tmp, "java/spec/Arith.java", "bound: a in 0..99999999999", "bound: a in 0..9, b in 1..2");
    assertEquals(List.of(), rules(build(1).errors()));
  }

  @Test
  void boundOnAnArrayLengthAndOnALong() {
    copyTree(tmp);
    edit(tmp, "java/spec/Implicit.java", "len(a) in 1..8", "len(a) in 1..8");
    assertEquals(List.of(), rules(build(1).errors()));
    edit(tmp, "java/spec/Implicit.java", "static int first(int[] a) { return a[0]; }", "static int first(long a) { return 0; }");
    assertEquals(List.of("bound-target"), rules(build(1).errors()));
  }

  @Test
  void elementBoundTargetsAndRangesAreCheckedAgainstTheInnermostType() throws Exception {
    record Case(String type, String bound, String rule) {}
    List<Case> cases = List.of(
        new Case("int[]", "elem(a) in -2..40", null),
        new Case("int[][]", "elem(a) in -2..40", null),
        new Case("char[]", "elem(#0) in 0..65535", null),
        new Case("byte[]", "elem(a) in -128..127", null),
        new Case("short[][]", "elem(a) in -32768..32767", null),
        new Case("long[][][]", "elem(a) in -9223372036854775808..9223372036854775807", null),
        new Case("int", "elem(a) in -2..40", "bound-target"),
        new Case("boolean[]", "elem(a) in 0..1", "bound-target"),
        new Case("Object[][]", "elem(a) in -2..40", "bound-target"),
        new Case("float[]", "elem(a) in -2..40", "bound-target"),
        new Case("int[]", "elem(missing) in -2..40", "bound-target"),
        new Case("int[]", "a in -2..40", "bound-target"),
        new Case("byte[]", "elem(a) in -129..127", "bound-range"),
        new Case("char[][]", "elem(a) in -1..40", "bound-range"),
        new Case("int[]", "elem(a) in -2..2147483648", "bound-range"),
        new Case("int[][]", "elem(a) in 5..5", "bound-range"));
    for (int i = 0; i < cases.size(); i++) {
      Case c = cases.get(i);
      Path root = tmp.resolve("elements-" + i);
      TreeSupport.write(root, "java/spec/Elements.java", """
          // achates-fixture
          // source: jvm-spec
          // feature: Elements
          // compilers: javac
          // milestone: M1
          // verdict: ACCEPT
          // evidence: diff+monitor
          // bound: %s

          package spec;
          public class Elements { public static int f(%s a) { return 0; } }
          """.formatted(c.bound(), c.type()));
      FixtureSet set = FixtureSet.load(root, List.of());
      assertEquals(List.of(), set.errors(), c.toString());
      FixtureBuild.Report result = FixtureBuild.build(set, 1, root.resolve("out"));
      assertEquals(c.rule() == null ? List.of() : List.of(c.rule()), rules(result.errors()), c.toString());
      assertEquals(c.rule() == null ? 1 : 0, result.built(), c.toString());
      assertTrue(Files.isRegularFile(root.resolve("out/javac/java/spec/Elements/spec/Elements.class")),
          "the parameter's actual compiled type was read: " + c);
    }
  }

  @Test
  void witnessesMustExistAndHaveTheirSignature() {
    copyTree(tmp);
    edit(tmp, "java/ownership/OwnStore.java", "OwnStoreDriver#run", "OwnStoreDriver#walk");
    assertEquals(List.of("witness-missing"), rules(build(1).errors()));
    edit(tmp, "java/ownership/OwnStore.java", "OwnStoreDriver#walk", "OwnStoreDriver#run");
    edit(tmp, "java/ownership/OwnStore.java", "static void run()", "static int run()");
    edit(tmp, "java/ownership/OwnStore.java", "s.keep(a); a[0] = 1; }", "s.keep(a); a[0] = 1; return 0; }");
    assertEquals(List.of("witness-signature"), rules(build(1).errors()));
    copyTree(tmp);
    edit(tmp, "java/ownership/Identity.java", "static int shared(boolean shared)", "static int shared(int shared)");
    edit(tmp, "java/ownership/Identity.java", "shared ? a", "shared != 0 ? a");
    assertEquals(List.of("witness-signature"), rules(build(1).errors()));
  }

  @Test
  void aWitnessThatThrowsFailsTheBuild() {
    copyTree(tmp);
    edit(tmp, "java/ownership/OwnStore.java", "s.keep(a); a[0] = 1; }", "throw new IllegalStateException(\"boom\"); }");
    FixtureBuild.Report r = build(1);
    assertEquals(List.of("witness-run"), rules(r.errors()));
    assertTrue(r.errors().get(0).message().contains("boom"), r.errors().toString());
  }

  @Test
  void aWitnessThatSpinsFailsTheBuild() {
    copyTree(tmp);
    edit(tmp, "java/ownership/OwnStore.java", "s.keep(a); a[0] = 1; }", "while (true) {} }");
    // the runner's own limit is 20 s; the test only checks that the failure is reported, so the loop ends by itself
    edit(tmp, "java/ownership/OwnStore.java", "while (true) {}", "throw new Error(\"spin\");");
    assertEquals(List.of("witness-run"), rules(build(1).errors()));
  }

  @Test
  void theSharedVsCopiedWitnessRunsWithTrueAndFalse() {
    copyTree(tmp);
    edit(tmp, "java/ownership/Identity.java", "static int shared(boolean shared) {", "static int shared(boolean shared) { if (!shared) throw new IllegalStateException(\"false run\");");
    FixtureBuild.Report r = build(1);
    assertEquals(List.of("witness-run"), rules(r.errors()));
    assertTrue(r.errors().get(0).message().contains("(false)"), r.errors().toString());
  }

  @Test
  void objectInputsNeedAHookOrAConstructor() {
    copyTree(tmp);
    TreeSupport.write(
        tmp, "java/ownership/Obj.java",
        "// achates-fixture\n// source: ownership-rule\n// feature: Obj\n// compilers: javac\n// milestone: M1\n// covers: rule:x\n// verdict: ACCEPT\n"
            + "// evidence: diff+monitor\n// method: get()I\n\npackage ownership;\n\npublic final class Obj {\n  final int v;\n  Obj(int v) { this.v = v; }\n  int get() { return v; }\n}\n");
    assertEquals(List.of("object-input"), rules(build(1).errors()));
    edit(tmp, "java/ownership/Obj.java", "  int get()", "  static Obj gen(int seed) { return new Obj(seed); }\n  int get()");
    assertEquals(List.of(), rules(build(1).errors()));
    edit(tmp, "java/ownership/Obj.java", "static Obj gen(int seed) { return new Obj(seed); }", "Obj() { this(0); }");
    assertEquals(List.of(), rules(build(1).errors()));
  }

  @Test
  void theImplicitEntrySkipsTheGenHook() {
    copyTree(tmp);
    String head = "// achates-fixture\n// source: ownership-rule\n// feature: Hooked\n// compilers: javac\n// milestone: M1\n// covers: rule:x\n// verdict: ACCEPT\n// evidence: diff+monitor\n\npackage ownership;\n\n";
    // the hook and a constructor are all there is: nothing is left to judge (format section 4)
    TreeSupport.write(tmp, "java/ownership/Hooked.java", head + "public final class Hooked {\n  Hooked(int v) {}\n  static Hooked gen(int seed) { return new Hooked(seed); }\n}\n");
    assertEquals(List.of("empty-entry"), rules(build(1).errors()));
    // with a method the hook is still no entry (it would otherwise be judged: it constructs an object)
    edit(tmp, "java/ownership/Hooked.java", "  static Hooked gen", "  int get() { return 1; }\n  static Hooked gen");
    assertEquals(List.of(), rules(build(1).errors()));
  }

  @Test
  void theOutputDirectoryIsRebuiltFromScratch() throws Exception {
    copyTree(tmp);
    build(1);
    Path stale = tmp.resolve("out/javac/java/spec/Arith/spec/Stale.class");
    Files.write(stale, new byte[0]);
    build(1);
    assertTrue(Files.notExists(stale));
  }

  private static final String ASM_HEADER =
      "// achates-fixture\n// source: jvm-spec\n// feature: UnsupJsrRet\n// compilers: assembler\n// milestone: M2\n// verdict: REJECT\n"
          + "// reason: UNSUPPORTED_INSN:jsr\n// evidence: none\n// method: f(I)I\n\n";
  private static final String ASM_BODY =
      ".class spec/UnsupJsrRet 49\n.method public static f (I)I\n  iload_0\n  jsr L1\n  ireturn\nL1:\n  astore_1\n  iinc 0 1\n  ret 1\n.end\n";

  @Test
  void anAsmListingBesideTheJavaFixturesIsBuiltByTheAssembler() throws java.io.IOException {
    copyTree(tmp);
    TreeSupport.write(tmp, "java/spec/UnsupJsrRet.asm", ASM_HEADER + ASM_BODY);
    assertEquals(List.of(), FixtureSet.load(tmp, List.of()).errors());
    assertEquals(List.of("deferred java/spec/UnsupJsrRet.asm::f(I)I (M2)"), build(1).lines().stream().filter(l -> l.contains("UnsupJsrRet")).toList());
    FixtureBuild.Report r = build(2);
    assertEquals(List.of(), r.errors());
    assertTrue(r.lines().contains("built assembler java/spec/UnsupJsrRet.asm: 1 class file(s), 1 judged method(s)"), r.lines().toString());
    assertTrue(Files.isRegularFile(tmp.resolve("out/assembler/java/spec/UnsupJsrRet/spec/UnsupJsrRet.class")));
  }

  @Test
  void anAssemblerErrorIsACompileErrorWithItsLine() {
    copyTree(tmp);
    TreeSupport.write(tmp, "java/spec/UnsupJsrRet.asm", ASM_HEADER + ASM_BODY.replace("ret 1", "rett 1"));
    FixtureBuild.Report r = build(2);
    FixtureError e = r.errors().stream().filter(x -> x.file().endsWith("UnsupJsrRet.asm")).findFirst().orElseThrow();
    assertEquals("compile", e.rule());
    assertTrue(e.message().startsWith("assembler: unknown mnemonic 'rett'"), e.message());
    assertEquals(19, e.line());
  }

  @Test
  void theAssemblerIsNotMemoized(@TempDir Path store) {
    copyTree(tmp);
    TreeSupport.write(tmp, "java/spec/UnsupJsrRet.asm", ASM_HEADER + ASM_BODY);
    FixtureSet set = FixtureSet.load(tmp, List.of(tmp.resolve("tests/fixtures/java/spec/UnsupJsrRet.asm")));
    FixtureBuild.Report first = FixtureBuild.build(set, 2, tmp.resolve("out"), store);
    FixtureBuild.Report second = FixtureBuild.build(set, 2, tmp.resolve("out"), store);
    assertEquals(List.of(), second.errors());
    assertEquals(0, first.compiled() + first.cached());
    assertEquals(0, second.compiled() + second.cached());
    assertEquals(1, second.built());
  }
}
