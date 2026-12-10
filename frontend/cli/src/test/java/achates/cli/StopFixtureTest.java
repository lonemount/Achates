package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import achates.fixture.*;
import achates.lift.*;
import achates.structure.StructureFailure;
import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** P1–P5 and P9: the approved stop judge, with real extraction and a throwable seam. */
@Tag("fast")
class StopFixtureTest {
  @TempDir Path tmp;
  private static final String HEADER = "// achates-fixture\n// source: jvm-spec\n// feature: Stop\n// compilers: assembler\n// milestone: M6\n// stop: spec.Bad CF2\n// entry: spec.Entry#f()I\n\n";
  private static final String ENTRY = ".class spec/Entry 49\n.method public static f ()I\niconst_1\nireturn\n.end\n";
  private static final String BAD = """
      .rawclass spec/Bad
      version 0 49
      pool
        n utf8 "spec/Bad"
        c class n
        o utf8 "java/lang/Object"
        s class o
        x utf8 "x"
        i utf8 "I"
        f utf8 "f"
        d utf8 "()I"
        code utf8 "Code"
        smt utf8 "StackMapTable"
        %s
      access 49
      this c
      super s
      %s
      method 9 f d
      attribute code { u2 1 u2 0 u4 2 bytes 04ac u2 0 attributes { %s } }
      .endclass
      """;
  private static String duplicate() { return BAD.formatted("", "field 9 x i\nfield 9 x i", ""); }
  private FixtureSet repo(String text) throws Exception {
    Files.writeString(tmp.resolve("STATUS.md"), "**Milestone:** M6\n");
    Files.writeString(Files.createDirectories(tmp.resolve("lean")).resolve("lean-toolchain"), "leanprover/lean4:v4.0.0\n");
    Files.writeString(Files.createDirectories(tmp.resolve("tests/fixtures/java/spec")).resolve("Stop.asm"), text);
    FixtureSet set = FixtureSet.load(tmp, List.of()); assertEquals(List.of(), set.errors());
    var built = FixtureBuild.build(set, 6, tmp.resolve("build/fixtures")); assertEquals(List.of(), built.errors());
    return set;
  }
  private GoldenIr.Outcome unit(boolean stop) throws Exception {
    FixtureSet set = repo(HEADER + ENTRY + duplicate());
    Fixture f = set.fixtures().getFirst();
    if (!stop) f = new Fixture(f.key(), f.file(), f.ext(), f.pkg(), f.primary(), new Header(f.header().parts()), List.of());
    return GoldenIr.Outcome.todo(f, "assembler", "tests/fixtures/" + f.key(), tmp.resolve("build/fixtures/assembler/java/spec/Stop"), List.of());
  }
  private static GoldenIr.Outcome throwsAt(GoldenIr.Outcome u, Throwable failure) {
    return GoldenIr.unit(u, () -> {
      if (failure instanceof LiftFailure e) throw e;
      if (failure instanceof StructureFailure e) throw e;
      if (failure instanceof EntryException e) throw e;
      if (failure instanceof IOException e) throw e;
      if (failure instanceof RuntimeException e) throw e;
      if (failure instanceof Error e) throw e;
      throw new AssertionError(failure);
    });
  }
  private static LiftFailure good(String subject) { return new LiftFailure(subject, "the class file cannot be read: CF2: duplicate\nfield"); }

  @Test void p1EachPassClauseIsNecessaryAndTheMessageIsOneString() throws Exception {
    var stop = unit(true);
    for (String subject : List.of("spec.Bad", "spec.Bad#f()I")) {
      if (subject.contains("#")) {
        Fixture f = stop.fixture();
        f = new Fixture(f.key(), f.file(), f.ext(), f.pkg(), f.primary(), new Header(f.header().parts(), f.header().stop(), List.of(subject)), List.of());
        stop = GoldenIr.Outcome.todo(f, "assembler", stop.shown(), stop.dir(), List.of());
      }
      assertTrue(throwsAt(stop, good(subject)).errors().isEmpty());
    }
    for (Throwable bad : List.of(good("other.Bad"), good("spec.Entry#f()I"), new StructureFailure("spec.Bad", "the class file cannot be read: CF2: duplicate"),
        new LiftFailure("spec.Bad", "the class file cannot be read: CF1: duplicate"), new LiftFailure("spec.Bad", "the class file cannot be read: CF2: "),
        new LiftFailure("spec.Bad", "other message"), new EntryException("absent"))) {
      var got = throwsAt(stop, bad); assertEquals("stop-mismatch", got.errors().getFirst().rule(), bad.toString());
      assertEquals("fail", PartFailures.status(got.errors().getFirst()));
      assertFalse(got.errors().getFirst().message().contains("\n"));
    }
    var internal = throwsAt(stop, LiftFailure.internal("spec.Bad", "the class file cannot be read: CF2: duplicate", new IllegalStateException("crash")));
    assertEquals("internal-failure", internal.errors().getFirst().rule());
    var stopUnit = stop;
    assertThrows(IllegalStateException.class, () -> throwsAt(stopUnit, new LiftFailure("spec.Bad", "the class file cannot be read: CF2: duplicate", new IOException("disk"))));
  }

