package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.lang.reflect.Modifier;
import java.util.ArrayList;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/**
 * Round 1 of the review of M4-T1c, one finding at a time: where the model of an exception (L35) or of a cast (L36) would differ from the JVM, the
 * lifter refuses with the reason of the text, and where the JVM and the model agree it lifts. Every case runs the method on the JVM too (a
 * fresh class loader over the same bytes), so that the premise of the test, what the JVM does, is checked and not assumed: the model of a lifted
 * method of these cases is {@code throw <class>} and the JVM must throw that class; a refused method is one that the JVM ends with a linkage
 * error, or one that only the lifter's reading refuses.
 *
 * <p>The classes are compiled by javac and ecj where a compiler writes them, and assembled where none does (a constructor that the class does not
 * declare, a class made abstract or package-private after its callers were compiled): {@link Listing}, whose flag {@code package} clears
 * {@code ACC_PUBLIC}.
 */
@Tag("fast")
class ExceptionLinkTest {
    private static String lift(Built b, String id) throws Exception {
        BlockForm.Method m = BlockLift.of(BlockLift.m4(b, true, id), id);
        assertTrue(m instanceof BlockForm.Lifted, b + ": " + id + " should be lifted, got " + m);
        return BlockLift.show((BlockForm.Lifted) m);
    }

    /** The reasons of a refused method, each as {@code CODE[:detail]@offset}. */
    private static List<String> reasons(Built b, String id) throws Exception {
        List<String> out = new ArrayList<>();
        BlockForm.Method m = BlockLift.of(BlockLift.m4(b, true, id), id);
        assertTrue(m instanceof BlockForm.Refused, b + ": " + id + " should be refused, got " + m);
        for (Ir.Reason r : ((BlockForm.Refused) m).record().reasons()) {
            out.add(r.code() + r.detail().map(d -> ":" + d).orElse("") + r.at().map(a -> "@" + a).orElse(""));
        }
        return out;
    }

    /** What the JVM does with the static method of the id with no parameter: {@code throws <class>} or {@code returns <value>}. */
    private static String jvm(Built b, String id) {
        try {
            return Jvm.invoke(Jvm.method(b.classes(), id)).toString().replaceAll(" \\(Integer\\)$", "");
        } catch (LinkageError e) {
            return "does not link: " + e.getClass().getName(); // the HotSpot verifier loads the class of an athrow: a class that cannot be defined rejects the caller
        }
    }

    // ---- finding 1: an analysed class that overrides fillInStackTrace() is no modeled exception class

    private static final String FILL_IN = """
            package p;
            public final class A {
                static class Stackless extends RuntimeException {
                    Stackless() { super(); }
                    @Override public synchronized Throwable fillInStackTrace() { throw new IllegalStateException("fill"); }
                }
                static class Mid extends RuntimeException {
                    Mid() { super(); }
                    @Override public Throwable fillInStackTrace() { throw new IllegalArgumentException("fill"); }
                }
                static class Leaf extends Mid { Leaf() { super(); } }
                static class Plain extends RuntimeException { Plain() { super(); } }
                static class PlainLeaf extends Plain { PlainLeaf() { super(); } }
                static void stackless() { throw new Stackless(); }
                static void leaf() { throw new Leaf(); }
                static void plain() { throw new Plain(); }
                static void plainLeaf() { throw new PlainLeaf(); }
            }
            """;

    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void aClassThatOverridesFillInStackTraceIsNoModeledExceptionClassWhoseConstructorsAreTrivial(String compiler) throws Exception {
        Built b = Built.compile(compiler, "A.java", FILL_IN);
        // every constructor of Throwable calls fillInStackTrace() on the new object, so the override runs inside the `new`
        assertEquals("throws java.lang.IllegalStateException", jvm(b, "p.A#stackless()V"));
        assertEquals("throws java.lang.IllegalArgumentException", jvm(b, "p.A#leaf()V"));
        assertEquals(List.of("UNSUPPORTED_TYPE:Lp/A$Stackless;", "UNKNOWN_EXTERNAL:p.A$Stackless#<init>()V"), codes(reasons(b, "p.A#stackless()V")));
        // through a subclass whose own constructors are trivial: the chain declares it
        assertEquals(List.of("UNSUPPORTED_TYPE:Lp/A$Leaf;", "UNKNOWN_EXTERNAL:p.A$Leaf#<init>()V"), codes(reasons(b, "p.A#leaf()V")));
        // a plain subclass, also through a subclass, is the exception that the JVM throws
        assertEquals("throws p.A$Plain", jvm(b, "p.A#plain()V"));
        assertEquals("0: throw p.A$Plain -> exit\n", lift(b, "p.A#plain()V"));
        assertEquals("throws p.A$PlainLeaf", jvm(b, "p.A#plainLeaf()V"));
        assertEquals("0: throw p.A$PlainLeaf -> exit\n", lift(b, "p.A#plainLeaf()V"));
    }

