package achates.fixture;

import java.io.ByteArrayInputStream;
import java.io.DataInputStream;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;

/**
 * The part of a class file that fixtures need: the class name, its methods with access flags and descriptors, and the
 * parameter names from the {@code LocalVariableTable} (present because the fixtures are compiled with {@code -g}). No
 * instruction is read.
 */
public record ClassFile(String name, int access, List<Method> methods) {
  public static final int ACC_STATIC = 0x0008;
  public static final int ACC_BRIDGE = 0x0040;
  public static final int ACC_SYNTHETIC = 0x1000;

  /** {@code paramNames} has one entry per parameter of the descriptor ({@code null} where the class file has no name). */
  public record Method(String name, String desc, int access, List<String> paramNames) {
    public boolean isStatic() {
      return (access & ACC_STATIC) != 0;
    }

    public boolean isSyntheticOrBridge() {
      return (access & (ACC_SYNTHETIC | ACC_BRIDGE)) != 0;
    }

    /** The descriptors of the parameters, in order. */
    public List<String> paramTypes() {
      return ClassFile.paramTypes(desc);
    }

    public String returnType() {
      return desc.substring(desc.indexOf(')') + 1);
    }
  }

  /** Splits the parameter part of a method descriptor into field descriptors. */
  public static List<String> paramTypes(String desc) {
    List<String> out = new ArrayList<>();
    int i = 1;
    while (desc.charAt(i) != ')') {
      int start = i;
      while (desc.charAt(i) == '[') {
        i++;
      }
      i = desc.charAt(i) == 'L' ? desc.indexOf(';', i) + 1 : i + 1;
      out.add(desc.substring(start, i));
    }
    return out;
  }

  public static ClassFile parse(byte[] bytes) throws IOException {
    DataInputStream in = new DataInputStream(new ByteArrayInputStream(bytes));
    if (in.readInt() != 0xCAFEBABE) {
      throw new IOException("not a class file");
    }
    in.readUnsignedShort();
    in.readUnsignedShort();
    int count = in.readUnsignedShort();
    Object[] pool = new Object[count]; // String for Utf8, Integer for Class (name index)
    int[] tag = new int[count];
    for (int i = 1; i < count; i++) {
      int t = in.readUnsignedByte();
      tag[i] = t;
      switch (t) {
        case 1 -> pool[i] = in.readUTF();
        case 3, 4 -> in.readInt();
        case 5, 6 -> {
          in.readLong();
          i++;
        }
        case 7 -> pool[i] = in.readUnsignedShort();
        case 8, 16, 19, 20 -> in.readUnsignedShort();
        case 9, 10, 11, 12, 17, 18 -> in.readInt();
        case 15 -> {
          in.readUnsignedByte();
          in.readUnsignedShort();
        }
        default -> throw new IOException("bad constant pool tag " + t);
      }
    }
    int access = in.readUnsignedShort();
    String name = (String) pool[(Integer) pool[in.readUnsignedShort()]];
    in.readUnsignedShort(); // super
    int interfaces = in.readUnsignedShort();
    for (int i = 0; i < interfaces; i++) {
      in.readUnsignedShort();
    }
    int fields = in.readUnsignedShort();
    for (int i = 0; i < fields; i++) {
      in.readUnsignedShort();
      in.readUnsignedShort();
      in.readUnsignedShort();
      skipAttributes(in);
    }
    int n = in.readUnsignedShort();
    List<Method> methods = new ArrayList<>();
    for (int i = 0; i < n; i++) {
      int acc = in.readUnsignedShort();
      String mname = (String) pool[in.readUnsignedShort()];
      String desc = (String) pool[in.readUnsignedShort()];
      Map<Integer, String> slots = new TreeMap<>();
      int attrs = in.readUnsignedShort();
      for (int a = 0; a < attrs; a++) {
        String an = (String) pool[in.readUnsignedShort()];
        int len = in.readInt();
        if (!an.equals("Code")) {
          in.skipBytes(len);
          continue;
        }
        in.readUnsignedShort();
        in.readUnsignedShort();
        in.skipBytes(in.readInt());
        int handlers = in.readUnsignedShort();
        in.skipBytes(8 * handlers);
        int cattrs = in.readUnsignedShort();
        for (int c = 0; c < cattrs; c++) {
          String cn = (String) pool[in.readUnsignedShort()];
          int clen = in.readInt();
          if (!cn.equals("LocalVariableTable")) {
            in.skipBytes(clen);
            continue;
          }
          int entries = in.readUnsignedShort();
          for (int e = 0; e < entries; e++) {
            int start = in.readUnsignedShort();
            in.readUnsignedShort();
            String vn = (String) pool[in.readUnsignedShort()];
            in.readUnsignedShort();
            int slot = in.readUnsignedShort();
            if (start == 0) {
              slots.put(slot, vn);
            }
          }
        }
      }
      List<String> names = new ArrayList<>();
      int slot = (acc & ACC_STATIC) != 0 ? 0 : 1;
      for (String t : paramTypes(desc)) {
        names.add(slots.get(slot));
        slot += t.equals("J") || t.equals("D") ? 2 : 1;
      }
      methods.add(new Method(mname, desc, acc, java.util.Collections.unmodifiableList(names)));
    }
    return new ClassFile(name, access, List.copyOf(methods));
  }

  private static void skipAttributes(DataInputStream in) throws IOException {
    int attrs = in.readUnsignedShort();
    for (int a = 0; a < attrs; a++) {
      in.readUnsignedShort();
      in.skipBytes(in.readInt());
    }
  }
}
