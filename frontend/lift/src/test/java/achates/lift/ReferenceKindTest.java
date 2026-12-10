package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertInstanceOf;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.analysis.BasicValue;
import org.objectweb.asm.tree.analysis.Frame;

/**
 * A reference is compared by kind (a reference is a reference), never by class ({@code docs/ir-spec.md} L15, section 7 step 3, the
 * paragraph after L12's list): since L19, a static call that fits 2.2 lets a reference reach step 3's analysis (a result passed on to
 * the next call, or held across a join), and the classes it names are classes of the run, which the tool's own class loader does not
 * have. The analysis must not ask it for one: the verdict of a method may not depend on which classes the tool happens to carry, and a
 * class that HotSpot verified is never a failure of the tool for what its types are called. These are the shapes of the reviewer's
 * {@code RefArgument.java} and {@code RefJoin.java} (M2-T1e, round 2), in the lifter alone and in the document.
 */
@Tag("fast")
class ReferenceKindTest {
    private static final String ARGUMENT = """
            package p;
            public class RefArgument {
                static Thing make(int x) { return null; }
                static Sub makeSub(int x) { return null; }
                static void use(Object o) { }
                static void useBase(Base b) { }
                static void useThing(Thing t) { }
                static int toObject(int x) { use(make(x)); return x; }
                static int subToBase(int x) { useBase(makeSub(x)); return x; }
                static int exactType(int x) { useThing(make(x)); return x; }
                static int jdkToObject(int x) { use(Integer.valueOf(x)); return x; }
                static int plain(int x) { return x + 1; }
                static class Thing {}
                static class Base {}
                static class Sub extends Base {}
            }
            """;

    private static final String JOIN = """
            package p;
            public class RefJoin {
                static Thing make(int x) { return null; }
                static Other makeOther(int x) { return null; }
                static void use(Object o) { }
                static void useThing(Thing t) { }
                static int joinTwo(int x) { use(x > 0 ? make(x) : makeOther(x)); return x; }
                static int joinJdk(int x) { use(x > 0 ? make(x) : String.valueOf(x)); return x; }
                static int joinSame(int x) { useThing(x > 0 ? make(x) : make(-x)); return x; }
                static int joinJdkOnly(int x) { use(x > 0 ? Integer.valueOf(x) : String.valueOf(x)); return x; }
                static int plain(int x) { return x + 1; }
                static class Thing {}
                static class Other {}
            }
            """;

    /** A class of the run that has the name of a class of the tool (ASM's {@code Type}, which is final and has no such subclass). */
    private static final String NAMED_LIKE_THE_TOOLS = """
            package org.objectweb.asm;
            public class Clash {
                static Type make(int x) { return null; }
                static Sub makeSub(int x) { return null; }
                static void use(Object o) { }
                static void useType(Type t) { }
                static int ofTool(int x) { use(make(x)); return x; }
                static int ofToolExact(int x) { useType(make(x)); return x; }
                static int joined(int x) { use(x > 0 ? make(x) : makeSub(x)); return x; }
                static class Sub {}
            }
            """;

    private static String id(String className, String name, String desc) {
        return className + "#" + name + desc;
    }

    /** The reasons of one method of the block form, each as {@code CODE[:detail][@offset]}. */
    private static List<String> reasons(BlockForm.Method m) {
        List<String> out = new ArrayList<>();
        for (Ir.Reason r : assertInstanceOf(BlockForm.Refused.class, m).record().reasons()) {
            out.add(r.code() + r.detail().map(d -> ":" + d).orElse("") + r.at().map(a -> "@" + a).orElse(""));
        }
        return out;
    }

    private static BlockForm.Method method(List<BlockForm.Method> run, String id) {
        return run.stream().filter(m -> m.id().equals(id)).findFirst().orElseThrow(() -> new AssertionError(id + " is not in the run"));
    }

    private static List<BlockForm.Method> run(Map<String, byte[]> classes, String... entries) throws Exception {
        return Lifter.liftBlocks(ClassPath.ofClasses(classes), List.of(entries), Ir.Compiler.javac, true, Lifter.Dialect.M3);
    }

