package achates.lift;

import static org.objectweb.asm.Opcodes.*;

import achates.ir.Ir;
import achates.ir.IrError;
import java.net.URL;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.CodeSource;
import java.security.ProtectionDomain;
import java.security.cert.Certificate;
import java.util.ArrayList;
import java.util.Collections;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.concurrent.CountDownLatch;
import java.util.function.Consumer;
import org.objectweb.asm.Attribute;
import org.objectweb.asm.ByteVector;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.analysis.AnalyzerException;
import org.objectweb.asm.tree.analysis.BasicValue;
import org.objectweb.asm.tree.analysis.Frame;
import review.Hooks;

/**
 * The lifter's sites of class K (census L1 to L21) and the three value sites (V1 to V3), each read both ways where an input or a
 * hook reaches it: a decided failure must say internal() == false and keep its object, a crash internal() == true with the
 * throwable as its cause, and a value site must never give its old value for a throwable. Each check returns one line,
 * "ok   <observation>" or "FAIL <observation>"; the observation (the failure's type, internal(), message and cause chain, or the
 * value) is pinned in expected/checks.txt. Crashes are injected at the entry of a callee by {@link Hooks} (review.Child puts the
 * hook there; the product's code is otherwise the install's), or come from real inputs (ASM's own exceptions, the JDK's answers).
 */
public final class ReviewF3 {
    private ReviewF3() {}

    static Path tmp;
    static Path lib;

    /** The Judge's settings: a scratch directory and the install's lib directory (the JVM takes no -D: G0, L38.4). */
    public static void setup(Path scratch, Path libDir) { tmp = scratch; lib = libDir; }

    static final String ID = "p.T#f()I";

    // ---- the checks ----------------------------------------------------------------------------------------------------------

    public static List<String> checks() {
        return List.of(
                "L1.cf2", "L1.asm", "L1.check-crash",
                "L2.asm", "L2.cf2",
                "L3.lnt", "L3.crash",
                "L4.decided", "L4.crash",
                "L5.decided", "L5.crash",
                "L6.decided", "L6.crash",
                "L7.decided", "L7.crash",
                "L8.decided", "L8.crash",
                "L9.decided", "L9.crash",
                "L10.decided", "L10.dup", "L10.crash", "L10.bounds", "L10.world-decided", "L10.world-internal",
                "L11.crash", "L11.worker-crash", "L11.measured", "L11.define-linkage", "L11.define-crash",
                "L12.interrupt", "L12.vm",
                "L13.clinit-runtime", "L13.clinit-error", "L13.verify", "L13.getter", "L13.walk", "L13.bookkeeping", "F1.java-package",
                "L13.value", "L13.define-name", "L13.define-format", "L13.getter-instance", "L13.getter-type",
                "L13.loader-crash", "L13.name-crash", "L13.type-crash", "L13.list-crash", "L13.clinit-vm", "F1.java", "F1.javax",
                "L14.vm", "L14.decided", "L14.choice",
                "L15.linked", "L15.not-linked", "L15.tool", "L15.java-package", "L15.java-super",
                "L16.premise", "L16.crash",
                "L17.crash",
                "L18.cf2", "L18.asm", "L18.crash", "L18.cp4", "L18.p2k",
                "L19.decided", "L19.internal", "L19.crash",
                "L20.decided", "L20.internal",
                "L21.decided", "L21.internal",
                "V1.rows", "V1.crash",
                "V2.write", "V2.linked", "V2.linked-crash", "V2.refused-crash", "V2.not-linked-crash", "V2.not-verified",
                "V3.found", "V3.no-unit", "V3.no-source", "V3.no-location", "V3.not-a-file", "V3.directory", "V3.missing", "V3.linkage",
                "V3.runtime");
    }

    /** The checks that read G0's decided problem: run in a JVM with an argument outside L38.4's list (Judge --g0). */
    public static List<String> g0Checks() { return List.of("G0.problem", "G0.link", "G0.constants"); }

