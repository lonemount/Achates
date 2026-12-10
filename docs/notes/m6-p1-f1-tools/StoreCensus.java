package achates.verify;

import java.nio.file.*;
import java.util.*;

/** Saved mount table and the paths from the production walk, with this container's devices. */
public final class StoreCensus {
  public static void main(String[] args) throws Exception {
    Path out = Files.createDirectories(Path.of(args[0]));
    Path home = Path.of("/opt/java/openjdk");
    String table = Files.readString(Path.of("/proc/self/mountinfo"));
    Files.writeString(out.resolve("round11-mountinfo.txt"), table);
    var walk = JdkImage.walkImage(home, new ArrayList<>());
    var store = new JdkImage.StoreRule(home, table);
    var paths = walk.judged.keySet().stream().sorted().toList();
    var text = new StringBuilder();
    for (Path path : paths) {
      store.judge(path);
      long dev = ((Number) Files.getAttribute(path, "unix:dev", LinkOption.NOFOLLOW_LINKS)).longValue();
      String number = ((dev >>> 8 & 0xfff) | (dev >>> 32 & 0xfffff000L)) + ":" + ((dev & 0xff) | (dev >>> 12 & 0xffffff00L));
      if (!number.equals(store.root.device())) throw new AssertionError("different store: " + path + " " + number);
      text.append(number).append(' ').append(walk.judged.get(path).kind()).append(' ').append(path).append('\n');
    }
    Files.writeString(out.resolve("round11-judged-paths.txt"), text);
    if (!store.rows.equals(Set.of("S1", "S2", "S3", "S4", "S5")) || !store.mounts.equals(walk.store.mounts))
      throw new AssertionError("snapshot/walk differ");
    System.out.printf("accepted mounts=%d root_id=%d parent=%d type=%s device=%s own_options=%s paths=%d rows=%s\n",
        store.mounts.size(), store.root.id(), store.root.parent(), store.root.type(), store.root.device(), store.root.options(), paths.size(), new TreeSet<>(store.rows));
    System.out.println("root-store mounts=" + store.mounts.stream().filter(m -> m.device().equals(store.root.device())).map(JdkImage.Mount::point).toList());
    System.out.println("idmapped mounts=" + store.mounts.stream().filter(m -> m.options().contains("idmapped")).count());
    for (String option : store.root.superOptions().split(",")) {
      if (option.startsWith("lowerdir=") || option.startsWith("upperdir=") || option.startsWith("workdir=")) {
        String[] layers = option.substring(option.indexOf('=') + 1).split(":");
        System.out.printf("%s paths=%d visible=%d\n", option.substring(0, option.indexOf('=')), layers.length,
            Arrays.stream(layers).filter(p -> Files.exists(Path.of(p))).count());
      }
    }
  }
}
