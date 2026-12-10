package achates.jvmrun;

import achates.value.ClassTable;
import java.io.*;
import java.util.*;

/** Codec layouts and checker-owned names for one analysed world; instance inputs include the receiver. */
public final class RunShape {
  public static final RunShape STATIC = new RunShape(false, List.of(), Set.of());
  private final boolean instance;
  private final List<ClassTable.Layout> layouts;
  private final Set<String> owned;
  private final Set<Integer> nullable;
  private final Set<Integer> unsigned;
  private final ClassTable classes;
  private final boolean withoutConstructors;
  private volatile String wire;

  public RunShape(boolean instance, List<ClassTable.Layout> layouts, Set<String> owned) {
    this(instance, layouts, owned, Set.of(), Set.of());
  }

  /** Flags are indexed by input position: a constructor omits its allocated receiver. */
  public RunShape(boolean instance, List<ClassTable.Layout> layouts, Set<String> owned, Set<Integer> nullable, Set<Integer> unsigned) {
    this(instance, layouts, owned, nullable, unsigned, false);
  }

  private RunShape(boolean instance, List<ClassTable.Layout> layouts, Set<String> owned, Set<Integer> nullable, Set<Integer> unsigned,
      boolean withoutConstructors) {
    this.withoutConstructors = withoutConstructors;
    this.instance = instance;
    this.layouts = layouts.stream().sorted(Comparator.comparing(ClassTable.Layout::name)).toList();
    this.owned = Set.copyOf(owned);
    this.nullable = Set.copyOf(nullable);
    this.unsigned = Set.copyOf(unsigned);
    if (nullable.stream().anyMatch(k -> k < 0) || unsigned.stream().anyMatch(k -> k < 0)) {
      throw new IllegalArgumentException("negative flag position");
    }
    this.classes = new ClassTable(this.layouts);
    if (!this.layouts.stream().map(ClassTable.Layout::name).toList().containsAll(owned)) {
      throw new IllegalArgumentException("owned class missing from codec layouts");
    }
  }

  public boolean instance() { return instance; }
  public ClassTable classes() { return classes; }
  public Set<Integer> nullable() { return nullable; }
  public Set<Integer> unsigned() { return unsigned; }

  /**
   * Whether the object builder may allocate a class that has neither a {@code gen(int)} hook nor a no-argument constructor without running a
   * constructor, and then set its fields as it sets them for any class (the corpus harness's option, {@code achates eval-corpus}; M7-T7). A fixture's
   * shape never has it: docs/fixture-format.md 9.1 stays as written.
   */
  public boolean withoutConstructors() { return withoutConstructors; }

  /** The same world with the corpus option of {@link #withoutConstructors()} set; its wire spelling, and so every memo key, differs. */
  public RunShape allocatingWithoutConstructors() {
    return new RunShape(instance, layouts, owned, nullable, unsigned, true);
  }

  public Set<Class<?>> ownedClasses(ClassLoader loader) throws ClassNotFoundException {
    var result = new HashSet<Class<?>>();
    for (String name : owned) result.add(Class.forName(name, false, loader));
    return Set.copyOf(result);
  }

  public Set<Class<?>> valueClasses(ClassLoader loader) throws ClassNotFoundException {
    var result = new HashSet<Class<?>>();
    for (var layout : layouts) if (!owned.contains(layout.name())) result.add(Class.forName(layout.name(), false, loader));
    return Set.copyOf(result);
  }

  /** Checker-owned classes by binary name. Classification needs no eager class loading. */
  public Set<String> ownedClassNames() { return owned; }

  /** Immutable value classes by binary name. Classification needs no eager class loading. */
  public Set<String> valueClassNames() {
    var result = new HashSet<String>();
    for (var layout : layouts) if (!owned.contains(layout.name())) result.add(layout.name());
    return Set.copyOf(result);
  }

