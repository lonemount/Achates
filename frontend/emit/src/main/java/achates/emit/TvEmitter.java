package achates.emit;

import achates.ir.Ir;
import achates.ir.JdkModels;
import achates.own.Bound;
import achates.own.Checked;
import achates.own.FixpointCheck;
import achates.own.Manifest;
import achates.own.Root;
import achates.own.StmtAddr;
import java.io.IOException;
import java.math.BigInteger;
import java.nio.charset.StandardCharsets;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;

/** Design m12-t1 section 9: construct coverage and proofs, off the executable imports. */
final class TvEmitter {
    // C2-T1r: the same fixed list bound as IrLeanWriter.RecordWriter.
    private static final int PART_LIMIT = 256;
    private static final int DOCUMENT_THEOREM_LIMIT = 512;
    private static final int DOCUMENT_RECORD_LIMIT = 16_384;
    private static final int DOCUMENT_CLASS_NAME_LIMIT = 2_048;
    private static final int THEOREMS_PER_BATCH = 8;
    private static final String METADATA_TYPE = "_root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word)";
    private static final String IR_DOC = irReference("doc");
    private static final long J_TV = FixpointCheck.J_MAX;
    private static final long N_TV = 2_048;
    private static final long Q_TV = FixpointCheck.Q_MAX;
    private static final long P_TV = FixpointCheck.P_MAX;
    private static final long A_TV = 16_384;
    private static final int WIDTH_TV = 48;
    private static final int CALL_WIDTH_TV = 16;
    private static final int CALL_PARAMS_TV = 128;

    private TvEmitter() {}

    /** Metadata in IR parameter order, including a constructor's receiver, excluding markers.
     * Each singleton list is an independent block, preserved verbatim when CLI packs documents.
     */
    static String entries(Ir.Document doc, Checked checked) throws EmitException {
        var rows = new ArrayList<String>();
        for (Ir.Method record : doc.methods()) {
            if (!(record instanceof Ir.Lifted m)) continue;
            Manifest.Accepted accepted = checked.accepted(m.id()).orElse(null);
            if (accepted == null) continue;
            rows.add(row(m, accepted.writes(), accepted.assumes()));
        }
        return metadata("entries", rows);
    }

    /** Marker rows are proof data for callers, in document order, never public entries. */
    static String helpers(Ir.Document doc, Checked checked) throws EmitException {
        var rows = new ArrayList<String>();
        for (Ir.Method record : doc.methods()) {
            if (!(record instanceof Ir.Lifted m) || m.marker().isEmpty()) continue;
            Checked.Callable helper = checked.callable().get(m.id());
            if (helper == null) continue;
            rows.add(row(m, helper.writes(), helper.assumes()));
        }
        return rows.isEmpty() ? "" : metadata("helpers", rows);
    }

    /** Keep each singleton block verbatim. The sentinel counts against the bound too.
     * Named parents contain only immediate child names, never an expanded child list.
     */
    static String metadata(String name, List<String> rows) {
        StringBuilder out = new StringBuilder();
        if (rows.size() < PART_LIMIT) {
            metadataDefinition(out, name, metadataLeaf(rows));
            return out.toString();
        }
        List<String> parts = new ArrayList<>();
        int next = 0;
        // Each leaf retains the sentinel so every row keeps its original block,
        // including a row which starts a new part. The sentinel uses one entry.
        for (int i = 0; i < rows.size(); i += PART_LIMIT - 1) {
            String part = "«" + metadataPart(name, next++) + "»";
            metadataDefinition(out, part, metadataLeaf(rows.subList(i, Math.min(rows.size(), i + PART_LIMIT - 1))));
            parts.add(part);
        }
        while (parts.size() > PART_LIMIT) {
            var parents = new ArrayList<String>();
            for (int i = 0; i < parts.size(); i += PART_LIMIT) {
                String part = "«" + metadataPart(name, next++) + "»";
                metadataDefinition(out, part, parts.subList(i, Math.min(parts.size(), i + PART_LIMIT)));
                parents.add(part);
            }
            parts = parents;
        }
        metadataDefinition(out, name, parts);
        return out.toString();
    }

    private static String metadataPart(String table, int index) {
        return "#" + table + "part" + index;
    }

    // Keep the document followed by a string for proof-model namespace relocation.
    private static String irReference(String selector) {
        return "(achates_tv_ir% _root_.Ir.doc " + LeanNames.literal(selector) + ")";
    }

    private static void prepareMetadata(StringBuilder out, String table, int rows) {
        String root = irReference(table);
        List<String> sources = new ArrayList<>();
        if (rows >= PART_LIMIT) {
            int parts = namedPartCount(Math.ceilDiv(rows, PART_LIMIT - 1));
            for (int i = 0; i < parts; i++) sources.add(irReference(metadataPart(table, i)));
        }
        sources.add(root);
        out.append('\n');
        for (String source : sources) out.append("achates_tv_metadata_source ").append(source).append('\n');
        for (String source : sources.reversed()) metadataCommand(out, "metadata_visit", table, source);
        for (String source : sources) metadataCommand(out, "metadata", table, source);
    }

    private static int namedPartCount(int leaves) {
        int parts = leaves;
        while (leaves > PART_LIMIT) {
            leaves = Math.ceilDiv(leaves, PART_LIMIT);
            parts += leaves;
        }
        return parts;
    }

    private static List<String> prepareWriterSource(StringBuilder out, String field, int leaves) {
        int parts = leaves <= 1 ? 0 : namedPartCount(leaves);
        List<String> sources = new ArrayList<>();
        out.append('\n');
        for (int i = 0; i < parts; i++) {
            String part = irReference("#" + field + field + "part" + i);
            sources.add(part);
            out.append("achates_tv_source ").append(part).append('\n');
        }
        String root = irReference(field);
        out.append("achates_tv_writer_source ").append(root).append('\n');
        sources.add(root);
        return sources;
    }

    private static int classWriterNodes(Ir.ClassRecord record) {
        int fields = record.fields().size();
        // The writer outlines the field list if it does not fit inside the class.
        return fields >= PART_LIMIT ? 1 : 1 + fields;
    }

    private static void prepareOrder(StringBuilder out, String source, int size) {
        // Keep the same commands for positions shared by a fixture and its pack.
        for (int i = 0; i < size; i++) command(out, "order_key", source + " " + i);
        for (int width = 2; width / 2 < size; width *= 2) {
            for (int first = 0; first < size; first += width) {
                command(out, "order_merge", source + " " + first + " " + width);
            }
        }
    }

    private static List<Integer> writerLeafSizes(List<Integer> weights) {
        var sizes = new ArrayList<Integer>();
        int size = 0;
        int nodes = 0;
        for (int weight : weights) {
            if (nodes + weight > PART_LIMIT) {
                sizes.add(size);
                size = 0;
                nodes = 0;
            }
            nodes += weight;
            size++;
        }
        sizes.add(size);
        return sizes;
    }

    private static List<String> prepareOrderedWriterSource(StringBuilder out, String field, List<Integer> weights) {
        List<Integer> sizes = writerLeafSizes(weights);
        List<String> sources = prepareWriterSource(out, field, sizes.size());
        for (int i = 0; i < sizes.size(); i++) prepareOrder(out, sources.get(i), sizes.get(i));
        for (String source : sources) command(out, "order", source);
        return sources;
    }

    private record WriterSources(List<String> methods, List<String> classes, List<String> constants) {}

    private static WriterSources prepareWriterSources(StringBuilder out, Ir.Document doc, Map<String, Kinds> scans,
                                                       Set<String> eligible, boolean needsClasses) {
        List<String> methods = prepareOrderedWriterSource(out, "methods",
                Collections.nCopies(doc.methods().size(), 1));
        List<String> classes = needsClasses
                ? prepareOrderedWriterSource(out, "classes", doc.classes().stream().map(TvEmitter::classWriterNodes).toList())
                : List.of();
        List<String> constants = prepareOrderedWriterSource(out, "constants",
                Collections.nCopies(doc.constants().size(), 1));
        Set<String> lookups = new TreeSet<>(eligible);
        for (String id : eligible) lookups.addAll(scans.get(id).targets);
        for (String id : lookups) {
            command(out, "select_ordered", methods.getLast() + " " + LeanNames.literal(id));
        }
        return new WriterSources(methods, classes, constants);
    }

    private static void prepareSuperclassIndex(StringBuilder out, List<String> sources,
                                               List<Ir.ClassRecord> classes) {
        List<Integer> sizes = writerLeafSizes(classes.stream().map(TvEmitter::classWriterNodes).toList());
        int sliceWidth = 8;
        for (int i = 0; i < sources.size(); i++) {
            String source = sources.get(i);
            if (i < sizes.size()) {
                for (int first = 0; first < sizes.get(i); first += sliceWidth) {
                    String at = source + " " + first;
                    if (i > 0 && first == 0) {
                        command(out, "super_slice_after", at + " " + sources.get(i - 1));
                    } else {
                        command(out, "super_slice", at);
                    }
                }
            }
            command(out, "super_index", source);
        }
    }

