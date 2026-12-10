package achates.affected;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.nio.file.Path;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** The selection, on a scratch repository shaped like this one: a runtime, a runner, case files, generated Lean and goldens. */
@Tag("fast")
class AffectedTest {
  private static final List<String> OPS = List.of("iadd", "isub", "idiv", "iinc", "ofBool");

  private static final String PRIM = """
      import AchatesExec.Java.Result

      /-- the doc of wrap. -/
      def wrap (a : Nat) : Nat := a % 4294967296

      namespace Java

      /-- `iadd`: the low 32 bits of the sum. -/
      def iadd (a b : JInt) : JInt := a + b

      def isub (a b : JInt) : JInt := a - b

      def idiv (a b : JInt) : JResult JInt :=
        if b = 0#32 then .throw JExn.arithmeticException else .ok (a.sdiv b)

      def twice (a : JInt) : JInt := wrap (iadd a a)

      end Java
      """;

  private static final String RESULT = """
      inductive JResult (α : Type) where
        | ok (v : α)
        | throw (e : String)
        | div

      instance : Monad JResult := sorryFree
      """;

  private static final String BRIDGE = """
      import AchatesExec.Java.Result

      namespace Bridge
      def respond (x : Nat) : Nat := x
      def serve (x : Nat) : Nat := respond x
      end Bridge
      """;

  private static final String RUNNER = """
      import AchatesExec

      def okInt (x : JInt) : Outcome := .ok x

      def ops : List Op := [
        ⟨"iadd", [.int, .int], binI fun a b => okInt (Java.iadd a b)⟩,
        ⟨"isub", [.int, .int], binI fun a b => okInt (Java.isub a b)⟩,
        ⟨"idiv", [.int, .int], binI fun a b => ofInt (Java.idiv a b)⟩,
        -- the immediate is the second parameter
        ⟨"iinc", [.int, .int], binI fun a c => okInt (Java.iadd a c)⟩,
        ⟨"ofBool", [.bool], fun
          | [.bool a] => some (okInt (Java.ofBool a))
          | _ => none⟩ ]

      def descriptors (tys : List Ty) : String := ""
      """;

  @TempDir Path tmp;
  Repo repo;

  @BeforeEach
  void setUp() throws Exception {
    repo = new Repo(tmp);
    repo.write("lean/AchatesExec/Java/Prim.lean", PRIM);
    repo.write("lean/AchatesExec/Java/Result.lean", RESULT);
    repo.write("lean/AchatesExec/Bridge/Serve.lean", BRIDGE);
    repo.write("lean/AchatesExec.lean", "import AchatesExec.Java.Result\nimport AchatesExec.Java.Prim\nimport AchatesExec.Bridge.Serve\n");
    repo.write("lean/Conformance/Main.lean", RUNNER);
    repo.write("lean/lakefile.toml", "name = \"x\"\n");
    repo.write("lean/lean-toolchain", "leanprover/lean4:v4.34.1\n");
    for (String op : OPS) {
      repo.write("conformance/cases/" + op + ".case", "op " + op + "\n");
    }
    repo.write("frontend/lift/src/main/java/L.java", "class L {}\n");
    repo.write("frontend/lift/src/test/java/LT.java", "class LT {}\n");
    repo.write("frontend/kotlin/src/main/java/K.java", "class K {}\n");
    repo.write("frontend/kotlin/build.gradle.kts", "plugins { id(\"achates.java-module\") }\n");
    repo.write("frontend/lift/build.gradle.kts", "plugins { id(\"achates.java-module\") }\ndependencies { implementation(project(\":frontend:kotlin\")) }\n");
    repo.write("frontend/emit/build.gradle.kts", "dependencies { api(project(\":frontend:lift\")) }\nval leanDir = rootProject.layout.projectDirectory.dir(\"lean\")\n");
    repo.write("frontend/cli/build.gradle.kts", "dependencies { api(project(\":frontend:emit\")) }\n");
    repo.write("frontend/value/build.gradle.kts", "plugins { id(\"achates.java-module\") }\n");
    repo.write("frontend/value/src/main/java/V.java", "class V {}\n");
    repo.write("docs/x.md", "x\n");
    repo.commit("base");
  }

  private List<String> ops(Affected a) {
    return a.operations(OPS);
  }

  @Test
  void aCleanTreeAffectsNothing() throws Exception {
    Affected a = repo.since("HEAD");
    assertEquals(List.of(), ops(a));
    assertFalse(a.vectors());
    assertFalse(a.mayAffectGenerated());
    assertEquals(List.of(), a.modules());
    assertTrue(a.changedPaths().isEmpty());
  }

