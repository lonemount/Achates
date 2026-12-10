package achates.conformance;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.verify.MemoCache;
import achates.verify.Profile;
import java.io.IOException;
import java.net.URISyntaxException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.attribute.PosixFilePermissions;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/**
 * The harness end to end. {@code realRunner*} use the repository's Lean runner (built by {@code lake build conformance}); the others
 * use a stand-in runner, a script, to show what the harness does with a wrong model, a slow one and a dead one.
 */
@Tag("fast")
class HarnessTest {
  private static final Path JDK = Path.of(System.getProperty("java.home"));

  private static Path repoRoot() {
    for (Path p = Path.of("").toAbsolutePath(); p != null; p = p.getParent()) {
      if (Files.isRegularFile(p.resolve("versions.toml"))) {
        return p;
      }
    }
    throw new IllegalStateException("no versions.toml above " + Path.of("").toAbsolutePath());
  }

  private static Path cases() throws URISyntaxException {
    return Path.of(HarnessTest.class.getResource("/cases/all").toURI());
  }

  private static Harness.Config real(Path cache, Profile profile) throws URISyntaxException {
    return new Harness.Config(repoRoot(), cases(), JDK, profile, Rows.DEFAULT_SEED, new MemoCache(cache), 2000, 10_000, 4);
  }

  @Test
  void everyOperationPassesOnTheSmokeRowsAndTheSecondRunIsMemoized(@TempDir Path cache) throws Exception {
    List<String> all = Ops.all().stream().map(Op::name).toList();
    List<OpResult> first = new Harness(real(cache, Profile.SMOKE)).run(all, true);
    assertEquals(all.size() + 1, first.size());
    for (OpResult r : first) {
      assertEquals(OpResult.Status.PASS, r.status(), r.op() + " " + r.note() + " " + r.mismatches());
      assertFalse(r.cached(), r.op());
    }
    OpResult vectors = first.get(first.size() - 1);
    assertEquals(Harness.VECTORS, vectors.op());
    assertEquals(185, vectors.rows().total());
    for (OpResult r : first.subList(0, all.size())) {
      assertTrue(r.rows().total() > 0 && r.modelMillis() >= 0 && r.jvmMillis() > 0, r.op());
    }
    List<OpResult> second = new Harness(real(cache, Profile.SMOKE)).run(all, true);
    for (int k = 0; k < first.size(); k++) {
      assertTrue(second.get(k).cached(), second.get(k).op() + " is taken from the memo store");
      assertEquals(first.get(k), second.get(k).withCached(false), "the stored result keeps the times of the first run");
    }
  }

  @Test
  void aProfileOfAnotherSizeIsAnotherResult(@TempDir Path cache) throws Exception {
    new Harness(real(cache, Profile.SMOKE)).run(List.of("ishl"), false);
    OpResult quick = new Harness(real(cache, Profile.QUICK)).run(List.of("ishl"), false).get(0);
    assertFalse(quick.cached());
    assertTrue(quick.rows().exhaustive() > 0 && quick.rows().random() > 0);
  }

  @Test
  void anOperationWithNoCaseFileIsListedNotFailed(@TempDir Path cache, @TempDir Path empty) throws Exception {
    Harness.Config c = new Harness.Config(repoRoot(), empty, JDK, Profile.SMOKE, Rows.DEFAULT_SEED, new MemoCache(cache), 2000, 10_000, 1);
    OpResult r = new Harness(c).run(List.of("iadd"), false).get(0);
    assertEquals(OpResult.Status.NO_CASE, r.status());
  }

  @Test
  void anUnknownOperationIsAnError(@TempDir Path cache) throws Exception {
    OpResult r = new Harness(real(cache, Profile.SMOKE)).runOperation("iadd3");
    assertEquals(OpResult.Status.ERROR, r.status());
  }

  // ---- stand-in runners --------------------------------------------------------------------------------------------

  /** A scratch root the Lake route admits ({@link LakeTree}), one case file, and a stand-in runner. */
  private static Harness.Config standIn(Path tmp, String runnerBody, long perCall) throws IOException {
    Path root = tmp.resolve("root");  // the scratch root may be made twice in one test: createDirectories is idempotent
    LakeTree.plant(repoRoot(), root);
    Path cases = Files.createDirectories(tmp.resolve("cases"));
    Files.writeString(cases.resolve("iadd.case"),
        "format: achates-conformance/0.1\nop: iadd\noperands: int int\nedge.0: 0 1 2\nedge.1: 0 1 2\nrow: 1 2\n");
    Path runner = tmp.resolve("runner.sh");
    Files.writeString(runner, "#!/usr/bin/env bash\n" + runnerBody);
    Files.setPosixFilePermissions(runner, PosixFilePermissions.fromString("rwxr-xr-x"));
    return new Harness.Config(root, cases, JDK, Profile.SMOKE, Rows.DEFAULT_SEED, new MemoCache(tmp.resolve("cache")), perCall, 1000, 1,
        runner, List.of());
  }

