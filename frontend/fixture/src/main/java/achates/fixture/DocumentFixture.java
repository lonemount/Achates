package achates.fixture;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;

/** The build's document copy and method index. This module never parses IR. */
public final class DocumentFixture {
  private DocumentFixture() {}
  public static final String COPY = "document.json";
  public static final String INDEX = "methods.tsv";

  @FunctionalInterface
  public interface Reader {
    /** Validate DF2 and return the ordered index; a document refusal is an IllegalArgumentException. */
    List<String> read(byte[] bytes);
  }

  /** Strip only the initial comment lines, preserving every byte of the document. */
  public static byte[] body(byte[] source) {
    int offset = 0;
    while (offset + 1 < source.length && source[offset] == '/' && source[offset + 1] == '/') {
      while (offset < source.length && source[offset++] != '\n') { }
    }
    return java.util.Arrays.copyOfRange(source, offset, source.length);
  }

  public static boolean built(Path dir) {
    return Files.isRegularFile(dir.resolve(COPY)) && Files.isRegularFile(dir.resolve(INDEX));
  }

  /** Read only the control build's index, never the document or a class file. */
  public static List<Resolver.Entry> entries(Path dir) throws IOException {
    List<Resolver.Entry> out = new ArrayList<>();
    String text = Files.readString(dir.resolve(INDEX));
    if (!text.endsWith("\n")) throw new IOException("incomplete document method index");
    for (String line : text.substring(0, text.length() - 1).split("\n", -1)) {
      String[] fields = line.split("\t", -1);
      if (fields.length != 2 || !(fields[0].equals("lifted") || fields[0].equals("refused"))) throw new IOException("invalid document method index");
      int hash = fields[1].indexOf('#');
      int paren = fields[1].indexOf('(', hash + 1);
      if (hash < 1 || paren <= hash + 1) throw new IOException("invalid indexed method id");
      String cls = fields[1].substring(0, hash);
      String name = fields[1].substring(hash + 1, paren), descriptor = fields[1].substring(paren);
      // IDs came from the control's IR reader. Header selectors have a narrower name grammar;
      // an unselected method (or a wildcard's suffix) may have any name that IR 2.2 permits.
      if (!cls.startsWith("document.") || !Selector.DESC.matcher(descriptor).matches()) throw new IOException("invalid indexed method id");
      out.add(new Resolver.Entry(cls.replace('.', '/'), new ClassFile.Method(name, descriptor, ClassFile.ACC_STATIC, List.of())));
    }
    return List.copyOf(out);
  }
}
