package achates.jvmrun;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.value.ErrorCode;
import achates.value.ValueFormatException;
import achates.verify.MemoCache;
import java.net.URISyntaxException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
class JvmRunnerTest {
  @TempDir Path tmp;

  private static final String V = "{\"v\":\"achates-value/0.1\",";

  private static String in(Object... args) {
    var sb = new StringBuilder(V).append("\"args\":[");
    for (int k = 0; k < args.length; k++) {
      sb.append(k == 0 ? "" : ",").append(args[k]);
    }
    return sb.append("]}").toString();
  }

  private static String ok(Object v) {
    return V + "\"ok\":" + v + ",\"post\":[]}";
  }

  private static String threw(String cls) {
    return V + "\"throw\":\"" + cls + "\"}";
  }

  private static final String TIMEOUT = V + "\"timeout\":true}";

  private static List<Path> classpath() throws URISyntaxException {
    return List.of(Path.of(ex.Sample.class.getProtectionDomain().getCodeSource().getLocation().toURI()));
  }

  private List<String> run(JvmRunner r, String method, long timeoutMs, String... lines) throws Exception {
    return r.run(classpath(), method, List.of(lines), timeoutMs).lines();
  }

  @Test
  void aLabelKeyWithTheCurrentCodeCannotReplayAndTheStoredKeyNamesTheImage() throws Exception {
    var cache = new MemoCache(tmp.resolve("cache-image"));
    String input = in(2, 3);
    String method = "ex.Sample#add(II)I";
    String label = Runtime.version() + "|" + System.getProperty("java.vm.name") + "|" + System.getProperty("java.vm.version");
    cache.put(imageKey(label, method, input), (ok(99) + "\n").getBytes(java.nio.charset.StandardCharsets.UTF_8));
    try (var runner = new JvmRunner(cache)) {
      var result = runner.run(classpath(), method, List.of(input), 5000);
      assertEquals(List.of(ok(5)), result.lines());
      assertFalse(result.cached());
      assertEquals(1, runner.workersStarted());
    }
    assertEquals(ok(5) + "\n", new String(cache.get(imageKey(achates.verify.JdkImage.checked(), method, input)).orElseThrow(),
        java.nio.charset.StandardCharsets.UTF_8));
  }

  private static achates.verify.CacheKey imageKey(String jdk, String method, String input) throws Exception {
    return new achates.verify.CacheKey().string("tool", JvmRunner.IMPL).string("format", achates.value.ValueCodec.VERSION)
        .string("worker-code", HeapMonitor.codeHash()).string("shape", RunShape.STATIC.wire()).string("jdk", jdk)
        .string("classpath", JvmRunner.classpathHash(classpath())).string("method", method).string("writes", "-")
        .string("heap-check", "off").string("inputs", input).string("timeout-ms", "5000");
  }

  @Test
  void intLongAndBooleanMethods() throws Exception {
    try (var r = new JvmRunner(null)) {
      assertEquals(
          List.of(ok(5), ok(-2147483648), ok(0)),
          run(r, "ex.Sample#add(II)I", 5000, in(2, 3), in(2147483647, 1), in(0, 0)));
      assertEquals(
          List.of(ok("\"-9223372036854775808\""), ok("\"6\"")),
          run(r, "ex.Sample#mul(JJ)J", 5000, in("\"4611686018427387904\"", "\"2\""), in("\"2\"", "\"3\"")));
      assertEquals(List.of(ok(true), ok(false)), run(r, "ex.Sample#lt(II)Z", 5000, in(1, 2), in(2, 2)));
      assertEquals(List.of(ok(false), ok(true)), run(r, "ex.Sample#not(Z)Z", 5000, in(true), in(false)));
      assertEquals(List.of(V + "\"ok\":null,\"post\":[]}"), run(r, "ex.Sample#nothing(I)V", 5000, in(1)));
    }
  }

  @Test
  void arithmeticExceptionAndOtherClasses() throws Exception {
    try (var r = new JvmRunner(null)) {
      assertEquals(
          List.of(ok(3), threw("java.lang.ArithmeticException"), ok(-2147483648)),
          run(r, "ex.Sample#q(II)I", 5000, in(7, 2), in(1, 0), in(-2147483648, -1)));
      assertEquals(List.of(threw("ex.Sample$Custom")), run(r, "ex.Sample#boom(I)I", 5000, in(0)));
      assertEquals(List.of(V + "\"fail\":\"bad-class-name\"}"), run(r, "ex.Sample#weird(I)I", 5000, in(0)));
    }
  }

