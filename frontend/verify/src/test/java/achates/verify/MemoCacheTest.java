package achates.verify;

import static org.junit.jupiter.api.Assertions.assertArrayEquals;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.atomic.AtomicInteger;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
class MemoCacheTest {
  @TempDir Path tmp;

  private static byte[] bytes(String s) {
    return s.getBytes(StandardCharsets.UTF_8);
  }

  @Test
  void missThenHit() {
    var cache = new MemoCache(tmp);
    var key = new CacheKey().string("k", "v");
    assertTrue(cache.get(key).isEmpty());
    assertTrue(cache.put(key, bytes("result")));
    assertArrayEquals(bytes("result"), cache.get(key).orElseThrow());
  }

  @Test
  void entriesAreImmutable() {
    var cache = new MemoCache(tmp);
    var key = new CacheKey().string("k", "v");
    assertTrue(cache.put(key, bytes("first")));
    assertFalse(cache.put(key, bytes("second")));
    assertArrayEquals(bytes("first"), cache.get(key).orElseThrow());
  }

  @Test
  void getOrComputeComputesOnce() {
    var cache = new MemoCache(tmp);
    var key = new CacheKey().string("k", "v");
    var calls = new AtomicInteger();
    for (int i = 0; i < 3; i++) {
      assertArrayEquals(
          bytes("r"),
          cache.getOrCompute(
              key,
              () -> {
                calls.incrementAndGet();
                return bytes("r");
              }));
    }
    assertEquals(1, calls.get());
  }

  @Test
  void concurrentWritesOfOneKeyLeaveOneWholeEntryAndNoTempFiles() throws Exception {
    var cache = new MemoCache(tmp);
    var key = new CacheKey().string("k", "v");
    int writers = 16;
    var big = new ArrayList<byte[]>();
    for (int i = 0; i < writers; i++) {
      big.add(bytes(("writer " + i + " ").repeat(50_000)));
    }
    var pool = Executors.newFixedThreadPool(writers);
    try {
      var start = new CountDownLatch(1);
      var created = new AtomicInteger();
      var futures = new ArrayList<Future<?>>();
      for (int i = 0; i < writers; i++) {
        var value = big.get(i);
        futures.add(
            pool.submit(
                () -> {
                  start.await();
                  if (cache.put(key, value)) {
                    created.incrementAndGet();
                  }
                  return null;
                }));
      }
      start.countDown();
      for (var f : futures) {
        f.get();
      }
      assertEquals(1, created.get());
      var stored = cache.get(key).orElseThrow();
      assertTrue(big.stream().anyMatch(b -> java.util.Arrays.equals(b, stored)), "entry is one writer's whole value");
    } finally {
      pool.shutdownNow();
    }
    try (var files = Files.walk(tmp)) {
      List<Path> regular = files.filter(Files::isRegularFile).toList();
      assertEquals(List.of(cache.entry(key)), regular);
    }
  }

  @Test
  void achatesCacheIsHonoured() throws IOException {
    var custom = tmp.resolve("custom");
    var repo = tmp.resolve("repo");
    var viaEnv = MemoCache.fromEnvironment(Map.of("ACHATES_CACHE", custom.toString()), repo);
    assertEquals(custom, viaEnv.root());
    var key = new CacheKey().string("k", "v");
    viaEnv.put(key, bytes("x"));
    assertTrue(Files.isRegularFile(viaEnv.entry(key)));
    assertTrue(viaEnv.entry(key).startsWith(custom));
    assertFalse(Files.exists(repo));
  }

  @Test
  void withoutAchatesCacheTheRepositoryRootHoldsTheCache() {
    assertEquals(
        tmp.resolve(".achates-cache"), MemoCache.fromEnvironment(Map.of(), tmp).root());
    assertEquals(
        tmp.resolve(".achates-cache"), MemoCache.fromEnvironment(Map.of("ACHATES_CACHE", ""), tmp).root());
  }
}
