package achates.jvmrun;

/** Reviewer helper of review/M6-T1d (no fixture): the worker's own reader of a shape's wire, which is package-private. */
public final class Wire1d {
  private Wire1d() {}

  public static RunShape read(String wire) {
    return RunShape.read(wire);
  }
}
