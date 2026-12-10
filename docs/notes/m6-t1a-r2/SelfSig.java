import kotlin.Metadata;
import kotlin.metadata.*;
import kotlin.metadata.jvm.*;
/** The JVM signatures that the pinned library records for a declaration: the extension properties of its file facade
 *  JvmExtensionsKt whose type is JvmMethodSignature or JvmFieldSignature, with their receiver (its own metadata). */
public class SelfSig {
  public static void main(String[] a) throws Exception {
    Class<?> c = Class.forName("kotlin.metadata.jvm.JvmExtensionsKt");
    KotlinClassMetadata k = KotlinClassMetadata.readStrict(c.getAnnotation(Metadata.class));
    KmPackage p = ((KotlinClassMetadata.FileFacade) k).getKmPackage();
    for (KmProperty q : p.getProperties()) {
      KmType t = q.getReturnType(); KmType r = q.getReceiverParameterType();
      String tn = ((KmClassifier.Class) t.getClassifier()).getName(), rn = r == null ? "-" : r.getClassifier() instanceof KmClassifier.Class ? ((KmClassifier.Class) r.getClassifier()).getName() : r.getClassifier().toString();
      if (tn.contains("Signature")) System.out.println(rn + "." + q.getName() + ": " + tn + (Attributes.isNullable(t) ? "?" : ""));
    }
  }
}