  @Test void p2RealLifterSeesUnrelatedAndEntryClassesCutUtfAndAllMessageCharacters() throws Exception {
    for (String[] sample : List.of(new String[]{"CF2", duplicate()}, new String[]{"CF1", BAD.formatted("unused utf8 bytes c181", "", "")},
        new String[]{"CF1", BAD.formatted("unused utf8 bytes c2", "", "")},
        new String[]{"CF4", BAD.formatted("", "", "attribute smt { u2 0 }")},
        new String[]{"CF2", duplicate().replace("utf8 \"x\"", "utf8 \"x\\nline\"")})) {
      String header = HEADER.replace("CF2", sample[0]);
      for (boolean entryClass : List.of(false, true)) {
        String text = header + ENTRY + sample[1];
        if (entryClass) text = text.replace("entry: spec.Entry#f()I", "entry: spec.Bad#f()I");
        FixtureSet set = repo(text);
        var found = GoldenIr.extract(set, 6, tmp.resolve("build/fixtures"));
        assertEquals(List.of(), found.errors(), sample[0] + " " + entryClass);
        assertTrue(found.documents().isEmpty()); assertTrue(found.manifests().isEmpty()); assertTrue(found.lean().isEmpty());
        for (String changed : List.of(text.replace("stop: spec.Bad", "stop: spec.Entry"), text.replace("stop: spec.Bad " + sample[0], "stop: spec.Bad " + (sample[0].equals("CF2") ? "CF1" : "CF2")))) {
          var wrong = GoldenIr.extract(repo(changed), 6, tmp.resolve("build/fixtures"));
          assertEquals("stop-mismatch", wrong.errors().getFirst().rule());
        }
      }
    }
  }

  @Test void p3DocumentAndEntryExceptionAreMismatches() throws Exception {
    var set = repo(HEADER + ENTRY + BAD.formatted("", "", ""));
    assertEquals("stop-mismatch", GoldenIr.extract(set, 6, tmp.resolve("build/fixtures")).errors().getFirst().rule());
    assertEquals("stop-mismatch", throwsAt(unit(true), new EntryException("not found")).errors().getFirst().rule());
  }

  @Test void sf6NeverReadsOrWritesAnExtractionMemoEvenAfterEditingOnlyTheStopHeader() throws Exception {
    var store = new achates.verify.MemoCache(tmp.resolve("stop-cache"));
    var memo = new ExtractionMemo(store, "fixed-code", "fixed-jdk");
    for (String rule : List.of("CF2", "CF1", "CF2")) {
      var found = GoldenIr.extract(repo(HEADER.replace("CF2", rule) + ENTRY + duplicate()), 6,
          tmp.resolve("build/fixtures"), Rewrites.NONE, memo);
      assertEquals(rule.equals("CF2") ? 0 : 1, found.errors().size());
    }
    assertFalse(Files.exists(store.root()));
  }

  private static Object observed(GoldenIr.Outcome u, Throwable t) {
    try { return throwsAt(u, t).errors(); }
    catch (Throwable end) { return end.getClass().getName() + ": " + end.getMessage(); }
  }