    @Test
    void aReferencePassedToAParameterOfAnotherClassIsNotAFailureAndHasItsRecord() throws Exception {
        Map<String, byte[]> classes = Compile.java("p.RefArgument", ARGUMENT);
        String c = "p.RefArgument";
        List<BlockForm.Method> run = run(classes, id(c, "plain", "(I)I"), id(c, "toObject", "(I)I"), id(c, "subToBase", "(I)I"),
                id(c, "exactType", "(I)I"), id(c, "jdkToObject", "(I)I"));
        assertInstanceOf(BlockForm.Lifted.class, method(run, id(c, "plain", "(I)I")));
        // steps 1 to 3 find nothing (no block starts with a reference); step 4 has one reason for each call whose callee has no model
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.RefArgument#make(I)Lp/RefArgument$Thing;@1", "UNKNOWN_EXTERNAL:p.RefArgument#use(Ljava/lang/Object;)V@4"),
                reasons(method(run, id(c, "toObject", "(I)I"))));
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.RefArgument#makeSub(I)Lp/RefArgument$Sub;@1", "UNKNOWN_EXTERNAL:p.RefArgument#useBase(Lp/RefArgument$Base;)V@4"),
                reasons(method(run, id(c, "subToBase", "(I)I"))));
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.RefArgument#make(I)Lp/RefArgument$Thing;@1", "UNKNOWN_EXTERNAL:p.RefArgument#useThing(Lp/RefArgument$Thing;)V@4"),
                reasons(method(run, id(c, "exactType", "(I)I"))));
        assertEquals(List.of("UNKNOWN_EXTERNAL:java.lang.Integer#valueOf(I)Ljava/lang/Integer;@1", "UNKNOWN_EXTERNAL:p.RefArgument#use(Ljava/lang/Object;)V@4"),
                reasons(method(run, id(c, "jdkToObject", "(I)I"))));
    }

    @Test
    void aReferenceHeldAtAJoinIsTheStackEntryRowWhateverItsClassesAre() throws Exception {
        Map<String, byte[]> classes = Compile.java("p.RefJoin", JOIN);
        String c = "p.RefJoin";
        Map<String, List<String>> expected = new java.util.LinkedHashMap<>();
        expected.put("joinTwo", List.of("UNKNOWN_EXTERNAL:p.RefJoin#make(I)Lp/RefJoin$Thing;@5", "UNKNOWN_EXTERNAL:p.RefJoin#makeOther(I)Lp/RefJoin$Other;@12",
                "UNKNOWN_EXTERNAL:p.RefJoin#use(Ljava/lang/Object;)V@15", "UNSUPPORTED_INSN:invokestatic@15"));
        expected.put("joinJdk", List.of("UNKNOWN_EXTERNAL:p.RefJoin#make(I)Lp/RefJoin$Thing;@5", "UNKNOWN_EXTERNAL:java.lang.String#valueOf(I)Ljava/lang/String;@12",
                "UNKNOWN_EXTERNAL:p.RefJoin#use(Ljava/lang/Object;)V@15", "UNSUPPORTED_INSN:invokestatic@15"));
        expected.put("joinSame", List.of("UNKNOWN_EXTERNAL:p.RefJoin#make(I)Lp/RefJoin$Thing;@5", "UNKNOWN_EXTERNAL:p.RefJoin#make(I)Lp/RefJoin$Thing;@13",
                "UNKNOWN_EXTERNAL:p.RefJoin#useThing(Lp/RefJoin$Thing;)V@16", "UNSUPPORTED_INSN:invokestatic@16"));
        expected.put("joinJdkOnly", List.of("UNKNOWN_EXTERNAL:java.lang.Integer#valueOf(I)Ljava/lang/Integer;@5", "UNKNOWN_EXTERNAL:java.lang.String#valueOf(I)Ljava/lang/String;@12",
                "UNKNOWN_EXTERNAL:p.RefJoin#use(Ljava/lang/Object;)V@15", "UNSUPPORTED_INSN:invokestatic@15"));
        List<String> entries = new ArrayList<>(List.of(id(c, "plain", "(I)I")));
        expected.keySet().forEach(j -> entries.add(id(c, j, "(I)I")));
        List<BlockForm.Method> run = run(classes, entries.toArray(String[]::new));
        assertInstanceOf(BlockForm.Lifted.class, method(run, id(c, "plain", "(I)I")));
        // the row of L15 at the join (the first instruction of the block that the reference enters: the call of `use`) and a reason for each
        // call: the same record for two classes of the run, a class of the run and a JDK class, one class twice and two JDK classes
        expected.forEach((j, reasons) -> assertEquals(reasons, reasons(method(run, id(c, j, "(I)I"))), j));
    }

    @Test
    void aClassOfTheRunNamedLikeAClassOfTheToolIsNotCompared() throws Exception {
        Map<String, byte[]> classes = Compile.java("org.objectweb.asm.Clash", NAMED_LIKE_THE_TOOLS);
        String c = "org.objectweb.asm.Clash";
        List<BlockForm.Method> run = run(classes, id(c, "ofTool", "(I)I"), id(c, "ofToolExact", "(I)I"), id(c, "joined", "(I)I"));
        assertEquals(2, reasons(method(run, id(c, "ofTool", "(I)I"))).size());
        assertEquals(2, reasons(method(run, id(c, "ofToolExact", "(I)I"))).size());
        List<String> joined = reasons(method(run, id(c, "joined", "(I)I")));
        assertTrue(joined.stream().anyMatch(x -> x.startsWith("UNSUPPORTED_INSN:invokestatic@")), joined.toString());
    }

    @Test
    void theAnalysisGivesEveryReferenceTheOneKindAndNothingLoadsAClass() throws Exception {
        Map<String, byte[]> classes = Compile.java("p.RefJoin", JOIN);
        byte[] bytes = classes.get("p.RefJoin");
        ClassNode cn = new ClassNode();
        new ClassReader(bytes).accept(cn, ClassReader.EXPAND_FRAMES);
        MethodNode mn = cn.methods.stream().filter(m -> m.name.equals("joinTwo")).findFirst().orElseThrow();
        String id = id("p.RefJoin", "joinTwo", "(I)I");
        Frame<BasicValue>[] frames = TypeAnalysis.analyze(id, cn, mn);
        TypeAnalysis.crossCheck(id, mn, frames); // the StackMapTable's frame at the join says `Object`: a reference, as the analysis does
        int references = 0;
        for (Frame<BasicValue> f : frames) {
            for (int s = 0; f != null && s < f.getStackSize(); s++) {
                if (TypeAnalysis.kind(f.getStack(s)).isReference()) {
                    references++;
                }
            }
        }
        assertTrue(references >= 3, "the calls' results and the join's entry are references: " + references);
    }
}