    public static String run(String check) throws Throwable {
        Hooks.reset();
        return switch (check) {
            // L1 ClassFiles.reader: the CF checks (Malformed) decide; ASM's reader and any other crash is internal
            case "L1.cf2" -> decided(thrown(() -> ClassFiles.reader("p.T", duplicateField("p/T"))), null);
            case "L1.asm" -> crash(thrown(() -> ClassFiles.reader("p.T", version(simple("p/T"), 0x7fff))), null);
            case "L1.check-crash" -> hooked("achates/lift/ClassFiles$Checks.check", ise(), t -> crash(thrown(() -> ClassFiles.reader("p.T", simple("p/T"))), t));
            // L2 ClassFiles.parse: ASM's accept after the CF walk is internal; the reader's decided failure passes
            // (ASM's index exception is the JVM's implicit one: once the JIT has compiled ASM's reader, HotSpot may throw its
            // preallocated instance, whose message is null; the line reads the message as "<ASM's index exception>")
            case "L2.asm" -> crash(thrown(() -> ClassFiles.parse("p.T", badAnnotation("p/T"))), null)
                    .replaceAll("cannot be read: (null|Index [0-9]+ out of bounds for length [0-9]+)\"", "cannot be read: <ASM's index exception>\"");
            case "L2.cf2" -> decided(thrown(() -> ClassFiles.parse("p.T", duplicateField("p/T"))), null);
            // L3 Code.read: the explicit bounds decide; another IndexOutOfBoundsException is internal
            case "L3.lnt" -> {
                byte[] b = withLineTable("p/T", new byte[] {0, (byte) 0xff});
                MethodNode mn = method(ClassFiles.parse("p.T", simple("p/T")), "f");
                yield decided(thrown(() -> Code.read(ID, b, mn)), null);
            }
            case "L3.crash" -> {
                byte[] b = simple("p/T");
                MethodNode mn = method(ClassFiles.parse("p.T", b), "f");
                yield hooked("achates/lift/Code.readChecked", new IndexOutOfBoundsException("planted at Code.readChecked"),
                        t -> crash(thrown(() -> Code.read(ID, b, mn)), t));
            }
            // L4 the wrapper of steps 1 and 2: a component's check passes decided, a crash is internal
            case "L4.decided" -> decided(thrown(() -> blocks(Map.of("p.T", midLine("p/T")), ID)), null);
            case "L4.crash" -> hooked("achates/lift/Calls.sites", ise(), t -> crash(thrown(() -> blocks(Map.of("p.T", simple("p/T")), ID)), t));
            // L5 the wrapper of step 3: L12's answer (the class does not verify) passes decided, a crash is internal
            case "L5.decided" -> decided(thrown(() -> blocks(Map.of("p.T", withBadMethod("p/T")), ID)), null);
            case "L5.crash" -> hooked("achates/lift/Translator.translateBlocks", ise(), t -> crash(thrown(() -> blocks(Map.of("p.T", simple("p/T")), ID)), t));
            // L6 M1's wrapper
            case "L6.decided" -> decided(thrown(() -> Lifter.lift(ClassPath.ofClasses(Map.of("p.T", withBadMethod("p/T"))), List.of(ID), Ir.Compiler.assembler)), null);
            case "L6.crash" -> hooked("achates/lift/Translator.lift", ise(), t -> crash(thrown(() -> Lifter.lift(ClassPath.ofClasses(Map.of("p.T", simple("p/T"))), List.of(ID), Ir.Compiler.assembler)), t));
            // L7 validate: returned errors decide, a throwing writer or validator is internal
            case "L7.decided" -> decided(thrown(() -> Lifter.validate(doc(ID), d -> List.of(new IrError("V-TYPE-1", ID, "/methods/0", "planted")))), null);
            case "L7.crash" -> {
                RuntimeException e = ise();
                yield crash(thrown(() -> Lifter.validate(doc(ID), d -> { throw e; })), e);
            }
            // L8 culprit: a solo check that throws makes the whole document's failure internal; a returned one decides it
            case "L8.decided" -> decided(thrown(() -> Lifter.validate(doc("p.T#a()I", "p.T#b()I"), d -> d.methods().size() > 1 || d.methods().get(0).id().equals("p.T#b()I")
                    ? List.of(new IrError("V-SYN-1", "-", "", "planted")) : List.of())), null);
            case "L8.crash" -> {
                RuntimeException e = ise();
                yield crash(thrown(() -> Lifter.validate(doc("p.T#a()I", "p.T#b()I"), d -> {
                    if (d.methods().size() == 1) { throw e; }
                    return List.of(new IrError("V-SYN-1", "-", "", "planted"));
                })), e);
            }
            // L9 TypeRows: the analysis's own check (an AnalyzerException) decides, a crash of the last instruction's execute is internal
            case "L9.decided" -> typeRows(new AnalyzerException(null, "planted check at the end of a block"), false);
            case "L9.crash" -> typeRows(ise(), true);
            // L10 TypeAnalysis.analyze: only a chain of AnalyzerExceptions decides; ASM's own bounds exception and every crash are internal;
            // the world's failure keeps its object
            case "L10.decided" -> hooked("achates/lift/TypeAnalysis$Verifier.unaryOperation", new AnalyzerException(null, "planted check"),
                    t -> decided(thrown(() -> analyze(branchy("p/T"), World.m3())), null));
            case "L10.dup" -> decided(thrown(() -> analyze(badDup("p/T"), World.m3())), null);
            case "L10.crash" -> hooked("achates/lift/TypeAnalysis$Verifier.unaryOperation", ise(), t -> crash(thrown(() -> analyze(branchy("p/T"), World.m3())), t));
            case "L10.bounds" -> crash(thrown(() -> analyze(noStack("p/T"), World.m3())), null);
            case "L10.world-decided" -> world(new LiftFailure("p.Q", "planted decided world failure"));
            case "L10.world-internal" -> world(LiftFailure.internal("p.Q", "planted internal world failure", ise()));
            // L11 the constants' measurements: a caught throwable is internal (G0's decided problem: --g0)
            case "L11.crash" -> hooked("achates/lift/ConstantExtraction.maximumFrame", ise(), t -> crash(thrown(() -> ConstantExtraction.requireMeasurements(ID)), t));
            case "L11.worker-crash" -> hooked("achates/lift/ConstantExtraction$OnlyD.<init>", ise(), t -> crash(thrown(() -> ConstantExtraction.requireMeasurements(ID)), t));
            // Round 2 (decision "M5-F3b-f3, round 1's F1"): L11 uses D's new loader the same way, define() and then forName; its
            // named answers stay (the JVM's LinkageError defining or linking MaximumFrame is decided, any other end internal)
            case "L11.measured" -> {
                Throwable t = thrown(() -> ConstantExtraction.requireMeasurements(ID));
                yield line(t == null, "requireMeasurements: " + obs(t));
            }
            case "L11.define-linkage" -> hooked("achates/lift/ConstantExtraction$OnlyD.define", new ClassFormatError("planted at OnlyD.define"),
                    t -> decided(thrown(() -> ConstantExtraction.requireMeasurements(ID)), null));
            case "L11.define-crash" -> hooked("achates/lift/ConstantExtraction$OnlyD.define", ise(),
                    t -> crash(thrown(() -> ConstantExtraction.requireMeasurements(ID)), t));
            // L12 the worker's wait: interruption and a VM error anywhere in the chain are internal
            case "L12.interrupt" -> interrupted();
            case "L12.vm" -> {
                StackOverflowError vm = new StackOverflowError("planted VM error");
                Throwable wrapped = new ExceptionInInitializerError(vm);
                LinkageError suppressing = new LinkageError("planted linkage error");
                suppressing.addSuppressed(vm);
                String a = crash(thrown(() -> ConstantExtraction.vmFailure(ID, wrapped)), vm);
                String b = crash(thrown(() -> ConstantExtraction.vmFailure(ID, suppressing)), vm);
                yield join(a, b);
            }
            // L13 D's extraction: the JVM's and the JDK's answers to define, link, initialize and read D refuse with
            // CLINIT_SIDE_EFFECT (L38.4); the tool's walk and the worker's bookkeeping are internal
            case "L13.clinit-runtime" -> refusal(() -> read("p/D", holder("p/D", "java/lang/RuntimeException", false), "F"));
            case "L13.clinit-error" -> refusal(() -> read("p/D", holder("p/D", "java/lang/Error", false), "F"));
            case "L13.verify" -> refusal(() -> read("p/D", holder("p/D", null, true), "F"));
            case "L13.getter" -> refusal(() -> read("p/D", holder("p/D", null, false), "MISSING"));
            case "L13.walk" -> {
                RuntimeException e = ise();
                Ir.FieldKey key = new Ir.FieldKey("p.D", "F", Ir.Type.I);
                yield crash(thrown(() -> ConstantExtraction.read(ID, "p.D", holder("p/D", null, false), List.of(key), v -> { throw e; })), e);
            }
            case "L13.bookkeeping" -> {
                RuntimeException e = ise();
                Ir.FieldKey key = new Ir.FieldKey("p.D", "F", Ir.Type.I);
                List<Ir.FieldKey> keys = new java.util.AbstractList<>() {
                    private boolean first = true;
                    @Override public Ir.FieldKey get(int i) { return key; }
                    @Override public int size() { return 1; }
                    @Override public java.util.Iterator<Ir.FieldKey> iterator() {
                        if (first) { first = false; throw e; }
                        return super.iterator();
                    }
                };
                yield crash(thrown(() -> ConstantExtraction.read(ID, "p.D", holder("p/D", null, false), keys)), e);
            }
            // Finding F1 (docs/reviews/M5-F3b-f3.md): D in a package whose name begins "java." cannot be defined by D's own loader, and the
            // JDK says so with a SecurityException ("Prohibited package name", ClassLoader.defineClass): the JDK's answer that defining D
            // failed, which L38.4 makes CLINIT_SIDE_EFFECT (main's outcome); round 1's branch made it a tool failure, round 1's repair
            // (L13 by where) refuses it. F1a and L13k plant it again.
            case "F1.java-package" -> refusal(() -> read("java/review/D", holder("java/review/D", null, false), "F"));
            // Round 2: L13 by where (decision "M5-F3b-f3, round 1's F1"). Every throwable that leaves one of the five calls on D
            // (loader.define(), Class.forName, privateLookupIn, findStaticGetter, getter.invoke()) is L38.4's answer, whatever its
            // type; every throwable of the tool's code around them (the loader's construction, the key's name, the getter's type, the
            // list, the walk) is the crash form. F1's neighbours: a D in the package java is refused the same way; one in javax.* is read.
            case "L13.value" -> values(() -> read("p/D", holder("p/D", null, false), "F"));
            case "L13.define-name" -> refusal(() -> read("p/E", holder("p/D", null, false), "F"));
            case "L13.define-format" -> refusal(() -> read("p/D", java.util.Arrays.copyOf(holder("p/D", null, false), 40), "F"));
            case "L13.getter-instance" -> refusal(() -> read("p/D", instanceHolder("p/D"), "G"));
            case "L13.getter-type" -> refusal(() -> ConstantExtraction.read(ID, "p.D", holder("p/D", null, false), List.of(new Ir.FieldKey("p.D", "F", Ir.Type.J))));
            case "L13.loader-crash" -> measuredFirst("achates/lift/ConstantExtraction$OnlyD.<init>");
            case "L13.name-crash" -> measuredFirst("achates/ir/Ir$FieldKey.name");
            case "L13.type-crash" -> measuredFirst("achates/ir/Ir$Prim.descriptor");
            case "L13.list-crash" -> measuredFirst("achates/lift/ConstantValues$Value.<init>");
            // a VM error is the crash form first, even as forName's answer: D's initializer throws a StackOverflowError (bare: JVMS 5.5)
            case "L13.clinit-vm" -> crash(thrown(() -> read("p/D", holder("p/D", "java/lang/StackOverflowError", false), "F")), null);
            case "F1.java" -> refusal(() -> read("java/D", holder("java/D", null, false), "F"));
            case "F1.javax" -> values(() -> read("javax/review/D", holder("javax/review/D", null, false), "F"));
            // L14 the verification closure: a VM error is internal; a decided failure passes; version 50 refuses
            case "L14.vm" -> {
                ClassNode cn = ClassFiles.parse("p.T", simple("p/T"));
                yield hooked("achates/lift/JvmVerifier.verifierChoice", new StackOverflowError("planted at verifierChoice"),
                        t -> crash(thrown(() -> Refusal.classReason(cn, method(cn, "f"), List.of(), verifier(Map.of("p.T", simple("p/T"))))), t));
            }
            case "L14.decided" -> {
                ClassNode cn = ClassFiles.parse("p.T", simple("p/T"));
                LiftFailure f = new LiftFailure("p.T", "planted decided closure failure");
                Hooks.arm("achates/lift/JvmVerifier.verifierChoice", f);
                Throwable t = thrown(() -> Refusal.classReason(cn, method(cn, "f"), List.of(), verifier(Map.of("p.T", simple("p/T")))));
                yield line(t == f && !f.internal(), "the same decided object: " + obs(t));
            }
            case "L14.choice" -> {
                byte[] b = version(simple("p/T"), 50);
                ClassNode cn = ClassFiles.parse("p.T", b);
                List<Ir.Reason> r = Refusal.classReason(cn, method(cn, "f"), List.of(), verifier(Map.of("p.T", b)));
                yield line(r.size() == 1 && r.get(0).code().equals("VERIFIER_CHOICE"), "reasons " + reasons(r));
            }
            // L15 Link(T): G5's two answers decide; the tool's outcome is internal
            case "L15.linked" -> {
                Throwable t = thrown(() -> verifier(Map.of("p.T", simple("p/T"))).require(ID, "p.T", "f", "()I", true));
                yield line(t == null, "require: " + obs(t));
            }
            case "L15.not-linked" -> decided(thrown(() -> verifier(Map.of("p.T", withBadMethod("p/T"))).require(ID, "p.T", "f", "()I", true)), null);
            case "L15.tool" -> {
                JvmVerifier.Problem measured = JvmVerifier.measurementProblem(); // G0 first, so the hook meets p.T's link
                yield measured != null ? line(false, "G0: " + problem(measured)) : hooked("achates/lift/JvmVerifier$Scratch.<init>", ise(),
                        t -> crash(thrown(() -> verifier(Map.of("p.T", simple("p/T"))).require(ID, "p.T", "f", "()I", true)), t));
            }
            // Round 2: Link(T) of a class in a package java.* (decision "M5-F3b-f3, round 1's F1", item 3: G5's list is complete). The
            // scratch loader never defines a java/ name: T itself is its ClassNotFoundException, a run's supertype in java.* the VM's
            // NoClassDefFoundError; both NOT_LINKED, decided (round 1's "Elsewhere" sentence, TOOL, was wrong)
            case "L15.java-package" -> decided(thrown(() -> verifier(Map.of("java.review.T", simple("java/review/T"))).require(ID, "java.review.T", "f", "()I", true)), null);
            case "L15.java-super" -> decided(thrown(() -> verifier(Map.of("p.S", sub("p/S", "java/review/Base"), "java.review.Base", cls("java/review/Base", V21, cw -> {}, true)))
                    .require(ID, "p.S", "f", "()I", true)), null);
            // L16 G0's fourth check: the JVM's ClassFormatError passes, no throwable is a decided problem, any other throwable internal
            case "L16.premise" -> {
                JvmVerifier.Problem none = JvmVerifier.linkNameMeasurement(new ClassFormatError("planted"));
                JvmVerifier.Problem premise = JvmVerifier.linkNameMeasurement(null);
                yield line(none == null && premise != null && !premise.internal() && premise.cause() == null,
                        "ClassFormatError: " + problem(none) + "; no throwable: " + problem(premise));
            }
            case "L16.crash" -> hooked("achates/lift/JvmVerifier$1.define", ise(), t -> {
                JvmVerifier.Problem p = JvmVerifier.measurementProblem();
                String a = line(p != null && p.internal() && chainHas(p.cause(), t), "measurement: " + problem(p));
                String b = crash(thrown(() -> verifier(Map.of("p.T", simple("p/T"))).require(ID, "p.T", "f", "()I", true)), t);
                return join(a, b);
            });
            // L17 G0's measurement: a caught throwable is internal (its decided problems: --g0)
            case "L17.crash" -> hooked("achates/lift/JvmVerifier$Self.measureProblem", ise(), t -> {
                JvmVerifier.Problem p = JvmVerifier.measurementProblem();
                String a = line(p != null && p.internal() && p.cause() == t, "measurement: " + problem(p));
                String b = crash(thrown(() -> verifier(Map.of("p.T", simple("p/T"))).require(ID, "p.T", "f", "()I", true)), t);
                return join(a, b);
            });
            // L18 the index (since M6-T2g PathIndex.inspect, raised by World.index: 2.6 "Stops and their order", CF3's form): the shared
            // reader's refusal of a class file is the class's own LiftFailure, decided or internal as the reader made it; a crash of the
            // header read is internal; a CP or P2k stop is the decided failure of the class path, naming the element and the entry
            case "L18.cf2" -> decided(thrown(() -> index("cf2", duplicateField("module-info"))), null);
            case "L18.asm" -> crash(thrown(() -> index("asm", version(simple("module-info"), 0x7fff))), null);
            case "L18.crash" -> hooked("achates/lift/ClassFiles.reader", ise(), t -> crash(thrown(() -> index("crash", simple("module-info"))), t));
            case "L18.cp4" -> decided(thrown(() -> index("cp4", "p/Wrong.class", simple("q/Other"), false)), null);
            case "L18.p2k" -> decided(thrown(() -> index("p2k", "kotlin/jvm/internal/Intrinsics.class", simple("kotlin/jvm/internal/Intrinsics"), true)), null);
            // L19 D3's instruction reader: a decided failure refuses the reads (false); an internal one is rethrown; a crash is internal
            case "L19.decided" -> grammar(new LiftFailure(ID, "planted decided reader failure"));
            case "L19.internal" -> grammar(LiftFailure.internal(ID, "planted internal reader failure", ise()));
            case "L19.crash" -> grammar(ise());
            // L20 the text blocks: a decided failure is no leaders (null); an internal one is rethrown
            case "L20.decided" -> leaders(new LiftFailure(ID, "planted decided leaders failure"));
            case "L20.internal" -> leaders(LiftFailure.internal(ID, "planted internal leaders failure", ise()));
            // L21 the image's class file: a decided failure is no answer; an internal one is rethrown
            case "L21.decided" -> jdk(new LiftFailure("java.lang.Object", "planted decided image failure"));
            case "L21.internal" -> jdk(LiftFailure.internal("java.lang.Object", "planted internal image failure", ise()));
            // V1 Exceptions.rows: a completed walk always checks a block's end; a throwable of the walk is internal where it is caught
            case "V1.rows" -> {
                Object r = blocks(Map.of("p.T", exceptionAcross("p/T")), "p.T#f()V");
                yield line(String.valueOf(r).contains("UNSUPPORTED_INSN:goto@7"), "f: " + r);
            }
            case "V1.crash" -> hooked("achates/lift/Exceptions$ExnFrame.execute", ise(),
                    t -> crash(thrown(() -> blocks(Map.of("p.T", exceptionAcross("p/T")), "p.T#f()V")), t));
            // V2 Statics.writes: since M5-T2-f1's J6 a row of step 3, asked after the analysis of a method that steps 1 and 2 let through
            // (never of a refused one); its throwable is the crash form where it is caught, at step 3, before the verifier is asked
            // (until J6: step 1's rows, the throwable kept with the method, the crash form after L12 linked the class)
            case "V2.write" -> {
                Object r = blocks(statics(false, false), "p.R#w()V");
                yield line(String.valueOf(r).contains("STATIC_ARRAY_WRITE"), "w: " + r);
            }
            case "V2.linked" -> {
                Object r = blocks(statics(false, false), "p.R#g()I");
                yield line(String.valueOf(r).equals("p.R#g()I lifted") && Hooks.hits("achates/lift/Statics.writes") == 1, "g: " + r);
            }
            case "V2.linked-crash" -> hooked("achates/lift/Statics$Flow.newOperation", ise(), t -> {
                Throwable f = thrown(() -> blocks(statics(false, false), "p.R#g()I"));
                return join(crash(f, t), line(Hooks.hits("achates/lift/Statics.writes") == 1,
                        "the flow ran " + Hooks.hits("achates/lift/Statics.writes") + " time(s)"));
            });
            case "V2.refused-crash" -> {
                Object before = blocks(statics(true, false), "p.R#h()V");
                Hooks.reset();
                RuntimeException e = ise();
                Hooks.arm("achates/lift/Statics$Flow.newOperation", e);
                Throwable t = thrown(() -> blocks(statics(true, false), "p.R#h()V"));
                boolean fired = Hooks.fired("achates/lift/Statics$Flow.newOperation");
                Hooks.reset();
                Object after = t == null ? blocks(statics(true, false), "p.R#h()V") : null;
                // J6: h is refused at step 1 (FLOAT), so the flow is not asked of it: the planted throw cannot fire, and the reasons
                // are the same with and without it. (Until J6 the flow ran at step 1 and the throw fired and was kept.)
                yield line(t == null && !fired && String.valueOf(before).equals(String.valueOf(after)),
                        "h without the throw: " + before + "; with it: " + (t == null ? after : obs(t)) + "; the flow asked of h: " + (fired ? "yes" : "no"));
            }
            case "V2.not-linked-crash" -> {
                Throwable plain = thrown(() -> blocks(statics(false, true), "p.R#g()I"));
                Hooks.reset();
                Hooks.arm("achates/lift/Statics$Flow.newOperation", ise());
                Throwable t = thrown(() -> blocks(statics(false, true), "p.R#g()I"));
                // J6: g has no reason of steps 1 and 2, so step 3 runs the analysis and then the flow, before the verifier is asked; the
                // planted throw is the crash form there (L12: a failure of the tool where it is caught). Without the throw the class
                // does not verify (its method bad), L12's decided failure. (Until J6 the throwable waited for L12's link, and the
                // decided failure came first.)
                yield line(t instanceof LiftFailure f && f.internal() && Hooks.fired("achates/lift/Statics$Flow.newOperation")
                        && plain instanceof LiftFailure p && !p.internal() && obs(t).contains("internal error: ")
                        && inChain(t, IllegalStateException.class), "without the throw: " + obs(plain) + "; with it: " + obs(t));
            }
            case "V2.not-verified" -> {
                Throwable t = thrown(() -> blocks(noStackStatic(), "p.R#g()I"));
                yield line(t instanceof LiftFailure f && f.getMessage().startsWith("p.R#g()I: the method does not verify: "), "g: " + obs(t));
            }
            // V3 the pinned Kotlin library: found, or the tool's own error with the cause, never "none", never an IOException
            case "V3.found" -> {
                Optional<Path> pin = KotlinPin.pinnedKotlinStdlib(ClassPath.class.getClassLoader());
                Optional<Path> pub = ClassPath.pinnedKotlinStdlib();
                Path want;
                try (var s = Files.list(lib)) {
                    want = s.filter(p -> p.getFileName().toString().matches("kotlin-stdlib-[0-9.]+\\.jar")).findFirst().orElse(null);
                }
                yield line(want != null && pin.equals(Optional.of(want.toAbsolutePath().normalize())) && pub.equals(pin),
                        "the pin is " + (pin.isPresent() ? "lib/" + pin.get().getFileName() : "empty") + ", ClassPath's the same: " + pub.equals(pin));
            }
            case "V3.no-unit" -> pin(new ClassLoader(ClassLoader.getPlatformClassLoader()) {});
            case "V3.no-source" -> pin(unitLoader(new ProtectionDomain(null, null), null));
            case "V3.no-location" -> pin(unitLoader(new ProtectionDomain(new CodeSource(null, (Certificate[]) null), null), null));
            case "V3.not-a-file" -> pin(unitLoader(new ProtectionDomain(new CodeSource(new URL("http://example.invalid/kotlin-stdlib.jar"), (Certificate[]) null), null), null));
            case "V3.directory" -> pin(unitLoader(new ProtectionDomain(new CodeSource(tmp.toUri().toURL(), (Certificate[]) null), null), null));
            case "V3.missing" -> pin(unitLoader(new ProtectionDomain(new CodeSource(tmp.resolve("no-such.jar").toUri().toURL(), (Certificate[]) null), null), null));
            case "V3.linkage" -> pin(unitLoader(null, new LinkageError("planted linkage error")));
            case "V3.runtime" -> pin(unitLoader(null, ise()));
            // G0's decided problem (a JVM with an argument outside L38.4's list)
            case "G0.problem" -> {
                JvmVerifier.Problem p = JvmVerifier.measurementProblem();
                yield line(p != null && !p.internal() && p.cause() == null, "measurement: " + problem(p));
            }
            case "G0.link" -> decided(thrown(() -> verifier(Map.of("p.T", simple("p/T"))).require(ID, "p.T", "f", "()I", true)), null);
            case "G0.constants" -> decided(thrown(() -> ConstantExtraction.requireMeasurements(ID)), null);
            default -> throw new IllegalArgumentException("no check " + check);
        };
    }