  @Test void p4ProductionHasOneCatchBodyRatherThanACopiedStopClassifier() throws Exception {
    var classifiers = new java.util.HashSet<String>();
    var handlers = java.util.Collections.newSetFromMap(new java.util.IdentityHashMap<org.objectweb.asm.Label, Boolean>());
    try (var bytes = GoldenIr.class.getResourceAsStream("GoldenIr.class")) {
      new org.objectweb.asm.ClassReader(bytes).accept(new org.objectweb.asm.ClassVisitor(org.objectweb.asm.Opcodes.ASM9) {
        @Override public org.objectweb.asm.MethodVisitor visitMethod(int access, String name, String descriptor, String signature, String[] exceptions) {
          return new org.objectweb.asm.MethodVisitor(org.objectweb.asm.Opcodes.ASM9) {
            @Override public void visitMethodInsn(int opcode, String owner, String method, String desc, boolean itf) {
              if (owner.equals("achates/cli/PipelineFailures") && (method.equals("root") || method.equals("internal"))) classifiers.add(name);
            }
            @Override public void visitTryCatchBlock(org.objectweb.asm.Label start, org.objectweb.asm.Label end, org.objectweb.asm.Label handler, String type) {
              if (name.equals("unit")) handlers.add(handler);
            }
          };
        }
      }, org.objectweb.asm.ClassReader.SKIP_DEBUG | org.objectweb.asm.ClassReader.SKIP_FRAMES);
    }
    assertEquals(java.util.Set.of("unit"), classifiers, "the stop extraction must use the ordinary classifier body");
    assertEquals(4, handlers.size(), "one shared set of the ordinary unit's four catch branches");
  }
  @Test void p4AndP9NondecidedFailuresUseExactlyTheOrdinaryCatchBody() throws Exception {
    var stop = unit(true); var ordinary = unit(false);
    List<Throwable> failures = new ArrayList<>(List.of(LiftFailure.internal("spec.Bad", "tool", new IllegalStateException("crash")),
        StructureFailure.internal("spec.Bad", "tool", new IllegalStateException("crash")), new IllegalArgumentException("crash\nline"),
        new LiftFailure("spec.Bad", "decided", new IOException("disk")), new OutOfMemoryError("memory")));
    for (Throwable cause : List.of(new OutOfMemoryError("heap"), new StackOverflowError("stack"), new InternalError("internal"), new AssertionError("assert"),
        new IOException("disk"), new InterruptedException("interrupt"))) {
      failures.add(new LiftFailure("spec.Bad", "decided", new VerifyError("bad") {{ initCause(cause); }}));
    }
    VerifyError suppressed = new VerifyError("bad"); suppressed.addSuppressed(new OutOfMemoryError("heap"));
    failures.add(new LiftFailure("spec.Bad", "decided", suppressed));
    failures.add(new StructureFailure("spec.Bad", "decided", new VerifyError("bad")));
    failures.add(LiftFailure.internal("spec.Bad", "tool", new VerifyError("bad")));
    failures.add(new RuntimeException("wrapper", new VerifyError("bad")));
    for (Throwable failure : failures) assertEquals(observed(ordinary, failure), observed(stop, failure), failure.toString());
    for (Throwable linkage : List.of(new VerifyError("bad"), new ClassFormatError("bad"), new NoClassDefFoundError("bad"),
        new NoClassDefFoundError("missing") {{ initCause(new ClassNotFoundException("missing")); }},
        new NoClassDefFoundError("nested") {{ initCause(new IllegalStateException("middle", LiftFailure.internal("spec.Bad", "nested", new RuntimeException("inner")))); }},
        new ExceptionInInitializerError(new RuntimeException("initializer")),
        new IllegalAccessException("access") {{ initCause(new VerifyError("bad")); }})) {
      assertDoesNotThrow(() -> PipelineFailures.root(new LiftFailure("spec.Bad", "decided", linkage)));
    }
    for (Throwable leaf : List.of(LiftFailure.internal("spec.Bad", "nested", new IllegalStateException("inner")), new RuntimeException("inner"))) {
      for (boolean error : List.of(false, true)) {
        Throwable cause = error ? new NoClassDefFoundError("missing") {{ initCause(leaf); }} : leaf;
        LiftFailure decided = new LiftFailure("spec.Bad", "decided", cause);
        assertEquals("stop-mismatch", throwsAt(stop, decided).errors().getFirst().rule());
        if (error) {
          leaf.addSuppressed(new OutOfMemoryError("suppressed"));
          assertThrows(IllegalStateException.class, () -> throwsAt(stop, decided));
        }
      }
    }
  }

