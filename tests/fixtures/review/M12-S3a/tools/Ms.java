import achates.fixture.Milestone;
import achates.fixture.Waiting;
import java.nio.file.Path;
import java.util.TreeSet;

/**
 * Ms <dir>...: what the tools read from each directory's STATUS.md, one line per directory: the milestone
 * (achates.fixture.Milestone.current, which the CLI's coverage, evidence, diff and fixtures commands call; "none" where the tool
 * finds none), then the waiting entries, the tasks done and the number of syntax errors (achates.fixture.Waiting.read, which
 * decides the fixtures that are judged). A driver of the reviewer's set, not a fixture.
 */
public final class Ms {
    public static void main(String[] args) {
        for (String dir : args) {
            String ms;
            try { ms = "M" + Milestone.current(Path.of(dir)); } catch (RuntimeException e) { ms = "none"; }
            Waiting w = Waiting.read(Path.of(dir));
            StringBuilder sb = new StringBuilder(ms).append(" waiting");
            for (Waiting.Entry e : w.entries()) sb.append(' ').append(e.path()).append('=').append(String.join("+", e.ids()));
            sb.append(" done");
            for (String id : new TreeSet<>(w.done())) sb.append(' ').append(id);
            sb.append(" errors ").append(w.errors().size());
            System.out.println(sb);
        }
    }
}