    @Test
    void onlyAMethodOfThatNameAndDescriptorMakesAClassNoModeledOne() throws Exception {
        Built b = Built.javac(Listing.assemble("""
                .class p/Other 52
                .super java/lang/RuntimeException
                .method public <init> ()V
                  aload_0
                  invokespecial java/lang/RuntimeException <init> ()V
                  return
                .end
                .method public fillInStackTrace ()V
                  return
                .end
                .class p/Hidden 52
                .super java/lang/RuntimeException
                .method public <init> ()V
                  aload_0
                  invokespecial java/lang/RuntimeException <init> ()V
                  return
                .end
                .method private fillInStackTrace ()Ljava/lang/Throwable;
                  aload_0
                  areturn
                .end
                .class p/A 52
                .method public static other ()V
                  new p/Other
                  dup
                  invokespecial p/Other <init> ()V
                  athrow
                .end
                .method public static hidden ()V
                  new p/Hidden
                  dup
                  invokespecial p/Hidden <init> ()V
                  athrow
                .end
                """));
        // fillInStackTrace()V is another method: Throwable's constructors call the one that returns Throwable
        assertEquals("throws p.Other", jvm(b, "p.A#other()V"));
        assertEquals("0: throw p.Other -> exit\n", lift(b, "p.A#other()V"));
        // a private one overrides nothing, so the JVM throws the class; the lifter does not look at the access, the sound direction
        assertEquals("throws p.Hidden", jvm(b, "p.A#hidden()V"));
        assertEquals(List.of("UNSUPPORTED_TYPE:Lp/Hidden;", "UNKNOWN_EXTERNAL:p.Hidden#<init>()V"), codes(reasons(b, "p.A#hidden()V")));
    }

    // ---- finding 2: the new of an abstract exception class

    @Test
    void aNewOfAnAbstractExceptionClassIsRefusedAndAnAbstractSuperclassStillCarriesTheChain() throws Exception {
        Built b = Built.javac(Listing.assemble("""
                .class abstract p/Abs 52
                .super java/lang/RuntimeException
                .method public <init> ()V
                  aload_0
                  invokespecial java/lang/RuntimeException <init> ()V
                  return
                .end
                .class p/Conc 52
                .super p/Abs
                .method public <init> ()V
                  aload_0
                  invokespecial p/Abs <init> ()V
                  return
                .end
                .class p/A 52
                .method public static abs ()V
                  new p/Abs
                  dup
                  invokespecial p/Abs <init> ()V
                  athrow
                .end
                .method public static absDropped ()I
                  new p/Abs
                  pop
                  iconst_1
                  ireturn
                .end
                .method public static conc ()V
                  new p/Conc
                  dup
                  invokespecial p/Conc <init> ()V
                  athrow
                .end
                """));
        assertEquals("throws java.lang.InstantiationError", jvm(b, "p.A#abs()V"));
        assertEquals("throws java.lang.InstantiationError", jvm(b, "p.A#absDropped()I"));
        assertEquals(List.of("UNSUPPORTED_INSN:new@0"), reasons(b, "p.A#abs()V"));
        assertEquals(List.of("UNSUPPORTED_INSN:new@0"), reasons(b, "p.A#absDropped()I"));
        assertEquals("throws p.Conc", jvm(b, "p.A#conc()V"));
        assertEquals("0: throw p.Conc -> exit\n", lift(b, "p.A#conc()V"));
    }

