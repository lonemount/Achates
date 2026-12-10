#!/usr/bin/env python3
"""Plants for the power of review/M6-T2d and candidate repairs of its findings (by hand, not in the gate; tools/plants.sh runs them).

A plant is one change to a copy of the branch's frontend/jdkclosure sources (M6-T2d at 240172a9 in round 1; at 6b20137b, the
round-1 repairs 57b40d48 merged, in round 2; at 16576d5c in round 3) that breaks one clause of the listing's second root set or its Kotlin facts: the jar's
facts under CP1 to CP4, the access of a jar class to the image, the order image-then-jar, the initializer facts, the reach's walk
and census, the tables; round 2 adds "revert-F1" to "revert-F4", each undoing one round-1 repair. The set must show a FAIL that the
unchanged copy does not. A repair ("fix-...") is the reviewer's candidate for a finding: it must clear that finding's FAIL lines and
no others. Round 1's fix-F1 to fix-F4 and fix-all apply to 240172a9 only, round 2's fix-F5, fix-F6 and fix-all2 (both) to
6b20137b only (--list leaves them out). Round 3 (on 16576d5c, the F5/F6 repairs 4b4bbba1 merged) adds "revert-F5" and
"revert-F6", each undoing one round-2 repair (revert-F5 both of its places: the reader's package rule and the linker's boot
packages, as the linker alone also refuses F5's split packages), and "fix-F7": the nest host that G reads for a private
call's access is a class the pinned JVM must derive (here: JarLinker links it, which stops the render when it does not).
Round 4 (on bc299e7e, the F7 repair 13661b3e merged) adds "revert-F7", undoing that repair (its comment and its call);
fix-F7 applies to 16576d5c only and --list leaves it out.
M6-T2d-f1 (its reviewer step, on 87e097fe9) moved L29's signatures to ModelRoots.l29() and the KS4 constructors to
LibraryRoots (ModelRoots.reach(JdkImage)): "revert-F1" is ported there, the same eleven roots of round 1 (L29's three, one
constructor); the other plants apply as they were.

Usage: plants.py <source dir> <plant>     rewrites the files in place; fails when a plant's text is not there once.
       plants.py --list                   the plant names, one per line.
"""
import sys

KS4 = ["kotlin/NoWhenBranchMatchedException\", \"<init>\", \"(Ljava/lang/String;)V",
       "kotlin/KotlinNothingValueException\", \"<init>\", \"()V", "kotlin/KotlinNothingValueException\", \"<init>\", \"(Ljava/lang/String;)V",
       "kotlin/UninitializedPropertyAccessException\", \"<init>\", \"()V",
       "kotlin/UninitializedPropertyAccessException\", \"<init>\", \"(Ljava/lang/String;)V",
       "kotlin/KotlinNullPointerException\", \"<init>\", \"()V", "kotlin/KotlinNullPointerException\", \"<init>\", \"(Ljava/lang/String;)V",
       "kotlin/io/ReadAfterEOFException\", \"<init>\", \"(Ljava/lang/String;)V"]

FIX_F1 = [("ModelRoots.java",
           '        roots.add(new MethodId("kotlin/NoWhenBranchMatchedException", "<init>", "()V"));\n',
           '        roots.add(new MethodId("kotlin/NoWhenBranchMatchedException", "<init>", "()V"));\n'
           '        roots.add(new MethodId("kotlin/jvm/internal/Intrinsics", "checkNotNull", "(Ljava/lang/Object;Ljava/lang/String;)V"));\n'
           + "".join(f'        roots.add(new MethodId("{k}"));\n' for k in KS4))]
FIX_F2 = [("JdkImage.java",
           "                Map.copyOf(methods), node.nestHostClass,\n"
           "                node.nestMembers == null ? List.of() : List.copyOf(node.nestMembers), module);",
           "                Map.copyOf(methods), (node.version & 0xffff) < 55 ? null : node.nestHostClass,\n"
           "                node.nestMembers == null || (node.version & 0xffff) < 55 ? List.of() : List.copyOf(node.nestMembers), module);")]
FIX_F3 = [("KotlinReach.java",
           "                } else if (insn instanceof InvokeDynamicInsnNode dynamic) {",
           "                } else if (insn instanceof LdcInsnNode ldc && ldc.cst instanceof org.objectweb.asm.ConstantDynamic cd) {\n"
           "                    indy.add(\"constant \" + cd.getName() + cd.getDescriptor() + \" <- \" + from);\n"
           "                } else if (insn instanceof InvokeDynamicInsnNode dynamic) {")]
