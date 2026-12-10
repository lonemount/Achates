package achates.lift;

/**
 * The tool cannot give a faithful answer for a method: the JVM's verifier rejects its class, or the class cannot be
 * linked ({@link JvmVerifier}), or two independent readings of it disagree (ASM's analysis and the StackMapTable,
 * ASM's instruction list and the bytes of the Code attribute), or the lifter's own abstract stack disagrees with the
 * verifier's. This is a failure of the tool and never a refusal:
 * PLAN section 7 has no reason code for it, and a refusal with a reason that is not true would hide a bug
 * ({@code docs/ir-spec.md} L12, A6). The message starts with the method id.
 */
public final class LiftFailure extends Exception {
    private static final long serialVersionUID = 1L;

    private final String methodId;
    private final boolean internal;

    public LiftFailure(String methodId, String message) {
        super(methodId + ": " + message);
        this.methodId = methodId;
        this.internal = false;
    }

    public LiftFailure(String methodId, String message, Throwable cause) {
        this(methodId, message, cause, false);
    }

    private LiftFailure(String methodId, String message, Throwable cause, boolean internal) {
        super(methodId + ": " + message, cause);
        this.methodId = methodId;
        this.internal = internal;
    }

    /** An unexpected tool exception, rather than a failure decided by a component's check. */
    public static LiftFailure internal(String methodId, String message, Throwable cause) {
        return new LiftFailure(methodId, message, cause, true);
    }

    public boolean internal() {
        return internal;
    }

    /** The id ({@code pkg.Class#name(desc)}) of the method that could not be lifted. */
    public String methodId() {
        return methodId;
    }
}
