package achates.verify;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.attribute.PosixFilePermissions;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** {@link RuntimeKey}: the one function that is the runtime part of every key; today the hash of the whole runtime, never of Lean read as text. */
@Tag("fast")
class RuntimeKeyTest {
  @TempDir Path lean;

  private void write(String file, String text) throws IOException {
    Path p = lean.resolve(file);
    Files.createDirectories(p.getParent());
    Files.writeString(p, text);
  }

  private void runtime() throws IOException {
    write("AchatesExec.lean", "import AchatesExec.Java.Prim\n");
    write("AchatesExec/Java/Prim.lean", "namespace Java\ndef iadd (a b : JInt) : JInt := a + b\nend Java\n");
    write("AchatesExec/Bridge/Json.lean", "def j := 1\n");
    write("lakefile.toml", "name = \"Achates\"\n");
    write("lean-toolchain", "leanprover/lean4:v4.34.1\n");
    write("lake-manifest.json", "{}\n");
  }

  @Test
  void anyChangeToTheRuntimeMovesTheKeyWhateverItIs() throws IOException {
    runtime();
    String base = RuntimeKey.of(lean);
    assertEquals(base, RuntimeKey.of(lean), "the same text, the same key");
    String[][] changes = {
        {"AchatesExec/Java/Prim.lean", "namespace Java\ndef iadd (a b : JInt) : JInt := a - b\nend Java\n"},                      // a definition
        {"AchatesExec/Java/Prim.lean", "-- a comment\nnamespace Java\ndef iadd (a b : JInt) : JInt := a + b\nend Java\n"},    // a comment
        {"AchatesExec/Java/Prim.lean", "namespace Java\ndef iadd (a b : JInt) : JInt := a + b\nend Java\n\n"},                  // white space
        {"AchatesExec/Java/Prim.lean", "namespace Java\ndef iadd (a b : JInt) : JInt := a + b\nend Java\ninstance : Inhabited Nat := ⟨3⟩\n"},   // an instance: no name
        {"AchatesExec/Java/Prim.lean", "namespace Java\ndef iadd (a b : JInt) : JInt := a + b\nend Java\nset_option autoImplicit true\n"},       // a command that defines nothing
        {"AchatesExec/Java/Prim.lean", "namespace Java\ndef iadd (a b : JInt) : JInt := a + b\nend Java\nsealed def Q := 1\n"},                   // the runtime's own command
        {"AchatesExec/New.lean", "def x := 1\n"},                                                                               // a new module, imported by no one
        {"AchatesExec.lean", "import AchatesExec.Java.Prim\nimport AchatesExec.New\n"},                                         // the root
        {"lakefile.toml", "name = \"Other\"\n"},
        {"lean-toolchain", "leanprover/lean4:v4.35.0\n"},
        {"lake-manifest.json", "{\"packages\": []}\n"},
    };
    for (String[] c : changes) {
      runtime();
      write(c[0], c[1]);
      assertNotEquals(base, RuntimeKey.of(lean), c[0] + " <- " + c[1].replace("\n", "\\n"));
    }
  }

  @Test
  void nothingOutsideTheRuntimeMovesIt() throws IOException {
    runtime();
    String base = RuntimeKey.of(lean);
    write("Conformance/Main.lean", "def runner := 1\n");
    write("AchatesProof/X.lean", "theorem x : True := trivial\n");
    write("Spikes/S.lean", "def s := 1\n");
    write("AchatesExec/notes.txt", "not Lean\n");
    write("README.md", "x\n");
    assertEquals(base, RuntimeKey.of(lean));
  }

  @Test
  void aFileThatTheLayoutNamesAndIsAbsentIsAnotherInputFromAnEmptyOne() throws IOException {
    runtime();
    write("lake-manifest.json", "");
    String empty = RuntimeKey.of(lean);
    Files.delete(lean.resolve("lake-manifest.json"));
    assertNotEquals(empty, RuntimeKey.of(lean));
  }

  @Test
  void aRuntimeThatCannotBeReadHasNoKey() throws IOException {
    runtime();
    Path p = lean.resolve("AchatesExec/Java/Prim.lean");
    Files.setPosixFilePermissions(p, PosixFilePermissions.fromString("---------"));
    try {
      if (Files.isReadable(p)) {
        return;   // running as a user for whom permissions do not apply
      }
      assertThrows(UncheckedIOException.class, () -> RuntimeKey.of(lean));
    } finally {
      Files.setPosixFilePermissions(p, PosixFilePermissions.fromString("rw-r--r--"));
    }
  }

  @Test
  void aModuleUnderALinkedDirectoryMovesTheKey() throws IOException {
    runtime();
    Path outside = Files.createDirectories(lean.resolveSibling(lean.getFileName() + "-elsewhere"));
    Files.writeString(outside.resolve("Linked.lean"), "def f := 1\n");
    Files.createSymbolicLink(lean.resolve("AchatesExec/Sym"), outside);   // Lean resolves `import AchatesExec.Sym.Linked` by path, through the link
    String one = RuntimeKey.of(lean);
    Files.writeString(outside.resolve("Linked.lean"), "def f := 2\n");
    assertNotEquals(one, RuntimeKey.of(lean));
  }
}
