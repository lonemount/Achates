package review;

import static review.Probes.*;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Hand-written documents of M5's constants (docs/ir-spec.md 2.7, 3.1, 9 and 9a) with the verdict that the text gives them, in the
 * M3-R2 set's vocabulary (Probes: valid / rule / only / refused), run by that set's Review.probe: the validator, then, for a valid one,
 * the reader, the writer against Canon2 (which the M5-T1b reviewer step taught the constants member, its records and the static place)
 * and the round trip. Every verdict is read from the text, never from the validator. A name that starts with "FINDING" is a finding of
 * the review (docs/reviews/M5-T1b.md): its line is "FAIL FINDING" until the product follows the text.
 */
public final class Probes5 {
    private Probes5() {}

    static final List<Probe> ALL = new ArrayList<>();

    // ---- vocabulary ----

    static String splace(String cls, String name, String type) {
        return "{\"k\":\"static\",\"class\":\"" + cls + "\",\"name\":\"" + name + "\",\"type\":\"" + type + "\"}";
    }

    static String sload(String cls, String name, String type) {
        return "{\"k\":\"load\",\"place\":" + splace(cls, name, type) + "}";
    }

    static String scalarK(String cls, String name, String type, String value) {
        return "{\"class\":\"" + cls + "\",\"name\":\"" + name + "\",\"type\":\"" + type + "\",\"value\":\"" + value + "\"}";
    }

    static String arrK(String cls, String name, String type, int root, String... nodes) {
        return "{\"class\":\"" + cls + "\",\"name\":\"" + name + "\",\"type\":\"" + type + "\",\"root\":" + root + ",\"arrays\":[" + String.join(",", nodes) + "]}";
    }

    /** A node; each element is a JSON token as written (a scalar string with its quotes, or an id). */
    static String node(int id, String type, String... elements) {
        return "{\"id\":" + id + ",\"type\":\"" + type + "\",\"elements\":[" + String.join(",", elements) + "]}";
    }

    static String q(String v) {
        return "\"" + v + "\"";
    }

    static String docK(String constants, String... methods) {
        return "{\"schema\":\"achates-ir/0.1\",\"methods\":[" + String.join(",", methods) + "]" + (constants == null ? "" : ",\"constants\":[" + constants + "]") + "}";
    }

    static String docCK(String classes, String constants, String... methods) {
        return "{\"schema\":\"achates-ir/0.1\",\"methods\":[" + String.join(",", methods) + "],\"classes\":[" + classes + "],\"constants\":[" + constants + "]}";
    }

    /** {@code p.R#<name>()I}: reads the scalar static into x (the access type I or J) and returns 0. */
    static String readScalar(String mname, String cls, String name, String type) {
        String access = type.equals("J") ? "J" : "I";
        return lifted("p.R#" + mname + "()I", "", "I", local("x", access), assign("x", sload(cls, name, type)) + "," + RET_0, null);
    }

    /** {@code p.R#<name>()I}: reads the array static into t and returns its length. */
    static String readArray(String mname, String cls, String name, String type) {
        return lifted("p.R#" + mname + "()I", "", "I", local("t", type) + "," + local("r", "I"),
                assign("t", sload(cls, name, type)) + "," + chkNN("t") + "," + assign("r", alen("t")) + "," + ret(load("r")), null);
    }

    static final String T_ROWS = arrK("p.T", "R", "[[I", 2, node(0, "[I", q("1"), q("-2")), node(1, "[I"), node(2, "[[I", "0", "1"));

    static {
        records();
        places();
        names();
        findings();
        round2();
    }

    // ---- 2.7 and V-CST-1 to V-CST-4 ----

