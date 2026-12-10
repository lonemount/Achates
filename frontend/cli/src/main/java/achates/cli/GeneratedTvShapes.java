package achates.cli;

import achates.emit.EmitException;
import achates.emit.LeanEmitter;
import achates.ir.Ir;
import achates.ir.IrException;
import achates.ir.IrReader;
import achates.ir.IrWriter;
import achates.ir.JsonTree;
import achates.ir.JsonTree.Node;
import achates.own.Checked;
import achates.own.OwnChecker;
import achates.own.OwnException;
import com.fasterxml.jackson.core.io.JsonStringEncoder;

import java.io.BufferedReader;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.HexFormat;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.regex.Pattern;

/** The resolved records read by a generated validation theorem (decisions C2-T1zo and C2-T1zp). */
final class GeneratedTvShapes {
    private static final Pattern PROGRAM = Pattern.compile("^gen\\.(G[0-9]{4})(?![0-9])");
    private static final String METHOD_MARKER = "-- tv-method: ";
    private static final String COVERED_MARKER = "-- tv-covered: ";
    private static final Pattern THEOREM = Pattern.compile(
            "^theorem (\\S+)\\.tv : _root_\\.Sem\\.tv _root_\\.Ir\\.doc (\"(?:[^\"\\\\]|\\\\.)*\") ");
    private static final Pattern IR_METHOD = Pattern.compile("^\\s*\\(\\.(?:lifted|refused) \\{ id := \"([^\"]+)\"");
    private static final Pattern FUN_HEADER = Pattern.compile("^-- (\\S+)");
    private static final Pattern SOURCE_LINE = Pattern.compile("\\s*-- line \\d+$");
    private static final Pattern TV_METHOD = Pattern.compile(
            "\"(active:)?(gen\\.G[0-9]{4}[^\"#]*#[^\"]*?)(?::[0-9]+)?\"");
    private static final Pattern CONSTANT_NAME = Pattern.compile(
            "«#constants»\\.f_((?:[0-9a-f]{2})+)_((?:[0-9a-f]{2})+)_((?:[0-9a-f]{2})+)");

    // The complete member tables in the architect's measurement, column R. A member absent from
    // the tables cannot be interpreted by the shape reader, even if it occurs in an uncovered method.
    private static final Map<String, String> NODES = Map.ofEntries(
            Map.entry("const", "type value"),
            Map.entry("local", "name"),
            Map.entry("elem", "array index"),
            Map.entry("field", "base class name"),
            Map.entry("static", "class name type"),
            Map.entry("new", "class"),
            Map.entry("load", "place"),
            Map.entry("alen", "array"),
            Map.entry("newarray", "type length"),
            Map.entry("multianewarray", "type lengths"),
            Map.entry("nullcmp", "op arg"),
            Map.entry("unop", "op arg"),
            Map.entry("conv", "op arg"),
            Map.entry("binop", "op left right"),
            Map.entry("cmp", "op left right"),
            Map.entry("test", "class arg"),
            Map.entry("call", "target args dispatch line"),
            Map.entry("assign", "local value narrow line"),
            Map.entry("check.divisor", "divisor line"),
            Map.entry("return", "value line"),
            Map.entry("store", "place value line"),
            Map.entry("check.nonnull", "place line"),
            Map.entry("check.index", "array index line"),
            Map.entry("check.newsize", "length line"),
            Map.entry("throw", "class line"),
            Map.entry("if", "cond then else line"),
            Map.entry("switch", "selector cases default line"),
            Map.entry("loop", "id body"),
            Map.entry("block", "id body"),
            Map.entry("break", "target"),
            Map.entry("continue", "target"),
            Map.entry("outlined", "outline"));

    private static final List<String> PROOF_MODULES = List.of("Types.lean", "Consts.lean", "Funs.lean", "Ir.lean", "Tv.lean");

    record Method(String shape, String proofInputs, List<String> reachedMethods, int bodyBytes) {}
    record Package(Set<String> methodIds, Map<String, Method> theorems, Set<String> declarations) {}

