// achates-fixture
// source: public:jpf-regression
// feature: ExSymExe12True
// compilers: javac, ecj
// milestone: M4
// method: entry(S)V
// verdict: REJECT
// reason: MUTABLE_STATIC, UNKNOWN_EXTERNAL
// evidence: static-write
// witness: ExSymExe12TrueDriver#run
// method: test(III)V
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL, UNSUPPORTED_INSN
// evidence: none

// Adapted by `achates adapt` (M4-T8b) from java/jpf-regression/ExSymExe12_true/Main.java of SV-Benchmarks (https://gitlab.com/sosy-lab/benchmarking/sv-benchmarks, commit 4722a2aeea224f89669edb1d4eba8a9bb8324f4c).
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


public class ExSymExe12True {
  static int field;
  static int field2;

  public static void entry(short nondet0) {
    int x = 3; /* we want to specify in an annotation that this param should be
                  symbolic */

    ExSymExe12True inst = new ExSymExe12True();
    field = 9;
    int arg = nondet0;
    if (arg < 0) return;
    inst.test(x, arg, field2);
    // test(x,x);
  }
  /* we want to let the user specify that this method should be symbolic */

  /*
   * test IF_ICMPGE, IADD & ISUB  bytecodes
   */
  public void test(int x, int z, int r) {
    System.out.println("Testing ExSymExe12");
    int y = 3;
    r = x + z;
    x = z - y;
    z = r;
    if (z < x) System.out.println("branch FOO1");
    else System.out.println("branch FOO2");
    if (x < r) System.out.println("branch BOO1");
    else {
      System.out.println("branch BOO2");
      { if (!(false)) throw new AssertionError(); }
    }

    // assert false;
  }
}

// Witness of the header's static-write evidence (M4-F2, not part of the upstream program): one run of `entry` that
// changes static state. It catches what `entry` throws, as a witness must return normally.
final class ExSymExe12TrueDriver {
  static void run() {
    try {
      ExSymExe12True.entry((short) 7);
    } catch (Throwable t) {
    }
  }
}
