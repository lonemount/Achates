package achates.lift;

import java.nio.file.Path;
import java.util.List;

/** SCRATCH, M2-T1a: nesting beyond 32 levels: outlining (13.4). */
final class DeepCases {
    static String elseIf(int n) {
        StringBuilder sb = new StringBuilder("package p;\npublic class A {\n    public static int f(int a) {\n        int r = 0;\n");
        for (int i = 0; i < n; i++) {
            sb.append(i == 0 ? "        " : "        else ").append("if (a == ").append(i).append(") r = ").append(10 * i + 1).append(";\n");
        }
        sb.append("        else r = -1;\n        return r;\n    }\n}\n");
        return sb.toString();
    }

    static String nestedIfs(int n) {
        StringBuilder sb = new StringBuilder("package p;\npublic class A {\n    public static int f(int a) {\n        int r = 0;\n");
        for (int i = 0; i < n; i++) {
            sb.append("        ".repeat(1)).append(" ".repeat(i)).append("if (a > ").append(i).append(") { r += ").append(i + 1).append(";\n");
        }
        for (int i = n - 1; i >= 0; i--) {
            sb.append("        ").append(" ".repeat(i)).append("} r ^= ").append(i * 3 + 1).append(";\n");
        }
        sb.append("        return r;\n    }\n}\n");
        return sb.toString();
    }

    static String nestedLoops(int n) {
        StringBuilder sb = new StringBuilder("package p;\npublic class A {\n    public static int f(int a) {\n        int r = 0;\n");
        for (int i = 0; i < n; i++) {
            sb.append("        ").append(" ".repeat(i)).append("for (int i").append(i).append(" = 0; i").append(i).append(" < 1; i").append(i).append("++) { r += i").append(i).append(" + a;\n");
        }
        for (int i = n - 1; i >= 0; i--) {
            sb.append("        ").append(" ".repeat(i)).append("}\n");
        }
        sb.append("        return r;\n    }\n}\n");
        return sb.toString();
    }

    static String nestedSwitches(int n) {
        StringBuilder sb = new StringBuilder("package p;\npublic class A {\n    public static int f(int a) {\n        int r = 0;\n");
        for (int i = 0; i < n; i++) {
            sb.append("        ").append(" ".repeat(i)).append("switch (a + ").append(i).append(") { case ").append(i).append(": r += 1; break; case ").append(i + 1).append(": r += 2;\n");
            sb.append("        ").append(" ".repeat(i)).append("default: r += 3;\n");
        }
        sb.append("        r ^= 5;\n");
        for (int i = n - 1; i >= 0; i--) {
            sb.append("        ").append(" ".repeat(i)).append("}\n");
        }
        sb.append("        return r;\n    }\n}\n");
        return sb.toString();
    }

    static void run(String title, String src) throws Exception {
        Path dir = Proto.compile("p.A", src);
        Proto.Run run = Proto.pipeline(dir, List.of("p.A"), "javac", null);
        List<String> errs = Proto.check(run.doc, false);
        Proto.Compare c = Proto.compare(dir, List.of("p.A"), run.doc, run.lifted, 3, 200);
        int outlines = 0;
        for (Object m : Json.l(run.doc.get("methods"))) {
            if (Json.m(m).containsKey("outlines")) {
                outlines += Json.l(Json.m(m).get("outlines")).size();
            }
        }
        System.out.println("== " + title + ": lifted " + run.lifted.size() + " outlines=" + outlines + " nesting=" + Json.nesting(run.doc) + " invalid=" + errs + " runs=" + c.runs + " mismatches=" + c.mismatches);
        c.problems.forEach(System.out::println);
        if (System.getenv("PRINT") != null) {
            System.out.print(Json.write(run.doc));
        }
    }

    public static void main(String[] args) throws Exception {
        for (int n : new int[] {5, 31, 32, 33, 34, 40, 70, 100}) {
            run("else-if " + n, elseIf(n));
        }
        for (int n : new int[] {5, 20, 33, 40, 70}) {
            run("nested ifs " + n, nestedIfs(n));
        }
        for (int n : new int[] {5, 16, 17, 20, 40}) {
            run("nested loops " + n, nestedLoops(n));
        }
        for (int n : new int[] {4, 10, 20}) {
            run("nested switches " + n, nestedSwitches(n));
        }
    }
}