    private record Reference(String kind, String name, String holder, String type) {
        static Reference method(String id) { return new Reference("m", id, "", ""); }
        static Reference clazz(String name) { return new Reference("c", name, "", ""); }
        static Reference constant(Map<String, Node> fields) {
            return new Reference("k", string(fields.get("name")), string(fields.get("class")), string(fields.get("type")));
        }
        String key(String token) {
            String key = kind.equals("k")
                    ? "[" + quote(replaceToken(holder, token)) + ", " + quote(replaceToken(name, token))
                        + ", " + quote(replaceToken(type, token)) + "]"
                    : quote(replaceToken(name, token));
            return "[" + quote(kind) + ", " + key + "]";
        }
    }

    private record Record(Set<Reference> references, Node source, Node manifest) {
        String contents(Reference reference, String token) {
            return json(source, token, reference.kind().equals("k") ? RecordKind.CONSTANT : RecordKind.OTHER)
                    + (manifest == null ? "" : json(manifest, token, RecordKind.OTHER));
        }
    }

    static String program(String id) {
        var match = PROGRAM.matcher(id);
        if (!match.find()) throw unread("method outside a generator program: " + id);
        return match.group(1);
    }

    static Package read(Path directory, String compiler) throws IOException {
        var files = new HashMap<String, byte[]>();
        for (String name : List.of(DiffUnits.GENERATED_IR_FILE, DiffUnits.GENERATED_MANIFEST_FILE, "Ir.lean", "Funs.lean", "Tv.lean")) {
            files.put(name, Files.readAllBytes(directory.resolve(name)));
        }
        return read(directory, compiler, files, false);
    }

    static Package read(Path directory, String compiler, Map<String, byte[]> files, boolean verifyWriter) throws IOException {
        try {
            return readPackage(directory, compiler, files, verifyWriter);
        } catch (JsonTree.SyntaxException | IrException | OwnException | EmitException | Manifests.Refused | IllegalArgumentException e) {
            throw new IOException(directory + ": " + e.getMessage(), e);
        }
    }

