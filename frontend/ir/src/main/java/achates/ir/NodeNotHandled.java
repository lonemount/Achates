package achates.ir;

/**
 * A consumer of the IR met a construct of M4 that a later task teaches it (decision "M4-plan", item 3). The consumer's run
 * ends with this error: never with a verdict, a manifest or generated code, since a consumer that skipped or guessed at a
 * node it does not know would write a model of something other than the method. The message names the consumer, the
 * construct and the task that adds the handling, so that the task finds each site by this class and removes it.
 */
public final class NodeNotHandled extends UnsupportedOperationException {
    private static final long serialVersionUID = 1L;

    private final String consumer;
    private final String construct;
    private final String task;

    /**
     * @param consumer the component that stopped ("the checker", "the emitter", "the structurer")
     * @param construct what it met, as {@link M4Nodes#first} spells it
     * @param task the task of {@code plan/M4-tasks.md} that handles it (for example {@code M4-T1d})
     */
    public NodeNotHandled(String consumer, String construct, String task) {
        super(consumer + " does not handle " + construct + " yet: " + task + " handles it (decision \"M4-plan\", item 3; docs/ir-spec.md, M4 subset)");
        this.consumer = consumer;
        this.construct = construct;
        this.task = task;
    }

    public String consumer() {
        return consumer;
    }

    public String construct() {
        return construct;
    }

    public String task() {
        return task;
    }
}
