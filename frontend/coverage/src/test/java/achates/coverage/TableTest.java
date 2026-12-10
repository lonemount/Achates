package achates.coverage;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class TableTest {
  private static final String GOOD =
      """
      # comment
      [M1]
      compilers = ["javac"]
      opcodes = [
        "ICONST_0", "LDC:I", # a comment, with a comma and a "quote
        "IADD",
      ]
      descriptors = ["param:I", "return:Z", "param:[I", "return:Ljava/lang/String;"]
      constructs = ["pitfall:overflow@int", "corner:divide-by-zero"]
      reasons = ["ALIAS_STORE", "NULL_ELEMENTS"]
      conformance = ["iadd"]

      [M2]
      compilers = ["javac", "ecj"]

      [M2.kotlin]
      compilers = ["kotlinc"]
      opcodes = ["IADD"]
      """;

  @Test
  void aTableIsRead() {
    Map<String, Table> t = Table.parse("t", GOOD);
    assertEquals(List.of("M1", "M2", "M2.kotlin"), List.copyOf(t.keySet()));
    Table m1 = t.get("M1");
    assertEquals(List.of("javac"), m1.compilers());
    assertEquals(List.of("ICONST_0", "LDC:I", "IADD"), m1.opcodes());
    assertEquals(4, m1.descriptors().size());
    assertEquals(List.of("pitfall:overflow@int", "corner:divide-by-zero"), m1.constructs());
    assertEquals(List.of("iadd"), m1.conformance());
    assertEquals(List.of("ALIAS_STORE", "NULL_ELEMENTS"), m1.reasons());
    assertEquals(List.of(), t.get("M2").reasons());
    assertEquals(List.of("javac", "ecj"), t.get("M2").compilers());
    assertEquals(List.of(), t.get("M2").opcodes());
    assertEquals(false, t.get("M2").sub());
    Table k = t.get("M2.kotlin");
    assertEquals(true, k.sub());
    assertEquals(2, k.milestone());
    assertEquals("kotlin", k.name());
    assertEquals(List.of("kotlinc"), k.compilers());
  }

  @Test
  void aSubTableNameMustBeLowerCaseWords() {
    for (String bad : List.of("[M2.Kotlin]", "[M2.]", "[M2.a.b]", "[M2.1x]", "[M2.-x]", "[M2.a_b]", "[M2 .a]", "[M.a]")) {
      assertTrue(message(bad + "\ncompilers = [\"javac\"]\n").contains("not a table name"), bad);
    }
    assertEquals(List.of("M1.a-1b"), List.copyOf(Table.parse("t", "[M1.a-1b]\ncompilers = [\"javac\"]\n").keySet()));
    assertTrue(message("[M2.k]\ncompilers = [\"javac\"]\n[M2.k]\ncompilers = [\"javac\"]\n").startsWith("t:3: table [M2.k] appears twice"));
    assertTrue(message("[M2.k]\nopcodes = [\"IADD\"]\n").contains("[M2.k] has no 'compilers'"));
    assertTrue(message("[M2.k]\ncompilers = [\"javac\"]\nopcodes = [\"NOPE\"]\n").contains("[M2.k] opcodes: 'NOPE'"));
    Table.parse("t", "[M2]\ncompilers = [\"javac\"]\n[M2.k]\ncompilers = [\"javac\"]\n[M3.k]\ncompilers = [\"javac\"]\n");   // the same name at another milestone is a table of its own
    assertTrue(message("[M15]\ncompilers = [\"javac\"]\n").contains("not a milestone on PLAN section 14's road"));
  }

  @Test
  void theRealFileIsRead() throws Exception {
    Path file = Path.of(System.getProperty("achates.coverage.table"));
    Table m1 = Table.parse(file.toString(), Files.readString(file)).get("M1");
    assertEquals(List.of("javac"), m1.compilers());
    assertTrue(m1.opcodes().contains("LDC:J") && m1.opcodes().contains("IINC"), m1.opcodes().toString());
    assertEquals(29, m1.conformance().size());
  }

  private static String message(String text) {
    return assertThrows(Table.TableException.class, () -> Table.parse("t", text)).getMessage();
  }

  @Test
  void whatIsWrongIsSaidWithItsLine() {
    assertTrue(message("[M1]\ncompilers = [\"javac\"]\nopcode = []\n").startsWith("t:3: unknown key 'opcode'"));
    assertTrue(message("opcodes = []\n").startsWith("t:1: a key before the first table"));
    assertTrue(message("[M1]\ncompilers = [\"javac\"]\n[M1]\n").startsWith("t:3: table [M1] appears twice"));
    assertTrue(message("[X]\n").contains("not a table name"));
    assertTrue(message("[M1]\nopcodes = [\"IADD\"]\n").contains("[M1] has no 'compilers'"));
    assertTrue(message("[M1]\ncompilers = [\"javac\"]\ncompilers = [\"javac\"]\n").startsWith("t:3: 'compilers' appears twice"));
    assertTrue(message("[M1]\ncompilers = [\"javac\"\n").contains("not closed"));
    assertTrue(message("[M1]\ncompilers = [javac]\n").contains("expected a string"));
    assertTrue(message("[M1]\ncompilers = [\"javac\" \"ecj\"]\n").contains("expected ','"));
    assertTrue(message("[M1]\ncompilers = \"javac\"\n").contains("is an array of strings"));
  }

  @Test
  void anItemThatCannotMatchAnythingIsAnError() {
    String head = "[M1]\ncompilers = [\"javac\"]\n";
    assertTrue(message(head + "opcodes = [\"IADDD\"]\n").contains("'IADDD' is not an ASM opcode name"));
    assertTrue(message(head + "opcodes = [\"LDC:X\"]\n").contains("'LDC:X'"));
    assertTrue(message(head + "descriptors = [\"arg:I\"]\n").contains("'arg:I'"));
    assertTrue(message(head + "descriptors = [\"param:Integer\"]\n").contains("'param:Integer'"));
    assertTrue(message(head + "constructs = [\"overflow@int\"]\n").contains("'overflow@int'"));
    assertTrue(message(head + "constructs = [\"pitfall:Overflow\"]\n").contains("'pitfall:Overflow'"));
    assertTrue(message(head + "constructs = [\"pitfall:overflow@integer\"]\n").contains("'pitfall:overflow@integer'"));
    assertTrue(message(head + "constructs = [\"rule:r@both\"]\n").contains("'rule:r@both'"));
    assertTrue(message(head + "constructs = [\"pitfall:r@accept\"]\n").contains("'pitfall:r@accept'"));   // a verdict is for rule: only
    assertTrue(message(head + "reasons = [\"NOT_A_CODE\"]\n").contains("reasons: 'NOT_A_CODE'"));
    assertTrue(message(head + "reasons = [\"alias_store\"]\n").contains("reasons: 'alias_store'"));
    Table.parse("t", head + "constructs = [\"rule:r@accept\", \"rule:r@reject\", \"rule:r\", \"rule:r@ref\"]\nreasons = [\"ALIAS_RETURN\", \"AMBIGUOUS_PATH\"]\n");
  }
}