  /**
   * Load and link, without initializing any of them, the classes that a method of {@code owner} can first use: the classes its class file names
   * (JVMS 4.4.1) and the Kotlin companion implementation of each. This is preparation rather than a call: generated programs put first-use class
   * loading and linking behind otherwise trivial {@code getstatic} instructions, and that must not consume the call's D13 allowance. It does not read
   * the layouts: a scalar method runs under {@link #STATIC}, and a constants class is no layout. It never fails: a class that does not load or link
   * here is left to the call, where the JVM reports it at its own point, or never when the call does not use it.
   */
  void prepareClassFamily(String owner, ClassLoader loader) {
    var family = new ArrayList<String>();
    for (String name : referencedClasses(owner, loader)) {
      family.add(name);
      if (loader.getResource(name.replace('.', '/') + "$Companion.class") != null) family.add(name + "$Companion");
    }
    for (String name : family) {
      try {
        Class<?> used = Class.forName(name, false, loader);
        ClassLoader definer = used.getClassLoader();
        if (definer == null || definer == ClassLoader.getPlatformClassLoader()) continue;
        // Reading the members links the class and loads the types of its signatures (Kotlin's DefaultConstructorMarker), still without <clinit>.
        used.getDeclaredConstructors();
        used.getDeclaredMethods();
        used.getDeclaredFields();
      } catch (ReflectiveOperationException | LinkageError | RuntimeException e) {
        // Left to the call.
      }
    }
  }

  /** The binary names of the classes that the class file of {@code owner} names in its constant pool, in pool order; empty when it cannot be read. */
  private static List<String> referencedClasses(String owner, ClassLoader loader) {
    var names = new ArrayList<String>();
    try (InputStream stream = loader.getResourceAsStream(owner.replace('.', '/') + ".class")) {
      if (stream == null) return names;
      var in = new DataInputStream(new BufferedInputStream(stream));
      if (in.readInt() != 0xCAFEBABE) return names;
      in.readInt();   // minor and major version
      int count = in.readUnsignedShort();
      var text = new String[count];
      var classes = new ArrayList<Integer>();
      for (int k = 1; k < count; k++) {
        switch (in.readUnsignedByte()) {
          case 1 -> text[k] = in.readUTF();
          case 7 -> classes.add(in.readUnsignedShort());
          case 8, 16, 19, 20 -> in.skipNBytes(2);
          case 15 -> in.skipNBytes(3);
          case 3, 4, 9, 10, 11, 12, 17, 18 -> in.skipNBytes(4);
          case 5, 6 -> { in.skipNBytes(8); k++; }
          default -> { return List.of(); }
        }
      }
      for (int index : classes) {
        String name = index < count ? text[index] : null;
        if (name != null && !name.startsWith("[")) names.add(name.replace('/', '.'));
      }
      return names;
    } catch (IOException e) {
      return List.of();
    }
  }

  /** Sorted, lossless protocol spelling, also the metadata part of memo keys. */
  public String wire() {
    if (wire != null) return wire;
    try {
      var bytes = new ByteArrayOutputStream();
      var out = new DataOutputStream(bytes);
      out.writeBoolean(instance);
      out.writeInt(layouts.size());
      for (var layout : layouts) {
        out.writeUTF(layout.name());
        out.writeUTF(layout.kind().id());
        out.writeBoolean(owned.contains(layout.name()));
        out.writeInt(layout.fields().size());
        for (var field : layout.fields()) {
          out.writeUTF(field.name());
          out.writeUTF(field.descriptor());
        }
      }
      // An optional extension keeps the wire bytes of every flag-free world unchanged.
      if (!nullable.isEmpty() || !unsigned.isEmpty() || layouts.stream().flatMap(l -> l.fields().stream())
          .anyMatch(f -> f.nullable() || f.unsigned())) {
        out.writeInt(1);
        for (var layout : layouts) for (var field : layout.fields()) {
          out.writeBoolean(field.nullable());
          out.writeBoolean(field.unsigned());
        }
        writePositions(out, nullable);
        writePositions(out, unsigned);
      }
      // A second optional block, for the marks and permitted lists of nodes: a world with none has the bytes it had before M6 (R11).
      if (layouts.stream().anyMatch(ClassTable.Layout::sealed)) {
        out.writeInt(2);
        for (var layout : layouts) {
          out.writeBoolean(layout.sealed());
          if (layout.sealed()) {
            out.writeInt(layout.permitted().size());
            for (var name : layout.permitted()) out.writeUTF(name);
          }
        }
      }
      // A further optional block, 4, for the corpus harness's allocation option: a world without it has the bytes it had before M7. (3 stays unassigned: NodeValuesTest pins it as refused.)
      if (withoutConstructors) out.writeInt(4);
      wire = Base64.getEncoder().encodeToString(bytes.toByteArray());
      return wire;
    } catch (IOException e) { throw new UncheckedIOException(e); }
  }

