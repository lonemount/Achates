package achates.conformance;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import java.util.TreeSet;
import java.util.stream.Stream;

/** {@code achates conformance --check-cases}: reads case files and lists what is wrong and what is missing. */
public final class CaseLint {
  private CaseLint() {}

  /** The directory of case files, relative to the repository root. */
  public static final String DIRECTORY = "conformance/cases";

  /**
   * @param cases the files that read without error
   * @param errors every problem, in file order and, within a file, by line
   * @param missing the operations with no case file in the files read, sorted
   */
  public record Report(List<CaseFile> cases, List<CaseError> errors, List<String> missing, int files) {}

  /** The files of {@code dir} in name order; a file that is not {@code *.case} is kept so that reading it reports an error, except README.md. */
  public static List<Path> discover(Path dir) throws IOException {
    if (!Files.isDirectory(dir)) {
      return List.of();
    }
    try (Stream<Path> s = Files.list(dir)) {
      return s.filter(p -> !p.getFileName().toString().equals("README.md")).sorted().toList();
    }
  }

  /** Reads every file; a directory among {@code paths} stands for its files. */
  public static Report check(List<Path> paths) throws IOException {
    List<Path> files = new ArrayList<>();
    for (Path p : paths) {
      if (Files.isDirectory(p)) {
        files.addAll(discover(p));
      } else {
        files.add(p);
      }
    }
    List<CaseFile> cases = new ArrayList<>();
    List<CaseError> errors = new ArrayList<>();
    Set<String> covered = new TreeSet<>();
    for (Path f : files) {
      if (!Files.isRegularFile(f)) {
        errors.add(new CaseError(f.toString(), 0, "bad-line", "not a file"));
        continue;
      }
      CaseReader.Result r = CaseReader.read(f);
      errors.addAll(r.errors());
      r.file().ifPresent(c -> {
        cases.add(c);
        covered.add(c.op().name());
      });
    }
    List<String> missing = Ops.all().stream().map(Op::name).filter(n -> !covered.contains(n)).toList();
    return new Report(cases, errors, missing, files.size());
  }
}
