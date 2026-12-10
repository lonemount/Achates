package achates.fixture;

import static achates.fixture.TreeSupport.copyTree;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
class FixtureListTest {
  @TempDir Path tmp;

  @Test
  void listsPartsAndTheirMethodsAfterABuild() {
    copyTree(tmp);
    FixtureSet set = FixtureSet.load(tmp, List.of());
    assertEquals(List.of(), FixtureBuild.build(set, 1, tmp.resolve("out")).errors());
    List<FixtureError> errors = new ArrayList<>();
    String json = FixtureList.json(set, 1, tmp.resolve("out"), errors);
    assertEquals(List.of(), errors);
    assertTrue(json.startsWith("{\n  \"schema\": \"achates-fixtures/0.1\",\n  \"milestone\": \"M1\","), json);
    assertTrue(json.contains("\"id\": \"spec.Arith#add(II)I\""), json);
    assertTrue(json.contains("\"id\": \"spec.Implicit#second([I)I\""), json);
    assertTrue(json.contains("\"witnesses\": [\n            {\n              \"kind\": null,\n              \"class\": \"OwnStoreDriver\""), json);
    assertTrue(json.contains("\"target\": \"len(a)\""), json);
    assertTrue(json.endsWith("}\n"));
    // Implicit lists ecj too, which is not wired: not built, no entries
    assertTrue(json.contains("\"ecj\": false"), json);
  }

  @Test
  void theOutputIsDeterministic() {
    copyTree(tmp);
    FixtureSet set = FixtureSet.load(tmp, List.of());
    FixtureBuild.build(set, 1, tmp.resolve("out"));
    String a = FixtureList.json(set, 1, tmp.resolve("out"), new ArrayList<>());
    FixtureBuild.build(set, 1, tmp.resolve("out"));
    assertEquals(a, FixtureList.json(set, 1, tmp.resolve("out"), new ArrayList<>()));
  }

  @Test
  void withoutABuildNothingIsBuiltAndThereAreNoEntries() {
    copyTree(tmp);
    FixtureSet set = FixtureSet.load(tmp, List.of());
    String json = FixtureList.json(set, 1, tmp.resolve("nothing"), new ArrayList<>());
    assertTrue(json.contains("\"javac\": false"), json);
    assertTrue(json.contains("\"entries\": {}"), json);
  }

  @Test
  void jsonEscapes() {
    assertEquals("\"a\\\"b\\\\c\\n\\u0001\"\n", Json.write("a\"b\\c\n\u0001"));
    assertEquals("[]\n", Json.write(List.of()));
  }
}
