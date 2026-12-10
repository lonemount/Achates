package achates.conformance;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.verify.MemoCache;
import achates.verify.Profile;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/**
 * The harness can fail (M1-T5b's acceptance): a scratch copy of {@code lean/} with the count mask of {@code Java.ishl} changed from
 * 31 to 63 must give mismatches. The copy keeps {@code .lake}, so only the changed files are built again.
 */
@Tag("deep")
class PlantedBugTest {
  private record ModelMutation(String file, String op, String original, String mutant) {}

  private static Path repoRoot() {
    for (Path p = Path.of("").toAbsolutePath(); p != null; p = p.getParent()) {
      if (Files.isRegularFile(p.resolve("versions.toml"))) {
        return p;
      }
    }
    throw new IllegalStateException("no versions.toml");
  }

  /**
   * Plants {@code mutant} for {@code original} in {@code file} (relative to {@code lean/}) in a scratch copy and runs {@code failing} (each
   * must give mismatches) and {@code passing} (each must still pass) on it, at the smoke profile.
   */
  private static void planted(Path tmp, String file, String original, String mutant, List<String> failing, List<String> passing) throws Exception {
    Path repo = repoRoot();
    Path scratch = tmp.resolve("scratch");
    Files.createDirectories(scratch);
    Process cp = new ProcessBuilder("cp", "-a", repo.resolve("lean").toString(), scratch.resolve("lean").toString()).inheritIO().start();
    assertEquals(0, cp.waitFor());
    LakeTree.plant(repo, scratch);
    Path source = scratch.resolve("lean").resolve(file);
    String text = Files.readString(source);
    assertTrue(text.contains(original), "the definition changed: update this test: " + original);
    Files.writeString(source, text.replace(original, mutant));
    Path cases = Path.of(PlantedBugTest.class.getResource("/cases/all").toURI());
    Harness.Config config = new Harness.Config(scratch, cases, Path.of(System.getProperty("java.home")), Profile.SMOKE, Rows.DEFAULT_SEED,
        new MemoCache(tmp.resolve("cache")), 2000, 10_000, 1);
    for (String op : failing) {
      OpResult r = new Harness(config).run(List.of(op), false).get(0);
      assertEquals(OpResult.Status.FAIL, r.status(), op + ": " + r.note());
      assertTrue(r.mismatchCount() > 0, op);
    }
    for (String op : passing) {
      assertEquals(OpResult.Status.PASS, new Harness(config).run(List.of(op), false).get(0).status(), op);
    }
  }

  @Test
  void aChangedShiftMaskIsCaught(@TempDir Path tmp) throws Exception {
    planted(tmp, "AchatesExec/Java/Prim.lean", "def ishl (a s : JInt) : JInt := a <<< (s &&& 31#32)",
        "def ishl (a s : JInt) : JInt := a <<< (s &&& 63#32)", List.of("ishl"), List.of("ishr"));
  }

  /** M3: a missing sign extension (the mutant entry of the M3 plan, {@code baload} and {@code i2b}) is caught by the array and narrowing cases. */
  @Test
  void aMissingSignExtensionIsCaught(@TempDir Path tmp) throws Exception {
    planted(tmp, "AchatesExec/Java/Array.lean", "pure (x.signExtend 32)\n\n/-- `baload` on a `boolean[]`", "pure (x.setWidth 32)\n\n/-- `baload` on a `boolean[]`",
        List.of("baload"), List.of("saload", "caload", "bastore"));
  }

  @Test
  void aNarrowingThatDoesNotSignExtendIsCaught(@TempDir Path tmp) throws Exception {
    planted(tmp, "AchatesExec/Java/Conv.lean", "def i2b (a : JInt) : JInt := (a.setWidth 8).signExtend 32", "def i2b (a : JInt) : JInt := (a.setWidth 8).setWidth 32",
        List.of("i2b"), List.of("i2s", "i2c"));
  }

