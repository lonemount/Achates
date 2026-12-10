import review2.*;
/** Runs the KN4 probes of round 2 on the JVM and prints what they return (expected/jvm2.txt): the value the model must agree with. */
public class Run2 {
  public static void main(String[] a) {
    F f = new F(new int[]{41, 2}, new int[]{7});
    System.out.println("F.nullStore -> " + f.nullStore() + ", v after: " + f.getV());
    f = new F(new int[]{43}, null);
    System.out.println("F.clearThenUse -> " + f.clearThenUse() + ", v after: " + f.getV());
    f = new F(new int[]{44}, null);
    System.out.println("F.nullStoreReread -> " + f.nullStoreReread());
    f = new F(new int[]{45}, null);
    System.out.println("F.clearThenReread -> " + f.clearThenReread());
    f = new F(new int[]{47, 1}, null);
    System.out.println("F.nullStoreJoin(true) -> " + f.nullStoreJoin(true) + ", v after: " + f.getV());
    f = new F(new int[]{48, 1}, null);
    System.out.println("F.nullStoreJoin(false) -> " + f.nullStoreJoin(false) + "  scalarStoreKeepsHold -> " + f.scalarStoreKeepsHold() + ", v[0] after: " + f.getV()[0]);
    f = new F(new int[]{49}, null);
    System.out.println("F.storeBack -> " + f.storeBack() + ", v[0] after: " + f.getV()[0]);
    f = new F(null, new int[]{3, 4});
    System.out.println("F.condMove(2) -> " + f.condMove(2) + ", v after length " + f.getV().length + "; condMove(0) -> " + f.condMove(0) + ", v after: " + f.getV() + "; twiceAcrossCall -> " + f.twiceAcrossCall());
    System.out.println("prevTestFirst(3) -> " + GroupsKt.prevTestFirst(3) + "  condAlloc(4) -> " + GroupsKt.condAlloc(4) + "  twoLocals(3) -> " + GroupsKt.twoLocals(3) + "  staleAssign(4) -> " + GroupsKt.staleAssign(4));
    System.out.println("copyTestParam([5],true) -> " + GroupsKt.copyTestParam(new int[]{5}, true) + "  (null,true) -> " + GroupsKt.copyTestParam(null, true) + "  ([5],false) -> " + GroupsKt.copyTestParam(new int[]{5}, false));
    System.out.println("reassign([1,2]) -> " + GroupsKt.reassign(new int[]{1, 2}) + "  (null) -> " + GroupsKt.reassign(null));
    System.out.println("passToWriter([1]) -> " + GroupsKt.passToWriter(new int[]{1}) + "  (null) -> " + GroupsKt.passToWriter(null));
    System.out.println("alenIdx([1,2,3], [[0],[0]]) -> " + GroupsKt.alenIdx(new int[]{1, 2, 3}, new int[][]{{0}, {0}}) + "  (null, ..) -> " + GroupsKt.alenIdx(null, new int[][]{{0}}));
    System.out.println("JGroups.usual(0) -> " + JGroups.usual(0) + "  usual(2) -> " + JGroups.usual(2) + "  caller(2) -> " + JGroups.caller(2) + "  JGroups.prevTestFirst(3) -> " + JGroups.prevTestFirst(3) + "  condAlloc(4) -> " + JGroups.condAlloc(4) + "  twoLocals(3) -> " + JGroups.twoLocals(3));
    JGroups j = new JGroups(); j.v = new int[]{46};
    System.out.println("JGroups.nullStore -> " + j.nullStore() + ", v after: " + j.v);
    System.out.println("MF.mfOne(null) -> " + MF.mfOne(null) + "  MF.mfTwo(null) -> " + MF.mfTwo(null) + "  MF.mfOne([1,2]) -> " + MF.mfOne(new int[]{1, 2}));
  }
}
