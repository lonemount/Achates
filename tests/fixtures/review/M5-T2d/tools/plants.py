#!/usr/bin/env python3
"""Plants for the power of review/M5-T2d (by hand, not in the gate; tools/plants.sh runs them).

Each plant is one change to a copy of the branch's ClosureListing.java (frontend/jdkclosure, step 2 at df527746) that breaks one
clause of the redesigned E3: G's instructions, the method conditions, the natives, the clone, the resolution and access of an
invokestatic, the edges, the ordinals, the initialize facts, the row's verdict. The set must fail with every plant.

Usage: plants.py <ClosureListing.java> <plant>     rewrites the file in place; fails when the plant's text is not there once.
       plants.py --list                            the plant names, one per line.
"""
import sys

PLANTS = {
    # G's instructions
    "getstatic-in-g": ("Opcodes.ARRAYLENGTH, Opcodes.IRETURN,", "Opcodes.ARRAYLENGTH, Opcodes.GETSTATIC, Opcodes.IRETURN,"),
    "nop-in-g": ("case Opcodes.ICONST_M1, Opcodes.ICONST_0,", "case Opcodes.NOP, Opcodes.ICONST_M1, Opcodes.ICONST_0,"),
    "acmp-in-g": ("Opcodes.IFNULL, Opcodes.IFNONNULL, Opcodes.GOTO,", "Opcodes.IFNULL, Opcodes.IFNONNULL, Opcodes.GOTO, Opcodes.IF_ACMPEQ,"),
    "aaload-in-g": ("Opcodes.IALOAD, Opcodes.LALOAD,", "Opcodes.IALOAD, Opcodes.AALOAD, Opcodes.LALOAD,"),
    "fadd-in-g": ("Opcodes.IADD, Opcodes.LADD,", "Opcodes.IADD, Opcodes.FADD, Opcodes.LADD,"),
    "monitor-in-g": ("Opcodes.POP, Opcodes.POP2,", "Opcodes.POP, Opcodes.MONITORENTER, Opcodes.POP2,"),
    "jsr-in-g": ("Opcodes.TABLESWITCH, Opcodes.LOOKUPSWITCH,", "Opcodes.TABLESWITCH, Opcodes.LOOKUPSWITCH, Opcodes.JSR,"),
    "ldc-any": ("yield value instanceof Integer || value instanceof Long ? null", "yield !(value instanceof String) ? null"),
    "newarray-any": ("case Opcodes.T_BOOLEAN, Opcodes.T_BYTE, Opcodes.T_SHORT, Opcodes.T_CHAR, Opcodes.T_INT, Opcodes.T_LONG -> null;",
                     "case Opcodes.T_BOOLEAN, Opcodes.T_BYTE, Opcodes.T_SHORT, Opcodes.T_CHAR, Opcodes.T_INT, Opcodes.T_LONG, Opcodes.T_FLOAT -> null;"),
    "checkcast-any": ("case Opcodes.CHECKCAST -> primitiveArray(((TypeInsnNode) instruction).desc) ? null : describe(instruction);",
                      "case Opcodes.CHECKCAST -> null;"),
    "itf-static-in-g": ('case Opcodes.INVOKESTATIC -> ((MethodInsnNode) instruction).itf ? "invokestatic InterfaceMethodref" : null;',
                        "case Opcodes.INVOKESTATIC -> null;"),
    # the clone
    "clone-any-array": ('private static boolean primitiveArray(String type) { return type.matches("\\\\[+[ZBCSIJ]"); }',
                        'private static boolean primitiveArray(String type) { return type.startsWith("["); }'),
    "clone-any-desc": ('&& call.desc.equals("()Ljava/lang/Object;") ? null', "? null"),
    "clone-itf": ("yield !call.itf && primitiveArray(call.owner)", "yield primitiveArray(call.owner)"),
    # the method conditions and the natives
    "no-synchronized": ("else if ((method.access & Opcodes.ACC_SYNCHRONIZED) != 0) outside = \"synchronized\";", ""),
    "no-handler": ("else if (!method.tryCatchBlocks.isEmpty()) outside = \"exception-handler\";", ""),
    "any-native": ('return new Scan(id.equals(ARRAYCOPY) ? "System.arraycopy" : "outside-G native", Set.of(), Set.of());',
                   'return new Scan("System.arraycopy", Set.of(), Set.of());'),
    "arraycopy-by-name": ('id.equals(ARRAYCOPY) ? "System.arraycopy"', 'id.name().equals("arraycopy") ? "System.arraycopy"'),
    # resolution and access of an invokestatic
    "no-interface-check": ('if (JdkImage.isInterface(symbolic)) throw new IOException("Methodref names interface: " + call.owner);', ""),
    "no-class-access": ("if (!classAccessible(symbolic, caller)) throw", "if (false) throw"),
    "no-member-access": ("if (!memberAccessible(owner, access, caller)) throw", "if (false) throw"),
    "private-any": ("if ((access & Opcodes.ACC_PRIVATE) != 0) return nestHost(owner).equals(nestHost(caller));",
                    "if ((access & Opcodes.ACC_PRIVATE) != 0) return true;"),
    "protected-any": ("if ((access & Opcodes.ACC_PROTECTED) == 0) return false;", "if (true) return (access & Opcodes.ACC_PROTECTED) != 0;"),
    "no-superclass-search": ("            if (owner.parent() == null) break;\n        }", "            break;\n        }"),
    "symbolic-target": ("MethodId target = new MethodId(owner.name(), call.name, call.desc);",
                        "MethodId target = new MethodId(call.owner, call.name, call.desc);"),
    "instance-target-ok": ('if ((image.method(target).access & Opcodes.ACC_STATIC) == 0) reason = "invokestatic non-static " + target;\n'
                           "                    else calls.add(target);", "calls.add(target);"),
    # the edges, the ordinals, the verdict
    "no-edges-after-block": ("else calls.add(target);", "else if (outside == null) calls.add(target);"),
    "zero-based": ("            index++;\n            String reason", "            String reason"),
    "last-outside": ("if (outside == null && reason != null) outside =", "if (reason != null) outside ="),
    "root-only-verdict": ('admitted &= !scan.verdict().startsWith("outside-G");',
                          'if (id.equals(root)) admitted &= !scan.verdict().startsWith("outside-G");'),
    # the initialize facts
    "no-superclass-init": ("if (h.parent() != null) initializationClasses(h.parent(), result);", ""),
    "no-default-init": ("for (String iface : h.interfaces()) defaultInterfaces(iface, seen, result);", ""),
    "private-not-default": ("&& (e.getValue() & (Opcodes.ACC_STATIC | Opcodes.ACC_ABSTRACT)) == 0)) result.add(name);",
                            "&& (e.getValue() & (Opcodes.ACC_STATIC | Opcodes.ACC_ABSTRACT | Opcodes.ACC_PRIVATE)) == 0)) result.add(name);"),
    "direct-interfaces-only": ("        for (String parent : h.interfaces()) defaultInterfaces(parent, seen, result);\n", ""),
    "interface-root-supers": ("if (!JdkImage.isInterface(h)) {", "if (true) {"),
}


def main():
    if sys.argv[1] == "--list":
        print("\n".join(PLANTS))
        return 0
    path, plant = sys.argv[1], sys.argv[2]
    old, new = PLANTS[plant]
    text = open(path, encoding="utf-8").read()
    if text.count(old) != 1:
        print(f"plants.py: {plant}: the text is there {text.count(old)} times, not once", file=sys.stderr)
        return 1
    open(path, "w", encoding="utf-8").write(text.replace(old, new))
    return 0


if __name__ == "__main__":
    sys.exit(main())