    static void records() {
        // the two records of 2.7's example, each read by a method
        valid("2.7's two example records, each read by one method",
                docK(scalarK("p.Tables", "N", "J", "-7") + "," + arrK("p.Tables", "T", "[[I", 2, node(0, "[I", q("1"), q("2")), node(1, "[I"), node(2, "[[I", "0", "1")),
                        readScalar("a", "p.Tables", "N", "J"), readArray("b", "p.Tables", "T", "[[I")));
        // the ranges of 2.7, at both ends, as scalars and as leaves
        String[][] ranges = {{"Z", "0", "1"}, {"B", "-128", "127"}, {"S", "-32768", "32767"}, {"C", "0", "65535"}, {"I", "-2147483648", "2147483647"},
                {"J", "-9223372036854775808", "9223372036854775807"}};
        String[][] past = {{"Z", "-1", "2"}, {"B", "-129", "128"}, {"S", "-32769", "32768"}, {"C", "-1", "65536"}, {"I", "-2147483649", "2147483648"},
                {"J", "-9223372036854775809", "9223372036854775808"}};
        for (int i = 0; i < ranges.length; i++) {
            String t = ranges[i][0];
            valid("a scalar " + t + " at both ends of its range", docK(scalarK("p.T", "lo", t, ranges[i][1]) + "," + scalarK("p.T", "up", t, ranges[i][2]),
                    readScalar("a", "p.T", "lo", t), readScalar("b", "p.T", "up", t)));
            valid("an array [" + t + " with both ends of its range", docK(arrK("p.T", "A", "[" + t, 0, node(0, "[" + t, q(ranges[i][1]), q(ranges[i][2]))), readArray("a", "p.T", "A", "[" + t)));
            rule("a scalar " + t + " below its range", "V-CST-2", docK(scalarK("p.T", "lo", t, past[i][1]), readScalar("a", "p.T", "lo", t)));
            rule("a scalar " + t + " above its range", "V-CST-2", docK(scalarK("p.T", "up", t, past[i][2]), readScalar("a", "p.T", "up", t)));
            rule("a leaf of [" + t + " above its range", "V-CST-2", docK(arrK("p.T", "A", "[" + t, 0, node(0, "[" + t, q(ranges[i][1]), q(past[i][2]))), readArray("a", "p.T", "A", "[" + t)));
        }
        rule("a leaf of [[S below its range, in a row", "V-CST-2",
                docK(arrK("p.T", "A", "[[S", 1, node(0, "[S", q("-32769")), node(1, "[[S", "0")), readArray("a", "p.T", "A", "[[S")));
        for (String v : List.of("-0", "01", "+1", "1e2", "0x10", " 1", "1 ", "")) {
            rule("a scalar value \"" + v + "\" that is not 3.2's canonical decimal", "V-CST-2", docK(scalarK("p.T", "N", "I", v), readScalar("a", "p.T", "N", "I")));
        }
        rule("a leaf \"null\" of an [I (no null anywhere)", "V-CST-2", docK(arrK("p.T", "A", "[I", 0, node(0, "[I", q("null"))), readArray("a", "p.T", "A", "[I")));
        // wrong JSON kinds: V-SYN-2 by 9a's first sentence; 9a's V-CST-2 row also lists "a JSON number instead of a string" (note N1 of the review)
        refused("a scalar value written as a JSON number", docK("{\"class\":\"p.T\",\"name\":\"N\",\"type\":\"I\",\"value\":5}", readScalar("a", "p.T", "N", "I")));
        rule("a JSON null leaf", "V-SYN-2", docK(arrK("p.T", "A", "[I", 0, node(0, "[I", "null")), readArray("a", "p.T", "A", "[I")));
        rule("an id where a scalar leaf stands", "V-SYN-2", docK(arrK("p.T", "A", "[I", 0, node(0, "[I", "0")), readArray("a", "p.T", "A", "[I")));
        rule("a scalar string where a child id stands", "V-SYN-2", docK(arrK("p.T", "R", "[[I", 1, node(0, "[I"), node(1, "[[I", q("0"))), readArray("a", "p.T", "R", "[[I")));
        rule("an object leaf", "V-SYN-2", docK(arrK("p.T", "A", "[I", 0, node(0, "[I", "{}")), readArray("a", "p.T", "A", "[I")));
        rule("a scalar record with root and arrays too", "V-SYN-2", docK("{\"class\":\"p.T\",\"name\":\"N\",\"type\":\"I\",\"value\":\"1\",\"root\":0,\"arrays\":[]}", readScalar("a", "p.T", "N", "I")));
        rule("an array record with a value member", "V-SYN-2", docK("{\"class\":\"p.T\",\"name\":\"A\",\"type\":\"[I\",\"value\":\"1\",\"root\":0,\"arrays\":[" + node(0, "[I") + "]}", readArray("a", "p.T", "A", "[I")));
        rule("an array record without its root", "V-SYN-2", docK("{\"class\":\"p.T\",\"name\":\"A\",\"type\":\"[I\",\"arrays\":[" + node(0, "[I") + "]}", readArray("a", "p.T", "A", "[I")));
        rule("a node with a member too many", "V-SYN-2", docK(arrK("p.T", "A", "[I", 0, "{\"id\":0,\"type\":\"[I\",\"elements\":[],\"length\":0}"), readArray("a", "p.T", "A", "[I")));
        rule("a constants member that is an object", "V-SYN-2", "{\"schema\":\"achates-ir/0.1\",\"methods\":[" + readScalar("a", "p.T", "N", "I") + "],\"constants\":{}}");
        // the types of 2.7
        for (String t : List.of("F", "D", "V", "Ljava/lang/String;", "[Ljava/lang/String;", "[F", "[[D", "[V", "[".repeat(256) + "I", "Q", "")) {
            rule("a constant of type \"" + (t.length() > 20 ? "[ x 256 I" : t) + "\"", "V-TYP-1", docK(scalarK("p.T", "N", t, "0"), readScalar("a", "p.T", "N", "I")));
        }
        rule("a node whose type is no array type", "V-TYP-1", docK(arrK("p.T", "A", "[I", 0, node(0, "I")), readArray("a", "p.T", "A", "[I")));
        rule("a node whose type is an array of a class", "V-TYP-1", docK(arrK("p.T", "A", "[I", 1, node(0, "[Lp/T;", q("1")), node(1, "[I")), readArray("a", "p.T", "A", "[I")));
        // V-CST-3: postorder, root last, children earlier and of the exact component type, every node once
        valid("2.7's flat [[I with an empty row", docK(T_ROWS, readArray("a", "p.T", "R", "[[I")));
        valid("an empty [I (one node, no element)", docK(arrK("p.T", "A", "[I", 0, node(0, "[I")), readArray("a", "p.T", "A", "[I")));
        valid("an empty [[I (no row)", docK(arrK("p.T", "A", "[[I", 0, node(0, "[[I")), readArray("a", "p.T", "A", "[[I")));
        valid("three levels in postorder, index order: [[[I {{{1},{2}},{{3}}}", docK(arrK("p.T", "A", "[[[I", 5,
                node(0, "[I", q("1")), node(1, "[I", q("2")), node(2, "[[I", "0", "1"), node(3, "[I", q("3")), node(4, "[[I", "3"), node(5, "[[[I", "2", "4")),
                readArray("a", "p.T", "A", "[[[I")));
        rule("three levels with the first subtree's ids after the second's (preorder of siblings reversed)", "V-CST-3", docK(arrK("p.T", "A", "[[[I", 5,
                node(0, "[I", q("3")), node(1, "[[I", "0"), node(2, "[I", q("1")), node(3, "[I", q("2")), node(4, "[[I", "2", "3"), node(5, "[[[I", "4", "1")),
                readArray("a", "p.T", "A", "[[[I")));
        rule("children listed in another order than their ids", "V-CST-3", docK(T_ROWS.replace("\"elements\":[0,1]", "\"elements\":[1,0]"), readArray("a", "p.T", "R", "[[I")));
        rule("2.7's root changed to 0", "V-CST-3", docK(T_ROWS.replace("\"root\":2", "\"root\":0"), readArray("a", "p.T", "R", "[[I")));
        rule("2.7's root elements changed to [0,0] (a shared row)", "V-CST-3", docK(T_ROWS.replace("[0,1]", "[0,0]"), readArray("a", "p.T", "R", "[[I")));
        rule("an unreachable node inserted before the root", "V-CST-3", docK(arrK("p.T", "R", "[[I", 3, node(0, "[I", q("1"), q("-2")), node(1, "[I"), node(2, "[I", q("9")), node(3, "[[I", "0", "1")),
                readArray("a", "p.T", "R", "[[I")));
        rule("a child of type [J in a [[I", "V-CST-3", docK(T_ROWS.replace("{\"id\":1,\"type\":\"[I\"", "{\"id\":1,\"type\":\"[J\""), readArray("a", "p.T", "R", "[[I")));
        rule("a child that names itself", "V-CST-3", docK(arrK("p.T", "R", "[[I", 0, node(0, "[[I", "0")), readArray("a", "p.T", "R", "[[I")));
        rule("a child that names a later node", "V-CST-3", docK(arrK("p.T", "R", "[[I", 1, node(0, "[[I", "1"), node(1, "[[I")), readArray("a", "p.T", "R", "[[I")));
        rule("a child id past 2^63", "V-CST-3", docK(T_ROWS.replace("[0,1]", "[0,99999999999999999999999]"), readArray("a", "p.T", "R", "[[I")));
        refused("a negative child id", docK(T_ROWS.replace("[0,1]", "[0,-1]"), readArray("a", "p.T", "R", "[[I")));
        refused("a negative root", docK(T_ROWS.replace("\"root\":2", "\"root\":-1"), readArray("a", "p.T", "R", "[[I")));
        rule("ids that skip one", "V-CST-3", docK(arrK("p.T", "R", "[[I", 3, node(0, "[I"), node(1, "[I"), node(3, "[[I", "0", "1")), readArray("a", "p.T", "R", "[[I")));
        refused("an empty arrays member (2.7: non-empty)", docK(arrK("p.T", "A", "[I", 0), readArray("a", "p.T", "A", "[I")));
        rule("a root node whose type is not the field's", "V-CST-3", docK(arrK("p.T", "A", "[I", 0, node(0, "[J")), readArray("a", "p.T", "A", "[I")));
        rule("one row shared by two parents (a DAG: every child earlier, of its type)", "V-CST-3", docK(arrK("p.T", "A", "[[[I", 3,
                node(0, "[I", q("1")), node(1, "[[I", "0"), node(2, "[[I", "0"), node(3, "[[[I", "1", "2")), readArray("a", "p.T", "A", "[[[I")));
        // the 255 dimensions of section 1, flat (the nesting does not grow with the dimensions)
        StringBuilder ns = new StringBuilder();
        for (int i = 0; i < 255; i++) {
            ns.append(i == 0 ? "" : ",").append(node(i, "[".repeat(i + 1) + "I", i == 0 ? q("7") : Integer.toString(i - 1)));
        }
        String deep = "[".repeat(255) + "I";
        valid("a 255-dimensional constant, 255 nodes deep", docK(arrK("p.T", "D", deep, 254, ns.toString()), readArray("a", "p.T", "D", deep)));
        // V-CST-4: at most 1024 elements for each declaring class, rows and leaves counted
        String k512 = String.join(",", java.util.Collections.nCopies(512, q("0")));
        String k511 = String.join(",", java.util.Collections.nCopies(511, q("0")));
        valid("two fields of one class with 512 elements each (1024)", docK(arrK("p.T", "A", "[I", 0, node(0, "[I", k512)) + "," + arrK("p.T", "B", "[I", 0, node(0, "[I", k512)),
                readArray("a", "p.T", "A", "[I"), readArray("b", "p.T", "B", "[I")));
        rule("two fields of one class with 512 and 513 elements", "V-CST-4", docK(arrK("p.T", "A", "[I", 0, node(0, "[I", k512)) + "," + arrK("p.T", "B", "[I", 0, node(0, "[I", k512 + "," + q("0"))),
                readArray("a", "p.T", "A", "[I"), readArray("b", "p.T", "B", "[I")));
        rule("1023 leaves in two rows and the two rows (the rows count too: 1025)", "V-CST-4", docK(arrK("p.T", "A", "[[I", 2, node(0, "[I", k511), node(1, "[I", k512), node(2, "[[I", "0", "1")),
                readArray("a", "p.T", "A", "[[I")));
        valid("1022 leaves and two rows in one field (1024)", docK(arrK("p.T", "A", "[[I", 2, node(0, "[I", k511), node(1, "[I", k511), node(2, "[[I", "0", "1")), readArray("a", "p.T", "A", "[[I")));
        valid("1024 elements in each of two classes", docK(arrK("p.T", "A", "[I", 0, node(0, "[I", k512 + "," + k512)) + "," + arrK("p.U", "A", "[I", 0, node(0, "[I", k512 + "," + k512)),
                readArray("a", "p.T", "A", "[I"), readArray("b", "p.U", "A", "[I")));
        rule("1024 elements in a class and one more in a field of the same class read by another method", "V-CST-4", docK(arrK("p.T", "A", "[I", 0, node(0, "[I", k512 + "," + k512)) + ","
                + arrK("p.T", "B", "[J", 0, node(0, "[J", q("0"))), readArray("a", "p.T", "A", "[I"), readArray("b", "p.T", "B", "[J")));
        valid("many empty nodes count nothing but rows (a [[I of 1024 empty rows)", docK(arrK("p.T", "A", "[[I", 1024, emptyRows(1024)), readArray("a", "p.T", "A", "[[I")));
        // V-CST-1: absent or non-empty, unique, sorted, exactly the lifted reads
        rule("an empty constants member", "V-CST-1", docK("", readScalar("a", "p.T", "N", "I")));
        rule("an empty constants member and no read", "V-CST-1", docK("", lifted("p.R#a()I", "", "I", "", RET_0, null)));
        rule("2.7's scalar record twice", "V-CST-1", docK(scalarK("p.T", "N", "I", "1") + "," + scalarK("p.T", "N", "I", "1"), readScalar("a", "p.T", "N", "I")));
        rule("one triple twice with two values", "V-CST-1", docK(scalarK("p.T", "N", "I", "1") + "," + scalarK("p.T", "N", "I", "2"), readScalar("a", "p.T", "N", "I")));
        rule("a record that no method reads", "V-CST-1", docK(scalarK("p.T", "M", "I", "1") + "," + scalarK("p.T", "N", "I", "1"), readScalar("a", "p.T", "N", "I")));
        rule("a record that no lifted method reads, beside a refused method (refused methods contribute none)", "V-CST-1", docK(scalarK("p.T", "M", "I", "1") + "," + scalarK("p.T", "N", "I", "1"),
                refusedM("p.R#a()I", "{\"code\":\"CLINIT_SIDE_EFFECT\",\"at\":0}"), readScalar("b", "p.T", "M", "I")));
        valid("one name with three descriptors, sorted by the type's bytes (I, J, [I)", docK(scalarK("p.T", "v", "I", "1") + "," + scalarK("p.T", "v", "J", "2") + ","
                + arrK("p.T", "v", "[I", 0, node(0, "[I", q("3"))), readScalar("a", "p.T", "v", "I"), readScalar("b", "p.T", "v", "J"), readArray("c", "p.T", "v", "[I")));
        rule("one name with two descriptors out of order ([I before I)", "V-CST-1", docK(arrK("p.T", "v", "[I", 0, node(0, "[I", q("3"))) + "," + scalarK("p.T", "v", "I", "1"),
                readScalar("a", "p.T", "v", "I"), readArray("c", "p.T", "v", "[I")));
        // the order is of the triple, component by component: (p.A, z) before (p.AB, a), though "p.Az" > "p.ABa"
        valid("component order: (p.A, z) before (p.AB, a)", docK(scalarK("p.A", "z", "I", "1") + "," + scalarK("p.AB", "a", "I", "2"), readScalar("a", "p.A", "z", "I"), readScalar("b", "p.AB", "a", "I")));
        rule("component order reversed: (p.AB, a) before (p.A, z)", "V-CST-1", docK(scalarK("p.AB", "a", "I", "2") + "," + scalarK("p.A", "z", "I", "1"), readScalar("a", "p.A", "z", "I"), readScalar("b", "p.AB", "a", "I")));
        // UTF-8 bytes, not UTF-16 units: U+FF61 (EF BD A1) before U+1F600 (F0 9F 98 80), though its first unit is greater
        valid("UTF-8 order of class names: U+FF61 before U+1F600", docK(scalarK("p.\uFF61", "N", "I", "1") + "," + scalarK("p.\uD83D\uDE00", "N", "I", "2"),
                readScalar("a", "p.\uFF61", "N", "I"), readScalar("b", "p.\uD83D\uDE00", "N", "I")));
        rule("UTF-16 order of class names: U+1F600 before U+FF61", "V-CST-1", docK(scalarK("p.\uD83D\uDE00", "N", "I", "2") + "," + scalarK("p.\uFF61", "N", "I", "1"),
                readScalar("a", "p.\uFF61", "N", "I"), readScalar("b", "p.\uD83D\uDE00", "N", "I")));
        valid("UTF-8 order of field names: U+FF61 before U+1F600", docK(scalarK("p.T", "\uFF61", "I", "1") + "," + scalarK("p.T", "\uD83D\uDE00", "I", "2"),
                readScalar("a", "p.T", "\uFF61", "I"), readScalar("b", "p.T", "\uD83D\uDE00", "I")));
        rule("UTF-16 order of field names", "V-CST-1", docK(scalarK("p.T", "\uD83D\uDE00", "I", "2") + "," + scalarK("p.T", "\uFF61", "I", "1"),
                readScalar("a", "p.T", "\uFF61", "I"), readScalar("b", "p.T", "\uD83D\uDE00", "I")));
        // where the member stands, and a holder that is also an object class
        valid("constants after classes, the holder with a class record of its own",
                docCK("{\"name\":\"p.T\",\"kind\":\"final\",\"super\":\"java.lang.Object\",\"fields\":[]}", scalarK("p.T", "N", "I", "1"),
                        lifted("p.T#<init>()V", param("this", "Lp/T;"), "V", "", RET_VOID, null),
                        lifted("p.T#make()Lp/T;", "", "Lp/T;", local("x", "I") + "," + local("o", "Lp/T;"), assign("x", sload("p.T", "N", "I")) + "," + assign("o", "{\"k\":\"new\",\"class\":\"p.T\"}") + ","
                                + "{\"k\":\"call\",\"target\":\"p.T#<init>()V\",\"args\":[" + load("o") + "],\"dispatch\":\"exact\"}," + ret(load("o")), null)));
        // the reader's freedom (section 9: any order of members, any white space, any escape) and its limits
        valid("records with members in another order, white space and an escaped name", "{\"constants\" : [ {\"arrays\":[ {\"elements\":[ \"1\" , \"2\" ],\"type\":\"[I\",\"id\":0} ],"
                + "\"root\":0,\"type\":\"[I\",\"name\":\"\\u0041\",\"class\":\"p.T\"} ],\n \"methods\":[" + readArray("a", "p.T", "A", "[I") + "],\"schema\":\"achates-ir/0.1\"}");
        rule("a constant record with a member twice", "V-SYN-1", docK("{\"class\":\"p.T\",\"name\":\"N\",\"type\":\"I\",\"value\":\"1\",\"value\":\"2\"}", readScalar("a", "p.T", "N", "I")));
        rule("a static place with a member twice", "V-SYN-1", docK(scalarK("p.T", "N", "I", "1"), lifted("p.R#a()I", "", "I", local("x", "I"),
                assign("x", "{\"k\":\"load\",\"place\":{\"k\":\"static\",\"class\":\"p.T\",\"name\":\"N\",\"name\":\"N\",\"type\":\"I\"}}") + "," + RET_0, null)));
        refused("a root written 0.0", docK(arrK("p.T", "A", "[I", 0, node(0, "[I")).replace("\"root\":0", "\"root\":0.0"), readArray("a", "p.T", "A", "[I")));
        refused("a node id written 1e0", docK(arrK("p.T", "R", "[[I", 1, node(0, "[I"), node(1, "[[I", "0")).replace("\"id\":1", "\"id\":1e0"), readArray("a", "p.T", "R", "[[I")));
        refused("a child id written 00", docK(arrK("p.T", "R", "[[I", 1, node(0, "[I"), node(1, "[[I", "00")), readArray("a", "p.T", "R", "[[I")));
        refused("a child id written as a string", docK(arrK("p.T", "R", "[[I", 1, node(0, "[I"), node(1, "[[I", q("0"))), readArray("a", "p.T", "R", "[[I")));
        valid("a read in an outline only", docK(scalarK("p.T", "N", "I", "1"),
                lifted("p.R#a()I", "", "I", local("x", "I"), outlined(0) + "," + RET_0, outline(0, assign("x", sload("p.T", "N", "I"))))));
        valid("one record read by two methods and twice in one", docK(scalarK("p.T", "N", "I", "1"), readScalar("a", "p.T", "N", "I"),
                lifted("p.R#b()I", "", "I", local("x", "I") + "," + local("y", "I"), assign("x", sload("p.T", "N", "I")) + "," + assign("y", sload("p.T", "N", "I")) + "," + ret(load("y")), null)));
    }