    private static final class ClassSchedule {
        private final StringBuilder out;
        private final List<String> sources;
        private final Map<String, Ir.ClassRecord> classes = new HashMap<>();
        private final Set<String> selected = new HashSet<>();
        private final Map<String, Boolean> chains = new HashMap<>();
        private final List<String> ancestryOrder = new ArrayList<>();
        private final Map<String, String> treeRoots = new HashMap<>();
        private final Map<String, List<String>> variantLeaves = new HashMap<>();
        private final Set<TypingQuery> typedLists = new HashSet<>();

        private record TypingQuery(String name, boolean value) {}
        private record TypingEdge(TypingQuery target, int field, String variantOwner) {}

        ClassSchedule(StringBuilder out, List<String> sources, List<Ir.ClassRecord> records) {
            this.out = out;
            this.sources = sources;
            for (Ir.ClassRecord record : records) classes.putIfAbsent(record.name(), record);
            command(out, "variant_masks", IR_DOC);
        }

        Ir.ClassRecord lookup(String name) {
            if (selected.add(name)) {
                String literal = LeanNames.literal(name);
                command(out, "select_ordered", sources.getLast() + " " + literal);
                classCommand("class_position", name);
            }
            return classes.get(name);
        }

        void prepare(Set<String> names, Set<String> thrown, Set<String> fieldTargets, boolean needsLayout) {
            var queries = new TreeSet<>(classes.keySet());
            queries.addAll(names);
            queries.addAll(fieldTargets);
            queries.addAll(thrown);
            for (String name : queries) chain(name);
            for (String name : ancestryOrder) {
                Ir.ClassRecord record = classes.get(name);
                if (record == null || !record.isSealed()) continue;
                String root = record.superName().equals("java.lang.Object") ? name : treeRoots.get(record.superName());
                if (root != null) treeRoots.put(name, root);
            }
            for (String source : sources) {
                command(out, "class_predicate", source + " _root_.AchatesProof.Tv.ClassFacts.notValueCandidate");
            }
            variants();
            variantEligibility();
            command(out, "source", irReference("classes"));
            boolean pairedFolds = !treeRoots.isEmpty() || (needsLayout && !fieldTargets.isEmpty())
                    || names.stream().anyMatch(classes::containsKey);
            List<String> folds = pairedFolds ? prepareClassSegments() : List.of();
            for (String root : new TreeSet<>(treeRoots.values())) {
                for (String source : folds) command(out, "tree_fields",
                        IR_DOC + " " + source + " " + LeanNames.literal(root));
            }
            typing(queries);
            Set<String> superclasses = new HashSet<>();
            for (Ir.ClassRecord record : classes.values()) superclasses.add(record.superName());
            if (needsLayout) layout(fieldTargets, folds, superclasses);
            decoders(names, folds, superclasses);
            exceptions(thrown);
        }

        private List<String> prepareClassSegments() {
            int sliceWidth = 8;
            var folds = new ArrayList<String>();
            for (int first = 0; first < Math.max(1, classes.size()); first += PART_LIMIT) {
                int end = Math.min(first + PART_LIMIT, classes.size());
                for (int start = first; start < Math.max(first + 1, end); start += sliceWidth) {
                    String arguments = IR_DOC + " " + start;
                    command(out, "class_segment_slice", arguments);
                    folds.add("(achates_tv_class_segment_slice% " + arguments + ")");
                }
                String arguments = IR_DOC + " " + first;
                command(out, "class_segment", arguments);
                folds.add("(achates_tv_class_segment% " + arguments + ")");
            }
            command(out, "class_segments", IR_DOC);
            folds.add(sources.getLast());
            return folds;
        }

        private void exceptions(Set<String> thrown) {
            Set<String> needed = new HashSet<>();
            for (String name : thrown) {
                String current = name;
                while (needed.add(current)) {
                    Ir.ClassRecord record = classes.get(current);
                    if (record == null) break;
                    current = record.superName();
                }
            }
            for (String name : ancestryOrder) {
                if (needed.contains(name)) classCommand("exception", name);
            }
        }

        private void variants() {
            Set<String> children = new HashSet<>();
            for (Ir.ClassRecord record : classes.values()) children.addAll(record.permitted());
            // V2–V6 put each permitted child strictly below its sealed parent.
            for (String name : ancestryOrder.reversed()) {
                Ir.ClassRecord record = classes.get(name);
                if (record == null || (!record.isSealed() && !children.contains(name))) continue;
                if (record.isSealed()) {
                    permits(name, record.permitted());
                    List<String> leaves = new ArrayList<>();
                    for (String child : record.permitted()) leaves.addAll(variantLeaves.get(child));
                    variantLeaves.put(name, leaves);
                } else variantLeaves.put(name, List.of(name));
                classCommand("variants", name);
            }
        }

        private List<TypingEdge> typingEdges(TypingQuery query) {
            String name = query.name();
            Ir.ClassRecord record = classes.get(name);
            var edges = new ArrayList<TypingEdge>();
            if (record == null) return edges;
            if (!record.isSealed()) {
                for (int i = 0; i < record.fields().size(); i++) {
                    Ir.FieldRecord field = record.fields().get(i);
                    if ((!query.value() || field.isFinal())
                            && Ir.Type.of(field.type()).orElse(null) instanceof Ir.ClassType target) {
                        edges.add(new TypingEdge(new TypingQuery(target.name(), query.value()), i, null));
                    }
                }
            } else if (treeRoots.containsKey(name)) {
                String root = treeRoots.get(name);
                if (query.value()) {
                    for (String child : variantLeaves.get(name)) {
                        edges.add(new TypingEdge(new TypingQuery(child, true), -1, name));
                    }
                }
                for (String child : variantLeaves.get(root)) {
                    edges.add(new TypingEdge(new TypingQuery(child, false), -1, root));
                }
            }
            return edges;
        }

        private void typing(Set<String> names) {
            var queries = new ArrayList<TypingQuery>();
            var edges = new HashMap<TypingQuery, List<TypingEdge>>();
            var dependents = new HashMap<TypingQuery, List<TypingQuery>>();
            var counts = new HashMap<TypingQuery, Integer>();
            var ready = new ArrayDeque<TypingQuery>();
            for (String name : names) {
                for (boolean value : List.of(false, true)) {
                    var query = new TypingQuery(name, value);
                    queries.add(query);
                    var dependencies = typingEdges(query);
                    edges.put(query, dependencies);
                    counts.put(query, dependencies.size());
                    if (dependencies.isEmpty()) ready.add(query);
                    for (TypingEdge edge : dependencies) {
                        dependents.computeIfAbsent(edge.target(), ignored -> new ArrayList<>()).add(query);
                    }
                }
            }
            while (!ready.isEmpty()) {
                TypingQuery query = ready.removeFirst();
                completeType(query);
                for (TypingQuery dependent : dependents.getOrDefault(query, List.of())) {
                    if (counts.merge(dependent, -1, Integer::sum) == 0) ready.add(dependent);
                }
            }
            var remaining = queries.stream().filter(query -> counts.get(query) > 0).toList();
            if (!remaining.isEmpty()) negativeTypes(remaining, edges, counts);
        }

        private void completeType(TypingQuery query) {
            String name = query.name();
            Ir.ClassRecord record = classes.get(name);
            boolean sealed = record != null && record.isSealed();
            if (sealed && treeRoots.containsKey(name)) {
                typeList(treeRoots.get(name), false);
                if (query.value()) typeList(name, true);
            }
            command(out, sealed ? "class_type_tree" : "class_type_plain",
                    IR_DOC + " " + query.value() + " " + LeanNames.literal(name));
        }

        private void typeList(String root, boolean value) {
            for (String name : variantSubtree(List.of(root))) {
                if (!typedLists.add(new TypingQuery(name, value))) continue;
                String context = IR_DOC + " " + value + " ";
                Ir.ClassRecord record = classes.get(name);
                if (record.isSealed()) {
                    for (int i = record.permitted().size(); i >= 0; i--) {
                        command(out, "class_type_list", context + permitValues(name, i));
                    }
                } else command(out, "class_type_list", context + variantValues(name));
            }
        }

        private void negativeTypes(List<TypingQuery> remaining, Map<TypingQuery, List<TypingEdge>> edges,
                                   Map<TypingQuery, Integer> counts) {
            var owned = typingSource(remaining, false);
            var value = typingSource(remaining, true);
            String context = IR_DOC + " " + value.getLast().term("active") + " "
                    + owned.getLast().term("active") + " ";
            for (TypingQuery query : remaining) {
                for (SourceNode node : query.value() ? value : owned) {
                    command(out, "contains", node.term("active") + " " + LeanNames.literal(query.name()));
                }
            }
            for (TypingQuery query : remaining) {
                TypingEdge edge = edges.get(query).stream().filter(item -> counts.get(item.target()) > 0)
                        .findFirst().orElseThrow();
                String point = context + query.value() + " " + LeanNames.literal(query.name()) + " ";
                if (edge.variantOwner() == null) {
                    command(out, "class_type_field", point + edge.field());
                } else {
                    String child = edge.target().name();
                    command(out, "class_type_variant", point + LeanNames.literal(child)
                            + (edge.target().value() ? " !" : ""));
                }
            }
            for (SourceNode node : owned) command(out, "class_type_closed", context + "false " + node.term("active"));
            for (SourceNode node : value) command(out, "class_type_closed", context + "true " + node.term("active"));
            for (TypingQuery query : remaining) command(out, "class_type_bad",
                    context + query.value() + " " + LeanNames.literal(query.name()));
        }

