package achates.verify;

import java.util.Locale;

/**
 * An input profile (PLAN §10.2). Every profile includes the one before it: quick runs everything in smoke,
 * deep everything in quick. The counts are constants; nothing reads them from the environment.
 *
 * @param maxCuratedPerTarget upper bound on curated edge values plus pinned regression cases, per method or operation
 * @param exhaustiveSmallDomains whether small domains (PLAN §9.2) are enumerated exhaustively
 * @param randomPerOperation random inputs per operation
 * @param randomPerMethod random inputs per method (a minimum for deep)
 * @param fixedSeed whether random inputs use one fixed seed (smoke and quick) or varied seeds (deep)
 */
public record Profile(
    String name,
    int maxCuratedPerTarget,
    boolean exhaustiveSmallDomains,
    int randomPerOperation,
    int randomPerMethod,
    boolean fixedSeed) {

  public static final Profile SMOKE = new Profile("smoke", 60, false, 0, 0, true);
  public static final Profile QUICK = new Profile("quick", 60, true, 200, 100, true);
  public static final Profile DEEP = new Profile("deep", 60, true, 100_000, 5_000, false);

  /** The profile called {@code name} ({@code smoke}, {@code quick} or {@code deep}). */
  public static Profile byName(String name) {
    return switch (name.toLowerCase(Locale.ROOT)) {
      case "smoke" -> SMOKE;
      case "quick" -> QUICK;
      case "deep" -> DEEP;
      default -> throw new IllegalArgumentException("unknown profile: " + name + " (smoke, quick or deep)");
    };
  }

  /** The canonical text of this profile, for a {@link CacheKey}: every count is part of the key. */
  public String canonical() {
    return name + ":" + maxCuratedPerTarget + ":" + exhaustiveSmallDomains + ":" + randomPerOperation + ":"
        + randomPerMethod + ":" + fixedSeed;
  }
}