    static String emptyRows(int n) {
        StringBuilder sb = new StringBuilder();
        List<String> ids = new ArrayList<>();
        for (int i = 0; i < n; i++) {
            sb.append(node(i, "[I")).append(',');
            ids.add(Integer.toString(i));
        }
        return sb.append(node(n, "[[I", ids.toArray(new String[0]))).toString();
    }

    // ---- 3.1 and V-STATIC-1 ----

    static void places() {
        String n = scalarK("p.T", "N", "I", "5");
        String a = arrK("p.T", "A", "[I", 0, node(0, "[I", q("1"), q("2")));
        valid("a Z, B, S and C read into locals of type I (the access type)", docK(scalarK("p.T", "b", "B", "-1") + "," + scalarK("p.T", "c", "C", "65") + "," + scalarK("p.T", "s", "S", "-3") + ","
                + scalarK("p.T", "z", "Z", "1"), readScalar("a", "p.T", "b", "B"), readScalar("b", "p.T", "c", "C"), readScalar("c", "p.T", "s", "S"), readScalar("d", "p.T", "z", "Z")));
        rule("a J read into a local of type I", "V-ASG-1", docK(scalarK("p.T", "N", "J", "5"), lifted("p.R#a()I", "", "I", local("x", "I"), assign("x", sload("p.T", "N", "J")) + "," + RET_0, null)));
        rule("an I read into a local of type J", "V-ASG-1", docK(n, lifted("p.R#a()I", "", "I", local("x", "J"), assign("x", sload("p.T", "N", "I")) + "," + RET_0, null)));
        rule("an [I read into a local of type [J", "V-ASG-1", docK(a, lifted("p.R#a()I", "", "I", local("t", "[J"), assign("t", sload("p.T", "A", "[I")) + "," + RET_0, null)));
        rule("an [I read into a local of type I", "V-ASG-1", docK(a, lifted("p.R#a()I", "", "I", local("t", "I"), assign("t", sload("p.T", "A", "[I")) + "," + RET_0, null)));
        rule("9a: the place's [I changed to [J", "V-STATIC-1", docK(a, lifted("p.R#a()I", "", "I", local("t", "[J"), assign("t", sload("p.T", "A", "[J")) + "," + RET_0, null)));
        rule("the place names the record's class in another case", "V-STATIC-1", docK(n, lifted("p.R#a()I", "", "I", local("x", "I"), assign("x", sload("p.t", "N", "I")) + "," + RET_0, null)));
        rule("a static place and no constants member", "V-STATIC-1", docK(null, readScalar("a", "p.T", "N", "I")));
        rule("9a: the load nested in arithmetic", "V-STATIC-1", docK(n, lifted("p.R#a()I", "", "I", "", ret(bin("iadd", sload("p.T", "N", "I"), ONE)), null)));
        rule("the load as the value of a return", "V-STATIC-1", docK(n, lifted("p.R#a()I", "", "I", "", ret(sload("p.T", "N", "I")), null)));
        rule("the load in a condition", "V-STATIC-1", docK(n, lifted("p.R#a()I", "", "I", "", iff(cmp("icmpeq", sload("p.T", "N", "I"), ZERO), RET_0, ret(ONE)), null)));
        rule("the load as a switch selector", "V-STATIC-1", docK(n, lifted("p.R#a()I", "", "I", "", sw(sload("p.T", "N", "I"), "", RET_0), null)));
        rule("the load as a call argument", "V-STATIC-1", docK(n, lifted("p.R#a()I", "", "I", local("x", "I"), assign("x", call("p.R#b(I)I", sload("p.T", "N", "I"))) + "," + RET_0, null),
                lifted("p.R#b(I)I", param("v", "I"), "I", "", RET_0, null)));
        rule("the load as a newarray length", "V-STATIC-1", docK(n, lifted("p.R#a()I", "", "I", local("t", "[I"), assign("t", "{\"k\":\"newarray\",\"type\":\"[I\",\"length\":" + sload("p.T", "N", "I") + "}") + "," + RET_0, null)));
        rule("the load as an index", "V-STATIC-1", docK(n + "," + a, lifted("p.R#a()I", "", "I", local("t", "[I") + "," + local("x", "I"),
                assign("t", sload("p.T", "A", "[I")) + "," + chkNN("t") + "," + assign("x", "{\"k\":\"load\",\"place\":{\"k\":\"elem\",\"array\":" + local("t") + ",\"index\":" + sload("p.T", "N", "I") + "}}") + "," + RET_0, null)));
        rule("9a: a store to it", "V-STATIC-1", docK(a, lifted("p.R#a()V", "", "V", local("t", "[I"), assign("t", sload("p.T", "A", "[I")) + ",{\"k\":\"store\",\"place\":" + splace("p.T", "A", "[I") + ",\"value\":" + load("t") + "}," + RET_VOID, null)));
        rule("a store to a scalar static", "V-STATIC-1", docK(n, lifted("p.R#a()V", "", "V", local("x", "I"), assign("x", sload("p.T", "N", "I")) + ",{\"k\":\"store\",\"place\":" + splace("p.T", "N", "I") + ",\"value\":" + ONE + "}," + RET_VOID, null)));
        rule("a check.nonnull of it", "V-STATIC-1", docK(a, lifted("p.R#a()I", "", "I", local("t", "[I"), assign("t", sload("p.T", "A", "[I")) + ",{\"k\":\"check.nonnull\",\"place\":" + splace("p.T", "A", "[I") + "}," + RET_0, null)));
        rule("an alen of it", "V-STATIC-1", docK(a, lifted("p.R#a()I", "", "I", local("t", "[I") + "," + local("x", "I"), assign("t", sload("p.T", "A", "[I")) + "," + assign("x", "{\"k\":\"alen\",\"array\":" + splace("p.T", "A", "[I") + "}") + "," + RET_0, null)));
        rule("an elem whose array is it", "V-STATIC-1", docK(a, lifted("p.R#a()I", "", "I", local("t", "[I") + "," + local("x", "I"), assign("t", sload("p.T", "A", "[I")) + ","
                + assign("x", "{\"k\":\"load\",\"place\":{\"k\":\"elem\",\"array\":" + splace("p.T", "A", "[I") + ",\"index\":" + ZERO + "}}") + "," + RET_0, null)));
        rule("a static place with a member too many", "V-SYN-2", docK(n, lifted("p.R#a()I", "", "I", local("x", "I"), assign("x", "{\"k\":\"load\",\"place\":{\"k\":\"static\",\"class\":\"p.T\",\"name\":\"N\",\"type\":\"I\",\"final\":true}}") + "," + RET_0, null)));
        rule("a static place without its name", "V-SYN-2", docK(n, lifted("p.R#a()I", "", "I", local("x", "I"), assign("x", "{\"k\":\"load\",\"place\":{\"k\":\"static\",\"class\":\"p.T\",\"type\":\"I\"}}") + "," + RET_0, null)));
        rule("a static place whose type is a class", "V-TYP-1", docK(n, lifted("p.R#a()I", "", "I", local("x", "I"), assign("x", sload("p.T", "N", "Lp/T;")) + "," + RET_0, null)));
        // the uses of a local that holds a table: V-NN-1 as for any reference local (3.1: the existing rules see the access type)
        rule("an alen of a local that holds a table, with no check.nonnull", "V-NN-1", docK(a, lifted("p.R#a()I", "", "I", local("t", "[I") + "," + local("r", "I"),
                assign("t", sload("p.T", "A", "[I")) + "," + assign("r", alen("t")) + "," + ret(load("r")), null)));
        // CLINIT_SIDE_EFFECT (2.7, V-RSN-3, V-RSN-4): no detail, an at
        valid("CLINIT_SIDE_EFFECT with its at", doc(refusedM("p.R#a()I", "{\"code\":\"CLINIT_SIDE_EFFECT\",\"at\":3,\"line\":7}")));
        rule("CLINIT_SIDE_EFFECT with no at", "V-RSN-4", doc(refusedM("p.R#a()I", "{\"code\":\"CLINIT_SIDE_EFFECT\"}")));
        rule("CLINIT_SIDE_EFFECT with a detail", "V-RSN-3", doc(refusedM("p.R#a()I", "{\"code\":\"CLINIT_SIDE_EFFECT\",\"detail\":\"x\",\"at\":3}")));
        // 10c's unknown-place patch since M5-T1b: global is no kind
        rule("an unknown place kind global, with static's members", "V-KIND-1", docK(n, lifted("p.R#a()I", "", "I", local("x", "I"),
                assign("x", "{\"k\":\"load\",\"place\":{\"k\":\"global\",\"class\":\"p.T\",\"name\":\"N\",\"type\":\"I\"}}") + "," + RET_0, null)));
    }

