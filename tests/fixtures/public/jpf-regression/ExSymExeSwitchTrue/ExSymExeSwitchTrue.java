// achates-fixture
// source: public:jpf-regression
// feature: ExSymExeSwitchTrue
// compilers: javac, ecj
// milestone: M4
// method: entry(I)V
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: test(I)V
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL, UNSUPPORTED_INSN
// evidence: none

// Adapted by `achates adapt` (M4-T8b) from java/jpf-regression/ExSymExeSwitch_true/Main.java of SV-Benchmarks (https://gitlab.com/sosy-lab/benchmarking/sv-benchmarks, commit 4722a2aeea224f89669edb1d4eba8a9bb8324f4c).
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


public class ExSymExeSwitchTrue {

  public static void entry(int nondet0) {
    int x = nondet0;
    if (x > 0) return;
    test(x);
  }
  /* we want to let the user specify that this method should be symbolic */

  public static void test(int x) {
    x = x + 1;

    //	  switch (x) {
    //	  case 0: System.out.println("branch Foo0"); break;
    //	  case 1: System.out.println("branch Foo1"); break;
    //	  default: System.out.println("default1"); break;
    //	  }

    switch (x) {
      case 2:
        System.out.println("branch Foo2");
        { if (!(false)) throw new AssertionError(); }
        break;
      case 3000:
        System.out.println("branch Foo3000");
        break;
      default:
        System.out.println("default2");
        break;
    }
  }
}