  @Test
  void aLoopThatNeverEndsIsATimeoutAndTheRunnerRecovers() throws Exception {
    try (var r = new JvmRunner(null)) {
      // The limit is for the two spinning calls to hit, and a worker that starts after a timeout must answer within it: a JVM that boots
      // in 0.3 s on a free machine takes seconds on a host at load 20 (the gate failed here at 500 ms), so the limit is a generous one.
      var lines = run(r, "ex.Sample#maybeSpin(I)I", 5000, in(-5), in(1), in(-6), in(2), in(-7));
      assertEquals(List.of(ok(-5), TIMEOUT, ok(-6), TIMEOUT, ok(-7)), lines);
      // one worker at the start, one more after each timeout
      assertEquals(3, r.workersStarted());
    }
  }

  @Test
  void stackOverflowIsAFailLineNotAnExceptionAndTheWorkerSurvives() throws Exception {
    try (var r = new JvmRunner(null)) {
      assertEquals(List.of(V + "\"fail\":\"stack-overflow\"}"), run(r, "ex.Sample#recurse(I)I", 10_000, in(0)));
      assertEquals(List.of(ok(1)), run(r, "ex.Sample#add(II)I", 5000, in(0, 1)));
      assertEquals(1, r.workersStarted());
    }
  }

  @Test
  void theWarmWorkerServesLaterCalls() throws Exception {
    try (var r = new JvmRunner(null)) {
      run(r, "ex.Sample#add(II)I", 5000, in(1, 1));
      run(r, "ex.Sample#q(II)I", 5000, in(1, 1));
      run(r, "ex.Sample#add(II)I", 5000, in(2, 1));
      assertEquals(1, r.workersStarted());
    }
  }

  @Test
  void aMethodsOutputCannotCorruptTheProtocol() throws Exception {
    try (var r = new JvmRunner(null)) {
      assertEquals(List.of(ok(9)), run(r, "ex.Sample#chatty(I)I", 5000, in(9)));
    }
  }

  @Test
  void resultsAreMemoizedExceptTimeouts() throws Exception {
    var cache = new MemoCache(tmp.resolve("cache"));
    try (var r = new JvmRunner(cache)) {
      var first = r.run(classpath(), "ex.Sample#q(II)I", List.of(in(7, 2), in(1, 0)), 5000);
      assertFalse(first.cached());
      var second = r.run(classpath(), "ex.Sample#q(II)I", List.of(in(7, 2), in(1, 0)), 5000);
      assertTrue(second.cached());
      assertEquals(first.lines(), second.lines());
      // another input set, another key
      assertFalse(r.run(classpath(), "ex.Sample#q(II)I", List.of(in(7, 2)), 5000).cached());
      // a timeout is not stored
      assertFalse(r.run(classpath(), "ex.Sample#maybeSpin(I)I", List.of(in(1)), 300).cached());
      assertFalse(r.run(classpath(), "ex.Sample#maybeSpin(I)I", List.of(in(1)), 300).cached());
    }
  }

  @Test
  void theCacheKeyFollowsTheClassFiles() throws Exception {
    var dir = tmp.resolve("classes");
    Files.createDirectories(dir.resolve("ex"));
    var src = Path.of(ex.Sample.class.getProtectionDomain().getCodeSource().getLocation().toURI()).resolve("ex/Sample.class");
    Files.copy(src, dir.resolve("ex/Sample.class"));
    var a = JvmRunner.classpathHash(List.of(dir));
    assertEquals(a, JvmRunner.classpathHash(List.of(dir)));
    Files.write(dir.resolve("ex/Other.class"), new byte[] {1});
    assertFalse(a.equals(JvmRunner.classpathHash(List.of(dir))));
  }

  @Test
  void aGivenClasspathHashIsTheKeyAndTheFilesAreNotReadAgain() throws Exception {
    var cache = new MemoCache(tmp.resolve("cache-given"));
    var cp = classpath();
    var hash = JvmRunner.classpathHash(cp);
    try (var r = new JvmRunner(cache)) {
      var first = r.run(cp, null, "ex.Sample#q(II)I", List.of(), List.of(in(7, 2)), 5000, false);
      assertFalse(first.cached());
      // the same key as a call that computes the hash itself
      assertTrue(r.run(cp, "ex.Sample#q(II)I", List.of(in(7, 2)), 5000).cached());
      assertTrue(r.run(cp, hash, "ex.Sample#q(II)I", List.of(), List.of(in(7, 2)), 5000, false).cached());
      // a classpath that is not there is not read when the hash is given and the result is stored: only the hash is the key
      var missing = List.of(tmp.resolve("not-there"));
      assertTrue(r.run(missing, hash, "ex.Sample#q(II)I", List.of(), List.of(in(7, 2)), 5000, false).cached());
      assertThrows(JvmRunException.class, () -> r.run(missing, "ex.Sample#q(II)I", List.of(in(7, 2)), 5000));
      // another hash, another key
      assertFalse(r.run(cp, "0".repeat(64), "ex.Sample#q(II)I", List.of(), List.of(in(7, 2)), 5000, false).cached());
    }
  }