    // ---- reading a failure ---------------------------------------------------------------------------------------------------

    interface Call { void call() throws Throwable; }

    interface Read { Object read() throws Throwable; }

    static Throwable thrown(Call c) {
        try {
            c.call();
            return null;
        } catch (Throwable t) {
            return t;
        }
    }

    static String obs(Throwable t) {
        if (t == null) { return "no failure"; }
        String flag = t instanceof LiftFailure f ? " internal=" + f.internal() : "";
        return t.getClass().getSimpleName() + flag + " \"" + norm(t.getMessage()) + "\" cause " + chain(t.getCause());
    }

    static String chain(Throwable t) {
        if (t == null) { return "-"; }
        List<String> names = new ArrayList<>();
        Set<Throwable> seen = Collections.newSetFromMap(new IdentityHashMap<>());
        for (Throwable x = t; x != null && seen.add(x); x = x.getCause()) { names.add(x.getClass().getSimpleName()); }
        return String.join(" < ", names);
    }

    static boolean chainHas(Throwable t, Throwable want) {
        Set<Throwable> seen = Collections.newSetFromMap(new IdentityHashMap<>());
        for (Throwable x = t; x != null && seen.add(x); x = x.getCause()) { if (x == want) { return true; } }
        return false;
    }

    static String norm(String s) {
        if (s == null) { return "null"; }
        s = s.replace(Runtime.version().toString(), "<jdk>");
        if (tmp != null) { s = s.replace(tmp.toString(), "<tmp>"); }
        return s.replaceAll("[\\r\\n]+", " ");
    }

