package review;
import java.nio.file.*;
import java.util.*;
/** The plan's CF3 placement "as a class an entry calls": p.Entry#f()I calls p.Bad.g()I; p.Bad breaks one rule. */
public final class G3Callee {
  static byte[] entry() {
    Raw r = new Raw();
    int mr = r.methodRef("p/Bad", "g", "()I");
    r.methods.add(new Raw.Member(0x09, r.utf("f"), r.utf("()I"), List.of(r.attr("Code", Raw.code(1, 0, Raw.bytes(0xb8, mr >> 8, mr & 0xff, 0xac), List.of())))));
    return r.build(52, 0, 0x21, "p/Entry", "java/lang/Object");
  }
  static byte[] bad(int major, java.util.function.Consumer<Raw> body) {
    Raw r = new Raw();
    r.methods.add(new Raw.Member(0x09, r.utf("g"), r.utf("()I"), List.of(r.attr("Code", Raw.code(1, 0, Raw.bytes(0x04, 0xac), List.of())))));
    body.accept(r);
    return r.build(major, 0, 0x21, "p/Bad", "java/lang/Object");
  }
  static void write(Path out, String name, String rule, byte[] bad) throws Exception {
    Path d = out.resolve(name);
    Files.createDirectories(d.resolve("cp/p"));
    Files.write(d.resolve("cp/p/Entry.class"), entry());
    Files.write(d.resolve("cp/p/Bad.class"), bad);
    Files.writeString(d.resolve("case.txt"), "kind=stop\ncls=p.Bad\nrule=" + rule + "\nentries=p.Entry#f()I\n");
  }
  public static void main(String[] a) throws Exception {
    Path out = Path.of(a[0]);
    write(out, "callee-cf2-dupfield-52", "CF2", bad(52, r -> { int n = r.utf("x"), d = r.utf("I"); r.fields.add(new Raw.Member(0x09, n, d, List.of())); r.fields.add(new Raw.Member(0x09, n, d, List.of())); }));
    write(out, "callee-cf1-overlong-unused-52", "CF1", bad(52, r -> r.rawUtf(Raw.bytes(0xc1, 0x81))));
    write(out, "callee-cf1-overlong-unused-47", "CF1", bad(47, r -> r.rawUtf(Raw.bytes(0xc1, 0x81))));
    write(out, "callee-cf4-module-52", "CF4", bad(52, r -> r.attributes.add(r.attr("Module", Raw.u2s(r.module("m"), 0, 0, 0, 0, 0, 0, 0)))));
    write(out, "callee-cf4-smt-49", "CF4", bad(49, r -> r.methods.add(new Raw.Member(0x09, r.utf("m"), r.utf("()V"), List.of(r.attr("Code", Raw.code(0, 0, Raw.bytes(0xb1), List.of(r.attr("StackMapTable", Raw.u2s(0))))))))));
    System.out.println("ok");
  }
}