  @Test
  void refusals() throws Exception {
    try (var r = new JvmRunner(null)) {
      var cp = classpath();
      assertTrue(assertThrows(JvmRunException.class, () -> r.run(cp, "nonsense", List.of(), 1000)).getMessage().contains("not a method id"));
      assertTrue(assertThrows(JvmRunException.class, () -> r.run(cp, "ex.Nope#f(I)I", List.of(in(1)), 1000)).getMessage().contains("class not found"));
      assertTrue(assertThrows(JvmRunException.class, () -> r.run(cp, "ex.Sample#nope(I)I", List.of(in(1)), 1000)).getMessage().contains("method not found"));
      assertTrue(assertThrows(JvmRunException.class, () -> r.run(cp, "ex.Sample#instance(I)I", List.of(in(1)), 1000)).getMessage().contains("M3"));
      assertTrue(assertThrows(JvmRunException.class, () -> r.run(List.of(tmp.resolve("missing")), "ex.Sample#add(II)I", List.of(in(1, 1)), 1000)).getMessage().contains("not found"));
      var bad = assertThrows(ValueFormatException.class, () -> r.run(cp, "ex.Sample#add(II)I", List.of(in(1, 1), in(1)), 1000));
      assertEquals(ErrorCode.ARITY, bad.code());
      assertTrue(bad.getMessage().contains("line 2"));
      assertEquals(ErrorCode.UNSUPPORTED_TYPE, assertThrows(ValueFormatException.class, () -> r.run(cp, "ex.Sample#add(D)I", List.of(), 1000)).code());
    }
  }

  @Test
  void noInputsNoOutputs() throws Exception {
    try (var r = new JvmRunner(null)) {
      assertEquals(List.of(), run(r, "ex.Sample#add(II)I", 1000));
    }
  }

  // ---- narrow types, arrays, post (M3-T16a) ----

  private static String okPost(Object v, String post) {
    return V + "\"ok\":" + v + ",\"post\":[" + post + "]}";
  }

  private List<String> runWriting(JvmRunner r, String method, List<Integer> writes, String... lines) throws Exception {
    return r.run(classpath(), method, writes, List.of(lines), 5000).lines();
  }

  @Test
  void byteShortAndCharMethods() throws Exception {
    try (var r = new JvmRunner(null)) {
      assertEquals(List.of(ok(-128), ok(0), ok(-2)), run(r, "ex.Sample#addB(BB)B", 5000, in(127, 1), in(-128, -128), in(-1, -1)));
      assertEquals(List.of(ok(-32768), ok(32767), ok(0)), run(r, "ex.Sample#negS(S)S", 5000, in(-32768), in(-32767), in(0)));
      assertEquals(List.of(ok(0), ok(66), ok(1)), run(r, "ex.Sample#nextC(C)C", 5000, in(65535), in(65), in(0)));
    }
  }

  @Test
  void arraysInAndOutAndNullForANullArray() throws Exception {
    try (var r = new JvmRunner(null)) {
      assertEquals(List.of(ok(0), ok(6), ok(-1)), run(r, "ex.Sample#sum([I)I", 5000, in("[]"), in("[1,2,3]"), in("[2147483647,-2147483648,0]")));
      assertEquals(List.of(ok("[\"1\",\"-1\"]"), ok("[]")), run(r, "ex.Sample#widen([I)[J", 5000, in("[1,-1]"), in("[]")));
      assertEquals(List.of(ok("null")), run(r, "ex.Sample#nothingAtAll()[I", 5000, in()));
      assertEquals(List.of(ok("[true,false,true]"), ok("[]")), run(r, "ex.Sample#flags(I)[Z", 5000, in(3), in(0)));
      assertEquals(List.of(ok("[0,100,-56]")), run(r, "ex.Sample#bytes(I)[B", 5000, in(3)));
      assertEquals(List.of(ok("[65535,0]")), run(r, "ex.Sample#chars(I)[C", 5000, in(65535)));
      assertEquals(List.of(ok("[-32768,0]")), run(r, "ex.Sample#shorts(S)[S", 5000, in(-32768)));
      assertEquals(List.of(ok("[[],null,[0,0],null]")), run(r, "ex.Sample#grid(I)[[I", 5000, in(4)));
    }
  }

  @Test
  void aNullArrayArgumentReachesTheMethodAsNull() throws Exception {
    try (var r = new JvmRunner(null)) {
      assertEquals(List.of(threw("java.lang.NullPointerException"), ok(4)), run(r, "ex.Sample#sum([I)I", 5000, in("null"), in("[4]")));
      assertEquals(List.of(threw("java.lang.ArrayIndexOutOfBoundsException")), run(r, "ex.Sample#first([I)I", 5000, in("[]")));
    }
  }