    static String line(boolean ok, String text) { return (ok ? "ok   " : "FAIL ") + text; }

    static String join(String a, String b) {
        boolean ok = a.startsWith("ok") && b.startsWith("ok");
        return line(ok, a.substring(5) + " | " + b.substring(5));
    }

    /** A decided failure: a LiftFailure with internal() false (and the same object, when one was planted). */
    static String decided(Throwable t, Throwable same) {
        boolean ok = t instanceof LiftFailure f && !f.internal() && (same == null || t == same);
        return line(ok, obs(t));
    }

    /** The crash form: a LiftFailure with internal() true whose cause chain holds the planted throwable (when one was planted). */
    static String crash(Throwable t, Throwable cause) {
        boolean ok = t instanceof LiftFailure f && f.internal() && (cause == null || chainHas(f.getCause(), cause));
        return line(ok, obs(t));
    }

    interface Check { String check(Throwable planted) throws Throwable; }

    static String hooked(String key, Throwable planted, Check check) throws Throwable {
        Hooks.arm(key, planted);
        String out = check.check(planted);
        if (!Hooks.fired(key)) { return line(false, out.substring(5) + " (the hook " + key + " was not reached)"); }
        return out;
    }

    static RuntimeException ise() { return new IllegalStateException("planted crash"); }

