import kotlin.Metadata;
import kotlin.metadata.*;
import kotlin.metadata.jvm.*;
import java.util.*;
/** The pinned library's own model of its API: for each class of the reader's table, each property whose type is KmType,
 *  KmValueParameter, KmPropertyAccessorAttributes or a list of them, with whether the library may give null (its own metadata). */
public class SelfModel {
  public static void main(String[] a) throws Exception {
    for (String n : new String[]{"kotlin.metadata.KmFunction", "kotlin.metadata.KmConstructor", "kotlin.metadata.KmProperty", "kotlin.metadata.KmValueParameter", "kotlin.metadata.KmType", "kotlin.metadata.KmTypeProjection", "kotlin.metadata.KmFlexibleTypeUpperBound"}) {
      Class<?> c = Class.forName(n);
      Metadata md = c.getAnnotation(Metadata.class);
      KotlinClassMetadata k = KotlinClassMetadata.readStrict(md);
      KmClass kc = ((KotlinClassMetadata.Class) k).getKmClass();
      System.out.println(n + " (metadata " + k.getVersion() + ")");
      for (KmProperty p : kc.getProperties()) {
        KmType t = p.getReturnType();
        String cl = t.getClassifier() instanceof KmClassifier.Class ? ((KmClassifier.Class) t.getClassifier()).getName() : t.getClassifier().toString();
        String arg = t.getArguments().isEmpty() ? "" : "<" + (t.getArguments().get(0).getType() == null ? "*" : ((KmClassifier.Class) t.getArguments().get(0).getType().getClassifier()).getName()) + ">";
        System.out.println("  " + p.getName() + ": " + cl + arg + (Attributes.isNullable(t) ? "?" : "") + (Attributes.isVar(p) ? " var" : " val"));
      }
      for (KmFunction f : kc.getFunctions()) if (f.getName().startsWith("get")) System.out.println("  fun " + f.getName());
    }
    // the classifier kinds and the variances the library defines
    for (Class<?> s : KmClassifier.class.getDeclaredClasses()) System.out.println("KmClassifier subclass " + s.getSimpleName());
    System.out.println("KmVariance " + Arrays.toString(KmVariance.values()));
  }
}
