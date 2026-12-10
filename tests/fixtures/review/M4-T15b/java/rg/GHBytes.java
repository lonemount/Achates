package rg;

/** A stand-in: run.sh writes the bytes of GHSub here (base64) and compiles this file again (a method, so that GH does not inline it). */
final class GHBytes {
    static String sub() { return ""; }
}