  @Test
  void aBooleanStoreThatDoesNotMaskIsCaught(@TempDir Path tmp) throws Exception {
    planted(tmp, "AchatesExec/Java/Array.lean", "JArray.storeElem a i ((v &&& 1#32) == 1#32)", "JArray.storeElem a i (v != 0#32)",
        List.of("zastore"), List.of("bastore", "castore"));
  }

  @Test
  void aDroppedIndexTestIsCaught(@TempDir Path tmp) throws Exception {
    planted(tmp, "AchatesExec/Java/Array.lean", "if h : i.toNat < arr.nElems then .ok (arr.val[i.toNat]'h)\n    else .throw JExn.arrayIndexOutOfBoundsException",
        "if h : i.toNat < arr.nElems then .ok (arr.val[i.toNat]'h)\n    else .throw JExn.nullPointerException", List.of("iaload"), List.of("iastore"));
  }

  /** Every M6 runner entry passes with its model and detects a distinct planted constant result in that model. */
  @Test
  void everyUnsignedModelOutputIsChecked(@TempDir Path tmp) throws Exception {
    List<ModelMutation> mutations = List.of(
        new ModelMutation("AchatesExec/Jdk/Integer.lean", "jdk_integer_divide_unsigned",
            "sealed def divideUnsigned (a b : JInt) : JResult JInt :=\n  if b = 0#32 then .throw JExn.arithmeticException else .ok (a.udiv b)",
            "sealed def divideUnsigned (a b : JInt) : JResult JInt :=\n  if b = 0#32 then .throw JExn.arithmeticException else .ok 0#32"),
        new ModelMutation("AchatesExec/Jdk/Integer.lean", "jdk_integer_remainder_unsigned",
            "sealed def remainderUnsigned (a b : JInt) : JResult JInt :=\n  if b = 0#32 then .throw JExn.arithmeticException else .ok (a.umod b)",
            "sealed def remainderUnsigned (a b : JInt) : JResult JInt :=\n  if b = 0#32 then .throw JExn.arithmeticException else .ok 0#32"),
        new ModelMutation("AchatesExec/Jdk/Integer.lean", "jdk_integer_compare_unsigned",
            "sealed def compareUnsigned (a b : JInt) : JResult JInt :=\n  .ok (if a = b then 0#32 else if a.ult b then -1#32 else 1#32)",
            "sealed def compareUnsigned (a b : JInt) : JResult JInt :=\n  .ok 0#32"),
        new ModelMutation("AchatesExec/Jdk/Integer.lean", "jdk_integer_to_unsigned_long",
            "sealed def toUnsignedLong (a : JInt) : JResult JLong := .ok (a.zeroExtend 64)",
            "sealed def toUnsignedLong (a : JInt) : JResult JLong := .ok 0#64"),
        new ModelMutation("AchatesExec/Jdk/Long.lean", "jdk_long_divide_unsigned",
            "sealed def divideUnsigned (a b : JLong) : JResult JLong :=\n  if b = 0#64 then .throw JExn.arithmeticException else .ok (a.udiv b)",
            "sealed def divideUnsigned (a b : JLong) : JResult JLong :=\n  if b = 0#64 then .throw JExn.arithmeticException else .ok 0#64"),
        new ModelMutation("AchatesExec/Jdk/Long.lean", "jdk_long_remainder_unsigned",
            "sealed def remainderUnsigned (a b : JLong) : JResult JLong :=\n  if b = 0#64 then .throw JExn.arithmeticException else .ok (a.umod b)",
            "sealed def remainderUnsigned (a b : JLong) : JResult JLong :=\n  if b = 0#64 then .throw JExn.arithmeticException else .ok 0#64"),
        new ModelMutation("AchatesExec/Jdk/Long.lean", "jdk_long_compare_unsigned",
            "sealed def compareUnsigned (a b : JLong) : JResult JInt :=\n  .ok (if a = b then 0#32 else if a.ult b then -1#32 else 1#32)",
            "sealed def compareUnsigned (a b : JLong) : JResult JInt :=\n  .ok 0#32"),
        new ModelMutation("AchatesExec/Jdk/Kotlin.lean", "kotlin_uint_constructor",
            "sealed def uintConstructor (a : JInt) : JResult JInt := .ok a",
            "sealed def uintConstructor (a : JInt) : JResult JInt := .ok 0#32"),
        new ModelMutation("AchatesExec/Jdk/Kotlin.lean", "kotlin_ulong_constructor",
            "sealed def ulongConstructor (a : JLong) : JResult JLong := .ok a",
            "sealed def ulongConstructor (a : JLong) : JResult JLong := .ok 0#64"),
        new ModelMutation("AchatesExec/Jdk/Kotlin.lean", "kotlin_ubyte_constructor",
            "sealed def ubyteConstructor (a : JByte) : JResult JByte := .ok a",
            "sealed def ubyteConstructor (a : JByte) : JResult JByte := .ok 0#8"),
        new ModelMutation("AchatesExec/Jdk/Kotlin.lean", "kotlin_ushort_constructor",
            "sealed def ushortConstructor (a : JShort) : JResult JShort := .ok a",
            "sealed def ushortConstructor (a : JShort) : JResult JShort := .ok 0#16"),
        new ModelMutation("AchatesExec/Jdk/Kotlin.lean", "kotlin_intrinsics_compare_i",
            "sealed def compare_i (a b : JInt) : JResult JInt :=\n  .ok (if a = b then 0#32 else if a.slt b then -1#32 else 1#32)",
            "sealed def compare_i (a b : JInt) : JResult JInt :=\n  .ok 0#32"),
        new ModelMutation("AchatesExec/Jdk/Kotlin.lean", "kotlin_uint_compare",
            "sealed def uintCompare (a b : JInt) : JResult JInt :=\n  .ok (if a = b then 0#32 else if a.ult b then -1#32 else 1#32)",
            "sealed def uintCompare (a b : JInt) : JResult JInt :=\n  .ok 0#32"),
        new ModelMutation("AchatesExec/Jdk/Kotlin.lean", "kotlin_ulong_compare",
            "sealed def ulongCompare (a b : JLong) : JResult JInt :=\n  .ok (if a = b then 0#32 else if a.ult b then -1#32 else 1#32)",
            "sealed def ulongCompare (a b : JLong) : JResult JInt :=\n  .ok 0#32"));
    List<String> operations = mutations.stream().map(ModelMutation::op).toList();
    Path cases = Path.of(PlantedBugTest.class.getResource("/cases/all").toURI());
    MemoCache cache = new MemoCache(tmp.resolve("cache"));
    Harness.Config correctConfig = new Harness.Config(repoRoot(), cases, Path.of(System.getProperty("java.home")), Profile.SMOKE,
        Rows.DEFAULT_SEED, cache, 2000, 10_000, 1);
    for (OpResult result : new Harness(correctConfig).run(operations, false)) {
      assertEquals(OpResult.Status.PASS, result.status(), result.op() + ": " + result.note());
    }

    Path scratch = tmp.resolve("scratch-unsigned");
    Files.createDirectories(scratch);
    Path repo = repoRoot();
    Process cp = new ProcessBuilder("cp", "-a", repo.resolve("lean").toString(), scratch.resolve("lean").toString()).inheritIO().start();
    assertEquals(0, cp.waitFor());
    LakeTree.plant(repo, scratch);
    for (ModelMutation mutation : mutations) {
      Path source = scratch.resolve("lean").resolve(mutation.file());
      String text = Files.readString(source);
      assertTrue(text.contains(mutation.original()), "the definition changed: update this test: " + mutation.op());
      Files.writeString(source, text.replace(mutation.original(), mutation.mutant()));
    }
    Harness.Config mutantConfig = new Harness.Config(scratch, cases, Path.of(System.getProperty("java.home")), Profile.SMOKE,
        Rows.DEFAULT_SEED, cache, 2000, 10_000, 1);
    for (OpResult result : new Harness(mutantConfig).run(operations, false)) {
      assertEquals(OpResult.Status.FAIL, result.status(), result.op() + ": " + result.note());
      assertTrue(result.mismatchCount() > 0, result.op());
    }
  }
}