    /** Whether {@code k} is in {@code t}'s cause chain (the planted throwable under ASM's AnalyzerException, at step 3's flow). */
    static boolean inChain(Throwable t, Class<?> k) {
        for (Throwable c = t; c != null; c = c.getCause()) {
            if (k.isInstance(c)) { return true; }
        }
        return false;
    }

    static String problem(JvmVerifier.Problem p) {
        return p == null ? "none" : (p.internal() ? "internal" : "decided") + " \"" + norm(p.message()) + "\" cause " + chain(p.cause());
    }

    // ---- the drivers of the sites -------------------------------------------------------------------------------------------

    static String blocks(Map<String, byte[]> classes, String entry) throws Throwable {
        List<BlockForm.Method> ms = Lifter.liftBlocks(ClassPath.ofClasses(classes), List.of(entry), Ir.Compiler.assembler);
        List<String> out = new ArrayList<>();
        for (BlockForm.Method m : ms) {
            if (m instanceof BlockForm.Refused r) {
                out.add(r.record().id() + " refused " + reasons(r.record().reasons()));
            } else {
                out.add(((BlockForm.Lifted) m).id() + " lifted");
            }
        }
        return String.join(", ", out);
    }

    static String reasons(List<Ir.Reason> rs) {
        List<String> out = new ArrayList<>();
        for (Ir.Reason r : rs) { out.add(r.code() + r.detail().map(d -> ":" + d).orElse("") + r.at().map(a -> "@" + a).orElse("")); }
        return out.toString();
    }

    static JvmVerifier verifier(Map<String, byte[]> classes) throws LiftFailure {
        return new JvmVerifier(new World(ClassPath.ofClasses(classes), false));
    }

    static MethodNode method(ClassNode cn, String name) {
        for (MethodNode m : cn.methods) { if (m.name.equals(name)) { return m; } }
        throw new IllegalStateException("no method " + name);
    }

    static Frame<BasicValue>[] analyze(byte[] b, World world) throws LiftFailure {
        ClassNode cn = ClassFiles.parse("p.T", b);
        return TypeAnalysis.analyze(ID, cn, method(cn, "f"), world);
    }

