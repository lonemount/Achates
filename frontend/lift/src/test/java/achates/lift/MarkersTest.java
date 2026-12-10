package achates.lift;

import static org.junit.jupiter.api.Assertions.*;
import achates.ir.Ir;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.*;
import org.objectweb.asm.tree.*;

@Tag("fast")
class MarkersTest implements Opcodes {
    @Test void onlyTheClosedSyntheticFormErasesTheCorrectSlotIncludingTwoSlotOverlap() {
        for(String desc:List.of("(ILjava/lang/Object;)I","(JJILjava/lang/Object;)I","(DLjava/lang/Object;)I")) {
            int slot=Type.getArgumentsAndReturnSizes(desc)/4-2;
            MethodNode m=new MethodNode(ACC_STATIC|ACC_SYNTHETIC,"d$default",desc,null,null);
            m.instructions.add(new InsnNode(ICONST_0));m.instructions.add(new InsnNode(IRETURN));
            assertTrue(Markers.method(m),desc);
            for(int op:List.of(ILOAD,LLOAD,FLOAD,DLOAD,ALOAD,ISTORE,LSTORE,FSTORE,DSTORE,ASTORE,RET)) {
                m.instructions.add(new VarInsnNode(op,slot));assertFalse(Markers.method(m),desc+" "+op);m.instructions.remove(m.instructions.getLast());
            }
            for(int op:List.of(LLOAD,DLOAD,LSTORE,DSTORE)) {
                m.instructions.add(new VarInsnNode(op,slot-1));assertFalse(Markers.method(m));m.instructions.remove(m.instructions.getLast());
            }
            m.instructions.add(new IincInsnNode(slot,1));assertFalse(Markers.method(m));m.instructions.remove(m.instructions.getLast());
            m.access &= ~ACC_SYNTHETIC;assertFalse(Markers.method(m));m.access |= ACC_SYNTHETIC;
            m.name="d";assertFalse(Markers.method(m));
        }
    }

    private static Map<String,byte[]> calls(boolean synthetic, boolean nullBefore, boolean branchTarget) {
        ClassWriter w=new ClassWriter(ClassWriter.COMPUTE_FRAMES|ClassWriter.COMPUTE_MAXS);
        w.visit(V21,ACC_PUBLIC,"p/A",null,"java/lang/Object",null);
        MethodVisitor m=w.visitMethod(ACC_PUBLIC|ACC_STATIC|(synthetic?ACC_SYNTHETIC:0),"d$default","(ILjava/lang/Object;)I",null,null);
        m.visitCode();m.visitVarInsn(ILOAD,0);m.visitInsn(IRETURN);m.visitMaxs(0,0);m.visitEnd();
        m=w.visitMethod(ACC_PUBLIC|ACC_STATIC,"use","(I)I",null,null);m.visitCode();m.visitVarInsn(ILOAD,0);m.visitInsn(ACONST_NULL);
        if(!nullBefore) m.visitInsn(NOP);
        if(branchTarget) {
            Label l=new Label();
            m.visitVarInsn(ILOAD,0);m.visitJumpInsn(IFEQ,l);
            m.visitInsn(POP);m.visitInsn(ACONST_NULL);m.visitLabel(l);
        }
        m.visitMethodInsn(INVOKESTATIC,"p/A","d$default","(ILjava/lang/Object;)I",false);m.visitInsn(IRETURN);m.visitMaxs(0,0);m.visitEnd();w.visitEnd();
        return Map.of("p.A",w.toByteArray());
    }

    @Test void lifterKeepsTheDeclarationButOmitsOnlyTheConsecutiveNullArgument() throws Exception {
        Ir.Document doc=ConstantsTest.document(calls(true,true,false),"p.A#use(I)I");
        assertTrue(doc.classes().isEmpty(),"the marker supplies no Object class record");
        Ir.Lifted helper=(Ir.Lifted)doc.methods().getFirst();
        assertTrue(helper.params().getLast().marker());assertEquals(1,helper.ordinaryParams().size());
        Ir.Lifted use=(Ir.Lifted)doc.methods().getLast();
        assertEquals(1,use.code().stream().filter(s->s instanceof Ir.AssignCall a && a.call().args().size()==1).count());
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.A#d$default(ILjava/lang/Object;)I"),ConstantsTest.reasons(ConstantsTest.document(calls(false,true,false),use.id()),use.id()));
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.A#d$default(ILjava/lang/Object;)I"), ConstantsTest.reasons(ConstantsTest.document(calls(true,false,false), use.id()), use.id()));
        // Both paths carry null, but the invocation is a target despite its physical preceding null push.
        // This isolates the target clause from the consecutive-null clause.
        var refused=ConstantsTest.document(calls(true,true,true),use.id());
        assertTrue(ConstantsTest.reasons(refused,use.id()).contains("UNKNOWN_EXTERNAL:p.A#d$default(ILjava/lang/Object;)I"));
    }
    @Test void markerConstructorIsAnOrdinaryCalleeAndRetainsItsReceiver() throws Exception {
        ClassWriter w=new ClassWriter(ClassWriter.COMPUTE_MAXS);
        w.visit(V21,ACC_PUBLIC,"p/A",null,"java/lang/Object",null);
        MethodVisitor m=w.visitMethod(ACC_PUBLIC|ACC_STATIC,"make","()Lp/Factory;",null,null);
        m.visitCode();m.visitTypeInsn(NEW,"p/Factory");m.visitInsn(DUP);m.visitInsn(ACONST_NULL);
        m.visitMethodInsn(INVOKESPECIAL,"p/Factory","<init>",Markers.CONSTRUCTOR,false);
        m.visitInsn(ARETURN);m.visitMaxs(0,0);m.visitEnd();w.visitEnd();
        Ir.Document doc=ConstantsTest.document(Map.of("p.A",w.toByteArray(),"p.Factory",CompanionsTest.companion("p/Factory",V21)),"p.A#make()Lp/Factory;");
        assertTrue(doc.methods().stream().allMatch(Ir.Lifted.class::isInstance));
        Ir.Lifted ctor=(Ir.Lifted)doc.methods().stream().filter(x->x.id().contains("DefaultConstructorMarker")).findFirst().orElseThrow();
        assertTrue(ctor.hasReceiver());assertEquals("this",ctor.ordinaryParams().getFirst().name());
        assertTrue(ctor.params().getLast().marker());
        assertEquals(List.of("p.Factory"),doc.classes().stream().map(Ir.ClassRecord::name).toList());
    }

}
