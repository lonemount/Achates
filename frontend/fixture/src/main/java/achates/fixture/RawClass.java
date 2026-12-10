package achates.fixture;

import java.io.ByteArrayOutputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.math.BigInteger;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/** Text-only model and direct JVMS 4.1 serializer. No class reader or ASM is used here. */
final class RawClass {
  record Token(String text, int line) {}
  record Pool(String label, String kind, List<Token> operands, int index, int line) {}
  record Item(String kind, Token value, List<Attribute> attributes) {}
  record Attribute(Token name, List<Item> payload) {}
  record Member(int access, Token name, Token descriptor, List<Attribute> attributes) {}
  record Listing(String ordinary, Map<String, RawClass> raw, java.util.Set<Integer> boundaries) {}

  final String name;
  final int line;
  int minor, major, access;
  Token self, parent;
  final List<Pool> pool = new ArrayList<>();
  final Map<String, Pool> labels = new LinkedHashMap<>();
  final List<Token> interfaces = new ArrayList<>();
  final List<Member> fields = new ArrayList<>(), methods = new ArrayList<>();
  final List<Attribute> attributes = new ArrayList<>();
  int next = 1;

  private RawClass(String name, int line) { this.name = name; this.line = line; }

  static Listing listing(String text) {
    String[] lines = text.split("\n", -1);
    StringBuilder ordinary = new StringBuilder();
    Map<String, RawClass> raw = new LinkedHashMap<>();
    java.util.Set<Integer> boundaries = new java.util.HashSet<>();
    List<Token> block = null;
    boolean inMethod = false;
    for (int i = 0; i < lines.length; i++) {
      String s = lines[i];
      List<String> head = s.stripLeading().startsWith("//") ? List.of() : Assembler.tokens(s, i + 1);
      if (block == null && !head.isEmpty() && head.getFirst().equals(".rawclass")) {
        if (inMethod) throw error(i + 1, "raw class inside a method");
        boundaries.add(i + 1);
        block = new ArrayList<>();
      }
      if (block != null) {
        lex(s, i + 1, block);
        ordinary.append('\n');
        if (!head.isEmpty() && head.getFirst().equals(".endclass")) {
          Parser p = new Parser(block);
          RawClass c = p.parse();
          if (raw.putIfAbsent(c.name, c) != null) throw error(c.line, "class " + c.name + " twice");
          block = null;
        }
      } else {
        ordinary.append(s).append('\n');
        if (!head.isEmpty() && head.getFirst().equals(".method")) inMethod = true;
        if (!head.isEmpty() && head.getFirst().equals(".end")) inMethod = false;
      }
    }
    if (block != null) throw error(block.getFirst().line(), "raw class is missing .endclass");
    return new Listing(ordinary.toString(), raw, boundaries);
  }

  private static void lex(String s, int line, List<Token> out) {
    for (int i = 0; i < s.length();) {
      char c = s.charAt(i);
      if (Character.isWhitespace(c)) { i++; continue; }
      if (c == ';') return;
      int start = i++;
      if (c == '"') {
        boolean closed = false;
        while (i < s.length()) {
          char at = s.charAt(i++);
          if (at == '\\') { if (i < s.length()) i++; }
          else if (at == '"') { closed = true; break; }
        }
        if (!closed) throw error(line, "unterminated string");
      } else if (c != '{' && c != '}') {
        while (i < s.length() && !Character.isWhitespace(s.charAt(i)) && s.charAt(i) != '{' && s.charAt(i) != '}') i++;
      }
      out.add(new Token(s.substring(start, i), line));
    }
  }

  static String internalName(Token t) {
    String n = t.text();
    if (n.isEmpty() || n.indexOf('.') >= 0 || n.indexOf(';') >= 0 || n.indexOf('[') >= 0
        || n.indexOf('\\') >= 0 || n.indexOf('\0') >= 0
        || java.util.Arrays.stream(n.split("/", -1)).anyMatch(String::isEmpty))
      throw error(t.line(), "not an internal binary name: " + n);
    return n;
  }

  private static Assembler.AsmError error(int line, String message) { return new Assembler.AsmError(line, message); }