    // ---- findings 3 and 4: the message of a modeled constructor is a text, a null or the result of a call that has no model

    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void aNullMessageIsDroppedLikeATextAndTheClassIsThrown(String compiler) throws Exception {
        Built b = Built.compile(compiler, "A.java", """
                package p;
                public final class A {
                    static class Plain extends RuntimeException { Plain() { super(); } Plain(String s) { super(s); } }
                    static void cast() { throw new IllegalStateException((String) null); }
                    static void local() { String s = null; throw new Plain(s); }
                    static void text() { throw new Plain("m"); }
                    static void dropped() { new Plain((String) null); }
                }
                """);
        assertEquals("throws java.lang.IllegalStateException", jvm(b, "p.A#cast()V"));
        assertEquals("0: throw java.lang.IllegalStateException -> exit\n", lift(b, "p.A#cast()V"));
        assertEquals("throws p.A$Plain", jvm(b, "p.A#local()V"));
        assertEquals("0: throw p.A$Plain -> exit\n", lift(b, "p.A#local()V"));
        assertEquals("0: throw p.A$Plain -> exit\n", lift(b, "p.A#text()V"));
        assertEquals("0: return -> exit\n", lift(b, "p.A#dropped()V"));
    }

    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void aCallThatHasNoModelAsTheMessageIsARefusalOfTheCallNotAFailure(String compiler) throws Exception {
        Built b = Built.compile(compiler, "A.java", """
                package p;
                public final class A {
                    static String msg() { return "m"; }
                    static void analysed() { throw new IllegalStateException(msg()); }
                    static void jdk() { throw new IllegalStateException(System.lineSeparator()); }
                    static void dropped() { new IllegalStateException(msg()); }
                }
                """);
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.A#msg()Ljava/lang/String;"), codes(reasons(b, "p.A#analysed()V")));
        assertEquals(List.of("UNKNOWN_EXTERNAL:java.lang.System#lineSeparator()Ljava/lang/String;"), codes(reasons(b, "p.A#jdk()V")));
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.A#msg()Ljava/lang/String;"), codes(reasons(b, "p.A#dropped()V")));
        assertEquals(List.of("UNSUPPORTED_TYPE:Ljava/lang/String;", "UNSUPPORTED_INSN:ldc"), codes(reasons(b, "p.A#msg()Ljava/lang/String;")));
    }

    // ---- findings 5 and 6: the constructor is declared by the class that the instruction names, and the caller can call it

    private static final String CONSTRUCTORS = """
            .class p/NoStr 52
            .super java/lang/RuntimeException
            .method public <init> ()V
              aload_0
              invokespecial java/lang/RuntimeException <init> ()V
              return
            .end
            .class p/PrivCtor 52
            .super java/lang/RuntimeException
            .method private <init> ()V
              aload_0
              invokespecial java/lang/RuntimeException <init> ()V
              return
            .end
            .method public static own ()V
              new p/PrivCtor
              dup
              invokespecial p/PrivCtor <init> ()V
              athrow
            .end
            .class p/ProtCtor 52
            .super java/lang/RuntimeException
            .method protected <init> ()V
              aload_0
              invokespecial java/lang/RuntimeException <init> ()V
              return
            .end
            .class q/Elsewhere 52
            .method public static prot ()V
              new p/ProtCtor
              dup
              invokespecial p/ProtCtor <init> ()V
              athrow
            .end
            .class p/A 52
            .method public static noCtor ()V
              new p/NoStr
              dup
              ldc "m"
              invokespecial p/NoStr <init> (Ljava/lang/String;)V
              athrow
            .end
            .method public static noCtorDropped ()I
              new p/NoStr
              dup
              ldc "m"
              invokespecial p/NoStr <init> (Ljava/lang/String;)V
              pop
              iconst_1
              ireturn
            .end
            .method public static privCtor ()V
              new p/PrivCtor
              dup
              invokespecial p/PrivCtor <init> ()V
              athrow
            .end
            .method public static protSamePackage ()V
              new p/ProtCtor
              dup
              invokespecial p/ProtCtor <init> ()V
              athrow
            .end
            """;

    @Test
    void aModeledConstructorMustBeDeclaredByTheClassTheInstructionNamesAndBeCallableByTheCaller() throws Exception {
        Built b = Built.javac(Listing.assemble(CONSTRUCTORS));
        // resolution finds RuntimeException.<init>(String), and invokespecial of an <init> of another class is NoSuchMethodError (JVMS 6.5)
        assertEquals("throws java.lang.NoSuchMethodError", jvm(b, "p.A#noCtor()V"));
        assertEquals("throws java.lang.NoSuchMethodError", jvm(b, "p.A#noCtorDropped()I"));
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.NoStr#<init>(Ljava/lang/String;)V@6", "UNSUPPORTED_INSN:athrow@9"), reasons(b, "p.A#noCtor()V"));
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.NoStr#<init>(Ljava/lang/String;)V@6"), reasons(b, "p.A#noCtorDropped()I"));
        // a private constructor from another class: IllegalAccessError at resolution (JVMS 5.4.4); from its own class it is the exception
        assertEquals("throws java.lang.IllegalAccessError", jvm(b, "p.A#privCtor()V"));
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.PrivCtor#<init>()V@4", "UNSUPPORTED_INSN:athrow@7"), reasons(b, "p.A#privCtor()V"));
        assertEquals("throws p.PrivCtor", jvm(b, "p.PrivCtor#own()V"));
        assertEquals("0: throw p.PrivCtor -> exit\n", lift(b, "p.PrivCtor#own()V"));
        // a protected constructor: callable in its package, not from another class of another package that is no subclass
        assertEquals("throws p.ProtCtor", jvm(b, "p.A#protSamePackage()V"));
        assertEquals("0: throw p.ProtCtor -> exit\n", lift(b, "p.A#protSamePackage()V"));
        assertEquals("throws java.lang.IllegalAccessError", jvm(b, "q.Elsewhere#prot()V"));
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.ProtCtor#<init>()V@4", "UNSUPPORTED_INSN:athrow@7"), reasons(b, "q.Elsewhere#prot()V"));
    }

