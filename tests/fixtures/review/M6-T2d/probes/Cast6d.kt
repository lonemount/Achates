package review6d

// run.sh --deep: kotlinc 2.4.20 writes the fourth L29 signature, Intrinsics.checkNotNull(Object, String), for a cast to a
// non-null type (finding F1: a trusted call whose reach the listing leaves out), beside the three others.
fun castArr(x: Any?): Int = (x as IntArray).size
fun bang(x: IntArray?): Int = x!!.size
fun param(x: IntArray): Int = x.size
fun plat(): String = System.getProperty("a")