  private static final class Parser {
    final List<Token> tokens;
    int pos;
    RawClass c;
    Parser(List<Token> tokens) { this.tokens = tokens; }
    Token take() {
      if (pos == tokens.size()) throw error(tokens.getLast().line(), "unexpected end of raw class");
      return tokens.get(pos++);
    }
    boolean at(String s) { return pos < tokens.size() && tokens.get(pos).text().equals(s); }
    void expect(String s) { Token t = take(); if (!t.text().equals(s)) throw error(t.line(), "expected " + s + ", got " + t.text()); }
    int u2() { return number(take(), 16).intValue(); }
    RawClass parse() {
      expect(".rawclass"); Token name = take();
      c = new RawClass(internalName(name), name.line());
      expect("version"); c.minor = u2(); c.major = u2();
      expect("pool");
      while (!at("access")) {
        Token label = take();
        if (!label.text().matches("[A-Za-z_][A-Za-z0-9_]*")) throw error(label.line(), "invalid pool label " + label.text());
        Token kind = take(); List<Token> operands = new ArrayList<>();
        switch (kind.text()) {
          case "utf8" -> { Token value = take(); operands.add(value); if (value.text().equals("bytes")) operands.add(take()); else quoted(value); }
          case "integer", "float", "long", "double", "class", "string", "methodType", "module", "package" -> operands.add(take());
          case "fieldref", "methodref", "interfaceMethodref", "nameAndType", "methodHandle", "dynamic", "invokeDynamic" -> { operands.add(take()); operands.add(take()); }
          default -> throw error(kind.line(), "unknown pool kind " + kind.text());
        }
        Pool p = new Pool(label.text(), kind.text(), operands, c.next, label.line());
        if (c.labels.putIfAbsent(p.label(), p) != null) throw error(label.line(), "pool label defined twice: " + p.label());
        c.pool.add(p); c.next += kind.text().equals("long") || kind.text().equals("double") ? 2 : 1;
        if (c.next > 65535) throw error(label.line(), "pool exceeds 65,534 indices");
      }
      expect("access"); c.access = u2(); expect("this"); c.self = take(); expect("super"); c.parent = take();
      while (at("interface")) { take(); c.interfaces.add(take()); }
      while (at("field")) { take(); c.fields.add(member()); }
      while (at("method")) { take(); c.methods.add(member()); }
      if (at("attributes")) { take(); c.attributes.addAll(table()); }
      // Bare attributes after the member section are class attributes only when there are no members.
      while (at("attribute")) c.attributes.add(attribute());
      expect(".endclass");
      if (pos != tokens.size()) throw error(take().line(), "item after .endclass");
      c.validate();
      return c;
    }
    Member member() {
      int flags = u2(); Token name = take(), descriptor = take(); List<Attribute> attrs = new ArrayList<>();
      while (at("attribute")) attrs.add(attribute());
      return new Member(flags, name, descriptor, attrs);
    }
    List<Attribute> table() {
      expect("{"); List<Attribute> attrs = new ArrayList<>();
      while (!at("}")) attrs.add(attribute());
      take(); return attrs;
    }
    Attribute attribute() {
      expect("attribute"); Token name = take(); expect("{"); List<Item> payload = new ArrayList<>();
      while (!at("}")) {
        Token kind = take();
        switch (kind.text()) {
          case "u1", "u2", "u4", "ref", "bytes" -> payload.add(new Item(kind.text(), take(), List.of()));
          case "attributes" -> payload.add(new Item(kind.text(), kind, table()));
          default -> throw error(kind.line(), "unknown payload item " + kind.text());
        }
      }
      take(); return new Attribute(name, payload);
    }
  }

  static BigInteger number(Token t, int bits) {
    String s = t.text();
    try {
      if (!(s.matches("[0-9]+") || s.matches("0x[0-9a-fA-F]+"))) throw new NumberFormatException();
      BigInteger n = new BigInteger(s.startsWith("0x") ? s.substring(2) : s, s.startsWith("0x") ? 16 : 10);
      if (n.signum() >= 0 && n.bitLength() <= bits) return n;
    } catch (NumberFormatException ignored) { }
    throw error(t.line(), "value outside u" + bits + ": " + s);
  }