        private List<SourceNode> typingSource(List<TypingQuery> remaining, boolean value) {
            String owner = "class-type:" + value;
            var nodes = sourceList(out, "active", owner, remaining.stream().filter(query -> query.value() == value)
                    .map(query -> LeanNames.literal(query.name())).toList());
            if (nodes.isEmpty()) {
                String handle = "active:" + owner + ":0";
                command(out, "active_leaf", LeanNames.literal(handle) + " []");
                nodes.add(new SourceNode(handle, 0));
            }
            return nodes;
        }

        private void layout(Set<String> fieldTargets, List<String> folds, Set<String> superclasses) {
            for (String name : fieldTargets) {
                String literal = LeanNames.literal(name);
                Ir.ClassRecord record = classes.get(name);
                // For a non-root record with children, an open class cannot be a value
                // class. The command checks whether its own row refutes the whole fold.
                if (record == null || !superclasses.contains(name)
                        || (!root(name) && record.kind() != Ir.ClassKind.FINAL)) {
                    command(out, "field_target", IR_DOC + " " + literal);
                } else {
                    for (String source : folds) {
                        command(out, "class_predicate", source + " (_root_.Sem.Tv.fieldTargetRow _root_.Ir.doc "
                                + literal + ")");
                    }
                }
            }
            for (String name : ancestryOrder) classCommand("value_fields", name);
            for (String source : sources) {
                command(out, "class_predicate", source + " (_root_.Sem.Tv.noValueRow " + IR_DOC + ")");
                command(out, "class_predicate", source + " (_root_.Sem.Tv.layoutRow " + IR_DOC + ")");
            }
        }

        private void decoders(Set<String> names, List<String> folds, Set<String> superclasses) {
            for (String name : new TreeSet<>(names)) {
                Ir.ClassRecord record = classes.get(name);
                if (record == null) continue;
                String literal = LeanNames.literal(name);
                if (record.isSealed()) {
                    for (String source : folds) command(out, "decoder_node",
                            IR_DOC + " " + source + " " + literal + " " + variantValues(name));
                } else if (!superclasses.contains(name)) {
                    command(out, "decoder_childless", IR_DOC + " " + literal);
                } else {
                    for (String source : folds) command(out, "decoder_exact",
                            IR_DOC + " " + source + " " + literal);
                }
            }
        }

        private void permits(String name, List<String> children) {
            classCommand("permits_begin", name);
            String context = "_root_.Ir.doc " + LeanNames.literal(name) + " ";
            for (int i = 0; i < children.size(); i++) {
                command(out, "permits_visit", context + i + " " + LeanNames.literal(children.get(i)));
            }
            command(out, "permits_end", context + children.size());
            for (int i = children.size() - 1; i >= 0; i--) {
                command(out, "permits_finish", context + i + " " + LeanNames.literal(children.get(i)));
            }
        }

        private void variantEligibility() {
            for (String name : ancestryOrder) classCommand("variant_parent_index", name);
            for (String name : ancestryOrder) {
                Ir.ClassRecord record = classes.get(name);
                if (record != null && !record.isSealed()) classCommand("variant_selected", name);
            }
        }

        private List<String> variantSubtree(List<String> roots) {
            Set<String> needed = new HashSet<>();
            var pending = new ArrayDeque<>(roots);
            while (!pending.isEmpty()) {
                String name = pending.removeFirst();
                if (needed.add(name)) pending.addAll(classes.get(name).permitted());
            }
            return ancestryOrder.reversed().stream().filter(needed::contains).toList();
        }

        private static String variantValues(String name) {
            return "(achates_tv_variant_values% _root_.Ir.doc " + LeanNames.literal(name) + ")";
        }

        private static String permitValues(String name, int position) {
            return "(achates_tv_permit_values% _root_.Ir.doc " + LeanNames.literal(name) + " " + position + ")";
        }

        private static boolean root(String name) {
            return name.equals("java.lang.Object") || name.equals("java.lang.Record");
        }

        private void chain(String start) {
            var pending = new ArrayList<String>();
            var positions = new HashMap<String, Integer>();
            String name = start;
            while (!chains.containsKey(name)) {
                Integer prior = positions.putIfAbsent(name, pending.size());
                if (prior != null) {
                    negativeCycle(pending.subList(prior, pending.size()));
                    pending.subList(prior, pending.size()).clear();
                    break;
                }
                pending.add(name);
                Ir.ClassRecord record = lookup(name);
                if (root(name) || record == null) break;
                name = record.superName();
            }
            for (String current : pending.reversed()) {
                Ir.ClassRecord record = classes.get(current);
                boolean complete = root(current) || (record != null && Boolean.TRUE.equals(chains.get(record.superName())));
                classCommand("class_chain", current);
                classCommand("subclass_index", current);
                finishChain(current, complete);
            }
        }

        private void negativeCycle(List<String> cycle) {
            List<String> members = cycle.stream().sorted(TvEmitter::compareUtf8).toList();
            List<SourceNode> nodes = sourceList(out, "active", "ancestry:" + cycle.getFirst(),
                    members.stream().map(LeanNames::literal).toList());
            prepareSourceOrder(out, nodes, "active", members.size());
            String bad = nodes.getLast().term("active");
            for (String name : members) {
                command(out, "reached_member", bad + " " + LeanNames.literal(name));
            }
            String context = IR_DOC + " " + bad + " ";
            for (String name : cycle) command(out, "class_bad_member", context + LeanNames.literal(name));
            for (SourceNode node : nodes) command(out, "class_bad_closed", context + node.term("active"));
            for (String name : cycle) {
                command(out, "class_chain_bad", context + LeanNames.literal(name));
                finishChain(name, false);
            }
            String first = LeanNames.literal(cycle.getFirst());
            for (String name : cycle.reversed()) subclassCommand("subclass_ring_edge", name, first);
            for (String name : cycle) subclassCommand("subclass_ring_index", name, first);
        }

        private void finishChain(String name, boolean complete) {
            chains.put(name, complete);
            ancestryOrder.add(name);
            classCommand("class_node_index", name);
            classCommand("class_last", name);
            classCommand("tree_root", name);
            classCommand("class_fields", name);
            if (complete) classCommand("class_names", name);
        }

        private void subclassCommand(String command, String actual, String expected) {
            TvEmitter.command(out, command, "_root_.Ir.doc " + LeanNames.literal(actual) + " " + expected);
        }

        private void classCommand(String name, String key) {
            command(out, name, "_root_.Ir.doc " + LeanNames.literal(key));
        }
    }

    /** Supply one checked successor for each class that can reach a hit. */
    private static void prepareWords(StringBuilder out, ClassSchedule classes, WriterSources sources,
                                     List<Ir.ClassRecord> records) {
        Set<String> parents = new HashSet<>();
        for (Ir.ClassRecord record : records) {
            parents.add(record.superName());
            classes.lookup(record.name());
            command(out, "word_vertex", "_root_.Ir.doc " + LeanNames.literal(record.name()));
        }
        for (boolean leaf : List.of(true, false)) {
            var reverse = new HashMap<String, Set<String>>();
            var reached = new HashSet<String>();
            var pending = new ArrayDeque<String>();
            String search = "_root_.Ir.doc " + LeanNames.literal(leaf ? "leaf" : "node") + " ";
            for (Ir.ClassRecord record : records) {
                Set<String> successors = new TreeSet<>();
                for (Ir.FieldRecord field : record.fields()) {
                    if (Ir.Type.of(field.type()).orElse(null) instanceof Ir.ClassType type) {
                        successors.add(type.name());
                    }
                }
                if (leaf) successors.addAll(record.permitted());
                for (String successor : successors) {
                    reverse.computeIfAbsent(successor, ignored -> new TreeSet<>()).add(record.name());
                }
                if (leaf ? (record.kind() == Ir.ClassKind.CLASS && record.superName().equals("java.lang.Object")
                        && !parents.contains(record.name())) : record.isSealed()) {
                    pending.addLast(record.name());
                    reached.add(record.name());
                }
            }
            while (!pending.isEmpty()) {
                String successor = pending.removeFirst();
                for (String name : reverse.getOrDefault(successor, Set.of())) {
                    if (reached.add(name)) {
                        pending.addLast(name);
                        command(out, "word_reaches", search + LeanNames.literal(name) + " " + LeanNames.literal(successor));
                    }
                }
            }
        }
        for (Ir.ClassRecord record : records) {
            command(out, "word_class_closed", "_root_.Ir.doc " + LeanNames.literal(record.name()));
        }
        for (String source : sources.classes()) command(out, "word_closed_part", IR_DOC + " " + source);
    }

