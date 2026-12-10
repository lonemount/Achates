package t;

// Round 3, observation O6, no case of this set: what is left of round 2's observation O4 outside round 3's repair and
// findings F3 and F4. The reference walk looks a loop helper's parameter up by the model's name; round 3 gave it the
// IR name where the spelling is `<first component of the helper's name>_` (taken out in round 4). Every other spelling
// of the emitter that differs from the IR name stops at the loop with `no IR local for loop parameter <spelling>`, on
// main's walk and on those of rounds 2, 3 and 4 alike.
public final class V {
    // stops, `j_none_`: a constructor's name (frontend/emit, lean-constructors.txt)
    static int v1(int[] xs) { int none = 0; for (int i = 0; i < xs.length; i++) { none += xs[i]; } return none; }
    // stops, `j_some_`
    static boolean v2(int[] xs) { boolean some = false; for (int i = 0; i < xs.length; i++) { some |= xs[i] > 0; } return some; }
    // stops, `un_safe`: one of decision D7's four words in the name
    static int v3(int[] xs) { int unsafe = 0; for (int i = 0; i < xs.length; i++) { unsafe += xs[i]; } return unsafe; }
    // stops, `Bool_`: a global the generated text names (LeanNames.CAPTURED)
    static int v4(int[] xs) { int Bool = 0; for (int i = 0; i < xs.length; i++) { Bool += xs[i]; } return Bool; }
    // stops, `t__`: the locals `t` (spelled `t_`) and `t_` (spelled `t__`) together
    static int v5(int[] xs) { int t = 0; int t_ = 1; for (int i = 0; i < xs.length; i++) { t += xs[i]; t_ += t; } return t - t_; }
    // stops, `t__`: a parameter `t_` (spelled `t_`), then the local `t` (spelled `t__`), both in the loop
    static int v6(int[] xs, int t_) { int t = 0; for (int i = 0; i < xs.length; i++) { t += xs[i] + t_; } return t; }
    // stops, `t__`: the same, the parameter outside the loop
    static int v7(int[] xs, int t_) { int t = 0; for (int i = 0; i < xs.length; i++) { t += xs[i]; } return t + t_; }
    // closes: words of Lean, written between guillemets, keep their names
    static int v8(int[] xs, int from, int end) { int s = 0; for (int at = from; at < end; at++) { s += xs[at]; } return s; }
    static int v9(int[] xs) { int in = 0; int end = xs.length; while (in < end) { in += 2; } return in; }
    // closes: names of the emitter's temporaries keep their names (the temporary takes the next number)
    static int v10(int[] xs) { int q1 = 0; for (int i = 0; i < xs.length; i++) { q1 += xs[i] / 3; } return q1; }
    static int v11(int[] xs) { int len1 = 0; for (int i = 0; i < xs.length; i++) { len1 += xs[i]; } return len1; }
}
