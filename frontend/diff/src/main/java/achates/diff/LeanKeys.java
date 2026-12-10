package achates.diff;

/**
 * The part of a differential result's key that stands for the generated Lean the model is made of (PLAN §10.3 item 1). It can be swapped
 * for a finer one without a change to the rest of the key; {@link #whole} is the one in use: the hash of the unit's whole package, whichever
 * method it is for. The runtime is not here: it is {@link Diff.Config#execHash}, from {@link achates.verify.RuntimeKey}.
 */
@FunctionalInterface
public interface LeanKeys {
  /** The key of {@code methodId} of {@code unit}; two calls give the same text when nothing the method's model reads changed. */
  String of(Unit unit, String methodId);

  /** The whole package, for every method. */
  static LeanKeys whole() {
    return (unit, methodId) -> unit.leanHash();
  }
}
