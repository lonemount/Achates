package achates.cli;   // Round 16's reviewer driver (M5-mutdeep-f2, step 0; probes16r.sh sub): compiled against Sub16's judge plants, run on them

import achates.verify.MemoCache;
import java.nio.file.Path;
import java.util.Map;

/** Calls Judge16.go, whose Methodref names achates/cli/Judge16.run; prints what the JVM ran: the first frames of the exception run throws on null arguments. */
public final class Drive16 {
  public static void main(String[] args) throws Exception {
    Judge16 j = new Judge16(new MemoCache(Path.of(args[0])), Map.of());
    System.out.println("Judge16's superclass: " + Judge16.class.getSuperclass().getName() + "; EvidenceJudge final: " + java.lang.reflect.Modifier.isFinal(EvidenceJudge.class.getModifiers()));
    try {
      Judge16.go(j);
      System.out.println("go returned");
    } catch (Throwable t) {
      System.out.println("go threw " + t.getClass().getName());
      int n = 0;
      for (StackTraceElement e : t.getStackTrace()) {
        if (e.getClassName().startsWith("achates.")) { System.out.println("   at " + e.getClassName() + "." + e.getMethodName() + "(" + e.getFileName() + ":" + e.getLineNumber() + ")"); if (++n == 3) break; }
      }
    }
  }
}
