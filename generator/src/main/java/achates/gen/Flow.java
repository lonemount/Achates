package achates.gen;

import achates.gen.Ast.Block;
import achates.gen.Ast.Break;
import achates.gen.Ast.Continue;
import achates.gen.Ast.DoWhile;
import achates.gen.Ast.For;
import achates.gen.Ast.Group;
import achates.gen.Ast.If;
import achates.gen.Ast.Stmt;
import achates.gen.Ast.Switch;
import achates.gen.Ast.While;
import java.util.List;

/**
 * Reachability of the statements the generator makes (JLS 14.22, for the shapes of {@link Ast}): which statements can
 * complete normally, and which loops a {@code break} or a {@code continue} leaves. {@code javac} rejects a statement that
 * cannot be reached and a method that can fall off its end, and the instruction count of {@link Histogram} depends on
 * which jumps are emitted, so the generator and the histogram both ask this class.
 */
final class Flow {
  private Flow() {}

  /** Whether the end of the list can be reached. Statements after one that cannot complete are never generated. */
  static boolean completes(List<Stmt> body) {
    for (Stmt s : body) {
      if (!completes(s)) {
        return false;
      }
    }
    return true;
  }

  static boolean completes(Stmt s) {
    return switch (s) {
      case Break b -> false;
      case Continue c -> false;
      case Ast.Return r -> false;
      case Ast.ReturnVoid r -> false;
      case Block b -> completes(b.body());
      case If i -> i.otherwise().isEmpty() || completes(i.then()) || completes(i.otherwise());
      // The tests of generated loops are never constant, except `while (true)`, which ends only by a `break`.
      case While w -> w.cond() != null || hasBreak(w.body(), w.label());
      case For f -> f.cond() != null || hasBreak(f.body(), f.label());
      case DoWhile d -> completes(d.body()) || hasContinue(d.body(), d.label()) || hasBreak(d.body(), d.label());
      case Switch sw -> completesSwitch(sw);
      default -> true;
    };
  }

  private static boolean completesSwitch(Switch sw) {
    boolean hasDefault = sw.groups().stream().anyMatch(Group::isDefault);
    if (!hasDefault) {
      return true;
    }
    Group last = sw.groups().get(sw.groups().size() - 1);
    if (completes(last.body())) {
      return true;
    }
    for (Group g : sw.groups()) {
      if (hasBreak(g.body(), null)) {
        return true;
      }
    }
    return false;
  }

  /** Whether {@code body}, the body of a loop or a switch group, holds a {@code break} that leaves that statement ({@code label} is its label or null). */
  static boolean hasBreak(List<Stmt> body, String label) {
    return scan(body, label, true, true);
  }

  /** Whether {@code body}, the body of a loop, holds a {@code continue} that goes to the next turn of that loop. */
  static boolean hasContinue(List<Stmt> body, String label) {
    return scan(body, label, true, false);
  }

  /**
   * @param innermost no loop or switch lies between the statement scanned and the target (an unlabeled jump reaches it)
   * @param breaks scan for {@code break}, else {@code continue}
   */
  private static boolean scan(List<Stmt> body, String label, boolean innermost, boolean breaks) {
    for (Stmt s : body) {
      switch (s) {
        case Break b when breaks && (b.label() == null ? innermost : b.label().equals(label)) -> {
          return true;
        }
        case Continue c when !breaks && (c.label() == null ? innermost : c.label().equals(label)) -> {
          return true;
        }
        case If i -> {
          if (scan(i.then(), label, innermost, breaks) || scan(i.otherwise(), label, innermost, breaks)) {
            return true;
          }
        }
        case Block b -> {
          if (scan(b.body(), label, innermost, breaks)) {
            return true;
          }
        }
        case While w -> {
          if (scan(w.body(), label, false, breaks)) {
            return true;
          }
        }
        case DoWhile d -> {
          if (scan(d.body(), label, false, breaks)) {
            return true;
          }
        }
        case For f -> {
          if (scan(f.body(), label, false, breaks)) {
            return true;
          }
        }
        case Switch sw -> {
          // A `break` without a label leaves the switch, a `continue` goes on to the loop around it.
          for (Group g : sw.groups()) {
            if (scan(g.body(), label, innermost && !breaks, breaks)) {
              return true;
            }
          }
        }
        default -> { }
      }
    }
    return false;
  }

  /** The deepest level of statements, the first array being level {@code level} (the IR's rule, {@code docs/ir-spec.md} 3.5; a block adds none). */
  static int maxLevel(List<Stmt> body, int level) {
    int max = body.isEmpty() ? level - 1 : level;
    for (Stmt s : body) {
      switch (s) {
        case If i -> max = Math.max(max, Math.max(maxLevel(i.then(), level + 1), maxLevel(i.otherwise(), level + 1)));
        case While w -> max = Math.max(max, maxLevel(w.body(), level + 1));
        case DoWhile d -> max = Math.max(max, maxLevel(d.body(), level + 1));
        case For f -> max = Math.max(max, maxLevel(f.body(), level + 1));
        case Block b -> max = Math.max(max, maxLevel(b.body(), level));
        case Switch sw -> {
          for (Group g : sw.groups()) {
            max = Math.max(max, maxLevel(g.body(), level + 1));
          }
        }
        default -> { }
      }
    }
    return max;
  }
}