    private static Package readPackage(Path directory, String compiler, Map<String, byte[]> files, boolean verifyWriter)
            throws IOException, JsonTree.SyntaxException, IrException, OwnException, EmitException, Manifests.Refused {
        byte[] irBytes = files.get(DiffUnits.GENERATED_IR_FILE);
        byte[] manifestBytes = files.get(DiffUnits.GENERATED_MANIFEST_FILE);
        Ir.Document ir = IrReader.read(irBytes);
        Manifests.require(manifestBytes, irBytes, ir);
        Set<String> helpers = new HashSet<>();
        for (Ir.Method method : ir.methods()) {
            if (method instanceof Ir.Lifted lifted && lifted.marker().isPresent()) helpers.add(method.id());
        }
        Checked checked = verifyWriter || !helpers.isEmpty() ? OwnChecker.check(irBytes) : null;
        if (verifyWriter) {
            if (!Arrays.equals(IrWriter.write(ir), irBytes)) {
                throw new IOException("saved IR differs from the stock writer: " + directory);
            }
            if (!Arrays.equals(checked.manifestBytes(), manifestBytes)) {
                throw new IOException("saved manifest differs from the stock writer: " + directory);
            }
            var emitted = LeanEmitter.emit(ir).files();
            for (String name : PROOF_MODULES) {
                String expected = emitted.get(name);
                if (expected == null || !Arrays.equals(expected.getBytes(StandardCharsets.UTF_8), files.get(name))) {
                    throw new IOException("saved " + name + " differs from the stock writer: " + directory);
                }
            }
        }
        Map<String, Node> document = object(JsonTree.parse(irBytes));
        members(document, "schema methods classes constants");
        Map<String, Node> manifest = object(JsonTree.parse(manifestBytes));
        members(manifest, "schema ir_sha256 methods");
        Map<String, Node> entries = new LinkedHashMap<>();
        for (Node entry : array(manifest.get("methods"))) {
            var fields = object(entry);
            members(fields, "id lean status reads writes returns assumes externals callees hazards reasons");
            if (fields.containsKey("returns")) members(object(fields.get("returns")), "kind updated");
            for (Node reason : optionalArray(fields.get("reasons"))) members(object(reason), "code detail at line");
            String id = string(fields.get("id"));
            if (entries.putIfAbsent(id, entry) != null) throw unread("duplicate manifest method " + id);
        }
        Map<String, String> covered = covered(files.get("Tv.lean"));
        Set<String> declarations = Set.copyOf(covered.values());
        Map<Reference, Record> records = new LinkedHashMap<>();
        Set<String> methodIds = new HashSet<>();
        List<Node> classes = optionalArray(document.get("classes"));
        Map<String, List<String>> subclasses = new HashMap<>();
        for (Node clazz : classes) {
            var fields = object(clazz);
            subclasses.computeIfAbsent(string(fields.get("super")), unused -> new ArrayList<>()).add(string(fields.get("name")));
        }
        for (Node clazz : classes) {
            var fields = object(clazz);
            members(fields, "name kind super fields sealed permitted");
            String name = string(fields.get("name"));
            Set<Reference> references = new HashSet<>();
            references.add(Reference.clazz(string(fields.get("super"))));
            names(fields.get("permitted"), references, false);
            for (Node field : array(fields.get("fields"))) {
                typeRecord(field, "name type final nullable unsigned", references);
            }
            for (String subclass : subclasses.getOrDefault(name, List.of())) references.add(Reference.clazz(subclass));
            add(records, Reference.clazz(name), clazz, null, references);
        }
        for (Node value : optionalArray(document.get("constants"))) {
            var fields = object(value);
            members(fields, "class name type value root arrays");
            Set<Reference> references = new HashSet<>();
            descriptor(string(fields.get("type")), references);
            for (Node node : optionalArray(fields.get("arrays"))) typeRecord(node, "id type elements", references);
            add(records, Reference.constant(fields), value, null, references);
        }
        for (Node method : array(document.get("methods"))) {
            var fields = object(method);
            members(fields, "id compiler params ret locals body outlines refused");
            String id = string(fields.get("id"));
            methodIds.add(id);
            if (!compiler.equals(string(fields.get("compiler")))) throw unread("unexpected compiler for " + id);
            int separator = id.indexOf('#');
            if (separator <= 0) throw unread("malformed method id " + id);
            Set<Reference> references = new HashSet<>();
            references.add(Reference.clazz(id.substring(0, separator)));
            for (Node param : optionalArray(fields.get("params"))) typeRecord(param, "name type nullable unsigned kind", references);
            if (fields.containsKey("ret")) typeRecord(fields.get("ret"), "type nullable unsigned", references);
            for (Node local : optionalArray(fields.get("locals"))) typeRecord(local, "name type", references);
            nodes(fields.get("body"), references);
            for (Node outline : optionalArray(fields.get("outlines"))) {
                var outlineFields = object(outline);
                members(outlineFields, "id body");
                nodes(outlineFields.get("body"), references);
            }
            Node entry = entries.remove(id);
            if (entry == null) throw unread("missing manifest method " + id);
            var manifestFields = object(entry);
            if (covered.containsKey(id) && (!"ACCEPTED".equals(string(manifestFields.get("status")))
                    || !covered.get(id).equals(string(manifestFields.get("lean"))))) {
                throw unread("theorem disagrees with manifest for " + id);
            }
            names(manifestFields.get("callees"), references, true);
            names(manifestFields.get("externals"), references, true);
            add(records, Reference.method(id), method, entry, references);
        }
        if (!entries.isEmpty()) throw unread("manifest methods absent from IR: " + entries.keySet());

        LeanInputs lean = LeanInputs.read(files, methodIds);
        Map<String, Method> methods = new LinkedHashMap<>();
        for (var record : records.entrySet()) {
            Reference root = record.getKey();
            if (!root.kind().equals("m") || covered.remove(root.name()) == null) continue;
            String token = program(root.name());
            Set<Reference> reached = new HashSet<>();
            var pending = new ArrayDeque<Reference>();
            pending.add(root);
            reached.add(root);
            while (!pending.isEmpty()) {
                Record current = records.get(pending.removeLast());
                if (current == null) continue;
                for (Reference ref : current.references()) {
                    if (reached.add(ref)) pending.add(ref);
                }
            }
            reached.remove(root);
            List<String> reachedMethods = new ArrayList<>();
            List<String> parts = new ArrayList<>();
            List<String> bindings = new ArrayList<>();
            for (Reference ref : reached) {
                Record target = records.get(ref);
                if (target != null && ref.kind().equals("m")) reachedMethods.add(ref.name());
                String key = ref.key(token);
                parts.add(key + (target == null ? " absent" : " " + target.contents(ref, token)));
                if (ref.kind().equals("m") && helpers.contains(ref.name())) {
                    var helper = checked.callable().get(ref.name());
                    bindings.add(key + " " + (helper == null ? "absent" : quote(replaceToken(helper.lean(), token))));
                }
            }
            parts.sort(String::compareTo);
            bindings.sort(String::compareTo);
            reachedMethods.sort(String::compareTo);
            String text = compiler + "\n" + record.getValue().contents(root, token) + "\n" + String.join("\n", parts);
            Node body = object(record.getValue().source()).get("body");
            String hash = Manifests.sha256(text.getBytes(StandardCharsets.UTF_8));
            String guarded = text + "\n" + String.join("\n", bindings) + "\0"
                    + lean.proofInputs(root.name(), reachedMethods, token);
            methods.put(root.name(), new Method(hash, Manifests.sha256(guarded.getBytes(StandardCharsets.UTF_8)),
                    List.copyOf(reachedMethods), json(body, null, RecordKind.OTHER).length()));
        }
        if (!covered.isEmpty()) throw unread("theorem markers absent from IR: " + covered);
        return new Package(Set.copyOf(methodIds), methods, declarations);
    }