    // ---- names (2.7: 2.6's class-record name rule; no exception for <init> or <clinit>) ----

    static void names() {
        for (String bad : List.of("<clinit>", "<init>", "a b", "a/b", "a.b", "a;b", "a[b", "a#b", "a(b", "a)b", "a<b", "a>b", "a\\\\b", "a\\\"b", "\\u0000", "\\u001f", "\u007f", "")) {
            rule("a field name \"" + bad + "\"", "V-CST-1", docK(scalarK("p.T", bad, "I", "1"), readScalar("a", "p.T", bad, "I")));
        }
        for (String bad : List.of("p..T", ".T", "p.", "p/T", "p.T;", "p.<T>", "p.T#", "p.T(", "p T", "")) {
            rule("a class name \"" + bad + "\"", "V-CST-1", docK(scalarK(bad, "N", "I", "1"), readScalar("a", bad, "N", "I")));
        }
        valid("a class in no package, a name with a supplementary character and one with U+00E9", docK(scalarK("T", "\u00e9", "I", "1") + "," + scalarK("T", "\uD835\uDC00", "I", "2"),
                readScalar("a", "T", "\u00e9", "I"), readScalar("b", "T", "\uD835\uDC00", "I")));
        valid("a name $, _ and digits first", docK(scalarK("p.T", "$1", "I", "1") + "," + scalarK("p.T", "0_", "I", "2"), readScalar("a", "p.T", "$1", "I"), readScalar("b", "p.T", "0_", "I")));
    }