    // ---- finding 7: the class of a `new` must be accessible to the caller

    @Test
    void aNewOfAClassThatIsNotAccessibleIsRefusedForAnExceptionClassAndForAnObjectClass() throws Exception {
        Built b = Built.javac(Listing.assemble("""
                .class package q/HiddenExn 52
                .super java/lang/RuntimeException
                .method public <init> ()V
                  aload_0
                  invokespecial java/lang/RuntimeException <init> ()V
                  return
                .end
                .class package q/HiddenObj 52
                .method public <init> ()V
                  aload_0
                  invokespecial java/lang/Object <init> ()V
                  return
                .end
                .class q/PublicExn 52
                .super java/lang/RuntimeException
                .method public <init> ()V
                  aload_0
                  invokespecial java/lang/RuntimeException <init> ()V
                  return
                .end
                .class p/A 52
                .method public static exn ()V
                  new q/HiddenExn
                  dup
                  invokespecial q/HiddenExn <init> ()V
                  athrow
                .end
                .method public static exnDropped ()I
                  new q/HiddenExn
                  pop
                  iconst_1
                  ireturn
                .end
                .method public static obj ()I
                  new q/HiddenObj
                  dup
                  invokespecial q/HiddenObj <init> ()V
                  pop
                  iconst_1
                  ireturn
                .end
                .method public static objDropped ()I
                  new q/HiddenObj
                  pop
                  iconst_1
                  ireturn
                .end
                .method public static publicExn ()V
                  new q/PublicExn
                  dup
                  invokespecial q/PublicExn <init> ()V
                  athrow
                .end
                """));
        assertEquals("throws java.lang.IllegalAccessError", jvm(b, "p.A#exn()V"));
        assertEquals("throws java.lang.IllegalAccessError", jvm(b, "p.A#exnDropped()I"));
        assertEquals("throws java.lang.IllegalAccessError", jvm(b, "p.A#obj()I"));
        assertEquals("throws java.lang.IllegalAccessError", jvm(b, "p.A#objDropped()I"));
        assertEquals(List.of("UNSUPPORTED_INSN:new@0", "UNKNOWN_EXTERNAL:q.HiddenExn#<init>()V@4"), reasons(b, "p.A#exn()V"));
        assertEquals(List.of("UNSUPPORTED_INSN:new@0"), reasons(b, "p.A#exnDropped()I"));
        assertEquals(List.of("UNSUPPORTED_INSN:new@0", "UNKNOWN_EXTERNAL:q.HiddenObj#<init>()V@4"), reasons(b, "p.A#obj()I"));
        assertEquals(List.of("UNSUPPORTED_INSN:new@0"), reasons(b, "p.A#objDropped()I"));
        assertEquals("throws q.PublicExn", jvm(b, "p.A#publicExn()V"));
        assertEquals("0: throw q.PublicExn -> exit\n", lift(b, "p.A#publicExn()V"));
    }

    // ---- the chain of a modeled class is loaded and its constructors run on the JVM: they must link

