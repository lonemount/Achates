import java.lang.reflect.Method;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;

/**
 * M12-T4 review, M8-T5t's finding (docs/notes/m8-t5t.md; plan/M12-tasks.md, M12-T4 item 1): the IR's types and
 * operations are whole whatever class the JVM initializes first.
 *
 * usage: java InitOrder.java <dir of the CLI's install lib/>
 *
 * For each ordered pair (first, second) of the classes below, a fresh class loader over the install's jars (parent:
 * the platform loader, so nothing is shared with this program) initializes `first`, then `second`, then reads: every
 * alias of Ir.Type is the Prim constant of its name; every ConvOp, UnOp and BinOp has non-null operand and result
 * types; Type.valueOf("I") is Type.I; and IrValidator accepts a document whose one method converts with i2l (the path
 * that M8-T5t's standalone query broke with a NullPointerException at IrValidator's CONVS). Exit 0 when every order
 * holds, 1 with the orders that do not.
 */
public final class InitOrder {
    static final String[] CLASSES = {
        "achates.ir.Ir$Prim", "achates.ir.Ir$Type", "achates.ir.Ir$ConvOp", "achates.ir.Ir$UnOp",
        "achates.ir.Ir$BinOp", "achates.ir.Ir$ArrayType", "achates.ir.Ir$ClassType", "achates.ir.IrValidator",
        "achates.ir.JdkModels", "achates.ir.IrReader",
    };

    static final String DOC = """
            {
              "schema": "achates-ir/0.1",
              "methods": [
                {
                  "id": "p.A#f(I)J",
                  "compiler": "javac",
                  "params": [
                    {"name":"a","type":"I","nullable":false,"unsigned":false}
                  ],
                  "ret": {"type":"J","nullable":false,"unsigned":false},
                  "locals": [],
                  "body": [
                    {"k":"return","value":{"k":"conv","op":"i2l","arg":{"k":"load","place":{"k":"local","name":"a"}}}}
                  ]
                }
              ]
            }
            """;

    public static void main(String[] args) throws Exception {
        List<URL> urls = new ArrayList<>();
        try (var s = Files.list(Path.of(args[0]))) {
            for (Path p : s.filter(p -> p.toString().endsWith(".jar")).sorted().toList()) urls.add(p.toUri().toURL());
        }
        int bad = 0, runs = 0;
        for (String first : CLASSES) {
            for (String second : CLASSES) {
                if (first.equals(second)) continue;
                runs++;
                try (URLClassLoader l = new URLClassLoader(urls.toArray(URL[]::new), ClassLoader.getPlatformClassLoader())) {
                    Class.forName(first, true, l);
                    Class.forName(second, true, l);
                    String why = check(l);
                    if (why != null) {
                        bad++;
                        System.out.println("FAIL " + first + " then " + second + ": " + why);
                    }
                } catch (Throwable t) {
                    bad++;
                    System.out.println("FAIL " + first + " then " + second + ": " + t);
                }
            }
        }
        System.out.println("InitOrder: " + runs + " orders, " + bad + " failing");
        System.exit(bad == 0 ? 0 : 1);
    }

    static String check(ClassLoader l) throws Exception {
        Class<?> type = Class.forName("achates.ir.Ir$Type", true, l);
        Class<?> prim = Class.forName("achates.ir.Ir$Prim", true, l);
        for (String n : List.of("Z", "B", "S", "C", "I", "J", "V")) {
            Object alias = type.getField(n).get(null);
            Object constant = prim.getField(n).get(null);
            if (alias == null || alias != constant) return "Type." + n + " is " + alias;
        }
        for (String op : List.of("achates.ir.Ir$ConvOp", "achates.ir.Ir$UnOp", "achates.ir.Ir$BinOp")) {
            Class<?> c = Class.forName(op, true, l);
            for (Object v : c.getEnumConstants()) {
                for (Method m : c.getDeclaredMethods()) {
                    if (m.getParameterCount() == 0 && m.getReturnType() == type && m.invoke(v) == null) {
                        return c.getSimpleName() + "." + v + "." + m.getName() + "() is null";
                    }
                }
            }
        }
        Method valueOf = type.getMethod("valueOf", String.class);
        if (valueOf.invoke(null, "I") != type.getField("I").get(null)) return "Type.valueOf(\"I\") is not Type.I";
        Class<?> validator = Class.forName("achates.ir.IrValidator", true, l);
        Object errors = validator.getMethod("validate", byte[].class).invoke(null, (Object) DOC.getBytes("UTF-8"));
        if (!((List<?>) errors).isEmpty()) return "IrValidator: " + errors;
        return null;
    }
}
