import java.io.PrintWriter;
import org.junit.platform.engine.discovery.DiscoverySelectors;
import org.junit.platform.launcher.core.LauncherDiscoveryRequestBuilder;
import org.junit.platform.launcher.core.LauncherFactory;
import org.junit.platform.launcher.listeners.SummaryGeneratingListener;

/** Isolated Java 21 judge for a scratch overlay, never a tier or hook. */
public final class PlantJudge {
  private PlantJudge() {}
  public static void main(String[] args) {
    var request = LauncherDiscoveryRequestBuilder.request().selectors(DiscoverySelectors.selectClass(args[0])).build();
    var listener = new SummaryGeneratingListener();
    var launcher = LauncherFactory.create();
    launcher.registerTestExecutionListeners(listener);
    launcher.execute(request);
    var summary = listener.getSummary();
    var writer = new PrintWriter(System.out, true);
    summary.printTo(writer);
    summary.printFailuresTo(writer);
    if (summary.getTestsFoundCount() == 0 || summary.getTestsSkippedCount() != 0) System.exit(3);
    System.exit(summary.getTotalFailureCount() == 0 ? 0 : 1);
  }
}