  static String quoted(Token t) {
    if (!t.text().startsWith("\"") || !t.text().endsWith("\"")) throw error(t.line(), "expected quoted string");
    return Assembler.unescape(t.text().substring(1, t.text().length() - 1), t.line());
  }
  static byte[] hex(Token t) {
    if (t.text().equals("\"\"")) return new byte[0];
    if (!t.text().matches("(?:[0-9a-fA-F]{2})+")) throw error(t.line(), "bytes need pairs of hex digits (or \"\")");
    return java.util.HexFormat.of().parseHex(t.text());
  }
  int ref(Token t, boolean zero) {
    if (zero && t.text().equals("0")) return 0;
    Pool p = labels.get(t.text());
    if (p == null) throw error(t.line(), "undefined pool label " + t.text());
    return p.index();
  }
  String literal(Token t) {
    Pool p = labels.get(t.text());
    return p != null && p.kind().equals("utf8") && p.operands().size() == 1 ? quoted(p.operands().getFirst()) : null;
  }
  boolean entry(String name, String descriptor) {
    return methods.stream().anyMatch(m -> name.equals(literal(m.name())) && descriptor.equals(literal(m.descriptor()))
        && (m.access() & 0x0500) == 0 && code(m.attributes()));
  }
  private boolean code(List<Attribute> attrs) {
    List<Attribute> codes = attrs.stream().filter(a -> "Code".equals(literal(a.name()))).toList();
    if (codes.size() != 1) return false;
    List<Item> p = codes.getFirst().payload();
    return p.size() >= 3 && p.get(0).kind().equals("u2") && p.get(1).kind().equals("u2") && p.get(2).kind().equals("u4")
        && number(p.get(2).value(), 32).compareTo(BigInteger.ONE) >= 0
        && number(p.get(2).value(), 32).compareTo(BigInteger.valueOf(65535)) <= 0;
  }
  private void count(int n, int at) { if (n > 65535) throw error(at, "table exceeds 65,535 entries"); }
  private void validate() {
    ref(self, false); ref(parent, true); interfaces.forEach(t -> ref(t, false));
    count(interfaces.size(), line); count(fields.size(), line); count(methods.size(), line);
    for (Pool p : pool) {
      List<Token> a = p.operands();
      switch (p.kind()) {
        case "utf8" -> { byte[] b = utf(p); if (b.length > 65535) throw error(p.line(), "UTF entry exceeds 65,535 bytes"); }
        case "integer", "float" -> number(a.getFirst(), 32);
        case "long", "double" -> number(a.getFirst(), 64);
        case "methodHandle" -> { number(a.getFirst(), 8); ref(a.get(1), false); }
        case "dynamic", "invokeDynamic" -> { number(a.getFirst(), 16); ref(a.get(1), false); }
        default -> a.forEach(t -> ref(t, false));
      }
    }
    for (Member m : fields) { ref(m.name(), false); ref(m.descriptor(), false); validateAttributes(m.attributes()); }
    for (Member m : methods) { ref(m.name(), false); ref(m.descriptor(), false); validateAttributes(m.attributes()); }
    validateAttributes(attributes);
  }
  private void validateAttributes(List<Attribute> attrs) {
    count(attrs.size(), attrs.isEmpty() ? line : attrs.getFirst().name().line());
    for (Attribute a : attrs) {
      ref(a.name(), false);
      for (Item item : a.payload()) {
        switch (item.kind()) {
          case "u1" -> number(item.value(), 8);
          case "u2" -> number(item.value(), 16);
          case "u4" -> number(item.value(), 32);
          case "ref" -> ref(item.value(), false);
          case "bytes" -> hex(item.value());
          case "attributes" -> validateAttributes(item.attributes());
          default -> throw new AssertionError(item.kind());
        }
      }
      payloadLength(a.payload());
    }
  }
  private long payloadLength(List<Item> items) {
    long length = 0;
    for (Item i : items) {
      length += switch (i.kind()) {
        case "u1" -> 1L; case "u2", "ref" -> 2L; case "u4" -> 4L;
        case "bytes" -> hex(i.value()).length;
        case "attributes" -> 2L + i.attributes().stream().mapToLong(a -> 6L + payloadLength(a.payload())).sum();
        default -> throw new AssertionError(i.kind());
      };
      if (length >= 0x1_0000_0000L) throw error(line, "attribute payload exceeds u4 length");
    }
    return length;
  }
  private byte[] utf(Pool p) {
    if (p.operands().size() == 2) return hex(p.operands().get(1));
    String s = quoted(p.operands().getFirst());
    ByteArrayOutputStream out = new ByteArrayOutputStream();
    for (int i = 0; i < s.length(); i++) {
      int c = s.charAt(i);
      if (c >= 1 && c <= 0x7f) out.write(c);
      else if (c <= 0x7ff) { out.write(0xc0 | (c >> 6)); out.write(0x80 | (c & 63)); }
      else { out.write(0xe0 | (c >> 12)); out.write(0x80 | ((c >> 6) & 63)); out.write(0x80 | (c & 63)); }
    }
    return out.toByteArray();
  }
  byte[] write() {
    try {
      ByteArrayOutputStream bytes = new ByteArrayOutputStream(); DataOutputStream out = new DataOutputStream(bytes);
      out.writeInt(0xcafebabe); out.writeShort(minor); out.writeShort(major); out.writeShort(next);
      for (Pool p : pool) {
        List<Token> a = p.operands();
        int tag = switch (p.kind()) {
          case "utf8" -> 1; case "integer" -> 3; case "float" -> 4; case "long" -> 5; case "double" -> 6;
          case "class" -> 7; case "string" -> 8; case "fieldref" -> 9; case "methodref" -> 10;
          case "interfaceMethodref" -> 11; case "nameAndType" -> 12; case "methodHandle" -> 15;
          case "methodType" -> 16; case "dynamic" -> 17; case "invokeDynamic" -> 18; case "module" -> 19; case "package" -> 20;
          default -> throw new AssertionError(p.kind());
        };
        out.writeByte(tag);
        switch (p.kind()) {
          case "utf8" -> { byte[] b = utf(p); out.writeShort(b.length); out.write(b); }
          case "integer", "float" -> out.writeInt(number(a.getFirst(), 32).intValue());
          case "long", "double" -> out.writeLong(number(a.getFirst(), 64).longValue());
          case "methodHandle" -> { out.writeByte(number(a.getFirst(), 8).intValue()); out.writeShort(ref(a.get(1), false)); }
          case "dynamic", "invokeDynamic" -> { out.writeShort(number(a.getFirst(), 16).intValue()); out.writeShort(ref(a.get(1), false)); }
          default -> { for (Token t : a) out.writeShort(ref(t, false)); }
        }
      }
      out.writeShort(access); out.writeShort(ref(self, false)); out.writeShort(ref(parent, true));
      out.writeShort(interfaces.size()); for (Token t : interfaces) out.writeShort(ref(t, false));
      members(out, fields); members(out, methods); attributes(out, attributes); out.flush(); return bytes.toByteArray();
    } catch (IOException impossible) { throw new AssertionError(impossible); }
  }
  private void members(DataOutputStream out, List<Member> members) throws IOException {
    out.writeShort(members.size());
    for (Member m : members) { out.writeShort(m.access()); out.writeShort(ref(m.name(), false)); out.writeShort(ref(m.descriptor(), false)); attributes(out, m.attributes()); }
  }
  private void attributes(DataOutputStream out, List<Attribute> attrs) throws IOException {
    out.writeShort(attrs.size());
    for (Attribute a : attrs) { out.writeShort(ref(a.name(), false)); out.writeInt((int) payloadLength(a.payload())); payload(out, a.payload()); }
  }
  private void payload(DataOutputStream out, List<Item> items) throws IOException {
    for (Item i : items) switch (i.kind()) {
      case "u1" -> out.writeByte(number(i.value(), 8).intValue());
      case "u2" -> out.writeShort(number(i.value(), 16).intValue());
      case "u4" -> out.writeInt(number(i.value(), 32).intValue());
      case "ref" -> out.writeShort(ref(i.value(), false));
      case "bytes" -> out.write(hex(i.value()));
      case "attributes" -> attributes(out, i.attributes());
      default -> throw new AssertionError(i.kind());
    }
  }
}
