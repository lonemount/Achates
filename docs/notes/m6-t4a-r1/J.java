package probe;

abstract sealed class J1 permits J1a { J1() { super(); } }
final class J1a extends J1 { }
abstract sealed class J2 permits J2a { J2(int x) { this(x, 0L); } J2(int x, long y) { } }
final class J2a extends J2 { J2a() { super(5); } }
abstract sealed class J3 permits J3a { J3() { int k = 1; } }
final class J3a extends J3 { }
