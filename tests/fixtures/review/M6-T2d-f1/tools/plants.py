#!/usr/bin/env python3
"""Plants for the power of review/M6-T2d-f1 and the candidate repair of its finding (by hand, not in the gate; tools/plants.sh runs them).

A plant is one change to a copy of the branch's frontend/jdkclosure sources (M6-T2d-f1 at 87e097fe9 in round 1, 1e7261eee in round 2,
a84636ae7 in round 3, 0012400da in round 4, 4f2b98f7a in round 5) that breaks one clause of this task: KS4's constructors read through
the lifter's function on the jar alone (LibraryRoots), N9's stop (KotlinReach.callerObjects), F1's stop (JdkImage.header), F2's reading of
the program's boot layer, F3's allow-list of the renderer's arguments (RendererArguments), or F4's link child (LinkProcess, LinkChild).
The set must show a FAIL line that the unchanged copy does not.
Round 3's "fix-F3" is retired (round 4): the branch repaired F3 in another form (RendererArguments, the person's choice), where its
text no longer applies; "module-option-any" widens the module options' pattern. "revert-F3" takes out the renderer's two calls
(round 5: ClosureListing.render and LinkProcess.link; round 4's second call, in JarLinker.link, now runs in the child, on the child's
own arguments, which are listed by construction, so it stays).
Round 4's "fix-F4" is retired (round 5): the branch repaired F4 in another form (the link in a child JVM, the person's choice), where
it has nothing left to repair. "revert-F4" puts the link back in the renderer's JVM (KotlinJar holds a JarLinker, round 4's code);
"child-java-from-path", "child-env-kept", "child-cwd-kept", "child-args-export" and "no-escape" each undo one clause of the child's form
or protocol.
Equivalent since round 5, so not listed (EQUIVALENT below): "linker-parent-first" (the child's own layer is the default one, which holds
no module outside the program's layer for its parent to answer from).
Round 1's "fix-F1" is the branch's code since 1e7261eee (its condition, the builder's message); "revert-F1" takes it out again.
Round 2's "fix-F2" is the branch's code since a84636ae7 in the builder's form (ProgramBootLayer); "revert-F2" puts JarLinker's boot
packages back on the renderer's ModuleLayer.boot(), "revert-O4" N10's access for the jar, and "linker-parent-first" undoes the
repair's change beyond fix-F2 (JarLinker asks its parent first for a name outside the program's layer).
Round 1's "naive-F1" (LibraryRoots without its skip of a name the image wins) was shown to be no repair of F1; on the branch it is the
plant "roots-image-names", since the skip is reached only for java/ and boot-layer names, which it roots where the branch stops.
Not a plant: KotlinReach's "writes the slot" branch made dead ("if (write)" to "if (false)") stops the same programs, since a store or
an iinc of the slot is also a use other than an aload followed by a null test (the next clause); only the message differs.

Usage: plants.py <source dir> <plant>     rewrites the files in place; fails when a plant's text is not there once.
       plants.py --list                   the plant names, one per line (the candidate repairs last).
"""
import sys

FIVE = ('Set.of("kotlin/NoWhenBranchMatchedException", "kotlin/KotlinNothingValueException", '
        '"kotlin/UninitializedPropertyAccessException", "kotlin/KotlinNullPointerException", "kotlin/io/ReadAfterEOFException")')