    private record SourceNode(String handle, int width) {
        String term(String kind) {
            return "(achates_tv_" + kind + "% " + LeanNames.literal(handle) + ")";
        }
    }

    private static String literals(List<String> ids) {
        return "[" + String.join(", ", ids.stream().map(LeanNames::literal).toList()) + "]";
    }

    private static List<SourceNode> sourceList(StringBuilder out, String kind, String owner, List<String> terms) {
        List<String> level = new ArrayList<>();
        List<SourceNode> nodes = new ArrayList<>();
        for (int i = 0; i < terms.size(); i += PART_LIMIT) {
            String handle = kind + ":" + owner + ":" + nodes.size();
            List<String> leaf = terms.subList(i, Math.min(i + PART_LIMIT, terms.size()));
            level.add(handle);
            nodes.add(new SourceNode(handle, leaf.size()));
            command(out, kind + "_leaf", LeanNames.literal(handle) + " [" + String.join(", ", leaf) + "]");
        }
        while (level.size() > 1) {
            List<String> parents = new ArrayList<>();
            for (int i = 0; i < level.size(); i += PART_LIMIT) {
                String handle = kind + ":" + owner + ":" + nodes.size();
                List<String> children = level.subList(i, Math.min(i + PART_LIMIT, level.size()));
                parents.add(handle);
                nodes.add(new SourceNode(handle, children.size()));
                command(out, kind + "_join", LeanNames.literal(handle) + " " + literals(children));
            }
            level = parents;
        }
        return nodes;
    }

    private static void prepareSourceOrder(StringBuilder out, List<SourceNode> nodes, String kind, int size) {
        int leaves = Math.ceilDiv(size, PART_LIMIT);
        for (int i = 0; i < leaves; i++) {
            SourceNode leaf = nodes.get(i);
            prepareOrder(out, leaf.term(kind), leaf.width());
        }
        for (SourceNode node : nodes) command(out, "order", node.term(kind));
    }

    private static int compareUtf8(String left, String right) {
        return Arrays.compareUnsigned(left.getBytes(StandardCharsets.UTF_8), right.getBytes(StandardCharsets.UTF_8));
    }

    private static void command(StringBuilder out, String name, String arguments) {
        out.append("\nachates_tv_").append(name).append(' ').append(arguments).append('\n');
    }

    /** Roots sharing an active set share its source rows and closure check.
     * Lean also checks a witness path from each root to every active id. */
    private static final class ActivationSchedule {
        private final StringBuilder out;
        private final List<String> constants;
        private final Set<String> eligible;
        private final Map<List<String>, Active> prepared = new HashMap<>();
        private final Map<String, Set<String>> edges = new HashMap<>();
        private final Set<Ir.FieldKey> constantQueries = new HashSet<>();
        private final Set<Active> scalarFrames = new HashSet<>();
        private final Set<String> routeRecords = new HashSet<>();
        private final Set<String> reachedRecords = new HashSet<>();
        private static final Comparator<Ir.FieldKey> FIELD_ORDER = Comparator
                .comparing(Ir.FieldKey::className, TvEmitter::compareUtf8)
                .thenComparing(Ir.FieldKey::name, TvEmitter::compareUtf8)
                .thenComparing(key -> key.type().descriptor(), TvEmitter::compareUtf8);

        private record Active(List<String> ids, List<SourceNode> nodes) {
            String term() {
                return nodes.getLast().term("active");
            }
        }

        ActivationSchedule(StringBuilder out, WriterSources sources, List<Ir.Method> methods, Set<String> eligible) {
            this.out = out;
            this.constants = sources.constants();
            this.eligible = eligible;
            for (Ir.Method record : methods) {
                if (eligible.contains(record.id())) prepareRecord(record.id());
            }
        }

        private void prepareRecord(String id) {
            if (reachedRecords.add(id)) command("reached_record", IR_DOC + " " + LeanNames.literal(id));
        }

        private void command(String name, String arguments) {
            TvEmitter.command(out, name, arguments);
        }

        private static String record(String id) {
            return "(achates_tv_record% _root_.Ir.doc " + LeanNames.literal(id) + ")";
        }

        private Active select(String owner, TreeSet<String> set) {
            List<String> ids = List.copyOf(set);
            Active cached = prepared.get(ids);
            if (cached != null) return cached;
            List<SourceNode> nodes = sourceList(out, "active", owner, ids.stream().map(LeanNames::literal).toList());
            Active active = new Active(ids, nodes);
            prepareSourceOrder(out, nodes, "active", ids.size());
            for (String id : ids) {
                prepareRecord(id);
                command("reached_member", active.term() + " " + LeanNames.literal(id));
            }
            for (String id : ids) {
                if (eligible.contains(id)) command("call_record_subset", record(id) + " " + active.term());
            }
            for (SourceNode node : nodes) {
                command("reached_part", IR_DOC + " " + node.term("active") + " " + active.term());
            }
            command("reached_index", IR_DOC + " " + active.term());
            prepared.put(ids, active);
            return active;
        }

        private void reads(String owner, String method, Active active, Map<String, Kinds> scans) {
            command("reads", method);
            var origins = new TreeMap<Ir.FieldKey, String>(FIELD_ORDER);
            for (String id : active.ids()) {
                Kinds scan = scans.get(id);
                if (scan != null) for (Ir.FieldKey key : scan.reads) origins.putIfAbsent(key, id);
            }
            if (origins.isEmpty()) {
                command("empty_reads", method);
                return;
            }
            List<SourceNode> nodes = sourceList(out, "read", owner,
                    origins.keySet().stream().map(ActivationSchedule::fieldKey).toList());
            String inventory = nodes.getLast().term("read");
            prepareSourceOrder(out, nodes, "read", origins.size());
            List<String> activeRecords = active.ids().stream().filter(eligible::contains)
                    .map(ActivationSchedule::record).toList();
            for (var origin : origins.entrySet()) {
                Ir.FieldKey key = origin.getKey();
                String term = fieldKey(key);
                command("read_origin", method + " " + LeanNames.literal(origin.getValue()) + " " + term);
                command("read_inventory_key", inventory + " " + term);
                prepareConstant(key);
            }
            for (SourceNode node : nodes) command("read_inventory_part", method + " " + node.term("read"));
            for (String record : activeRecords) command("read_record_coverage", method + " " + record + " " + inventory);
            for (SourceNode node : active.nodes()) {
                command("reached_read_coverage", method + " " + node.term("active") + " " + inventory);
            }
            command("read_inventory", method + " " + inventory);
            command("static_coverage", method);
        }

        private void prepareConstant(Ir.FieldKey key) {
            if (constantQueries.add(key)) command("constant_ordered", constants.getLast() + " " + fieldKey(key));
        }

        void prepareCalleeRecord(String id, Kinds scan) {
            prepareRecord(id);
            prepareRoute(id);
            if (scan != null) scan.reads.stream().sorted(FIELD_ORDER).forEach(this::prepareConstant);
        }

        private void prepareRoute(String id) {
            if (routeRecords.add(id)) command("route_record", "_root_.Ir.doc " + LeanNames.literal(id));
        }

        private static String fieldKey(Ir.FieldKey key) {
            return "(_root_.Sem.FieldKey.mk " + fieldText(key.className()) + " "
                    + fieldText(key.name()) + " " + fieldType(key.type()) + ")";
        }

        private static String fieldText(String text) {
            return LeanNames.literal(text).replace("ſ", "\\u017f").replace("ı", "\\u0131")
                    .replace("İ", "\\u0130").replace("K", "\\u212a");
        }

        private static String fieldType(Ir.Type type) {
            return switch (type) {
                case Ir.Prim primitive -> "." + primitive.name();
                case Ir.ArrayType array -> "(.arr " + fieldType(array.element()) + ")";
                case Ir.ClassType cls -> "(.cls " + fieldText(cls.name()) + ")";
            };
        }

        private void scalarFrame(String method, Active active) {
            String scope = IR_DOC + " " + active.term() + " ";
            if (scalarFrames.add(active)) {
                for (String id : active.ids()) prepareRoute(id);
                for (SourceNode node : active.nodes()) command("route_part", IR_DOC + " " + node.term("active"));
                for (String id : active.ids()) command("scalar_row", scope + LeanNames.literal(id));
                for (SourceNode node : active.nodes()) command("scalar_part", scope + node.term("active"));
            }
            command("scalar_frame", scope + method);
        }

