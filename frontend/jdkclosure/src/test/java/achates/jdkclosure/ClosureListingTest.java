package achates.jdkclosure;

import static org.junit.jupiter.api.Assertions.*;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.ConstantDynamic;
import org.objectweb.asm.Handle;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.*;

/** Renders in the Gradle test JVM: its own arguments are all on the renderer's allow-list as they are, with no module option (round 4, F3; RendererArgumentsTest.theGradleTestJvmsOwnArgumentsPassTheListAsTheyAre says which and why). */
@Tag("fast")
class ClosureListingTest {
    @TempDir Path tmp;
    private final Map<String, ClassNode> classes = new HashMap<>();

    private ClassNode type(String name, String parent, String... interfaces) {
        ClassNode c = new ClassNode();
        c.version = Opcodes.V21;
        c.name = name;
        c.superName = parent;
        c.access = Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER;
        c.interfaces.addAll(List.of(interfaces));
        classes.put(name, c);
        return c;
    }
    private MethodNode method(ClassNode c, String name, String desc, int flags) {
        MethodNode m = new MethodNode(flags, name, desc, null, null);
        m.instructions.add(new InsnNode(Opcodes.RETURN));
        c.methods.add(m);
        return m;
    }
    private MethodNode root() {
        classes.clear();
        type("java/lang/Object", null);
        return method(type("p/Root", "java/lang/Object"), "run", "()V", Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC);
    }
    private String render() throws IOException { return render(List.of(new MethodId("p/Root", "run", "()V"))); }
    private String render(List<MethodId> roots) throws IOException {
        return new String(new ClosureListing(new JdkImage(classes)).render(roots), StandardCharsets.UTF_8);
    }
    private static void insert(MethodNode m, AbstractInsnNode instruction) {
        m.instructions.insertBefore(m.instructions.getLast(), instruction);
    }
    private static void call(MethodNode caller, int opcode, String owner, String name, String desc, boolean iface) {
        insert(caller, new MethodInsnNode(opcode, owner, name, desc, iface));
    }
    private void admits(AbstractInsnNode instruction) throws IOException {
        MethodNode m = root();
        insert(m, instruction);
        String listing = render();
        assertTrue(listing.contains("p/Root#run()V in-G"), listing);
        assertTrue(listing.contains("verdict 00 admitted"), listing);
    }
    private void blocks(AbstractInsnNode instruction, String reason) throws IOException {
        MethodNode m = root();
        insert(m, instruction);
        String listing = render();
        assertTrue(listing.contains("p/Root#run()V outside-G instruction=1 " + reason), listing);
        assertTrue(listing.contains("verdict 00 blocked"), listing);
    }

    @Test void tablesHaveExactlyTheNamedDescriptors() {
        List<MethodId> roots = ModelRoots.all();
        assertEquals(42, roots.size());
        assertEquals(42, roots.stream().distinct().count());
        assertEquals(7, ModelRoots.unsignedJdk().size());
        assertEquals(7, ModelRoots.kotlin().size());
        assertEquals(4, ModelRoots.l29().size());
        assertTrue(ModelRoots.l29().stream().allMatch(m -> m.owner().equals("kotlin/jvm/internal/Intrinsics")
                && m.name().startsWith("checkNotNull") && m.descriptor().startsWith("(Ljava/lang/Object;")));
        assertTrue(roots.contains(new MethodId("java/lang/Integer", "toUnsignedLong", "(I)J")));
        assertTrue(roots.contains(new MethodId("java/lang/Long", "divideUnsigned", "(JJ)J")));
        assertFalse(ModelRoots.kotlin().contains(new MethodId("kotlin/jvm/internal/Intrinsics", "compare", "(JJ)I")));
        assertTrue(roots.contains(new MethodId("java/util/Arrays", "fill", "([ZIIZ)V")));
        assertTrue(roots.contains(new MethodId("java/lang/Long", "rotateRight", "(JI)J")));
        assertFalse(roots.stream().anyMatch(m -> m.name().equals("sum")));
    }

    @Test void numericAndNullConstantsAreInG() throws IOException {
        for (int op : new int[]{Opcodes.ACONST_NULL, Opcodes.ICONST_M1, Opcodes.ICONST_0, Opcodes.ICONST_1,
                Opcodes.ICONST_2, Opcodes.ICONST_3, Opcodes.ICONST_4, Opcodes.ICONST_5, Opcodes.LCONST_0, Opcodes.LCONST_1}) {
            admits(new InsnNode(op));
        }
        admits(new IntInsnNode(Opcodes.BIPUSH, -128));
        admits(new IntInsnNode(Opcodes.SIPUSH, 32767));
        admits(new LdcInsnNode(Integer.MIN_VALUE));
        admits(new LdcInsnNode(Long.MAX_VALUE));
    }