  private static final String ANSWER = "{\"v\":\"achates-value/0.1\",\"ok\":%s,\"post\":[]}";

  @Test
  void cappedBatchesKeepUnrunRowsApartOnEitherSide() throws Exception {
    List<String> inputs = new java.util.ArrayList<>();
    for (int row = 1; row <= 20; row++) inputs.add(List.of(2, 5, 9, 14).contains(row) ? "die" : "answer");
    String answer = ANSWER.formatted(3);
    BatchProcess.Result good = new BatchProcess.Result(java.util.Collections.nCopies(20, answer), 1, 0, 0, "", 0, 0);
    Op op = Ops.find("iadd").orElseThrow();
    for (boolean timeout : List.of(false, true)) {
      String action = timeout ? "exec sleep infinity" : "exit 3";
      BatchProcess.Result failed = BatchProcess.run(List.of("bash", "-c",
          "while IFS= read -r l; do if [ \"$l\" = die ]; then " + action + "; fi; echo '" + answer + "'; done"),
          null, inputs, 100, 100);
      for (boolean jvmFails : List.of(true, false)) {
        OpResult r = Harness.compare(op, new Rows.Counts(20, 0, 0), inputs,
            jvmFails ? failed : good, jvmFails ? good : failed, "");
        assertEquals(OpResult.Status.FAIL, r.status());
        assertEquals(10, r.mismatchCount());
        assertEquals(timeout ? 0 : 4, r.crashes());
        assertEquals(timeout ? 4 : 0, r.jvmTimeouts() + r.modelTimeouts());
        assertEquals(jvmFails ? 6 : 0, r.jvmNotRun());
        assertEquals(jvmFails ? 0 : 6, r.modelNotRun());
        assertEquals(jvmFails ? 4 : 0, r.jvmStoppedAfterFailures());
        assertEquals(jvmFails ? 0 : 4, r.modelStoppedAfterFailures());
        OpResult.Mismatch unrun = r.mismatches().stream().filter(m -> m.row() == 15).findFirst().orElseThrow();
        assertEquals(BatchProcess.NOT_RUN, jvmFails ? unrun.jvm() : unrun.model());
        assertEquals(r, OpResult.deserialize(r.serialize()));
        assertEquals(r, r.asCached().withCached(false));
      }
    }
  }

  /** Answers every line with the sum of the two arguments, read with sed and bash arithmetic: correct for small values. */
  private static final String RIGHT = "while IFS= read -r l; do a=${l#*[}; a=${a%%]*}; x=${a%%,*}; y=${a##*,}; "
      + "printf '{\"v\":\"achates-value/0.1\",\"ok\":%d,\"post\":[]}\\n' $((x + y)); done\n";

  @Test
  void aModelThatAgreesPasses(@TempDir Path tmp) throws Exception {
    OpResult r = new Harness(standIn(tmp, RIGHT, 2000)).runOperation("iadd");
    assertEquals(OpResult.Status.PASS, r.status(), r.note() + r.mismatches());
    assertTrue(tmp.resolve("cache").toFile().exists(), "a pass is stored");
  }

  @Test
  void aModelThatDisagreesFailsAndNamesTheRow(@TempDir Path tmp) throws Exception {
    String wrong = "while IFS= read -r l; do printf '{\"v\":\"achates-value/0.1\",\"ok\":0,\"post\":[]}\\n'; done\n";
    OpResult r = new Harness(standIn(tmp, wrong, 2000)).runOperation("iadd");
    assertEquals(OpResult.Status.FAIL, r.status());
    assertTrue(r.mismatchCount() > 0);
    OpResult.Mismatch m = r.mismatches().get(0);
    assertEquals(1, m.row());
    assertEquals("{\"v\":\"achates-value/0.1\",\"args\":[1,2]}", m.input());
    assertEquals("{\"v\":\"achates-value/0.1\",\"ok\":3,\"post\":[]}", m.jvm());
    assertEquals("{\"v\":\"achates-value/0.1\",\"ok\":0,\"post\":[]}", m.model());
  }

  @Test
  void aModelThatDoesNotAnswerInTimeIsNeverAPass(@TempDir Path tmp) throws Exception {
    // The per-call limit is the model's and the JVM's (D13): the model hangs, and the JVM must still answer within it, or nothing of the JVM's
    // is stored (the last assertion). At 200 ms that failed on a host at load 27; 1000 ms leaves the test as strict about the model.
    OpResult r = new Harness(standIn(tmp, "exec sleep infinity\n", 1000)).runOperation("iadd");
    assertEquals(OpResult.Status.FAIL, r.status());
    assertTrue(r.modelTimeouts() > 0);
    assertEquals(4, r.modelTimeouts());
    assertEquals(r.rows().total() - 4, r.modelNotRun());
    assertEquals(4, r.modelStoppedAfterFailures());
    assertEquals(r.mismatchCount(), r.rows().total(), "every row is a mismatch: a timeout is not equal to a value");
    assertTrue(r.mismatches().get(0).model().contains("\"timeout\":true"));
    // a timeout says something about the machine, not about the inputs: only the JVM's answers, which had none, were stored
    try (var files = Files.walk(tmp.resolve("cache"))) {
      assertEquals(1, files.filter(Files::isRegularFile).count());
    }
  }

