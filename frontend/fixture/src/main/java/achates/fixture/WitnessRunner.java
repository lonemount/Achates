package achates.fixture;

import java.lang.reflect.InvocationTargetException;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.file.Path;
import java.util.List;
import java.util.concurrent.atomic.AtomicReference;

/**
 * Runs a witness on the JVM to completion (docs/fixture-format.md section 10: the M1 build check). It attributes nothing
 * to a method; {@code achates evidence} (M3-T6) does that. Every run has a fresh class loader whose parent is the platform
 * loader (section 6.3).
 */
final class WitnessRunner {
  private WitnessRunner() {}

  static final long TIMEOUT_MS = 20_000;

  /** Runs with {@code classPath} (the build, and for Kotlin the pinned library: {@link Compilers#classPath}). Returns {@code null} when the run completed, else the reason it did not. */
  static String run(List<Path> classPath, String binaryName, String method, String desc, Boolean shared) {
    AtomicReference<String> failure = new AtomicReference<>();
    Thread t =
        new Thread(
            () -> {
              try (URLClassLoader loader = new URLClassLoader(urls(classPath), ClassLoader.getPlatformClassLoader())) {
                Class<?> c = Class.forName(binaryName.replace('/', '.'), true, loader);
                java.lang.reflect.Method m = null;
                for (java.lang.reflect.Method x : c.getDeclaredMethods()) {
                  if (x.getName().equals(method) && descriptor(x).equals(desc)) {
                    m = x;
                  }
                }
                if (m == null) {
                  failure.set("no method " + method + desc);
                  return;
                }
                m.setAccessible(true);
                if (shared == null) {
                  m.invoke(null);
                } else {
                  m.invoke(null, shared);
                }
              } catch (InvocationTargetException e) {
                failure.set("threw " + e.getCause());
              } catch (Throwable e) {
                failure.set("could not run: " + e);
              }
            },
            "witness");
    t.setDaemon(true);
    t.start();
    try {
      t.join(TIMEOUT_MS);
    } catch (InterruptedException e) {
      Thread.currentThread().interrupt();
      return "interrupted";
    }
    if (t.isAlive()) {
      return "did not finish in " + TIMEOUT_MS / 1000 + " s";
    }
    return failure.get();
  }

  private static URL[] urls(List<Path> classPath) throws java.net.MalformedURLException {
    URL[] urls = new URL[classPath.size()];
    for (int i = 0; i < urls.length; i++) {
      urls[i] = classPath.get(i).toUri().toURL();
    }
    return urls;
  }

  private static String descriptor(java.lang.reflect.Method m) {
    StringBuilder sb = new StringBuilder("(");
    for (Class<?> p : m.getParameterTypes()) {
      sb.append(p.descriptorString());
    }
    return sb.append(')').append(m.getReturnType().descriptorString()).toString();
  }
}
