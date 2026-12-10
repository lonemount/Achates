package achates.launch;

import java.io.*;
import java.net.*;
import java.nio.*;
import java.nio.channels.*;
import java.nio.charset.StandardCharsets;

/** Real child used by the worker and JVM batch seams to break one frame or handshake. */
public final class FramePlants {
  private FramePlants() {}
  public static SocketChannel socket(String secretMode) throws Exception {
    var bootstrap = new BufferedReader(new InputStreamReader(System.in, StandardCharsets.US_ASCII));
    String path = bootstrap.readLine();
    String secret = bootstrap.readLine();
    var socket = SocketChannel.open(StandardProtocolFamily.UNIX);
    socket.connect(UnixDomainSocketAddress.of(path));
    if (!secretMode.equals("none")) send(socket, (secretMode.equals("wrong") ? "0".repeat(32) : secret) + "\n");
    return socket;
  }
  public static void send(SocketChannel socket, String text) throws Exception {
    var bytes = ByteBuffer.wrap(text.getBytes(StandardCharsets.UTF_8));
    while(bytes.hasRemaining())socket.write(bytes);
  }
  public static void main(String[] args) throws Exception {
    String mode=args[0];
    try(var socket=socket(mode)) {
      if(mode.equals("wrong") || mode.equals("none")) return;
      var frames=new achates.value.EvidenceFrames(socket);
      frames.read(1);
      String wire=switch(mode) {
        case "other" -> "2 2\nok\n";
        case "stale" -> "1 2\nok\n1 2\nok\n";
        case "duplicate" -> "1 2\nok\n1 2\nok\n";
        case "long" -> "1 20\nok";
        case "closing" -> "1 2\nok";
        case "wrong-closing" -> "1 2\nok!";
        case "prefix" -> "foreign\n1 2\nok\n";
        case "header" -> "1 two\n";
        case "bound" -> "1 67108865\n";
        case "trailing" -> "1 2\nok\njunk\n";
        default -> throw new IllegalArgumentException(mode);
      };
      send(socket,wire);
      if(args[1].equals("kill")) new ProcessBuilder("/bin/kill","-KILL",Long.toString(ProcessHandle.current().pid())).start().waitFor();
    }
  }
}
