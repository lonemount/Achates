package t;

// Round 2, observation O4: the reference walk stopped at a loop whose helper takes a local that the emitter renamed
// (`t`, the package's name, becomes `t_`): `no IR local for loop parameter t_`. No division is needed. Round 3 read
// the name; round 4 takes that out again (a task of its own): n1 is refused as on main, a row marked `open`.
public final class N {
    // stops, as on main
    static int n1(int[] xs) { int t = 0; for (int i = 0; i < xs.length; i++) { t += xs[i]; } return t; }
    // closes: another name
    static int n2(int[] xs) { int u = 0; for (int i = 0; i < xs.length; i++) { u += xs[i]; } return u; }
    // closes: no reference (the scalar walk)
    static int n3(int n) { int t = 0; for (int i = 0; i < n; i++) { t += i; } return t; }
}
