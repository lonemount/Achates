package q;

public final class In {
    int x;
    public In(int x) { this.x = x; }
    public int incr() { int t = x; x = t + 1; return t; }
}
