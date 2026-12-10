import com.sun.jdi.Bootstrap;
import com.sun.jdi.Method;
import com.sun.jdi.ObjectReference;
import com.sun.jdi.ReferenceType;
import com.sun.jdi.StringReference;
import com.sun.jdi.ThreadReference;
import com.sun.jdi.Value;
import com.sun.jdi.VirtualMachine;
import com.sun.jdi.connect.AttachingConnector;
import com.sun.jdi.connect.Connector;
import com.sun.jdi.event.BreakpointEvent;
import com.sun.jdi.event.ClassPrepareEvent;
import com.sun.jdi.event.Event;
import com.sun.jdi.event.EventSet;
import com.sun.jdi.event.VMDeathEvent;
import com.sun.jdi.event.VMDisconnectEvent;
import com.sun.jdi.request.BreakpointRequest;
import com.sun.jdi.request.ClassPrepareRequest;
import com.sun.jdi.request.EventRequest;
import com.sun.jdi.request.EventRequestManager;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.Map;

/**
 * A helper of {@code probes0.sh} (not a fixture). Attaches to a JVM started with
 * {@code -agentlib:jdwp=transport=dt_socket,server=y,suspend=y,address=127.0.0.1:<port>}, stops every thread when one first enters
 * {@code <class>.<method>}, writes the method's arguments to {@code <paused>} (one {@code toString()} per line), waits until {@code <go>} exists, and
 * then ends that JVM with exit 3 without letting the method run. It is the scheduler of {@code --jobs 2} made deterministic: the first command
 * waits at the point where it is about to build what it wrote, while a second command on the same root runs.
 *
 * <pre>java tools/Pause.java &lt;port&gt; &lt;class&gt; &lt;method&gt; &lt;paused&gt; &lt;go&gt;</pre>
 */
public class Pause {
  public static void main(String[] a) throws Exception {
    int port = Integer.parseInt(a[0]);
    String cls = a[1];
    String method = a[2];
    Path paused = Path.of(a[3]);
    Path go = Path.of(a[4]);
    AttachingConnector c = Bootstrap.virtualMachineManager().attachingConnectors().stream()
        .filter(x -> x.name().equals("com.sun.jdi.SocketAttach")).findFirst().orElseThrow();
    Map<String, Connector.Argument> args = c.defaultArguments();
    args.get("hostname").setValue("127.0.0.1");
    args.get("port").setValue(String.valueOf(port));
    VirtualMachine vm = null;
    for (int i = 0; i < 600 && vm == null; i++) {
      try {
        vm = c.attach(args);
      } catch (java.io.IOException e) {
        Thread.sleep(100);
      }
    }
    if (vm == null) {
      throw new IllegalStateException("no JVM listening on port " + port);
    }
    EventRequestManager erm = vm.eventRequestManager();
    for (ReferenceType t : vm.classesByName(cls)) {
      breakAt(erm, t, method);
    }
    ClassPrepareRequest prepare = erm.createClassPrepareRequest();
    prepare.addClassFilter(cls);
    prepare.setSuspendPolicy(EventRequest.SUSPEND_EVENT_THREAD);
    prepare.enable();
    vm.resume();
    while (true) {
      EventSet set = vm.eventQueue().remove();
      for (Event e : set) {
        if (e instanceof ClassPrepareEvent p) {
          breakAt(erm, p.referenceType(), method);
        } else if (e instanceof BreakpointEvent b) {
          StringBuilder sb = new StringBuilder();
          for (Value v : b.thread().frame(0).getArgumentValues()) {
            sb.append(v instanceof ObjectReference o ? text(b.thread(), o) : String.valueOf(v)).append('\n');
          }
          Files.writeString(paused, sb.toString());
          while (!Files.exists(go)) {
            Thread.sleep(100);
          }
          vm.exit(3);
          return;
        } else if (e instanceof VMDeathEvent || e instanceof VMDisconnectEvent) {
          System.err.println("Pause: the JVM ended before it entered " + cls + "." + method);
          System.exit(1);
        }
      }
      set.resume();
    }
  }

  static void breakAt(EventRequestManager erm, ReferenceType t, String method) {
    for (Method m : t.methodsByName(method)) {
      if (m.location() == null) {
        continue;
      }
      BreakpointRequest r = erm.createBreakpointRequest(m.location());
      r.setSuspendPolicy(EventRequest.SUSPEND_ALL);
      r.enable();
    }
  }

  static String text(ThreadReference th, ObjectReference o) throws Exception {
    Method ts = o.referenceType().methodsByName("toString", "()Ljava/lang/String;").get(0);
    return ((StringReference) o.invokeMethod(th, ts, List.of(), ObjectReference.INVOKE_SINGLE_THREADED)).value();
  }
}
