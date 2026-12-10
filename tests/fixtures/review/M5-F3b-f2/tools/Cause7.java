package achates.cli;

import achates.fixture.FixtureError;
import achates.ir.Ir;
import achates.ir.IrReader;
import achates.ir.IrValidator;
import achates.ir.IrWriter;
import achates.emit.EmitException;
import achates.lift.LiftFailure;
import achates.own.OwnException;
import achates.structure.StructureFailure;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * The CLI half of review/M5-F3b-f2 (a helper program, no marker): P2 (how a lift or structure failure ends a part) and P3 (IrRewrites
 * checks each candidate against the document as rewritten so far). In the CLI's package (GoldenIr.unit, GoldenIr.generated, Rewrites and
 * IrRewrites are package-private), compiled against the install's jars and run with {@code java -cp} (constant extraction refuses a
 * {@code -D} and the source launcher's {@code --add-modules}, L38.4).
 *   java -cp <drv>:<lib>/* achates.cli.Cause7 <scratch dir> <dump dir>
 * Prints {@code ok   ...} or {@code FAIL ...} per check, writes each P2 part's line where {@code fixtures dump} writes it
 * ({@code <dump>/javac/review/<Name>.error}, "rule: message"), for tools/Plant7.java to read with the runner, and exits 1 when one fails.
 *
 * <p>P2's new reading is withdrawn (decision "M5-F3b-f2, F1", item 1): a decided LiftFailure or StructureFailure is read as main reads
 * it, an ir-extract-failed part, F1, with or without a cause; wrapped Errors still end the command. Round 2 (decisions "M5-F3b-f3", item
 * 3, and "M5-F3b-f2, round 2"): the crash form of each of the four types (internal()) is an internal-failure part, read by its type alone,
 * never by its cause, frames or words. What stays pins the product's own reason-coded failures, F1: "No golden, fixture verdict, evidence result or reason code changes". The
 * lifter's class-file reader (docs/ir-spec.md 2.6, CF1 to CF4) is such a failure: CF3 makes a class file that breaks CF2 a failure of the
 * lifter with the class's name, "with no refusal reason invented", and ClassFiles.reader throws it as a LiftFailure whose cause is the
 * check's own IllegalArgumentException. M5-T6a's run recorded lift-cf2-name-only as caught by exactly that part line.
 */
public final class Cause7 {
    static int fails;

    static void check(String what, boolean ok, String detail) {
        System.out.println((ok ? "ok   " : "FAIL ") + what + (ok || detail.isEmpty() ? "" : ": " + detail));
        if (!ok) {
            fails++;
        }
    }

    public static void main(String[] args) throws Exception {
        Path scratch = Path.of(args[0]);
        Path dump = Path.of(args[1]);
        p2(scratch, dump);
        p3();
        launch(scratch);
        System.out.println(fails == 0 ? "Cause7: all checks pass" : "Cause7: " + fails + " check(s) fail");
        System.exit(fails == 0 ? 0 : 1);
    }

    // ---- P2