    private static void add(Map<Reference, Record> records, Reference key, Node node, Node manifest, Set<Reference> refs) {
        if (records.putIfAbsent(key, new Record(refs, node, manifest)) != null) {
            throw unread("duplicate record " + key.key(null));
        }
    }

    private static Map<String, String> covered(byte[] source) throws IOException, JsonTree.SyntaxException {
        Set<String> seen = new HashSet<>();
        Set<String> covered = new HashSet<>();
        Map<String, String> theorems = new HashMap<>();
        String id = null;
        try (var lines = new BufferedReader(new java.io.StringReader(new String(source, StandardCharsets.UTF_8)))) {
            String line;
            while ((line = lines.readLine()) != null) {
                if (line.startsWith(METHOD_MARKER)) {
                    if (id != null) throw unread("missing coverage marker for " + id);
                    id = string(JsonTree.parse(line.substring(METHOD_MARKER.length()).getBytes(StandardCharsets.UTF_8)));
                    if (!seen.add(id)) throw unread("duplicate coverage marker for " + id);
                } else if (line.startsWith(COVERED_MARKER)) {
                    if (id == null) throw unread("coverage marker without a method");
                    switch (line.substring(COVERED_MARKER.length())) {
                        case "yes" -> covered.add(id);
                        case "no" -> { }
                        default -> throw unread("unrecognized coverage marker for " + id);
                    }
                    id = null;
                } else if (line.startsWith("theorem ") && line.contains(".tv : ")) {
                    var theorem = THEOREM.matcher(line);
                    if (!theorem.find()) throw unread("unexpected validation theorem declaration");
                    String target = string(JsonTree.parse(theorem.group(2).getBytes(StandardCharsets.UTF_8)));
                    if (theorems.putIfAbsent(target, theorem.group(1)) != null) {
                        throw unread("duplicate validation theorem for " + target);
                    }
                }
            }
        }
        if (id != null) throw unread("missing coverage marker for " + id);
        if (!covered.equals(theorems.keySet())) throw unread("coverage markers and validation theorems disagree");
        if (new HashSet<>(theorems.values()).size() != theorems.size()) throw unread("duplicate validation declaration");
        return theorems;
    }

    private static void nodes(Node node, Set<Reference> references) {
        if (node == null) return;
        if (node instanceof JsonTree.Arr list) {
            for (Node child : list.items()) nodes(child, references);
            return;
        }
        var fields = object(node);
        String kind = string(fields.get("k"));
        String allowed = NODES.get(kind);
        if (allowed == null) throw unread("node kind " + kind);
        members(fields, "k " + allowed);
        if (kind.equals("static")) references.add(Reference.constant(fields));
        for (var field : fields.entrySet()) {
            Node child = field.getValue();
            switch (field.getKey()) {
                case "type" -> descriptor(string(child), references);
                case "class" -> {
                    if (!kind.equals("static")) references.add(Reference.clazz(string(child)));
                }
                case "target" -> {
                    if (kind.equals("call")) references.add(Reference.method(string(child)));
                }
                case "array", "index", "base", "place", "length", "lengths", "arg", "left", "right",
                     "args", "divisor", "cond", "then", "else", "selector", "default", "body" -> nodes(child, references);
                case "value" -> {
                    if (!kind.equals("const")) nodes(child, references);
                }
                case "cases" -> {
                    for (Node arm : array(child)) {
                        var fieldsInArm = object(arm);
                        members(fieldsInArm, "keys body");
                        nodes(fieldsInArm.get("body"), references);
                    }
                }
                default -> { } // Other members are internal to the record.
            }
        }
    }

