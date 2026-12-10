package achates.own;

import achates.ir.Ir;
import java.util.List;

/**
 * The manifest document of {@code docs/ownership.md} section 8: one entry for each method of the IR document, in the same order. {@link
 * ManifestWriter} writes its bytes.
 *
 * @param irSha256 the SHA-256 of the bytes of the IR document that the checker read, as 64 lower-case hexadecimal digits
 */
public record Manifest(String irSha256, List<Entry> methods) {
    /** The schema string of the document. */
    public static final String SCHEMA = "achates-manifest/0.1";

    public Manifest {
        methods = List.copyOf(methods);
    }

    /** An entry: {@link Accepted} or {@link Rejected}. */
    public sealed interface Entry permits Accepted, Rejected {
        String id();
    }

    /**
     * An {@code ACCEPTED} entry (section 8). {@code reads}, {@code writes} and {@code returns.updated} are names of reference parameters, in
     * parameter order; {@code callees} are ids, ascending by their UTF-8 bytes; {@code assumes} are the words of {@code docs/promise/assumptions.md}
     * section 4 in the order of section 8; {@code hazards} are words in the order of section 8; {@code externals} is empty in M3.
     */
    public record Accepted(String id, String lean, List<String> reads, List<String> writes, Returns returns, List<String> assumes, List<String> externals,
            List<String> callees, List<String> hazards) implements Entry {
        public Accepted {
            reads = List.copyOf(reads);
            writes = List.copyOf(writes);
            assumes = List.copyOf(assumes);
            externals = List.copyOf(externals);
            callees = List.copyOf(callees);
            hazards = List.copyOf(hazards);
        }
    }

    /** What a method returns: {@code kind} is {@code "void"}, {@code "value"} or {@code "fresh"}; {@code updated} is {@code writes}. */
    public record Returns(String kind, List<String> updated) {
        public Returns {
            updated = List.copyOf(updated);
        }
    }

    /** A {@code REJECTED} entry: every reason (section 7), in the order of section 7 for the checker's own, as the IR gives them for a refused method. */
    public record Rejected(String id, List<Ir.Reason> reasons) implements Entry {
        public Rejected {
            reasons = List.copyOf(reasons);
        }
    }
}
