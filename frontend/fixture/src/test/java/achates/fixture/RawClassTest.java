package achates.fixture;

import static org.junit.jupiter.api.Assertions.*;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.HexFormat;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
class RawClassTest {
  @TempDir Path tmp;
  private static final String ORDINARY = ".class spec/Entry 49\n.method public static f ()I\niconst_1\nireturn\n.end\n";
  private static final String BASE = """
      .rawclass spec/Bad
      version 0 49
      pool
        n utf8 "spec/Bad"
        c class n
        o utf8 "java/lang/Object"
        s class o
      %s
      access 0x0031
      this c
      super s
      %s
      .endclass
      """;
  private static byte[] bytes(String pool, String body) { return Assembler.assemble(ORDINARY + BASE.formatted(pool, body)).get("spec/Bad"); }

  @Test void handWrittenClassBytesCoverEveryPoolKindAndKeepDuplicatesAndRawUtf() {
    String pool = """
        nul utf8 bytes c080
        four utf8 bytes f09f9880
        surrogate utf8 bytes eda080
        cut utf8 bytes c2
        duplicate utf8 "spec/Bad"
        empty utf8 bytes ""
        i integer 0xffffffff
        f float 0x7fc01234
        l long 0xffffffffffffffff
        d double 0x8000000000000000
        str string n
        nt nameAndType n o
        fr fieldref c nt
        mr methodref c nt
        im interfaceMethodref c nt
        mh methodHandle 255 mr
        mt methodType o
        dyn dynamic 65535 nt
        indy invokeDynamic 0 nt
        mod module n
        pkg package n
        """;
    String expected = "cafebabe00000031001c"
        + "010008737065632f4261640700010100106a6176612f6c616e672f4f626a656374070003"
        + "010002c080010004f09f9880010003eda080010001c2010008737065632f426164010000"
        + "03ffffffff047fc0123405ffffffffffffffff068000000000000000"
        + "0800010c0001000309000200120a000200120b000200120fff0014100003"
        + "11ffff00121200000012130001140001"
        + "0031000200040000000000000000";
    assertArrayEquals(HexFormat.of().parseHex(expected), bytes(pool, ""));
  }

  @Test void membersAttributesAndLengthsAreSerializedOnlyWhereWritten() {
    byte[] got = bytes("x utf8 \"x\" t utf8 \"I\" a utf8 \"A\"", """
        field 9 x t
          attribute a { u1 255 u2 0x1234 u4 4294967295 ref c bytes c080 attributes { attribute a { bytes "" } } }
        field 9 x t
        method 0x0409 x t
        attributes { attribute a { u2 0 } }
        """);
    String expected = "cafebabe000000310008"
        + "010008737065632f4261640700010100106a6176612f6c616e672f4f626a656374070003"
        + "0100017801000149010001410031000200040000"
        + "00020009000500060001000700000013ff1234ffffffff0002c0800001000700000000"
        + "0009000500060000"
        + "00010409000500060000"
        + "00010007000000020000";
    assertArrayEquals(HexFormat.of().parseHex(expected), got);
  }

  @Test void quotedUtfUsesModifiedUtfIncludingSurrogatesWithoutMerging() {
    byte[] b = bytes("u utf8 \"\\u0000\\uD800\\uDC00\"", "");
    assertTrue(HexFormat.of().formatHex(b).contains("010008c080eda080edb080"));
    assertArrayEquals(HexFormat.of().parseHex("cafebabe000000310006"
        + "010008737065632f4261640700010100106a6176612f6c616e672f4f626a656374070003"
        + "010003e08080" + "0031000200040000000000000000"), bytes("u utf8 bytes e08080", ""));
  }

  @Test void poolBoundaryCountsLongAndDoubleHoles() {
    StringBuilder pool = new StringBuilder();
    for (int i = 0; i < 65528; i++) pool.append("z").append(i).append(" utf8 \"\"\n");
    pool.append("last long 0\n"); // 4 fixed indices + 65528 + 2 = 65534
    byte[] b = bytes(pool.toString(), "");
    assertEquals(255, Byte.toUnsignedInt(b[8])); assertEquals(255, Byte.toUnsignedInt(b[9]));
    assertThrows(Assembler.AsmError.class, () -> bytes(pool + "overflow utf8 \"\"", ""));
    String tooLong = pool.toString().replace("last long 0", "one utf8 \"\"\nlast long 0");
    assertThrows(Assembler.AsmError.class, () -> bytes(tooLong, ""));
  }

  @Test void syntaxReferenceRangeAndNameErrorsAreAtTheirLineAndWriteNothing() throws Exception {
    for (String pool : List.of("x unknown 1", "x class missing", "x utf8 \"a\" x utf8 \"b\"", "x integer -1", "x float 4294967296",
        "x long 18446744073709551616", "x methodHandle 256 c", "x dynamic 65536 c", "x utf8 bytes f", "x utf8 bytes gg", "x utf8 \"\\z\"")) {
      String text = ORDINARY + BASE.formatted(pool, "");
      Assembler.AsmError e = assertThrows(Assembler.AsmError.class, () -> Assembler.assemble(text), pool);
      assertTrue(e.line() > 0, pool);
      Path source = tmp.resolve("Bad.asm"); Files.writeString(source, text);
      Path out = tmp.resolve("out"); assertFalse(Assembler.assemble(source, out).isEmpty()); assertFalse(Files.exists(out));
    }
    for (String name : List.of("../Bad", "/Bad", "spec//Bad", "spec/Bad;", "spec/[Bad", "spec/Bad.class", "spec/Bad\\x", "spec/Entry"))
      assertThrows(Assembler.AsmError.class, () -> Assembler.assemble(ORDINARY + BASE.formatted("", "").replace(".rawclass spec/Bad", ".rawclass " + name)), name);
    for (String body : List.of("unknown", "attributes { attribute missing { u1 0 } }", "attributes { attribute c { u1 256 } }",
        "attributes { attribute c { u2 65536 } }", "attributes { attribute c { u4 4294967296 } }", "attributes { attribute c { what 0 } }"))
      assertThrows(Assembler.AsmError.class, () -> bytes("", body), body);
    assertThrows(Assembler.AsmError.class, () -> bytes("x utf8 \"" + "a".repeat(65536) + "\"", ""));
    assertThrows(Assembler.AsmError.class, () -> bytes("", "field 0 c c\n".repeat(65536)));
    assertThrows(Assembler.AsmError.class, () -> Assembler.assemble(BASE.formatted("", "")));
    assertThrows(Assembler.AsmError.class, () -> Assembler.assemble(ORDINARY + BASE.formatted("", "").replace(".endclass", "")));
  }
}
