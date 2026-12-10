// M5-T1a, the third redesign: for each jar, its class files below version 48 (the major version, bytes 6 and 7), when it has any.
//   java Ver.java <jar> ...      prints "<below 48>\t<class files>\t<jar>"
import java.io.File;
import java.io.InputStream;
import java.util.Collections;
import java.util.jar.JarEntry;
import java.util.jar.JarFile;

public class Ver {
  public static void main(String[] a) throws Exception {
    for (String p : a) {
      int below = 0;
      int all = 0;
      try (JarFile j = new JarFile(p)) {
        for (JarEntry e : Collections.list(j.entries())) {
          if (!e.getName().endsWith(".class")) {
            continue;
          }
          try (InputStream in = j.getInputStream(e)) {
            byte[] h = in.readNBytes(8);
            if (h.length < 8) {
              continue;
            }
            all++;
            if ((((h[6] & 0xff) << 8) | (h[7] & 0xff)) < 48) {
              below++;
            }
          }
        }
      }
      if (below > 0) {
        System.out.println(below + "\t" + all + "\t" + new File(p).getName());
      }
    }
  }
}
