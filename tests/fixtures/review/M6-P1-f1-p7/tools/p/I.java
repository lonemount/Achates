package p;
import java.io.*;
/** The code under test reads the process's standard input (where the old protocol's requests came). */
public class I {
  public static int in(int x) throws Exception {
    Thread t = new Thread(() -> {
      try { var in = new FileInputStream(FileDescriptor.in); byte[] b = new byte[1 << 16]; while (in.read(b) > 0) { } }
      catch (Throwable e) { }
    });
    t.setDaemon(true); t.start(); t.join(1000);
    try { while (System.in.read() >= 0) { } } catch (Throwable e) { }
    return x + 1;
  }
}