  @Test
  void aChangedComparisonAffectsItsOperationOnly() throws Exception {
    // M2-T3c: Java.Cmp is a module of the root like the others; each comparison has a line of its own in the runner
    repo.write("lean/AchatesExec/Java/Cmp.lean", """
        namespace Java

        def lcmp (a b : JLong) : JInt := if a = b then 0#32 else if a.slt b then -1#32 else 1#32

        def icmplt (a b : JInt) : Bool := a.slt b

        def icmpge (a b : JInt) : Bool := b.sle a

        end Java
        """);
    repo.write("lean/AchatesExec.lean", "import AchatesExec.Java.Result\nimport AchatesExec.Java.Prim\nimport AchatesExec.Java.Cmp\nimport AchatesExec.Bridge.Serve\n");
    repo.edit("lean/Conformance/Main.lean", "  ⟨\"ofBool\"",
        "  ⟨\"lcmp\", [.long, .long], binL fun a b => okInt (Java.lcmp a b)⟩,\n"
            + "  ⟨\"icmplt\", [.int, .int], binI fun a b => okBool (Java.icmplt a b)⟩,\n"
            + "  ⟨\"icmpge\", [.int, .int], binI fun a b => okBool (Java.icmpge a b)⟩,\n  ⟨\"ofBool\"");
    repo.commit("comparisons");
    repo.edit("lean/AchatesExec/Java/Cmp.lean", "def icmplt (a b : JInt) : Bool := a.slt b", "def icmplt (a b : JInt) : Bool := a.ult b");
    assertEquals(List.of("icmplt"), repo.since("HEAD").operations(List.of("iadd", "lcmp", "icmplt", "icmpge", "ofBool")));
    repo.edit("lean/AchatesExec/Java/Cmp.lean", "if a = b then 0#32", "if a == b then 0#32");
    assertEquals(List.of("lcmp", "icmplt"), repo.since("HEAD").operations(List.of("iadd", "lcmp", "icmplt", "icmpge", "ofBool")));
  }

  @Test
  void aChangedDefinitionAffectsTheOperationsThatMentionIt() throws Exception {
    repo.edit("lean/AchatesExec/Java/Prim.lean", "def iadd (a b : JInt) : JInt := a + b", "def iadd (a b : JInt) : JInt := a - b");
    Affected a = repo.since("HEAD");
    assertEquals(List.of("iadd", "iinc"), ops(a));
    assertEquals(java.util.Set.of("Java.iadd", "Java.twice"), a.dirtyDefinitions());
    assertFalse(a.vectors());
    assertTrue(a.mayAffectGenerated());
  }

  @Test
  void aCommentOrSpacingChangeAffectsNothing() throws Exception {
    repo.edit("lean/AchatesExec/Java/Prim.lean", "/-- `iadd`: the low 32 bits of the sum. -/", "/-- `iadd`: another doc.\n  Two lines. -/\n-- and a line comment");
    repo.edit("lean/AchatesExec/Java/Prim.lean", "def isub (a b : JInt) : JInt := a - b", "def isub   (a b : JInt)\n    : JInt :=\n  a - b");
    Affected a = repo.since("HEAD");
    assertEquals(List.of(), ops(a));
    assertTrue(a.dirtyDefinitions().isEmpty());
  }

  @Test
  void aChangedHelperAffectsEveryDefinitionThatMentionsIt() throws Exception {
    repo.edit("lean/AchatesExec/Java/Prim.lean", "a % 4294967296", "a % 4294967295");
    Affected a = repo.since("HEAD");
    assertEquals(java.util.Set.of("wrap", "Java.twice"), a.dirtyDefinitions());
    assertEquals(List.of(), ops(a), "no operation mentions wrap or twice");
  }

  @Test
  void aChangedInstanceTaintsItsModuleAndTheModulesThatImportIt() throws Exception {
    repo.edit("lean/AchatesExec/Java/Result.lean", "sorryFree", "other");
    Affected a = repo.since("HEAD");
    assertTrue(a.dirtyDefinitions().containsAll(List.of("wrap", "Java.iadd", "Java.idiv", "Bridge.respond", "Bridge.serve")), a.dirtyDefinitions().toString());
    assertEquals(OPS.stream().filter(o -> !o.equals("ofBool")).toList(), ops(a));
  }

  @Test
  void anOperationIsAffectedWhenItsOwnLineChangesAndNoOtherIs() throws Exception {
    repo.edit("lean/Conformance/Main.lean", "binI fun a b => okInt (Java.isub a b)", "binI fun a b => okInt (Java.iadd a b)");
    Affected a = repo.since("HEAD");
    assertEquals(List.of("isub"), ops(a));
    assertFalse(a.vectors());
  }

  @Test
  void aChangeToTheRestOfTheRunnerAffectsEveryOperationAndTheVectors() throws Exception {
    repo.edit("lean/Conformance/Main.lean", "def okInt (x : JInt) : Outcome := .ok x", "def okInt (x : JInt) : Outcome := .ok (x + 1)");
    Affected a = repo.since("HEAD");
    assertEquals(OPS, ops(a));
    assertTrue(a.vectors());
  }

  @Test
  void aRuntimeDefinitionTheRunnerBaseMentionsAffectsEveryOperation() throws Exception {
    repo.edit("lean/Conformance/Main.lean", "def okInt (x : JInt) : Outcome := .ok x", "def okInt (x : JInt) : Outcome := .ok (Bridge.respond x)");
    repo.commit("runner uses the bridge");
    repo.edit("lean/AchatesExec/Bridge/Serve.lean", "def respond (x : Nat) : Nat := x", "def respond (x : Nat) : Nat := x + 1");
    Affected a = repo.since("HEAD");
    assertEquals(OPS, ops(a));
    assertTrue(a.vectors());
  }