FIX_F4 = [("KotlinReach.java",
           "        if (target == null) throw new IOException(\"unresolved reach call: \" + owner + \"#\" + call.name + call.desc);",
           "        if (target == null) throw new IOException(\"unresolved reach call: \" + owner + \"#\" + call.name + call.desc);\n"
           "        if (target.owner().equals(\"java/lang/ClassLoader\") && call.name.equals(\"loadClass\"))\n"
           "            reflective.add(owner + \"#\" + call.name + call.desc + \" <- \" + from);")]

# Round 2, against 6b20137b.
KS4_LOOP = (
    "        // KS4's five modeled classes, with the L35 constructors declared at the pin.\n"
    "        for (String owner : List.of(\"kotlin/NoWhenBranchMatchedException\", \"kotlin/KotlinNothingValueException\",\n"
    "                \"kotlin/UninitializedPropertyAccessException\", \"kotlin/KotlinNullPointerException\")) {\n"
    "            roots.add(new MethodId(owner, \"<init>\", \"()V\"));\n"
    "            roots.add(new MethodId(owner, \"<init>\", \"(Ljava/lang/String;)V\"));\n"
    "        }\n"
    "        roots.add(new MethodId(\"kotlin/io/ReadAfterEOFException\", \"<init>\", \"(Ljava/lang/String;)V\"));\n")
# M6-T2d-f1: L29's list is ModelRoots.l29() and KS4's constructors are LibraryRoots'; revert-F1 undoes the same round-1 repair there.
REVERT_F1 = [("ModelRoots.java",
              "                new MethodId(\"kotlin/jvm/internal/Intrinsics\", \"checkNotNull\", \"(Ljava/lang/Object;Ljava/lang/String;)V\"),\n", ""),
             ("ModelRoots.java", "        roots.addAll(LibraryRoots.constructors(image));\n",
              "        roots.add(new MethodId(\"kotlin/NoWhenBranchMatchedException\", \"<init>\", \"()V\"));\n")]
REVERT_F2 = [("JdkImage.java", "        boolean nests = (node.version & 0xffff) >= 55;\n", "        boolean nests = true;\n")]
REVERT_F3 = [("KotlinReach.java",
              "                } else if (insn instanceof LdcInsnNode ldc && ldc.cst instanceof ConstantDynamic dynamic) {\n"
              "                    indy.add(\"constant \" + dynamic.getName() + dynamic.getDescriptor() + \" <- \" + from);\n", ""),
             ("ClosureListing.java", "                if (ldc.cst instanceof org.objectweb.asm.ConstantDynamic) indy++;\n", "")]
REVERT_F4 = [("KotlinReach.java",
              "        if (target.owner().equals(\"java/lang/ClassLoader\") && call.name.equals(\"loadClass\")) {\n"
              "            reflective.add(owner + \"#\" + call.name + call.desc + \" <- \" + from);\n"
              "        }\n", "")]
FIX_F5 = [("JdkImage.java", "        if (node == null && kotlin != null) {\n",
           "        if (node == null && kotlin != null && !synthetic) {\n"
           "            // F5: the application loader asks a package of a module of the boot layer from that module alone.\n"
           "            int cut = name.lastIndexOf('/');\n"
           "            String pkg = cut < 0 ? \"\" : name.substring(0, cut).replace('/', '.');\n"
           "            for (Module m : ModuleLayer.boot().modules()) {\n"
           "                if (m.getPackages().contains(pkg)) throw new IOException(\"no class-path class in \" + m.getName() + \"'s package: \" + name);\n"
           "            }\n"
           "            if (name.startsWith(\"java/\")) throw new IOException(\"no class-path class in java.*: \" + name);\n"
           "        }\n"
           "        if (node == null && kotlin != null) {\n")]
