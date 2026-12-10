package achates.lift;

import achates.ir.Ir;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.Deque;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeSet;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldInsnNode;
import org.objectweb.asm.tree.FieldNode;
import org.objectweb.asm.tree.MethodNode;

/** One run's L38 decisions and immutable class batches. No requested-method filter can change a batch. */
final class ExtractedConstants {
    static final Comparator<Ir.FieldKey> KEY_ORDER = Comparator.comparing(Ir.FieldKey::className, MethodIds::compareUtf8)
            .thenComparing(Ir.FieldKey::name, MethodIds::compareUtf8)
            .thenComparing(k -> k.type().descriptor(), MethodIds::compareUtf8);
    private final World world;
    private final Map<String, Boolean> grammar = new HashMap<>();
    private final Map<String, Map<Ir.FieldKey, ConstantValues.Result>> batches = new HashMap<>();

    private final Map<String, World.Known> companions = new HashMap<>();

    ExtractedConstants(World world) {
        this.world = world;
    }

    record Refusal(String code, String detail) {}

    List<Refusal> reasons(ClassNode reader, MethodNode method, FieldInsnNode read) throws LiftFailure {
        // D1 consults only the actual reference owner and its declared field, and the reader's access package/class.
        if (!world.analysed(read.owner)) {
            return one("UNSUPPORTED_INSN", "getstatic");
        }
        World.Known known = world.classFile(read.owner);
        ClassNode holder = known.node();
        FieldNode field = holder.fields.stream().filter(f -> f.name.equals(read.name) && f.desc.equals(read.desc)).findFirst().orElse(null);
        boolean samePackage = packageOf(reader.name).equals(packageOf(holder.name));
        if (field == null || (holder.access & Opcodes.ACC_PUBLIC) == 0 && !samePackage
                || !access(reader.name, holder.name, field.access, samePackage)) {
            return one("UNSUPPORTED_INSN", "getstatic");
        }
        // D2's stages are ordered: flags, descriptor, class shape, writer scan.
        if ((field.access & (Opcodes.ACC_STATIC | Opcodes.ACC_FINAL)) != (Opcodes.ACC_STATIC | Opcodes.ACC_FINAL)) {
            return one("MUTABLE_STATIC", null);
        }
        if (!ConstantGrammar.type(field.desc)) {
            String leaf = field.desc.replace("[", "");
            return one(leaf.equals("F") || leaf.equals("D") ? "FLOAT" : "UNSUPPORTED_TYPE", field.desc);
        }
        if ((holder.access & Opcodes.ACC_INTERFACE) != 0 || !World.OBJECT.equals(holder.superName) || !holder.interfaces.isEmpty()) {
            return one("CLINIT_SIDE_EFFECT", null);
        }
        for (MethodNode mn : holder.methods) {
            if (mn.name.equals("<clinit>")) {
                continue;
            }
            for (var n : mn.instructions) {
                if (n.getOpcode() == Opcodes.PUTSTATIC && n instanceof FieldInsnNode f && f.name.equals(field.name) && f.desc.equals(field.desc)) {
                    return one("MUTABLE_STATIC", null); // regardless of owner or reachability
                }
            }
        }
        if (!World.className(holder.name) || !MethodIds.validPart(field.name)) {
            return one("CLINIT_SIDE_EFFECT", null);
        }
        String id = World.binary(reader.name) + "#" + method.name + method.desc;
        Boolean permits = grammar.get(holder.name);
        if (permits == null) {
            ConstantGrammar.Result result = ConstantGrammar.inspect(id, holder, known.bytes(), world::classFile);
            permits = result.permitted();
            if (result.companion() != null) companions.put(holder.name, result.companion());
            grammar.put(holder.name, permits);
        }
        if (!permits) {
            return one("CLINIT_SIDE_EFFECT", null);
        }
        if ((holder.version & 0xffff) == 50) {
            return one("VERIFIER_CHOICE", null);
        }
        World.Known companion = companions.get(holder.name);
        if (companion != null && (companion.node().version & 0xffff) == 50) return one("VERIFIER_CHOICE", null);
        Map<Ir.FieldKey, ConstantValues.Result> batch = batches.get(holder.name);
        if (batch == null) {
            List<Ir.FieldKey> keys = holder.fields.stream().filter(ConstantGrammar::field)
                    .map(f -> key(holder.name, f.name, f.desc)).sorted(KEY_ORDER).toList();
            Map<String, byte[]> definitions = new HashMap<>();
            definitions.put(World.binary(holder.name), known.bytes());
            if (companion != null) definitions.put(World.binary(companion.node().name), companion.bytes());
            batch = ConstantExtraction.read(id, World.binary(holder.name), definitions, keys);
            batches.put(holder.name, batch);
        }
        return batch.get(key(holder.name, field.name, field.desc)).reasons().stream().map(c -> new Refusal(c, null)).toList();
    }

    private static List<Refusal> one(String code, String detail) {
        return List.of(new Refusal(code, detail));
    }

    private static boolean access(String reader, String holder, int flags, boolean samePackage) {
        if ((flags & Opcodes.ACC_PUBLIC) != 0) {
            return true;
        }
        return (flags & Opcodes.ACC_PRIVATE) != 0 ? reader.equals(holder) : samePackage;
    }

    private static String packageOf(String internal) {
        return internal.substring(0, internal.lastIndexOf('/') + 1);
    }

    static Ir.FieldKey key(String holder, String name, String descriptor) {
        return new Ir.FieldKey(World.binary(holder), name, Ir.Type.of(descriptor).orElseThrow());
    }

    /** Only final lifted bodies contribute records; failed closure/structuring and unused batch fields are pruned here. */
    List<Ir.Constant> records(Collection<Ir.Method> methods) {
        List<Ir.Constant> records = new ArrayList<>();
        for (Ir.FieldKey key : readKeys(methods)) {
            ConstantValues.Result result = batches.get(World.internal(key.className())).get(key);
            if (result.constant() == null || !result.reasons().isEmpty()) {
                throw new IllegalStateException("a refused constant escaped the scan: " + key);
            }
            records.add(result.constant());
        }
        return List.copyOf(records);
    }

    /** The constants read by these methods, including nested regions and outlines (3.1: a static load is a whole assignment). */
    static java.util.Set<Ir.FieldKey> readKeys(Collection<Ir.Method> methods) {
        TreeSet<Ir.FieldKey> used = new TreeSet<>(KEY_ORDER);
        for (Ir.Method method : methods) {
            if (!(method instanceof Ir.Lifted lifted)) {
                continue;
            }
            Deque<Ir.Code> todo = new ArrayDeque<>(lifted.code());
            lifted.outlines().forEach(o -> todo.addAll(o.body()));
            while (!todo.isEmpty()) {
                switch (todo.remove()) {
                    case Ir.Assign a -> {
                        if (a.value() instanceof Ir.Load l && l.place() instanceof Ir.StaticPlace s) {
                            used.add(s.key());
                        }
                    }
                    case Ir.If i -> { todo.addAll(i.then()); todo.addAll(i.els()); }
                    case Ir.Switch s -> { s.cases().forEach(c -> todo.addAll(c.body())); todo.addAll(s.dflt()); }
                    case Ir.Loop l -> todo.addAll(l.body());
                    case Ir.Block b -> todo.addAll(b.body());
                    default -> { } // static loads are whole assignments (3.1)
                }
            }
        }
        return used;
    }
}