  @Test
  void aCaseFileAffectsItsOperation() throws Exception {
    repo.write("conformance/cases/idiv.case", "op idiv\nrow 1 2\n");
    assertEquals(List.of("idiv"), ops(repo.since("HEAD")));
    repo.commit("case");
    repo.write("conformance/cases/notes.txt", "x");
    assertEquals(OPS, ops(repo.since("HEAD")), "a file in the cases directory that is no case file: every operation");
  }

  @Test
  void theHarnessOrTheValueCodecAffectsEveryOperation() throws Exception {
    repo.write("frontend/value/src/main/java/V.java", "class V { int x; }\n");
    Affected a = repo.since("HEAD");
    assertEquals(OPS, ops(a));
    assertTrue(a.vectors());
    assertTrue(a.diffToolChanged());
    assertEquals(List.of(":frontend:value"), a.modules());
  }

  @Test
  void theLakeFilesChangeEverything() throws Exception {
    repo.write("lean/lean-toolchain", "leanprover/lean4:v4.35.0\n");
    Affected a = repo.since("HEAD");
    assertTrue(a.everything());
    assertEquals(OPS, ops(a));
    assertTrue(a.vectors());
    assertTrue(a.generationChanged());
    assertEquals(List.of(":frontend:cli", ":frontend:emit", ":frontend:kotlin", ":frontend:lift", ":frontend:value"), a.modules());
  }

  private static final String VERSIONS = "[java]\njdk = \"21\"\n[lean]\ntoolchain = \"v4.34.1\"\n[spdx]\nlicense_list = \"3.29.0\"\n[asm]\nversion = \"9.10.1\"\n";

  @Test
  void aPinOfVersionsTomlChangesEverything() throws Exception {
    repo.write("versions.toml", VERSIONS);
    repo.commit("pins");
    repo.edit("versions.toml", "9.10.1", "9.11");
    Affected a = repo.since("HEAD");
    assertTrue(a.everything());
    assertEquals(OPS, ops(a));
    assertTrue(a.generationChanged());
  }

  @Test
  void theSpdxTableOfVersionsTomlChangesNothingAMethodReads() throws Exception {
    repo.write("versions.toml", VERSIONS);
    repo.commit("pins");
    repo.edit("versions.toml", "license_list = \"3.29.0\"\n", "license_list = \"3.30.0\"\ntag = \"v3.30.0\"\n");
    Affected a = repo.since("HEAD");
    assertFalse(a.everything());
    assertFalse(a.generationChanged());
    assertFalse(a.diffToolChanged());
    assertEquals(List.of(), ops(a));
  }

  @Test
  void theSpdxTableAddedForTheFirstTimeChangesNothing() throws Exception {
    repo.write("versions.toml", VERSIONS.replace("[spdx]\nlicense_list = \"3.29.0\"\n", ""));
    repo.commit("pins");
    repo.write("versions.toml", VERSIONS);
    assertFalse(repo.since("HEAD").everything());
  }

  @Test
  void theSpdxTableAsTheLastTableOfTheFileChangesNothing() throws Exception {
    String last = "[java]\njdk = \"21\"\n[asm]\nversion = \"9.10.1\"\n";
    repo.write("versions.toml", last);
    repo.commit("pins");
    repo.write("versions.toml", last + "[spdx]\nlicense_list = \"3.29.0\"\n");
    assertFalse(repo.since("HEAD").everything());
    repo.write("versions.toml", last.replace("21", "22") + "[spdx]\nlicense_list = \"3.29.0\"\n");
    assertTrue(repo.since("HEAD").everything());
  }

  @Test
  void theSvBenchmarksTableOfVersionsTomlChangesNothingAMethodReads() throws Exception {
    String pins = VERSIONS + "[sv_benchmarks]\nurl = \"u\"\ncommit = \"" + "a".repeat(40) + "\"\nsets = \"s\"\n";
    repo.write("versions.toml", pins);
    repo.commit("pins");
    repo.edit("versions.toml", "a".repeat(40), "b".repeat(40));
    Affected a = repo.since("HEAD");
    assertFalse(a.everything());
    assertFalse(a.generationChanged());
    assertEquals(List.of(), ops(a));
    // The table in the middle of the file: a change after it is still a change.
    repo.write("versions.toml", VERSIONS.replace("[asm]", "[sv_benchmarks]\nurl = \"u\"\n[asm]"));
    repo.commit("middle");
    repo.edit("versions.toml", "url = \"u\"", "url = \"v\"");
    assertFalse(repo.since("HEAD").everything());
    repo.edit("versions.toml", "9.10.1", "9.11");
    assertTrue(repo.since("HEAD").everything());
  }