    @Test void localsAndStackOperationsAreInG() throws IOException {
        for (int op : new int[]{Opcodes.ILOAD, Opcodes.LLOAD, Opcodes.ALOAD, Opcodes.ISTORE, Opcodes.LSTORE, Opcodes.ASTORE}) {
            admits(new VarInsnNode(op, 3));
        }
        admits(new IincInsnNode(3, -1));
        for (int op : new int[]{Opcodes.POP, Opcodes.POP2, Opcodes.DUP, Opcodes.DUP_X1, Opcodes.DUP_X2,
                Opcodes.DUP2, Opcodes.DUP2_X1, Opcodes.DUP2_X2, Opcodes.SWAP}) admits(new InsnNode(op));
    }

    @Test void integerAndLongArithmeticConversionsAndComparisonsAreInG() throws IOException {
        for (int op : new int[]{Opcodes.IADD, Opcodes.LADD, Opcodes.ISUB, Opcodes.LSUB, Opcodes.IMUL, Opcodes.LMUL,
                Opcodes.IDIV, Opcodes.LDIV, Opcodes.IREM, Opcodes.LREM, Opcodes.INEG, Opcodes.LNEG,
                Opcodes.ISHL, Opcodes.LSHL, Opcodes.ISHR, Opcodes.LSHR, Opcodes.IUSHR, Opcodes.LUSHR,
                Opcodes.IAND, Opcodes.LAND, Opcodes.IOR, Opcodes.LOR, Opcodes.IXOR, Opcodes.LXOR,
                Opcodes.LCMP, Opcodes.I2L, Opcodes.L2I, Opcodes.I2B, Opcodes.I2C, Opcodes.I2S}) admits(new InsnNode(op));
    }

    @Test void branchesAndSwitchesIncludingBackwardEdgesAreInG() throws IOException {
        for (int op : new int[]{Opcodes.IFEQ, Opcodes.IFNE, Opcodes.IFLT, Opcodes.IFGE, Opcodes.IFGT, Opcodes.IFLE,
                Opcodes.IF_ICMPEQ, Opcodes.IF_ICMPNE, Opcodes.IF_ICMPLT, Opcodes.IF_ICMPGE, Opcodes.IF_ICMPGT,
                Opcodes.IF_ICMPLE, Opcodes.IFNULL, Opcodes.IFNONNULL, Opcodes.GOTO}) {
            MethodNode m = root();
            LabelNode start = new LabelNode();
            m.instructions.insert(start);
            insert(m, new JumpInsnNode(op, start));
            assertTrue(render().contains("verdict 00 admitted"));
        }
        admits(new TableSwitchInsnNode(0, 0, new LabelNode(), new LabelNode()));
        admits(new LookupSwitchInsnNode(new LabelNode(), new int[]{8}, new LabelNode[]{new LabelNode()}));
    }

    @Test void sixPrimitiveArrayTypesAndReturnsAreInG() throws IOException {
        for (int op : new int[]{Opcodes.IALOAD, Opcodes.LALOAD, Opcodes.BALOAD, Opcodes.CALOAD, Opcodes.SALOAD,
                Opcodes.IASTORE, Opcodes.LASTORE, Opcodes.BASTORE, Opcodes.CASTORE, Opcodes.SASTORE,
                Opcodes.ARRAYLENGTH, Opcodes.IRETURN, Opcodes.LRETURN, Opcodes.ARETURN, Opcodes.RETURN}) admits(new InsnNode(op));
        for (int t : new int[]{Opcodes.T_BOOLEAN, Opcodes.T_BYTE, Opcodes.T_SHORT, Opcodes.T_CHAR, Opcodes.T_INT, Opcodes.T_LONG}) {
            admits(new IntInsnNode(Opcodes.NEWARRAY, t));
        }
        for (String type : List.of("[Z", "[B", "[S", "[C", "[I", "[J", "[[I")) admits(new TypeInsnNode(Opcodes.CHECKCAST, type));
    }

