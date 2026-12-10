package achates.jvmrun;

import static org.junit.jupiter.api.Assertions.*;
import java.nio.file.*;
import java.util.*;
import java.io.*;
import java.lang.reflect.*;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
@Tag("solo")
class ChannelLifecycleTest {
  @Test
  void bootstrapIsPrivateAndRemovedAndStdinIsClosedBeforeTheFirstRequest()throws Exception {
    var request=Worker.class.getDeclaredMethod("request",String.class,long.class);request.setAccessible(true);
    try(var worker=new Worker(List.of(),List.of("-cp",System.getProperty("java.class.path"),Child.class.getName()))) {
      assertEquals(Optional.of("0700 128 removed stdin-eof"),request.invoke(worker,"prepare\trequest",10000L));
      Field channel=Worker.class.getDeclaredField("channel");channel.setAccessible(true);
      Object object=channel.get(worker);
      for(String name:List.of("path","directory")){
        Field path=object.getClass().getDeclaredField(name);path.setAccessible(true);
        assertFalse(Files.exists((Path)path.get(object)),name);
      }
      Process process=(Process)get(worker,"process");
      assertThrows(IOException.class,()->{process.getOutputStream().write(1);process.getOutputStream().flush();});
    }
  }
  private static Object get(Object object,String name)throws Exception {
    Field f=object.getClass().getDeclaredField(name);f.setAccessible(true);return f.get(object);
  }
  @Test
  void aCutRequestGetsNoReplyFromTheActualWorker()throws Exception {
    try(var worker=new Worker(List.of())) {
      var frames=(achates.value.EvidenceFrames)get(worker,"frames");
      var socket=(java.nio.channels.SocketChannel)get(frames,"socket");
      achates.launch.FramePlants.send(socket,"1 8\nprepare");
      socket.shutdownOutput();
      Process process=(Process)get(worker,"process");
      assertTrue(process.waitFor(10,java.util.concurrent.TimeUnit.SECONDS));
      assertNotEquals(0,process.exitValue());
      var failure=(IOException)get(worker,"protocolFailure");
      // WorkerMain exits without an answer; the parent never queues an outcome.
      var lines=(java.util.concurrent.BlockingQueue<?>)get(worker,"lines");
      assertFalse(lines.stream().anyMatch(x->x.toString().startsWith("ok")));
    }
  }
  public static final class Child {
    public static void main(String[] args)throws Exception {
      var in=new BufferedReader(new InputStreamReader(System.in));
      Path path=Path.of(in.readLine());String secret=in.readLine();
      assertEquals("rwx------",java.nio.file.attribute.PosixFilePermissions.toString(Files.getPosixFilePermissions(path.getParent())));
      assertEquals(32,secret.length());
      var socket=java.nio.channels.SocketChannel.open(java.net.StandardProtocolFamily.UNIX);
      socket.connect(java.net.UnixDomainSocketAddress.of(path));
      achates.launch.FramePlants.send(socket,secret+"\n");
      var frames=new achates.value.EvidenceFrames(socket);
      var request=frames.read(1); // the first request follows the cleanup and stdin close
      assertFalse(Files.exists(path));assertFalse(Files.exists(path.getParent()));
      assertEquals(-1,in.read());
      frames.write(request.serial(),"0700 128 removed stdin-eof");
      frames.read(2);
    }
  }
}
