package achates.cli;

import achates.emit.Emitted;
import achates.ir.Ir;
import achates.ir.IrException;
import achates.ir.JsonTree;
import achates.own.Manifest;
import achates.own.OwnChecker;
import achates.own.OwnException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HexFormat;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.TreeSet;

/**
 * What {@code achates lean} reads of a manifest before it emits (M3-T3c, decision "M3-T9c"): the manifest must be a manifest ({@code schema}), name the document
 * it is given ({@code ir_sha256}: the SHA-256 of the bytes of the file, {@code docs/ownership.md} section 8) and list its methods, in its order. Every
 * entry must be the checker's own for the same method ({@link #requireEntries}), so the verdicts are the checker's.
 */
final class Manifests {
    private Manifests() {}

    /** The manifest does not go with the document, or is not a manifest. */
    static final class Refused extends Exception {
        private static final long serialVersionUID = 1L;

        Refused(String message) {
            super(message);
        }
    }

    /** SHA-256 of {@code bytes} as 64 lower-case hexadecimal digits. */
    static String sha256(byte[] bytes) {
        try {
            return HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(bytes));
        } catch (NoSuchAlgorithmException e) {
            throw new IllegalStateException(e);
        }
    }

    /**
     * Checks {@code manifest} against the IR file {@code irBytes} that was read and validated as {@code doc}.
     *
     * @throws Refused the text is not a manifest, its digest is not that of the file, or its methods are not the document's
     */
    static void require(byte[] manifest, byte[] irBytes, Ir.Document doc) throws Refused {
        JsonTree.Node root;
        try {
            root = JsonTree.parse(manifest);
        } catch (JsonTree.SyntaxException e) {
            throw new Refused("not a manifest: " + e.getMessage());
        }
        if (!(root instanceof JsonTree.Obj top)) {
            throw new Refused("not a manifest: the text is not an object");
        }
        if (!(top.members().get("schema") instanceof JsonTree.Str schema) || !schema.value().equals(Manifest.SCHEMA)) {
            throw new Refused("not a manifest: schema is not \"" + Manifest.SCHEMA + "\"");
        }
        if (!(top.members().get("ir_sha256") instanceof JsonTree.Str digest)) {
            throw new Refused("not a manifest: no ir_sha256");
        }
        String own = sha256(irBytes);
        if (!digest.value().equals(own)) {
            throw new Refused("the manifest was written for another document: its ir_sha256 is " + digest.value() + ", the document's is " + own
                    + " (run `achates check` on this document)");
        }
        if (!(top.members().get("methods") instanceof JsonTree.Arr methods)) {
            throw new Refused("not a manifest: no methods");
        }
        List<String> listed = new ArrayList<>();
        for (JsonTree.Node n : methods.items()) {
            if (!(n instanceof JsonTree.Obj o) || !(o.members().get("id") instanceof JsonTree.Str id)) {
                throw new Refused("not a manifest: a method has no id");
            }
            listed.add(id.value());
        }
        List<String> mine = doc.methods().stream().map(Ir.Method::id).toList();
        if (!listed.equals(mine)) {
            throw new Refused("the manifest does not list the methods of the document, in its order (" + listed.size() + " listed, " + mine.size() + " in the document)");
        }
    }

    /**
     * Compares each entry of {@code manifest} (already accepted by {@link #require}) with the entry the checker gives the same method of the document
     * {@code irBytes}: the verdict, the reasons, the reads and writes, every member. A difference is refused, so that the manifest a person holds says what
     * the models were written from.
     *
     * @throws Refused an entry differs from the checker's, or the checker gives the document no manifest
     */
    static void requireEntries(byte[] manifest, byte[] irBytes) throws Refused {
        List<JsonTree.Node> mine;
        List<JsonTree.Node> checkers;
        try {
            mine = ((JsonTree.Arr) ((JsonTree.Obj) JsonTree.parse(manifest)).members().get("methods")).items();
            checkers = ((JsonTree.Arr) ((JsonTree.Obj) JsonTree.parse(OwnChecker.check(irBytes).manifestBytes())).members().get("methods")).items();
        } catch (JsonTree.SyntaxException e) {
            throw new Refused("not a manifest: " + e.getMessage());
        } catch (IrException | OwnException e) {
            NodeFailures.rethrow(e);
            PipelineFailures.root(e);
            PipelineFailures.rethrowInternal(e);
            throw new Refused("the checker gives the document no manifest: " + e.getMessage());
        }
        // `require` has checked that the ids are the document's, in its order, and the checker lists the same.
        for (int i = 0; i < mine.size(); i++) {
            JsonTree.Obj given = (JsonTree.Obj) mine.get(i);
            JsonTree.Obj checked = (JsonTree.Obj) checkers.get(i);
            if (given.equals(checked)) {
                continue;
            }
            String id = ((JsonTree.Str) checked.members().get("id")).value();
            Set<String> names = new TreeSet<>(given.members().keySet());
            names.addAll(checked.members().keySet());
            for (String name : names) {
                if (!Objects.equals(given.members().get(name), checked.members().get(name))) {
                    throw new Refused("the entry of " + id + " differs from the checker's: its member \"" + name + "\" is " + describe(given.members().get(name))
                            + ", the checker's is " + describe(checked.members().get(name)) + " (run `achates check` on this document)");
                }
            }
        }
    }

    private static String describe(JsonTree.Node node) {
        return node == null ? "missing" : node.toString();
    }

    /**
     * Checks the {@code lean} member of each accepted entry of {@code manifest} (already accepted by {@link #require}) against the name the emitter wrote for
     * that method ({@code docs/ownership.md} section 8): an accepted entry whose member is missing, is not a string, or differs from the emitter's name, or whose
     * method the emitter did not write, is refused. A rejected entry has no {@code lean} member and is not read.
     *
     * @throws Refused an accepted entry does not carry the name the emitter writes
     */
    static void requireLeanNames(byte[] manifest, List<Emitted.Method> emitted) throws Refused {
        Map<String, String> names = new HashMap<>();
        for (Emitted.Method m : emitted) {
            names.put(m.id(), m.leanName());
        }
        JsonTree.Arr methods;
        try {
            methods = (JsonTree.Arr) ((JsonTree.Obj) JsonTree.parse(manifest)).members().get("methods");
        } catch (JsonTree.SyntaxException e) {
            throw new Refused("not a manifest: " + e.getMessage());
        }
        for (JsonTree.Node n : methods.items()) {
            JsonTree.Obj entry = (JsonTree.Obj) n;
            if (!(entry.members().get("status") instanceof JsonTree.Str status) || !status.value().equals("ACCEPTED")) {
                continue;
            }
            String id = ((JsonTree.Str) entry.members().get("id")).value();
            String wrote = names.get(id);
            if (wrote == null) {
                throw new Refused("the entry of " + id + " is ACCEPTED, but the emitter writes no model of it");
            }
            if (!(entry.members().get("lean") instanceof JsonTree.Str lean)) {
                throw new Refused("the entry of " + id + " has no lean member; the emitter writes " + wrote);
            }
            if (!lean.value().equals(wrote)) {
                throw new Refused("the entry of " + id + " names its Lean function " + lean.value() + ", the emitter writes " + wrote);
            }
        }
    }
}