  @Test
  void aChangeAfterTheSpdxTableIsAChange() throws Exception {
    repo.write("versions.toml", VERSIONS);
    repo.commit("pins");
    repo.edit("versions.toml", "[asm]\nversion = \"9.10.1\"", "[asm]\nversion = \"9.11\"");
    assertTrue(repo.since("HEAD").everything());
  }

  @Test
  void aVersionsTomlThatIsNewIsAChange() throws Exception {
    repo.write("versions.toml", VERSIONS);
    assertTrue(repo.since("HEAD").everything());
  }

  @Test
  void aTestFileChangesNoResultButSelectsItsModule() throws Exception {
    repo.write("frontend/lift/src/test/java/LT.java", "class LT { int x; }\n");
    repo.write("docs/x.md", "y\n");
    Affected a = repo.since("HEAD");
    assertTrue(a.changedPaths().isEmpty());
    assertFalse(a.generationChanged());
    assertEquals(List.of(":frontend:cli", ":frontend:emit", ":frontend:lift"), a.modules(), "the dependents of lift run too");
  }

  @Test
  void theLakefileOfAGeneratedPackageIsGenerationCode() throws Exception {
    // the build settings written by LeanPackage are part of every generated program's result (M4-T11d)
    repo.write("frontend/cli/src/main/java/achates/cli/LeanPackage.java", "class LeanPackage { int x; }\n");
    Affected a = repo.since("HEAD");
    assertTrue(a.generationChanged());
  }

  @Test
  void theLifterChangesGenerationAndSelectsTheModulesThatDependOnIt() throws Exception {
    repo.write("frontend/lift/src/main/java/L.java", "class L { int x; }\n");
    Affected a = repo.since("HEAD");
    assertTrue(a.generationChanged());
    assertFalse(a.diffToolChanged());
    assertEquals(List.of(":frontend:cli", ":frontend:emit", ":frontend:lift"), a.modules());
    assertEquals(List.of(), ops(a));
  }

  @Test
  void theKotlinMetadataReaderChangesGenerationAndSelectsItsDependents() throws Exception {
    repo.edit("frontend/kotlin/src/main/java/K.java", "class K {}", "class K { int x; }");
    Affected a = repo.since("HEAD");
    assertTrue(a.generationChanged());
    assertFalse(a.diffToolChanged());
    assertEquals(List.of(":frontend:cli", ":frontend:emit", ":frontend:kotlin", ":frontend:lift"), a.modules());
    assertEquals(List.of(), ops(a));
  }

  @Test
  void aRuntimeChangeSelectsTheModulesThatRunLean() throws Exception {
    repo.edit("lean/AchatesExec/Java/Prim.lean", "a % 4294967296", "a % 7");
    assertEquals(List.of(":frontend:cli", ":frontend:emit"), repo.since("HEAD").modules());
  }

  // ---- methods ----------------------------------------------------------------------------------------------------

  private static Affected.Target target(boolean generated, String source) {
    Map<String, String> modules = new LinkedHashMap<>();
    modules.put("Funs.lean", funs("_root_.Java.iadd a b", "_root_.Java.isub a b"));
    modules.put("Bridge.lean", bridge());
    modules.put("Main.lean", "def registry := []\ndef main (args : _root_.List _root_.String) := _root_.Bridge.serve _root_.registry args\n");
    return new Affected.Target("javac/p/F", generated, source, generated ? null : "javac/p/F", modules, List.of("p.F#add(II)I", "p.F#sub(II)I"));
  }

  private static String funs(String add, String sub) {
    return "import AchatesExec\n\nset_option maxRecDepth 16384\n\n-- p.F#add(II)I (javac)\ndef p.F.add (a b : _root_.JInt) := .ok (" + add + ")\n\n"
        + "-- p.F#sub(II)I (javac)\ndef p.F.sub (a b : _root_.JInt) := .ok (" + sub + ")\n";
  }

  private static String bridge() {
    return "import AchatesExec\nimport Funs\n\n-- p.F#add(II)I: one input line to one output line.\ndef p.F.add.«#call» := fun l => _root_.Bridge.respond (fun a => _root_.p.F.add a.1 a.2) l\n\n"
        + "-- p.F#sub(II)I: one input line to one output line.\ndef p.F.sub.«#call» := fun l => _root_.Bridge.respond (fun a => _root_.p.F.sub a.1 a.2) l\n";
  }

  @Test
  void aChangedDefinitionAffectsTheMethodsThatUseIt() throws Exception {
    repo.edit("lean/AchatesExec/Java/Prim.lean", "def iadd (a b : JInt) : JInt := a + b", "def iadd (a b : JInt) : JInt := a - b");
    Affected a = repo.since("HEAD");
    assertEquals(List.of("p.F#add(II)I"), a.methods(target(false, "tests/fixtures/java/p/F.java")));
    assertEquals(List.of("p.F#add(II)I"), a.methods(target(true, null)));
  }

