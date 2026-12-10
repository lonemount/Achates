package review;
import java.nio.file.*;
public final class Q3 {
  public static void main(String[] a) throws Exception {
    var problems = achates.fixture.Assembler.assemble(Path.of(a[0]), Path.of(a[1]));
    System.out.println("problems: " + problems);
  }
}