    // ---- the findings of round 1 ----

    static void findings() {
        // F1: the static place's name member is the field's name, not a local's. V-USE-2 reads a load's place by its name member alone (when the
        // place is not an elem or a field), so a field named like a local that is not yet assigned is "a use of an unassigned local".
        // javac -g writes this for `int[] table = Tables.table;` (the lifter names the local by the LocalVariableTable).
        valid("FINDING F1: a static named like the local it is read into (x := static x)", docK(scalarK("p.R", "x", "I", "5"),
                lifted("p.R#a()I", "", "I", local("x", "I"), assign("x", sload("p.R", "x", "I")) + "," + ret(load("x")), null)));
        valid("FINDING F1: a table named like the local it is read into (t := static t), then read", docK(arrK("p.R", "t", "[I", 0, node(0, "[I", q("4"), q("5"))),
                lifted("p.R#a(I)I", param("i", "I"), "I", local("t", "[I") + "," + local("r", "I"),
                        assign("t", sload("p.R", "t", "[I")) + "," + chkNN("t") + "," + chkIdx("t", load("i")) + "," + assign("r", loadElem("t", load("i"))) + "," + ret(load("r")), null)));
        valid("FINDING F1: a static named like a local that a later statement assigns", docK(scalarK("p.R", "y", "I", "5"),
                lifted("p.R#a()I", "", "I", local("x", "I") + "," + local("y", "I"), assign("x", sload("p.R", "y", "I")) + "," + assign("y", load("x")) + "," + ret(load("y")), null)));
        // the controls: the same with a name no local has, and with the local assigned before the read
        valid("F1's control: a static named like no local", docK(scalarK("p.R", "z", "I", "5"),
                lifted("p.R#a()I", "", "I", local("x", "I"), assign("x", sload("p.R", "z", "I")) + "," + ret(load("x")), null)));
        valid("F1's control: a static named like a local assigned before the read", docK(scalarK("p.R", "x", "I", "5"),
                lifted("p.R#a()I", "", "I", local("x", "I"), assign("x", ZERO) + "," + assign("x", sload("p.R", "x", "I")) + "," + ret(load("x")), null)));
        valid("F1's control: a static named like a parameter", docK(scalarK("p.R", "i", "I", "5"),
                lifted("p.R#a(I)I", param("i", "I"), "I", local("x", "I"), assign("x", sload("p.R", "i", "I")) + "," + ret(load("x")), null)));
    }

