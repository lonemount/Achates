package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import java.io.*;
import java.lang.reflect.*;
import java.net.*;
import java.nio.file.*;
import java.util.*;
import java.util.function.*;
import java.util.jar.*;
import org.junit.jupiter.api.*;
import org.junit.jupiter.api.io.TempDir;
import org.objectweb.asm.*;

@Tag("fast")
class MutationKeepShapeTest {
    @TempDir Path scratch;
    Path repo;
    URLClassLoader loader;
    Class<?> reader, keep, shape;
    Map<String,Object> baseline;
    byte[] judge;
    @BeforeEach void setup() throws Exception {
        repo = FixturesCommand.findRoot(Path.of("").toAbsolutePath()); Path cp = Files.createDirectory(scratch.resolve("checks"));
        var args = new ArrayList<>(List.of("--release","21","-d",cp.toString()));
        for (String source : List.of("ClassFiles","References","KeyCode","ShapeCode","KeepCode")) args.add(repo.resolve("mutation/"+source+".java").toString());
        assertEquals(0,javax.tools.ToolProvider.getSystemJavaCompiler().run(null,null,null,args.toArray(String[]::new)));
        loader = new URLClassLoader(new URL[]{cp.toUri().toURL()},ClassLoader.getPlatformClassLoader());
        reader = loader.loadClass("ClassFiles"); keep = loader.loadClass("KeepCode"); shape = loader.loadClass("ShapeCode");
        baseline = classes();
        Path cli;
        try (var files = Files.list(repo.resolve("frontend/cli/build/install/achates/lib"))) {
            cli = files.filter(p -> p.getFileName().toString().matches("cli-[^/]*\\.jar")).findFirst().orElseThrow();
        }
        try (var jar = new JarFile(cli.toFile()); var in = jar.getInputStream(jar.getJarEntry("achates/cli/EvidenceJudge.class"))) { judge = in.readAllBytes(); }
    }
    @AfterEach void close() throws Exception { if (loader != null) loader.close(); }
    Object call(Class<?> cls, String name, Object... args) throws Exception {
        Method method = Arrays.stream(cls.getMethods()).filter(m -> m.getName().equals(name)).findFirst().orElseThrow();
        try { return method.invoke(null,args); }
        catch (InvocationTargetException e) { if (e.getCause() instanceof Exception cause) throw cause; throw e; }
    }
    @SuppressWarnings("unchecked") Map<String,Object> classes() throws Exception { return (Map<String,Object>)call(shape,"classes",repo.resolve("frontend/cli/build/install/achates/lib")); }
    Object parse(byte[] bytes) throws Exception { return call(reader,"parse",bytes); }
    Object declaration() throws Exception { return call(loader.loadClass("References"),"declaration",repo.resolve("mutation/brackets.tsv")); }
    @SuppressWarnings("unchecked") Map<Object,Object> selected(Map<String,Object> classes) throws Exception {
        // Shape checks all loaded owners; M's input is the CLI jar alone, as KeepCode.main supplies it.
        Map<String,Object> cli = new TreeMap<>();
        classes.forEach((name,cls) -> { if (name.startsWith("achates/cli/")) cli.put(name,cls); });
        return (Map<Object,Object>)call(keep,"methods",cli,Set.of("DocumentDerivation","ExtractionMemo","GoldenIr","Lifting","NearMissCommand","NodeFailures","PackagePlan"));
    }
    List<?> field(Object result, String field) throws Exception { return (List<?>)result.getClass().getMethod(field).invoke(result); }
    byte[] change(UnaryOperator<ClassVisitor> visitor) {
        var writer = new ClassWriter(0); new ClassReader(judge).accept(visitor.apply(writer),0); return writer.toByteArray();
    }
    Map<String,Object> withJudge(byte[] bytes) throws Exception {
        var out = new TreeMap<>(baseline); out.put("achates/cli/EvidenceJudge",parse(bytes)); return out;
    }
    @Test void actualMIncludesTheImageKeyHelperAndNopIsRedWhileDebugAndJudgmentOutsideMStayOut() throws Exception {
        var a = selected(baseline);
        assertEquals(Set.of(
                "achates/cli/EvidenceJudge.run(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lachates/evidence/MonitorRun$Options;)Lachates/evidence/MonitorRun$Result;",
                "achates/cli/EvidenceJudge.read([BLjava/util/List;)Lachates/evidence/MonitorRun$Result;",
                "achates/cli/EvidenceJudge.write(Lachates/evidence/MonitorRun$Result;)[B",
                "achates/cli/EvidenceJudge.witnessKey(" + "Ljava/lang/String;".repeat(6) + ")Lachates/verify/CacheKey;"),
                a.keySet().stream().map(Object::toString).collect(java.util.stream.Collectors.toSet()));
        for (String target : List.of("run", "witnessKey")) {
          byte[] nop = change(writer -> new ClassVisitor(Opcodes.ASM9,writer) {
            public MethodVisitor visitMethod(int flags,String name,String desc,String sig,String[] exceptions) {
                MethodVisitor mv = super.visitMethod(flags,name,desc,sig,exceptions);
                return name.equals(target) ? new MethodVisitor(Opcodes.ASM9,mv) { public void visitCode() { super.visitCode(); super.visitInsn(Opcodes.NOP); } } : mv;
            }
          });
          List<?> differences = (List<?>)call(keep,"compare",a,selected(withJudge(nop)));
          assertTrue(differences.stream().anyMatch(s -> s.toString().contains("EvidenceJudge." + target) && s.toString().contains("instruction 0")),differences.toString());
        }
        byte[] debug = change(writer -> new ClassVisitor(Opcodes.ASM9,writer) { public void visitSource(String source,String debug) { super.visitSource("Different.java",debug); } });
        assertEquals(List.of(),call(keep,"compare",a,selected(withJudge(debug))));
        byte[] outside = change(writer -> new ClassVisitor(Opcodes.ASM9,writer) {
            public MethodVisitor visitMethod(int flags,String name,String desc,String sig,String[] exceptions) {
                MethodVisitor mv = super.visitMethod(flags,name,desc,sig,exceptions);
                return name.equals("check") ? new MethodVisitor(Opcodes.ASM9,mv) { public void visitCode() { super.visitCode(); super.visitInsn(Opcodes.NOP); } } : mv;
            }
        });
        assertEquals(List.of(),call(keep,"compare",a,selected(withJudge(outside))));
    }
    @Test void targetClassShapePlantsAreBothRedAndStopsAndMethodAccessIsRed() throws Exception {
        for (String kind : List.of("not-final","interface","parent","sealed")) {
            byte[] bytes = change(writer -> new ClassVisitor(Opcodes.ASM9,writer) {
                public void visit(int version,int flags,String name,String sig,String parent,String[] interfaces) {
                    super.visit(version,kind.equals("not-final") ? flags & ~Opcodes.ACC_FINAL : flags,name,sig,
                            kind.equals("parent") ? "java/lang/Thread" : parent,kind.equals("interface") ? new String[]{"java/lang/Runnable"} : interfaces);
                }
                public void visitEnd() { if (kind.equals("sealed")) super.visitPermittedSubclass("achates/cli/ChildPlant"); super.visitEnd(); }
            });
            Object result = call(shape,"check",baseline,withJudge(bytes),declaration());
            assertFalse(field(result,"differences").isEmpty(),kind); assertFalse(field(result,"stops").isEmpty(),kind);
        }
        byte[] flags = change(writer -> new ClassVisitor(Opcodes.ASM9,writer) {
            public MethodVisitor visitMethod(int access,String name,String desc,String sig,String[] exceptions) {
                return super.visitMethod(name.equals("run") ? (access & ~Opcodes.ACC_PRIVATE) | Opcodes.ACC_PUBLIC : access,name,desc,sig,exceptions);
            }
        });
        assertFalse(field(call(shape,"check",baseline,withJudge(flags),declaration()),"differences").isEmpty());
    }
    @Test void b8KeepingALimitEndedWitnessChangesMsRunInstructions() throws Exception {
        int[] planted={0};
        byte[] bytes=change(writer -> new ClassVisitor(Opcodes.ASM9,writer) {
            public MethodVisitor visitMethod(int flags,String name,String desc,String sig,String[] exceptions) {
                MethodVisitor mv=super.visitMethod(flags,name,desc,sig,exceptions);
                return name.equals("run") ? new MethodVisitor(Opcodes.ASM9,mv) {
                    public void visitLdcInsn(Object value) {
                        if(value.equals("did not finish")) { planted[0]++; value="did not finish!"; }
                        super.visitLdcInsn(value);
                    }
                } : mv;
            }
        });
        assertEquals(1,planted[0]);
        List<?> differences=(List<?>)call(keep,"compare",selected(baseline),selected(withJudge(bytes)));
        assertTrue(differences.stream().anyMatch(s -> s.toString().contains("EvidenceJudge.run") && s.toString().contains("instruction")),differences.toString());
    }
    static class Synthetic extends Attribute {
        Synthetic() { super("Synthetic"); }
        protected ByteVector write(ClassWriter cw,byte[] code,int length,int stack,int locals) { return new ByteVector(); }
    }
    @Test void bracketAccessBridgeAndSyntheticAttributeAreStopsAndMissingOwnerStops() throws Exception {
        for (String kind : List.of("access","bridge","synthetic-attribute")) {
            byte[] bytes = change(writer -> new ClassVisitor(Opcodes.ASM9,writer) {
                public MethodVisitor visitMethod(int access,String name,String desc,String sig,String[] exceptions) {
                    if (name.equals("bracketRun")) {
                        if (kind.equals("access")) access = (access & ~Opcodes.ACC_PRIVATE) | Opcodes.ACC_PUBLIC;
                        if (kind.equals("bridge")) access |= Opcodes.ACC_BRIDGE;
                    }
                    MethodVisitor mv = super.visitMethod(access,name,desc,sig,exceptions);
                    if (name.equals("bracketRun") && kind.equals("synthetic-attribute")) mv.visitAttribute(new Synthetic());
                    return mv;
                }
            });
            assertFalse(field(call(shape,"check",baseline,withJudge(bytes),declaration()),"stops").isEmpty(),kind);
        }
        var missing = new TreeMap<>(baseline); missing.remove("achates/cli/EvidenceJudge");
        assertThrows(IOException.class,() -> call(shape,"check",baseline,missing,declaration()));
    }
    byte[] poolPlant(boolean wide) {
        var writer = new ClassWriter(0);
        if (wide) for (int i = 0; writer.newConst("unreached"+i) < 256; i++) { }
        writer.visit(Opcodes.V21,Opcodes.ACC_FINAL,"achates/cli/PoolPlant",null,"java/lang/Object",null);
        var method = writer.visitMethod(Opcodes.ACC_PUBLIC|Opcodes.ACC_STATIC,"run","()V",null,null); method.visitCode();
        method.visitInsn(Opcodes.ICONST_0); method.visitVarInsn(Opcodes.ISTORE,300); method.visitIincInsn(300,-300);
        method.visitVarInsn(Opcodes.ILOAD,300); method.visitInsn(Opcodes.POP);
        method.visitTypeInsn(Opcodes.NEW,"achates/verify/CacheKey"); method.visitInsn(Opcodes.DUP);
        method.visitMethodInsn(Opcodes.INVOKESPECIAL,"achates/verify/CacheKey","<init>","()V",false); method.visitInsn(Opcodes.POP);
        method.visitLdcInsn("own constant"); method.visitInsn(Opcodes.POP); method.visitInsn(Opcodes.RETURN);
        method.visitMaxs(2,301); method.visitEnd(); writer.visitEnd(); return writer.toByteArray();
    }
    @Test void constantPoolIndexAndLdcWidthChangesPreserveResolvedInstructionsAndWideOperands() throws Exception {
        var a = selected(Map.of("achates/cli/PoolPlant",parse(poolPlant(false))));
        var b = selected(Map.of("achates/cli/PoolPlant",parse(poolPlant(true))));
        assertEquals(1,a.size()); assertEquals(List.of(),call(keep,"compare",a,b));
        assertTrue(a.values().toString().contains("opcode=132, operands=[300, -300]"),a.toString());
    }
}
