package achates.lift;

import java.lang.instrument.Instrumentation;

/** Child main for LaunchFrameProcessTest; no JUnit dependency in the launched program. */
public final class LaunchFrameProbe {
    public static void main(String[] args) {
        String problem = JvmVerifier.problem();
        System.out.println(problem == null ? "none" : problem);
        if (problem != null) { System.out.println("internal=" + JvmVerifier.measurementProblem().internal()); }
    }

    /** A manifest agent that changes no state: R2 must still refuse it. */
    public static final class Agent {
        public static void agentmain(String args, Instrumentation instrumentation) {}
    }
}
