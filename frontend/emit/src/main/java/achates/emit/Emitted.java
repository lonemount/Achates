package achates.emit;

import achates.ir.Ir;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * The output of one emission: the files of a generated package, what was modeled and what was not.
 *
 * @param files relative path to the complete text, in a fixed order; every text ends with one {@code \n}
 * @param methods executable entries, in document order, with their Lean names; internal marker functions are omitted
 * @param notEmitted the methods that have no model, with the reasons: those the document records as refused by the lifter, and those the
 *     checker rejects ({@link Source}); callable marker helpers have functions but no executable entries
 */
public record Emitted(Map<String, String> files, List<Method> methods, List<NotEmitted> notEmitted) {
    public Emitted {
        files = java.util.Collections.unmodifiableMap(new LinkedHashMap<>(files));
        methods = List.copyOf(methods);
        notEmitted = List.copyOf(notEmitted);
    }

    /** An emitted method: its id and the Lean name of its function ({@code docs/naming.md}). */
    public record Method(String id, String leanName) {}

    /** Who gave up on a method. */
    public enum Source {
        /** The lifter: the document records the method as refused (docs/ir-spec.md section 7). */
        LIFTER,
        /** The checker: the method is lifted and its manifest entry is {@code REJECTED} (docs/ownership.md section 7). */
        CHECKER
    }

    /** A method that has no model, and the reasons ({@code source} gave at least one: V-RSN-1 for the lifter, section 7 for the checker). */
    public record NotEmitted(String id, List<Ir.Reason> reasons, Source source) {
        public NotEmitted {
            reasons = List.copyOf(reasons);
        }
    }

    /** Writes UTF-8 modules; an existing external template is a user copy and is never overwritten. */
    public void writeTo(Path dir) throws IOException {
        for (Map.Entry<String, String> f : files.entrySet()) {
            Path p = dir.resolve(f.getKey());
            Path parent = p.getParent();
            if (parent != null) {
                Files.createDirectories(parent);
            }
            if (f.getKey().equals(ExternalTemplate.FILE)) {
                try {
                    Files.writeString(p, f.getValue(), StandardCharsets.UTF_8, java.nio.file.StandardOpenOption.CREATE_NEW,
                            java.nio.file.StandardOpenOption.WRITE);
                } catch (java.nio.file.FileAlreadyExistsException e) { /* user copy, including a previous generated template */ }
            } else {
                Files.writeString(p, f.getValue(), StandardCharsets.UTF_8);
            }
        }
    }
}
