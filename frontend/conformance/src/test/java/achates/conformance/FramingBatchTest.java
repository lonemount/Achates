package achates.conformance;

import static org.junit.jupiter.api.Assertions.*;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.Semaphore;
import javax.tools.ToolProvider;
import achates.verify.EvidenceJvm;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/** P7b/P8b: the real interpreted and compiled JVM batch, with a foreign stdout writer. */
@Tag("fast")
class FramingBatchTest {
  @ParameterizedTest
  @ValueSource(strings={"warning", "print"})
  void foreignOutputDoesNotShiftRows(String mode) throws Exception {
    Path root=Path.of("").toAbsolutePath(); while(!Files.exists(root.resolve("versions.toml"))) root=root.getParent();
    Path tmp=Files.createTempDirectory(Files.createDirectories(root.resolve("build/m6-p1-f1/part7b/batch")),mode);
    String effect=mode.equals("warning") ? "try {new Thread(null,()->{},\"w\",1L<<47).start();}catch(OutOfMemoryError e){}" : "System.out.println(\"{\\\"v\\\":\\\"achates-value/0.1\\\",\\\"ok\\\":99,\\\"post\\\":[]}\");";
    Path source=Files.writeString(tmp.resolve("Conf.java"),"public class Conf {static int calls; public static int run(int a,int b){if(++calls==2){"+effect+"}return a+b;} public static void warm(){} }");
    assertEquals(0,ToolProvider.getSystemJavaCompiler().run(null,null,null,"--release","21","-d",tmp.toString(),source.toString()));
    var input=new ArrayList<String>(); var expected=new ArrayList<String>();
    for(int i=1;i<=5;i++) {input.add("{\"v\":\"achates-value/0.1\",\"args\":["+i+","+i+"]}"); expected.add("{\"v\":\"achates-value/0.1\",\"ok\":"+(i+i)+",\"post\":[]}");}
    for(boolean compiled:List.of(false,true)) {
      var flags=new ArrayList<>(List.of("-Xmx512m","-Xss1m","-XX:+UseSerialGC","-XX:TieredStopAtLevel=1","-Xshare:off","-XX:+DisableAttachMechanism"));
      flags.addAll(List.of("-cp",Harness.jvmClasspath(),JvmBatch.class.getName(),"iadd",tmp.toString()));
      if(compiled) flags.add("warm");
      var result=BatchProcess.runJvm(EvidenceJvm.command(Path.of(System.getProperty("java.home")),flags),null,input,2000,10000,BatchProcess.MAX_FAILURES,BatchProcess.NO_ADDRESS_SPACE_LIMIT);
      assertEquals(0,result.crashes(),result.stderr()); assertEquals(0,result.timeouts()); assertEquals(expected,result.lines());
      if(mode.equals("warning")) assertTrue(result.stderr().contains("warning"),result.stderr());
      else assertTrue(result.stderr().contains("99"),result.stderr());
    }
  }

  @org.junit.jupiter.api.Test
  void jvmDiagnosticsAreDrainedAfterTheExitedChildIsWaitedFor() throws Exception {
    Path root=Path.of("").toAbsolutePath(); while(!Files.exists(root.resolve("versions.toml"))) root=root.getParent();
    Path tmp=Files.createTempDirectory(Files.createDirectories(root.resolve("build/m12-t6b/jvm-drain")),"held-");
    Path source=Files.writeString(tmp.resolve("Conf.java"),"public class Conf {public static int run(int a,int b){System.err.println(\"late-diagnostic\");return a+b;} public static void warm(){} }");
    assertEquals(0,ToolProvider.getSystemJavaCompiler().run(null,null,null,"--release","21","-d",tmp.toString(),source.toString()));
    var flags=new ArrayList<>(List.of("-Xmx512m","-Xss1m","-XX:+UseSerialGC","-XX:TieredStopAtLevel=1","-Xshare:off","-XX:+DisableAttachMechanism",
        "-cp",Harness.jvmClasspath(),JvmBatch.class.getName(),"iadd",tmp.toString()));
    Semaphore drains=new Semaphore(0);
    BatchProcess.Seam seam=new BatchProcess.Seam(drains::acquireUninterruptibly,()->drains.release(2),stream->stream,BatchProcess.DRAIN_DEADLINE_MILLIS);
    String input="{\"v\":\"achates-value/0.1\",\"args\":[2,3]}";
    var result=BatchProcess.runJvmWith(seam,EvidenceJvm.command(Path.of(System.getProperty("java.home")),flags),null,List.of(input),2000,10000,
        BatchProcess.MAX_FAILURES,BatchProcess.NO_ADDRESS_SPACE_LIMIT);
    assertEquals(List.of("{\"v\":\"achates-value/0.1\",\"ok\":5,\"post\":[]}"),result.lines(),result.stderr());
    assertTrue(result.stderr().contains("late-diagnostic"),result.stderr());
    assertFalse(result.stderr().contains(BatchProcess.STDERR_INCOMPLETE),result.stderr());
  }
}