    @Test void fieldsObjectsThrowsMonitorsAndDynamicSitesBlockAtTheirInstruction() throws IOException {
        for (int op : new int[]{Opcodes.GETSTATIC, Opcodes.PUTSTATIC, Opcodes.GETFIELD, Opcodes.PUTFIELD}) {
            blocks(new FieldInsnNode(op, "missing/C", "x", "I"), "");
        }
        blocks(new TypeInsnNode(Opcodes.NEW, "java/lang/InternalError"), "new java/lang/InternalError");
        blocks(new InsnNode(Opcodes.ATHROW), "athrow");
        blocks(new InsnNode(Opcodes.MONITORENTER), "monitorenter");
        blocks(new InsnNode(Opcodes.MONITOREXIT), "monitorexit");
        blocks(new InvokeDynamicInsnNode("run", "()V", new Handle(Opcodes.H_INVOKESTATIC, "missing/B", "bsm", "()V", false)), "invokedynamic");
    }

    @Test void nonLiteralConstantPoolTagsBlockWithoutRunningBootstrapOrIntern() throws IOException {
        blocks(new LdcInsnNode("message"), "ldc String");
        blocks(new LdcInsnNode(Type.getType("Ljava/lang/String;")), "ldc Type");
        blocks(new LdcInsnNode(Type.getMethodType("()V")), "ldc Type");
        Handle bootstrap = new Handle(Opcodes.H_INVOKESTATIC, "missing/B", "bsm", "()V", false);
        blocks(new LdcInsnNode(bootstrap), "ldc Handle");
        for (String descriptor : List.of("I", "J")) {
            blocks(new LdcInsnNode(new ConstantDynamic("value", descriptor, bootstrap)), "ldc ConstantDynamic");
        }
        blocks(new LdcInsnNode(1.0f), "ldc Float");
        blocks(new LdcInsnNode(1.0d), "ldc Double");
    }

    @Test void callsOutsideGNeverExpandOrResolveTheirMissingOwners() throws IOException {
        blocks(new MethodInsnNode(Opcodes.INVOKEVIRTUAL, "missing/C", "f", "()V", false), "invokevirtual");
        blocks(new MethodInsnNode(Opcodes.INVOKESPECIAL, "missing/C", "<init>", "()V", false), "invokespecial");
        blocks(new MethodInsnNode(Opcodes.INVOKEINTERFACE, "missing/I", "f", "()V", true), "invokeinterface");
        blocks(new MethodInsnNode(Opcodes.INVOKESTATIC, "missing/I", "f", "()V", true), "invokestatic InterfaceMethodref");
    }

    @Test void floatDoubleReferenceArraysAndOtherUnlistedOperationsBlock() throws IOException {
        for (int op : new int[]{Opcodes.FCONST_0, Opcodes.DCONST_0, Opcodes.FADD, Opcodes.DADD, Opcodes.FRETURN,
                Opcodes.DRETURN, Opcodes.I2F, Opcodes.I2D, Opcodes.F2I, Opcodes.D2L, Opcodes.FCMPL, Opcodes.DCMPG,
                Opcodes.FALOAD, Opcodes.DALOAD, Opcodes.FASTORE, Opcodes.DASTORE, Opcodes.AALOAD, Opcodes.AASTORE,
                Opcodes.NOP, Opcodes.RET}) blocks(new InsnNode(op), "");
        for (int op : new int[]{Opcodes.FLOAD, Opcodes.DLOAD, Opcodes.FSTORE, Opcodes.DSTORE}) blocks(new VarInsnNode(op, 0), "");
        blocks(new TypeInsnNode(Opcodes.ANEWARRAY, "java/lang/Object"), "anewarray");
        blocks(new MultiANewArrayInsnNode("[[I", 2), "multianewarray");
        blocks(new TypeInsnNode(Opcodes.INSTANCEOF, "[I"), "instanceof");
        for (int op : new int[]{Opcodes.IF_ACMPEQ, Opcodes.IF_ACMPNE, Opcodes.JSR}) blocks(new JumpInsnNode(op, new LabelNode()), "");
        for (int type : new int[]{Opcodes.T_FLOAT, Opcodes.T_DOUBLE}) blocks(new IntInsnNode(Opcodes.NEWARRAY, type), "newarray");
        for (String type : List.of("[F", "[D", "[Ljava/lang/Object;", "java/lang/Object")) blocks(new TypeInsnNode(Opcodes.CHECKCAST, type), "checkcast");
    }

