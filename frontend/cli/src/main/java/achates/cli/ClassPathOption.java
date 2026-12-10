package achates.cli;

import java.io.File;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.regex.Pattern;

/** Parses a repeated CLI class-path option without losing empty elements. */
final class ClassPathOption {
    private ClassPathOption() {}

    static List<Path> parse(List<String> values, String option) {
        return parse(values, option, File.pathSeparator);
    }

    static List<Path> parse(List<String> values, String option, String separator) {
        List<Path> paths = new ArrayList<>();
        int position = 0;
        for (String value : values) {
            for (String element : value.split(Pattern.quote(separator), -1)) {
                position++;
                if (element.isEmpty()) {
                    throw new IllegalArgumentException(option + " has an empty class-path element at position " + position + " (positions are 1-based)");
                }
                paths.add(Path.of(element));
            }
        }
        return List.copyOf(paths);
    }
}
