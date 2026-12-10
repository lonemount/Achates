package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class JdkModulesTest {
    @Test void theComputedPackagesAndTheirModulesEqualADefaultJvmsBootLayer() throws Exception {
        Map<String, Set<String>> expected = new TreeMap<>();
        for (Module module : ModuleLayer.boot().modules()) {
            for (String pkg : module.getPackages()) {
                expected.computeIfAbsent(pkg, ignored -> new TreeSet<>()).add(module.getName());
            }
        }
        Map<String, Set<String>> actual = new TreeMap<>();
        JdkModules.byPackage().forEach((pkg, modules) -> {
            Set<String> names = new TreeSet<>();
            modules.forEach(module -> names.add(module.descriptor().name()));
            actual.put(pkg, names);
        });
        assertEquals(expected, actual);
    }
}
