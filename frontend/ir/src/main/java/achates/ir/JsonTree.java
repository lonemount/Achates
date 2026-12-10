package achates.ir;

import com.fasterxml.jackson.core.JsonFactory;
import com.fasterxml.jackson.core.JsonLocation;
import com.fasterxml.jackson.core.JsonParser;
import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.core.JsonToken;
import com.fasterxml.jackson.core.StreamReadConstraints;
import com.fasterxml.jackson.core.StreamReadFeature;
import java.io.IOException;
import java.math.BigInteger;
import java.nio.ByteBuffer;
import java.nio.charset.CharacterCodingException;
import java.nio.charset.CodingErrorAction;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * The JSON text of a document as a tree, read by Jackson's streaming parser under the rules of V-SYN-1
 * ({@code docs/ir-spec.md} section 10): UTF-8 without a byte-order mark, one value and nothing after it, no duplicate
 * member, integers only (no fraction, no exponent, no {@code -0}, no leading zero), no {@code NaN}, no unpaired
 * surrogate. Jackson alone would accept UTF-16 input, a byte-order mark and {@code -0}, so the bytes are decoded and
 * the numbers checked here.
 */
public final class JsonTree {
    private JsonTree() {}

    /** A JSON value. Equality is structural; an object's equality ignores the order of members. */
    public sealed interface Node permits Obj, Arr, Str, Int, Bool, Null {}

    /** An object; member names are unique. */
    public record Obj(Map<String, Node> members) implements Node {}

    /** An array. */
    public record Arr(List<Node> items) implements Node {}

    /** A string, unescaped. */
    public record Str(String value) implements Node {}

    /** An integer, as a value of any size. */
    public record Int(BigInteger value) implements Node {}

    /** {@code true} or {@code false}. */
    public record Bool(boolean value) implements Node {}

    /** {@code null}; no document may contain it, but the validator reports that with a pointer. */
    public record Null() implements Node {}

    /** The most levels of objects and arrays a text may nest (V-SYN-4 (b)); the document object is level 1. */
    public static final int MAX_NESTING = 256;

    /** The text is not JSON under V-SYN-1, or nests deeper than {@link #MAX_NESTING} (V-SYN-4). */
    public static final class SyntaxException extends Exception {
        private static final long serialVersionUID = 1L;

        private final String rule;

        public SyntaxException(String message) {
            this("V-SYN-1", message);
        }

        SyntaxException(String rule, String message) {
            super(message);
            this.rule = rule;
        }

        /** The rule the text breaks: {@code V-SYN-1} or {@code V-SYN-4}. */
        public String rule() {
            return rule;
        }
    }

    // Jackson's own limit is one above ours, so that value() below is always the one to refuse a too deep text, and
    // reports V-SYN-4; what Jackson's other limits (a string of over 20 million characters, say) refuse is V-SYN-1.
    private static final JsonFactory FACTORY = JsonFactory.builder()
            .enable(StreamReadFeature.STRICT_DUPLICATE_DETECTION)
            .streamReadConstraints(StreamReadConstraints.builder().maxNestingDepth(MAX_NESTING + 1).build())
            .build();

    /** True when objects and arrays of {@code root} nest deeper than {@link #MAX_NESTING}. Iterative. */
    public static boolean nestsDeeperThanAllowed(Node root) {
        List<Node> nodes = new ArrayList<>();
        List<Integer> depths = new ArrayList<>();
        nodes.add(root);
        depths.add(0);
        while (!nodes.isEmpty()) {
            int last = nodes.size() - 1;
            Node n = nodes.remove(last);
            int d = depths.remove(last);
            Iterable<Node> children;
            if (n instanceof Obj o) {
                children = o.members().values();
            } else if (n instanceof Arr a) {
                children = a.items();
            } else {
                continue;
            }
            if (d + 1 > MAX_NESTING) {
                return true;
            }
            for (Node c : children) {
                nodes.add(c);
                depths.add(d + 1);
            }
        }
        return false;
    }

    /** Reads the bytes of a document. */
    public static Node parse(byte[] bytes) throws SyntaxException {
        if (bytes.length >= 3 && (bytes[0] & 0xff) == 0xef && (bytes[1] & 0xff) == 0xbb && (bytes[2] & 0xff) == 0xbf) {
            throw new SyntaxException("the text starts with a byte-order mark");
        }
        String text;
        try {
            text = StandardCharsets.UTF_8
                    .newDecoder()
                    .onMalformedInput(CodingErrorAction.REPORT)
                    .onUnmappableCharacter(CodingErrorAction.REPORT)
                    .decode(ByteBuffer.wrap(bytes))
                    .toString();
        } catch (CharacterCodingException e) {
            throw new SyntaxException("the text is not UTF-8: " + e.getMessage());
        }
        try (JsonParser p = FACTORY.createParser(text)) {
            JsonToken t = p.nextToken();
            if (t == null) {
                throw new SyntaxException("the text is empty");
            }
            Node n = value(p, t, 0);
            if (p.nextToken() != null) {
                throw new SyntaxException("characters after the value");
            }
            return n;
        } catch (JsonProcessingException e) {
            // A limit of Jackson's (StreamConstraintsException) may come with no location.
            JsonLocation at = e.getLocation();
            throw new SyntaxException(e.getOriginalMessage() + (at == null ? "" : " at line " + at.getLineNr() + ", column " + at.getColumnNr()));
        } catch (IOException e) {
            throw new SyntaxException(e.getMessage());
        }
    }

    /** {@code depth} is the number of objects and arrays that hold the value. */
    private static Node value(JsonParser p, JsonToken t, int depth) throws IOException, SyntaxException {
        switch (t) {
            case START_OBJECT: {
                nest(depth);
                Map<String, Node> m = new LinkedHashMap<>();
                while (p.nextToken() == JsonToken.FIELD_NAME) {
                    String name = checked(p.currentName());
                    m.put(name, value(p, p.nextToken(), depth + 1));
                }
                return new Obj(m);
            }
            case START_ARRAY: {
                nest(depth);
                List<Node> items = new ArrayList<>();
                for (JsonToken u = p.nextToken(); u != JsonToken.END_ARRAY; u = p.nextToken()) {
                    items.add(value(p, u, depth + 1));
                }
                return new Arr(items);
            }
            case VALUE_STRING:
                return new Str(checked(p.getText()));
            case VALUE_NUMBER_INT: {
                String s = p.getText();
                if (s.equals("-0")) {
                    throw new SyntaxException("the number -0");
                }
                return new Int(new BigInteger(s));
            }
            case VALUE_NUMBER_FLOAT:
                throw new SyntaxException("the number " + p.getText() + " is not an integer");
            case VALUE_TRUE:
                return new Bool(true);
            case VALUE_FALSE:
                return new Bool(false);
            case VALUE_NULL:
                return new Null();
            default:
                throw new SyntaxException("unexpected token " + t);
        }
    }

    /** Refuses the object or array that would be level {@code depth} + 1, before anything is read of it. */
    private static void nest(int depth) throws SyntaxException {
        if (depth + 1 > MAX_NESTING) {
            throw new SyntaxException("V-SYN-4", "objects and arrays nest deeper than " + MAX_NESTING + " levels");
        }
    }

    private static String checked(String s) throws SyntaxException {
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (Character.isHighSurrogate(c) && i + 1 < s.length() && Character.isLowSurrogate(s.charAt(i + 1))) {
                i++;
            } else if (Character.isSurrogate(c)) {
                throw new SyntaxException("a string holds an unpaired surrogate");
            }
        }
        return s;
    }
}