FIX_F6 = [("KotlinJar.java", "    final Map<String, ClassNode> classes = new TreeMap<>();\n",
           "    final Map<String, ClassNode> classes = new TreeMap<>();\n    final Map<String, byte[]> entryBytes = new TreeMap<>();\n"),
          ("KotlinJar.java", "                    if (classes.putIfAbsent(expected, node) != null) throw",
           "                    entryBytes.putIfAbsent(expected, raw);\n                    if (classes.putIfAbsent(expected, node) != null) throw"),
          ("JdkImage.java", "    static boolean isInterface(Header h) {",
           "    private ClassLoader app;\n"
           "    /** F6: a class of the jar that G reads is one the pinned JVM derives and links (not initialized). */\n"
           "    void link(String name) throws IOException {\n"
           "        if (synthetic || kotlin == null || !isJarClass(name)) return;\n"
           "        if (app == null) {\n"
           "            java.util.Set<String> boot = new java.util.HashSet<>();\n"
           "            for (Module m : ModuleLayer.boot().modules()) boot.addAll(m.getPackages());\n"
           "            Map<String, byte[]> jar = kotlin.entryBytes;\n"
           "            app = new ClassLoader(\"closure-app\", ClassLoader.getPlatformClassLoader()) {\n"
           "                @Override protected Class<?> loadClass(String n, boolean resolve) throws ClassNotFoundException {\n"
           "                    synchronized (getClassLoadingLock(n)) {\n"
           "                        Class<?> k = findLoadedClass(n);\n"
           "                        if (k != null) return k;\n"
           "                        String pkg = n.lastIndexOf('.') < 0 ? \"\" : n.substring(0, n.lastIndexOf('.'));\n"
           "                        if (boot.contains(pkg)) return getParent().loadClass(n);\n"
           "                        try { return getParent().loadClass(n); } catch (ClassNotFoundException e) { }\n"
           "                        byte[] b = jar.get(n.replace('.', '/'));\n"
           "                        if (b == null) throw new ClassNotFoundException(n);\n"
           "                        return defineClass(n, b, 0, b.length);\n"
           "                    }\n"
           "                }\n"
           "            };\n"
           "        }\n"
           "        try { Class.forName(name.replace('/', '.'), false, app).getDeclaredMethods(); }\n"
           "        catch (LinkageError | ClassNotFoundException | SecurityException e) {\n"
           "            throw new IOException(\"the pinned JVM cannot derive or link \" + name + \": \" + e);\n"
           "        }\n"
           "    }\n\n"
           "    static boolean isInterface(Header h) {"),
          ("ClosureListing.java", "                Scan scan = scans.get(id);\n",
           "                image.link(id.owner());\n                Scan scan = scans.get(id);\n"),
          ("ClosureListing.java", "        if (JdkImage.isInterface(symbolic)) throw new IOException(\"Methodref names interface: \" + call.owner);\n",
           "        if (JdkImage.isInterface(symbolic)) throw new IOException(\"Methodref names interface: \" + call.owner);\n"
           "        image.link(call.owner);\n")]
# Round 3, against 16576d5c.
# M6-T2d-f1 round 3 (a84636ae7): JarLinker asks the program's layer once (boolean boot) and sends any other name to the jar; the
# revert keeps round 3's meaning: a boot-layer name the image lacks falls back to the jar.
REVERT_F5 = [("JdkImage.java", "            if (!JarLinker.allowsJarClass(name)) {\n", "            if (false) {\n"),
             ("JarLinker.java", "                if (boot) return getParent().loadClass(name);\n",
              "                if (boot) {\n"
              "                    try { return getParent().loadClass(name); } catch (ClassNotFoundException absentFromImage) { /* revert-F5 */ }\n"
              "                }\n")]
REVERT_F6 = [("JdkImage.java", "        if (!synthetic && kotlin != null && isJarClass(name)) kotlin.link(name);\n", "")]
FIX_F7 = [("ClosureListing.java", "        JdkImage.Header host = image.header(member.nestHost());\n",
           "        JdkImage.Header host = image.header(member.nestHost());\n"
           "        // F7: JVMS 5.4.4 resolves the host (5.4.3.1); a class of the jar must be one the pinned JVM derives.\n"
           "        image.linkJarClass(host.name());\n")]
# Round 4, against bc299e7e.
REVERT_F7 = [("ClosureListing.java", "        // Private access relies on the JVM being able to resolve this host, too.\n"
              "        image.linkJarClass(host.name());\n", "")]
# The fixes of earlier rounds, whose text the repairs replaced.
RETIRED = {"fix-F1", "fix-F2", "fix-F3", "fix-F4", "fix-all", "fix-F5", "fix-F6", "fix-all2", "fix-F7"}

