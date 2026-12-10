import java.lang.management.ManagementFactory;
import java.util.Arrays;
public class Launch {
  public static void main(String[] args) throws Exception {
    System.err.println("M5_INPUT_ARGUMENTS=" + ManagementFactory.getRuntimeMXBean().getInputArguments());
    System.err.println("M5_MAX_HEAP=" + Runtime.getRuntime().maxMemory());
    Class.forName(args[0]).getMethod("main", String[].class).invoke(null, (Object)Arrays.copyOfRange(args, 1, args.length));
  }
}