    @Test
    void aClassWhoseSuperclassOrWhoseSuperConstructorDoesNotLinkIsNoModeledClass() throws Exception {
        Built b = Built.javac(Listing.assemble("""
                .class p/OnlyDefault 52
                .super java/lang/RuntimeException
                .method public <init> ()V
                  aload_0
                  invokespecial java/lang/RuntimeException <init> ()V
                  return
                .end
                .class p/NeedsText 52
                .super p/OnlyDefault
                .method public <init> (Ljava/lang/String;)V
                  aload_0
                  aload_1
                  invokespecial p/OnlyDefault <init> (Ljava/lang/String;)V
                  return
                .end
                .class final p/Closed 52
                .super java/lang/RuntimeException
                .method public <init> ()V
                  aload_0
                  invokespecial java/lang/RuntimeException <init> ()V
                  return
                .end
                .class p/UnderFinal 52
                .super p/Closed
                .method public <init> ()V
                  aload_0
                  invokespecial p/Closed <init> ()V
                  return
                .end
                .class package q/Base 52
                .super java/lang/RuntimeException
                .method public <init> ()V
                  aload_0
                  invokespecial java/lang/RuntimeException <init> ()V
                  return
                .end
                .class p/UnderHidden 52
                .super q/Base
                .method public <init> ()V
                  aload_0
                  invokespecial q/Base <init> ()V
                  return
                .end
                .class p/Locked 52
                .super java/lang/RuntimeException
                .method private <init> ()V
                  aload_0
                  invokespecial java/lang/RuntimeException <init> ()V
                  return
                .end
                .class p/UnderLocked 52
                .super p/Locked
                .method public <init> ()V
                  aload_0
                  invokespecial p/Locked <init> ()V
                  return
                .end
                .class p/Guarded 52
                .super java/lang/RuntimeException
                .method protected <init> ()V
                  aload_0
                  invokespecial java/lang/RuntimeException <init> ()V
                  return
                .end
                .class q/OverGuarded 52
                .super p/Guarded
                .method public <init> ()V
                  aload_0
                  invokespecial p/Guarded <init> ()V
                  return
                .end
                .class p/CallNeedsText 52
                .method public static run ()V
                  new p/NeedsText
                  dup
                  ldc "m"
                  invokespecial p/NeedsText <init> (Ljava/lang/String;)V
                  athrow
                .end
                .class p/CallUnderFinal 52
                .method public static run ()V
                  new p/UnderFinal
                  dup
                  invokespecial p/UnderFinal <init> ()V
                  athrow
                .end
                .class p/CallUnderHidden 52
                .method public static run ()V
                  new p/UnderHidden
                  dup
                  invokespecial p/UnderHidden <init> ()V
                  athrow
                .end
                .class p/CallUnderLocked 52
                .method public static run ()V
                  new p/UnderLocked
                  dup
                  invokespecial p/UnderLocked <init> ()V
                  athrow
                .end
                .class p/CallOverGuarded 52
                .method public static run ()V
                  new q/OverGuarded
                  dup
                  invokespecial q/OverGuarded <init> ()V
                  athrow
                .end
                """));
        // the constructor of NeedsText calls OnlyDefault.<init>(String), which OnlyDefault does not declare
        assertEquals("throws java.lang.NoSuchMethodError", jvm(b, "p.CallNeedsText#run()V"));
        assertEquals("UNSUPPORTED_TYPE:Lp/NeedsText;", reasons(b, "p.CallNeedsText#run()V").get(0).replaceAll("@.*", ""));
        // a final superclass: the class does not load (IncompatibleClassChangeError); a superclass that is not accessible: IllegalAccessError (the
        // verifier of the caller loads the class that the athrow names, so the caller does not link at all)
        assertEquals("does not link: java.lang.IncompatibleClassChangeError", jvm(b, "p.CallUnderFinal#run()V"));
        assertEquals("UNSUPPORTED_TYPE:Lp/UnderFinal;", reasons(b, "p.CallUnderFinal#run()V").get(0).replaceAll("@.*", ""));
        assertEquals("does not link: java.lang.IllegalAccessError", jvm(b, "p.CallUnderHidden#run()V"));
        assertEquals("UNSUPPORTED_TYPE:Lp/UnderHidden;", reasons(b, "p.CallUnderHidden#run()V").get(0).replaceAll("@.*", ""));
        // a private constructor of the superclass: IllegalAccessError when the constructor runs
        assertEquals("throws java.lang.IllegalAccessError", jvm(b, "p.CallUnderLocked#run()V"));
        assertEquals("UNSUPPORTED_TYPE:Lp/UnderLocked;", reasons(b, "p.CallUnderLocked#run()V").get(0).replaceAll("@.*", ""));
        // a protected constructor of a superclass in another package is callable by the subclass's own constructor (JVMS 5.4.4): modeled
        assertEquals("throws q.OverGuarded", jvm(b, "p.CallOverGuarded#run()V"));
        assertEquals("0: throw q.OverGuarded -> exit\n", lift(b, "p.CallOverGuarded#run()V"));
    }

    // ---- finding 8: a checkcast resolves its class, which must be accessible to the caller