PLANTS = {
    # KS4's constructors (LibraryRoots)
    "roots-five": [("LibraryRoots.java", "modeled = LibraryExceptions.modeled(path, internal.replace('/', '.'));",
                    "boolean asked = LibraryExceptions.modeled(path, internal.replace('/', '.')); modeled = " + FIVE + ".contains(internal);")],
    "roots-no-string": [("LibraryRoots.java", 'Set.of("()V", "(Ljava/lang/String;)V")', 'Set.of("()V")')],
    "roots-all": [("LibraryRoots.java", "            if (!modeled) continue;\n", "")],
    # N9 (KotlinReach)
    "no-n9": [("KotlinReach.java", "            callerObjects(root); // N9: stops before the root joins the reach\n", "")],
    "n9-next-any": [("KotlinReach.java",
                     "return next != null && (next.getOpcode() == Opcodes.IFNULL || next.getOpcode() == Opcodes.IFNONNULL);",
                     "return next != null;")],
    "n9-skip-to-test": [("KotlinReach.java", "while (next != null && next.getOpcode() < 0) next = next.getNext();",
                         "while (next != null && next.getOpcode() != Opcodes.IFNULL && next.getOpcode() != Opcodes.IFNONNULL) next = next.getNext();")],
    "n9-final-any": [("KotlinReach.java", "        return (image.header(internalName).access() & Opcodes.ACC_FINAL) != 0;",
                      "        return true;")],
    "n9-receiver-exempt": [("KotlinReach.java", 'if (!root.name().equals("<init>") && !finalClass(root.owner()))', "if (false)")],
    "n9-ctor-exempt": [("KotlinReach.java", "        if (open.isEmpty()) return;\n",
                        '        if (open.isEmpty() || root.name().equals("<init>")) return;\n')],
    "n9-arrays-closed": [("KotlinReach.java", "boolean array = type.getSort() == Type.ARRAY;", "boolean array = false;")],
    "roots-image-names": [("LibraryRoots.java",
                  "            if (!image.isJarClass(internal)) continue; // the image wins even for a duplicate jar name\n", "")],
    # F1's stop (JdkImage.header, round 2)
    "revert-F1": [("JdkImage.java",
                   "if (node != null && kotlin != null && kotlin.classes.containsKey(name) && JarLinker.allowsJarClass(name)) {",
                   "if (false) {")],
    # F2's repair (round 3): the program's boot layer (ProgramBootLayer) for every reader of it
    "revert-F2": [("JarLinker.java",
                   "        return ProgramBootLayer.get().hasPackage(dot < 0 ? \"\" : binaryName.substring(0, dot));\n",
                   "        String pkg = dot < 0 ? \"\" : binaryName.substring(0, dot);\n"
                   "        return ModuleLayer.boot().modules().stream().anyMatch(m -> m.getPackages().contains(pkg));\n")],
    "revert-O4": [("ClosureListing.java",
                   "        if (caller.module().equals(\"kotlin-stdlib\")) return layer.hasModule(target.module()) && layer.isExported(target.module(), pkg);\n",
                   "        if (caller.module().equals(\"kotlin-stdlib\")) {\n"
                   "            Module destination = ModuleLayer.boot().findModule(target.module()).orElse(null);\n"
                   "            return destination != null && destination.isExported(pkg);\n"
                   "        }\n")],
    # F3's repair (round 4): the renderer's arguments on the lifter's allow-list, plus the two module options
    "revert-F3": [("ClosureListing.java", "        RendererArguments.require();\n", ""),
                  ("LinkProcess.java", "        RendererArguments.require();\n", "")],
    "module-option-any": [("RendererArguments.java",
                   'Pattern.compile("--(?:add|limit)-modules=" + MODULES);', 'Pattern.compile("--[a-z-]+=" + MODULES);')],
    # F4's repair (round 5): the link in a child JVM of the program's run's form
    "revert-F4": [("KotlinJar.java", "    private final LinkProcess linker;\n", "    private final JarLinker linker;\n"),
                  ("KotlinJar.java", "        linker = new LinkProcess(bytes);\n", "        linker = new JarLinker(bytes);\n"),
                  ("KotlinJar.java", "    void endLinks() throws IOException { linker.close(); }\n", "    void endLinks() throws IOException { }\n"),
                  ("KotlinJar.java", "    LinkProcess linkProcess() { return linker; }\n", "    LinkProcess linkProcess() { return null; }\n")],
    "child-java-from-path": [("LinkProcess.java", 'command.add(Path.of(System.getProperty("java.home"), "bin", "java").toString());',
                              'command.add("java");')],
    "child-env-kept": [("LinkProcess.java", "        builder.environment().keySet().removeAll(OPTION_VARIABLES);\n", "")],
    "child-cwd-kept": [("LinkProcess.java", "new ProcessBuilder(command).directory(directory.toFile()).redirectError(errors.toFile());",
                        "new ProcessBuilder(command).redirectError(errors.toFile());")],
    "child-args-export": [("LinkProcess.java", 'List.of("-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC", "-XX:-UsePerfData");',
                           'List.of("-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC", "-XX:-UsePerfData", "--add-exports=java.base/sun.security.util=ALL-UNNAMED");'),
                          ("JarLinker.java", "        RendererArguments.require();\n", "")],
    "no-escape": [("LinkChild.java", "    static String escape(String field) {\n", "    static String escape(String field) {\n        if (true) return field;\n")],
}
# Equivalent mutants since round 5 (4f2b98f7a), not listed: the link runs in the child, whose own layer is the default one.
EQUIVALENT = {
    "linker-parent-first": [("JarLinker.java",
                   "                byte[] bytes = entries.get(name.replace('.', '/'));\n"
                   "                if (bytes == null) throw new ClassNotFoundException(name);\n"
                   "                loaded = defineClass(name, bytes, 0, bytes.length);\n",
                   "                try {\n"
                   "                    loaded = getParent().loadClass(name);\n"
                   "                } catch (ClassNotFoundException absentFromImage) {\n"
                   "                    byte[] bytes = entries.get(name.replace('.', '/'));\n"
                   "                    if (bytes == null) throw new ClassNotFoundException(name, absentFromImage);\n"
                   "                    loaded = defineClass(name, bytes, 0, bytes.length);\n"
                   "                }\n")],
}
# Earlier candidates: round 1's fix-F1 is the branch's code since 1e7261eee, round 2's fix-F2 since a84636ae7; round 3's fix-F3 is
# superseded by the branch's RendererArguments (0012400da) and no longer applies to its text; round 4's fix-F4 by the branch's link
# child (4f2b98f7a), where it has nothing left to repair. Not listed.
RETIRED = {
    "fix-F4": [("JarLinker.java",
                "            Class.forName(internalName.replace('/', '.'), false, this).getDeclaredMethods();\n",
                "            Class.forName(internalName.replace('/', '.'), false, this).getDeclaredMethods();\n"
                "            programExports(getUnnamedModule());\n"),
               ("JarLinker.java",
                "    void link(String internalName) throws IOException {\n",
                "    // F4 (round 4): what the link read is this JVM's boot layer; its exports to the linker's unnamed module must be the program's.\n"
                "    // The arguments do not show them all: a main jar's manifest (Add-Exports, Add-Opens) and an agent (Launcher-Agent-Class) set\n"
                "    // them too, and an agent may do so while the link runs, so they are read after it.\n"
                "    private static void programExports(Module unnamed) throws IOException {\n"
                "        ProgramBootLayer layer = ProgramBootLayer.get();\n"
                "        for (Module module : ModuleLayer.boot().modules()) {\n"
                "            if (!layer.hasModule(module.getName())) continue;\n"
                "            for (String pkg : module.getPackages()) {\n"
                "                if (module.isExported(pkg, unnamed) && !layer.isExported(module.getName(), pkg)) {\n"
                "                    throw new IOException(\"this JVM exports \" + module.getName() + \"/\" + pkg + \" to the linker's unnamed module and \"\n"
                "                            + \"the program's boot layer does not: a link here is not the pinned JVM's\");\n"
                "                }\n"
                "            }\n"
                "        }\n"
                "    }\n"
                "\n"
                "    void link(String internalName) throws IOException {\n")],
    "fix-F3": [("JarLinker.java",
                "        if (linked.contains(internalName)) return;\n        try {\n",
                "        if (linked.contains(internalName)) return;\n        programLinks(getUnnamedModule());\n        try {\n"),
               ("JarLinker.java",
                "    void link(String internalName) throws IOException {\n",
                "    // F3 (round 3): a link runs in this JVM, against its boot layer, so that layer must be the program's in what a link reads:\n"
                "    // the packages its modules export to an unnamed module (--add-exports and --add-opens change them) and its modules' classes\n"
                "    // (--patch-module and --upgrade-module-path change them). Otherwise the render stops: the lifter trusts no such JVM either.\n"
                "    private static String renderer;\n"
                "\n"
                "    private static synchronized void programLinks(Module unnamed) throws IOException {\n"
                "        if (renderer == null) {\n"
                "            ProgramBootLayer layer = ProgramBootLayer.get();\n"
                "            String problem = \"\";\n"
                "            for (Module module : ModuleLayer.boot().modules()) {\n"
                "                if (!layer.hasModule(module.getName())) continue;\n"
                "                for (String pkg : module.getPackages()) {\n"
                "                    if (module.isExported(pkg, unnamed) != layer.isExported(module.getName(), pkg)) {\n"
                "                        problem = \"it exports \" + module.getName() + \"/\" + pkg + \" to an unnamed module and the program's does not\";\n"
                "                    }\n"
                "                }\n"
                "            }\n"
                "            for (String argument : java.lang.management.ManagementFactory.getRuntimeMXBean().getInputArguments()) {\n"
                "                if (argument.startsWith(\"--patch-module\") || argument.startsWith(\"--upgrade-module-path\")) {\n"
                "                    problem = \"it was started with \" + argument;\n"
                "                }\n"
                "            }\n"
                "            renderer = problem;\n"
                "        }\n"
                "        if (!renderer.isEmpty()) throw new IOException(\"this JVM's boot layer is not the program's for a link: \" + renderer);\n"
                "    }\n"
                "\n"
                "    void link(String internalName) throws IOException {\n")],
    "fix-F2": [("JarLinker.java",
                "    private static final Set<String> BOOT_PACKAGES = ModuleLayer.boot().modules().stream()\n"
                "            .flatMap(module -> module.getPackages().stream()).collect(Collectors.toUnmodifiableSet());\n",
                "    // F2: the boot layer of the pinned JVM's class-path run (JEP 261's default roots from the image, resolved and bound), never\n"
                "    // this renderer's own, which --add-modules or --limit-modules in JAVA_OPTS change.\n"
                "    private static final Set<String> BOOT_PACKAGES = defaultBootPackages();\n"
                "\n"
                "    private static Set<String> defaultBootPackages() {\n"
                "        var system = java.lang.module.ModuleFinder.ofSystem();\n"
                "        Set<String> roots = new HashSet<>();\n"
                "        for (var reference : system.findAll()) {\n"
                "            var descriptor = reference.descriptor();\n"
                "            if (doNotResolveByDefault(descriptor.name())) continue;\n"
                "            if (descriptor.exports().stream().anyMatch(e -> !e.isQualified())) roots.add(descriptor.name());\n"
                "        }\n"
                "        return java.lang.module.Configuration.empty().resolveAndBind(system, java.lang.module.ModuleFinder.of(), roots).modules()\n"
                "                .stream().flatMap(m -> m.reference().descriptor().packages().stream()).collect(Collectors.toUnmodifiableSet());\n"
                "    }\n"
                "\n"
                "    private static boolean doNotResolveByDefault(String module) {\n"
                "        try {\n"
                "            var jrt = java.nio.file.FileSystems.getFileSystem(java.net.URI.create(\"jrt:/\"));\n"
                "            byte[] info = java.nio.file.Files.readAllBytes(jrt.getPath(\"/modules\", module, \"module-info.class\"));\n"
                "            int[] flags = {0};\n"
                "            org.objectweb.asm.Attribute resolution = new org.objectweb.asm.Attribute(\"ModuleResolution\") {\n"
                "                @Override protected org.objectweb.asm.Attribute read(org.objectweb.asm.ClassReader reader, int offset, int length,\n"
                "                        char[] buffer, int codeOffset, org.objectweb.asm.Label[] labels) {\n"
                "                    flags[0] = reader.readUnsignedShort(offset);\n"
                "                    return this;\n"
                "                }\n"
                "            };\n"
                "            new org.objectweb.asm.ClassReader(info).accept(new org.objectweb.asm.ClassVisitor(org.objectweb.asm.Opcodes.ASM9) {},\n"
                "                    new org.objectweb.asm.Attribute[]{resolution}, 0);\n"
                "            return (flags[0] & 1) != 0; // DO_NOT_RESOLVE_BY_DEFAULT\n"
                "        } catch (IOException e) {\n"
                "            throw new java.io.UncheckedIOException(e);\n"
                "        }\n"
                "    }\n")],
    "fix-F1": [("JdkImage.java", "        if (node == null && kotlin != null) {\n",
                "        if (node != null && kotlin != null && kotlin.classes.containsKey(name) && JarLinker.allowsJarClass(name)) {\n"
                "            // F1: outside java/ and the boot layer's packages the pinned JVM's application loader reads the jar's class.\n"
                "            throw new IOException(\"jar class that \" + module + \" (outside the boot layer) also holds: \" + name);\n"
                "        }\n"
                "        if (node == null && kotlin != null) {\n")],
}


def main():
    if sys.argv[1] == "--list":
        print("\n".join(PLANTS))
        return 0
    src, plant = sys.argv[1], sys.argv[2]
    for name, old, new in {**PLANTS, **EQUIVALENT, **RETIRED}[plant]:
        path = f"{src}/{name}"
        text = open(path, encoding="utf-8").read()
        if text.count(old) != 1:
            print(f"plants.py: {plant}: the text is in {name} {text.count(old)} times, not once", file=sys.stderr)
            return 1
        open(path, "w", encoding="utf-8").write(text.replace(old, new))
    return 0


if __name__ == "__main__":
    sys.exit(main())
