import achates.jvmrun.JvmRunException;
import achates.jvmrun.JvmRunner;
import achates.verify.MemoCache;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Parts 7/7b, the worker: for each scenario one JvmRunner on a fresh store of its own, heap-checked calls in the order given
 * (as the differential makes them), then a later runner on the same store for the steps after "|". Every value returned,
 * fresh or replayed, must be the call's own; a step marked "=err:<text>" must end in the runner's error, whole (the text
 * holds <text>, with \n and \r written so); every other step must give its own outcome.
 *
 * usage: Worker7 <classes> <store root> <label> <step>... [| <step>...] [-- <label> <step>... ...]
 * step:  Class.method:a,b,c[=err[:text]]   one row for each argument; "-" for a method with no parameter (one row)
 */
public final class Worker7 {
  private static final Pattern OK = Pattern.compile("\"ok\":(-?[0-9]+)");
  private static int failures;

  public static void main(String[] args) throws Exception {
    Path classes = Path.of(args[0]);
    Path stores = Path.of(args[1]);
    List<List<String>> scenarios = new ArrayList<>();
    for (int i = 2; i < args.length; i++) {
      if (scenarios.isEmpty() || args[i].equals("--")) scenarios.add(new ArrayList<>());
      if (!args[i].equals("--")) scenarios.getLast().add(args[i]);
    }
    for (List<String> s : scenarios) scenario(classes, stores, s);
    System.out.println(failures == 0 ? "worker: every value its own" : "worker: " + failures + " failure(s)");
    System.exit(failures == 0 ? 0 : 1);
  }

  static void scenario(Path classes, Path stores, List<String> s) throws Exception {
    String label = s.getFirst();
    Path store = Files.createDirectories(stores.resolve(label));
    int before = failures;
    int split = s.indexOf("|");
    List<String> first = s.subList(1, split < 0 ? s.size() : split);
    List<String> later = split < 0 ? List.of() : s.subList(split + 1, s.size());
    System.out.println("== " + label);
    try (var runner = new JvmRunner(new MemoCache(store))) {
      for (String step : first) call(runner, classes, step);
      System.out.println("   workers started: " + runner.workersStarted());
    }
    if (!later.isEmpty()) {
      try (var runner = new JvmRunner(new MemoCache(store))) {
        System.out.println("   a later runner on the same store:");
        for (String step : later) call(runner, classes, step);
        System.out.println("   workers started: " + runner.workersStarted());
      }
    }
    System.out.println((failures == before ? "ok   " : "FAIL ") + label);
  }

  static void call(JvmRunner runner, Path classes, String step) throws Exception {
    String expect = "ok";
    String errText = "";
    int eq = step.indexOf('=');
    if (eq >= 0) {
      String e = step.substring(eq + 1);
      step = step.substring(0, eq);
      expect = e.startsWith("err") ? "err" : "ok";
      errText = e.startsWith("err:") ? e.substring(4).replace("\\n", "\n").replace("\\r", "\r") : "";
    }
    String[] parts = step.split(":", 2);
    String member = parts[0];
    String cls = member.substring(0, member.lastIndexOf('.'));
    String method = member.substring(member.lastIndexOf('.') + 1);
    boolean noArg = parts[1].equals("-");
    String id = "p." + cls + "#" + method + (noArg ? "()I" : "(I)I");
    List<String> inputs = new ArrayList<>();
    List<Integer> xs = new ArrayList<>();
    for (String a : noArg ? new String[] {null} : parts[1].split(",")) {
      inputs.add("{\"v\":\"achates-value/0.1\",\"args\":[" + (a == null ? "" : a) + "]}");
      xs.add(a == null ? null : Integer.valueOf(a));
    }
    String shown = member + (noArg ? "()" : xs.toString());
    try {
      var r = runner.run(List.of(classes), null, id, List.of(), inputs, 20_000, true);
      var got = new ArrayList<String>();
      boolean bad = expect.equals("err") || r.lines().size() != inputs.size();
      for (int k = 0; k < r.lines().size(); k++) {
        Matcher m = OK.matcher(r.lines().get(k));
        String v = m.find() ? m.group(1) : r.lines().get(k);
        long want = expected(cls, method, xs.get(k));
        if (v.equals(Long.toString(want))) got.add(v);
        else { got.add(v + " (ANOTHER'S, own " + want + ")"); bad = true; }
      }
      if (bad) failures++;
      System.out.println("   " + (bad ? "FAIL " : "") + shown + " -> ok " + got + (r.cached() ? " (replayed)" : "")
          + (expect.equals("err") ? ", expected the runner's error" : ""));
    } catch (JvmRunException e) {
      String msg = e.getMessage();
      boolean bad = expect.equals("ok") || !msg.contains(errText);
      if (bad) failures++;
      String text = msg.replace("\n", "\\n").replace("\r", "\\r");
      System.out.println("   " + (bad ? "FAIL " : "") + shown + " -> error " + (text.length() > 150 ? text.substring(0, 150) + "... ("
          + text.length() + " chars)" : text) + (bad ? (expect.equals("ok") ? ", expected its own outcome" : ", expected the text whole") : ""));
    }
  }

  static long expected(String cls, String method, Integer x) {
    if (cls.equals("K") && method.equals("id")) return x;
    if (cls.equals("K") && method.startsWith("n")) return Long.parseLong(method.substring(1));
    return x + 1L;
  }
}
