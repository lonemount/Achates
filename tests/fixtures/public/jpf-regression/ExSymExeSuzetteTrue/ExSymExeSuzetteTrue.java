// achates-fixture
// source: public:jpf-regression
// feature: ExSymExeSuzetteTrue
// compilers: javac, ecj
// milestone: M4
// method: test(II)V
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL, UNSUPPORTED_INSN
// evidence: none
// method: method_a(II)I
// verdict: ACCEPT
// evidence: diff+monitor
// method: method_b(I)I
// verdict: ACCEPT
// evidence: diff+monitor
// method: entry(I)V
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none

// Adapted by `achates adapt` (M4-T8b) from java/jpf-regression/ExSymExeSuzette_true/Main.java of SV-Benchmarks (https://gitlab.com/sosy-lab/benchmarking/sv-benchmarks, commit 4722a2aeea224f89669edb1d4eba8a9bb8324f4c).
// What was changed is listed in SOURCE.md; every copyright and license notice of the upstream file follows as it was.
// The verdict, reason and evidence lines of the header are the test writer's (M4-F2), derived from docs/ownership.md and docs/ir-spec.md and checked by `achates evidence`.
package jpf_regression;

/*
 * Origin of the benchmark:
 *     repo: https://babelfish.arc.nasa.gov/hg/jpf/jpf-symbc
 *     branch: updated-spf
 *     root directory: src/tests/gov/nasa/jpf/symbc
 * The benchmark was taken from the repo: 24 January 2018
 */
/*
 * Copyright (C) 2014, United States Government, as represented by the
 * Administrator of the National Aeronautics and Space Administration.
 * All rights reserved.
 *
 * Symbolic Pathfinder (jpf-symbc) is licensed under the Apache License,
 * Version 2.0 (the "License"); you may not use this file except
 * in compliance with the License. You may obtain a copy of the License at
 *
 *        http://www.apache.org/licenses/LICENSE-2.0.
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

// package gov.nasa.jpf.symbc;


public class ExSymExeSuzetteTrue {
  public void test(int x, int y) {

    int v = method_a(x, y);

    if (v > 0) {
      { if (!(false)) throw new AssertionError(); }
      System.out.println("branch taken");

      int tmp = method_b(x); // orig method_b(x)

      if (tmp == x) // added
      System.out.println("inner branch taken"); // added
    }
  }

  public int method_a(int x, int y) {

    if (x > 10) return x;

    if (y > 10) return y;

    return 0;
  }

  public int method_b(int z) {

    if (z > 10) return z++;
    else return z--;
  }

  public static void entry(int nondet0) {

    ExSymExeSuzetteTrue ex = new ExSymExeSuzetteTrue();

    int arg = nondet0;
    if (arg < 0 || arg > 10) return;
    ex.test(arg, 0);
    // test(0,0);
  }
}