    @Test
    void aCastToAClassThatIsNotAccessibleIsRefusedAndANullPassesAnyCast() throws Exception {
        Built b = Built.javac(Listing.assemble("""
                .class package q/Hidden 52
                .method public <init> ()V
                  aload_0
                  invokespecial java/lang/Object <init> ()V
                  return
                .end
                .class q/Sub 52
                .super q/Hidden
                .method public <init> ()V
                  aload_0
                  invokespecial q/Hidden <init> ()V
                  return
                .end
                .class p/Base 52
                .method public <init> ()V
                  aload_0
                  invokespecial java/lang/Object <init> ()V
                  return
                .end
                .class p/Derived 52
                .super p/Base
                .method public <init> ()V
                  aload_0
                  invokespecial p/Base <init> ()V
                  return
                .end
                .class p/A 52
                .method public static hidden ()I
                  new q/Sub
                  dup
                  invokespecial q/Sub <init> ()V
                  astore_0
                  aload_0
                  checkcast q/Hidden
                  pop
                  iconst_1
                  ireturn
                .end
                .method public static samePackage ()I
                  new p/Derived
                  dup
                  invokespecial p/Derived <init> ()V
                  astore_0
                  aload_0
                  checkcast p/Base
                  pop
                  iconst_1
                  ireturn
                .end
                .method public static nullCast ()I
                  aconst_null
                  checkcast q/Hidden
                  pop
                  iconst_1
                  ireturn
                .end
                .method public static hiddenArray ()I
                  aconst_null
                  checkcast [Lq/Hidden;
                  pop
                  iconst_1
                  ireturn
                .end
                """));
        assertEquals("throws java.lang.IllegalAccessError", jvm(b, "p.A#hidden()I"));
        assertEquals(List.of("UNSUPPORTED_INSN:checkcast@9"), reasons(b, "p.A#hidden()I"));
        assertEquals("returns 1", jvm(b, "p.A#samePackage()I"));
        assertEquals("0: t1 := new p.Derived; call p.Derived#<init>()V(t1); l0 := t1; return 1 -> exit\n", lift(b, "p.A#samePackage()I"));
        // the JVM resolves the class of a cast only for an object that is not null
        assertEquals("returns 1", jvm(b, "p.A#nullCast()I"));
        assertEquals("0: return 1 -> exit\n", lift(b, "p.A#nullCast()I"));
        assertEquals("returns 1", jvm(b, "p.A#hiddenArray()I"));
        assertEquals("0: return 1 -> exit\n", lift(b, "p.A#hiddenArray()I"));
    }

    // ---- the premise of L35's constructors for the twelve classes the lifter does not read

    @Test
    void theTwelvePredefinedClassesAreConcretePublicAndDeclareBothModeledConstructorsPublic() throws Exception {
        assertEquals(12, World.PREDEFINED.size());
        for (String name : World.PREDEFINED) {
            Class<?> c = Class.forName(World.binary(name));
            assertTrue(Modifier.isPublic(c.getModifiers()) && !Modifier.isAbstract(c.getModifiers()), name);
            assertTrue(Modifier.isPublic(c.getConstructor().getModifiers()), name + "()");
            assertTrue(Modifier.isPublic(c.getConstructor(String.class).getModifiers()), name + "(String)");
            // the constructors of the chain of a predefined class run no code of the user's that the model would miss, but through fillInStackTrace()
            // (an analysed class cannot override a method of these classes but that one: the others the constructors call are not virtual)
        }
    }

    // ---- round 2, finding 9: the itf flag of an invokespecial of an <init> (an InterfaceMethodref names a class: IncompatibleClassChangeError)

    private static final String ITF = """
            .class p/E 52
            .super java/lang/RuntimeException
            .method public <init> ()V
              aload_0
              invokespecial java/lang/RuntimeException <init> ()V
              return
            .end
            .class p/F 52
            .super java/lang/RuntimeException
            .method public <init> ()V
              aload_0
              invokespecial java/lang/RuntimeException <init> ()V itf
              return
            .end
            .class p/P 52
            .method public <init> ()V
              aload_0
              invokespecial java/lang/Object <init> ()V itf
              return
            .end
            .class p/O 52
            .method public <init> ()V
              aload_0
              invokespecial java/lang/Object <init> ()V
              return
            .end
            .class p/A 52
            .method public static predef ()V
              new java/lang/RuntimeException
              dup
              invokespecial java/lang/RuntimeException <init> ()V itf
              athrow
            .end
            .method public static analysed ()V
              new p/E
              dup
              invokespecial p/E <init> ()V itf
              athrow
            .end
            .method public static control ()V
              new p/E
              dup
              invokespecial p/E <init> ()V
              athrow
            .end
            .method public static chain ()V
              new p/F
              dup
              invokespecial p/F <init> ()V
              athrow
            .end
            .method public static objNoop ()I
              new p/P
              dup
              invokespecial p/P <init> ()V
              pop
              iconst_1
              ireturn
            .end
            .method public static objCall ()I
              new p/O
              dup
              invokespecial p/O <init> ()V itf
              pop
              iconst_1
              ireturn
            .end
            .method public static objControl ()I
              new p/O
              dup
              invokespecial p/O <init> ()V
              pop
              iconst_1
              ireturn
            .end
            """;

