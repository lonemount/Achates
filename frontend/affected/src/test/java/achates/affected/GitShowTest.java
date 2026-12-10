package achates.affected;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.nio.file.Path;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** What {@link Git#show} says about a file at a revision, from the process that stays open and from the one-off fallback. */
@Tag("fast")
class GitShowTest {
  @TempDir Path tmp;

  private Repo repo() throws Exception {
    Repo r = new Repo(tmp);
    r.write("a.txt", "one\ntwo\n");
    r.write("dir/with space.lean", "def f := 1\n\n\ndef g := 2");   // no trailing newline, a blank run
    r.write("empty", "");
    r.write("utf8.txt", "café λ\n");
    r.write("big.txt", "x".repeat(300_000) + "\n");
    r.commit("first");
    return r;
  }

  @Test
  void aFileIsWhatTheCommitHolds() throws Exception {
    Repo r = repo();
    Git git = new Git(tmp);
    assertEquals(Optional.of("one\ntwo\n"), git.show("HEAD", "a.txt"));
    assertEquals(Optional.of("def f := 1\n\n\ndef g := 2"), git.show("HEAD", "dir/with space.lean"));
    assertEquals(Optional.of(""), git.show("HEAD", "empty"));
    assertEquals(Optional.of("café λ\n"), git.show("HEAD", "utf8.txt"));
    assertEquals(300_001, git.show("HEAD", "big.txt").orElseThrow().length());
    r.edit("a.txt", "two", "three");
    assertEquals(Optional.of("one\ntwo\n"), git.show("HEAD", "a.txt"), "the revision, not the working tree");
    git.close();
  }

  @Test
  void aMissingFileOrRevisionIsEmptyAndTheNextAnswerIsStillRight() throws Exception {
    repo();
    Git git = new Git(tmp);
    assertEquals(Optional.of("one\ntwo\n"), git.show("HEAD", "a.txt"));
    assertEquals(Optional.empty(), git.show("HEAD", "nowhere.txt"));
    assertEquals(Optional.empty(), git.show("no-such-revision", "a.txt"));
    assertTrue(git.show("HEAD", "dir").orElse("").startsWith("tree HEAD:dir"), "a tree is what `git show` says of it: the fallback answers");
    assertEquals(Optional.empty(), git.show("HEAD", "bad\nname"));
    assertEquals(Optional.of("one\ntwo\n"), git.show("HEAD", "a.txt"), "the process is in step after each of them");
    git.close();
  }

  @Test
  void aClosedGitAsksAgain() throws Exception {
    repo();
    Git git = new Git(tmp);
    assertEquals(Optional.of("one\ntwo\n"), git.show("HEAD", "a.txt"));
    git.close();
    assertEquals(Optional.of("one\ntwo\n"), git.show("HEAD", "a.txt"));
    git.close();
    git.close();
  }

  @Test
  void manyQuestionsAreOneProcess() throws Exception {
    repo();
    Git git = new Git(tmp);
    long before = ProcessHandle.current().children().count();
    for (int i = 0; i < 300; i++) {
      assertEquals(Optional.of("one\ntwo\n"), git.show("HEAD", "a.txt"));
    }
    assertTrue(ProcessHandle.current().children().count() <= before + 1, "a process for each question was the cost this class removes");
    git.close();
  }
}
