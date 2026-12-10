package achates.evidence;

import java.io.IOException;
import java.lang.module.ResolvedModule;
import java.util.HashMap;
import java.util.Map;
import org.objectweb.asm.*;
import org.objectweb.asm.commons.AdviceAdapter;
import org.objectweb.asm.commons.AnalyzerAdapter;

/** Entry/return probes on fixture methods. Constructor arguments are observed before the delegating call; the fresh receiver is a result. */
final class Weave {
  private Weave() {}
  private static final String PROBE = "achates/evidence/Probe";

  static byte[] weave(byte[] bytes, Map<String, Integer> slots, boolean calls, ClassLoader hierarchy) {
    return weave(bytes, slots, calls, hierarchy, Weave::imageContains);
  }

  /** The image-content read is the only fallible part of classifying an owner. */
  @FunctionalInterface
  interface ImageContent {
    boolean contains(ResolvedModule module, String resource) throws IOException;
  }

  static byte[] weave(byte[] bytes, Map<String, Integer> slots, boolean calls, ClassLoader hierarchy, ImageContent content) {
    ClassReader reader = new ClassReader(bytes);
    rejectUnsupportedConstructors(reader, slots, calls);
    ClassWriter writer = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS) {
      @Override protected String getCommonSuperClass(String a, String b) {
        try {
          Class<?> x = Class.forName(a.replace('/', '.'), false, hierarchy);
          Class<?> y = Class.forName(b.replace('/', '.'), false, hierarchy);
          if (x.isAssignableFrom(y)) return a;
          if (y.isAssignableFrom(x)) return b;
          if (x.isInterface() || y.isInterface()) return "java/lang/Object";
          do { x = x.getSuperclass(); } while (!x.isAssignableFrom(y));
          return x.getName().replace('.', '/');
        } catch (ClassNotFoundException e) { throw new IllegalArgumentException("cannot resolve frame hierarchy", e); }
      }
    };
    Map<String, Integer> missing = new HashMap<>(slots);
    Map<String, Boolean> imageOwners = new HashMap<>();
    reader.accept(new ClassVisitor(Opcodes.ASM9, writer) {
      @Override public MethodVisitor visitMethod(int access, String name, String desc, String signature, String[] exceptions) {
        MethodVisitor original = super.visitMethod(access, name, desc, signature, exceptions);
        Integer slot = slots.get(name + desc);
        if ((access & (Opcodes.ACC_NATIVE | Opcodes.ACC_ABSTRACT)) != 0 || name.equals("<clinit>")) return original;
        if (slot == null && !calls) return original;
        missing.remove(name + desc);
        return new AdviceAdapter(Opcodes.ASM9, original, access, name, desc) {
          final boolean constructor = name.equals("<init>");
          final Label start = new Label(), end = new Label(), handler = new Label();
          int token;
          boolean entered;
          final java.util.Set<Label> catches = new java.util.HashSet<>();

          @Override public void visitTryCatchBlock(Label from, Label to, Label catcher, String type) {
            catches.add(catcher);
            super.visitTryCatchBlock(from, to, catcher, type);
          }

          private void unwind() {
            loadLocal(token);
            mv.visitMethodInsn(INVOKESTATIC, PROBE, "unwind", "(Ljava/lang/Object;)V", false);
          }

          @Override public void visitLabel(Label label) {
            super.visitLabel(label);
            if (catches.contains(label)) unwind();
          }

          private void open() {
            push(slot == null ? -1 : slot);
            mv.visitLdcInsn(Type.getObjectType(reader.getClassName()));
            boolean receiver = !constructor && (access & Opcodes.ACC_STATIC) == 0;
            Type[] params = Type.getArgumentTypes(desc);
            push(params.length + (receiver ? 1 : 0));
            newArray(Type.getType(Object.class));
            if (receiver) { dup(); push(0); loadThis(); arrayStore(Type.getType(Object.class)); }
            for (int i = 0; i < params.length; i++) {
              dup(); push(i + (receiver ? 1 : 0)); loadArg(i); box(params[i]); arrayStore(Type.getType(Object.class));
            }
            mv.visitMethodInsn(INVOKESTATIC, PROBE, "open", "(ILjava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;", false);
            token = newLocal(Type.getType(Object.class));
            storeLocal(token);
          }

          @Override public void visitCode() {
            super.visitCode();
            if (constructor) open();
          }

          @Override protected void onMethodEnter() {
            if (!constructor) open();
            mark(start);
            entered = true;
          }

          @Override public void visitMethodInsn(int opcode, String owner, String method, String descriptor, boolean isInterface) {
            if ((opcode != INVOKESTATIC && opcode != INVOKEVIRTUAL && opcode != INVOKEINTERFACE)
                || !imageOwners.computeIfAbsent(owner, key -> imageOwner(key, content))) {
              super.visitMethodInsn(opcode, owner, method, descriptor, isInterface);
              return;
            }
            // A JDK callee has no woven entry/return. Save the operands without changing
            // their evaluation order and open the same overlap token as a fixture entry.
            Type[] params = Type.getArgumentTypes(descriptor);
            int[] saved = new int[params.length];
            for (int i = params.length - 1; i >= 0; i--) {
              saved[i] = newLocal(params[i]); storeLocal(saved[i]);
            }
            boolean receiver = opcode != INVOKESTATIC;
            int self = -1;
            if (receiver) { self = newLocal(Type.getType(Object.class)); storeLocal(self); }
            push(-1);
            mv.visitInsn(ACONST_NULL); // no activation is opened, so no declaring class is needed
            push(params.length + (receiver ? 1 : 0));
            newArray(Type.getType(Object.class));
            if (receiver) { dup(); push(0); loadLocal(self); arrayStore(Type.getType(Object.class)); }
            for (int i = 0; i < params.length; i++) {
              dup(); push(i + (receiver ? 1 : 0)); loadLocal(saved[i]); box(params[i]); arrayStore(Type.getType(Object.class));
            }
            mv.visitMethodInsn(INVOKESTATIC, PROBE, "open", "(ILjava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;", false);
            int call = newLocal(Type.getType(Object.class)); storeLocal(call);
            if (receiver) loadLocal(self);
            for (int local : saved) loadLocal(local);
            super.visitMethodInsn(opcode, owner, method, descriptor, isInterface);
            Type ret = Type.getReturnType(descriptor);
            int result = -1;
            if (ret.getSort() != Type.VOID) { result = newLocal(ret); storeLocal(result); }
            loadLocal(call); mv.visitInsn(ACONST_NULL);
            mv.visitMethodInsn(INVOKESTATIC, PROBE, "close", "(Ljava/lang/Object;Ljava/lang/Object;)V", false);
            if (result >= 0) loadLocal(result);
            // On throw, the fixture handler/catch-all unwinds this token before its body.
          }

          private void close(boolean returned) {
            loadLocal(token);
            if (returned && constructor) loadThis();
            else mv.visitInsn(ACONST_NULL);
            mv.visitMethodInsn(INVOKESTATIC, PROBE, "close", "(Ljava/lang/Object;Ljava/lang/Object;)V", false);
          }

          @Override protected void onMethodExit(int opcode) {
            if (opcode == ATHROW) return; // the catch-all closes exactly once, including exceptions from callees
            Type ret = Type.getReturnType(desc);
            if (opcode == ARETURN) {
              dup(); loadLocal(token); swap();
              mv.visitMethodInsn(INVOKESTATIC, PROBE, "close", "(Ljava/lang/Object;Ljava/lang/Object;)V", false);
            } else if (ret.getSort() != Type.VOID) {
              int result = newLocal(ret); storeLocal(result); close(true); loadLocal(result);
            } else close(true);
          }

          @Override public void visitMaxs(int maxStack, int maxLocals) {
            if (entered) {
              mark(end);
              visitTryCatchBlock(start, end, handler, "java/lang/Throwable");
              mark(handler);
              unwind();
              close(false);
              // Bypass onMethodExit for the handler's rethrow.
              mv.visitInsn(ATHROW);
            }
            super.visitMaxs(maxStack, maxLocals);
          }
        };
      }
    }, ClassReader.EXPAND_FRAMES);
    if (!missing.isEmpty()) throw new IllegalArgumentException("the class " + reader.getClassName() + " has no method " + missing.keySet());
    return writer.toByteArray();
  }

  private static final class ImagePackages {
    static final Map<String, ResolvedModule> MODULES = modules();

    private static Map<String, ResolvedModule> modules() {
      var packages = new HashMap<String, ResolvedModule>();
      var boot = ModuleLayer.boot();
      for (var module : boot.configuration().modules()) {
        ClassLoader loader = boot.findModule(module.name()).orElseThrow().getClassLoader();
        if (loader != null && loader != ClassLoader.getPlatformClassLoader()) continue;
        var descriptor = module.reference().descriptor();
        if (descriptor.isOpen()) continue;
        for (String pkg : descriptor.packages()) {
          if (descriptor.opens().stream().noneMatch(o -> !o.isQualified() && o.source().equals(pkg))) {
            packages.put(pkg, module);
          }
        }
      }
      return Map.copyOf(packages);
    }
  }

  private static boolean imageContains(ResolvedModule module, String resource) throws IOException {
    try (var reader = module.reference().open()) {
      return reader.find(resource).isPresent();
    }
  }

  private static boolean imageOwner(String owner, ImageContent content) {
    String leaf = owner;
    if (owner.startsWith("[")) {
      Type element = Type.getType(owner).getElementType();
      if (element.getSort() != Type.OBJECT) return true;
      leaf = element.getInternalName();
    }
    int slash = leaf.lastIndexOf('/');
    if (slash < 0) return false;
    var module = ImagePackages.MODULES.get(leaf.substring(0, slash).replace('/', '.'));
    if (module == null) return false;
    try {
      return content.contains(module, leaf + ".class");
    } catch (IOException | RuntimeException e) {
      throw new IllegalArgumentException("cannot read the image for call owner: " + owner, e);
    }
  }

  private static void rejectUnsupportedConstructors(ClassReader reader, Map<String, Integer> slots, boolean calls) {
    String className = reader.getClassName();
    reader.accept(new ClassVisitor(Opcodes.ASM9) {
      @Override public MethodVisitor visitMethod(int access, String name, String desc, String signature, String[] exceptions) {
        if (!name.equals("<init>") || (!calls && !slots.containsKey(name + desc))) return null;
        return new AnalyzerAdapter(Opcodes.ASM9, className, access, name, desc, null) {
          boolean writesReceiver, delegatesReceiver;

          private void rejectLocal0() {
            // close() reads the fresh receiver from local 0. Any replacement makes that result unreliable,
            // even if a different path restores it or the replacement is another reference of the same type.
            throw new IllegalArgumentException("CONSTRUCTOR_LOCAL0: " + className + desc + " overwrites receiver local 0");
          }

          @Override public void visitVarInsn(int opcode, int varIndex) {
            if (varIndex == 0 && opcode >= Opcodes.ISTORE && opcode <= Opcodes.ASTORE) rejectLocal0();
            super.visitVarInsn(opcode, varIndex);
          }

          @Override public void visitIincInsn(int varIndex, int increment) {
            if (varIndex == 0) rejectLocal0();
            super.visitIincInsn(varIndex, increment);
          }

          private boolean uninitializedReceiver(int operands) {
            // AnalyzerAdapter expands long/double to two slots. Unreachable or missing frames are unknown.
            return stack == null || stack.size() < operands
                || Opcodes.UNINITIALIZED_THIS.equals(stack.get(stack.size() - operands));
          }

          @Override public void visitFieldInsn(int opcode, String owner, String field, String descriptor) {
            if (opcode == Opcodes.PUTFIELD && owner.equals(className)
                && uninitializedReceiver(1 + Type.getType(descriptor).getSize())) writesReceiver = true;
            super.visitFieldInsn(opcode, owner, field, descriptor);
          }

          @Override public void visitMethodInsn(int opcode, String owner, String method, String descriptor, boolean isInterface) {
            if (opcode == Opcodes.INVOKESPECIAL && owner.equals(className) && method.equals("<init>")) {
              int operands = 1;
              for (Type argument : Type.getArgumentTypes(descriptor)) operands += argument.getSize();
              if (uninitializedReceiver(operands)) delegatesReceiver = true;
            }
            super.visitMethodInsn(opcode, owner, method, descriptor, isInterface);
          }

          @Override public void visitEnd() {
            // The two sites may occur in either code-array order or on different paths. Refuse conservatively.
            if (writesReceiver && delegatesReceiver) {
              throw new IllegalArgumentException("CONSTRUCTOR_PREWRITE: " + className + desc + " writes an uninitialized receiver and calls this(...)");
            }
            super.visitEnd();
          }
        };
      }
    }, ClassReader.EXPAND_FRAMES);
  }
}
