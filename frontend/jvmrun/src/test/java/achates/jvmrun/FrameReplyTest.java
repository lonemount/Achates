package achates.jvmrun;

import static org.junit.jupiter.api.Assertions.*;
import java.util.*;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.MethodSource;
import org.junit.jupiter.params.provider.Arguments;
import achates.launch.FramePlants;

@Tag("fast")
class FrameReplyTest {
  static java.util.stream.Stream<Arguments> malformed() {
    return List.of("other","stale","duplicate","long","closing","wrong-closing","prefix","header","bound").stream()
      .flatMap(mode->List.of("exit","kill").stream().map(end->Arguments.of(mode,end)));
  }
  @ParameterizedTest @MethodSource("malformed")
  void aMalformedReplyKillsTheWorkerAndCannotBecomeAnOutcome(String mode,String end)throws Exception {
    var request=Worker.class.getDeclaredMethod("request",String.class,long.class);request.setAccessible(true);
    try(var worker=new Worker(List.of(),List.of("-cp",System.getProperty("java.class.path"),FramePlants.class.getName(),mode,end))) {
      var error=assertThrows(java.lang.reflect.InvocationTargetException.class,()->{
        request.invoke(worker,"prepare\trequest",10000L);
        // A duplicate can race the first return; it must fail before a following call can take it.
        request.invoke(worker,"call\trequest",10000L);
      });
      assertInstanceOf(JvmRunException.class,error.getCause());
      assertTrue(error.getCause().getMessage().matches("(?s).*(frame|serial|header|bound|newline).*"),error.getCause().toString());
      assertFalse(worker.alive());
    }
  }
  @ParameterizedTest @org.junit.jupiter.params.provider.ValueSource(strings={"wrong","none"})
  void anUnauthenticatedConnectionCannotStartAWorker(String mode) {
    var error=assertThrows(JvmRunException.class,()->new Worker(List.of(),List.of("-cp",System.getProperty("java.class.path"),FramePlants.class.getName(),mode,"exit")));
    assertTrue(error.getMessage().contains("secret"),error.toString());
  }
}
