package achates.ir;

import com.fasterxml.jackson.databind.JsonNode;
import java.util.Iterator;
import java.util.Map;
import java.util.regex.Pattern;

/**
 * Just enough of JSON Schema for {@code achates-ir-0.1.schema.json}: {@code $ref} to {@code #/$defs/...}, {@code type},
 * {@code const}, {@code enum}, {@code pattern}, {@code minimum}, {@code maximum}, {@code minItems}, {@code maxItems}, {@code items},
 * {@code required}, {@code dependentRequired}, {@code properties}, {@code additionalProperties: false} and {@code oneOf}. A keyword this class
 * does not know is an error, so that the schema cannot quietly grow past what the test checks.
 */
final class MiniSchema {
    private final JsonNode root;

    MiniSchema(JsonNode root) {
        this.root = root;
    }

    boolean accepts(JsonNode doc) {
        return check(root, doc);
    }

    private boolean check(JsonNode schema, JsonNode v) {
        for (Iterator<Map.Entry<String, JsonNode>> it = schema.properties().iterator(); it.hasNext(); ) {
            Map.Entry<String, JsonNode> e = it.next();
            JsonNode a = e.getValue();
            boolean ok;
            switch (e.getKey()) {
                case "$schema", "title", "description", "$defs" -> ok = true;
                case "$ref" -> ok = check(root.at(a.asText().substring(1)), v);
                case "type" -> ok = type(a.asText(), v);
                case "const" -> ok = a.equals(v);
                case "enum" -> {
                    ok = false;
                    for (JsonNode x : a) {
                        ok |= x.equals(v);
                    }
                }
                case "pattern" -> ok = !v.isTextual() || Pattern.compile(a.asText()).matcher(v.asText()).find();
                case "minimum" -> ok = !v.isIntegralNumber() || v.bigIntegerValue().compareTo(a.bigIntegerValue()) >= 0;
                case "maximum" -> ok = !v.isIntegralNumber() || v.bigIntegerValue().compareTo(a.bigIntegerValue()) <= 0;
                case "minItems" -> ok = !v.isArray() || v.size() >= a.asInt();
                case "maxItems" -> ok = !v.isArray() || v.size() <= a.asInt();
                case "items" -> {
                    ok = true;
                    if (v.isArray()) {
                        for (JsonNode x : v) {
                            ok &= check(a, x);
                        }
                    }
                }
                case "required" -> {
                    ok = true;
                    if (v.isObject()) {
                        for (JsonNode k : a) {
                            ok &= v.has(k.asText());
                        }
                    }
                }
                case "dependentRequired" -> {
                    ok = true;
                    if (v.isObject()) {
                        for (Iterator<Map.Entry<String, JsonNode>> d = a.properties().iterator(); d.hasNext(); ) {
                            Map.Entry<String, JsonNode> dep = d.next();
                            if (v.has(dep.getKey())) {
                                for (JsonNode k : dep.getValue()) {
                                    ok &= v.has(k.asText());
                                }
                            }
                        }
                    }
                }
                case "properties" -> {
                    ok = true;
                    if (v.isObject()) {
                        for (Iterator<Map.Entry<String, JsonNode>> m = v.properties().iterator(); m.hasNext(); ) {
                            Map.Entry<String, JsonNode> member = m.next();
                            if (a.has(member.getKey())) {
                                ok &= check(a.get(member.getKey()), member.getValue());
                            }
                        }
                    }
                }
                case "additionalProperties" -> {
                    if (a.isBoolean() && !a.asBoolean()) {
                        ok = true;
                        if (v.isObject()) {
                            JsonNode props = schema.get("properties");
                            for (Iterator<String> n = v.fieldNames(); n.hasNext(); ) {
                                ok &= props != null && props.has(n.next());
                            }
                        }
                    } else {
                        throw new IllegalStateException("additionalProperties other than false");
                    }
                }
                case "oneOf" -> {
                    int n = 0;
                    for (JsonNode branch : a) {
                        if (check(branch, v)) {
                            n++;
                        }
                    }
                    ok = n == 1;
                }
                default -> throw new IllegalStateException("keyword not supported by MiniSchema: " + e.getKey());
            }
            if (!ok) {
                return false;
            }
        }
        return true;
    }

    private static boolean type(String t, JsonNode v) {
        return switch (t) {
            case "object" -> v.isObject();
            case "array" -> v.isArray();
            case "string" -> v.isTextual();
            case "integer" -> v.isIntegralNumber();
            case "boolean" -> v.isBoolean();
            default -> throw new IllegalStateException("type not supported by MiniSchema: " + t);
        };
    }
}
