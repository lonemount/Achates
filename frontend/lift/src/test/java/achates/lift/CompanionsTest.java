package achates.lift;

import static org.junit.jupiter.api.Assertions.*;
import achates.ir.Ir;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.function.Consumer;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.*;
import org.objectweb.asm.tree.*;

/** KD2: the additional production has no permission beyond its closed bytes and two-class loader. */
@Tag("fast")
class CompanionsTest implements Opcodes {
    private static final String C = "p/Factory";

    static byte[] companion(String name, int version) {
        ClassWriter w = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        w.visit(version, ACC_PUBLIC | ACC_FINAL, name, null, "java/lang/Object", null);
        MethodVisitor m = w.visitMethod(ACC_PRIVATE, "<init>", "()V", null, null);
        m.visitCode(); m.visitVarInsn(ALOAD, 0); m.visitMethodInsn(INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
        m.visitInsn(RETURN); m.visitMaxs(0,0); m.visitEnd();
        m = w.visitMethod(ACC_PUBLIC | ACC_SYNTHETIC, "<init>", Markers.CONSTRUCTOR, null, null);
        m.visitCode(); m.visitVarInsn(ALOAD, 0); m.visitMethodInsn(INVOKESPECIAL, name, "<init>", "()V", false);
        m.visitInsn(RETURN); m.visitMaxs(0,0); m.visitEnd(); w.visitEnd();
        return w.toByteArray();
    }

    private static Map<String, byte[]> classes(String name, int version, boolean twice) {
        ClassWriter w = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        w.visit(V21, ACC_PUBLIC, "p/T", null, "java/lang/Object", null);
        w.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "Factory", "L"+name+";", null, null).visitEnd();
        w.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "T", "[I", null, null).visitEnd();
        MethodVisitor m = w.visitMethod(ACC_STATIC, "<clinit>", "()V", null, null); m.visitCode();
        for (int i=0;i<(twice?2:1);i++) {
            m.visitTypeInsn(NEW, name); m.visitInsn(DUP); m.visitInsn(ACONST_NULL);
            m.visitMethodInsn(INVOKESPECIAL, name, "<init>", Markers.CONSTRUCTOR, false);
            m.visitFieldInsn(PUTSTATIC, "p/T", "Factory", "L"+name+";");
        }
        m.visitInsn(ICONST_2); m.visitIntInsn(NEWARRAY, T_INT); m.visitFieldInsn(PUTSTATIC,"p/T","T","[I");
        m.visitInsn(RETURN); m.visitMaxs(0,0); m.visitEnd();
        m = w.visitMethod(ACC_PUBLIC|ACC_STATIC,"f","()I",null,null); m.visitCode();
        m.visitFieldInsn(GETSTATIC,"p/T","T","[I"); m.visitInsn(ARRAYLENGTH); m.visitInsn(IRETURN); m.visitMaxs(0,0); m.visitEnd();
        w.visitEnd();
        Map<String,byte[]> out=new LinkedHashMap<>(); out.put("p.T",w.toByteArray()); out.put(name.replace('/','.'),companion(name,version));
        return out;
    }

    private static Map<String,byte[]> change(Map<String,byte[]> classes, String name, Consumer<ClassNode> edit) {
        Map<String,byte[]> out=new LinkedHashMap<>(classes); ClassNode c=new ClassNode(); new ClassReader(out.get(name)).accept(c,0);
        edit.accept(c); ClassWriter w=new ClassWriter(0); c.accept(w); out.put(name,w.toByteArray()); return out;
    }

    @Test void ordinaryAndArbitraryNamesExtractTheSameArrayAndUseFreshBatches() throws Exception {
        for (String name : List.of(C,"p/NotACompanion")) {
            Map<String,byte[]> input=classes(name,V21,false);
            Ir.Document first=ConstantsTest.document(input,"p.T#f()I");
            assertInstanceOf(Ir.Lifted.class,first.methods().getFirst());
            assertEquals(first,ConstantsTest.document(input,"p.T#f()I"));
            assertEquals(1,first.constants().size());
            assertEquals(2,((Ir.ArrayConstant)first.constants().getFirst()).arrays().getLast().elements().size());
        }
    }

    @Test void everyCompanionClauseRefusesBeforeExtraction() throws Exception {
        List<Consumer<ClassNode>> edits=List.of(
            c->c.access &= ~ACC_FINAL,
            c->c.access |= ACC_INTERFACE,
            c->c.superName="p/Missing",
            c->c.interfaces.add("java/lang/Cloneable"),
            c->c.fields.add(new FieldNode(ACC_PRIVATE,"x","I",null,null)),
            c->c.methods.add(new MethodNode(ACC_STATIC,"<clinit>","()V",null,null)),
            c->c.methods.removeFirst(),
            c->c.methods.add(new MethodNode(ACC_PUBLIC,"<init>","(I)V",null,null)),
            c->c.methods.getFirst().instructions.insert(new InsnNode(NOP)),
            c->((MethodInsnNode)c.methods.getLast().instructions.get(1)).owner="java/lang/Object"
        );
        for (Consumer<ClassNode> edit:edits) ConstantsTest.refused(change(classes(C,V21,false),"p.Factory",edit),"p.T#f()I","CLINIT_SIDE_EFFECT");
        ConstantsTest.refused(classes(C,V21,true),"p.T#f()I","CLINIT_SIDE_EFFECT");
        ConstantsTest.refused(change(classes(C,V21,false),"p.T",c->c.fields.getFirst().access &= ~ACC_FINAL),"p.T#f()I","CLINIT_SIDE_EFFECT");
        for (int i=1;i<=4;i++) {
            int inside=i;
            ConstantsTest.refused(change(classes(C,V21,false),"p.T",c->{
                MethodNode m=c.methods.getFirst(); AbstractInsnNode n=m.instructions.get(inside); LabelNode target=new LabelNode();
                m.instructions.insertBefore(n,target); m.instructions.insert(new JumpInsnNode(GOTO,target));
            }),"p.T#f()I","CLINIT_SIDE_EFFECT");
        }
    }

    @Test void companionVersionsUseTheSameRefusalAndTheVerifierChecksItsOtherMethods() throws Exception {
        for (int version:List.of(V1_6, 1<<16|V1_6)) ConstantsTest.refused(classes(C,version,false),"p.T#f()I","VERIFIER_CHOICE");
        for(int version:List.of(V1_5,V1_7)) {
            Map<String,byte[]> input=change(classes(C,version,false),"p.Factory",c->{
                MethodNode m=new MethodNode(ACC_PUBLIC|ACC_STATIC,"branch","(I)I",null,null); LabelNode target=new LabelNode();
                m.instructions.add(new VarInsnNode(ILOAD,0));m.instructions.add(new JumpInsnNode(IFEQ,target));
                m.instructions.add(new InsnNode(ICONST_1));m.instructions.add(new InsnNode(IRETURN));m.instructions.add(target);
                m.instructions.add(new InsnNode(ICONST_0));m.instructions.add(new InsnNode(IRETURN));m.maxStack=1;m.maxLocals=1;c.methods.add(m);
            });
            if(version==V1_5) assertInstanceOf(Ir.Lifted.class,ConstantsTest.document(input,"p.T#f()I").methods().getFirst());
            else ConstantsTest.refused(input,"p.T#f()I","CLINIT_SIDE_EFFECT");
        }
    }

    @Test void namedDefinitionsPrecedeDelegationAndNeverDefineAThirdClass() throws Exception {
        String platform="jdk/internal/misc/Unsafe";
        byte[] indexed=companion(platform,V21);
        ConstantExtraction.OnlyD loader=new ConstantExtraction.OnlyD("p.Factory",Map.of("p.Factory",companion(C,V21),platform.replace('/','.'),indexed));
        Class<?> c=loader.loadClass(platform.replace('/','.'));
        assertSame(loader,c.getClassLoader());
        assertSame(c,loader.loadClass(platform.replace('/','.')));
        assertThrows(ClassNotFoundException.class,()->loader.loadClass("p.Unavailable"));
        assertSame(String.class,loader.loadClass("java.lang.String"));
    }
}
