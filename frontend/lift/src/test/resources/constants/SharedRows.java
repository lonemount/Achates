// Probe N2 of review M5-T1a step 0 (docs/reviews/M5-T1a.md): rows shared by identity. Not a judged fixture (no marker). A note on
// D5's walk: the class is in the form, and D5 can record or refuse it only by a walk that goes by identity.
//
// javac and ECJ write each initializer below as constant pushes, `anewarray`, `getstatic` of the row before and `aastore`: D2 and D3
// hold. A40 holds 2^40 paths to A0's one element, through 41 distinct arrays (each A<k+1> has two references to A<k>). D5: "Two rows
// that are one array, or two fields that name one array, are either recorded as such or refused". Either way the walk must keep
// the arrays it has seen: a walk that expands the value as a tree, to compare rows or to write it, visits 2^40 leaves (run.sh
// counts both by identity, without expanding). An array type has at most 255 dimensions, so a straight-line <clinit> of a few
// kilobytes reaches 2^254 leaves. D5's record and Consts.lean must then hold each array once, named, or the constant is refused
// at the first shared row; never a tree.
// Round 2 (the redesign): D5 walks from the value by identity: 41 arrays, 40 reached again; in for N >= 81.
package review;

final class SharedRows {
  static final int[] A0 = {1};
  static final int[][] A1 = {A0, A0};
  static final int[][][] A2 = {A1, A1};
  static final int[][][][] A3 = {A2, A2};
  static final int[][][][][] A4 = {A3, A3};
  static final int[][][][][][] A5 = {A4, A4};
  static final int[][][][][][][] A6 = {A5, A5};
  static final int[][][][][][][][] A7 = {A6, A6};
  static final int[][][][][][][][][] A8 = {A7, A7};
  static final int[][][][][][][][][][] A9 = {A8, A8};
  static final int[][][][][][][][][][][] A10 = {A9, A9};
  static final int[][][][][][][][][][][][] A11 = {A10, A10};
  static final int[][][][][][][][][][][][][] A12 = {A11, A11};
  static final int[][][][][][][][][][][][][][] A13 = {A12, A12};
  static final int[][][][][][][][][][][][][][][] A14 = {A13, A13};
  static final int[][][][][][][][][][][][][][][][] A15 = {A14, A14};
  static final int[][][][][][][][][][][][][][][][][] A16 = {A15, A15};
  static final int[][][][][][][][][][][][][][][][][][] A17 = {A16, A16};
  static final int[][][][][][][][][][][][][][][][][][][] A18 = {A17, A17};
  static final int[][][][][][][][][][][][][][][][][][][][] A19 = {A18, A18};
  static final int[][][][][][][][][][][][][][][][][][][][][] A20 = {A19, A19};
  static final int[][][][][][][][][][][][][][][][][][][][][][] A21 = {A20, A20};
  static final int[][][][][][][][][][][][][][][][][][][][][][][] A22 = {A21, A21};
  static final int[][][][][][][][][][][][][][][][][][][][][][][][] A23 = {A22, A22};
  static final int[][][][][][][][][][][][][][][][][][][][][][][][][] A24 = {A23, A23};
  static final int[][][][][][][][][][][][][][][][][][][][][][][][][][] A25 = {A24, A24};
  static final int[][][][][][][][][][][][][][][][][][][][][][][][][][][] A26 = {A25, A25};
  static final int[][][][][][][][][][][][][][][][][][][][][][][][][][][][] A27 = {A26, A26};
  static final int[][][][][][][][][][][][][][][][][][][][][][][][][][][][][] A28 = {A27, A27};
  static final int[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][] A29 = {A28, A28};
  static final int[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][] A30 = {A29, A29};
  static final int[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][] A31 = {A30, A30};
  static final int[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][] A32 = {A31, A31};
  static final int[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][] A33 = {A32, A32};
  static final int[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][] A34 = {A33, A33};
  static final int[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][] A35 = {A34, A34};
  static final int[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][] A36 = {A35, A35};
  static final int[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][] A37 = {A36, A36};
  static final int[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][] A38 = {A37, A37};
  static final int[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][] A39 = {A38, A38};
  static final int[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][] A40 = {A39, A39};

  static int f() {
    return A40[1][1][1][1][1][1][1][1][1][1][1][1][1][1][1][1][1][1][1][1][1][1][1][1][1][1][1][1][1][1][1][1][1][1][1][1][1][1][1][1][0];
  }
}
