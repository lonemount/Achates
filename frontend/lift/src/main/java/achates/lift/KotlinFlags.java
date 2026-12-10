package achates.lift;

import achates.ir.Ir;
import achates.kotlin.MetadataFacts;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.objectweb.asm.tree.ClassNode;

/** KN1–KN3/KN5: place the reader's flags without changing types, code or refusals. The cache is scoped to a lift pass. */
final class KotlinFlags {
    private final Ir.Compiler compiler;
    private final Map<String, MetadataFacts> classes = new HashMap<>();

    KotlinFlags(Ir.Compiler compiler) {
        this.compiler = compiler;
    }

    private MetadataFacts facts(ClassNode owner) {
        return classes.computeIfAbsent(owner.name, ignored -> MetadataFacts.read(owner, compiler));
    }

    /** An explicitly requested platform entry is still a platform class: no route may read its metadata. */
    private boolean enabled(World.Known owner) {
        return compiler == Ir.Compiler.kotlinc && owner.origin() == World.Origin.ANALYSED;
    }

    private MetadataFacts.MethodFlags method(ClassNode owner, String id) {
        MethodIds.Parsed parsed = MethodIds.parse(id).orElseThrow();
        return facts(owner).method(parsed.name(), parsed.descriptor()).orElse(null);
    }

    private static List<Ir.Param> params(List<Ir.Param> params, MetadataFacts.MethodFlags flags) {
        List<Ir.Param> out = new ArrayList<>();
        for (int i = 0; i < params.size(); i++) {
            Ir.Param p = params.get(i);
            MetadataFacts.Flags f = flags.irParameter(i);
            out.add(new Ir.Param(p.name(), p.type(), p.nullable() || f.nullable(), p.unsigned() || f.unsigned()));
        }
        return out;
    }

    private static Ir.Ret ret(Ir.Ret ret, MetadataFacts.MethodFlags flags) {
        return new Ir.Ret(ret.type(), ret.nullable() || flags.result().nullable(), ret.unsigned() || flags.result().unsigned());
    }

    BlockForm.Lifted apply(World.Known owner, BlockForm.Lifted method) {
        if (!enabled(owner)) { return method; }
        MetadataFacts.MethodFlags flags = method(owner.node(), method.id());
        return flags == null ? method : new BlockForm.Lifted(method.id(), method.compiler(), params(method.params(), flags),
                ret(method.ret(), flags), method.locals(), method.blocks());
    }

    Ir.Lifted apply(World.Known owner, Ir.Lifted method) {
        if (!enabled(owner)) { return method; }
        MetadataFacts.MethodFlags flags = method(owner.node(), method.id());
        return flags == null ? method : new Ir.Lifted(method.id(), method.compiler(), params(method.params(), flags),
                ret(method.ret(), flags), method.locals(), method.code(), method.outlines());
    }

    Ir.ClassRecord apply(World.Known owner, Ir.ClassRecord record) {
        if (!enabled(owner)) { return record; }
        MetadataFacts facts = facts(owner.node());
        List<Ir.FieldRecord> fields = new ArrayList<>();
        for (Ir.FieldRecord field : record.fields()) {
            MetadataFacts.Flags flags = facts.field(field.name(), field.type()).orElse(MetadataFacts.Flags.NONE);
            fields.add(new Ir.FieldRecord(field.name(), field.type(), field.isFinal(),
                    field.nullable() || flags.nullable(), field.unsigned() || flags.unsigned()));
        }
        return new Ir.ClassRecord(record.name(), record.kind(), record.superName(), fields, record.isSealed(), record.permitted());
    }
}