  @Test
  void postHoldsTheWrittenParametersInParameterOrder() throws Exception {
    try (var r = new JvmRunner(null)) {
      assertEquals(List.of(okPost("null", "[7,7,7]"), okPost("null", "[]")), runWriting(r, "ex.Sample#fill([II)V", List.of(0), in("[1,2,3],7"), in("[],7")));
      // an unwritten array is not in post, the written one is, and a scalar never is
      assertEquals(List.of(okPost("null", "[9]")), runWriting(r, "ex.Sample#fill([II)V", List.of(0), in("[1],9")));
      assertEquals(List.of(okPost("null", "")), runWriting(r, "ex.Sample#fill([II)V", List.of(), in("[1],9")));
      assertEquals(List.of(okPost("null", "[1],[\"2\"]")), runWriting(r, "ex.Sample#both([I[J)V", List.of(0, 1), in("[0],[\"0\"]")));
      assertEquals(List.of(okPost("null", "[\"2\"]")), runWriting(r, "ex.Sample#both([I[J)V", List.of(1), in("[0],[\"0\"]")));
      assertEquals(List.of(okPost(3, "[[99],[1],null],[\"7\"]")), runWriting(r, "ex.Sample#rows([[I[J)I", List.of(0, 1), in("[[0],[1],null],[\"0\"]")));
      assertEquals(List.of(okPost(0, "[],[\"7\"]")), runWriting(r, "ex.Sample#rows([[I[J)I", List.of(0, 1), in("[],[\"0\"]")));
    }
  }

  @Test
  void aThrowHasNoPostEvenWhenTheMethodWroteFirst() throws Exception {
    try (var r = new JvmRunner(null)) {
      assertEquals(List.of(threw("java.lang.IllegalStateException")), runWriting(r, "ex.Sample#throwsAfterWriting([I)V", List.of(0), in("[0]")));
    }
  }

  @Test
  void everyArrayIsBuiltAfreshSoNoTwoArgumentsAreTheSameObject() throws Exception {
    try (var r = new JvmRunner(null)) {
      assertEquals(List.of(ok(0), ok(0)), run(r, "ex.Sample#same([I[I)I", 5000, in("[1],[1]"), in("[],[]")));
    }
  }

  @Test
  void aCallDoesNotChangeTheNextCallsInput() throws Exception {
    try (var r = new JvmRunner(null)) {
      var line = in("[1,2,3],5");
      assertEquals(List.of(okPost("null", "[5,5,5]"), okPost("null", "[5,5,5]")), runWriting(r, "ex.Sample#fill([II)V", List.of(0), line, line));
    }
  }

  @Test
  void writtenParametersMustBeArraysInAscendingOrderAndInRange() throws Exception {
    try (var r = new JvmRunner(null)) {
      var cp = classpath();
      for (var bad : List.of(List.of(1), List.of(2), List.of(-1), List.of(1, 0), List.of(0, 0))) {
        var e = assertThrows(JvmRunException.class, () -> r.run(cp, "ex.Sample#fill([II)V", bad, List.of(in("[1],2")), 1000), bad.toString());
        assertTrue(e.getMessage().contains("written parameters") || e.getMessage().contains("not an array"), e.getMessage());
      }
    }
  }

  @Test
  void theWrittenParametersAreAPartOfTheCacheKey() throws Exception {
    var cache = new MemoCache(tmp.resolve("cache2"));
    try (var r = new JvmRunner(cache)) {
      var cp = classpath();
      var line = List.of(in("[1,2],3"));
      var none = r.run(cp, "ex.Sample#fill([II)V", List.of(), line, 5000);
      assertFalse(none.cached());
      var written = r.run(cp, "ex.Sample#fill([II)V", List.of(0), line, 5000);
      assertFalse(written.cached());
      assertFalse(none.lines().equals(written.lines()));
      assertTrue(r.run(cp, "ex.Sample#fill([II)V", List.of(0), line, 5000).cached());
      assertTrue(r.run(cp, "ex.Sample#fill([II)V", List.of(), line, 5000).cached());
    }
  }

  @Test
  void aLineThatDoesNotFitAnArrayParameterIsAnErrorBeforeAnythingRuns() throws Exception {
    try (var r = new JvmRunner(null)) {
      var cp = classpath();
      assertEquals(ErrorCode.TYPE_MISMATCH, assertThrows(ValueFormatException.class, () -> r.run(cp, "ex.Sample#sum([I)I", List.of(in("1")), 1000)).code());
      assertEquals(ErrorCode.RANGE, assertThrows(ValueFormatException.class, () -> r.run(cp, "ex.Sample#addB(BB)B", List.of(in("128,0")), 1000)).code());
      assertEquals(ErrorCode.UNSUPPORTED_TYPE, assertThrows(ValueFormatException.class, () -> r.run(cp, "ex.Sample#sum([D)I", List.of(), 1000)).code());
    }
  }
}
