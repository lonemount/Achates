package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import java.util.LinkedHashMap;
import java.util.Map;
import java.util.function.Consumer;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Handle;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/** D3's excluded instruction families and raw encoding checks; no refused program is initialized. */
@Tag("fast")
class ConstantGrammarTest implements Opcodes {
    @Test
    void eachExcludedInstructionFamilyIsOutsideTheClosedGrammar() throws Exception {
        Map<String,Consumer<MethodVisitor>> cases = new LinkedHashMap<>();
        cases.put("nop", m -> m.visitInsn(NOP));
        cases.put("null", m -> m.visitInsn(ACONST_NULL));
        cases.put("wide local", m -> m.visitVarInsn(ILOAD,256));
        cases.put("wide iinc", m -> m.visitIincInsn(0,300));
        cases.put("float constant", m -> m.visitLdcInsn(1.5f));
        cases.put("double constant", m -> m.visitLdcInsn(1.5d));
        cases.put("string", m -> m.visitLdcInsn("text"));
        cases.put("class constant", m -> m.visitLdcInsn(org.objectweb.asm.Type.getType("Ljava/lang/Object;")));
        cases.put("handle constant", m -> m.visitLdcInsn(new Handle(H_INVOKESTATIC,"java/lang/System","nanoTime","()J",false)));
        cases.put("call", m -> m.visitMethodInsn(INVOKESTATIC,"java/lang/System","nanoTime","()J",false));
        cases.put("virtual call", m -> m.visitMethodInsn(INVOKEVIRTUAL,"java/lang/Object","hashCode","()I",false));
        cases.put("special call", m -> m.visitMethodInsn(INVOKESPECIAL,"java/lang/Object","<init>","()V",false));
        cases.put("interface call", m -> m.visitMethodInsn(INVOKEINTERFACE,"java/lang/Runnable","run","()V",true));
        cases.put("dynamic call", m -> m.visitInvokeDynamicInsn("f","()V",new Handle(H_INVOKESTATIC,"p/T","bsm","()V",false)));
        cases.put("object allocation", m -> m.visitTypeInsn(NEW,"java/lang/Object"));
        cases.put("throw", m -> m.visitInsn(ATHROW));
        cases.put("monitor", m -> m.visitInsn(MONITORENTER));
        cases.put("monitor exit", m -> m.visitInsn(MONITOREXIT));
        cases.put("cast", m -> m.visitTypeInsn(CHECKCAST,"[I"));
        cases.put("instanceof", m -> m.visitTypeInsn(INSTANCEOF,"[I"));
        cases.put("float arithmetic", m -> m.visitInsn(FADD));
        cases.put("double arithmetic", m -> m.visitInsn(DADD));
        cases.put("float local", m -> m.visitVarInsn(FLOAD,0));
        cases.put("double local", m -> m.visitVarInsn(DSTORE,0));
        cases.put("float conversion", m -> m.visitInsn(I2F));
        cases.put("float compare", m -> m.visitInsn(FCMPL));
        cases.put("float array", m -> { m.visitInsn(ICONST_0);m.visitIntInsn(NEWARRAY,T_FLOAT); });
        cases.put("double array load", m -> m.visitInsn(DALOAD));
        cases.put("float array store", m -> m.visitInsn(FASTORE));
        cases.put("object array", m -> { m.visitInsn(ICONST_0);m.visitTypeInsn(ANEWARRAY,"java/lang/Object"); });
        cases.put("object multiarray", m -> { m.visitInsn(ICONST_0);m.visitMultiANewArrayInsn("[Ljava/lang/Object;",1); });
        cases.put("instance field read", m -> m.visitFieldInsn(GETFIELD,"p/T","T","[I"));
        cases.put("instance field write", m -> m.visitFieldInsn(PUTFIELD,"p/T","T","[I"));
        cases.put("other class read", m -> m.visitFieldInsn(GETSTATIC,"p/U","T","[I"));
        cases.put("other class write", m -> m.visitFieldInsn(PUTSTATIC,"p/U","T","[I"));
        cases.put("missing field", m -> m.visitFieldInsn(GETSTATIC,"p/T","U","[I"));
        cases.put("wrong descriptor", m -> m.visitFieldInsn(GETSTATIC,"p/T","T","[J"));
        cases.put("return value", m -> m.visitInsn(IRETURN));
        cases.put("ret", m -> m.visitVarInsn(RET,0));
        cases.put("jsr", m -> { Label l=new Label();m.visitJumpInsn(JSR,l);m.visitLabel(l); });
        for (var c : cases.entrySet()) {
            byte[] bytes = ConstantsTest.table(V1_7, ACC_PUBLIC | ACC_STATIC | ACC_FINAL,
                    "[I", "java/lang/Object", null, c.getValue()).get("p.T");
            assertFalse(ConstantGrammar.permits("p.T#f()I",ClassFiles.parse("p.T",bytes),bytes),c.getKey());
        }
    }