    private static void typeRecord(Node node, String allowed, Set<Reference> references) {
        var fields = object(node);
        members(fields, allowed);
        descriptor(string(fields.get("type")), references);
    }

    private static void names(Node node, Set<Reference> references, boolean method) {
        for (Node item : optionalArray(node)) {
            String name = string(item);
            references.add(method ? Reference.method(name) : Reference.clazz(name));
        }
    }

    private static void descriptor(String type, Set<Reference> references) {
        for (int i = 0; i < type.length(); i++) {
            char c = type.charAt(i);
            if (c == 'L') {
                int end = type.indexOf(';', i);
                if (end <= i + 1) throw unread("descriptor " + type);
                references.add(Reference.clazz(type.substring(i + 1, end).replace('/', '.')));
                i = end;
            } else if ("[IJZBCSFDV".indexOf(c) < 0) {
                throw unread("descriptor " + type);
            }
        }
    }

    private static void members(Map<String, Node> object, String allowed) {
        String words = " " + allowed + " ";
        for (String member : object.keySet()) {
            if (member.isEmpty() || member.indexOf(' ') >= 0 || !words.contains(" " + member + " ")) {
                throw unread("member " + member);
            }
        }
    }

    private static Map<String, Node> object(Node node) {
        if (node instanceof JsonTree.Obj object) return object.members();
        throw unread("expected object");
    }

    private static List<Node> array(Node node) {
        if (node instanceof JsonTree.Arr array) return array.items();
        throw unread("expected array");
    }

    private static List<Node> optionalArray(Node node) {
        return node == null ? List.of() : array(node);
    }

    private static String string(Node node) {
        if (node instanceof JsonTree.Str string) return string.value();
        throw unread("expected string");
    }

    private static IllegalArgumentException unread(String message) {
        return new IllegalArgumentException("unread generated shape: " + message);
    }

    private static String quote(String text) {
        char[] escaped = JsonStringEncoder.getInstance().quoteAsString(text);
        var ascii = new StringBuilder(escaped.length + 2).append('"');
        String hexDigits = "0123456789abcdef";
        for (char c : escaped) {
            if (c >= 127) {
                ascii.append("\\u");
                for (int shift = 12; shift >= 0; shift -= 4) ascii.append(hexDigits.charAt((c >>> shift) & 15));
            } else {
                ascii.append(c);
            }
        }
        return ascii.append('"').toString();
    }

    private static String replaceToken(String text, String token) {
        return token == null ? text : text.replace("%", "%25").replace(token, "%G");
    }

    /** Decision C2-T1zp's P, read from the same modules as the writer and receipt checks. */
    private record LeanInputs(Map<String, String> ir, Map<String, List<String>> funs, Map<String, StringBuilder> tv) {
        static LeanInputs read(Map<String, byte[]> files, Set<String> methods) {
            var ir = new HashMap<String, String>();
            for (String line : module(files, "Ir.lean")) {
                var match = IR_METHOD.matcher(line);
                if (!match.find()) continue;
                String id = match.group(1);
                if (!methods.contains(id) || ir.putIfAbsent(id, line + "\n") != null) {
                    throw unread("ambiguous emitted IR record for " + id);
                }
            }
            var funs = new HashMap<String, List<String>>();
            String current = null;
            for (String line : module(files, "Funs.lean")) {
                var header = FUN_HEADER.matcher(line);
                if (header.find() && methods.contains(header.group(1))) current = header.group(1);
                else if (line.equals("mutual") || line.equals("end")) current = null;
                if (current != null && !line.isBlank()) {
                    funs.computeIfAbsent(current, unused -> new ArrayList<>()).add(SOURCE_LINE.matcher(line).replaceFirst(""));
                }
            }
            var tv = new HashMap<String, StringBuilder>();
            for (String line : module(files, "Tv.lean")) {
                var match = TV_METHOD.matcher(line);
                if (!match.find()) continue;
                String subject = match.group(2);
                // Activation commands can mention the caller after the callee.
                while (match.group(1) == null && match.find()) {
                    if (match.group(1) != null) subject = match.group(2);
                }
                tv.computeIfAbsent(subject, unused -> new StringBuilder()).append(line).append('\n');
            }
            return new LeanInputs(ir, funs, tv);
        }

