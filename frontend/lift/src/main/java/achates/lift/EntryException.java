package achates.lift;

/**
 * A usage error: an entry that names nothing the lifter can be asked about (a malformed id, a class or method that
 * does not exist, a method without code). It is not a refusal: a refusal is a record in the document
 * ({@code docs/ir-spec.md} section 7), and this is a mistake of the caller ({@code docs/ir-spec.md} 2.2, A2).
 */
public final class EntryException extends Exception {
    private static final long serialVersionUID = 1L;

    public EntryException(String message) {
        super(message);
    }
}
