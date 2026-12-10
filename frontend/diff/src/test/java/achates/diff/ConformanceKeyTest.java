package achates.diff;

import static org.junit.jupiter.api.Assertions.*;
import java.net.*;
import java.nio.file.*;
import java.util.*;
import java.util.jar.*;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** A different conformance jar, every other tool input byte for byte fixed. */
@Tag("fast")
class ConformanceKeyTest {
  @Test void conformanceAloneMovesTheDifferentialToolKey() throws Exception {
    Path root = Path.of("").toAbsolutePath();
    while (!Files.exists(root.resolve("versions.toml"))) root = root.getParent();
    Path tmp = Files.createTempDirectory(Files.createDirectories(root.resolve("build/m6-p1-f1/part7b/key")), "key-");
    Path origin = Path.of(achates.conformance.BatchProcess.class.getProtectionDomain().getCodeSource().getLocation().toURI());
    List<URL> dependencies = new ArrayList<>();
    for (Class<?> c : List.of(Diff.class, achates.value.ValueCodec.class, achates.jvmrun.JvmRunner.class, achates.verify.InputGenerator.class)) {
      URL url = c.getProtectionDomain().getCodeSource().getLocation();
      if (!dependencies.contains(url)) dependencies.add(url);
    }
    List<String> hashes = new ArrayList<>();
    for (int i = 0; i < 2; i++) {
      Path jar = Files.createDirectories(tmp.resolve("v" + i)).resolve("conformance.jar");
      try (JarOutputStream out = new JarOutputStream(Files.newOutputStream(jar))) {
        if (Files.isDirectory(origin)) {
          try (var files = Files.walk(origin)) {
            for (Path f : files.filter(Files::isRegularFile).sorted().toList()) {
              out.putNextEntry(new JarEntry(origin.relativize(f).toString())); out.write(Files.readAllBytes(f)); out.closeEntry();
            }
          }
        } else {
          try (JarFile old = new JarFile(origin.toFile())) {
            for (var entry : Collections.list(old.entries())) if (!entry.isDirectory()) {
              out.putNextEntry(new JarEntry(entry.getName()));
              try (var bytes = old.getInputStream(entry)) { out.write(bytes.readAllBytes()); }
              out.closeEntry();
            }
          }
        }
        out.putNextEntry(new JarEntry("key-plant")); out.write(i); out.closeEntry();
      }
      List<URL> urls = new ArrayList<>(List.of(jar.toUri().toURL())); urls.addAll(dependencies);
      try (URLClassLoader loader = new URLClassLoader(urls.toArray(URL[]::new), ClassLoader.getPlatformClassLoader())) {
        assertEquals(jar.toUri().toURL(), loader.loadClass("achates.conformance.Verdict")
            .getProtectionDomain().getCodeSource().getLocation(), "the changed jar supplies Verdict");
        assertEquals(jar.toUri().toURL(), loader.loadClass("achates.conformance.BatchProcess")
            .getProtectionDomain().getCodeSource().getLocation(), "the same jar supplies BatchProcess");
        assertEquals(Diff.class.getProtectionDomain().getCodeSource().getLocation(),
            loader.loadClass("achates.diff.Diff").getProtectionDomain().getCodeSource().getLocation(),
            "the differential module stays fixed");
        Class<?> diff = loader.loadClass("achates.diff.Diff");
        var ctor = diff.getConstructors()[0];
        Object instance = ctor.newInstance(null, null);
        var field = diff.getDeclaredField("toolHash"); field.setAccessible(true);
        hashes.add((String) field.get(instance));
      }
    }
    System.out.println("conformance-only tool hashes: " + hashes);
    assertNotEquals(hashes.get(0), hashes.get(1));
  }
}