    static String typeRows(Throwable planted, boolean internal) throws Throwable {
        byte[] b = branchy("p/T");
        ClassNode cn = ClassFiles.parse("p.T", b);
        MethodNode mn = method(cn, "f");
        Code code = Code.read(ID, b, mn);
        Frame<BasicValue>[] frames = TypeAnalysis.analyze(ID, cn, mn, World.m3());
        return hooked("achates/lift/TypeAnalysis$Verifier.unaryOperation", planted, t -> {
            Throwable f = thrown(() -> TypeRows.reasons(ID, cn, mn, code, frames, World.m3()));
            String at = f == null ? "" : String.valueOf(f.getMessage());
            boolean site = at.contains(": the analysis cannot execute the last instruction of a block: ");
            String r = internal ? crash(f, planted) : decided(f, null);
            return site ? r : line(false, r.substring(5) + " (not TypeRows' end-of-block execute)");
        });
    }

    static String world(LiftFailure planted) throws Throwable {
        byte[] b = cast("p/T");
        ClassNode cn = ClassFiles.parse("p.T", b);
        World w = new World(ClassPath.ofClasses(Map.of("p.T", b)), true);
        return hooked("achates/lift/TypeAnalysis.castCannotThrow", planted, t -> {
            Throwable f = thrown(() -> TypeAnalysis.analyze("p.T#f(Ljava/lang/Object;)Ljava/lang/String;", cn, method(cn, "f"), w));
            return line(f == planted, "the same object (" + (planted.internal() ? "internal" : "decided") + "): " + obs(f));
        });
    }

    static String interrupted() throws Throwable {
        CountDownLatch release = new CountDownLatch(1);
        CountDownLatch done = new CountDownLatch(1);
        try {
            Thread.currentThread().interrupt();
            Throwable t = thrown(() -> ConstantExtraction.thread(ID, () -> {
                try { release.await(); } finally { done.countDown(); }
            }));
            return line(t instanceof LiftFailure f && f.internal() && f.getCause() instanceof InterruptedException, obs(t));
        } finally {
            Thread.interrupted();
            release.countDown();
            done.await();
        }
    }

    static Map<Ir.FieldKey, ConstantValues.Result> read(String internal, byte[] bytes, String field) throws LiftFailure {
        String binary = internal.replace('/', '.');
        return ConstantExtraction.read(ID, binary, bytes, List.of(new Ir.FieldKey(binary, field, Ir.Type.I)));
    }

    static String refusal(Read c) {
        Object r;
        try {
            r = c.read();
        } catch (Throwable t) {
            return line(false, "a failure where L38.4 refuses the batch: " + obs(t));
        }
        @SuppressWarnings("unchecked")
        Map<Ir.FieldKey, ConstantValues.Result> m = (Map<Ir.FieldKey, ConstantValues.Result>) r;
        List<String> out = new ArrayList<>();
        boolean ok = !m.isEmpty();
        for (var e : m.entrySet()) {
            List<String> reasons = e.getValue().reasons();
            out.add(e.getKey().name() + " " + reasons);
            ok &= reasons.equals(List.of("CLINIT_SIDE_EFFECT"));
        }
        return line(ok, "the batch: " + out);
    }

    /** The batch's values: each field's constant (a scalar's value) or its reasons; ok when every field has a value and no reason. */
    static String values(Read c) {
        Object r;
        try {
            r = c.read();
        } catch (Throwable t) {
            return line(false, "a failure where D's constants are read: " + obs(t));
        }
        @SuppressWarnings("unchecked")
        Map<Ir.FieldKey, ConstantValues.Result> m = (Map<Ir.FieldKey, ConstantValues.Result>) r;
        List<String> out = new ArrayList<>();
        boolean ok = !m.isEmpty();
        for (var e : m.entrySet()) {
            ConstantValues.Result v = e.getValue();
            boolean read = v.reasons().isEmpty() && v.constant() != null;
            out.add(e.getKey().name() + " " + (read ? "value " + (v.constant() instanceof Ir.ScalarConstant s ? s.value() : String.valueOf(v.constant())) : v.reasons()));
            ok &= read;
        }
        return line(ok, "the batch: " + out);
    }

    /**
     * A crash at the entry of {@code key}, a callee of the tool's code around L13's five calls, after the measurements (so the hook
     * meets D's read): the crash form, never L38.4's refusal.
     */
    static String measuredFirst(String key) throws Throwable {
        Throwable m = thrown(() -> ConstantExtraction.requireMeasurements(ID));
        if (m != null) { return line(false, "the measurements: " + obs(m)); }
        return hooked(key, ise(), t -> crash(thrown(() -> read("p/D", holder("p/D", null, false), "F")), t));
    }

    static String index(String name, byte[] moduleInfo) throws Throwable {
        return index(name, "module-info.class", moduleInfo, false);
    }

    /** The index of a directory holding one file, after the pinned jar when {@code withPin}; World.index reads it (CF3's form). */
    static String index(String name, String relative, byte[] bytes, boolean withPin) throws Throwable {
        Path dir = Files.createDirectories(tmp.resolve("l18-" + name));
        Path file = dir.resolve(relative);
        Files.createDirectories(file.getParent());
        Files.write(file, bytes);
        List<Path> path = withPin ? List.of(ClassPath.pinnedKotlinStdlib().orElseThrow(), dir) : List.of(dir);
        new World(ClassPath.of(path), false).index();
        return "indexed";
    }

    static String grammar(Throwable planted) throws Throwable {
        byte[] b = withClinit("p/D");
        ClassNode cn = ClassFiles.parse("p.D", b);
        return hooked("achates/lift/Code.readInitializer", planted, t -> {
            Throwable f = null;
            Boolean v = null;
            try { v = ConstantGrammar.permits(ID, cn, b); } catch (Throwable x) { f = x; }
            String seen = f == null ? "permits = " + v : obs(f);
            if (planted instanceof LiftFailure lf && !lf.internal()) { return line(f == null && Boolean.FALSE.equals(v), seen); }
            if (planted instanceof LiftFailure) { return line(f == planted, "the same object: " + seen); }
            return crash(f, planted);
        });
    }

    static String leaders(LiftFailure planted) throws Throwable {
        byte[] b = simple("p/T");
        Code code = Code.read(ID, b, method(ClassFiles.parse("p.T", b), "f"));
        return hooked("achates/lift/Flow.leaders", planted, t -> {
            Throwable f = null;
            boolean[] v = null;
            try { v = new Refusal.Leaders(ID, code).get(); } catch (Throwable x) { f = x; }
            String seen = f == null ? "leaders = " + (v == null ? "null" : "an array") : obs(f);
            return planted.internal() ? line(f == planted, "the same object: " + seen) : line(f == null && v == null, seen);
        });
    }

    static String jdk(LiftFailure planted) throws Throwable {
        World w = new World(ClassPath.ofClasses(Map.of()), true);
        return hooked("achates/lift/ClassFiles.parse", planted, t -> {
            Throwable f = null;
            World.Known k = null;
            try { k = w.known("java/lang/Object"); } catch (Throwable x) { f = x; }
            String seen = f == null ? "known(java/lang/Object) = " + (k == null ? "null" : k.origin()) : obs(f);
            return planted.internal() ? line(f == planted, "the same object: " + seen) : line(f == null && k == null, seen);
        });
    }

