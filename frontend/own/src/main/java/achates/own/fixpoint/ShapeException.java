package achates.own.fixpoint;

/** A spelling refusal that the emitter reports before it writes the model. */
final class ShapeException extends Exception {
    private static final long serialVersionUID = 1L;
    ShapeException(String message) { super(message); }
}