  /** A package whose {@code add} calls {@code mid}, which calls {@code sub}; only the methods in {@code judged} are compared. */
  private static Affected.Target chain(List<String> judged) {
    Map<String, String> modules = new LinkedHashMap<>();
    modules.put("Funs.lean", "import AchatesExec\n\n-- p.F#add(II)I (javac)\ndef p.F.add (a b : _root_.JInt) := p.F.mid a b\n\n"
        + "-- p.F#mid(II)I (javac)\ndef p.F.mid (a b : _root_.JInt) := p.F.sub a (_root_.Java.iadd a b)\n\n"
        + "-- p.F#sub(II)I (javac)\ndef p.F.sub (a b : _root_.JInt) := .ok (_root_.Java.isub a b)\n");
    modules.put("Bridge.lean", "import AchatesExec\nimport Funs\n");
    modules.put("Main.lean", "def registry := []\n");
    Map<String, java.util.Set<String>> calls = Map.of("p.F#add(II)I", java.util.Set.of("p.F#mid(II)I"), "p.F#mid(II)I", java.util.Set.of("p.F#sub(II)I"));
    return new Affected.Target("javac/p/F", false, "tests/fixtures/java/p/F.java", "javac/p/F", modules, judged, calls);
  }

  @Test
  void aMethodIsAffectedWhenAMethodItCanReachIs() throws Exception {
    repo.edit("lean/AchatesExec/Java/Prim.lean", "def isub (a b : JInt) : JInt := a - b", "def isub (a b : JInt) : JInt := b - a");
    Affected a = repo.since("HEAD");
    assertEquals(List.of("p.F#add(II)I", "p.F#sub(II)I"), a.methods(chain(List.of("p.F#add(II)I", "p.F#sub(II)I"))), "add reaches sub through mid, which is no judged method");
    assertEquals(List.of("p.F#add(II)I"), a.methods(chain(List.of("p.F#add(II)I"))));
  }

  @Test
  void aCallerThatChangedDoesNotAffectItsCallees() throws Exception {
    repo.edit("lean/AchatesExec/Java/Prim.lean", "def iadd (a b : JInt) : JInt := a + b", "def iadd (a b : JInt) : JInt := a - b");
    Affected a = repo.since("HEAD");
    assertEquals(List.of("p.F#mid(II)I"), a.methods(chain(List.of("p.F#mid(II)I", "p.F#sub(II)I"))), "sub, which mid calls, is not affected by what mid says");
    assertEquals(List.of("p.F#add(II)I", "p.F#mid(II)I"), a.methods(chain(List.of("p.F#add(II)I", "p.F#mid(II)I", "p.F#sub(II)I"))), "add calls mid");
  }

  @Test
  void aChangedBridgeDefinitionAffectsEveryMethod() throws Exception {
    repo.edit("lean/AchatesExec/Bridge/Serve.lean", "def serve (x : Nat) : Nat := respond x", "def serve (x : Nat) : Nat := respond (x + 1)");
    Affected a = repo.since("HEAD");
    assertEquals(List.of("p.F#add(II)I", "p.F#sub(II)I"), a.methods(target(false, "tests/fixtures/java/p/F.java")), "Main.lean mentions Bridge.serve");
    repo.commit("serve");
    repo.edit("lean/AchatesExec/Bridge/Serve.lean", "def respond (x : Nat) : Nat := x", "def respond (x : Nat) : Nat := x + 1");
    assertEquals(List.of("p.F#add(II)I", "p.F#sub(II)I"), repo.since("HEAD").methods(target(false, "tests/fixtures/java/p/F.java")), "every Bridge.lean block mentions Bridge.respond");
  }

  @Test
  void aChangedSourceOrPinAffectsItsMethods() throws Exception {
    repo.write("tests/fixtures/java/p/F.java", "// source\n");
    repo.write("corpora/regression/p.F_sub_II_I.ndjson", "{}\n");
    Affected a = repo.since("HEAD");
    assertEquals(List.of("p.F#add(II)I", "p.F#sub(II)I"), a.methods(target(false, "tests/fixtures/java/p/F.java")));
    assertEquals(List.of("p.F#sub(II)I"), a.methods(target(true, null)), "only the pin of sub");
    assertEquals(List.of("p.F#sub(II)I"), a.methods(target(false, "tests/fixtures/java/p/G.java")));
  }

  @Test
  void theDifferentialsOwnCodeAffectsEveryMethod() throws Exception {
    repo.write("frontend/value/src/main/java/V.java", "class V { int x; }\n");
    assertEquals(List.of("p.F#add(II)I", "p.F#sub(II)I"), repo.since("HEAD").methods(target(true, null)));
  }

