package achates.cli;

import achates.fixture.FixtureError;
import java.util.regex.Pattern;

/** Table S's before-any-run classifier. Only the reason code and the recorded type/frame are evidence. */
final class PartFailures {
    private PartFailures() {}

    private static final Pattern INTERNAL = Pattern.compile("^[a-z0-9]+: ([\\w.$]+) at ([\\w.$<>]+): .*$");

    static String status(FixtureError error) {
        return switch (error.rule()) {
            case "stop-mismatch", "ir-extract-failed", "lean-emit-failed", "manifest-failed", "document-mismatch" -> "fail";
            case "internal-error" -> trustedRuntime(error.message()) ? "fail" : "error";
            default -> "error";
        };
    }

    /** Resolver diagnostics retain item 3's selector identity; extraction parts have their own identity. */
    static String unit(FixtureError error, int index) {
        String kind = switch (error.rule()) {
            case "no-primary-class", "empty-entry", "no-class", "no-method", "ambiguous-selector", "bound-target", "bound-range",
                    "object-input", "witness-missing", "witness-signature" -> "selector";
            default -> "part";
        };
        return kind + "|" + index + "|" + error;
    }

    private static boolean trustedRuntime(String payload) {
        var match = INTERNAL.matcher(payload);
        if (!match.matches()) return false;
        try {
            Class<?> type = Class.forName(match.group(1), false, PartFailures.class.getClassLoader());
            if (!RuntimeException.class.isAssignableFrom(type) || java.io.UncheckedIOException.class.isAssignableFrom(type)) return false;
        } catch (ClassNotFoundException | LinkageError e) {
            return false;
        }
        for (String component : java.util.List.of("ir", "lift", "structure", "own", "emit", "kotlin")) {
            if (match.group(2).startsWith("achates." + component + ".")) return true;
        }
        return false;
    }
}
