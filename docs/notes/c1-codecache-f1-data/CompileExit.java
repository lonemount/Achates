import achates.cli.Main;
import achates.fixture.Compilers;
import java.nio.file.Path;
import java.util.List;
public class CompileExit {
  public static void main(String[] args) throws Exception {
    Class<?> client = Class.forName("achates.fixture.KotlinServer");
    var start = client.getDeclaredMethod("start", List.class);
    start.setAccessible(true);
    Object broken = start.invoke(null, List.of(Path.of(System.getProperty("java.home"), "bin", "java").toString(), "absent.c1.Server"));
    var field = Compilers.class.getDeclaredField("server"); field.setAccessible(true); field.set(null, broken);
    int result = Main.commandLine().execute("fixtures", "build", "--out", "build/c1-codecache-f1/exit-plant", "tests/fixtures/kotlin/spec/Arith.kt");
    System.out.println("compile-server-failure CLI exit=" + result);
    if (result != 2) throw new IllegalStateException("expected tool exit 2");
  }
}