        String proofInputs(String id, List<String> reached, String token) {
            if (!ir.containsKey(id) || !funs.containsKey(id) || !tv.containsKey(id)) {
                throw unread("missing or ambiguous emitted proof inputs for " + id);
            }
            var parts = new ArrayList<String>();
            parts.add(leanText(ir.get(id), token));
            parts.add(model(id, token));
            parts.add(leanText(tv.get(id).toString(), token));
            for (String method : reached.stream().sorted(Comparator.comparing(name -> replaceToken(name, token))).toList()) {
                parts.add(replaceToken(method, token));
                parts.add(leanText(ir.getOrDefault(method, ""), token));
                parts.add(model(method, token));
            }
            return String.join("\0", parts);
        }

        private String model(String id, String token) {
            return leanText(String.join("\n", funs.getOrDefault(id, List.of())), token);
        }

        private static List<String> module(Map<String, byte[]> files, String name) {
            return new String(files.get(name), StandardCharsets.UTF_8).lines().toList();
        }

        private static String leanText(String text, String token) {
            String decoded = CONSTANT_NAME.matcher(text).replaceAll(match -> java.util.regex.Matcher.quoteReplacement(
                    "«#constants».f⟨" + String.join("|", decode(match.group(1)), decode(match.group(2)),
                            decode(match.group(3))) + "⟩"));
            return replaceToken(decoded, token);
        }

        private static String decode(String hex) {
            String value = new String(HexFormat.of().parseHex(hex), StandardCharsets.UTF_8);
            if (!HexFormat.of().formatHex(value.getBytes(StandardCharsets.UTF_8)).equals(hex)
                    || value.indexOf('|') >= 0 || value.indexOf('⟩') >= 0) {
                throw unread("ambiguous emitted constant name " + hex);
            }
            return value;
        }
    }

    private enum RecordKind { OTHER, CONSTANT, CONSTANT_ARRAY, CONSTANT_ARRAYS }

    private static String json(Node node, String token, RecordKind recordKind) {
        var out = new StringBuilder();
        appendJson(out, node, token, recordKind);
        return out.toString();
    }

    private static void appendJson(StringBuilder out, Node node, String token, RecordKind recordKind) {
        boolean separator = false;
        switch (node) {
            case JsonTree.Obj object -> {
                out.append('{');
                var keys = new ArrayList<>(object.members().keySet());
                keys.sort(Comparator.comparing(key -> replaceToken(key, token)));
                boolean literalNode = object.members().get("k") instanceof JsonTree.Str kind && kind.value().equals("const");
                for (String key : keys) {
                    if (token != null && key.equals("line")) continue;
                    if (separator) out.append(", ");
                    out.append(quote(replaceToken(key, token))).append(": ");
                    boolean literal = ((literalNode || recordKind == RecordKind.CONSTANT) && key.equals("value"))
                            || (recordKind == RecordKind.CONSTANT_ARRAY && key.equals("elements"));
                    RecordKind childKind = recordKind == RecordKind.CONSTANT && key.equals("arrays")
                            ? RecordKind.CONSTANT_ARRAYS : RecordKind.OTHER;
                    appendJson(out, object.members().get(key), literal ? null : token, childKind);
                    separator = true;
                }
                out.append('}');
            }
            case JsonTree.Arr array -> {
                out.append('[');
                RecordKind childKind = recordKind == RecordKind.CONSTANT_ARRAYS ? RecordKind.CONSTANT_ARRAY : RecordKind.OTHER;
                for (Node child : array.items()) {
                    if (separator) out.append(", ");
                    appendJson(out, child, token, childKind);
                    separator = true;
                }
                out.append(']');
            }
            case JsonTree.Str string -> out.append(quote(replaceToken(string.value(), token)));
            case JsonTree.Int integer -> out.append(integer.value());
            case JsonTree.Bool bool -> out.append(bool.value());
            case null, default -> out.append("null");
        }
    }
}
