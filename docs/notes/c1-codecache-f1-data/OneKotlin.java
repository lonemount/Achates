import achates.fixture.Compilers;
import java.nio.file.*;
public class OneKotlin {
  public static void main(String[] args) throws Exception {
    var problems = Compilers.compile("kotlinc", Path.of(args[0]), Files.createDirectories(Path.of(args[1])));
    if (!problems.isEmpty()) throw new IllegalStateException(problems.toString());
    var field = Compilers.class.getDeclaredField("server");
    field.setAccessible(true);
    Object server = field.get(null);
    var process = server.getClass().getDeclaredField("process");
    process.setAccessible(true);
    System.out.println("server=" + ((Process) process.get(server)).pid());
    System.out.flush();
    Thread.sleep(3000); // The external probe reads VM.command_line and environ here.
  }
}
