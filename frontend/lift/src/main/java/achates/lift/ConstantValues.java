package achates.lift;

import achates.ir.Ir;
import java.lang.reflect.Array;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Deque;
import java.util.HashSet;
import java.util.IdentityHashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

/** 2.7 and L38.5: inspect a fixed batch once by identity, then attribute nulls and sharing before rendering trees. */
final class ConstantValues {
    private ConstantValues() {}

    record Value(Ir.FieldKey key, Object value) {}
    record Result(Ir.Constant constant, List<String> reasons) {}

    private static final class Node {
        final Object array;
        final String descriptor;
        final List<Node> children = new ArrayList<>();
        int incoming;
        boolean hasNull;
        boolean invalid;

        Node(Object array) {
            this.array = array;
            descriptor = array.getClass().descriptorString();
        }
    }

    static Map<Ir.FieldKey, Result> walk(List<Value> fields) {
        IdentityHashMap<Object, Node> identities = new IdentityHashMap<>();
        Deque<Node> todo = new ArrayDeque<>();
        Map<Ir.FieldKey, Node> roots = new LinkedHashMap<>();
        for (Value field : fields) {
            if (field.key().type() instanceof Ir.ArrayType && field.value() != null) {
                roots.put(field.key(), encounter(field.value(), identities, todo));
            }
        }
        long elements = 0;
        while (!todo.isEmpty()) {
            Node node = todo.remove();
            if (!node.descriptor.startsWith("[") || !ConstantGrammar.type(node.descriptor)) {
                node.invalid = true;
                continue;
            }
            int length = Array.getLength(node.array);
            elements += length;
            // This is also a defensive check on the value-walk API. The grammar bounds the actual extraction batch.
            if (elements > ConstantGrammar.ELEMENT_BOUND) {
                return failed(fields, "CLINIT_SIDE_EFFECT");
            }
            if (!node.descriptor.startsWith("[[")) {
                continue;
            }
            for (int i = 0; i < length; i++) {
                Object child = Array.get(node.array, i);
                if (child == null) {
                    node.hasNull = true;
                } else {
                    Node next = encounter(child, identities, todo);
                    node.children.add(next);
                    if (!next.descriptor.equals(node.descriptor.substring(1))) {
                        node.invalid = true;
                    }
                }
            }
        }
        Map<Ir.FieldKey, Result> results = new LinkedHashMap<>();
        for (Value field : fields) {
            Object value = field.value();
            if (value == null) {
                results.put(field.key(), new Result(null, List.of("NULL_ELEMENTS")));
                continue;
            }
            if (!(field.key().type() instanceof Ir.ArrayType)) {
                String scalar = scalar(field.key().type().descriptor(), value);
                results.put(field.key(), scalar == null ? new Result(null, List.of("CLINIT_SIDE_EFFECT"))
                        : new Result(new Ir.ScalarConstant(field.key(), scalar), List.of()));
                continue;
            }
            Node root = roots.get(field.key());
            boolean shared = false;
            boolean nulls = false;
            boolean invalid = !root.descriptor.equals(field.key().type().descriptor());
            Set<Node> seen = new HashSet<>();
            todo.add(root);
            while (!todo.isEmpty()) {
                Node node = todo.remove();
                if (!seen.add(node)) {
                    continue; // no expansion of a shared subgraph, even for a 255-dimensional graph
                }
                shared |= node.incoming > 1;
                nulls |= node.hasNull;
                invalid |= node.invalid;
                todo.addAll(node.children);
            }
            List<String> reasons = new ArrayList<>();
            if (shared || invalid) {
                reasons.add("CLINIT_SIDE_EFFECT");
            }
            if (nulls) {
                reasons.add("NULL_ELEMENTS");
            }
            results.put(field.key(), new Result(reasons.isEmpty() ? render(field.key(), root) : null, List.copyOf(reasons)));
        }
        return Map.copyOf(results);
    }

    static Map<Ir.FieldKey, Result> failed(List<Value> fields, String reason) {
        Map<Ir.FieldKey, Result> results = new LinkedHashMap<>();
        for (Value field : fields) {
            results.put(field.key(), new Result(null, List.of(reason)));
        }
        return Map.copyOf(results);
    }

    private static Node encounter(Object array, IdentityHashMap<Object, Node> identities, Deque<Node> todo) {
        Node node = identities.get(array);
        if (node == null) {
            node = new Node(array);
            identities.put(array, node);
            todo.add(node);
        }
        node.incoming++;
        return node;
    }

    private record Visit(Node node, boolean finish) {}

    /** Iterative postorder, in index order. Called only for a successful tree, so every node is visited once. */
    private static Ir.ArrayConstant render(Ir.FieldKey key, Node root) {
        List<Ir.ConstantArray> arrays = new ArrayList<>();
        Map<Node, Integer> ids = new IdentityHashMap<>();
        Deque<Visit> visits = new ArrayDeque<>();
        visits.push(new Visit(root, false));
        while (!visits.isEmpty()) {
            Visit visit = visits.pop();
            Node node = visit.node();
            if (!visit.finish()) {
                visits.push(new Visit(node, true));
                for (int i = node.children.size() - 1; i >= 0; i--) {
                    visits.push(new Visit(node.children.get(i), false));
                }
                continue;
            }
            List<Ir.ConstantElement> values = new ArrayList<>();
            if (node.descriptor.startsWith("[[")) {
                for (Node child : node.children) {
                    values.add(new Ir.ArrayElement(ids.get(child)));
                }
            } else {
                for (int i = 0; i < Array.getLength(node.array); i++) {
                    values.add(new Ir.ScalarElement(scalar(node.descriptor.substring(1), Array.get(node.array, i))));
                }
            }
            int id = arrays.size();
            arrays.add(new Ir.ConstantArray(id, (Ir.ArrayType) Ir.Type.of(node.descriptor).orElseThrow(), values));
            ids.put(node, id);
        }
        return new Ir.ArrayConstant(key, ids.get(root), arrays);
    }

    private static String scalar(String descriptor, Object value) {
        return switch (descriptor) {
            case "Z" -> value instanceof Boolean b ? b ? "1" : "0" : null;
            case "B" -> value instanceof Byte b ? b.toString() : null;
            case "S" -> value instanceof Short s ? s.toString() : null;
            case "C" -> value instanceof Character c ? Integer.toString(c) : null;
            case "I" -> value instanceof Integer i ? i.toString() : null;
            case "J" -> value instanceof Long l ? l.toString() : null;
            default -> null;
        };
    }
}