    @Test
    void anInterfaceMethodrefOfAConstructorIsAnIncompatibleClassChangeErrorAndTheCallHasNoModel() throws Exception {
        Built b = Built.javac(Listing.assemble(ITF));
        String ichg = "throws java.lang.IncompatibleClassChangeError";
        // the constructor of a predefined class and of an analysed modeled class, named through an InterfaceMethodref
        assertEquals(ichg, jvm(b, "p.A#predef()V"));
        assertEquals(List.of("UNKNOWN_EXTERNAL:java.lang.RuntimeException#<init>()V", "UNSUPPORTED_INSN:athrow"), codes(reasons(b, "p.A#predef()V")));
        assertEquals(ichg, jvm(b, "p.A#analysed()V"));
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.E#<init>()V", "UNSUPPORTED_INSN:athrow"), codes(reasons(b, "p.A#analysed()V")));
        // the same method with the flag cleared is the exception that the JVM throws
        assertEquals("throws p.E", jvm(b, "p.A#control()V"));
        assertEquals("0: throw p.E -> exit\n", lift(b, "p.A#control()V"));
        // the flag inside E's own constructor: its call of the superclass's is no trivial constructor, so F is no modeled exception class
        assertEquals(ichg, jvm(b, "p.A#chain()V"));
        assertEquals(List.of("UNSUPPORTED_TYPE:Lp/F;", "UNKNOWN_EXTERNAL:p.F#<init>()V"), codes(reasons(b, "p.A#chain()V")));
    }

    @Test
    void anInterfaceMethodrefOfObjectInitIsNoNoopAndAnObjectConstructorWithTheFlagIsNotLinked() throws Exception {
        Built b = Built.javac(Listing.assemble(ITF));
        // P's constructor calls Object.<init> with the flag: the JVM throws at the `new`; the call is not the no-op, so P's constructor has no model
        assertEquals("throws java.lang.IncompatibleClassChangeError", jvm(b, "p.A#objNoop()I"));
        assertEquals(List.of("UNKNOWN_EXTERNAL:java.lang.Object#<init>()V"), codes(reasons(b, "p.P#<init>()V")));
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.P#<init>()V"), codes(reasons(b, "p.A#objNoop()I")));
        // the caller's call of O's constructor with the flag: L19 (a), as before
        assertEquals("throws java.lang.IncompatibleClassChangeError", jvm(b, "p.A#objCall()I"));
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.O#<init>()V"), codes(reasons(b, "p.A#objCall()I")));
        assertEquals("returns 1", jvm(b, "p.A#objControl()I"));
        assertEquals("0: t1 := new p.O; call p.O#<init>()V(t1); return 1 -> exit\n", lift(b, "p.A#objControl()I"));
    }

    // ---- round 2, finding 10: a checkcast of a value that the analysis types with an interface (the verifier checked nothing: A12)

    private static final String IFACE_CAST = """
            .class interface abstract p/J 52
            .class interface abstract p/I 52
            .implements p/J
            .class p/Foo 52
            .method public <init> ()V
              aload_0
              invokespecial java/lang/Object <init> ()V
              return
            .end
            .class p/Impl 52
            .implements p/I
            .method public <init> ()V
              aload_0
              invokespecial java/lang/Object <init> ()V
              return
            .end
            .class p/Holder 52
            .field public f Lp/I;
            .method public <init> ()V
              aload_0
              invokespecial java/lang/Object <init> ()V
              return
            .end
            .class p/A 52
            .method public static viaField ()I
              new p/Holder
              dup
              invokespecial p/Holder <init> ()V
              astore_0
              aload_0
              new p/Foo
              dup
              invokespecial p/Foo <init> ()V
              putfield p/Holder f Lp/I;
              aload_0
              getfield p/Holder f Lp/I;
              checkcast p/J
              pop
              iconst_1
              ireturn
            .end
            .method public static castSame ()I
              new p/Holder
              dup
              invokespecial p/Holder <init> ()V
              astore_0
              aload_0
              new p/Foo
              dup
              invokespecial p/Foo <init> ()V
              putfield p/Holder f Lp/I;
              aload_0
              getfield p/Holder f Lp/I;
              checkcast p/I
              pop
              iconst_1
              ireturn
            .end
            .method public static toObject ()I
              new p/Holder
              dup
              invokespecial p/Holder <init> ()V
              astore_0
              aload_0
              new p/Foo
              dup
              invokespecial p/Foo <init> ()V
              putfield p/Holder f Lp/I;
              aload_0
              getfield p/Holder f Lp/I;
              checkcast java/lang/Object
              pop
              iconst_1
              ireturn
            .end
            .method public static viaParam (Lp/I;)I
              aload_0
              checkcast p/J
              pop
              iconst_1
              ireturn
            .end
            .method public static drive ()I
              new p/Foo
              dup
              invokespecial p/Foo <init> ()V
              invokestatic p/A viaParam (Lp/I;)I
              ireturn
            .end
            .method public static viaArray ([Lp/I;)I
              aload_0
              checkcast [Lp/J;
              pop
              iconst_1
              ireturn
            .end
            .method public static driveArray ()I
              iconst_1
              anewarray p/Foo
              invokestatic p/A viaArray ([Lp/I;)I
              ireturn
            .end
            .method public static viaClass ()I
              new p/Impl
              dup
              invokespecial p/Impl <init> ()V
              checkcast p/J
              pop
              iconst_1
              ireturn
            .end
            """;

