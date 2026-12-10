package achates.structure;

/**
 * The structurer cannot give a faithful answer for a method: a check of its own found the block form or its own result
 * inconsistent (a graph that is not the lifter's, an arm that no label serves, a block generated twice or not at all), or the
 * document it wrote does not pass the validator of {@code achates.ir}. This is a failure of the tool and never a refusal: a
 * method is refused only for {@code IRREDUCIBLE_CFG} (section 13.2), and a refusal with a reason that is not true would hide a
 * bug ({@code docs/ir-spec.md} L12, A6). The message starts with the method id.
 */
public final class StructureFailure extends Exception {
    private static final long serialVersionUID = 1L;

    private final String methodId;
    private final boolean internal;

    public StructureFailure(String methodId, String message) {
        super(methodId + ": " + message);
        this.methodId = methodId;
        this.internal = false;
    }

    public StructureFailure(String methodId, String message, Throwable cause) {
        this(methodId, message, cause, false);
    }

    private StructureFailure(String methodId, String message, Throwable cause, boolean internal) {
        super(methodId + ": " + message, cause);
        this.methodId = methodId;
        this.internal = internal;
    }

    /** An unexpected tool exception, rather than a failure decided by a component's check. */
    public static StructureFailure internal(String methodId, String message, Throwable cause) {
        return new StructureFailure(methodId, message, cause, true);
    }

    public boolean internal() {
        return internal;
    }

    /** The id of the method that could not be structured. */
    public String methodId() {
        return methodId;
    }
}
