package achates.verify;

import java.io.InputStream;
import java.util.Objects;
import java.util.function.UnaryOperator;

/** Thread-scoped test seam kept outside {@link EvidenceChannel}'s audited private channel state. */
public final class EvidenceChannelDiagnostics {
  public record Seam(Runnable start,UnaryOperator<InputStream> stream) {}
  private static final Seam NONE=new Seam(()->{},UnaryOperator.identity());
  private static final ThreadLocal<Seam> CURRENT=ThreadLocal.withInitial(()->NONE);
  private EvidenceChannelDiagnostics() {}
  static Seam current(){return CURRENT.get();}
  public static void set(Runnable start,UnaryOperator<InputStream> stream){CURRENT.set(new Seam(Objects.requireNonNull(start),Objects.requireNonNull(stream)));}
  public static void clear(){CURRENT.remove();}
}