PLANTS = {
    # the jar's facts (KotlinJar)
    "no-wrong-name-stop": [("KotlinJar.java", "if (duplicate != 0 || wrongName != 0) throw", "if (duplicate != 0) throw")],
    "versioned-as-root": [("KotlinJar.java", "                        versioned++;\n                        continue;\n",
                           "                        versioned++;\n")],
    "no-class-path-fact": [("KotlinJar.java", 'new String[]{"Class-Path", "Multi-Release", "Implementation-Version"}',
                            'new String[]{"Multi-Release", "Implementation-Version"}')],
    "no-duplicate-fact": [("KotlinJar.java", 'if (!names.add(name)) { facts.add("kotlin-duplicate " + quoted(name)); duplicate++; }',
                           "names.add(name);")],
    # resolution and access with the jar (ClosureListing, JdkImage)
    "jar-access-any": [("ClosureListing.java",  # M6-T2d-f1 round 3: the jar's access reads ProgramBootLayer (a84636ae7)
                        "if (caller.module().equals(\"kotlin-stdlib\")) return layer.hasModule(target.module()) && layer.isExported(target.module(), pkg);",
                        "if (caller.module().equals(\"kotlin-stdlib\")) return true;")],
    "jar-first": [("JdkImage.java", "        if (node == null && !synthetic) {", "        if (kotlin != null && kotlin.classes.containsKey(name)) {\n"
                   "            node = kotlin.classes.get(name);\n            module = \"kotlin-stdlib\";\n        }\n"
                   "        if (node == null && !synthetic) {")],
    # the initializer facts (ClosureListing)
    "no-g-initializer-facts": [("ClosureListing.java",
                                "                if (image.kotlin() != null && ModelRoots.kotlin().contains(root)) initializerFacts(row, owner, facts);\n",
                                "")],
    "strings-not-counted": [("ClosureListing.java", "                if (ldc.cst instanceof String) strings++;\n", "")],
    # the reach (KotlinReach)
    "no-dispatch": [("KotlinReach.java", "                if (image.header(sub).methods().containsKey(call.name + call.desc)) add(new MethodId(sub, call.name, call.desc));\n", "")],
    "no-image-overrides": [("KotlinReach.java", "                overrides.add(id);\n                add(id);\n", "                overrides.add(id);\n")],
    "no-super-init": [("KotlinReach.java", "            if (node.superName != null) init(node.superName);\n", "")],
    "no-field-init": [("KotlinReach.java", "                    init(fieldOwner(field.owner, field.name, field.desc, new HashSet<>()));\n", "")],
    "no-static-call-init": [("KotlinReach.java", "        if (call.getOpcode() == Opcodes.INVOKESTATIC) init(target.owner());\n", "")],
    "no-forname": [("KotlinReach.java", 'if (owner.equals("java/lang/Class") && (call.name.equals("forName") || call.name.equals("newInstance"))',
                    'if (owner.equals("java/lang/Class") && call.name.equals("newInstance")')],
    "no-indy": [("KotlinReach.java", '                    indy.add(dynamic.name + dynamic.desc + " <- " + from);\n', "")],
    "no-class-constants": [("KotlinReach.java", "(ldc.cst instanceof String || ldc.cst instanceof Type)", "ldc.cst instanceof String")],
    # the tables (ModelRoots)
    "drop-j-row": [("ModelRoots.java", '        roots.add(new MethodId("java/lang/Integer", "toUnsignedLong", "(I)J"));\n', "")],
    "drop-k-row": [("ModelRoots.java", '                new MethodId("kotlin/UByte", "constructor-impl", "(B)B"),\n', "")],
    # candidate repairs of the findings
    "fix-F1": FIX_F1,
    "fix-F2": FIX_F2,
    "fix-F3": FIX_F3,
    "fix-F4": FIX_F4,
    "fix-all": FIX_F1 + FIX_F2 + FIX_F3 + FIX_F4,
    # round 2: each round-1 repair undone, and the candidate repairs of F5 and F6
    "revert-F1": REVERT_F1,
    "revert-F2": REVERT_F2,
    "revert-F3": REVERT_F3,
    "revert-F4": REVERT_F4,
    "fix-F5": FIX_F5,
    "fix-F6": FIX_F6,
    "fix-all2": FIX_F5 + FIX_F6,
    # round 3: each round-2 repair undone, and the candidate repair of F7
    "revert-F5": REVERT_F5,
    "revert-F6": REVERT_F6,
    "fix-F7": FIX_F7,
    # round 4: the round-3 repair undone
    "revert-F7": REVERT_F7,
}


def main():
    if sys.argv[1] == "--list":
        print("\n".join(p for p in PLANTS if p not in RETIRED))
        return 0
    src, plant = sys.argv[1], sys.argv[2]
    for name, old, new in PLANTS[plant]:
        path = f"{src}/{name}"
        text = open(path, encoding="utf-8").read()
        if text.count(old) != 1:
            print(f"plants.py: {plant}: the text is in {name} {text.count(old)} times, not once", file=sys.stderr)
            return 1
        open(path, "w", encoding="utf-8").write(text.replace(old, new))
    return 0


if __name__ == "__main__":
    sys.exit(main())
