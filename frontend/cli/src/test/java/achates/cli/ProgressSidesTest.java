package achates.cli;

import static org.junit.jupiter.api.Assertions.*;

import achates.diff.Sides;
import achates.jvmrun.RunShape;
import achates.value.ValueType;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.lang.reflect.*;
import java.nio.file.Path;
import java.util.*;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class ProgressSidesTest {
    @Test void everyMethodForwardsExactArgumentsAndResultAndProgressComesAfterReturnOrThrow() throws Exception {
        int methods = 0;
        for (Method method : Sides.class.getMethods()) {
            if (Modifier.isStatic(method.getModifiers())) continue;
            Method implemented = ProgressSides.class.getDeclaredMethod(method.getName(), method.getParameterTypes());
            assertEquals(ProgressSides.class, implemented.getDeclaringClass());
            for (boolean failing : List.of(false, true)) {
                StringWriter text = new StringWriter();
                RuntimeException failure = new RuntimeException("same exception");
                Object answer = method.getReturnType() == Sides.Answers.class ? new Sides.Answers(List.of("row"), 23, 2, "stderr")
                        : method.getReturnType() == Optional.class ? Optional.empty() : null;
                Object[] args = new Object[method.getParameterCount()];
                for (int i = 0; i < args.length; i++) {
                    Class<?> type = method.getParameterTypes()[i];
                    args[i] = type == String.class ? "argument-" + i : type == List.class ? List.of(i)
                            : type == long.class ? (Object) Long.valueOf(101 + i) : type == int.class ? Integer.valueOf(7)
                            : type == Path.class ? Path.of("model") : type == RunShape.class ? RunShape.STATIC : null;
                }
                boolean[] called = {false};
                Sides delegate = (Sides) Proxy.newProxyInstance(Sides.class.getClassLoader(), new Class<?>[]{Sides.class}, (p, m, a) -> {
                    assertEquals(method, m);
                    assertEquals("", text.toString(), "progress must follow the delegate");
                    if (args.length == 0) assertNull(a);
                    else for (int i = 0; i < args.length; i++) assertEquals(args[i], a[i]);
                    called[0] = true;
                    if (failing) throw failure;
                    return answer;
                });
                ProgressSides sides = new ProgressSides(delegate, new PrintWriter(text));
                if (failing) {
                    InvocationTargetException thrown = assertThrows(InvocationTargetException.class, () -> implemented.invoke(sides, args));
                    assertSame(failure, thrown.getCause());
                } else assertSame(answer, implemented.invoke(sides, args));
                assertTrue(called[0]);
                assertEquals(method.getName().equals("close") ? 0 : 1, text.toString().lines().count());
                if (!method.getName().equals("close")) assertTrue(text.toString().startsWith("mutation-progress\t"));
            }
            methods++;
        }
        assertEquals(8, methods);
    }
}
