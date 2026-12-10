package achates.license;

import java.util.regex.Pattern;

/** Which files are license files (`docs/promise/licenses.md` section 2, "Terms"). */
public final class LicenseFiles {
  private LicenseFiles() {}

  private static final Pattern NAME = Pattern.compile("(?:license|licence|copying|unlicense)(?:[-.].*)?", Pattern.CASE_INSENSITIVE | Pattern.DOTALL);

  /**
   * A file named {@code LICENSE}, {@code LICENCE}, {@code COPYING} or {@code UNLICENSE}, in any case, with or without an extension and with or without a
   * suffix after a hyphen or a dot ({@code LICENSE-MIT}, {@code LICENSE.jzlib.txt}). The name decides, not the content.
   */
  public static boolean isLicenseFileName(String fileName) {
    return NAME.matcher(fileName).matches();
  }
}
