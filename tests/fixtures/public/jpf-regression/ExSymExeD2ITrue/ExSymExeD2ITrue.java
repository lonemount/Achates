// achates-fixture
// source: public:jpf-regression
// feature: ExSymExeD2ITrue
// compilers: javac, ecj
// milestone: M4
// method: entry(D)V
// verdict: REJECT
// reason: FLOAT, UNKNOWN_EXTERNAL
// evidence: none
// method: test(D)V
// verdict: REJECT
// reason: FLOAT, UNKNOWN_EXTERNAL, UNSUPPORTED_INSN
// evidence: none

// Adapted by `achates adapt` (M4-T8b) from java/jpf-regression/ExSymExeD2I_true/Main.java of SV-Benchmarks (https://gitlab.com/sosy-lab/benchmarking/sv-benchmarks, commit 4722a2aeea224f89669edb1d4eba8a9bb8324f4c).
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


public class ExSymExeD2ITrue {

  public static void entry(double nondet0) {
    double x = nondet0;
    if (x >= 0.0 && x <= Integer.MAX_VALUE / 2) {
      ExSymExeD2ITrue inst = new ExSymExeD2ITrue();
      inst.test(x);
    }
  }

  public void test(double x) {

    int res = (int) ++x;
    if (res > 0) System.out.println("x >0");
    else {
      { if (!(false)) throw new AssertionError(); }
      System.out.println("x <=0");
    }
  }
}
