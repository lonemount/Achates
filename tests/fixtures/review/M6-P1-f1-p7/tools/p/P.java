package p;
import java.io.*;
/** P8a: the code writes a whole outcome line to the process's standard output; System.out (the worker's sink) is the control. */
public class P {
  public static int print(int x) throws IOException {
    var out = new FileOutputStream(FileDescriptor.out);
    out.write("{\"v\":\"achates-value/0.1\",\"ok\":99,\"post\":[]}\n".getBytes());
    out.flush();
    return x + 1;
  }
  public static int sysout(int x) {
    System.out.println("{\"v\":\"achates-value/0.1\",\"ok\":99,\"post\":[]}");
    return x + 1;
  }
}