  @Test
  void whenTheEmitterChangedAMethodIsAffectedWhenItsLeanDiffersFromTheGoldenAtTheRevision() throws Exception {
    Affected.Target t = target(false, "tests/fixtures/java/p/F.java");
    for (Map.Entry<String, String> m : t.modules().entrySet()) {
      repo.write("tests/fixtures/expected/lean/javac/p/F/" + m.getKey(), m.getValue());
    }
    repo.commit("goldens");
    repo.write("frontend/emit/src/main/java/E.java", "class E {}\n");
    assertEquals(List.of(), repo.since("HEAD").methods(t), "the Lean equals the golden, and no runtime definition changed");
    Map<String, String> changed = new LinkedHashMap<>(t.modules());
    changed.put("Funs.lean", funs("_root_.Java.iadd a b", "_root_.Java.isub b a"));
    Affected.Target t2 = new Affected.Target(t.name(), false, t.source(), t.goldenDir(), changed, t.methods());
    assertEquals(List.of("p.F#sub(II)I"), repo.since("HEAD").methods(t2), "one block differs");
    changed.put("Main.lean", "def registry := [1]\n");
    assertEquals(t.methods(), repo.since("HEAD").methods(new Affected.Target(t.name(), false, t.source(), t.goldenDir(), changed, t.methods())),
        "a module that is no list of blocks differs: every method");
  }

  @Test
  void withoutAGoldenTheEmittersChangeAffectsEveryMethodOfAFixtureAndOfAGeneratedProgram() throws Exception {
    repo.write("frontend/emit/src/main/java/E.java", "class E {}\n");
    Affected a = repo.since("HEAD");
    assertEquals(List.of("p.F#add(II)I", "p.F#sub(II)I"), a.methods(target(false, "tests/fixtures/java/p/F.java")));
    assertEquals(List.of("p.F#add(II)I", "p.F#sub(II)I"), a.methods(target(true, null)));
  }

  @Test
  void semanticsProofAndWriterChangesSelectEveryUnitForTranslationValidation() throws Exception {
    for (String path : List.of("lean/AchatesExec/Sem/Run.lean", "lean/AchatesProof/Tv/Tactic.lean",
        "frontend/emit/src/main/java/E.java", "frontend/ir/src/main/java/I.java")) {
      repo.write(path, "changed\n");
      assertTrue(repo.since("HEAD").translationValidationChanged(), path);
      repo.commit("translation-validation dependency");
    }
    repo.write("frontend/value/src/main/java/V.java", "changed\n");
    assertFalse(repo.since("HEAD").translationValidationChanged(), "an ordinary differential-tool change keeps the normal unit selection");
  }

  @Test
  void goldensAreAffectedByTheGeneratorsOrByTheirOwnFiles() throws Exception {
    repo.write("tests/fixtures/expected/lean/javac/p/F/Funs.lean", "x\n");
    Affected a = repo.since("HEAD");
    assertTrue(a.goldenAffected("tests/fixtures/java/q/G.java", "javac/p/F"));
    assertFalse(a.goldenAffected("tests/fixtures/java/q/G.java", "javac/q/G"));
    repo.write("tests/fixtures/java/q/G.java", "// changed\n");
    assertTrue(repo.since("HEAD").goldenAffected("tests/fixtures/java/q/G.java", "javac/q/G"));
  }

  @Test
  void aManifestGoldenAndTheCheckerAffectTheGoldens() throws Exception {
    repo.write("tests/fixtures/expected/manifest/javac/p/F.manifest.json", "x\n");
    Affected a = repo.since("HEAD");
    assertTrue(a.goldenAffected("tests/fixtures/java/p/F.java", "javac/p/F"), "a manifest golden is its fixture's");
    assertFalse(a.goldenAffected("tests/fixtures/java/q/G.java", "javac/q/G"));
  }

  @Test
  void aChangeOfTheCheckerAffectsEveryGolden() throws Exception {
    repo.write("frontend/own/src/main/java/O.java", "class O {}\n");
    assertTrue(repo.since("HEAD").goldenAffected("tests/fixtures/java/q/G.java", "javac/q/G"));
  }

  @Test
  void documentGoldensAreSelectedByEveryReaderPathAndTheirOwnBytes() throws Exception {
    String source = "tests/fixtures/java/document/D.ir", stem = "document/java/document/D";
    for (String path : List.of(source, "tests/fixtures/expected/ir/" + stem + ".ir.json", "tests/fixtures/expected/manifest/" + stem + ".manifest.json",
        "frontend/cli/src/main/java/achates/cli/DocumentInput.java", "frontend/cli/src/main/java/achates/cli/GoldenIr.java",
        "frontend/fixture/src/main/java/achates/fixture/DocumentFixture.java", "frontend/fixture/src/main/java/achates/fixture/Resolver.java",
        "frontend/fixture/src/main/java/achates/fixture/FixtureBuild.java", "frontend/own/src/main/java/achates/own/FunctionNames.java",
        "frontend/ir/src/main/java/achates/ir/IrReader.java")) {
      repo.write(path, "changed\n");
      assertTrue(repo.since("HEAD").goldenAffected(source, stem), path);
      repo.commit("document dependency");
    }
  }

  @Test
  void aRevisionThatIsNoCommitIsAnError() {
    assertThrows(Git.GitException.class, () -> repo.since("no-such-rev"));
  }

  @Test
  void anOldRevisionSeesTheWholeHistory() throws Exception {
    repo.edit("lean/AchatesExec/Java/Prim.lean", "a - b\n\ndef idiv", "a + b + 0#32\n\ndef idiv");
    repo.commit("isub");
    assertEquals(List.of(), ops(repo.since("HEAD")));
    assertEquals(List.of("isub"), ops(repo.since("HEAD~1")));
    repo.write("conformance/cases/ofBool.case", "op ofBool\nrow true\n");
    assertEquals(List.of("isub", "ofBool"), ops(repo.since("HEAD~1")), "the working tree counts too");
  }

