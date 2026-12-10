import java.io.File;
import org.gradle.api.internal.tasks.testing.junit.result.TestClassResult;
import org.gradle.api.internal.tasks.testing.junit.result.TestMethodResult;
import org.gradle.api.internal.tasks.testing.junit.result.TestResultSerializer;

/** What Gradle's binary results (the Test task's binaryResultsDirectory) keep for each result: class, name, display name, result type. */
public final class BinRead {
    public static void main(String[] args) {
        new TestResultSerializer(new File(args[0])).read(cls -> {
            System.out.println(cls.getClassName() + " | display=" + cls.getClassDisplayName());
            for (TestMethodResult m : cls.getResults()) {
                System.out.println("  name=" + m.getName() + " | display=" + m.getDisplayName() + " | " + m.getResultType());
            }
        });
    }
}
