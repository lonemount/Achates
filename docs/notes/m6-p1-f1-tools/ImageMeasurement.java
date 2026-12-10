import java.lang.management.ManagementFactory;
import java.nio.file.Files;
import java.nio.file.Path;
import achates.verify.JdkImage;

/** Single process/check measurement; no evidence, store or input-count change. */
public final class ImageMeasurement {
  public static void main(String[] args) throws Exception {
    var cpu = ManagementFactory.getThreadMXBean();
    long c = cpu.getCurrentThreadCpuTime(), w = System.nanoTime();
    String image = JdkImage.checkedTool();
    System.out.printf("checked=%s checks=1 wall=%.6f thread_cpu=%.6f\n", image, (System.nanoTime()-w)/1e9, (cpu.getCurrentThreadCpuTime()-c)/1e9);
    int directories = 0, files = 0, links = 0;
    try (var entries = Files.walk(Path.of(System.getProperty("java.home")))) {
      for (Path p : entries.toList()) {
        if (Files.isSymbolicLink(p)) links++;
        else if (Files.isDirectory(p)) directories++;
        else if (Files.isRegularFile(p)) files++;
        else throw new AssertionError("unexpected kind " + p);
      }
    }
    System.out.printf("directories=%d regular_files=%d links=%d\n", directories, files, links);
    if (directories != 88 || files != 248 || links != 205) throw new AssertionError("unexpected installation");
  }
}