    // ---- round 2: the repair of F1 (V-USE-2 reads a load's place as a local only when it is a local) ----

    static void round2() {
        String y = scalarK("p.R", "y", "I", "5");
        // the static and the local of one name side by side: the static read is no use of y, the load of the local y is (3.1, V-USE-2)
        only("round 2: a static y read, then the local y loaded before its assignment: V-USE-2 for the local alone", "V-USE-2", docK(y,
                lifted("p.R#a()I", "", "I", local("x", "I") + "," + local("y", "I"),
                        assign("x", sload("p.R", "y", "I")) + "," + assign("x", load("y")) + "," + assign("y", load("x")) + "," + ret(load("y")), null)));
        rule("round 2: a local y in an index before its assignment, beside a static y read before", "V-USE-2", docK(arrK("p.R", "y", "[I", 0, node(0, "[I", q("4"))),
                lifted("p.R#a()I", "", "I", local("t", "[I") + "," + local("r", "I") + "," + local("y", "I"),
                        assign("t", sload("p.R", "y", "[I")) + "," + chkNN("t") + "," + chkIdx("t", load("y")) + "," + assign("r", loadElem("t", load("y"))) + "," + assign("y", ZERO) + "," + ret(load("r")), null)));
        // a local of the static's name assigned on one arm only: after the join it is not assigned, the static still reads
        String oneArm = iff(cmp("icmpeq", load("c"), ZERO), assign("t", ONE), "");
        valid("round 2: a static t read after a join where the local t is assigned on one arm", docK(scalarK("p.R", "t", "I", "5"),
                lifted("p.R#a(I)I", param("c", "I"), "I", local("t", "I") + "," + local("x", "I"), oneArm + "," + assign("x", sload("p.R", "t", "I")) + "," + ret(load("x")), null)));
        only("round 2: the control: the local t loaded after that join", "V-USE-2", docK(scalarK("p.R", "t", "I", "5"),
                lifted("p.R#a(I)I", param("c", "I"), "I", local("t", "I") + "," + local("x", "I"), oneArm + "," + assign("x", sload("p.R", "t", "I")) + "," + assign("x", load("t")) + "," + ret(load("x")), null)));
        // a loop whose first pass reads the static y before the local y is assigned; an outline that reads it before the body assigns the local
        // (V-LOC-1 orders locals by the body, then the outlines: y, then x)
        valid("round 2: a static y read at the head of a loop that assigns the local y later", docK(y,
                lifted("p.R#a()I", "", "I", local("x", "I") + "," + local("y", "I"),
                        loop(0, assign("x", sload("p.R", "y", "I")) + "," + assign("y", load("x")) + "," + iff(cmp("icmpeq", load("y"), ZERO), brk(0), "")) + "," + ret(load("x")), null)));
        valid("round 2: a static y read in an outline, the local y assigned after it", docK(y,
                lifted("p.R#a()I", "", "I", local("y", "I") + "," + local("x", "I"), outlined(0) + "," + assign("y", load("x")) + "," + ret(load("y")),
                        outline(0, assign("x", sload("p.R", "y", "I"))))));
        // other rules that look a local up by its name: the static's name is no local's
        valid("round 2: a scalar static t read into x, before the local t of type [I is assigned", docK(scalarK("p.R", "t", "I", "5"),
                lifted("p.R#a()I", "", "I", local("x", "I") + "," + local("t", "[I"), assign("x", sload("p.R", "t", "I")) + "," + assign("t", cst("[I", "null")) + "," + ret(load("x")), null)));
        valid("round 2: a narrow parameter z copied, and a static z of type B read (V-BOOL-1 is about loads of the parameter)", docK(scalarK("p.R", "z", "B", "-1"),
                lifted("p.R#a(B)I", param("z", "B"), "I", local("w", "I") + "," + local("x", "I"),
                        assign("w", conv("ofByte", load("z"))) + "," + assign("x", sload("p.R", "z", "B")) + "," + ret(bin("iadd", load("w"), load("x"))), null)));
        rule("round 2: a copy statement that converts a static z, not the narrow parameter z", "V-STATIC-1", docK(scalarK("p.R", "z", "B", "-1"),
                lifted("p.R#a(B)I", param("z", "B"), "I", local("w", "I"), assign("w", conv("ofByte", sload("p.R", "z", "B"))) + "," + ret(load("w")), null)));
        valid("round 2: a table static a read into t beside a parameter a, t checked", docK(arrK("p.R", "a", "[I", 0, node(0, "[I", q("4"))),
                lifted("p.R#a([II)I", param("a", "[I") + "," + param("i", "I"), "I", local("t", "[I") + "," + local("x", "I"),
                        assign("t", sload("p.R", "a", "[I")) + "," + chkNN("t") + "," + chkIdx("t", load("i")) + "," + assign("x", loadElem("t", load("i"))) + "," + ret(load("x")), null)));
        rule("round 2: the same with no check.nonnull of t (a parameter a, which is non-null, is no help)", "V-NN-1", docK(arrK("p.R", "a", "[I", 0, node(0, "[I", q("4"))),
                lifted("p.R#a([II)I", param("a", "[I") + "," + param("i", "I"), "I", local("t", "[I") + "," + local("x", "I"),
                        assign("t", sload("p.R", "a", "[I")) + "," + chkIdx("t", load("i")) + "," + assign("x", loadElem("t", load("i"))) + "," + ret(load("x")), null)));
    }

