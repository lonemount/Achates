package review;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Stream;
import kotlin.metadata.Attributes;
import kotlin.metadata.KmClass;
import kotlin.metadata.KmClassifier;
import kotlin.metadata.KmConstructor;
import kotlin.metadata.KmFunction;
import kotlin.metadata.KmPackage;
import kotlin.metadata.KmProperty;
import kotlin.metadata.KmType;
import kotlin.metadata.KmTypeProjection;
import kotlin.metadata.KmValueParameter;
import kotlin.metadata.jvm.JvmExtensionsKt;
import kotlin.metadata.jvm.JvmMetadataUtil;
import kotlin.metadata.jvm.KotlinClassMetadata;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.tree.AnnotationNode;
import org.objectweb.asm.tree.ClassNode;

/**
 * Review M6-T2a, step 0: the facts of {@code kotlin.Metadata} that KU4 reads (the classifier of each parameter, return and
 * field, with the JVM signature the fact names), for every class file under the directory given. Read with the pinned
 * {@code kotlin-metadata-jvm} in strict mode, as M6-T1a's set does. Compiled and run by run.sh only when that jar is on the
 * install's path or in {@code ACHATES_KOTLIN_METADATA_JAR}.
 */
public final class Meta2a {
  static String ty(KmType t) {
    if (t == null) {
      return "-";
    }
    KmClassifier c = t.getClassifier();
    String s = c instanceof KmClassifier.Class k ? k.getName() : c instanceof KmClassifier.TypeAlias a ? "alias " + a.getName() : c.toString();
    if (Attributes.isNullable(t)) {
      s += "?";
    }
    if (!t.getArguments().isEmpty()) {
      StringBuilder b = new StringBuilder("<");
      for (KmTypeProjection p : t.getArguments()) {
        b.append(p.getType() == null ? "*" : ty(p.getType())).append(",");
      }
      s += b + ">";
    }
    if (t.getAbbreviatedType() != null) {
      s += " [abbreviated " + ty(t.getAbbreviatedType()) + "]";
    }
    return s;
  }

  @SuppressWarnings("unchecked")
  public static void main(String[] a) throws Exception {
    List<Path> files = new ArrayList<>();
    try (Stream<Path> st = Files.walk(Path.of(a[0]))) {
      st.filter(p -> p.toString().endsWith(".class")).sorted().forEach(files::add);
    }
    for (Path f : files) {
      ClassNode cn = new ClassNode();
      new ClassReader(Files.readAllBytes(f)).accept(cn, 0);
      AnnotationNode md = null;
      if (cn.visibleAnnotations != null) {
        for (AnnotationNode an : cn.visibleAnnotations) {
          if (an.desc.equals("Lkotlin/Metadata;")) {
            md = an;
          }
        }
      }
      if (md == null) {
        System.out.println("class " + cn.name + ": no kotlin.Metadata");
        continue;
      }
      Map<String, Object> v = new HashMap<>();
      for (int i = 0; i < md.values.size(); i += 2) {
        v.put((String) md.values.get(i), md.values.get(i + 1));
      }
      int[] mv = ((List<Integer>) v.get("mv")).stream().mapToInt(Integer::intValue).toArray();
      String[] d1 = ((List<String>) v.get("d1")).toArray(String[]::new);
      String[] d2 = ((List<String>) v.get("d2")).toArray(String[]::new);
      kotlin.Metadata m = JvmMetadataUtil.Metadata((Integer) v.get("k"), mv, d1, d2, (String) v.getOrDefault("xs", ""), (String) v.getOrDefault("pn", ""), (Integer) v.getOrDefault("xi", 0));
      KotlinClassMetadata km = KotlinClassMetadata.readStrict(m);
      List<KmFunction> fns;
      List<KmProperty> props;
      List<KmConstructor> ctors = List.of();
      String kind;
      if (km instanceof KotlinClassMetadata.Class c) {
        KmClass k = c.getKmClass();
        fns = k.getFunctions();
        props = k.getProperties();
        ctors = k.getConstructors();
        kind = "class " + k.getName() + (k.getCompanionObject() != null ? " companion " + k.getCompanionObject() : "");
      } else if (km instanceof KotlinClassMetadata.FileFacade ff) {
        KmPackage k = ff.getKmPackage();
        fns = k.getFunctions();
        props = k.getProperties();
        kind = "file facade";
      } else {
        System.out.println("class " + cn.name + ": " + km.getClass().getSimpleName());
        continue;
      }
      System.out.println("class " + cn.name + ": " + kind + " (kind " + v.get("k") + ")");
      for (KmConstructor c : ctors) {
        StringBuilder b = new StringBuilder("  ctor " + JvmExtensionsKt.getSignature(c) + ":");
        for (KmValueParameter p : c.getValueParameters()) {
          b.append(" ").append(p.getName()).append(": ").append(ty(p.getType()));
        }
        System.out.println(b);
      }
      for (KmFunction fn : fns) {
        StringBuilder b = new StringBuilder("  fun " + JvmExtensionsKt.getSignature(fn) + ":");
        if (fn.getReceiverParameterType() != null) {
          b.append(" this: ").append(ty(fn.getReceiverParameterType()));
        }
        for (KmValueParameter p : fn.getValueParameters()) {
          b.append(" ").append(p.getName()).append(": ").append(p.getVarargElementType() != null ? "vararg " : "").append(ty(p.getType()));
        }
        b.append(" -> ").append(ty(fn.getReturnType()));
        System.out.println(b);
      }
      for (KmProperty p : props) {
        System.out.println("  val " + p.getName() + ": " + (p.getReceiverParameterType() != null ? "this: " + ty(p.getReceiverParameterType()) + " " : "") + ty(p.getReturnType()) + " field " + JvmExtensionsKt.getFieldSignature(p) + " getter " + JvmExtensionsKt.getGetterSignature(p) + " setter " + JvmExtensionsKt.getSetterSignature(p));
      }
    }
  }
}