        void method(String id, Map<String, Kinds> scans) {
            String doc = "_root_.Ir.doc ";
            String method = doc + LeanNames.literal(id);
            var ids = new TreeSet<String>(TvEmitter::compareUtf8);
            ids.add(id);
            var pending = new ArrayDeque<>(List.of(id));
            command("activation_root", method);
            while (!pending.isEmpty()) {
                String caller = pending.removeFirst();
                Kinds scan = scans.get(caller);
                if (scan == null) continue;
                for (String target : new TreeSet<>(scan.targets)) {
                    if (!ids.add(target)) continue;
                    String edge = LeanNames.literal(caller) + " " + LeanNames.literal(target);
                    if (edges.computeIfAbsent(caller, ignored -> new HashSet<>()).add(target)) {
                        command("activation_edge", doc + edge);
                    }
                    command("activation_reach", method + " " + edge);
                    pending.addLast(target);
                }
            }
            Active active = select(id, ids);
            for (SourceNode node : active.nodes()) command("activation_included", method + " " + node.term("active"));
            command("activation_complete", method + " " + active.term());
            reads(id, method, active, scans);
            scalarFrame(LeanNames.literal(id), active);
        }
    }

    private static void metadataCommand(StringBuilder out, String command, String table, String source) {
        out.append("achates_tv_").append(command).append(" _root_.Ir.doc ")
                .append(LeanNames.literal(table)).append(' ').append(source).append('\n');
    }

    private static List<String> metadataLeaf(List<String> rows) {
        var parts = new ArrayList<String>();
        parts.add("[]");
        parts.addAll(rows);
        return parts;
    }

    private static void metadataDefinition(StringBuilder out, String name, List<String> parts) {
        out.append("\ndef ").append(name).append(" : ").append(METADATA_TYPE)
                .append(" :=\n  _root_.List.flatten [ ").append(parts.getFirst()).append('\n');
        for (int i = 1; i < parts.size(); i++) out.append("\n  , ").append(parts.get(i)).append('\n');
        out.append("\n  ]\n");
    }

    private static String row(Ir.Lifted m, List<String> written, List<String> assumes) throws EmitException {
        List<String> params = m.ordinaryParams().stream().map(Ir.Param::name).toList();
        var writes = new ArrayList<String>();
        for (String name : written) writes.add(position(params, name));
        var words = new ArrayList<String>();
        for (String w : assumes) words.add(word(params, w));
        return "[(" + LeanNames.literal(m.id()) + ", [" + String.join(", ", writes)
                + "], [" + String.join(", ", words) + "])]";
    }

    private static String position(List<String> params, String name) throws EmitException {
        int i = params.indexOf(name);
        if (i < 0) throw new EmitException("internal: manifest names an unknown ordinary parameter: " + name);
        return Integer.toString(i);
    }

    private static String word(List<String> params, String word) throws EmitException {
        String global = switch (word) {
            case "clinit_ok" -> ".clinitOk";
            case "extracted_constants" -> ".extractedConstants";
            case "closed_world" -> ".closedWorld";
            case "no_stack_overflow" -> ".noStackOverflow";
            case "no_oom" -> ".noOom";
            default -> null;
        };
        if (global != null) return global;
        for (String name : List.of("nonnull", "unshared", "disjoint", "in_range")) {
            String prefix = name + "(";
            if (!word.startsWith(prefix) || !word.endsWith(")")) continue;
            String[] args = word.substring(prefix.length(), word.length() - 1).split(", ", -1);
            if (args.length != (name.equals("disjoint") ? 2 : 1)) break;
            String term = "(." + (name.equals("in_range") ? "inRange" : name);
            for (String arg : args) term += " " + position(params, arg);
            return term + ")";
        }
        throw new EmitException("internal: unknown manifest word in semantics metadata: " + word);
    }

    static String module(Ir.Document doc, Checked checked) throws EmitException {
        try (var resource = TvEmitter.class.getResourceAsStream("/achates/emit/tv-covered.txt")) {
            if (resource == null) throw new IllegalStateException("missing tv-covered.txt");
            return module(doc, checked, new String(resource.readAllBytes(), StandardCharsets.UTF_8));
        } catch (IOException e) {
            throw EmitException.internal("cannot read tv-covered.txt", e);
        }
    }

    /** The table's latest active stage labels every package with a covered theorem.
     * The overload keeps parser/header tests independent of coverage activation. */
    static String module(Ir.Document doc, Checked checked, String data) throws EmitException {
        Set<String> covered = new HashSet<>();
        int stage = 0;
        for (String line : data.lines().toList()) {
            if (line.isBlank() || line.stripLeading().startsWith("#")) continue;
            String[] fields = line.strip().split("\\s+");
            if (fields.length != 2 || !(fields[0].equals("1") || fields[0].equals("2") || fields[0].equals("3") || fields[0].equals("4"))
                    || !covered.add(fields[1])) {
                throw new IllegalStateException("invalid tv-covered.txt entry: " + line);
            }
            stage = Math.max(stage, Integer.parseInt(fields[0]));
        }
        StringBuilder out = new StringBuilder();
        Map<String, Ir.Lifted> methods = new HashMap<>();
        for (Ir.Method m : doc.methods()) if (m instanceof Ir.Lifted l) methods.put(l.id(), l);
        // Design section 9: every lifted callee of a covered method must
        // itself be covered. Start with the locally supported methods, then
        // remove callers of unsupported records. Supported recursive SCCs
        // remain covered; one unsupported member propagates to its callers.
        Map<String, Kinds> scans = new HashMap<>();
        Map<String, List<String>> callers = new HashMap<>();
        Set<String> eligible = new HashSet<>();
        Set<String> aboveValidationBound = new HashSet<>();
        int entryRows = 0;
        int helperRows = 0;
        for (FixpointCheck.Block block : checked.fixpointBlocks().values()) {
            if (!withinValidationBound(block, checked.callable())) {
                for (FixpointCheck.Function member : block.functions()) aboveValidationBound.add(member.method());
            }
        }
        for (Ir.Method m : doc.methods()) {
            if (!(m instanceof Ir.Lifted l) || !proofCallable(checked, l)) continue;
            if (checked.accepted(m.id()).isPresent()) entryRows++;
            if (l.marker().isPresent() && checked.callable().containsKey(l.id())) helperRows++;
            Kinds kinds = new Kinds(doc, checked, methods, l);
            kinds.method();
            if (aboveValidationBound.contains(m.id())) kinds.found.add("call.component");
            scans.put(m.id(), kinds);
            if (covered.containsAll(kinds.found)) eligible.add(m.id());
            for (String target : kinds.targets) {
                if (methods.containsKey(target)) callers.computeIfAbsent(target, ignored -> new ArrayList<>()).add(m.id());
            }
        }
        var pending = new ArrayDeque<String>();
        for (String id : methods.keySet()) if (!eligible.contains(id)) pending.addLast(id);
        while (!pending.isEmpty()) {
            String callee = pending.removeFirst();
            for (String caller : callers.getOrDefault(callee, List.of())) {
                if (eligible.remove(caller)) pending.addLast(caller);
            }
        }
        Set<String> classNames = new HashSet<>();
        Set<String> thrown = new HashSet<>();
        for (String id : eligible) {
            classNames.addAll(scans.get(id).classes);
            thrown.addAll(scans.get(id).thrown);
        }
        Set<String> fieldTargets = classFieldTargets(doc.classes());
        long coveredEntries = eligible.stream().filter(id -> checked.accepted(id).isPresent()).count();
        if (outsideDocumentBounds(doc, coveredEntries, classNames, thrown, fieldTargets)) {
            for (Kinds kinds : scans.values()) kinds.found.add("document.size");
            eligible.clear();
            coveredEntries = 0;
        }
        boolean anyCovered = coveredEntries > 0;
        Set<String> reference = anyCovered ? referenceMethods(doc, scans, callers, eligible) : Set.of();
        List<List<Ir.Method>> components = proofComponents(doc, scans);
        Set<String> helperIds = new TreeSet<>();
        for (String id : eligible) {
            if (checked.accepted(id).isEmpty()) helperIds.add(id);
        }
        if (anyCovered) {
            boolean needsClasses = !doc.classes().isEmpty() || !reference.isEmpty()
                    || !classNames.isEmpty() || !thrown.isEmpty();
            WriterSources writerSources = prepareWriterSources(out, doc, scans, eligible, needsClasses);
            prepareMetadata(out, "entries", entryRows);
            if (helperRows != 0) prepareMetadata(out, "helpers", helperRows);
            ClassSchedule classes = null;
            if (needsClasses) {
                prepareSuperclassIndex(out, writerSources.classes(), doc.classes());
                classes = new ClassSchedule(out, writerSources.classes(), doc.classes());
                prepareWords(out, classes, writerSources, doc.classes());
            }
            var activation = new ActivationSchedule(out, writerSources, doc.methods(), eligible);
            for (String id : new TreeSet<>(eligible)) {
                if (helperIds.contains(id)) continue;
                activation.method(id, scans);
                command(out, "words", "_root_.Ir.doc " + LeanNames.literal(id));
            }
            prepareHelperReads(out, scans, components, helperIds, activation);
            if (classes != null) classes.prepare(classNames, thrown, fieldTargets, !reference.isEmpty());
            prepareBlocks(out, doc, checked, scans, eligible);
            prepareForwardTargets(out, doc, checked, scans, reference, eligible);
            command(out, "source", irReference("methods"));
            command(out, "source", irReference("constants"));
            for (String id : new TreeSet<>(eligible)) {
                checked.accepted(id).ifPresent(entry -> command(out, "scalar_entry",
                        "_root_.Ir.doc " + LeanNames.literal(id) + " _root_." + entry.lean()));
            }
        }
        int pendingTheorems = 0;
        for (Ir.Method m : components.stream().flatMap(List::stream).toList()) {
            Kinds kinds = scans.get(m.id());
            if (!(m instanceof Ir.Lifted l) || kinds == null) continue;
            if (checked.accepted(m.id()).isEmpty()) {
                Checked.Callable helper = checked.callable().get(m.id());
                if (anyCovered && helper != null && helperIds.contains(m.id())) {
                    out.append("\nachates_tv_helper _root_.Ir.doc ").append(LeanNames.literal(m.id()))
                            .append(" _root_.").append(helper.lean()).append('\n');
                }
                continue;
            }
            boolean isCovered = eligible.contains(m.id());
            Manifest.Accepted accepted = checked.accepted(m.id()).orElseThrow();
            if (isCovered && reference.contains(m.id())) {
                String target = IR_DOC + " " + LeanNames.literal(m.id()) + " _root_." + accepted.lean();
                command(out, "reference_direction", target + " _root_.Sem.Tv.Direction.forward");
                command(out, "reference_direction", target + " _root_.Sem.Tv.Direction.backward");
            }
            out.append("\n-- tv-method: ").append(LeanNames.literal(m.id()))
                    .append("\n-- tv-kinds: ").append(String.join(",", kinds.found))
                    .append("\n-- tv-covered: ").append(isCovered ? "yes" : "no").append('\n');
            if (!isCovered) continue;
            anyCovered = true;
            String lean = accepted.lean();
            List<String> written = accepted.writes();
            List<String> assumes = accepted.assumes();
            List<String> params = l.ordinaryParams().stream().map(Ir.Param::name).toList();
            var writes = new java.util.ArrayList<String>();
            for (String name : written) writes.add(position(params, name));
            var words = new java.util.ArrayList<String>();
            for (String w : assumes) words.add(word(params, w));
            out.append("theorem ").append(lean).append(".tv : _root_.Sem.tv _root_.Ir.doc ")
                    .append(LeanNames.literal(m.id())).append(" _root_.").append(lean)
                    .append(" [").append(String.join(", ", writes)).append("] [")
                    .append(String.join(", ", words)).append("] := by\n  achates_tv\n");
            if (coveredEntries > PART_LIMIT && ++pendingTheorems == THEOREMS_PER_BATCH) {
                command(out, "checked", "_root_." + lean + ".tv");
                pendingTheorems = 0;
            }
        }
        return "import AchatesProof\nimport Ir\nimport Funs\n\n"
                + "set_option maxRecDepth " + LeanEmitter.MAX_REC_DEPTH + "\n"
                + "-- Translation validation, stage " + (anyCovered ? stage : 0)
                + " (design m12-t1 sections 7 and 9).\n"
                + "-- Each record has a Lean string method id, sorted construct kinds, and coverage.\n"
                + out;
    }

