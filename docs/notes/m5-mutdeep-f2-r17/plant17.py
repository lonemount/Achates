#!/usr/bin/env python3
"""P48's jar-level and byte-level plants (architect, M5-mutdeep-f2 round 17): the shapes of a jar and of a class file's constant pool that
the assumptions exclude, made with python's zipfile (which, unlike the jar tool, writes whatever it is told).

  python3 plant17.py jar IN OUT [--manifest-add 'Name: value']... [--manifest-replace TEXT] [--add NAME=FILE]... [--replace NAME=FILE]...
                                [--dup NAME=FILE]... [--drop NAME]...
      a copy of the jar IN at OUT with: attributes appended to the manifest's main section (or the manifest's text replaced); entries added
      (after the existing ones), replaced in place, added a second time under an existing name, or dropped.
  python3 plant17.py utf8 IN.class OUT.class NAME overlong|nonascii|nul
      the class file with the Utf8 constant equal to NAME rewritten: 'overlong', its first byte as the two-byte form of the same ASCII
      character (JVMS 4.4.7 excludes it); 'nonascii', its first character replaced by U+00E9 (a legal modified UTF-8 name that is not
      ASCII); 'nul', U+0000 appended as C0 80 (legal modified UTF-8, not ASCII).
"""
import struct, sys, zipfile


def jar(argv):
    src, dst = argv[0], argv[1]
    adds, replaces, dups, drops, mf_add, mf_text = [], {}, [], set(), [], None
    i = 2
    while i < len(argv):
        o = argv[i]
        if o == "--manifest-add":
            mf_add.append(argv[i + 1]); i += 2
        elif o == "--manifest-replace":
            mf_text = argv[i + 1]; i += 2
        elif o in ("--add", "--replace", "--dup"):
            name, f = argv[i + 1].split("=", 1)
            if o == "--add":
                adds.append((name, f))
            elif o == "--dup":
                dups.append((name, f))
            else:
                replaces[name] = f
            i += 2
        elif o == "--drop":
            drops.add(argv[i + 1]); i += 2
        else:
            raise SystemExit("unknown option " + o)
    with zipfile.ZipFile(src) as zin, zipfile.ZipFile(dst, "w", zipfile.ZIP_DEFLATED) as zout:
        for info in zin.infolist():
            n = info.filename
            if n in drops:
                continue
            data = zin.read(info)
            if n == "META-INF/MANIFEST.MF" and (mf_add or mf_text is not None):
                if mf_text is not None:
                    data = mf_text.encode("utf-8")
                else:
                    text = data.decode("utf-8").replace("\r\n", "\n")
                    main, sep, rest = text.partition("\n\n")
                    data = (main.rstrip("\n") + "\n" + "\n".join(mf_add) + "\n" + ("\n" + rest if rest else "\n")).replace("\n", "\r\n").encode("utf-8")
            elif n in replaces:
                data = open(replaces[n], "rb").read()
            zout.writestr(zipfile.ZipInfo(n, date_time=info.date_time), data, zipfile.ZIP_DEFLATED)
        for n, f in adds + dups:
            zout.writestr(zipfile.ZipInfo(n, date_time=(2026, 1, 1, 0, 0, 0)), open(f, "rb").read(), zipfile.ZIP_DEFLATED)


def utf8(argv):
    src, dst, name, how = argv
    data = bytearray(open(src, "rb").read())
    count = struct.unpack_from(">H", data, 8)[0]
    i, k, hits = 10, 1, 0
    while k < count:
        tag = data[i]
        if tag == 1:
            n = struct.unpack_from(">H", data, i + 1)[0]
            if data[i + 3:i + 3 + n] == name.encode("ascii"):
                b = bytearray(data[i + 3:i + 3 + n])
                if how == "overlong":
                    c = b[0]; b[0:1] = bytes([0xC0 | (c >> 6), 0x80 | (c & 0x3F)])
                elif how == "nonascii":
                    b[0:1] = "é".encode("utf-8")
                elif how == "nul":
                    b += bytes([0xC0, 0x80])
                else:
                    raise SystemExit("how: overlong, nonascii or nul")
                data[i + 1:i + 3] = struct.pack(">H", len(b))
                data[i + 3:i + 3 + n] = b
                n = len(b); hits += 1
            i += 3 + n
        elif tag in (3, 4):
            i += 5
        elif tag in (5, 6):
            i += 9; k += 1
        elif tag in (7, 8, 16, 19, 20):
            i += 3
        elif tag in (9, 10, 11, 12, 17, 18):
            i += 5
        elif tag == 15:
            i += 4
        else:
            raise SystemExit("tag %d" % tag)
        k += 1
    if hits != 1:
        raise SystemExit("the constant %r found %d times" % (name, hits))
    open(dst, "wb").write(data)


if __name__ == "__main__":
    {"jar": jar, "utf8": utf8}[sys.argv[1]](sys.argv[2:])
