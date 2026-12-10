// achates-fixture
// source: public:jpf-regression
// feature: ExDarkoTrue
// compilers: javac, ecj
// milestone: M4
// method: entry(II)V
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: unboxed(II)V
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL, UNSUPPORTED_INSN
// evidence: none
// method: boxed(II)V
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL, UNSUPPORTED_INSN
// evidence: none
// method: customBoxed(II)V
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL, UNSUPPORTED_INSN
// evidence: none

// Adapted by `achates adapt` (M4-T8b) from java/jpf-regression/ExDarko_true/Main.java of SV-Benchmarks (https://gitlab.com/sosy-lab/benchmarking/sv-benchmarks, commit 4722a2aeea224f89669edb1d4eba8a9bb8324f4c).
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


public class ExDarkoTrue {

  public static void entry(int nondet0, int nondet1) {
    int x = nondet0;
    int y = nondet1;
    if (x == y) return;
    new ExDarkoTrue().unboxed(x, y);
    new ExDarkoTrue().boxed(1, 2);
    new ExDarkoTrue().customBoxed(1, 2);
  }

  private void unboxed(int i, int j) {
    if (i == j) {
      { if (!(false)) throw new AssertionError(); }
      System.out.println("HIT");
    }
  }

  private void boxed(int i, int j) {
    if (new Integer(i).equals(new Integer(j))) {
      System.out.println("HIT");
    }
  }

  private void customBoxed(int i, int j) {
    if (new MyInteger(i).equals(new MyInteger(j))) {
      System.out.println("HIT");
    }
  }
}

class MyInteger {
  int value;

  public MyInteger(int value) {
    this.value = value;
  }

  @Override
  public boolean equals(Object obj) {
    if (obj == this) {
      return true;
    }
    if (!(obj instanceof MyInteger)) {
      return false;
    }
    MyInteger other = (MyInteger) obj;
    return this.value == other.value;
  }
}