  private record Result(int exit, String out, String err) {}
  private Result run(String... args) {
    List<String> all = new ArrayList<>(List.of(args)); all.add("--root"); all.add(tmp.toString());
    var cli = Main.commandLine(); StringWriter out = new StringWriter(), err = new StringWriter();
    cli.setOut(new PrintWriter(out, true)); cli.setErr(new PrintWriter(err, true));
    return new Result(cli.execute(all.toArray(String[]::new)), out.toString(), err.toString());
  }
  @Test void p5EveryReaderSharesTheJudgmentAndWritesNoStopArtifacts() throws Exception {
    repo(HEADER + ENTRY + duplicate());
    for (boolean mismatch : List.of(false, true)) {
      repo(HEADER.replace("stop: spec.Bad CF2", "stop: spec.Bad " + (mismatch ? "CF1" : "CF2")) + ENTRY + duplicate());
      for (String command : List.of("golden", "ir", "lean", "dump")) {
        List<String> args = new ArrayList<>(List.of("fixtures", command));
        if (command.equals("golden")) args.add("--update");
        else { args.add("--out"); args.add(tmp.resolve("out-" + command).toString()); }
        if (command.equals("dump")) { args.add("--generated"); args.add("1"); }
        Result got = run(args.toArray(String[]::new));
        assertEquals(command.equals("dump") ? 0 : mismatch ? 1 : 0, got.exit(), command + got.out() + got.err());
        if (!mismatch && !command.equals("golden")) {
          Path output = tmp.resolve("out-" + command);
          if (Files.exists(output)) try (var files = Files.walk(output)) {
            // `fixtures lean` also writes the list of its packages (M6-flake9): a stop unit has none, so the list is empty and the only file
            assertEquals(command.equals("lean") ? List.of(GoldenIr.PACKAGES) : List.<String>of(),
                files.filter(Files::isRegularFile).filter(p -> !output.relativize(p).startsWith("gen")).map(p -> output.relativize(p).toString()).toList(), command);
            if (command.equals("lean")) assertEquals("", Files.readString(output.resolve(GoldenIr.PACKAGES)), command);
          }
        }
      }
      for (String command : List.of("diff", "evidence")) {
        Result got = command.equals("evidence") ? run(command, "--all", "--update", "--mutation-rows") : run(command, "--method", "all", "--generated", "0");
        assertEquals(mismatch ? 1 : 0, got.exit(), command + got.out() + got.err());
        if (!mismatch && command.equals("evidence")) {
          assertTrue(got.out().contains("0 fail, 1 stop(s),"), got.out());
          assertTrue(got.err().contains("mutation-unit\tevidence\tstop|assembler/java/spec/Stop\tpass\t"), got.err());
        }
      }
      Result list = run("fixtures", "list", "--json"); assertEquals(0, list.exit(), list.err());
      assertTrue(list.out().contains("\"stop\": \"spec.Bad"));
      assertFalse(Files.exists(tmp.resolve("tests/fixtures/expected")));
    }
    repo(HEADER + ENTRY + duplicate());
    for (String path : List.of("ir/assembler/java/spec/Stop.ir.json", "manifest/assembler/java/spec/Stop.manifest.json",
        "lean/assembler/java/spec/Stop/Funs.lean", "evidence/assembler/java/spec/Stop.evidence.json")) {
      Path stale = tmp.resolve("tests/fixtures/expected/" + path); Files.createDirectories(stale.getParent()); Files.writeString(stale, "stale");
      for (String command : List.of("golden", "evidence")) {
        Result got = command.equals("golden") ? run("fixtures", command, "--update") : run(command, "--all", "--update");
        assertEquals(1, got.exit(), got.out() + got.err()); assertTrue(got.err().contains("stale-stop-artifact")); assertEquals("stale", Files.readString(stale));
      }
      Files.delete(stale);
      if (path.startsWith("lean/")) Files.delete(stale.getParent());
    }
  }

  @Test void p9UnverifiableOrdinaryUnitIsDecidedThroughBothCliPaths() throws Exception {
    String text = HEADER.replace("// stop: spec.Bad CF2\n// entry: spec.Entry#f()I", "// verdict: ACCEPT\n// evidence: diff+monitor\n// method: f()I")
        + ENTRY + ".method public static g ()I\niconst_1\nareturn\n.end\n";
    repo(text);
    Result dump = run("fixtures", "dump", "--generated", "1", "--out", tmp.resolve("dump").toString()); assertEquals(0, dump.exit(), dump.err());
    String failure = Files.readString(tmp.resolve("dump/assembler/java/spec/Stop.error"));
    assertTrue(failure.contains("ir-extract-failed:"), failure);
    var cli = Main.commandLine(); StringWriter err = new StringWriter(); cli.setErr(new PrintWriter(err, true));
    int exit = cli.execute("extract", "--classpath", tmp.resolve("build/fixtures/assembler/java/spec/Stop").toString(), "--compiler", "assembler", "--closure", "--entry", "spec.Entry#f()I", "--out", tmp.resolve("extract.ir.json").toString());
    assertEquals(2, exit, err.toString()); assertTrue(err.toString().contains("does not verify on this JVM"), err.toString());
  }
}
