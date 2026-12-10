package achates.jvmrun;

import static org.junit.jupiter.api.Assertions.*;
import achates.verify.MemoCache;
import achates.value.Value;
import achates.value.Outcome;
import achates.value.ValueCodec;
import java.nio.file.*;
import java.util.*;
import javax.tools.ToolProvider;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/** P6–P8: actual workers, cached second runs and later runners, never a substituted reader. */
@Tag("fast")
class FramingPayloadTest {
  @ParameterizedTest
  @ValueSource(strings={"error", "diffseq", "warning", "fdout", "sysout"})
  void eachCallKeepsItsOwnOutcomeAcrossReplay(String mode) throws Exception {
    Path root = Path.of("").toAbsolutePath();
    while (!Files.exists(root.resolve("versions.toml"))) root = root.getParent();
    Path tmp = Files.createTempDirectory(Files.createDirectories(root.resolve("build/m6-p1-f1/part7b/payload")), mode);
    Path classes = Files.createDirectory(tmp.resolve("classes"));
    Path source = Files.writeString(tmp.resolve("K.java"), """
      package p;
      public class K {
        public static int id(int x) { return x; }
        public static int warn(int x) { try { new Thread(null, () -> {}, "w", 1L<<47).start(); } catch (OutOfMemoryError e) {} return x+1; }
        public static int print(int x) throws Exception {
          new java.io.FileOutputStream(java.io.FileDescriptor.out).write(("{\\\"v\\\":\\\"achates-value/0.1\\\",\\\"ok\\\":99,\\\"post\\\":[]}\\n").getBytes(java.nio.charset.StandardCharsets.UTF_8)); return x+1;
        }
        public static int sysout(int x) { System.out.println("ok 99"); return x+1; }
        public static int n1(){return 1;} public static int n2(){return 2;} public static int n3(){return 3;} public static int n4(){return 4;}
        public static int n5(){return 5;} public static int n6(){return 6;} public static int n7(){return 7;} public static int n8(){return 8;}
      }
      """);
    Path error = Files.writeString(tmp.resolve("E2.java"), """
      package p;
      public class E2 { static { if (Boolean.TRUE) throw new AssertionError("first line\\nsecond line\\nthird line"); }
        public static int g(int x) {return x+1;} }
      """);
    assertEquals(0, ToolProvider.getSystemJavaCompiler().run(null,null,null,"--release","21","-d",classes.toString(),source.toString(),error.toString()));
    var cache = new MemoCache(tmp.resolve("store"));
    List<String> failures = new ArrayList<>();
    try (var runner = new JvmRunner(cache)) {
      if (mode.equals("error") || mode.equals("diffseq")) {
        var e=assertThrows(JvmRunException.class, () -> runner.run(List.of(classes), "p.E2#g(I)I", List.of(), List.of(input(1)),20000,true));
        if(!e.getMessage().contains("first line\nsecond line\nthird line")) failures.add("cut error: "+e);
      } else {
        String method = switch(mode) {case "warning" -> "warn"; case "fdout" -> "print"; default -> "sysout";};
        try { check(runner,classes,"p.K#"+method+"(I)I",input(1),2); } catch (Throwable e) { failures.add(e.toString()); }
      }
      if (!mode.equals("diffseq")) for (int i=10;i<=16;i++) {
        try { check(runner,classes,"p.K#id(I)I",input(i),i); } catch (Throwable e) { failures.add(e.toString()); }
      }
      if (mode.equals("diffseq")) for(int i=1;i<=8;i++) {
        try { check(runner,classes,"p.K#n"+i+"()I",empty(),i); } catch(Throwable e) { failures.add(e.toString()); }
      }
      if (!mode.equals("diffseq")) for(int i=15;i<=16;i++) try { check(runner,classes,"p.K#id(I)I",input(i),i); } catch(Throwable e) { failures.add(e.toString()); }
    }
    try(var runner = new JvmRunner(cache)) {
      if (!mode.equals("diffseq")) for(int i=15;i<=16;i++) try { check(runner,classes,"p.K#id(I)I",input(i),i); } catch(Throwable e) { failures.add("replay: "+e); }
      if(mode.equals("diffseq")) for(int i=1;i<=8;i++) try {check(runner,classes,"p.K#n"+i+"()I",empty(),i);} catch(Throwable e){failures.add("replay: "+e);}
    }
    assertEquals(List.of(),failures);
  }
  static String input(int n){return "{\"v\":\"achates-value/0.1\",\"args\":["+n+"]}";}
  static String empty(){return "{\"v\":\"achates-value/0.1\",\"args\":[]}";}
  static void check(JvmRunner r,Path classes,String id,String input,int expected)throws Exception{
    var result = r.run(List.of(classes),id,List.of(),List.of(input),20000,true);
    assertEquals(0,result.violationCount());
    var outcome=(Outcome.Ok)ValueCodec.decodeOutcome(result.lines().getFirst(), achates.value.ValueType.INT,List.of());
    assertEquals(new Value.Int(expected),outcome.value(),id);
  }
}