    private static Set<String> classFieldTargets(List<Ir.ClassRecord> classes) {
        var targets = new TreeSet<String>();
        for (Ir.ClassRecord record : classes) {
            for (Ir.FieldRecord field : record.fields()) {
                if (Ir.Type.of(field.type()).orElse(null) instanceof Ir.ClassType target) {
                    targets.add(target.name());
                }
            }
        }
        return targets;
    }

    /** Count every name that the class schedule can name, including absent records. */
    private static boolean outsideDocumentBounds(Ir.Document doc, long theorems,
                                                 Set<String> classNames, Set<String> thrown,
                                                 Set<String> fieldTargets) {
        if (theorems > DOCUMENT_THEOREM_LIMIT || doc.methods().size() > DOCUMENT_RECORD_LIMIT
                || doc.constants().size() > DOCUMENT_RECORD_LIMIT) return true;
        var names = new HashSet<>(classNames);
        names.addAll(thrown);
        names.addAll(fieldTargets);
        for (Ir.ClassRecord record : doc.classes()) {
            names.add(record.name());
            names.add(record.superName());
            names.addAll(record.permitted());
        }
        return names.size() > DOCUMENT_CLASS_NAME_LIMIT;
    }

    /** C2-T1ze, on the common denominator Q_TV. */
    private static boolean withinValidationBound(FixpointCheck.Block block, Map<String, Checked.Callable> callables) {
        long methodParameters = 0;
        for (FixpointCheck.Function function : block.functions()) {
            long parameters = function.parameters();
            if (parameters > WIDTH_TV || function.resultWidth() > WIDTH_TV) return false;
            Checked.Callable owner = callables.get(function.method());
            if (owner == null) return false;
            if (function.name().equals(owner.lean())) {
                if (parameters > CALL_WIDTH_TV) return false;
                methodParameters += parameters;
                if (methodParameters > CALL_PARAMS_TV) return false;
            }
        }
        BigInteger total = block.j().multiply(BigInteger.valueOf(Q_TV / J_TV))
                .add(block.nodes().multiply(BigInteger.valueOf(Q_TV / N_TV)))
                .add(block.q())
                .add(block.p().multiply(BigInteger.valueOf(Q_TV / P_TV)))
                .add(block.a().multiply(BigInteger.valueOf(Q_TV / A_TV)));
        return total.compareTo(BigInteger.valueOf(Q_TV)) <= 0;
    }

    private static void prepareBlocks(StringBuilder out, Ir.Document doc, Checked checked,
                                      Map<String, Kinds> scans, Set<String> eligible) {
        Set<String> mutualMembers = new HashSet<>();
        for (FixpointCheck.Block block : checked.fixpointBlocks().values()) {
            if (block.functions().stream().noneMatch(f -> eligible.contains(f.method()))) continue;
            out.append('\n');
            String root = block.first();
            // Lean can reorder the members when computing the joint fixed point.
            // Its positional commands supply the same order to all layout readers.
            for (int i = 0; i < block.n(); i++) blockCommand(out, "component_member_at", root, i);
            blockCommand(out, "component_layout_begin", root);
            for (int i = 0; i < block.n(); i++) blockCommand(out, "component_layout_member", root, i);
            blockCommand(out, "component_layout_finish", root, block.n());
            for (int i = 0; i < block.n(); i++) {
                blockCommand(out, "component_dependencies_at", root, i);
                blockCommand(out, "component_step_at", root, i);
            }
            blockCommand(out, "fixed_point", root);
            for (FixpointCheck.Function member : block.functions()) {
                mutualMembers.add(member.name());
                blockCommand(out, "fixed_point_member", member.name());
                blockCommand(out, "fixed_point_equation", member.name());
            }
            for (FixpointCheck.Function member : block.functions()) {
                blockCommand(out, "packed_step", member.name());
            }
            prepareHelperOrders(out, block, checked, scans);
        }
        for (Ir.Method method : doc.methods()) {
            if (!eligible.contains(method.id())) continue;
            Kinds kinds = scans.get(method.id());
            if (kinds.loops.isEmpty() && !kinds.targets.contains(method.id())) continue;
            String lean = checked.callable().get(method.id()).lean();
            if (kinds.targets.contains(method.id()) && !mutualMembers.contains(lean)) {
                prepareSingleton(out, lean, "method");
            }
            for (int id : kinds.loops) {
                String loop = lean + ".loop" + id;
                if (!mutualMembers.contains(loop)) prepareSingleton(out, loop, "loop");
            }
        }
    }

    /** Identify roots by their IR roles, including methods named like lifted helpers. */
    private static void prepareHelperOrders(StringBuilder out, FixpointCheck.Block block, Checked checked,
                                            Map<String, Kinds> scans) {
        List<String> methods = new ArrayList<>();
        List<String> loops = new ArrayList<>();
        for (FixpointCheck.Function member : block.functions()) {
            String lean = checked.callable().get(member.method()).lean();
            if (member.name().equals(lean)) {
                methods.add(lean);
            } else if (scans.get(member.method()).loops.stream().anyMatch(id -> member.name().equals(lean + ".loop" + id))) {
                loops.add(member.name());
            }
        }
        for (String name : methods) blockCommandPrefix(out, "helper_scope", name).append(" \"excluded\"\n");
        for (String name : loops) blockCommandPrefix(out, "helper_scope", name).append(" \"excluded\"\n");
        for (String name : methods) {
            if (methods.size() == block.n()) {
                // Every edge ends at another method root.
                blockCommandPrefix(out, "helper_order_begin", name).append(" \"method\"\n");
                blockCommandPrefix(out, "helper_order_step", name).append(" \"method\" 0\n");
                blockCommandPrefix(out, "helper_order_step", name).append(" \"method\" 1\n");
                blockCommandPrefix(out, "helper_order_finish", name).append(" \"method\" 2\n");
            } else {
                blockCommandPrefix(out, "helper_order_reached", name).append(" \"method\"\n");
            }
        }
        for (String name : loops) {
            blockCommandPrefix(out, "helper_order_reached", name).append(" \"loop\"\n");
            if (methods.isEmpty()) blockCommandPrefix(out, "helper_order_reached", name).append(" \"all\"\n");
        }
    }