  @Test
  void leanSourceReadsCommentsStringsAndNamespaces() {
    String text = "import A\n/- a /- nested -/ comment: def fake -/\nnamespace N\nsection\nopen Foo\n-- def gone\ndef a : String := \"-- not a comment\"\n@[inline]\ndef _root_.b := 1\nend\ndef c := 'x'\nend N\n";
    LeanSource.Module m = LeanSource.parse("M", text);
    assertEquals(List.of("A"), m.imports());
    assertEquals(List.of("N.a", "b", "N.c"), m.decls().stream().map(LeanSource.Decl::name).toList());
    assertEquals(List.of("N|open Foo"), m.context());
    assertTrue(m.decls().get(0).text().contains("\"-- not a comment\""));
  }

  @Test
  void namesResolveByTheirLastComponentsOnly() {
    LeanSource.Index index = new LeanSource.Index(List.of("Java.iadd", "Java.isub", "Bridge.Json.decode", "Other.decode"));
    assertEquals(java.util.Set.of("Java.iadd"), index.resolve(java.util.Set.of("Java.iadd")));
    assertEquals(java.util.Set.of("Java.iadd"), index.resolve(java.util.Set.of("iadd")));
    assertEquals(java.util.Set.of("Bridge.Json.decode", "Other.decode"), index.resolve(java.util.Set.of("Json.decode")), "the last component alone stands for dot notation");
    assertEquals(java.util.Set.of("Bridge.Json.decode", "Other.decode"), index.resolve(java.util.Set.of("decode")));
    assertEquals(java.util.Set.of("Bridge.Json.decode", "Other.decode"), index.resolve(java.util.Set.of("Other.decode")), "too many, never too few");
    assertEquals(java.util.Set.of("Java.iadd"), index.resolve(java.util.Set.of("x.iadd")), "dot notation on a local");
    assertEquals(java.util.Set.of(), index.resolve(java.util.Set.of("Java.imul", "idiv")));
  }

  @Test
  void commandsThatAreNoDefinitionAreContext() {
    LeanSource.Module m = LeanSource.parse("M", "structure S where\n  x : Nat\n\nmutual\ndef f := 1\nend\n");
    assertEquals(List.of("f"), m.decls().stream().map(LeanSource.Decl::name).toList());
    assertEquals(2, m.context().size(), "the structure and the mutual block");
  }

  // ---- sealed definitions (M3-T17, docs/notes/sealed-tools.md) ----------------------------------------------------------

  private static final String SEALED_PRIM = """
      import AchatesExec.Java.Sealed

      namespace Java

      /-- `iadd`: the low 32 bits of the sum. -/
      sealed def iadd (a b : JInt) : JInt := a + b

      sealed def isub (a b : JInt) : JInt :=
        a - b

      @[inline] sealed def ishl (a s : JInt) : JInt := a <<< (s &&& 31#32).toNat

      private sealed def helper (a : JInt) : JInt := iadd a a

      end Java
      """;

  private static final String SEALED_MACRO = """
      namespace Java
      structure Sealed {α : Sort u} (v : α) where
        val : α
      end Java

      syntax (name := sealedDef) (docComment)? "sealed " "def " ident bracketedBinder* " : " term " := " term : command

      macro_rules
        | `($[$doc?:docComment]? sealed def $id:ident $binders:bracketedBinder* : $ty:term := $body:term) => do
          `(def $id $binders* : $ty := $body)
      """;

  /** The scratch runtime with {@code Prim} written on {@code sealed def}, committed. */
  private void sealRuntime() throws Exception {
    repo.write("lean/AchatesExec/Java/Prim.lean", SEALED_PRIM);
    repo.write("lean/AchatesExec/Java/Sealed.lean", SEALED_MACRO);
    repo.write("lean/AchatesExec.lean", "import AchatesExec.Java.Result\nimport AchatesExec.Java.Sealed\nimport AchatesExec.Java.Prim\nimport AchatesExec.Bridge.Serve\n");
    repo.edit("lean/Conformance/Main.lean", "  ⟨\"ofBool\"", "  ⟨\"ishl\", [.int, .int], binI fun a s => okInt (Java.ishl a s)⟩,\n  ⟨\"ofBool\"");
    repo.commit("sealed operations");
  }

  @Test
  void aSealedDefinitionIsANamedDefinitionOfItsNamespace() {
    LeanSource.Module m = LeanSource.parse("AchatesExec.Java.Prim", SEALED_PRIM);
    assertEquals(List.of("Java.iadd", "Java.isub", "Java.ishl", "Java.helper"), m.decls().stream().map(LeanSource.Decl::name).toList());
    assertEquals(List.of(), m.context());
    assertEquals(List.of("AchatesExec.Java.Sealed"), m.imports());
    assertTrue(m.decls().get(1).text().endsWith("a - b"), "the body on the next line is part of the command");
  }

