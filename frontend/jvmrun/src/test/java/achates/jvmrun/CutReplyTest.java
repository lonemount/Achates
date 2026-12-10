package achates.jvmrun;

import static org.junit.jupiter.api.Assertions.*;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.MethodSource;
import org.junit.jupiter.params.provider.Arguments;

/** P2: real stand-in JVMs, through the same launch and the actual Worker request queue. */
@Tag("fast")
@Tag("solo")
class CutReplyTest {
  static java.util.stream.Stream<Arguments> cuts() {
    return List.of("shape", "prepare", "generate", "call", "check").stream().flatMap(kind -> {
      String outcome = "{\"v\":\"achates-value/0.1\",\"ok\":0,\"post\":[]}";
      List<String> prefixes = switch (kind) {
        case "shape", "prepare" -> List.of("o", "ok");
        case "generate" -> List.of("{\"v\":", "{\"v\":\"achates-value/0.1\",\"args\":[null]}");
        case "call" -> List.of("{\"v\":", outcome);
        default -> List.of("{\"v\":", outcome + "\t", outcome + "\trule 4:", outcome + "\trule 4: finding");
      };
      return prefixes.stream().flatMap(prefix -> List.of("exit", "kill").stream().map(end -> Arguments.of(kind, prefix, end)));
    });
  }

  @ParameterizedTest
  @MethodSource("cuts")
  void everyReplyKindRequiresItsNewlineEvenWhenTheTextIsComplete(String kind, String prefix, String end) throws Exception {
    var request = Worker.class.getDeclaredMethod("request", String.class, long.class);
    request.setAccessible(true);
    String cp = System.getProperty("java.class.path");
        try (var worker = new Worker(List.of(), List.of("-cp", cp, Reply.class.getName(), prefix, end))) {
          var error = assertThrows(java.lang.reflect.InvocationTargetException.class,
              () -> request.invoke(worker, kind + "\trequest", 10_000L), kind + " " + prefix + " " + end);
          assertInstanceOf(JvmRunException.class, error.getCause());
          assertTrue(error.getCause().getMessage().contains("cut line"), error.getCause().toString());
          assertFalse(worker.alive());
        }
  }

  @Test
  void aTerminatedReplyBeforeExitStillCounts() throws Exception {
    var request = Worker.class.getDeclaredMethod("request", String.class, long.class);
    request.setAccessible(true);
    String cp = System.getProperty("java.class.path");
    try (var worker = new Worker(List.of(), List.of("-cp", cp, Reply.class.getName(), "ok\n", "exit"))) {
      assertEquals(java.util.Optional.of("ok"), request.invoke(worker, "prepare\trequest", 10_000L));
    }
  }

  public static final class Reply {
    public static void main(String[] args) throws Exception {
      // Connect through the real bootstrap, then deliberately cut the reply's frame.
      var in = new java.io.BufferedReader(new java.io.InputStreamReader(System.in));
      String path = in.readLine(); String secret = in.readLine();
      var socket = java.nio.channels.SocketChannel.open(java.net.StandardProtocolFamily.UNIX);
      socket.connect(java.net.UnixDomainSocketAddress.of(path));
      achates.launch.FramePlants.send(socket, secret + "\n");
      var frames = new achates.value.EvidenceFrames(socket);
      frames.read(1);
      byte[] body = args[0].getBytes(java.nio.charset.StandardCharsets.UTF_8);
      boolean whole = args[0].endsWith("\n");
      String header = "1 " + (whole ? body.length - 1 : body.length) + "\n";
      achates.launch.FramePlants.send(socket, header + args[0]);
      if (args[1].equals("kill")) {
        new ProcessBuilder("/bin/kill", "-KILL", Long.toString(ProcessHandle.current().pid())).start().waitFor();
      }
      socket.close();
    }
  }
}