    private static StringBuilder blockCommandPrefix(StringBuilder out, String command, String name) {
        return out.append("achates_tv_").append(command).append(' ').append(IR_DOC).append(" _root_.").append(name);
    }

    private static void blockCommand(StringBuilder out, String command, String name) {
        blockCommandPrefix(out, command, name).append('\n');
    }

    private static void blockCommand(StringBuilder out, String command, String name, long position) {
        blockCommandPrefix(out, command, name).append(' ').append(position).append('\n');
    }

    private static void prepareSingleton(StringBuilder out, String name, String kind) {
        blockCommandPrefix(out, "singleton_component", name).append(' ').append(LeanNames.literal(kind)).append('\n');
        out.append("achates_tv_fixed_point_equation ").append(IR_DOC).append(" ? _root_.").append(name).append('\n');
        blockCommand(out, "singleton_step", name);
    }

    private static Set<String> referenceMethods(Ir.Document doc, Map<String, Kinds> scans,
                                                Map<String, List<String>> callers, Set<String> eligible) {
        Set<String> records = new HashSet<>();
        for (Ir.Method record : doc.methods()) records.add(record.id());
        Set<String> reference = new HashSet<>();
        var pending = new ArrayDeque<String>();
        for (String id : eligible) {
            if (scans.get(id).needsHeapHere(records)) {
                reference.add(id);
                pending.addLast(id);
            }
        }
        while (!pending.isEmpty()) {
            for (String caller : callers.getOrDefault(pending.removeFirst(), List.of())) {
                if (eligible.contains(caller) && reference.add(caller)) pending.addLast(caller);
            }
        }
        return reference;
    }

    /** A scalar induction can include nonrecursive reached callees. A reference
     * induction uses the recursive methods of the current block. */
    private static void prepareForwardTargets(StringBuilder out, Ir.Document doc, Checked checked,
                                              Map<String, Kinds> scans, Set<String> reference,
                                              Set<String> eligible) {
        Set<String> recursive = new HashSet<>();
        for (String id : eligible) {
            if (scans.get(id).found.contains("call.recursive")) recursive.add(id);
        }
        if (recursive.isEmpty()) return;
        var pending = new ArrayDeque<String>();
        Set<String> scalar = new HashSet<>();
        for (String id : recursive) {
            if (!reference.contains(id)) pending.addLast(id);
        }
        while (!pending.isEmpty()) {
            String id = pending.removeFirst();
            if (!scalar.add(id)) continue;
            for (String target : scans.get(id).targets) {
                if (eligible.contains(target)) pending.addLast(target);
            }
        }
        out.append('\n');
        for (int i = 0; i < doc.methods().size(); i++) {
            String id = doc.methods().get(i).id();
            String route;
            if (scalar.contains(id)) route = "scalar";
            else if (recursive.contains(id) && reference.contains(id)) route = "reference";
            else continue;
            out.append("achates_tv_forward_target ").append(IR_DOC).append(' ').append(irReference("#method" + i))
                    .append(" _root_.").append(checked.callable().get(id).lean()).append(' ')
                    .append(LeanNames.literal(route)).append('\n');
        }
    }

    /** Marker helpers have checked callable contracts but no public manifest entry (IR 2.3/L40). */
    private static boolean proofCallable(Checked checked, Ir.Lifted method) {
        return checked.accepted(method.id()).isPresent()
                || method.marker().isPresent() && checked.callable().containsKey(method.id());
    }

    private static void prepareHelperReads(StringBuilder out, Map<String, Kinds> scans,
                                           List<List<Ir.Method>> components, Set<String> helpers,
                                           ActivationSchedule activation) {
        var reached = new TreeSet<String>(TvEmitter::compareUtf8);
        var pending = new ArrayDeque<>(helpers);
        while (!pending.isEmpty()) {
            String id = pending.removeFirst();
            if (!reached.add(id)) continue;
            Kinds scan = scans.get(id);
            if (scan != null) pending.addAll(scan.targets);
        }
        for (String id : reached) activation.prepareCalleeRecord(id, scans.get(id));
        for (String id : reached) {
            if (!scans.containsKey(id)) prepareCalleeReadScope(out, List.of(id));
        }
        for (List<Ir.Method> component : components) {
            if (!reached.contains(component.getFirst().id())) continue;
            List<String> members = component.stream().map(Ir.Method::id).sorted(TvEmitter::compareUtf8).toList();
            prepareCalleeReadScope(out, members);
        }
        for (String id : helpers) command(out, "callee_read_entry", IR_DOC + " " + LeanNames.literal(id));
    }

    private static void prepareCalleeReadScope(StringBuilder out, List<String> members) {
        // A method id starts with a nonempty class name, so it cannot start with '#'.
        List<SourceNode> parts = sourceList(out, "active", "#callee:" + members.getFirst(),
                members.stream().map(LeanNames::literal).toList());
        prepareSourceOrder(out, parts, "active", members.size());
        command(out, "callee_read_scope", IR_DOC + " " + parts.getLast().term("active"));
    }

    /** Callees before callers, preserving document order within recursive components.
     * Use the scan's existing edges; no method body is walked again here. */
    private static List<List<Ir.Method>> proofComponents(Ir.Document doc, Map<String, Kinds> scans) {
        List<Ir.Method> all = doc.methods().stream().filter(m -> scans.containsKey(m.id())).toList();
        Map<String, Integer> positions = new HashMap<>();
        for (int i = 0; i < all.size(); i++) positions.put(all.get(i).id(), i);
        List<List<Integer>> successors = new ArrayList<>();
        for (Ir.Method m : all) {
            successors.add(scans.get(m.id()).targets.stream().filter(positions::containsKey)
                    .map(positions::get).toList());
        }
        int[] index = new int[all.size()], low = new int[all.size()];
        java.util.Arrays.fill(index, -1);
        boolean[] onStack = new boolean[all.size()];
        ArrayDeque<Integer> stack = new ArrayDeque<>();
        List<List<Ir.Method>> ordered = new ArrayList<>();
        int counter = 0;
        for (int root = 0; root < all.size(); root++) {
            if (index[root] != -1) continue;
            ArrayDeque<int[]> work = new ArrayDeque<>();
            work.push(new int[] {root, 0});
            index[root] = low[root] = counter++;
            stack.push(root);
            onStack[root] = true;
            while (!work.isEmpty()) {
                int[] top = work.peek();
                int v = top[0];
                List<Integer> edges = successors.get(v);
                if (top[1] < edges.size()) {
                    int w = edges.get(top[1]++);
                    if (index[w] == -1) {
                        index[w] = low[w] = counter++;
                        stack.push(w);
                        onStack[w] = true;
                        work.push(new int[] {w, 0});
                    } else if (onStack[w]) {
                        low[v] = Math.min(low[v], index[w]);
                    }
                } else {
                    work.pop();
                    if (low[v] == index[v]) {
                        List<Integer> members = new ArrayList<>();
                        int w;
                        do {
                            w = stack.pop();
                            onStack[w] = false;
                            members.add(w);
                        } while (w != v);
                        members.sort(Integer::compareTo);
                        ordered.add(members.stream().map(all::get).toList());
                    }
                    if (!work.isEmpty()) {
                        int parent = work.peek()[0];
                        low[parent] = Math.min(low[parent], low[v]);
                    }
                }
            }
        }
        return ordered;
    }

    private static final class Kinds {
        final Set<String> found = new TreeSet<>();
        final Set<String> classes = new HashSet<>();
        final Set<String> thrown = new HashSet<>();
        final Set<String> targets = new HashSet<>();
        final Set<Ir.FieldKey> reads = new HashSet<>();
        final Set<Integer> loops = new TreeSet<>();
        boolean collectingCalls;
        boolean arrayRead;
        final Ir.Document doc;
        final Checked checked;
        final Map<String, Ir.Lifted> methods;
        final Ir.Lifted method;
        final Map<String, Ir.Type> locals = new HashMap<>();

        Kinds(Ir.Document doc, Checked checked, Map<String, Ir.Lifted> methods, Ir.Lifted method) {
            this.doc = doc;
            this.checked = checked;
            this.methods = methods;
            this.method = method;
        }

        void method() {
            for (Ir.Param p : method.params()) {
                if (p.marker()) { found.add("call.marker"); continue; }
                locals.put(p.name(), p.type());
                ty(p.type()); flags(p.nullable(), p.unsigned());
            }
            method.locals().forEach(l -> { locals.put(l.name(), l.type()); ty(l.type()); });
            ty(method.ret().type()); flags(method.ret().nullable(), method.ret().unsigned());
            if (method.id().contains("#<init>(")) found.add("constructor");
            checked.accepted(method.id()).ifPresent(a -> { if (!a.writes().isEmpty()) found.add("written-parameter"); });
            if (method.marker().isPresent()) {
                Checked.Callable helper = checked.callable().get(method.id());
                if (helper != null && !helper.writes().isEmpty()) found.add("written-parameter");
            }
            body(method.code(), StmtAddr.list(-1));
            method.outlines().forEach(o -> body(o.body(), StmtAddr.list(o.id())));
        }

