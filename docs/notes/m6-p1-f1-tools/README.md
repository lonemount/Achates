These Java 21 helpers reproduce the isolated plants described in ../m6-p1-f1-launchers.md.
They compile overlays under build/ and never alter product sources or a tier/hook classpath.

First compile the tests/install the CLI using a scratch ACHATES_CACHE under build/. Export
classpath files with the scratch Gradle init script:

```
./gradlew --no-configuration-cache -I docs/notes/m6-p1-f1-tools/classpaths.init.gradle \
  :frontend:verify:imagePlantClasspath :frontend:jvmrun:imagePlantClasspath \
  :frontend:conformance:imagePlantClasspath :frontend:fixture:imagePlantClasspath \
  :frontend:cli:imagePlantClasspath
java -Xmx512m -XX:TieredStopAtLevel=1 -XX:+UseSerialGC docs/notes/m6-p1-f1-tools/KeyPlants.java "$PWD"
java -Xmx512m -XX:TieredStopAtLevel=1 -XX:+UseSerialGC docs/notes/m6-p1-f1-tools/RulePlants.java "$PWD"
java -Xmx512m -XX:TieredStopAtLevel=1 -XX:+UseSerialGC docs/notes/m6-p1-f1-tools/HarnessPlant.java "$PWD"
```

Run each planting helper in its fresh scratch paths (it intentionally refuses to overwrite
the harness mirror). PlantJudge executes the existing test class in each overlay. A red
must be an assertion failure, and both key/replay methods must fail for each key plant.
The driver's exit 0 means every requested red occurred; its per-plant child exits are 1.
These are never used by make t0, make gate, or a commit hook.

`ResultCounts.java` only reads completed Gradle XML. `ImageMeasurement.java` measures
one checked-tool invocation with the verify classes/resources on its classpath; it runs
no evidence and accesses no memo store. All achates invocations in the route tests set
scratch stores explicitly. Ordinary make t0 and the hook retain the container cache.

Round 11's `StorePlants.java` adds one disabled store row per scratch overlay and runs
`ImageStoreTest` through PlantJudge. `StoreCensus.java` saves the actual mount snapshot
and the production walk's judged paths/device numbers. Compile this helper before
running it so its package-private accesses share JdkImage's class loader:

```sh
verify_census_cp=$(cat build/m6-p1-f1/verify-test-classpath.txt)
mkdir -p build/m6-p1-f1/round11/census-classes
javac --release 21 -cp "$verify_census_cp" -d build/m6-p1-f1/round11/census-classes \
  docs/notes/m6-p1-f1-tools/StoreCensus.java
ACHATES_CACHE="$PWD/build/m6-p1-f1/round11/store-census" \
  java -Xmx512m -XX:TieredStopAtLevel=1 -XX:+UseSerialGC \
  -cp "$PWD/build/m6-p1-f1/round11/census-classes:$verify_census_cp" \
  achates.verify.StoreCensus docs/notes/m6-p1-f1-data
ACHATES_CACHE="$PWD/build/m6-p1-f1/round11/store-plants-driver" \
  java -Xmx512m -XX:TieredStopAtLevel=1 -XX:+UseSerialGC \
  docs/notes/m6-p1-f1-tools/StorePlants.java "$PWD"
```

`RouteStops.java` reads the round-10 and final round-11 XML records and preserves
each plant's raw stderr/stdout from its recorded scratch location, before and after.
It runs no tool process. Its arguments are the earlier XML directory, the final XML
directory, and the output directory. RulePlants/KeyPlants/HarnessPlant and the process
and CLI route tests retain their existing code.

Round 13 adds `RecordPlants.java` (two isolated bad implementations) and
`ProbeReview.sh` (the unchanged M5-T2c set, cold then warm, with an invocation
logger in a scratch mirror). All stores are under `build/m6-p1-f1/round13/`.
Run the probe only with a fresh `review-probe` directory so its first store is cold;
it uses Bash's foreground `time`, with no installed `/usr/bin/time` dependency.

```
ACHATES_CACHE="$PWD/build/m6-p1-f1/round13/plants-driver-store" \
  java -Xmx512m -XX:TieredStopAtLevel=1 -XX:+UseSerialGC \
  docs/notes/m6-p1-f1-tools/RecordPlants.java "$PWD"
bash docs/notes/m6-p1-f1-tools/ProbeReview.sh
```

`ImageMeasurement.java` now consults the image-check record through JdkImage;
select a fresh scratch ACHATES_CACHE for a cold check, the same one for a warm
check. It still starts no evidence JVM.

`GateRecordWatch.java` is the **failed historical observer** of the part-6
lane T attempt, retained for audit only. Do not reuse it: registering a
temporary compiler directory raced with its deletion, and an observation
exception escaped the loop that waited for the gate child. See
`../m6-p1-f1-part6-lane-t.md`. No gate or product command uses this helper.

`PostGateHash.java` measures the installed verify jar's production image
hash and checking-code hash only after a completed gate. It captures the
walk once and uses reflection to call the private `hashLeaves`, without
changing or overlaying product classes. One hash per JVM mode, scratch
ACHATES_CACHE below build/, no evidence process or image-record write.
Exact commands, measurements and the limits of post-run store accounting:
`../m6-p1-f1-plain-lane-t.md`.

`CarriageReturnPlants.java` is the merge-window census plant: after compiling
CarriageReturnFindingTest, run it with the repository and the recorded main
revision `edf3e1ac`. It compiles main's unchanged Worker, WorkerMain and
JvmRunner into a scratch overlay, runs the same two tests red there and green
on part 7b, and requires both verdicts. No tier or hook uses the overlay.
Exact commands, results and the downstream reporting fix:
`../m6-p1-f1-merge-window.md`.
