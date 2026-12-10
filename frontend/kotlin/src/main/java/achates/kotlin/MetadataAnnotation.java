package achates.kotlin;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.metadata.jvm.JvmMetadataUtil;
import org.objectweb.asm.tree.AnnotationNode;

/** ASM's annotation representation to the pin's Metadata helper, without loading the annotated class. */
final class MetadataAnnotation {
    private MetadataAnnotation() {}

    /** Null means malformed annotation data, hence KN1's no facts. Unknown elements supply no reader input. */
    static Metadata read(AnnotationNode annotation) {
        Map<String, Object> values = new HashMap<>();
        if (annotation.values != null) {
            if ((annotation.values.size() & 1) != 0) { return null; }
            for (int i = 0; i < annotation.values.size(); i += 2) {
                if (!(annotation.values.get(i) instanceof String key) || values.containsKey(key)) { return null; }
                values.put(key, annotation.values.get(i + 1));
            }
        }
        for (String key : List.of("k", "xi")) {
            if (values.containsKey(key) && !(values.get(key) instanceof Integer)) { return null; }
        }
        for (String key : List.of("xs", "pn")) {
            if (values.containsKey(key) && !(values.get(key) instanceof String)) { return null; }
        }
        int[] version = integers(values.get("mv"));
        String[] data1 = strings(values.get("d1"));
        String[] data2 = strings(values.get("d2"));
        if (version == null || data1 == null || data2 == null) { return null; }
        return JvmMetadataUtil.Metadata((Integer) values.get("k"), version, data1, data2,
                (String) values.get("xs"), (String) values.get("pn"), (Integer) values.get("xi"));
    }

    private static int[] integers(Object value) {
        if (value == null) { return new int[0]; }
        if (value instanceof int[] ints) { return ints.clone(); }
        if (!(value instanceof List<?> list) || list.stream().anyMatch(v -> !(v instanceof Integer))) { return null; }
        return list.stream().mapToInt(v -> (Integer) v).toArray();
    }

    private static String[] strings(Object value) {
        if (value == null) { return new String[0]; }
        if (value instanceof String[] strings) { return strings.clone(); }
        if (!(value instanceof List<?> list) || list.stream().anyMatch(v -> !(v instanceof String))) { return null; }
        return list.toArray(String[]::new);
    }
}
