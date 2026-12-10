// achates-fixture
// source: public:jpf-regression
// feature: ExSymExe20False
// compilers: javac, ecj
// milestone: M4
// method: entry(II)V
// verdict: REJECT
// reason: MUTABLE_STATIC, UNKNOWN_EXTERNAL
// evidence: static-write
// witness: ExSymExe20FalseDriver#run
// method: test(III)V
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL, UNSUPPORTED_INSN
// evidence: none

// Adapted by `achates adapt` (M4-T8b) from java/jpf-regression/ExSymExe20_false/Main.java of SV-Benchmarks (https://gitlab.com/sosy-lab/benchmarking/sv-benchmarks, commit 4722a2aeea224f89669edb1d4eba8a9bb8324f4c).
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


public class ExSymExe20False {
  static int field;
  static int field2;

  public static void entry(int nondet0, int nondet1) {
    int x = nondet0;
    if (x < 0) return;
    x = x % 3; /* we want to specify in an annotation that this
                                param should be symbolic */

    ExSymExe20False inst = new ExSymExe20False();
    field = nondet1;
    if (field < 0) return;
    field = field % 9;
    inst.test(x, field, field2);
    // test(x,x);
  }
  /* we want to let the user specify that this method should be symbolic */

  /*
   * test IF_ICMPLT, IADD & ISUB  bytecodes
   */
  public void test(int x, int z, int r) {
    System.out.println("Testing ExSymExe20");
    int y = 3;
    r = x + z;
    x = z - y;
    z = r;
    if (z >= x) System.out.println("branch FOO1");
    else System.out.println("branch FOO2");
    if (x >= r) System.out.println("branch BOO1");
    else {
      { if (!(false)) throw new AssertionError(); }
      System.out.println("branch BOO2");
    }

    // assert false;
  }
}

// Witness of the header's static-write evidence (M4-F2, not part of the upstream program): one run of `entry` that
// changes static state. It catches what `entry` throws, as a witness must return normally.
final class ExSymExe20FalseDriver {
  static void run() {
    try {
      ExSymExe20False.entry(7, 7);
    } catch (Throwable t) {
    }
  }
}
