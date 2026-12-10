package achates.conformance;

import static org.junit.jupiter.api.Assertions.*;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.MethodSource;
import org.junit.jupiter.params.provider.Arguments;
import achates.launch.FramePlants;
import achates.verify.EvidenceJvm;

@Tag("fast")
class FrameBatchTest {
  static java.util.stream.Stream<Arguments> malformed() {
    return List.of("other","stale","duplicate","long","closing","wrong-closing","prefix","header","bound","trailing","wrong","none").stream()
      .flatMap(mode->List.of("exit","kill").stream().map(end->Arguments.of(mode,end)));
  }
  @ParameterizedTest @MethodSource("malformed")
  void aMalformedFrameOrTrailingByteCrashesTheRow(String mode,String end)throws Exception {
    var command=EvidenceJvm.command(Path.of(System.getProperty("java.home")),List.of("-cp",System.getProperty("java.class.path"),FramePlants.class.getName(),mode,end));
    var result=BatchProcess.runJvm(command,null,List.of("one"),1000,5000,BatchProcess.MAX_FAILURES,BatchProcess.NO_ADDRESS_SPACE_LIMIT);
    assertEquals(List.of("{\"v\":\"achates-value/0.1\",\"fail\":\"crash\"}"),result.lines(),result.stderr());
    assertEquals(1,result.crashes(),result.stderr());assertEquals(0,result.timeouts());
  }
}