    /** A class whose bytes break CF2: {@code f(I)I} and two methods {@code m()V} (or two fields {@code x:J}), written by ASM, which checks nothing. */
    static byte[] cf2(String name, boolean fields) {
        ClassWriter w = new ClassWriter(0);
        w.visit(Opcodes.V21, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, "java/lang/Object", null);
        if (fields) {
            w.visitField(Opcodes.ACC_STATIC, "x", "J", null, null).visitEnd();
            w.visitField(Opcodes.ACC_STATIC, "x", "J", null, null).visitEnd();
        }
        MethodVisitor f = w.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "f", "(I)I", null, null);
        f.visitCode();
        f.visitVarInsn(Opcodes.ILOAD, 0);
        f.visitInsn(Opcodes.IRETURN);
        f.visitMaxs(1, 1);
        f.visitEnd();
        if (!fields) {
            for (int i = 0; i < 2; i++) {
                MethodVisitor m = w.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "m", "()V", null, null);
                m.visitCode();
                m.visitInsn(Opcodes.RETURN);
                m.visitMaxs(0, 0);
                m.visitEnd();
            }
        }
        w.visitEnd();
        return w.toByteArray();
    }

    /** The part line that GoldenIr.unit gives for {@code extraction}, written as {@code fixtures dump} writes a part's error. */
    static FixtureError part(Path dump, String stem, GoldenIr.UnitExtraction extraction) throws Exception {
        var unit = GoldenIr.Outcome.todo(null, "javac", "tests/fixtures/review/x/" + stem + ".java", null, List.of());
        var out = GoldenIr.unit(unit, extraction);
        FixtureError e = out.errors().isEmpty() ? null : out.errors().getFirst();
        Path file = dump.resolve("javac/review/" + stem + ".error");
        Files.createDirectories(file.getParent());
        Files.writeString(file, e == null ? "" : e.rule() + ": " + e.message() + "\n");
        return e;
    }

    static void p2(Path scratch, Path dump) throws Exception {
        // 1. CF2 through the lifter's reader, in the order `achates diff` and `fixtures dump` extract (GoldenIr.generated inside GoldenIr.unit)
        for (boolean fields : List.of(false, true)) {
            String name = fields ? "Cf2Field" : "Cf2Method";
            Path dir = scratch.resolve(name);
            Files.createDirectories(dir.resolve("review"));
            Files.write(dir.resolve("review/" + name + ".class"), cf2("review/" + name, fields));
            String what = fields ? "field x:J" : "method m:()V";
            FixtureError e = part(dump, name, () -> {
                GoldenIr.generated(null, Rewrites.NONE, "javac", List.of(dir), null, List.of("review." + name + "#f(I)I"));
                throw new IllegalStateException("the lifter read a class that breaks CF2");
            });
            String shown = e == null ? "no error" : e.rule() + ": " + e.message();
            check("P2: a class that breaks CF2 (duplicate " + what + ") ends its part as a reason-coded failure of the lifter, F1, with CF2 in its words",
                    e != null && e.rule().equals("ir-extract-failed") && e.message().contains("CF2: duplicate " + what), shown);
        }

        // 2. round 2 (plan/M5-tasks.md, M5-F3b-f2, "Amended at M5-F3b-f3", 1r-c): the wrapper-form checks of step 1r-a come back in the
        // crash form. The CLI reads internal() alone: the crash form of each of the four types is an internal-failure part with the
        // failure's own words, whatever its root and wherever the root's frame is (another trusted component's included); never the root.
        crashes(dump);
        // 2b. a decided failure with a cause stays F1 (decision "M5-F3b-f2, F1", item 1; "M5-F3b-f3", item 3): the cause is never read
        decided(dump);
        // 3. a reason-coded failure with no cause keeps its form
        FixtureError reason = part(dump, "Reason", () -> {
            throw new LiftFailure("review.Reason#f(I)I", "the lifted document is invalid (a bug of the lifter): V-IDX-1");
        });
        check("P2: a reason-coded lift failure without a cause stays ir-extract-failed with its words",
                reason != null && reason.rule().equals("ir-extract-failed") && reason.message().equals("javac: review.Reason#f(I)I: the lifted document is invalid (a bug of the lifter): V-IDX-1"),
                reason == null ? "no error" : reason.rule() + ": " + reason.message());

        // 4. machine failures still end the command, wrapped or not, decided form or crash form (PipelineFailures' fatal rule stays)
        for (boolean crashForm : List.of(false, true)) {
            for (Throwable fatal : List.of(new OutOfMemoryError("planted"), new StackOverflowError("planted"))) {
                boolean ended;
                try {
                    part(dump, "Fatal", () -> {
                        throw crashForm ? LiftFailure.internal("review.Fatal#f(I)I", "internal error: " + fatal, fatal)
                                : new LiftFailure("review.Fatal#f(I)I", "internal error: " + fatal, fatal);
                    });
                    ended = false;
                } catch (RuntimeException | Error e) {
                    ended = true;
                }
                check("P2: a wrapped " + fatal.getClass().getSimpleName() + (crashForm ? " in the crash form" : "") + " still ends the command (F4, never a part)",
                        ended, "the unit ended as a part");
            }
        }
    }

    static Throwable at(Throwable t, String cls, String method) {
        t.setStackTrace(new StackTraceElement[] {new StackTraceElement(cls, method, cls.substring(cls.lastIndexOf('.') + 1) + ".java", 1),
            new StackTraceElement("achates.lift.Lifter", "lift", "Lifter.java", 2)});
        return t;
    }

    /** One part per crash form; the stem names it for tools/Plant7.java. The words are the failure's message, never its root. */
    static void crashes(Path dump) throws Exception {
        record Crash(String stem, String what, String message, GoldenIr.UnitExtraction thrower) {}
        Throwable lift = at(new IllegalStateException("planted"), "achates.lift.Translator", "translate");
        Throwable liftOther = at(new IllegalStateException("planted"), "achates.emit.Flow", "refuseFrozenWrite");
        Throwable arm = at(new IllegalArgumentException("arm"), "achates.structure.Regions", "arm");
        Throwable armOther = at(new IllegalArgumentException("arm"), "achates.own.OwnChecker", "check");
        // the real lift-cf2-name-only path on today's trees (docs/notes/m5-f3b-f2-round2.md, section 1): L15's TOOL, whose chain holds
        // CF2's decided failure of java/lang/Object under the scratch loader's IllegalStateException
        Throwable link = new IllegalStateException("the reader failed during a link",
                new LiftFailure("java/lang/Object", "the class file cannot be read: CF2: duplicate method wait:()V", new IllegalArgumentException("CF2: duplicate method wait:()V")));
        Throwable own = at(new IllegalStateException("missing allocation"), "achates.own.Heap", "<init>");
        Throwable emit = at(new IllegalStateException("guard"), "achates.emit.Flow", "refuseFrozenWrite");
        for (Crash c : List.of(
                new Crash("LiftCrash", "the lifter's wrapper, root in the lifter", "review.LiftCrash#f(I)I: internal error: " + lift,
                        () -> { throw LiftFailure.internal("review.LiftCrash#f(I)I", "internal error: " + lift, lift); }),
                new Crash("LiftCrashOther", "the lifter's wrapper, root's frame in the emitter", "review.LiftCrashOther#f(I)I: internal error: " + liftOther,
                        () -> { throw LiftFailure.internal("review.LiftCrashOther#f(I)I", "internal error: " + liftOther, liftOther); }),
                new Crash("StructureCrash", "the structurer's wrapper, root (the last cause) in the structurer", "review.StructureCrash#f(I)I: internal error: " + new RuntimeException(arm),
                        () -> { throw StructureFailure.internal("review.StructureCrash#f(I)I", "internal error: " + new RuntimeException(arm), new RuntimeException(arm)); }),
                new Crash("StructureCrashOther", "the structurer's wrapper, root's frame in the checker", "review.StructureCrashOther#f(I)I: internal error: " + armOther,
                        () -> { throw StructureFailure.internal("review.StructureCrashOther#f(I)I", "internal error: " + armOther, armOther); }),
                new Crash("LinkTool", "L15's TOOL over CF2's decided failure (lift-cf2-name-only's path), no \"internal error\" in its words",
                        "spec.ArrStoreNarrow#boolStore(I)I: the JVM's check class failed for another reason than the verifier: " + link,
                        () -> { throw LiftFailure.internal("spec.ArrStoreNarrow#boolStore(I)I", "the JVM's check class failed for another reason than the verifier: " + link, link); }),
                new Crash("OwnCrash", "the checker's crash form", "internal: " + own,
                        () -> { throw OwnException.internal("internal: " + own, own); }),
                new Crash("EmitCrash", "the emitter's crash form", "internal: " + emit,
                        () -> { throw EmitException.internal("internal: " + emit, emit); }))) {
            FixtureError e = part(dump, c.stem(), c.thrower());
            check("crash form (" + c.what() + "): an internal-failure part with the failure's own words, never its root",
                    e != null && e.rule().equals("internal-failure") && e.message().equals("javac: " + c.message()),
                    e == null ? "no error" : e.rule() + ": " + e.message());
        }
    }

    /** Decided failures that carry a cause: the reason-coded kind, F1, whatever the cause and its frame. */
    static void decided(Path dump) throws Exception {
        Throwable verify = at(new IllegalStateException("stack underflow"), "achates.lift.TypeAnalysis", "analyze");
        Throwable io = new java.io.UncheckedIOException(new java.io.IOException("planted"));
        Throwable arm = at(new IllegalArgumentException("arm"), "achates.structure.Regions", "arm");
        FixtureError lift = part(dump, "DecidedLift", () -> {
            throw new LiftFailure("review.DecidedLift#f(I)I", "the method does not verify: " + verify, verify);
        });
        check("a decided lift failure with a cause whose frame is in the lifter (TypeAnalysis' form) stays ir-extract-failed with its words",
                lift != null && lift.rule().equals("ir-extract-failed") && lift.message().equals("javac: review.DecidedLift#f(I)I: the method does not verify: " + verify),
                lift == null ? "no error" : lift.rule() + ": " + lift.message());
        FixtureError structure = part(dump, "DecidedStructure", () -> {
            throw new StructureFailure("review.DecidedStructure#f(I)I", "irreducible: " + arm, arm);
        });
        check("a decided structure failure with a cause stays ir-extract-failed with its words",
                structure != null && structure.rule().equals("ir-extract-failed") && structure.message().equals("javac: review.DecidedStructure#f(I)I: irreducible: " + arm),
                structure == null ? "no error" : structure.rule() + ": " + structure.message());
        boolean ended;
        try {
            part(dump, "DecidedIo", () -> {
                throw new LiftFailure("review.DecidedIo#f(I)I", "the class path cannot be read: " + io, io);
            });
            ended = false;
        } catch (RuntimeException | Error e) {
            ended = true;
        }
        check("a decided lift failure whose cause is an UncheckedIOException still ends the command (the machine's failure, as on main)", ended, "the unit ended as a part");
    }

    // ---- the runner's launch, as main's runner has it today (M5-mutdeep-f6, merged after this branch's base ef648c1a)

    /**
     * Main's RunCatalog.execute begins with checkLauncherClassPath: the source launcher's class path is one empty directory, "never the
     * checkout or CLASSPATH", for every launch, the self-test's included; MutateCommand makes that directory. The branch's self-test loading
     * fix gives the self-test's launcher the caller's product class path instead, so the two cannot both stand once main is merged.
     */
    static void launch(Path scratch) throws Exception {
        Path repo = scratch.resolve("repo");
        Files.createDirectories(repo.resolve("mutation"));
        for (boolean selfTest : List.of(true, false)) {
            Path empty = Files.createTempDirectory(scratch, "launch-");
            MutateCommand command = new MutateCommand();
            new picocli.CommandLine(command);
            command.targets = "all";
            command.tier = "quick";
            command.jobs = 1;
            command.selfTest = selfTest;
            try {   // main's MutateCommand has no --check-planting yet; its launch is the same for every option
                MutateCommand.class.getDeclaredField("checkPlanting").setBoolean(command, !selfTest);
            } catch (NoSuchFieldException absent) {
                // the launch is judged as it is
            }
            List<?> args = null;
            for (var m : MutateCommand.class.getDeclaredMethods()) {
                if (!m.getName().equals("arguments")) continue;
                m.setAccessible(true);
                args = (List<?>) (m.getParameterCount() == 1 ? m.invoke(command, repo) : m.invoke(command, repo, empty));
            }
            int at = args == null ? -1 : args.indexOf("--class-path");
            String cp = at < 0 || at + 1 >= args.size() ? null : args.get(at + 1).toString();
            boolean one = cp != null && !cp.contains(java.io.File.pathSeparator) && Files.isDirectory(Path.of(cp));
            boolean empty1 = false;
            if (one) {
                try (var entries = Files.list(Path.of(cp))) {
                    empty1 = entries.findAny().isEmpty();
                }
            }
            check("agrees with main's runner (M5-mutdeep-f6): the " + (selfTest ? "self-test's" : "--check-planting") + " launch names one empty directory as its class path",
                    one && empty1, cp == null ? "no --class-path: " + args : "--class-path " + (cp.length() > 160 ? cp.substring(0, 160) + "..." : cp));
        }
    }

    // ---- P3

    static final String SCALAR = "{\"class\":\"p.Tables\",\"name\":\"T\",\"type\":\"I\",\"value\":\"7\"}";
    static final String READ_T = "{\"k\":\"assign\",\"local\":\"r\",\"value\":{\"k\":\"load\",\"place\":{\"k\":\"static\",\"class\":\"p.Tables\",\"name\":\"T\",\"type\":\"I\"}}}";
    static final String THROW = "{\"k\":\"throw\",\"class\":\"p.Plain\"}";

    /** {@code p.A#<name>(I)I}: r = 0, then one {@code if (n > k) r = k+1 else <arm>} per arm, then return r. */
    static String method(String name, String... elses) {
        StringBuilder body = new StringBuilder("{\"k\":\"assign\",\"local\":\"r\",\"value\":{\"k\":\"const\",\"type\":\"I\",\"value\":\"0\"}}");
        for (int k = 0; k < elses.length; k++) {
            body.append(",{\"k\":\"if\",\"cond\":{\"k\":\"cmp\",\"op\":\"icmpgt\",\"left\":{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"n\"}},"
                    + "\"right\":{\"k\":\"const\",\"type\":\"I\",\"value\":\"" + k + "\"}},\"then\":[{\"k\":\"assign\",\"local\":\"r\",\"value\":{\"k\":\"const\","
                    + "\"type\":\"I\",\"value\":\"" + (k + 1) + "\"}}],\"else\":[" + elses[k] + "]}");
        }
        body.append(",{\"k\":\"return\",\"value\":{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"r\"}}}");
        return "{\"id\":\"p.A#" + name + "(I)I\",\"compiler\":\"javac\",\"params\":[{\"name\":\"n\",\"type\":\"I\",\"nullable\":false,\"unsigned\":false}],"
                + "\"ret\":{\"type\":\"I\",\"nullable\":false,\"unsigned\":false},\"locals\":[{\"name\":\"r\",\"type\":\"I\"}],\"body\":[" + body + "]}";
    }

    static void p3case(String label, String methods, String tail, int places, int skipped) {
        String json = "{\"schema\":\"achates-ir/0.1\",\"methods\":[" + methods + "]" + tail + "}";
        try {
            Ir.Document before = IrReader.read(json.getBytes(StandardCharsets.UTF_8));
            List<?> beforeErrors = IrValidator.validate(IrWriter.write(before));
            IrRewrites.Applied after = IrRewrites.apply(before, "drop-else");
            List<?> afterErrors = IrValidator.validate(IrWriter.write(after.document()));
            boolean same = after.document().constants().equals(before.constants()) && after.document().classes().equals(before.classes());
            check("P3: drop-else on " + label + ": the input is valid, the output is valid with its classes and constants, " + places + " place(s) and "
                    + skipped + " skipped", beforeErrors.isEmpty() && afterErrors.isEmpty() && same && after.places() == places && after.skipped() == skipped,
                    "input " + beforeErrors + ", output " + afterErrors + ", classes and constants kept " + same + ", places " + after.places() + ", skipped " + after.skipped());
        } catch (Exception e) {
            check("P3: drop-else on " + label, false, e.toString());
        }
    }

    static void p3() {
        String consts = ",\"constants\":[" + SCALAR + "]";
        // V-CLS-2: p.Plain has a record only while a throw names it
        p3case("f, g whose only use of a class record is a throw in each else (V-CLS-2)", method("f", THROW) + "," + method("g", THROW),
                ",\"classes\":[{\"name\":\"p.Plain\",\"kind\":\"class\",\"super\":\"java.lang.RuntimeException\",\"fields\":[]}]", 1, 1);
        // V-CST-1 over three methods: the last reader stays
        p3case("f, g, h each reading the constant only in its else (V-CST-1)", method("f", READ_T) + "," + method("g", READ_T) + "," + method("h", READ_T), consts, 2, 1);
        // all places of f first (g still reads T), then g's one place is no longer valid
        p3case("f with two elses reading the constant, then g with one", method("f", READ_T, READ_T) + "," + method("g", READ_T), consts, 2, 1);
        // the order reversed (ids ascend, V-DOC-2): a's place, then b's places one at a time (the second leaves T unread)
        p3case("a with one else reading the constant, then b with two", method("a", READ_T) + "," + method("b", READ_T, READ_T), consts, 2, 1);
    }
}
