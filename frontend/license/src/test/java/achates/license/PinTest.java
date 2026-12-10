package achates.license;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.HexFormat;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** The pin: {@code versions.toml}, the files that are the pinned list, and the allowlist of the promise's {@code licenses.md}. */
@Tag("fast")
class PinTest {
  private static Path versions() {
    return Path.of(System.getProperty("achates.license.versions"));
  }

  @Test
  void versionsTomlPinsTheVersionTheResourcesAreAt() throws Exception {
    String toml = Files.readString(versions());
    Matcher table = Pattern.compile("(?m)^\\[spdx][ \\t]*(?:#.*)?$").matcher(toml);
    assertTrue(table.find(), "versions.toml has no [spdx] table");
    String body = toml.substring(table.end());
    int next = body.indexOf("\n[");
    if (next >= 0) {
      body = body.substring(0, next);
    }
    assertEquals(LicenseMatcher.SPDX_VERSION, value(body, "license_list"));
    assertEquals("v" + LicenseMatcher.SPDX_VERSION, value(body, "tag"));
    assertEquals("31ba1a50e5397e00a304dbadc76531740e89ee48", value(body, "license_list_data_commit"));
    assertEquals("b1dbeb5c8bca21af860a90e187f71d60b84a7a40", value(body, "license_list_xml_commit"));
  }

  private static String value(String body, String key) {
    Matcher m = Pattern.compile("(?m)^" + key + "\\s*=\\s*\"([^\"]*)\"").matcher(body);
    assertTrue(m.find(), "[spdx] has no " + key);
    return m.group(1);
  }

  @Test
  void theFetchedFilesAreTheOnesChecksummed() throws Exception {
    List<String> listed = new ArrayList<>();
    for (String line : LicenseMatcher.resource("/spdx/SHA256SUMS").split("\n")) {
      if (line.isBlank()) {
        continue;
      }
      String[] f = line.split("  ", 2);
      listed.add(f[1]);
      byte[] bytes = LicenseMatcher.resource("/spdx/" + f[1]).getBytes(StandardCharsets.UTF_8);
      assertEquals(f[0], HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(bytes)), f[1]);
    }
    List<String> expected = new ArrayList<>();
    for (String id : LicenseMatcher.ALLOWLIST) {
      expected.add("template/" + id + ".template.txt");
      expected.add("text/" + id + ".txt");
    }
    expected.add("equivalentwords.txt");
    assertEquals(expected.stream().sorted().toList(), listed.stream().sorted().toList());
  }

  @Test
  void theAllowlistIsTheTableOfSectionOne() throws Exception {
    String md = Files.readString(Path.of(System.getProperty("achates.license.allowlist")));
    int a = md.indexOf("## 1. The allowlist");
    int b = md.indexOf("\n## ", a + 1);
    List<String> ids = new ArrayList<>();
    Matcher m = Pattern.compile("(?m)^\\| `([^`]+)` \\|").matcher(md.substring(a, b));
    while (m.find()) {
      ids.add(m.group(1));
    }
    assertEquals(ids, LicenseMatcher.ALLOWLIST);
  }

  @Test
  void everyListedLicenseHasATemplateATextAndATitleOrTwo() {
    for (String id : LicenseMatcher.ALLOWLIST) {
      assertTrue(LicenseMatcher.resource("/spdx/template/" + id + ".template.txt").length() > 500, id);
      assertTrue(LicenseMatcher.resource("/spdx/text/" + id + ".txt").length() > 500, id);
      assertTrue(LicenseMatcher.resource("/spdx/titles.txt").contains("\n" + id + "\t"), id);
    }
  }
}