    @Test
    void aHandlerAndASwitchBackedgeAreOutsideEvenWhenNothingReachesThem() throws Exception {
        ConstantsTest.refused(ConstantsTest.table(m -> {
            Label start=new Label(), end=new Label(), handler=new Label();
            m.visitLabel(start);m.visitInsn(ICONST_0);m.visitInsn(POP);m.visitLabel(end);m.visitInsn(RETURN);
            m.visitLabel(handler);m.visitInsn(POP);m.visitTryCatchBlock(start,end,handler,"java/lang/Exception");
        }),"p.T#f()I","CLINIT_SIDE_EFFECT");
        for (boolean table : new boolean[]{false,true}) {
            ConstantsTest.refused(ConstantsTest.table(m -> {
                Label back=new Label(), next=new Label();m.visitLabel(back);m.visitInsn(ICONST_0);
                if (table) { m.visitTableSwitchInsn(0,0,next,back); }
                else { m.visitLookupSwitchInsn(next,new int[]{0},new Label[]{back}); }
                m.visitLabel(next);
            }),"p.T#f()I","CLINIT_SIDE_EFFECT");
        }
        ConstantsTest.refused(ConstantsTest.table(m -> { m.visitInsn(RETURN);m.visitInsn(NOP); }),"p.T#f()I","CLINIT_SIDE_EFFECT");
    }

    @Test
    void theRawLdcOpcodeAndPoolTagMustBothAgree() throws Exception {
        for (boolean isLong : new boolean[]{false,true}) {
            ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
            cw.visit(V1_5,ACC_PUBLIC,"p/T",null,"java/lang/Object",null);
            cw.visitField(ACC_PUBLIC|ACC_STATIC|ACC_FINAL,"T","I",null,null).visitEnd();
            for (int i=0;i<300;i++) { cw.newConst(100000+i); }
            MethodVisitor m=cw.visitMethod(ACC_STATIC,"<clinit>","()V",null,null);m.visitCode();
            m.visitLdcInsn(isLong ? (Object)Long.valueOf(70000) : Integer.valueOf(70000));
            m.visitInsn(isLong ? POP2 : POP);m.visitInsn(RETURN);m.visitMaxs(0,0);m.visitEnd();
            byte[] bytes=cw.toByteArray();
            assertTrue(ConstantGrammar.permits("p.T",ClassFiles.parse("p.T",bytes),bytes));
            int raw=isLong ? 0x14 : 0x13;
            int matches=0;
            for (int i=0;i+3<bytes.length;i++) {
                if ((bytes[i]&255)==raw && (bytes[i+3]&255)==(isLong ? POP2 : POP)) {
                    bytes[i]=(byte)(isLong ? 0x13 : 0x14);matches++;
                }
            }
            assertEquals(1,matches);
            assertFalse(ConstantGrammar.permits("p.T",ClassFiles.parse("p.T",bytes),bytes),"ASM normalizes both to LDC");
        }
    }
}