    @Test void handlersSynchronizedMethodsAbstractBodiesAndOtherNativesBlock() throws IOException {
        MethodNode m = root();
        m.tryCatchBlocks.add(new TryCatchBlockNode(new LabelNode(), new LabelNode(), new LabelNode(), null));
        assertTrue(render().contains("outside-G exception-handler"));
        m = root();
        m.access |= Opcodes.ACC_SYNCHRONIZED;
        assertTrue(render().contains("outside-G synchronized"));
        m = root();
        m.access |= Opcodes.ACC_ABSTRACT;
        m.instructions.clear();
        assertTrue(render().contains("outside-G no-code"));
        m = root();
        m.instructions.clear();
        assertTrue(render().contains("outside-G no-code"));
        m = root();
        m.access |= Opcodes.ACC_NATIVE;
        m.instructions.clear();
        assertTrue(render().contains("outside-G native"));
    }

    @Test void namedNativeArraycopyIsAdmittedWithExactDescriptorOnly() throws IOException {
        root();
        ClassNode system = type("java/lang/System", "java/lang/Object");
        method(system, "arraycopy", "(Ljava/lang/Object;ILjava/lang/Object;II)V", Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC | Opcodes.ACC_NATIVE);
        method(system, "arraycopy", "()V", Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC | Opcodes.ACC_NATIVE);
        String listing = render(List.of(new MethodId(system.name, "arraycopy", "(Ljava/lang/Object;ILjava/lang/Object;II)V")));
        assertTrue(listing.contains(" System.arraycopy\n"));
        assertTrue(listing.contains("verdict 00 admitted"));
        assertTrue(render(List.of(new MethodId(system.name, "arraycopy", "()V"))).contains("verdict 00 blocked"));
    }

    @Test void arrayCloneAcceptsOnlyMethodrefsOfPrimitiveLeavesAndExactNameAndDescriptor() throws IOException {
        for (String type : List.of("[Z", "[B", "[S", "[C", "[I", "[J", "[[I")) {
            MethodNode m = root();
            call(m, Opcodes.INVOKEVIRTUAL, type, "clone", "()Ljava/lang/Object;", false);
            String listing = render();
            assertTrue(listing.contains("verdict 00 admitted"), listing);
            assertTrue(listing.contains("clone 00 p/Root#run()V instruction=1 " + type + "#clone()Ljava/lang/Object;"));
            assertFalse(listing.contains("java/lang/Object#clone"));
        }
        for (String type : List.of("[F", "[D", "[Ljava/lang/Object;", "[[Ljava/lang/String;", "java/lang/Object", "[II")) {
            blocks(new MethodInsnNode(Opcodes.INVOKEVIRTUAL, type, "clone", "()Ljava/lang/Object;", false), "invokevirtual");
        }
        blocks(new MethodInsnNode(Opcodes.INVOKEVIRTUAL, "[I", "copy", "()Ljava/lang/Object;", false), "invokevirtual");
        blocks(new MethodInsnNode(Opcodes.INVOKEVIRTUAL, "[I", "clone", "()[I", false), "invokevirtual");
        blocks(new MethodInsnNode(Opcodes.INVOKEVIRTUAL, "[I", "clone", "()Ljava/lang/Object;", true), "invokevirtual");
    }

    @Test void transitiveInheritedStaticEdgesAndCyclesAreFollowedWithoutInitializerBodies() throws IOException {
        MethodNode m = root();
        ClassNode base = type("p/Base", "java/lang/Object");
        MethodNode f = method(base, "f", "()V", Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC);
        type("p/Sub", base.name);
        MethodNode init = method(base, "<clinit>", "()V", Opcodes.ACC_STATIC);
        insert(init, new TypeInsnNode(Opcodes.NEW, "java/lang/InternalError"));
        call(m, Opcodes.INVOKESTATIC, "p/Sub", "f", "()V", false);
        call(f, Opcodes.INVOKESTATIC, "p/Root", "run", "()V", false);
        String listing = render();
        assertTrue(listing.contains("method 00 p/Base#f()V in-G"));
        assertTrue(listing.contains("initialize 00 p/Base\n"));
        assertTrue(listing.contains("initialize 00 java/lang/Object\n"));
        assertFalse(listing.contains("initialize 00 p/Sub"));
        assertFalse(listing.contains("<clinit>"));
        assertTrue(listing.contains("verdict 00 admitted"));
    }

