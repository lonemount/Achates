import achates.fixture.Assembler;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Assembles listings with the product's assembler (the CLI install's fixture jar) into one directory of class files:
 * Asm1b <listing>... <out dir>. The assembler takes no escape in a name, so the text "\\u" followed by four hex digits is first replaced
 * by that character (round 1's Detail1b.asm and Names1b.asm; the listings stay ASCII). Prints each class name, a character outside
 * ASCII 0x21-0x7E as <U+XXXX>. A helper, not a fixture.
 */
public class Asm1b {
  public static void main(String[] a) throws Exception {
    Path out = Path.of(a[a.length - 1]);
    for (int i = 0; i < a.length - 1; i++) {
      Matcher m = Pattern.compile("\\\\u([0-9a-fA-F]{4})").matcher(Files.readString(Path.of(a[i])));
      StringBuilder text = new StringBuilder();
      while (m.find()) m.appendReplacement(text, Matcher.quoteReplacement(String.valueOf((char) Integer.parseInt(m.group(1), 16))));
      m.appendTail(text);
      Map<String, byte[]> classes = Assembler.assemble(text.toString());
      for (Map.Entry<String, byte[]> c : classes.entrySet()) {
        Path f = out.resolve(c.getKey() + ".class");
        if (Files.exists(f)) throw new IllegalStateException("class " + c.getKey() + " twice");
        Files.createDirectories(f.getParent());
        Files.write(f, c.getValue());
        StringBuilder name = new StringBuilder();
        c.getKey().codePoints().forEach(cp -> name.append(cp > 0x20 && cp < 0x7f ? Character.toString(cp) : String.format("<U+%04X>", cp)));
        System.out.println("class " + name);
      }
    }
  }
}