    static String pin(ClassLoader loader) {
        Object r;
        try {
            r = KotlinPin.pinnedKotlinStdlib(loader);
        } catch (Throwable t) {
            boolean ok = t.getClass() == IllegalStateException.class && t.getCause() != null;
            return line(ok, obs(t));
        }
        return line(false, "a value where the pin cannot be named: " + r);
    }

    /** A loader that defines kotlin.Unit under {@code domain}, or that throws {@code failure} for it. */
    static ClassLoader unitLoader(ProtectionDomain domain, Throwable failure) {
        byte[] unit = cls("kotlin/Unit", V21, cw -> {}, true);
        return new ClassLoader(ClassLoader.getPlatformClassLoader()) {
            @Override protected Class<?> loadClass(String name, boolean resolve) throws ClassNotFoundException {
                if (!name.equals("kotlin.Unit")) { return super.loadClass(name, resolve); }
                if (failure != null) { Hooks.<RuntimeException>sneaky(failure); }
                synchronized (getClassLoadingLock(name)) {
                    Class<?> c = findLoadedClass(name);
                    return c != null ? c : domain == null ? defineClass(name, unit, 0, unit.length) : defineClass(name, unit, 0, unit.length, domain);
                }
            }
        };
    }

    // ---- class files ---------------------------------------------------------------------------------------------------------

    static final class W extends ClassWriter {
        W(int flags) { super(flags); }
        @Override protected String getCommonSuperClass(String a, String b) { return "java/lang/Object"; }
    }

    static byte[] cls(String name, int version, Consumer<ClassWriter> body, boolean frames) {
        ClassWriter cw = new W(frames ? ClassWriter.COMPUTE_FRAMES : 0);
        boolean module = name.equals("module-info");
        cw.visit(version, module ? ACC_MODULE : ACC_PUBLIC | ACC_SUPER, name, null, module ? null : "java/lang/Object", null);
        body.accept(cw);
        cw.visitEnd();
        return cw.toByteArray();
    }

    static void m(ClassWriter cw, int access, String name, String desc, int stack, int locals, Consumer<MethodVisitor> code) {
        MethodVisitor mv = cw.visitMethod(access, name, desc, null, null);
        mv.visitCode();
        code.accept(mv);
        mv.visitMaxs(stack, locals);
        mv.visitEnd();
    }

    static void ret0(MethodVisitor mv) { mv.visitInsn(ICONST_0); mv.visitInsn(IRETURN); }

    /** p.T#f()I returning 0. */
    static byte[] simple(String name) {
        return cls(name, V21, cw -> m(cw, ACC_STATIC, "f", "()I", 1, 0, ReviewF3::ret0), true);
    }

    static byte[] version(byte[] b, int major) {
        byte[] c = b.clone();
        c[6] = (byte) (major >> 8);
        c[7] = (byte) major;
        return c;
    }

    static byte[] duplicateField(String name) {
        return cls(name, V21, cw -> {
            cw.visitField(ACC_STATIC, "x", "I", null, null).visitEnd();
            cw.visitField(ACC_STATIC, "x", "I", null, null).visitEnd();
            if (!name.equals("module-info")) { m(cw, ACC_STATIC, "f", "()I", 1, 0, ReviewF3::ret0); }
        }, true);
    }

    static Attribute raw(String name, boolean code, byte[] payload) {
        return new Attribute(name) {
            @Override public boolean isCodeAttribute() { return code; }
            @Override protected ByteVector write(ClassWriter w, byte[] bytecode, int length, int stack, int locals) {
                return new ByteVector().putByteArray(payload, 0, payload.length);
            }
        };
    }

    /** An annotation whose type index is past the constant pool: CF does not read annotation payloads; ASM's accept does. */
    static byte[] badAnnotation(String name) {
        return cls(name, V21, cw -> {
            cw.visitAttribute(raw("RuntimeInvisibleAnnotations", false, new byte[] {0, 1, 0x7f, (byte) 0xf0, 0, 0}));
            m(cw, ACC_STATIC, "f", "()I", 1, 0, ReviewF3::ret0);
        }, true);
    }

    static byte[] withLineTable(String name, byte[] payload) {
        return cls(name, V21, cw -> m(cw, ACC_STATIC, "f", "()I", 1, 0, mv -> {
            ret0(mv);
            mv.visitAttribute(raw("LineNumberTable", true, payload));
        }), true);
    }

    /** A LineNumberTable entry at offset 1, inside bipush: ASM reads past it, Code's check decides (L4's decided input). */
    static byte[] midLine(String name) {
        return cls(name, V21, cw -> m(cw, ACC_STATIC, "f", "()I", 1, 0, mv -> {
            mv.visitIntInsn(BIPUSH, 5);
            mv.visitInsn(IRETURN);
            mv.visitAttribute(raw("LineNumberTable", true, new byte[] {0, 1, 0, 1, 0, 7}));
        }), true);
    }

    /** p.T at 49 with f()I and a method that does not verify (a local past max_locals): L12 refuses the class. */
    static byte[] withBadMethod(String name) {
        return cls(name, V1_5, cw -> {
            m(cw, ACC_STATIC, "f", "()I", 1, 0, ReviewF3::ret0);
            m(cw, ACC_STATIC, "bad", "()I", 1, 0, mv -> { mv.visitVarInsn(ILOAD, 0); mv.visitInsn(IRETURN); });
        }, false);
    }

    static byte[] branchy(String name) {
        return cls(name, V21, cw -> m(cw, ACC_STATIC, "f", "()I", 0, 0, mv -> {
            Label l = new Label();
            mv.visitInsn(ICONST_0);
            mv.visitJumpInsn(IFEQ, l);
            mv.visitInsn(ICONST_1);
            mv.visitInsn(IRETURN);
            mv.visitLabel(l);
            mv.visitInsn(ICONST_2);
            mv.visitInsn(IRETURN);
        }), true);
    }

    static byte[] badDup(String name) {
        return cls(name, V1_5, cw -> m(cw, ACC_STATIC, "f", "()J", 3, 0, mv -> {
            mv.visitInsn(LCONST_0);
            mv.visitInsn(DUP);
            mv.visitInsn(POP2);
            mv.visitInsn(LRETURN);
        }), false);
    }

    /** f()I with max_stack 0: ASM's frame throws its own IndexOutOfBoundsException (the census, section 3). */
    static byte[] noStack(String name) {
        return cls(name, V1_5, cw -> m(cw, ACC_STATIC, "f", "()I", 0, 0, ReviewF3::ret0), false);
    }

    static byte[] cast(String name) {
        return cls(name, V21, cw -> m(cw, ACC_STATIC, "f", "(Ljava/lang/Object;)Ljava/lang/String;", 1, 1, mv -> {
            mv.visitVarInsn(ALOAD, 0);
            mv.visitTypeInsn(CHECKCAST, "java/lang/String");
            mv.visitInsn(ARETURN);
        }), true);
    }