  @Test
  void aRunnerThatRefusesTheSignatureIsAnErrorWithItsMessage(@TempDir Path tmp) throws Exception {
    OpResult r = new Harness(standIn(tmp, "echo 'takes (I) here' >&2; exit 2\n", 2000)).runOperation("iadd");
    assertEquals(OpResult.Status.ERROR, r.status());
    assertTrue(r.note().contains("takes (I) here"), r.note());
    assertEquals(4, r.crashes());
    assertEquals(r.rows().total() - 4, r.modelNotRun());
    assertEquals(4, r.modelStoppedAfterFailures());
    assertEquals(r.rows().total(), r.mismatchCount());
  }

  @Test
  void aSubstitutedJvmIsRefusedBeforeTheHarnessCanRunOrStore(@TempDir Path tmp) throws Exception {
    Harness.Config base = standIn(tmp, RIGHT, 2000);
    Path jdk = Files.createDirectories(tmp.resolve("jdk/bin")).getParent();
    Files.copy(JDK.resolve("release"), jdk.resolve("release"));
    Path java = jdk.resolve("bin/java");
    Files.writeString(java, "#!/usr/bin/env bash\nread -r line; echo JVM-crash >&2; exit 3\n");
    Files.setPosixFilePermissions(java, PosixFilePermissions.fromString("rwxr-xr-x"));
    Harness.Config c = new Harness.Config(base.root(), base.cases(), jdk, base.profile(), base.seed(), base.cache(),
        base.perCallMillis(), base.startupMillis(), 1, base.runner(), List.of());
    var failure = assertThrows(achates.verify.JdkImage.Writable.class, () -> new Harness(c));
    assertTrue(failure.getMessage().contains("JDK_IMAGE_WRITABLE"));
    assertFalse(Files.exists(tmp.resolve("cache")));
  }

  @Test
  void aBuildThatFailsIsAnErrorWithItsOutput(@TempDir Path tmp) throws Exception {
    Harness.Config base = standIn(tmp, RIGHT, 2000);
    Harness.Config failing = new Harness.Config(base.root(), base.cases(), base.jdkHome(), base.profile(), base.seed(), base.cache(),
        base.perCallMillis(), base.startupMillis(), 1, base.runner(), List.of("bash", "-c", "echo broken build; exit 1"));
    OpResult r = new Harness(failing).runOperation("iadd");
    assertEquals(OpResult.Status.ERROR, r.status());
    assertTrue(r.note().contains("broken build"), r.note());
  }

  /** The default build is the Lake route's (M8-T5s): without the checkout's script it is an error that names the script, and no process starts. */
  @Test
  void theDefaultBuildIsTheLakeRouteAndARootWithoutItsScriptIsAnErrorNamingIt(@TempDir Path tmp) throws Exception {
    Harness.Config base = standIn(tmp, RIGHT, 2000);
    Harness.Config byRoute = new Harness.Config(base.root(), base.cases(), base.jdkHome(), base.profile(), base.seed(), base.cache(),
        base.perCallMillis(), base.startupMillis(), 1, base.runner(), null);
    assertNull(byRoute.buildCommand(), "null stands for the route, which is built when the runner is");
    Harness harness = new Harness(byRoute);
    Files.delete(base.root().resolve("scripts/lake.sh"));
    OpResult r = harness.runOperation("iadd");
    assertEquals(OpResult.Status.ERROR, r.status(), r.note());
    assertTrue(r.note().contains(base.root().resolve("scripts/lake.sh").toString()), r.note());
  }

  private static void lean(Path root, String runner, String prim) throws IOException {
    Files.createDirectories(root.resolve("lean/AchatesExec/Java"));
    Files.createDirectories(root.resolve("lean/Conformance"));
    Files.writeString(root.resolve("lean/AchatesExec/Java/Prim.lean"), prim);
    Files.writeString(root.resolve("lean/AchatesExec.lean"), "import AchatesExec.Java.Prim\n");
    Files.writeString(root.resolve("lean/Conformance/Main.lean"), runner);
  }

  private static boolean cached(Harness.Config c) {
    return new Harness(c).runOperation("iadd").cached();
  }