    @Test void staticEdgesAreFollowedAfterAnOutsideInstructionAndThroughBlockedMethods() throws IOException {
        MethodNode m = root();
        insert(m, new InsnNode(Opcodes.ATHROW));
        ClassNode helper = type("p/Helper", "java/lang/Object");
        MethodNode f = method(helper, "f", "()V", Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC);
        f.access |= Opcodes.ACC_SYNCHRONIZED;
        method(helper, "g", "()V", Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC);
        call(m, Opcodes.INVOKESTATIC, helper.name, "f", "()V", false);
        call(f, Opcodes.INVOKESTATIC, helper.name, "g", "()V", false);
        String listing = render();
        assertTrue(listing.contains("p/Root#run()V outside-G instruction=1 athrow"));
        assertTrue(listing.contains("p/Helper#f()V outside-G synchronized"));
        assertTrue(listing.contains("p/Helper#g()V in-G"));
        assertTrue(listing.contains("verdict 00 blocked"));
    }

    @Test void unresolvedStaticEdgesStopEvenAfterAnOutsideInstruction() {
        MethodNode m = root();
        insert(m, new InsnNode(Opcodes.ATHROW));
        call(m, Opcodes.INVOKESTATIC, "p/Root", "absent", "()V", false);
        assertTrue(assertThrows(IOException.class, this::render).getMessage().contains("cannot resolve invokestatic"));
        m = root();
        call(m, Opcodes.INVOKESTATIC, "missing/C", "f", "()V", false);
        assertTrue(assertThrows(IOException.class, this::render).getMessage().contains("class absent"));
    }

    @Test void methodrefToInterfaceAndInaccessibleClassStopResolution() {
        MethodNode m = root();
        ClassNode iface = type("p/I", "java/lang/Object");
        iface.access |= Opcodes.ACC_INTERFACE;
        method(iface, "f", "()V", Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC);
        call(m, Opcodes.INVOKESTATIC, iface.name, "f", "()V", false);
        assertTrue(assertThrows(IOException.class, this::render).getMessage().contains("Methodref names interface"));
        m = root();
        ClassNode hidden = type("other/Hidden", "java/lang/Object");
        hidden.access &= ~Opcodes.ACC_PUBLIC;
        method(hidden, "f", "()V", Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC);
        call(m, Opcodes.INVOKESTATIC, hidden.name, "f", "()V", false);
        assertTrue(assertThrows(IOException.class, this::render).getMessage().contains("class inaccessible"));
    }

    @Test void instanceTargetBlocksAndInaccessibleMemberStops() throws IOException {
        MethodNode m = root();
        method(classes.get("p/Root"), "f", "()V", Opcodes.ACC_PUBLIC);
        call(m, Opcodes.INVOKESTATIC, "p/Root", "f", "()V", false);
        assertTrue(render().contains("outside-G instruction=1 invokestatic non-static p/Root#f()V"));
        m = root();
        ClassNode helper = type("other/Helper", "java/lang/Object");
        method(helper, "f", "()V", Opcodes.ACC_STATIC);
        call(m, Opcodes.INVOKESTATIC, helper.name, "f", "()V", false);
        assertTrue(assertThrows(IOException.class, this::render).getMessage().contains("method inaccessible"));
    }

    @Test void protectedStaticsSameClassPrivateMethodsAndValidatedNestmatesAreAccessible() throws IOException {
        MethodNode m = root();
        ClassNode parent = type("other/Parent", "java/lang/Object");
        classes.get("p/Root").superName = parent.name;
        method(parent, "f", "()V", Opcodes.ACC_PROTECTED | Opcodes.ACC_STATIC);
        method(classes.get("p/Root"), "privateMethod", "()V", Opcodes.ACC_PRIVATE | Opcodes.ACC_STATIC);
        call(m, Opcodes.INVOKESTATIC, parent.name, "f", "()V", false);
        call(m, Opcodes.INVOKESTATIC, "p/Root", "privateMethod", "()V", false);
        assertTrue(render().contains("verdict 00 admitted"));
        m = root();
        ClassNode host = type("p/Host", "java/lang/Object");
        host.nestMembers = List.of("p/Root");
        classes.get("p/Root").nestHostClass = host.name;
        method(host, "f", "()V", Opcodes.ACC_PRIVATE | Opcodes.ACC_STATIC);
        call(m, Opcodes.INVOKESTATIC, host.name, "f", "()V", false);
        assertTrue(render().contains("method 00 p/Host#f()V in-G"));
        host.version = classes.get("p/Root").version = Opcodes.V1_8;
        assertTrue(assertThrows(IOException.class, this::render).getMessage().contains("method inaccessible"));
        host.version = classes.get("p/Root").version = Opcodes.V11;
        assertTrue(render().contains("method 00 p/Host#f()V in-G"));
        host.nestMembers = List.of();
        assertTrue(assertThrows(IOException.class, this::render).getMessage().contains("invalid nest host"));
    }