    // The constants of a document must be the lifted reads (V-CST-1); Own5 builds its documents from these.
    static final Pattern STATIC = Pattern.compile("\\{\"k\":\"static\",\"class\":\"([^\"]*)\",\"name\":\"([^\"]*)\",\"type\":\"([^\"]*)\"\\}");

    /** A document of {@code methods} with exactly the records of {@code table} that they read, in the order of 2.7 (UTF-8 bytes of the triple). */
    static String auto(Map<String, String> table, String... methods) {
        TreeMap<List<String>, String> used = new TreeMap<>((x, y) -> {
            for (int i = 0; i < 3; i++) {
                int c = java.util.Arrays.compareUnsigned(x.get(i).getBytes(java.nio.charset.StandardCharsets.UTF_8), y.get(i).getBytes(java.nio.charset.StandardCharsets.UTF_8));
                if (c != 0) {
                    return c;
                }
            }
            return 0;
        });
        for (String m : methods) {
            if (m.contains("\"refused\"")) {
                continue;
            }
            Matcher mt = STATIC.matcher(m);
            while (mt.find()) {
                String key = mt.group(1) + "#" + mt.group(2) + ":" + mt.group(3);
                String rec = table.get(key);
                if (rec == null) {
                    throw new IllegalArgumentException("no record for " + key);
                }
                used.put(List.of(mt.group(1), mt.group(2), mt.group(3)), rec);
            }
        }
        return docK(used.isEmpty() ? null : String.join(",", used.values()), methods);
    }

    static void valid(String name, String text) {
        ALL.add(new Probe(name, utf8(text), Kind.VALID, null, null));
    }

    static void rule(String name, String rule, String text) {
        ALL.add(new Probe(name, utf8(text), rule.isEmpty() ? Kind.REFUSED : Kind.RULE, rule.isEmpty() ? null : rule, null));
    }

    static void only(String name, String rule, String text) {
        ALL.add(new Probe(name, utf8(text), Kind.ONLY, rule, null));
    }

    static void refused(String name, String text) {
        ALL.add(new Probe(name, utf8(text), Kind.REFUSED, null, null));
    }
}