  @Override public boolean equals(Object other) {
    return other instanceof RunShape shape && instance == shape.instance && layouts.equals(shape.layouts) && owned.equals(shape.owned)
        && nullable.equals(shape.nullable) && unsigned.equals(shape.unsigned) && withoutConstructors == shape.withoutConstructors;
  }

  @Override public int hashCode() { return Objects.hash(instance, layouts, owned, nullable, unsigned, withoutConstructors); }

  private static void writePositions(DataOutputStream out, Set<Integer> positions) throws IOException {
    out.writeInt(positions.size());
    for (int k : new TreeSet<>(positions)) out.writeInt(k);
  }

  private static Set<Integer> readPositions(DataInputStream in) throws IOException {
    int count = in.readInt();
    if (count < 0 || count > in.available() / 4) throw new IllegalArgumentException("bad flag count");
    var result = new HashSet<Integer>();
    for (int k = 0; k < count; k++) {
      int position = in.readInt();
      if (position < 0 || !result.add(position)) throw new IllegalArgumentException("bad flag position");
    }
    return result;
  }

  static RunShape read(String wire) {
    try {
      var in = new DataInputStream(new ByteArrayInputStream(Base64.getDecoder().decode(wire)));
      boolean instance = in.readBoolean();
      int size = in.readInt();
      var layouts = new ArrayList<ClassTable.Layout>();
      var owned = new HashSet<String>();
      for (int k = 0; k < size; k++) {
        String name = in.readUTF();
        var kind = ClassTable.Kind.byId(in.readUTF());
        if (in.readBoolean()) owned.add(name);
        int fields = in.readInt();
        var decls = new ArrayList<ClassTable.FieldDecl>();
        for (int j = 0; j < fields; j++) decls.add(new ClassTable.FieldDecl(in.readUTF(), in.readUTF()));
        layouts.add(new ClassTable.Layout(name, kind, decls));
      }
      Set<Integer> nullable = Set.of(), unsigned = Set.of();
      boolean flagsRead = false, nodesRead = false, withoutConstructors = false;
      while (in.available() > 0) {
        int block = in.readInt();
        if (block == 1 && !flagsRead) {
          flagsRead = true;
          var flagged = new ArrayList<ClassTable.Layout>();
          for (var layout : layouts) {
            var fields = new ArrayList<ClassTable.FieldDecl>();
            for (var field : layout.fields()) fields.add(new ClassTable.FieldDecl(field.name(), field.descriptor(), in.readBoolean(), in.readBoolean()));
            flagged.add(new ClassTable.Layout(layout.name(), layout.kind(), fields, layout.sealed(), layout.permitted()));
          }
          layouts = flagged;
          nullable = readPositions(in);
          unsigned = readPositions(in);
        } else if (block == 2 && !nodesRead) {
          nodesRead = true;
          var marked = new ArrayList<ClassTable.Layout>();
          for (var layout : layouts) {
            var permitted = new ArrayList<String>();
            boolean sealed = in.readBoolean();
            if (sealed) {
              int count = in.readInt();
              if (count < 0 || count > in.available() / 2) throw new IllegalArgumentException("bad permitted count");
              for (int j = 0; j < count; j++) permitted.add(in.readUTF());
            }
            marked.add(new ClassTable.Layout(layout.name(), layout.kind(), layout.fields(), sealed, permitted));
          }
          layouts = marked;
        } else if (block == 4 && !withoutConstructors) {
          withoutConstructors = true;
        } else {
          throw new IllegalArgumentException("bad run shape block " + block);
        }
      }
      if (size < 0 || in.available() != 0) throw new IllegalArgumentException("bad run shape");
      return new RunShape(instance, layouts, owned, nullable, unsigned, withoutConstructors);
    } catch (IOException e) { throw new UncheckedIOException(e); }
  }
}