    @Test
    void aCheckcastOfAnInterfaceTypedValueCanThrowForEveryClassButObject() throws Exception {
        Built b = Built.javac(Listing.assemble(IFACE_CAST));
        String cce = "throws java.lang.ClassCastException";
        // a Foo implements nothing, and the verifier takes it for an I in the field and for the parameter; every cast but the one to Object fails
        assertEquals(cce, jvm(b, "p.A#viaField()I"));
        assertEquals(cce, jvm(b, "p.A#castSame()I"));
        assertEquals(cce, jvm(b, "p.A#drive()I"));
        assertEquals(cce, jvm(b, "p.A#driveArray()I")); // an array of an interface is no better: a Foo[] is an I[] to the verifier
        assertEquals("returns 1", jvm(b, "p.A#toObject()I"));
        assertEquals("returns 1", jvm(b, "p.A#viaClass()I"));
        for (String id : List.of("p.A#viaField()I", "p.A#castSame()I", "p.A#viaParam(Lp/I;)I")) {
            assertTrue(codes(reasons(b, id)).contains("UNSUPPORTED_INSN:checkcast"), id + ": " + reasons(b, id));
        }
        // a cast to Object cannot throw, and a value that the analysis types with the class Impl is an Impl (the verifier checks classes)
        lift(b, "p.A#toObject()I");
        lift(b, "p.A#viaClass()I");
    }

    @Test
    void theRuleOfCastsByTheTypeOfTheOperandForInterfacesAndTheirArrays() throws Exception {
        Built b = Built.javac(Listing.assemble(IFACE_CAST));
        World world = new World(b.classPath(), true);
        String[][] cannotThrow = {
            {"Lp/I;", "java/lang/Object"}, {"Lp/Impl;", "p/I"}, {"Lp/Impl;", "p/J"}, {"Lp/Impl;", "p/Impl"}, {"Lp/Impl;", "java/lang/Object"},
            {"[Lp/I;", "[Ljava/lang/Object;"}, {"[Lp/I;", "java/lang/Cloneable"}, {"[Lp/I;", "java/io/Serializable"}, {"[[Lp/I;", "[Ljava/lang/Object;"},
            {"[Lp/Impl;", "[Lp/Impl;"}, {"[Lp/Impl;", "[Lp/J;"}, {"[I", "[I"}, {"[[I", "[Ljava/lang/Object;"}, {"[Ljava/lang/Object;", "[Ljava/lang/Object;"},
            {"[Ljava/lang/String;", "[Ljava/lang/Object;"},
        };
        for (String[] c : cannotThrow) {
            assertTrue(TypeAnalysis.castCannotThrow(world, "p/A", org.objectweb.asm.Type.getType(c[0]), c[1]), c[0] + " to " + c[1]);
        }
        String[][] canThrow = {
            {"Lp/I;", "p/I"}, {"Lp/I;", "p/J"}, {"Lp/I;", "p/Foo"}, {"Lp/I;", "p/Impl"},
            {"[Lp/I;", "[Lp/I;"}, {"[Lp/I;", "[Lp/J;"}, {"[[Lp/I;", "[[Lp/I;"}, {"[[Lp/I;", "[[Lp/J;"}, {"[Lp/I;", "[Lp/Foo;"},
            {"[Ljava/lang/Comparable;", "[Ljava/lang/Comparable;"}, // a platform interface is an interface too
        };
        for (String[] c : canThrow) {
            assertTrue(!TypeAnalysis.castCannotThrow(world, "p/A", org.objectweb.asm.Type.getType(c[0]), c[1]), c[0] + " to " + c[1]);
        }
    }

    private static List<String> codes(List<String> reasons) {
        return reasons.stream().map(r -> r.contains("@") ? r.substring(0, r.lastIndexOf('@')) : r).toList();
    }
}