    /** D with a static final int F set by <clinit>; <clinit> may throw {@code throwType}, and a method that does not verify. */
    static byte[] holder(String name, String throwType, boolean badMethod) {
        return cls(name, V1_5, cw -> {
            cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "F", "I", null, null).visitEnd();
            m(cw, ACC_STATIC, "<clinit>", "()V", 2, 0, mv -> {
                if (throwType != null) {
                    mv.visitTypeInsn(NEW, throwType);
                    mv.visitInsn(DUP);
                    mv.visitMethodInsn(INVOKESPECIAL, throwType, "<init>", "()V", false);
                    mv.visitInsn(ATHROW);
                } else {
                    mv.visitIntInsn(BIPUSH, 7);
                    mv.visitFieldInsn(PUTSTATIC, name, "F", "I");
                    mv.visitInsn(RETURN);
                }
            });
            if (badMethod) { m(cw, ACC_STATIC, "bad", "()I", 1, 0, mv -> { mv.visitVarInsn(ILOAD, 0); mv.visitInsn(IRETURN); }); }
        }, false);
    }

    /** D with an instance field G (and the static F of {@link #holder}): findStaticGetter's answer for G is the JDK's. */
    static byte[] instanceHolder(String name) {
        return cls(name, V1_5, cw -> {
            cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "F", "I", null, null).visitEnd();
            cw.visitField(ACC_PUBLIC | ACC_FINAL, "G", "I", null, null).visitEnd();
            m(cw, ACC_STATIC, "<clinit>", "()V", 1, 0, mv -> {
                mv.visitIntInsn(BIPUSH, 7);
                mv.visitFieldInsn(PUTSTATIC, name, "F", "I");
                mv.visitInsn(RETURN);
            });
        }, false);
    }

    /** {@code name} extends {@code superName} with f()I returning 0. */
    static byte[] sub(String name, String superName) {
        ClassWriter cw = new W(ClassWriter.COMPUTE_FRAMES);
        cw.visit(V21, ACC_PUBLIC | ACC_SUPER, name, null, superName, null);
        m(cw, ACC_STATIC, "f", "()I", 1, 0, ReviewF3::ret0);
        cw.visitEnd();
        return cw.toByteArray();
    }

    static byte[] withClinit(String name) {
        return cls(name, V21, cw -> {
            cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "F", "I", null, null).visitEnd();
            m(cw, ACC_STATIC, "<clinit>", "()V", 1, 0, mv -> {
                mv.visitIntInsn(BIPUSH, 7);
                mv.visitFieldInsn(PUTSTATIC, name, "F", "I");
                mv.visitInsn(RETURN);
            });
        }, true);
    }

    /** f()V: an exception entry made, initialized and carried across a goto, then dropped (L35: refused at the goto). */
    static byte[] exceptionAcross(String name) {
        return cls(name, V21, cw -> m(cw, ACC_STATIC, "f", "()V", 0, 0, mv -> {
            Label l = new Label();
            mv.visitTypeInsn(NEW, "java/lang/ArithmeticException");
            mv.visitInsn(DUP);
            mv.visitMethodInsn(INVOKESPECIAL, "java/lang/ArithmeticException", "<init>", "()V", false);
            mv.visitJumpInsn(GOTO, l);
            mv.visitLabel(l);
            mv.visitInsn(POP);
            mv.visitInsn(RETURN);
        }), true);
    }

    /** p.D: static final int B = 7 and static final int[] A = {0}, both set by <clinit> (constants of 2.7, read by D4). */
    static byte[] constantsD() {
        return cls("p/D", V1_5, cw -> {
            cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "A", "[I", null, null).visitEnd();
            cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "B", "I", null, null).visitEnd();
            m(cw, ACC_STATIC, "<clinit>", "()V", 1, 0, mv -> {
                mv.visitInsn(ICONST_1);
                mv.visitIntInsn(NEWARRAY, T_INT);
                mv.visitFieldInsn(PUTSTATIC, "p/D", "A", "[I");
                mv.visitIntInsn(BIPUSH, 7);
                mv.visitFieldInsn(PUTSTATIC, "p/D", "B", "I");
                mv.visitInsn(RETURN);
            });
        }, false);
    }

    /**
     * p.R reading p.D's constants: w()V stores through D.A (L38's row); g()I returns D.B (a getstatic, no row: lifted); h()V reads
     * D.B and does something step 1 refuses; with {@code badMethod} a method of p.R that does not verify (L12 refuses p.R; p.D,
     * the constants' class, stays valid).
     */
    static Map<String, byte[]> statics(boolean refused, boolean badMethod) {
        byte[] r = cls("p/R", V1_5, cw -> {
            m(cw, ACC_STATIC, "w", "()V", 3, 0, mv -> {
                mv.visitFieldInsn(GETSTATIC, "p/D", "A", "[I");
                mv.visitInsn(ICONST_0);
                mv.visitInsn(ICONST_1);
                mv.visitInsn(IASTORE);
                mv.visitInsn(RETURN);
            });
            m(cw, ACC_STATIC, "g", "()I", 1, 0, mv -> {
                mv.visitFieldInsn(GETSTATIC, "p/D", "B", "I");
                mv.visitInsn(IRETURN);
            });
            if (refused) {
                m(cw, ACC_STATIC, "h", "()V", 2, 0, mv -> {
                    mv.visitFieldInsn(GETSTATIC, "p/D", "B", "I");
                    mv.visitInsn(POP);
                    mv.visitInsn(FCONST_0);
                    mv.visitInsn(POP);
                    mv.visitInsn(RETURN);
                });
            }
            if (badMethod) { m(cw, ACC_STATIC, "bad", "()I", 1, 0, mv -> { mv.visitVarInsn(ILOAD, 0); mv.visitInsn(IRETURN); }); }
        }, false);
        return Map.of("p.R", r, "p.D", constantsD());
    }

    /** p.R#g()I reading D.B with max_stack 0: code that does not verify, where the static flow throws on its own. */
    static Map<String, byte[]> noStackStatic() {
        byte[] r = cls("p/R", V1_5, cw -> m(cw, ACC_STATIC, "g", "()I", 0, 0, mv -> {
            mv.visitFieldInsn(GETSTATIC, "p/D", "B", "I");
            mv.visitInsn(IRETURN);
        }), false);
        return Map.of("p.R", r, "p.D", constantsD());
    }

    static Ir.Document doc(String... ids) {
        List<Ir.Method> ms = new ArrayList<>();
        for (String id : ids) {
            ms.add(new Ir.Lifted(id, Ir.Compiler.assembler, List.of(), new Ir.Ret(Ir.Type.I, false, false), List.of(),
                    List.of(new Ir.Return(new Ir.Const(Ir.Type.I, "0"), Optional.empty()))));
        }
        return new Ir.Document(ms);
    }

}
