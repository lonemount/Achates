package achates.emit;

/**
 * The emitter cannot write this document: it is not a valid document, it asks for something M1 does not do, or a name
 * in it cannot be written as a Lean name. Nothing is emitted partly.
 */
public final class EmitException extends Exception {
    private static final long serialVersionUID = 1L;
    private final boolean internal;

    public EmitException(String message) {
        super(message);
        this.internal = false;
    }

    private EmitException(String message, Throwable cause) {
        super(message, cause);
        this.internal = true;
    }

    /** An unexpected tool exception, preserving the existing diagnostic. */
    public static EmitException internal(String message, Throwable cause) {
        return new EmitException(message, cause);
    }

    public boolean internal() {
        return internal;
    }
}