  @Test
  void theMacrosModuleIsContext() {
    LeanSource.Module m = LeanSource.parse("AchatesExec.Java.Sealed", SEALED_MACRO);
    assertEquals(List.of(), m.decls());
    assertEquals(3, m.context().size(), "the structure, the syntax and the macro rules");
  }

  @Test
  void aModifierOrKeywordThatIsNotInAnyListStillMakesADefinition() {
    LeanSource.Module m = LeanSource.parse("M", "namespace N\nfrobnicate sealed def a := 1\nunheard-of x\nnoncomputable partial unsafe def b := 2\nend N\n");
    assertEquals(List.of("N.a", "N.b"), m.decls().stream().map(LeanSource.Decl::name).toList());
    assertEquals(List.of("N|unheard-of x"), m.context(), "a command of a first word the reader does not know is context");
  }

  @Test
  void aTerminationClauseInColumnZeroContinuesItsDefinition() {
    LeanSource.Module m = LeanSource.parse("M", "def f (n : Nat) : Nat := f n\npartial_fixpoint\n\ndef g (n : Nat) : Nat := n\ntermination_by n\n");
    assertEquals(List.of("f", "g"), m.decls().stream().map(LeanSource.Decl::name).toList());
    assertTrue(m.decls().get(0).text().endsWith("partial_fixpoint"));
    assertEquals(List.of(), m.context());
  }

  @Test
  void aChangeToTheBodyOfASealedOperationMakesItDirtyAndSelectsItsOperations() throws Exception {
    sealRuntime();
    repo.edit("lean/AchatesExec/Java/Prim.lean", "(s &&& 31#32)", "(s &&& 63#32)");
    Affected a = repo.since("HEAD");
    assertEquals(java.util.Set.of("Java.ishl"), a.dirtyDefinitions());
    assertEquals(List.of("ishl"), a.operations(List.of("iadd", "isub", "ishl", "ofBool")));
    assertTrue(a.mayAffectGenerated());
    assertEquals(List.of(":frontend:cli", ":frontend:emit"), a.modules());
  }

  @Test
  void aSealedOperationThatAnotherUsesTakesItsDependentsWithIt() throws Exception {
    sealRuntime();
    repo.edit("lean/AchatesExec/Java/Prim.lean", "sealed def iadd (a b : JInt) : JInt := a + b", "sealed def iadd (a b : JInt) : JInt := a - b");
    Affected a = repo.since("HEAD");
    assertEquals(java.util.Set.of("Java.iadd", "Java.helper"), a.dirtyDefinitions());
    assertEquals(List.of("iadd", "iinc"), a.operations(List.of("iadd", "isub", "iinc", "ishl", "ofBool")));
  }

  @Test
  void aSealedOperationSelectsTheMethodsThatMentionIt() throws Exception {
    sealRuntime();
    repo.edit("lean/AchatesExec/Java/Prim.lean", "sealed def iadd (a b : JInt) : JInt := a + b", "sealed def iadd (a b : JInt) : JInt := a - b");
    Affected a = repo.since("HEAD");
    assertEquals(List.of("p.F#add(II)I"), a.methods(target(false, "tests/fixtures/java/p/F.java")));
    assertEquals(List.of("p.F#add(II)I"), a.methods(target(true, null)));
  }

  @Test
  void anAddedSealedDefinitionCountsWhenItsNameEndsInAMentionedName() throws Exception {
    sealRuntime();
    repo.edit("lean/AchatesExec/Java/Prim.lean", "end Java", "sealed def imul (a b : JInt) : JInt := a * b\n\nend Java");
    Affected a = repo.since("HEAD");
    assertEquals(java.util.Set.of("Java.imul"), a.dirtyDefinitions());
    Map<String, String> modules = new LinkedHashMap<>();
    modules.put("Funs.lean", funs("_root_.Java.imul a b", "_root_.Java.isub a b"));
    modules.put("Bridge.lean", bridge());
    modules.put("Main.lean", "def registry := []\n");
    Affected.Target t = new Affected.Target("javac/p/F", true, null, null, modules, List.of("p.F#add(II)I", "p.F#sub(II)I"));
    assertEquals(List.of("p.F#add(II)I"), a.methods(t));
  }

  @Test
  void aChangeToTheMacrosModuleTaintsItsImporters() throws Exception {
    sealRuntime();
    repo.edit("lean/AchatesExec/Java/Sealed.lean", "`(def $id $binders* : $ty := $body)", "`(def $id $binders* : $ty := $body\n          opaque x : Nat := 0)");
    Affected a = repo.since("HEAD");
    assertEquals(java.util.Set.of("Java.iadd", "Java.isub", "Java.ishl", "Java.helper"), a.dirtyDefinitions(), "Prim imports the macro; Bridge does not");
    assertEquals(List.of("iadd", "isub", "iinc", "ishl"), a.operations(List.of("iadd", "isub", "iinc", "ishl", "idiv", "ofBool")));
  }
}
