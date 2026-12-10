package achates.lift;

import achates.ir.Ir;
import achates.kotlin.MetadataFacts;
import java.util.Optional;
import org.objectweb.asm.tree.ClassNode;

/**
 * The reviewer's probe for M6-flake7 (not product code, no fixture): a class of the lifter that reads Achates' Kotlin reader the way
 * M6-T1c's {@code KotlinFlags} does (its {@code read}, {@code method}, {@code irParameter}, {@code result}, {@code nullable} and
 * {@code unsigned}). Cp7 compiles it with {@code frontend/lift}'s main sources, in memory, as RunCatalog's {@code plant} compiles them.
 */
final class KotlinFlags7 {
    private KotlinFlags7() {
    }

    static boolean flagged(ClassNode owner, Ir.Compiler compiler, String name, String descriptor) {
        Optional<MetadataFacts.MethodFlags> flags = MetadataFacts.read(owner, compiler).method(name, descriptor);
        return flags.map(f -> f.result().nullable() || f.irParameter(0).unsigned()).orElse(false);
    }
}