        void flags(boolean nullable, boolean unsigned) {
            if (nullable) found.add("flag.nullable");
            if (unsigned) found.add("flag.unsigned");
        }

        boolean needsHeapHere(Set<String> records) {
            if (found.contains("constructor") || found.contains("cond.nullcmp") || found.contains("place.static")
                    || method.ret().type().isReference()
                    || method.ordinaryParams().stream().anyMatch(p -> p.type().isReference())
                    || method.locals().stream().anyMatch(p -> p.type().isReference())) return true;
            for (String target : targets) {
                if (records.contains(target)) continue;
                JdkModels.Row row = JdkModels.lookup(target);
                if (row != null && !row.ret().isReference() && row.params().stream().noneMatch(Ir.Type::isReference)) {
                    return true;
                }
            }
            return false;
        }

        void ty(Ir.Type t) {
            switch (t) {
                case Ir.Prim p -> found.add("type." + p.name());
                case Ir.ArrayType a -> { found.add("type.arr"); ty(a.element()); }
                case Ir.ClassType c -> {
                    found.add("type.cls");
                    if (!classes.add(c.name())) return;
                    doc.classNamed(c.name()).ifPresent(r -> {
                        if (r.isSealed()) { found.add("sealed"); r.permitted().forEach(n -> ty(new Ir.ClassType(n))); }
                        r.fields().forEach(f -> { flags(f.nullable(), f.unsigned()); Ir.Type.of(f.type()).ifPresent(this::ty); });
                    });
                }
            }
        }

        void place(Ir.Place p) {
            switch (p) {
                case Ir.LocalPlace l -> found.add("place.local");
                case Ir.ElemPlace e -> { found.add("place.elem"); place(e.array()); expr(e.index()); }
                case Ir.FieldPlace f -> { found.add("place.field"); place(f.base()); ty(new Ir.ClassType(f.className())); }
                case Ir.StaticPlace s -> {
                    found.add("place.static");
                    reads.add(s.key());
                    ty(s.key().type());
                    arrayRead |= s.key().type().isArray();
                }
            }
        }

        void expr(Ir.Expr e) {
            switch (e) {
                case Ir.Const c -> { found.add("expr.const"); ty(c.type()); }
                case Ir.Load l -> { found.add("expr.load"); place(l.place()); }
                case Ir.Unop u -> { found.add("expr.unop"); found.add("op." + u.op().name()); expr(u.arg()); }
                case Ir.Binop b -> { found.add("expr.binop"); found.add("op." + b.op().name()); expr(b.left()); expr(b.right()); }
                case Ir.Conv c -> { found.add("expr.conv"); found.add("op." + c.op().name()); expr(c.arg()); }
                case Ir.Alen a -> { found.add("expr.alen"); place(a.array()); }
                case Ir.New n -> {
                    found.add("expr.new");
                    ty(new Ir.ClassType(n.className()));
                }
                case Ir.NewArray n -> { found.add("expr.newarray"); ty(n.type()); expr(n.length()); }
                case Ir.MultiNewArray n -> { found.add("expr.multianewarray"); ty(n.type()); n.lengths().forEach(this::expr); }
                case Ir.Test t -> { found.add("expr.test"); ty(new Ir.ClassType(t.className())); expr(t.arg()); }
            }
        }

        void cond(Ir.Cond c) {
            switch (c) {
                case Ir.Cmp x -> { found.add("cond.cmp"); found.add("op." + x.op().name()); expr(x.left()); expr(x.right()); }
                case Ir.NullCmp x -> { found.add("cond.nullcmp"); found.add("op." + x.op().name()); expr(x.arg()); }
            }
        }

        void body(List<Ir.Code> code, StmtAddr list) {
            for (int i = 0; i < code.size(); i++) {
                Ir.Code s = code.get(i);
                StmtAddr addr = list.at(i);
                switch (s) {
                    case Ir.Assign a -> { found.add("stmt.assign"); if (a.narrow()) found.add("narrow"); expr(a.value()); }
                    case Ir.AssignCall a -> { found.add("stmt.assign"); call(a.call(), addr); }
                    case Ir.Store x -> { found.add("stmt.store"); place(x.place()); expr(x.value()); }
                    case Ir.CheckDivisor x -> { found.add("stmt.check.divisor"); expr(x.divisor()); }
                    case Ir.CheckNonNull x -> { found.add("stmt.check.nonnull"); place(x.place()); }
                    case Ir.CheckIndex x -> { found.add("stmt.check.index"); place(x.array()); expr(x.index()); }
                    case Ir.CheckNewSize x -> { found.add("stmt.check.newsize"); expr(x.length()); }
                    case Ir.Return x -> { found.add("stmt.return"); expr(x.value()); }
                    case Ir.ReturnVoid x -> found.add("stmt.return");
                    case Ir.Throw x -> { found.add("stmt.throw"); thrown.add(x.className()); }
                    case Ir.CallStmt x -> { found.add("stmt.call"); call(x.call(), addr); }
                    case Ir.If x -> { found.add("stmt.if"); cond(x.cond()); body(x.then(), addr.in(0)); body(x.els(), addr.in(1)); }
                    case Ir.Switch x -> {
                        found.add("stmt.switch"); expr(x.selector());
                        for (int k = 0; k < x.cases().size(); k++) body(x.cases().get(k).body(), addr.in(k));
                        body(x.dflt(), addr.in(x.cases().size()));
                    }
                    case Ir.Loop x -> { found.add("stmt.loop"); loops.add(x.id()); body(x.body(), addr.in(0)); }
                    case Ir.Block x -> { found.add("stmt.block"); body(x.body(), addr.in(0)); }
                    case Ir.Break x -> found.add("stmt.break");
                    case Ir.Continue x -> found.add("stmt.continue");
                    case Ir.Outlined x -> found.add("stmt.outlined");
                }
            }
        }

        void call(Ir.Call call, StmtAddr addr) {
            call.args().forEach(this::expr);
            targets.add(call.target());
            if (collectingCalls) return;
            Ir.Lifted callee = methods.get(call.target());
            found.add("call." + (JdkModels.lookup(call.target()) != null ? "jdk"
                    : call.dispatch().map(Enum::name).orElse("static")));
            if (callee == null) {
                // Stage 2 covers lifted methods of this document. An unlifted
                // target must stay a separate kind even if a checker errs.
                if (JdkModels.lookup(call.target()) == null) found.add("call.external");
                return;
            }
            if (callee.marker().isPresent()) found.add("call.marker");
            if (reaches(callee.id(), method.id(), new HashSet<>())) found.add("call.recursive");
            // Section 9's unsupported overlap shapes. Missing hints are conservative, even in dead code.
            var resolution = checked.resolutions().get(method.id());
            var facts = resolution == null ? null : resolution.at(addr).orElse(null);
            Set<Root> roots = new HashSet<>();
            int slots = 0;
            for (Ir.Expr arg : call.args()) {
                if (!(arg instanceof Ir.Load load) || !(load.place() instanceof Ir.LocalPlace l)) continue;
                Ir.Type type = locals.get(l.name());
                if (type == null || !type.isReference()) continue;
                if (type instanceof Ir.ClassType c && checked.classes().get(c.name()) == Checked.ClassKind.VALUE) continue;
                Bound bound = facts == null ? null : facts.uses().get(l.name());
                if (bound instanceof Bound.Null) continue; // the empty footprint needs no root
                Root root = bound instanceof Bound.Ref r ? r.path().root() : bound instanceof Bound.Maybe r ? r.path().root() : null;
                if (root == null || !roots.add(root)) { found.add("call.overlap"); continue; }
                if (root.frozen()) {
                    slots++;
                    if (!(type instanceof Ir.ArrayType a && a.element() instanceof Ir.Prim)) found.add("call.overlap");
                    if (readsArraySlot(callee.id(), new HashSet<>())) found.add("call.overlap");
                }
            }
            if (slots > 1) found.add("call.overlap");
        }

        boolean readsArraySlot(String id, Set<String> seen) {
            if (!seen.add(id) || !methods.containsKey(id)) return false;
            Kinds scan = new Kinds(doc, checked, methods, methods.get(id));
            scan.collectingCalls = true;
            scan.method();
            if (scan.arrayRead) return true;
            for (String target : scan.targets) if (readsArraySlot(target, seen)) return true;
            return false;
        }

        boolean reaches(String id, String target, Set<String> seen) {
            if (id.equals(target)) return true;
            if (!seen.add(id) || !methods.containsKey(id)) return false;
            Kinds scan = new Kinds(doc, checked, methods, methods.get(id));
            scan.collectingCalls = true;
            scan.method();
            for (String next : scan.targets) if (reaches(next, target, seen)) return true;
            return false;
        }
    }
}
