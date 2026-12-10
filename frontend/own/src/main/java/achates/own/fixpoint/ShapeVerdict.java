package achates.own.fixpoint;

/**
 * A state that the emitter's own check refuses in the checker's output. Discard this document's tentative counts and
 * leave its verdicts for that unchanged check; counting must not move an emitter catch into the planted checker
 * (decision M5-F3b-guards). This is deliberately separate from naming refusals and layout implementation failures.
 */
final class ShapeVerdict extends RuntimeException {
    private static final long serialVersionUID = 1L;

    ShapeVerdict(String message) { super(message); }
}
