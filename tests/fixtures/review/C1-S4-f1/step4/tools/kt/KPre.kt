// Not a fixture: a driver input of tools/KtShapes4.java (kotlinc puts a try in a delegation call's argument before super(),
// with uninitializedThis spilled to a local and a handler that goes on to call super()).
package rv4k

open class Base(val v: Int)

class KThrow(a: IntArray) : Base(try { System.arraycopy(a, 0, a, 9, 1); 1 } catch (e: IndexOutOfBoundsException) { 2 })

class KCopy(a: IntArray) : Base(try { System.arraycopy(a, 0, a, 1, 1); 1 } catch (e: IndexOutOfBoundsException) { 2 })

object KDriver {
    @JvmStatic fun throwRun() { val a = intArrayOf(1, 2, 3); if (KThrow(a).v != 2 || a[1] != 2) throw AssertionError("throw") }
    @JvmStatic fun copyRun() { val a = intArrayOf(1, 2, 3); if (KCopy(a).v != 1 || a[1] != 1) throw AssertionError("copy") }
}
