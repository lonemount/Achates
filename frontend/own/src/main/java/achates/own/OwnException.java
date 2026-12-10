package achates.own;

/**
 * The checker writes no manifest for this document. The reasons are document-level and never a verdict on one method: a name that
 * {@code docs/naming.md} refuses for an accepted method, or a bound on the work of the analysis ({@code docs/ownership.md} section 1, "Limits").
 */
public final class OwnException extends Exception {
    private static final long serialVersionUID = 1L;
    private final boolean internal;

    public OwnException(String message) {
        super(message);
        this.internal = false;
    }

    private OwnException(String message, Throwable cause) {
        super(message, cause);
        this.internal = true;
    }

    /** An unexpected tool exception, preserving the existing diagnostic. */
    public static OwnException internal(String message, Throwable cause) {
        return new OwnException(message, cause);
    }

    public boolean internal() {
        return internal;
    }
}
