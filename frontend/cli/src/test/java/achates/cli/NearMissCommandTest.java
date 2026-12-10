package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import achates.gen.GenRun;
import achates.gen.Generator;
import achates.ir.Ir;
import achates.own.Manifest;
import achates.verify.MemoCache;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

class NearMissCommandTest {
  @TempDir Path tmp;

  @Tag("gate") @Test void allRecipesRejectWithOnlyIntendedCodeAndControlsAcceptUnderAllCompilers() throws Exception {
    Path generated = tmp.resolve("generated");
    MemoCache cache = new MemoCache(tmp.resolve("cache"));
    GenRun.run(new Generator.Options(1, 11, "both", "m4", true), generated, cache);
    StringWriter output = new StringWriter();
    var first = NearMissCommand.verify(generated, 1, 11, cache, new PrintWriter(output, true));
    assertEquals(0, first.failures(), output.toString());
    assertEquals(33, first.rejected(), output.toString());
    assertTrue(first.accepted() > first.rejected());
    var second = NearMissCommand.verify(generated, 1, 11, cache, new PrintWriter(output, true));
    assertEquals(0, second.failures(), output.toString());
    assertEquals(6, second.hits(), output.toString());
    // A source change that removes the intended violation must invalidate the stored comparison.
    Path bad = generated.resolve("src/gen/G0000.java"); // seed 1: ALIAS_RETURN
    Files.writeString(bad, Files.readString(generated.resolve("valid/src/gen/G0000.java")));
    var changed = NearMissCommand.verify(generated, 1, 11, cache, new PrintWriter(output, true));
    assertEquals(2, changed.failures(), output.toString()); // Java's two compilers
    assertEquals(4, changed.hits(), output.toString());
    assertTrue(output.toString().contains("expected ALIAS_RETURN, got ACCEPTED"), output.toString());
  }

  @Tag("fast") @Test void exactCodesRequireRejectionAndRefuseAnAdditionalReason() {
    var one = new Ir.Reason("ALIAS_STORE", Optional.empty(), Optional.empty(), Optional.empty());
    var other = new Ir.Reason("AMBIGUOUS_PATH", Optional.empty(), Optional.empty(), Optional.empty());
    var rejected = new Manifest.Rejected("gen.G#probe()V", List.of(one));
    assertNull(NearMissCommand.mismatch(rejected, "ALIAS_STORE"));
    assertNotNull(NearMissCommand.mismatch(rejected, null));
    assertNotNull(NearMissCommand.mismatch(new Manifest.Rejected(rejected.id(), List.of(one, other)), "ALIAS_STORE"));
    assertNotNull(NearMissCommand.mismatch(new Manifest.Rejected(rejected.id(), List.of()), "ALIAS_STORE"));
  }
}
