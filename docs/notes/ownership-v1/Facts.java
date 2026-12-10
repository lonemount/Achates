public class Facts {
  public static void main(String[] x) {
    int[][] m = {{1, 2}, {3, 4}};
    m[0] = m[1]; m[1][0] = 9;
    System.out.println("1 m[0] = m[1], write m[1][0]=9: m[0][0] = " + m[0][0] + " (aliased)");
    int[][] n = {{0, 0}, {0, 0}};
    int[] t = new int[4]; n[0] = t; t[0] = 1;
    System.out.println("2 t = new int[4]; n[0] = t; t[0] = 1: n[0][0] = " + n[0][0] + " (t still names the row)");
    int[][] p = {{5, 5}, {6, 6}};
    int[] u = p[0]; p[0] = new int[2]; u[0] = 7;
    System.out.println("3 u = p[0]; p[0] = new int[2]; u[0] = 7: p[0][0] = " + p[0][0] + ", u[0] = " + u[0] + " (u is detached)");
    int[][] g = new int[3][2];
    System.out.println("4 multianewarray rows distinct: " + (g[0] != g[1] && g[1] != g[2]));
    int[][] q = {{1}, {2}};
    int i = 0; int[] w = q[i]; i = 1; w[0] = 8;
    System.out.println("5 w = q[i]; i = 1; w[0] = 8: q[0][0] = " + q[0][0] + ", q[1][0] = " + q[1][0] + " (w keeps the old row; a path q[i] would write q[1])");
  }
}
