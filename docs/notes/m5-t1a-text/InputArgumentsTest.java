package achates.measure;
import java.lang.management.ManagementFactory;
import org.junit.jupiter.api.Test;
public class InputArgumentsTest {
  @Test void arguments() {
    System.out.println("M5_INPUT_ARGUMENTS=" + ManagementFactory.getRuntimeMXBean().getInputArguments());
    System.out.println("M5_MAX_HEAP=" + Runtime.getRuntime().maxMemory());
  }
}