    @Test void initializationMetadataIncludesSuperclassesAndDefaultInterfacesOnly() throws IOException {
        root();
        ClassNode iface = type("p/Default", "java/lang/Object");
        iface.access |= Opcodes.ACC_INTERFACE;
        method(iface, "f", "()V", Opcodes.ACC_PUBLIC);
        ClassNode plain = type("p/Plain", "java/lang/Object");
        plain.access |= Opcodes.ACC_INTERFACE;
        method(plain, "f", "()V", Opcodes.ACC_ABSTRACT | Opcodes.ACC_PUBLIC);
        classes.get("p/Root").interfaces.addAll(List.of(iface.name, plain.name));
        String listing = render();
        assertTrue(listing.contains("initialize 00 p/Default\n"));
        assertFalse(listing.contains("initialize 00 p/Plain\n"));
        assertFalse(listing.contains("p/Default#f"));
    }

    @Test void asmNormalizedWideLocalsAndLdcFormsHaveInstructionOrdinals() throws IOException {
        root();
        ClassWriter writer = new ClassWriter(0);
        writer.visit(Opcodes.V21, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "p/Root", null, "java/lang/Object", null);
        var m = writer.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "run", "()V", null, null);
        m.visitCode();
        m.visitLdcInsn(Integer.MAX_VALUE);
        m.visitVarInsn(Opcodes.ISTORE, 300);
        m.visitIincInsn(300, 1000);
        m.visitVarInsn(Opcodes.ILOAD, 300);
        m.visitInsn(Opcodes.POP);
        m.visitLdcInsn(Long.MAX_VALUE);
        m.visitInsn(Opcodes.POP2);
        m.visitInsn(Opcodes.ATHROW);
        m.visitInsn(Opcodes.RETURN);
        m.visitMaxs(2, 301);
        m.visitEnd();
        writer.visitEnd();
        ClassNode parsed = new ClassNode();
        new ClassReader(writer.toByteArray()).accept(parsed, 0);
        classes.put(parsed.name, parsed);
        assertTrue(render().contains("outside-G instruction=8 athrow"));
    }

    @Test void gotoWideIsReadAsGoto() throws IOException {
        root();
        ClassWriter writer = new ClassWriter(0);
        writer.visit(Opcodes.V21, Opcodes.ACC_PUBLIC, "p/Root", null, "java/lang/Object", null);
        var m = writer.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "run", "()V", null, null);
        m.visitCode();
        org.objectweb.asm.Label end = new org.objectweb.asm.Label();
        m.visitJumpInsn(200, end); // raw goto_w; ASM exposes it as GOTO
        m.visitLabel(end);
        m.visitInsn(Opcodes.RETURN);
        m.visitMaxs(0, 0);
        m.visitEnd();
        writer.visitEnd();
        ClassNode parsed = new ClassNode();
        new ClassReader(writer.toByteArray()).accept(parsed, 0);
        classes.put(parsed.name, parsed);
        assertEquals(Opcodes.GOTO, parsed.methods.getFirst().instructions.getFirst().getOpcode());
        assertTrue(render().contains("verdict 00 admitted"));
    }

    @Test void canonicalOrderingDeduplicatesRootsAndByteComparisonRejectsReordering() throws IOException {
        root();
        byte[] original = render().getBytes(StandardCharsets.UTF_8);
        assertEquals(new String(original, StandardCharsets.UTF_8), String.join("\n", new String(original, StandardCharsets.UTF_8).lines().sorted().toList()) + "\n");
        assertArrayEquals(original, new ClosureListing(new JdkImage(classes)).render(List.of(
                new MethodId("p/Root", "run", "()V"), new MethodId("p/Root", "run", "()V"))));
        Path listing = tmp.resolve("listing.txt");
        Files.write(listing, original);
        assertEquals(-1, ListingCheck.mismatch(listing, original));
        List<String> lines = Files.readAllLines(listing);
        java.util.Collections.swap(lines, 0, 1);
        Files.write(listing, lines);
        assertTrue(ListingCheck.mismatch(listing, original) >= 0);
    }
}