  @Test
  void theResultDependsOnTheWholeRuntimeAndTheWholeRunnerAndOnNothingElseInLean(@TempDir Path tmp) throws Exception {
    Harness.Config c = standIn(tmp, RIGHT, 2000);
    String runner = "import AchatesExec\n\ndef ops := [iadd, isub]\n";
    String prim = "namespace Java\ndef iadd (a b : JInt) : JInt := a + b\ndef isub (a b : JInt) : JInt := a - b\nend Java\n";
    lean(c.root(), runner, prim);
    assertEquals(OpResult.Status.PASS, new Harness(c).runOperation("iadd").status());
    assertTrue(cached(c));
    Files.writeString(c.root().resolve("lean/notes.txt"), "not Lean the runner reads");
    Files.createDirectories(c.root().resolve("lean/AchatesProof"));
    Files.writeString(c.root().resolve("lean/AchatesProof/X.lean"), "theorem x : True := trivial\n");
    assertTrue(cached(c), "a file outside the runtime and the runner");
    // any change to the runtime, whichever definition, comment or command: every operation runs again
    lean(c.root(), runner, prim.replace("a - b", "b - a"));
    assertFalse(cached(c), "the definition of another operation: the key is the whole runtime");
    lean(c.root(), runner, prim);
    assertTrue(cached(c), "back to the first text: the first result is read again");
    lean(c.root(), runner, prim + "-- a comment\n");
    assertFalse(cached(c), "a comment");
    lean(c.root(), runner, prim + "def Java.imul (a b : JInt) : JInt := a\n");
    assertFalse(cached(c), "a definition that nothing mentions");
    lean(c.root(), runner, prim);
    // the whole runner, whichever line
    lean(c.root(), runner.replace("isub", "imul"), prim);
    assertFalse(cached(c), "the line of another operation: the key is the whole runner");
    lean(c.root(), runner, prim);
    // the file and its copy under BuildConfig/, which the Lake route's check compares (M8-T5s): the route admits the root, the key moves
    Files.writeString(c.root().resolve("lean/lakefile.toml"), "name = \"x\"\n");
    Files.writeString(c.root().resolve("lean/AchatesProof/BuildConfig/lakefile.toml"), "name = \"x\"\n");
    assertFalse(cached(c), "a build file");
  }

  @Test
  void aKeyThatCannotBeComputedIsAMissAndNothingIsStored(@TempDir Path tmp) throws Exception {
    Harness.Config c = standIn(tmp, RIGHT, 2000);
    lean(c.root(), "def ops := []\n", "def x := 1\n");
    Path unreadable = c.root().resolve("lean/AchatesExec/Java/Prim.lean");
    Files.setPosixFilePermissions(unreadable, java.nio.file.attribute.PosixFilePermissions.fromString("---------"));
    try {
      if (Files.isReadable(unreadable)) {
        return;   // running as a user for whom permissions do not apply
      }
      for (int i = 0; i < 2; i++) {
        OpResult r = new Harness(c).runOperation("iadd");
        assertEquals(OpResult.Status.PASS, r.status(), r.note());
        assertFalse(r.cached(), "run " + i);
      }
      try (var files = Files.walk(tmp.resolve("cache"))) {
        assertEquals(1, files.filter(Files::isRegularFile).count(), "only the JVM's answers, which do not depend on the Lean, are stored");
      }
    } finally {
      Files.setPosixFilePermissions(unreadable, java.nio.file.attribute.PosixFilePermissions.fromString("rw-r--r--"));
    }
  }

  @Test
  void theValueVectorsAreKeyedOnTheSameLeanAndNotOnACaseFile(@TempDir Path tmp) throws Exception {
    Harness.Config c = standIn(tmp, RIGHT, 2000);
    lean(c.root(), "def r := 1\n", "def x := 1\n");
    Files.createDirectories(c.root().resolve("tests/values"));
    Files.writeString(c.root().resolve(Harness.VECTOR_FILE), "{}\n");
    Path runner = tmp.resolve("vectors-runner.sh");
    Files.writeString(runner, "#!/usr/bin/env bash\necho 'vectors: 1 read, 0 failed'\n");
    Files.setPosixFilePermissions(runner, java.nio.file.attribute.PosixFilePermissions.fromString("rwxr-xr-x"));
    Harness.Config v = new Harness.Config(c.root(), c.cases(), c.jdkHome(), c.profile(), c.seed(), c.cache(), c.perCallMillis(), c.startupMillis(), 1, runner, List.of());
    assertFalse(new Harness(v).runVectors().cached());
    assertTrue(new Harness(v).runVectors().cached());
    lean(c.root(), "def r := 1\n", "def x := 2\n");
    assertFalse(new Harness(v).runVectors().cached(), "the runtime");
    lean(c.root(), "def r := 2\n", "def x := 2\n");
    assertFalse(new Harness(v).runVectors().cached(), "the runner");
  }
}
