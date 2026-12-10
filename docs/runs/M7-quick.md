# achates eval-corpus

Libraries: `realworld/libs.toml`. Profile `quick`, seed 20260930, per-call timeout 2000 ms. The format is `docs/scan.md` section 8. Everything but the times is a function of the class files, the code and the memo; the times are in the last section.

## Summary

| Library | Methods | Accepted | Rejected | Rate | Near-misses | Scan failures | Differential: pass | mismatch | violation | timeout | failure |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| commons-codec | 1409 | 121 | 1288 | 8.6% | 394 | 0 | 105 | 2 | 0 | 0 | 14 |
| commons-lang3 | 5046 | 215 | 4831 | 4.3% | 933 | 0 | 196 | 1 | 0 | 0 | 18 |
| joda-time | 4128 | 32 | 4096 | 0.8% | 1476 | 0 | 26 | 0 | 0 | 0 | 6 |
| commons-numbers-core | 186 | 9 | 177 | 4.8% | 5 | 0 | 9 | 0 | 0 | 0 | 0 |
| commons-numbers-fraction | 140 | 1 | 139 | 0.7% | 19 | 0 | 1 | 0 | 0 | 0 | 0 |
| lets-plot-commons | 3438 | 186 | 3252 | 5.4% | 1094 | 0 | 121 | 0 | 0 | 0 | 65 |
| lets-plot-datamodel | 1397 | 53 | 1344 | 3.8% | 481 | 0 | 49 | 0 | 0 | 0 | 4 |

## commons-codec

`realworld/jars/commons-codec-1.23.0.jar` (SHA-256 `47504a3ce71d73a1b0af07675546b8d8c5af87f82ef12b6381f9eb3c17dd5a5b`), java, 162 classes. Class path: `realworld/jars/commons-codec-1.23.0.jar`. Scan report: `docs/runs/M7-scan/commons-codec.md`.

**Scan.** 1409 methods: 121 accepted (8.6%), 1288 rejected, 394 near-misses, 0 failures.

### Packages

| Package | Methods | Accepted | Rejected | Rate | Near-misses | pass | mismatch | violation | timeout | failure |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `org.apache.commons.codec` | 25 | 3 | 22 | 12.0% | 2 | 3 | 0 | 0 | 0 | 0 |
| `org.apache.commons.codec.binary` | 448 | 9 | 439 | 2.0% | 239 | 9 | 0 | 0 | 0 | 0 |
| `org.apache.commons.codec.cli` | 10 | 0 | 10 | 0.0% | 0 | 0 | 0 | 0 | 0 | 0 |
| `org.apache.commons.codec.digest` | 461 | 83 | 378 | 18.0% | 66 | 67 | 2 | 0 | 0 | 14 |
| `org.apache.commons.codec.language` | 181 | 21 | 160 | 11.6% | 25 | 21 | 0 | 0 | 0 | 0 |
| `org.apache.commons.codec.language.bm` | 185 | 2 | 183 | 1.1% | 42 | 2 | 0 | 0 | 0 | 0 |
| `org.apache.commons.codec.net` | 99 | 3 | 96 | 3.0% | 20 | 3 | 0 | 0 | 0 | 0 |

### Reason codes

Methods with the code, and reasons. `UNSUPPORTED_INSN` and `UNKNOWN_EXTERNAL` keep their details (the most frequent 100 here; the JSON and the scan report hold all of them).

| Code | Methods | Reasons |
|---|---:|---:|
| `UNKNOWN_EXTERNAL` | 1019 | 3685 |
| `UNSUPPORTED_TYPE` | 862 | 1421 |
| `UNSUPPORTED_INSN` | 355 | 1469 |
| `CLINIT_SIDE_EFFECT` | 72 | 173 |
| `NULL_ELEMENTS` | 55 | 134 |
| `EXCEPTION_HANDLER` | 33 | 33 |
| `UNRESOLVED_DISPATCH` | 23 | 36 |
| `INVOKEDYNAMIC` | 23 | 31 |
| `ALIAS_RETURN` | 5 | 5 |
| `ALIAS_STORE` | 3 | 4 |
| `MONITOR` | 2 | 2 |
| `NULLABLE_FIELD` | 2 | 2 |

`UNKNOWN_EXTERNAL` by detail:

| Detail | Methods | Reasons |
|---|---:|---:|
| `java.lang.StringBuilder#toString()Ljava/lang/String;` | 80 | 110 |
| `java.lang.StringBuilder#append(Ljava/lang/String;)Ljava/lang/StringBuilder;` | 75 | 246 |
| `java.lang.StringBuilder#<init>()V` | 75 | 100 |
| `org.apache.commons.codec.binary.Hex#encodeHexString([B)Ljava/lang/String;` | 56 | 56 |
| `java.lang.String#length()I` | 47 | 75 |
| `org.apache.commons.codec.binary.StringUtils#getBytesUtf8(Ljava/lang/String;)[B` | 28 | 28 |
| `java.lang.StringBuilder#append(I)Ljava/lang/StringBuilder;` | 22 | 34 |
| `org.apache.commons.codec.language.DoubleMetaphone#contains(Ljava/lang/String;II[Ljava/lang/String;)Z` | 20 | 96 |
| `java.lang.String#substring(II)Ljava/lang/String;` | 20 | 29 |
| `java.util.Objects#requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;` | 20 | 22 |
| `java.lang.String#getBytes(Ljava/nio/charset/Charset;)[B` | 20 | 21 |
| `org.apache.commons.codec.digest.HmacUtils#<init>(Lorg/apache/commons/codec/digest/HmacAlgorithms;[B)V` | 20 | 20 |
| `org.apache.commons.codec.language.DoubleMetaphone$DoubleMetaphoneResult#append(C)V` | 19 | 55 |
| `org.apache.commons.codec.binary.BaseNCodecInputStream#<init>(Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;)V` | 19 | 19 |
| `org.apache.commons.codec.digest.DigestUtils#getDigest(Ljava/lang/String;)Ljava/security/MessageDigest;` | 18 | 19 |
| `org.apache.commons.codec.EncoderException#<init>(Ljava/lang/String;)V` | 18 | 18 |
| `java.lang.String#toCharArray()[C` | 17 | 18 |
| `java.lang.String#charAt(I)C` | 16 | 26 |
| `java.lang.StringBuilder#append(C)Ljava/lang/StringBuilder;` | 15 | 50 |
| `org.apache.commons.codec.language.DoubleMetaphone#charAt(Ljava/lang/String;I)C` | 15 | 41 |
| `java.lang.StringBuilder#length()I` | 15 | 28 |
| `java.security.MessageDigest#digest()[B` | 15 | 21 |
| `java.security.MessageDigest#digest([B)[B` | 15 | 15 |
| `org.apache.commons.codec.binary.BaseNCodecInputStream$AbstracBuilder#setInputStream(Ljava/io/InputStream;)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;` | 15 | 15 |
| `org.apache.commons.codec.binary.BaseNCodecOutputStream#<init>(Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;)V` | 15 | 15 |
| `org.apache.commons.codec.digest.DigestUtils#digest(Ljava/security/MessageDigest;Ljava/io/InputStream;)[B` | 15 | 15 |
| `java.lang.String#startsWith(Ljava/lang/String;)Z` | 14 | 21 |
| `java.lang.String#equals(Ljava/lang/Object;)Z` | 14 | 17 |
| `java.lang.String#isEmpty()Z` | 14 | 16 |
| `java.lang.Object#getClass()Ljava/lang/Class;` | 14 | 14 |
| `org.apache.commons.codec.binary.BaseNCodecOutputStream$AbstractBuilder#setOutputStream(Ljava/io/OutputStream;)Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;` | 14 | 14 |
| `java.lang.Class#getName()Ljava/lang/String;` | 13 | 14 |
| `java.lang.String#format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;` | 13 | 13 |
| `org.apache.commons.codec.binary.BaseNCodec$AbstractBuilder#setLineSeparator([B)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;` | 13 | 13 |
| `java.util.regex.Pattern#compile(Ljava/lang/String;)Ljava/util/regex/Pattern;` | 12 | 20 |
| `org.apache.commons.codec.binary.AbstractBaseNCodecStreamBuilder#setBaseNCodec(Lorg/apache/commons/codec/binary/BaseNCodec;)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;` | 12 | 12 |
| `org.apache.commons.codec.DecoderException#<init>(Ljava/lang/String;)V` | 11 | 16 |
| `java.lang.String#endsWith(Ljava/lang/String;)Z` | 11 | 13 |
| `java.lang.Throwable#addSuppressed(Ljava/lang/Throwable;)V` | 11 | 11 |
| `org.apache.commons.codec.binary.Base64#builder()Lorg/apache/commons/codec/binary/Base64$Builder;` | 11 | 11 |
| `java.lang.CharSequence#length()I` | 10 | 17 |
| `org.apache.commons.codec.binary.BaseNCodec#ensureBufferSize(ILorg/apache/commons/codec/binary/BaseNCodec$Context;)[B` | 10 | 16 |
| `java.lang.Throwable#getMessage()Ljava/lang/String;` | 10 | 10 |
| `org.apache.commons.codec.binary.Base64$Builder#get()Lorg/apache/commons/codec/binary/Base64;` | 10 | 10 |
| `org.apache.commons.codec.binary.BaseNCodec$AbstractBuilder#setDecodingPolicy(Lorg/apache/commons/codec/CodecPolicy;)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;` | 10 | 10 |
| `org.apache.commons.codec.digest.Crc16$Builder#get()Lorg/apache/commons/codec/digest/Crc16;` | 10 | 10 |
| `org.apache.commons.codec.digest.HmacUtils#<init>(Lorg/apache/commons/codec/digest/HmacAlgorithms;Ljava/lang/String;)V` | 10 | 10 |
| `java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V` | 9 | 16 |
| `org.apache.commons.codec.binary.BaseNCodec#isStrictDecoding()Z` | 9 | 11 |
| `org.apache.commons.codec.digest.Crc16$Builder#access$100(Lorg/apache/commons/codec/digest/Crc16$Builder;[I)Lorg/apache/commons/codec/digest/Crc16$Builder;` | 9 | 9 |
| `org.apache.commons.codec.language.bm.PhoneticEngine#builder()Lorg/apache/commons/codec/language/bm/PhoneticEngine$Builder;` | 9 | 9 |
| `org.apache.commons.codec.language.bm.PhoneticEngine$Builder#get()Lorg/apache/commons/codec/language/bm/PhoneticEngine;` | 9 | 9 |
| `org.apache.commons.codec.language.DoubleMetaphone$DoubleMetaphoneResult#append(CC)V` | 8 | 17 |
| `java.util.Map#put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;` | 8 | 13 |
| `java.lang.String#substring(I)Ljava/lang/String;` | 8 | 10 |
| `java.lang.String#<init>([C)V` | 8 | 9 |
| `org.apache.commons.codec.DecoderException#<init>(Ljava/lang/String;Ljava/lang/Throwable;)V` | 8 | 8 |
| `java.io.ByteArrayOutputStream#write(I)V` | 7 | 22 |
| `java.lang.StringBuilder#charAt(I)C` | 7 | 15 |
| `java.util.Iterator#next()Ljava/lang/Object;` | 7 | 12 |
| `java.util.Map#get(Ljava/lang/Object;)Ljava/lang/Object;` | 7 | 11 |
| `java.util.regex.Pattern#split(Ljava/lang/CharSequence;)[Ljava/lang/String;` | 7 | 11 |
| `org.apache.commons.codec.language.DoubleMetaphone#isVowel(C)Z` | 7 | 10 |
| `java.lang.String#toUpperCase(Ljava/util/Locale;)Ljava/lang/String;` | 7 | 9 |
| `java.lang.Iterable#forEach(Ljava/util/function/Consumer;)V` | 7 | 8 |
| `org.apache.commons.codec.language.bm.Rule$Phoneme#<init>(Ljava/lang/CharSequence;Lorg/apache/commons/codec/language/bm/Languages$LanguageSet;)V` | 7 | 8 |
| `java.lang.Character#isWhitespace(I)Z` | 7 | 7 |
| `java.util.ArrayList#<init>()V` | 7 | 7 |
| `org.apache.commons.codec.digest.HmacUtils#hmac(Ljava/io/InputStream;)[B` | 7 | 7 |
| `java.lang.String#indexOf(I)I` | 6 | 12 |
| `java.util.Scanner#close()V` | 6 | 12 |
| `java.util.regex.Pattern#matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;` | 6 | 12 |
| `java.util.Arrays#asList([Ljava/lang/Object;)Ljava/util/List;` | 6 | 10 |
| `java.util.Arrays#equals([B[B)Z` | 6 | 10 |
| `java.util.Iterator#hasNext()Z` | 6 | 10 |
| `java.lang.CharSequence#charAt(I)C` | 6 | 9 |
| `java.util.HashSet#<init>(Ljava/util/Collection;)V` | 6 | 8 |
| `java.lang.String#trim()Ljava/lang/String;` | 6 | 7 |
| `java.lang.StringBuilder#append(J)Ljava/lang/StringBuilder;` | 6 | 7 |
| `java.util.List#add(Ljava/lang/Object;)Z` | 6 | 7 |
| `java.lang.Enum#<init>(Ljava/lang/String;I)V` | 6 | 6 |
| `java.lang.Enum#valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;` | 6 | 6 |
| `java.lang.StringBuilder#append(Ljava/lang/Object;)Ljava/lang/StringBuilder;` | 6 | 6 |
| `java.nio.charset.Charset#forName(Ljava/lang/String;)Ljava/nio/charset/Charset;` | 6 | 6 |
| `org.apache.commons.codec.binary.BaseNCodec#decode([B)[B` | 6 | 6 |
| `org.apache.commons.codec.binary.StringUtils#getBytes(Ljava/lang/String;Ljava/nio/charset/Charset;)[B` | 6 | 6 |
| `org.apache.commons.codec.binary.StringUtils#newString([BLjava/nio/charset/Charset;)Ljava/lang/String;` | 6 | 6 |
| `org.apache.commons.codec.binary.StringUtils#newStringUsAscii([B)Ljava/lang/String;` | 6 | 6 |
| `org.apache.commons.codec.digest.B64#getRandomSalt(ILjava/util/Random;)Ljava/lang/String;` | 6 | 6 |
| `org.apache.commons.codec.digest.HmacUtils#hmac(Ljava/lang/String;)[B` | 6 | 6 |
| `org.apache.commons.codec.digest.HmacUtils#hmac([B)[B` | 6 | 6 |
| `java.lang.String#replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;` | 5 | 76 |
| `java.lang.String#replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;` | 5 | 47 |
| `java.lang.String#equalsIgnoreCase(Ljava/lang/String;)Z` | 5 | 14 |
| `java.lang.Integer#valueOf(I)Ljava/lang/Integer;` | 5 | 12 |
| `java.security.MessageDigest#reset()V` | 5 | 10 |
| `java.lang.String#contains(Ljava/lang/CharSequence;)Z` | 5 | 7 |
| `java.util.Set#iterator()Ljava/util/Iterator;` | 5 | 7 |
| `org.apache.commons.codec.language.DoubleMetaphone$DoubleMetaphoneResult#append(Ljava/lang/String;)V` | 5 | 6 |
| `java.io.ByteArrayOutputStream#<init>()V` | 5 | 5 |

814 more details, each in at most 5 methods, are in the JSON and the scan report.

`UNSUPPORTED_INSN` by detail:

| Detail | Methods | Reasons |
|---|---:|---:|
| `ldc` | 201 | 970 |
| `new` | 139 | 191 |
| `getstatic` | 55 | 71 |
| `putstatic` | 42 | 151 |
| `instanceof` | 31 | 43 |
| `invokevirtual` | 20 | 20 |
| `checkcast` | 8 | 15 |
| `aload` | 2 | 8 |

### Near-misses

Rejected methods whose reasons are one code and one detail, grouped by it (`docs/scan.md` section 3), largest first.

| Reason | Methods |
|---|---:|
| `CLINIT_SIDE_EFFECT` | 31 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;` | 19 |
| `UNSUPPORTED_TYPE:Ljava/lang/String;` | 12 |
| `UNSUPPORTED_INSN:putstatic` | 8 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/binary/BaseNCodec;` | 8 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.BaseNCodec#isStrictDecoding()Z` | 7 |
| `UNRESOLVED_DISPATCH` | 6 |
| `UNSUPPORTED_TYPE:Ljava/nio/charset/Charset;` | 6 |
| `UNSUPPORTED_TYPE:Ljava/util/Set;` | 6 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/language/bm/PhoneticEngine$Builder;` | 6 |
| `ALIAS_RETURN` | 5 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.BaseNCodecInputStream#<init>(Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;)V` | 5 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.BaseNCodecInputStream$AbstracBuilder#<init>()V` | 5 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.BaseNCodecOutputStream#<init>(Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;)V` | 5 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.BaseNCodecOutputStream$AbstractBuilder#<init>()V` | 5 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base32#<init>(I[BZB)V` | 4 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/binary/Base58$Builder;` | 4 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/language/ColognePhonetic$CologneBuffer;` | 4 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/language/ColognePhonetic$CologneInputBuffer;` | 4 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/net/PercentCodec;` | 4 |
| `ALIAS_STORE` | 3 |
| `UNKNOWN_EXTERNAL:java.lang.Long#reverseBytes(J)J` | 3 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.BaseNCodec#<init>(Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;)V` | 3 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Hex#toAlphabet(Z)[C` | 3 |
| `UNSUPPORTED_INSN:invokevirtual` | 3 |
| `UNSUPPORTED_TYPE:Ljava/security/MessageDigest;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/CodecPolicy;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/binary/Base45$Builder;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/binary/Base64;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;` | 3 |
| `NULLABLE_FIELD` | 2 |
| `NULL_ELEMENTS` | 2 |
| `UNKNOWN_EXTERNAL:java.lang.Character#isWhitespace(I)Z` | 2 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.AbstractBaseNCodecStreamBuilder#<init>()V` | 2 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base16#<init>()V` | 2 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base32#<init>()V` | 2 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base45#<init>()V` | 2 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base58#<init>()V` | 2 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base64#<init>()V` | 2 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base64#encodeBase64([BZ)[B` | 2 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base64#encodeBase64([BZZ)[B` | 2 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.BaseNCodec$AbstractBuilder#clone([B[B)[B` | 2 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.digest.Blake3#parentOutput([I[I[II)Lorg/apache/commons/codec/digest/Blake3$Output;` | 2 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.net.QuotedPrintableCodec#decodeQuotedPrintable([B)[B` | 2 |
| `UNSUPPORTED_TYPE:Ljava/io/InputStream;` | 2 |
| `UNSUPPORTED_TYPE:Ljava/io/OutputStream;` | 2 |
| `UNSUPPORTED_TYPE:Ljava/util/List;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/binary/Base32;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/binary/Base45;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/binary/BaseNCodecInputStream;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/language/bm/Languages$1;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/language/bm/Languages$2;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/language/bm/PhoneticEngine$RulesApplication;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/language/bm/PhoneticEngine;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/net/QCodec;` | 2 |
| `MONITOR` | 1 |
| `UNKNOWN_EXTERNAL:java.lang.Integer#reverseBytes(I)I` | 1 |
| `UNKNOWN_EXTERNAL:java.util.Arrays#copyOfRange([CII)[C` | 1 |
| `UNKNOWN_EXTERNAL:java.util.Arrays#fill([Ljava/lang/Object;Ljava/lang/Object;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base16#<init>(Lorg/apache/commons/codec/binary/Base16$Builder;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base16#<init>(Lorg/apache/commons/codec/binary/Base16$Builder;Lorg/apache/commons/codec/binary/Base16$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base16#<init>(Z)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base16#toDecodeTable([B)[B` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base16$Builder#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base16$Builder#setEncodeTable([B)Lorg/apache/commons/codec/binary/Base16$Builder;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base16InputStream#<init>(Lorg/apache/commons/codec/binary/Base16InputStream$Builder;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base16InputStream#<init>(Lorg/apache/commons/codec/binary/Base16InputStream$Builder;Lorg/apache/commons/codec/binary/Base16InputStream$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base16InputStream$Builder#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base16InputStream$Builder#newBaseNCodec()Lorg/apache/commons/codec/binary/Base16;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base16OutputStream#<init>(Lorg/apache/commons/codec/binary/Base16OutputStream$Builder;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base16OutputStream#<init>(Lorg/apache/commons/codec/binary/Base16OutputStream$Builder;Lorg/apache/commons/codec/binary/Base16OutputStream$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base16OutputStream$Builder#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base16OutputStream$Builder#newBaseNCodec()Lorg/apache/commons/codec/binary/Base16;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base32#<init>(Lorg/apache/commons/codec/binary/Base32$Builder;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base32#<init>(Lorg/apache/commons/codec/binary/Base32$Builder;Lorg/apache/commons/codec/binary/Base32$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base32#<init>(Z)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base32#<init>(ZB)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base32#encodeTable(Z)[B` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base32#toDecodeTable([B)[B` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base32$Builder#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base32$Builder#setEncodeTable([B)Lorg/apache/commons/codec/binary/Base32$Builder;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base32InputStream#<init>(Lorg/apache/commons/codec/binary/Base32InputStream$Builder;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base32InputStream#<init>(Lorg/apache/commons/codec/binary/Base32InputStream$Builder;Lorg/apache/commons/codec/binary/Base32InputStream$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base32InputStream$Builder#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base32InputStream$Builder#newBaseNCodec()Lorg/apache/commons/codec/binary/Base32;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base32OutputStream#<init>(Lorg/apache/commons/codec/binary/Base32OutputStream$Builder;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base32OutputStream#<init>(Lorg/apache/commons/codec/binary/Base32OutputStream$Builder;Lorg/apache/commons/codec/binary/Base32OutputStream$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base32OutputStream$Builder#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base32OutputStream$Builder#newBaseNCodec()Lorg/apache/commons/codec/binary/Base32;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base45#<init>(Lorg/apache/commons/codec/binary/Base45$Builder;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base45#<init>(Lorg/apache/commons/codec/binary/Base45$Builder;Lorg/apache/commons/codec/binary/Base45$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base45#toDecodeTable([B)[B` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base45$Builder#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base45$Builder#setDecodingPolicy(Lorg/apache/commons/codec/CodecPolicy;)Lorg/apache/commons/codec/binary/Base45$Builder;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base45$Builder#setEncodeTable([B)Lorg/apache/commons/codec/binary/Base45$Builder;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base45InputStream#<init>(Lorg/apache/commons/codec/binary/Base45InputStream$Builder;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base45InputStream#<init>(Lorg/apache/commons/codec/binary/Base45InputStream$Builder;Lorg/apache/commons/codec/binary/Base45InputStream$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base45InputStream$Builder#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base45InputStream$Builder#newBaseNCodec()Lorg/apache/commons/codec/binary/Base45;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base45OutputStream#<init>(Lorg/apache/commons/codec/binary/Base45OutputStream$Builder;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base45OutputStream#<init>(Lorg/apache/commons/codec/binary/Base45OutputStream$Builder;Lorg/apache/commons/codec/binary/Base45OutputStream$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base45OutputStream$Builder#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base45OutputStream$Builder#newBaseNCodec()Lorg/apache/commons/codec/binary/Base45;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base58#<init>(Lorg/apache/commons/codec/binary/Base58$Builder;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base58#toDecodeTable([B)[B` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base58$Builder#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base58$Builder#setEncodeTable([B)Lorg/apache/commons/codec/binary/Base58$Builder;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base58$Builder#setLineLength(I)Lorg/apache/commons/codec/binary/Base58$Builder;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base58InputStream#<init>(Lorg/apache/commons/codec/binary/Base58InputStream$Builder;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base58InputStream#<init>(Lorg/apache/commons/codec/binary/Base58InputStream$Builder;Lorg/apache/commons/codec/binary/Base58InputStream$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base58InputStream$Builder#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base58InputStream$Builder#newBaseNCodec()Lorg/apache/commons/codec/binary/Base58;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base58OutputStream#<init>(Lorg/apache/commons/codec/binary/Base58OutputStream$Builder;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base58OutputStream#<init>(Lorg/apache/commons/codec/binary/Base58OutputStream$Builder;Lorg/apache/commons/codec/binary/Base58OutputStream$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base58OutputStream$Builder#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base58OutputStream$Builder#newBaseNCodec()Lorg/apache/commons/codec/binary/Base58;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base64#<init>(I)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base64#<init>(I[BZ)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base64#<init>(Lorg/apache/commons/codec/binary/Base64$Builder;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base64#<init>(Lorg/apache/commons/codec/binary/Base64$Builder;Lorg/apache/commons/codec/binary/Base64$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base64#encodeBase64([B)[B` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base64#encodeBase64([BZZI)[B` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base64#isBase64([B)Z` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base64#toDecodeTable([B)[B` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base64$Builder#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base64$Builder#setEncodeTable([B)Lorg/apache/commons/codec/binary/Base64$Builder;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base64InputStream#<init>(Lorg/apache/commons/codec/binary/Base64InputStream$Builder;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base64InputStream#<init>(Lorg/apache/commons/codec/binary/Base64InputStream$Builder;Lorg/apache/commons/codec/binary/Base64InputStream$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base64InputStream$Builder#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base64InputStream$Builder#newBaseNCodec()Lorg/apache/commons/codec/binary/Base64;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base64OutputStream#<init>(Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base64OutputStream#<init>(Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;Lorg/apache/commons/codec/binary/Base64OutputStream$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base64OutputStream$Builder#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Base64OutputStream$Builder#newBaseNCodec()Lorg/apache/commons/codec/binary/Base64;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.BaseNCodec#<init>(IIIIB)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.BaseNCodec#code(ZLorg/apache/commons/codec/binary/BaseNCodec;[BIILorg/apache/commons/codec/binary/BaseNCodec$Context;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.BaseNCodec#createPositiveCapacity(I)I` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.BaseNCodec#encode([BII)[B` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.BaseNCodec#ensureBufferSize(ILorg/apache/commons/codec/binary/BaseNCodec$Context;)[B` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.BaseNCodec#resizeBuffer(Lorg/apache/commons/codec/binary/BaseNCodec$Context;I)[B` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.BaseNCodecInputStream#read([BII)I` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.BaseNCodecOutputStream#flush(Z)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.BaseNCodecOutputStream#write([BII)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.BinaryCodec#fromAscii([B)[B` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.BinaryCodec#toAsciiBytes([B)[B` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Hex#decodeHex([C[BI)I` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Hex#encodeHex([BII[C[CI)[C` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.binary.Hex#encodeHex([BZ)[C` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.digest.Blake3#<init>([II)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.digest.Blake3#access$1000([I[I[II)Lorg/apache/commons/codec/digest/Blake3$Output;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.digest.Blake3#access$400([I[I[II)[I` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.digest.Blake3#doFinalize([B)Lorg/apache/commons/codec/digest/Blake3;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.digest.Blake3#doFinalize([BII)Lorg/apache/commons/codec/digest/Blake3;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.digest.Blake3#parentChainingValue([I[I[II)[I` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.digest.Blake3#update([BII)Lorg/apache/commons/codec/digest/Blake3;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.digest.Blake3$ChunkState#<init>([IJI)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.digest.Blake3$ChunkState#output()Lorg/apache/commons/codec/digest/Blake3$Output;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.digest.Blake3$EngineState#<init>([II)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.digest.Blake3$EngineState#<init>([IILorg/apache/commons/codec/digest/Blake3$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.digest.Blake3$EngineState#access$1600(Lorg/apache/commons/codec/digest/Blake3$EngineState;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.digest.Blake3$EngineState#addChunkCV([IJ)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.digest.Blake3$EngineState#inputData([BII)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.digest.Blake3$EngineState#outputHash([BII)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.digest.Blake3$EngineState#reset()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.digest.Blake3$Output#<init>([I[IJII)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.digest.Crc16#<init>(Lorg/apache/commons/codec/digest/Crc16$Builder;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.digest.Crc16#<init>(Lorg/apache/commons/codec/digest/Crc16$Builder;Lorg/apache/commons/codec/digest/Crc16$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.digest.Crc16$Builder#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.digest.Crc16$Builder#table([I)Lorg/apache/commons/codec/digest/Crc16$Builder;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.digest.DigestUtils#sha1([B)[B` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.digest.GitIdentifiers#getGitTreePrefix(J)[B` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.digest.HmacUtils#<init>(Ljavax/crypto/Mac;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.digest.MurmurHash3#hash32(JI)I` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.digest.MurmurHash3#hash32(JJI)I` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.digest.UnixCrypt#dEncrypt(IIIII[I)I` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.language.DaitchMokotoffSoundex$Branch#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.language.DaitchMokotoffSoundex$Branch#createBranch()Lorg/apache/commons/codec/language/DaitchMokotoffSoundex$Branch;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.language.DaitchMokotoffSoundex$Branch#finish()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.language.DaitchMokotoffSoundex$Rule#access$000(Lorg/apache/commons/codec/language/DaitchMokotoffSoundex$Rule;)I` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.language.DaitchMokotoffSoundex$Rule#getPatternLength()I` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.language.DoubleMetaphone$DoubleMetaphoneResult#append(C)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.language.bm.BeiderMorseEncoder#<init>(Lorg/apache/commons/codec/language/bm/BeiderMorseEncoder$Builder;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.language.bm.BeiderMorseEncoder#<init>(Lorg/apache/commons/codec/language/bm/BeiderMorseEncoder$Builder;Lorg/apache/commons/codec/language/bm/BeiderMorseEncoder$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.language.bm.BeiderMorseEncoder$Builder#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.language.bm.BeiderMorseEncoder$Builder#<init>(Lorg/apache/commons/codec/language/bm/BeiderMorseEncoder$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.language.bm.PhoneticEngine#<init>(Lorg/apache/commons/codec/language/bm/NameType;Lorg/apache/commons/codec/language/bm/RuleType;ZI)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.language.bm.PhoneticEngine#<init>(Lorg/apache/commons/codec/language/bm/PhoneticEngine$Builder;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.language.bm.PhoneticEngine#<init>(Lorg/apache/commons/codec/language/bm/PhoneticEngine$Builder;Lorg/apache/commons/codec/language/bm/PhoneticEngine$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.language.bm.PhoneticEngine$Builder#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.language.bm.PhoneticEngine$Builder#<init>(Lorg/apache/commons/codec/language/bm/PhoneticEngine$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.net.PercentCodec#canEncode(B)Z` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.net.PercentCodec#insertAlwaysEncodeChar(B)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.net.URLCodec#decodeUrl(Ljava/util/BitSet;[B)[B` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.codec.net.URLCodec#decodeUrl([B)[B` | 1 |
| `UNSUPPORTED_INSN:checkcast` | 1 |
| `UNSUPPORTED_TYPE:Ljava/lang/CharSequence;` | 1 |
| `UNSUPPORTED_TYPE:Ljavax/crypto/Mac;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/DecoderException;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/EncoderException;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/binary/Base16;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/binary/Base58;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/digest/GitIdentifiers$DirectoryEntry;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/digest/GitIdentifiers$FileMode;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/language/AbstractCaverphone;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/language/ColognePhonetic$CologneOutputBuffer;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/language/DaitchMokotoffSoundex$Rule;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/language/bm/Lang$LangRule;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/language/bm/Languages$LanguageSet;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/language/bm/NameType;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/language/bm/Rule$Phoneme;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/codec/language/bm/RuleType;` | 1 |

### Hazard flags

| Flag | Accepted methods |
|---|---:|
| `narrow-array` | 23 |
| `shift` | 22 |
| `narrow-field` | 6 |
| `narrowing` | 6 |
| `division` | 1 |

### Callee-closure sizes

The methods a differential unit holds for each accepted method it could build, itself not counted (121 methods; largest 14, mean 1.5).

| Size | 0 | 1 | 2-4 | 5-9 | 10-19 | 20-49 | 50+ |
|---|---:|---:|---:|---:|---:|---:|---:|
| Methods | 68 | 20 | 18 | 11 | 4 | 0 | 0 |

### The three counts

- **(a) `typeSwitch` sites:** 0 `invokedynamic` sites with bootstrap `java/lang/runtime/SwitchBootstraps.typeSwitch` in 162 classes. All bootstraps: `java/lang/invoke/LambdaMetafactory.metafactory` 31.
- **(b) `kotlin/jvm/internal/Intrinsics` call sites:** 0 in all; per descriptor in `docs/runs/M7-scan/intrinsics-commons-codec.txt`.
- **(c) Refusals of reducible code:** 0 rejected methods whose one reason is an `UNSUPPORTED_INSN` at an instruction no path reaches (dead code); 0 `UNSUPPORTED_INSN:getstatic` refusals at `kotlin/Unit.INSTANCE` in 0 methods.

### Differential

121 accepted methods compared (0 accepted static initializers are not: a class runs one, with no input): 105 pass, 2 mismatch, 0 monitor violation, 0 timeout, 14 failure; 13867 rows, 105 results memoized. JVM 3070 ms, model 18149 ms (stored times included).

| Result | Method | Detail | Case |
|---|---|---|---|
| mismatch | `org.apache.commons.codec.digest.Blake3#access$000([BI)[I` | 119 row(s) of 160; first row 7 mismatch: jvm {"v":"achates-value/0.1","fail":"out-of-memory"} / model {"v":"achates-value/0.1","timeout":true} | `build/eval-corpus/commons-codec/cases/org.apache.commons.codec.digest.Blake3_access$000__BI__I.ndjson` |
| mismatch | `org.apache.commons.codec.digest.Blake3#unpackInts([BI)[I` | 119 row(s) of 160; first row 7 mismatch: jvm {"v":"achates-value/0.1","fail":"out-of-memory"} / model {"v":"achates-value/0.1","timeout":true} | `build/eval-corpus/commons-codec/cases/org.apache.commons.codec.digest.Blake3_unpackInts__BI__I.ndjson` |
| failure | `org.apache.commons.codec.digest.Blake3$ChunkState#access$500(Lorg/apache/commons/codec/digest/Blake3$ChunkState;)I` | achates.jvmrun.JvmRunException: object input org.apache.commons.codec.digest.Blake3$ChunkState: java.lang.NoSuchMethodException: org.apache.commons.codec.digest.Blake3$ChunkState.<init>() |  |
| failure | `org.apache.commons.codec.digest.Blake3$ChunkState#access$800(Lorg/apache/commons/codec/digest/Blake3$ChunkState;)J` | achates.jvmrun.JvmRunException: object input org.apache.commons.codec.digest.Blake3$ChunkState: java.lang.NoSuchMethodException: org.apache.commons.codec.digest.Blake3$ChunkState.<init>() |  |
| failure | `org.apache.commons.codec.digest.Blake3$ChunkState#access$900(Lorg/apache/commons/codec/digest/Blake3$ChunkState;[BII)V` | achates.jvmrun.JvmRunException: object input org.apache.commons.codec.digest.Blake3$ChunkState: java.lang.NoSuchMethodException: org.apache.commons.codec.digest.Blake3$ChunkState.<init>() |  |
| failure | `org.apache.commons.codec.digest.Blake3$ChunkState#length()I` | achates.jvmrun.JvmRunException: object input org.apache.commons.codec.digest.Blake3$ChunkState: java.lang.NoSuchMethodException: org.apache.commons.codec.digest.Blake3$ChunkState.<init>() |  |
| failure | `org.apache.commons.codec.digest.Blake3$ChunkState#startFlag()I` | achates.jvmrun.JvmRunException: object input org.apache.commons.codec.digest.Blake3$ChunkState: java.lang.NoSuchMethodException: org.apache.commons.codec.digest.Blake3$ChunkState.<init>() |  |
| failure | `org.apache.commons.codec.digest.Blake3$ChunkState#update([BII)V` | achates.jvmrun.JvmRunException: object input org.apache.commons.codec.digest.Blake3$ChunkState: java.lang.NoSuchMethodException: org.apache.commons.codec.digest.Blake3$ChunkState.<init>() |  |
| failure | `org.apache.commons.codec.digest.Blake3$Output#access$1100(Lorg/apache/commons/codec/digest/Blake3$Output;[BII)V` | achates.jvmrun.JvmRunException: object input org.apache.commons.codec.digest.Blake3$Output: java.lang.NoSuchMethodException: org.apache.commons.codec.digest.Blake3$Output.<init>() |  |
| failure | `org.apache.commons.codec.digest.Blake3$Output#access$700(Lorg/apache/commons/codec/digest/Blake3$Output;)[I` | achates.jvmrun.JvmRunException: object input org.apache.commons.codec.digest.Blake3$Output: java.lang.NoSuchMethodException: org.apache.commons.codec.digest.Blake3$Output.<init>() |  |
| failure | `org.apache.commons.codec.digest.Blake3$Output#chainingValue()[I` | achates.jvmrun.JvmRunException: object input org.apache.commons.codec.digest.Blake3$Output: java.lang.NoSuchMethodException: org.apache.commons.codec.digest.Blake3$Output.<init>() |  |
| failure | `org.apache.commons.codec.digest.Blake3$Output#rootOutputBytes([BII)V` | achates.jvmrun.JvmRunException: object input org.apache.commons.codec.digest.Blake3$Output: java.lang.NoSuchMethodException: org.apache.commons.codec.digest.Blake3$Output.<init>() |  |
| failure | `org.apache.commons.codec.digest.Crc16#getValue()J` | achates.jvmrun.JvmRunException: object input org.apache.commons.codec.digest.Crc16: java.lang.NoSuchMethodException: org.apache.commons.codec.digest.Crc16.<init>() |  |
| failure | `org.apache.commons.codec.digest.Crc16#reset()V` | achates.jvmrun.JvmRunException: object input org.apache.commons.codec.digest.Crc16: java.lang.NoSuchMethodException: org.apache.commons.codec.digest.Crc16.<init>() |  |
| failure | `org.apache.commons.codec.digest.Crc16#update(I)V` | achates.jvmrun.JvmRunException: object input org.apache.commons.codec.digest.Crc16: java.lang.NoSuchMethodException: org.apache.commons.codec.digest.Crc16.<init>() |  |
| failure | `org.apache.commons.codec.digest.Crc16#update([BII)V` | achates.jvmrun.JvmRunException: object input org.apache.commons.codec.digest.Crc16: java.lang.NoSuchMethodException: org.apache.commons.codec.digest.Crc16.<init>() |  |

A case file is the failing input rows in the pin format of `corpora/regression/` (`achates.diff.Pins`), as the differential found them: not reduced. A mismatch or violation is classified, reduced and pinned by M7-T3.

## commons-lang3

`realworld/jars/commons-lang3-3.21.0.jar` (SHA-256 `a2af247ec4db6eb8947e18e23e0433e4871a7c5d0a40e1f92e46ede54ae1defe`), java, 439 classes. Class path: `realworld/jars/commons-lang3-3.21.0.jar`. Scan report: `docs/runs/M7-scan/commons-lang3.md`.

**Scan.** 5046 methods: 215 accepted (4.3%), 4831 rejected, 933 near-misses, 0 failures.

### Packages

| Package | Methods | Accepted | Rejected | Rate | Near-misses | pass | mismatch | violation | timeout | failure |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `org.apache.commons.lang3` | 1851 | 113 | 1738 | 6.1% | 202 | 104 | 0 | 0 | 0 | 9 |
| `org.apache.commons.lang3.arch` | 23 | 0 | 23 | 0.0% | 9 | 0 | 0 | 0 | 0 | 0 |
| `org.apache.commons.lang3.builder` | 626 | 5 | 621 | 0.8% | 151 | 4 | 0 | 0 | 0 | 1 |
| `org.apache.commons.lang3.compare` | 30 | 2 | 28 | 6.7% | 2 | 2 | 0 | 0 | 0 | 0 |
| `org.apache.commons.lang3.concurrent` | 278 | 6 | 272 | 2.2% | 87 | 4 | 0 | 0 | 0 | 2 |
| `org.apache.commons.lang3.concurrent.locks` | 62 | 1 | 61 | 1.6% | 23 | 1 | 0 | 0 | 0 | 0 |
| `org.apache.commons.lang3.event` | 26 | 1 | 25 | 3.8% | 2 | 1 | 0 | 0 | 0 | 0 |
| `org.apache.commons.lang3.exception` | 98 | 1 | 97 | 1.0% | 1 | 1 | 0 | 0 | 0 | 0 |
| `org.apache.commons.lang3.function` | 295 | 21 | 274 | 7.1% | 102 | 21 | 0 | 0 | 0 | 0 |
| `org.apache.commons.lang3.math` | 120 | 15 | 105 | 12.5% | 25 | 15 | 0 | 0 | 0 | 0 |
| `org.apache.commons.lang3.mutable` | 231 | 9 | 222 | 3.9% | 73 | 9 | 0 | 0 | 0 | 0 |
| `org.apache.commons.lang3.reflect` | 220 | 8 | 212 | 3.6% | 13 | 8 | 0 | 0 | 0 | 0 |
| `org.apache.commons.lang3.stream` | 66 | 3 | 63 | 4.5% | 10 | 3 | 0 | 0 | 0 | 0 |
| `org.apache.commons.lang3.text` | 392 | 3 | 389 | 0.8% | 111 | 2 | 1 | 0 | 0 | 0 |
| `org.apache.commons.lang3.text.translate` | 61 | 1 | 60 | 1.6% | 19 | 1 | 0 | 0 | 0 | 0 |
| `org.apache.commons.lang3.time` | 538 | 26 | 512 | 4.8% | 70 | 20 | 0 | 0 | 0 | 6 |
| `org.apache.commons.lang3.tuple` | 73 | 0 | 73 | 0.0% | 30 | 0 | 0 | 0 | 0 | 0 |
| `org.apache.commons.lang3.util` | 56 | 0 | 56 | 0.0% | 3 | 0 | 0 | 0 | 0 | 0 |

### Reason codes

Methods with the code, and reasons. `UNSUPPORTED_INSN` and `UNKNOWN_EXTERNAL` keep their details (the most frequent 100 here; the JSON and the scan report hold all of them).

| Code | Methods | Reasons |
|---|---:|---:|
| `UNSUPPORTED_TYPE` | 3890 | 6689 |
| `UNKNOWN_EXTERNAL` | 3697 | 11293 |
| `UNSUPPORTED_INSN` | 1287 | 3956 |
| `FLOAT` | 311 | 1301 |
| `INVOKEDYNAMIC` | 309 | 419 |
| `UNRESOLVED_DISPATCH` | 251 | 378 |
| `NULL_ELEMENTS` | 179 | 569 |
| `EXCEPTION_HANDLER` | 116 | 116 |
| `CLINIT_SIDE_EFFECT` | 44 | 92 |
| `IDENTITY` | 30 | 30 |
| `MONITOR` | 23 | 33 |
| `ALIAS_RETURN` | 16 | 25 |
| `OBJECT_METHOD` | 10 | 10 |
| `MUTABLE_STATIC` | 3 | 3 |
| `AMBIGUOUS_PATH` | 1 | 1 |

`UNKNOWN_EXTERNAL` by detail:

| Detail | Methods | Reasons |
|---|---:|---:|
| `org.apache.commons.lang3.SystemProperties#getProperty(Ljava/lang/String;)Ljava/lang/String;` | 197 | 197 |
| `java.util.Objects#requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;` | 189 | 236 |
| `java.lang.StringBuilder#toString()Ljava/lang/String;` | 174 | 217 |
| `java.lang.StringBuilder#append(Ljava/lang/String;)Ljava/lang/StringBuilder;` | 152 | 430 |
| `java.lang.StringBuilder#<init>()V` | 143 | 185 |
| `java.lang.String#length()I` | 99 | 179 |
| `org.apache.commons.lang3.StringUtils#isEmpty(Ljava/lang/CharSequence;)Z` | 83 | 97 |
| `java.lang.Object#getClass()Ljava/lang/Class;` | 66 | 82 |
| `java.lang.CharSequence#length()I` | 58 | 107 |
| `java.lang.String#charAt(I)C` | 55 | 120 |
| `java.lang.StringBuilder#append(C)Ljava/lang/StringBuilder;` | 54 | 86 |
| `java.lang.StringBuilder#append(I)Ljava/lang/StringBuilder;` | 46 | 79 |
| `java.lang.Object#equals(Ljava/lang/Object;)Z` | 44 | 283 |
| `java.lang.String#substring(II)Ljava/lang/String;` | 42 | 58 |
| `java.lang.Integer#valueOf(I)Ljava/lang/Integer;` | 38 | 75 |
| `java.lang.String#format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;` | 36 | 53 |
| `java.lang.StringBuilder#append(Ljava/lang/Object;)Ljava/lang/StringBuilder;` | 36 | 46 |
| `java.lang.Class#getName()Ljava/lang/String;` | 33 | 54 |
| `java.lang.StringBuffer#append(Ljava/lang/String;)Ljava/lang/StringBuffer;` | 31 | 58 |
| `java.lang.String#substring(I)Ljava/lang/String;` | 29 | 37 |
| `java.lang.CharSequence#charAt(I)C` | 28 | 85 |
| `java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V` | 28 | 53 |
| `java.util.Iterator#hasNext()Z` | 28 | 32 |
| `org.apache.commons.lang3.ArrayUtils#getLength(Ljava/lang/Object;)I` | 27 | 37 |
| `org.apache.commons.lang3.ArrayUtils#removeAt(Ljava/lang/Object;Ljava/util/BitSet;)Ljava/lang/Object;` | 27 | 27 |
| `java.lang.String#equals(Ljava/lang/Object;)Z` | 26 | 95 |
| `java.util.Calendar#get(I)I` | 26 | 79 |
| `org.apache.commons.lang3.Validate#isTrue(ZLjava/lang/String;[Ljava/lang/Object;)V` | 26 | 34 |
| `org.apache.commons.lang3.text.StrBuilder#ensureCapacity(I)Lorg/apache/commons/lang3/text/StrBuilder;` | 26 | 31 |
| `java.util.Iterator#next()Ljava/lang/Object;` | 26 | 30 |
| `java.util.Map#get(Ljava/lang/Object;)Ljava/lang/Object;` | 26 | 30 |
| `org.apache.commons.lang3.ArrayUtils#addExact(ILjava/lang/Object;)I` | 26 | 26 |
| `java.lang.Integer#intValue()I` | 25 | 32 |
| `java.lang.Class#getComponentType()Ljava/lang/Class;` | 25 | 26 |
| `java.lang.String#toCharArray()[C` | 25 | 26 |
| `java.lang.Number#<init>()V` | 25 | 25 |
| `java.util.Objects#requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;` | 23 | 28 |
| `java.util.ArrayList#<init>()V` | 23 | 25 |
| `java.util.List#add(Ljava/lang/Object;)Z` | 22 | 34 |
| `java.lang.Character#charCount(I)I` | 22 | 25 |
| `java.util.stream.Stream#filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;` | 22 | 25 |
| `java.lang.Boolean#valueOf(Z)Ljava/lang/Boolean;` | 22 | 24 |
| `java.lang.StringBuilder#<init>(I)V` | 22 | 22 |
| `java.util.BitSet#set(I)V` | 22 | 22 |
| `java.util.stream.Stream#collect(Ljava/util/stream/Collector;)Ljava/lang/Object;` | 21 | 23 |
| `org.apache.commons.lang3.text.StrBuilder#append(Ljava/lang/String;)Lorg/apache/commons/lang3/text/StrBuilder;` | 20 | 24 |
| `java.util.BitSet#<init>()V` | 20 | 20 |
| `org.apache.commons.lang3.Validate#getMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;` | 20 | 20 |
| `java.util.Collection#stream()Ljava/util/stream/Stream;` | 19 | 21 |
| `java.lang.String#isEmpty()Z` | 19 | 20 |
| `org.apache.commons.lang3.builder.ToStringStyle#appendFieldEnd(Ljava/lang/StringBuffer;Ljava/lang/String;)V` | 19 | 19 |
| `org.apache.commons.lang3.RandomStringUtils#secure()Lorg/apache/commons/lang3/RandomStringUtils;` | 18 | 18 |
| `org.apache.commons.lang3.builder.DiffBuilder#add(Ljava/lang/String;Lorg/apache/commons/lang3/builder/DiffBuilder$SerializableSupplier;Lorg/apache/commons/lang3/builder/DiffBuilder$SerializableSupplier;Ljava/lang/Class;)Lorg/apache/commons/lang3/builder/DiffBuilder;` | 18 | 18 |
| `org.apache.commons.lang3.text.StrBuilder#appendNewLine()Lorg/apache/commons/lang3/text/StrBuilder;` | 18 | 18 |
| `org.apache.commons.lang3.ArrayUtils#isEmpty([Ljava/lang/Object;)Z` | 17 | 19 |
| `java.lang.CharSequence#toString()Ljava/lang/String;` | 16 | 28 |
| `java.lang.Long#valueOf(J)Ljava/lang/Long;` | 16 | 27 |
| `java.lang.StringBuilder#length()I` | 16 | 20 |
| `java.lang.Double#isNaN(D)Z` | 16 | 18 |
| `org.apache.commons.lang3.ObjectUtils#toString(Ljava/lang/Object;)Ljava/lang/String;` | 16 | 16 |
| `org.apache.commons.lang3.text.StrBuilder#toString()Ljava/lang/String;` | 16 | 16 |
| `org.apache.commons.lang3.text.translate.CharSequenceTranslator#translate(Ljava/lang/CharSequence;)Ljava/lang/String;` | 16 | 16 |
| `java.util.List#toArray([Ljava/lang/Object;)[Ljava/lang/Object;` | 15 | 16 |
| `java.lang.Class#isArray()Z` | 15 | 15 |
| `java.lang.Iterable#forEach(Ljava/util/function/Consumer;)V` | 15 | 15 |
| `org.apache.commons.lang3.builder.ToStringStyle#appendNullText(Ljava/lang/StringBuffer;Ljava/lang/String;)V` | 15 | 15 |
| `org.apache.commons.lang3.text.StrBuilder#appendNull()Lorg/apache/commons/lang3/text/StrBuilder;` | 15 | 15 |
| `org.apache.commons.lang3.text.StrSubstitutor#substitute(Lorg/apache/commons/lang3/text/StrBuilder;II)Z` | 15 | 15 |
| `java.util.Map#put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;` | 14 | 49 |
| `java.lang.Double#valueOf(D)Ljava/lang/Double;` | 14 | 23 |
| `java.lang.String#indexOf(I)I` | 14 | 20 |
| `java.util.List#size()I` | 14 | 18 |
| `java.util.Objects#equals(Ljava/lang/Object;Ljava/lang/Object;)Z` | 14 | 18 |
| `java.lang.Class#getSimpleName()Ljava/lang/String;` | 14 | 17 |
| `java.util.Objects#toString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;` | 14 | 14 |
| `org.apache.commons.lang3.LocaleUtils#toLocale(Ljava/util/Locale;)Ljava/util/Locale;` | 14 | 14 |
| `java.lang.String#<init>([CII)V` | 13 | 19 |
| `java.util.Set#add(Ljava/lang/Object;)Z` | 13 | 19 |
| `java.lang.Boolean#booleanValue()Z` | 13 | 14 |
| `java.util.Calendar#getTime()Ljava/util/Date;` | 13 | 14 |
| `java.lang.ThreadLocal#get()Ljava/lang/Object;` | 13 | 13 |
| `org.apache.commons.lang3.ArrayUtils#nullToEmpty([Ljava/lang/Object;)[Ljava/lang/Object;` | 13 | 13 |
| `org.apache.commons.lang3.ArrayUtils#setAll([Ljava/lang/Object;Ljava/util/function/IntFunction;)[Ljava/lang/Object;` | 13 | 13 |
| `java.text.ParsePosition#getIndex()I` | 12 | 40 |
| `org.apache.commons.lang3.builder.MultilineRecursiveToStringStyle#resetIndent()V` | 12 | 23 |
| `java.lang.Class#isPrimitive()Z` | 12 | 19 |
| `java.lang.Class#getSuperclass()Ljava/lang/Class;` | 12 | 18 |
| `java.lang.Appendable#append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;` | 12 | 17 |
| `java.lang.Character#valueOf(C)Ljava/lang/Character;` | 12 | 16 |
| `java.lang.Comparable#compareTo(Ljava/lang/Object;)I` | 12 | 16 |
| `java.util.stream.Stream#map(Ljava/util/function/Function;)Ljava/util/stream/Stream;` | 12 | 15 |
| `org.apache.commons.lang3.StringUtils#length(Ljava/lang/CharSequence;)I` | 12 | 14 |
| `java.lang.Character#isWhitespace(C)Z` | 12 | 13 |
| `java.lang.String#valueOf(C)Ljava/lang/String;` | 12 | 13 |
| `java.lang.Character#codePointAt(Ljava/lang/CharSequence;I)I` | 12 | 12 |
| `org.apache.commons.lang3.math.NumberUtils#validateArray(Ljava/lang/Object;)V` | 12 | 12 |
| `org.apache.commons.lang3.stream.Streams#of([Ljava/lang/Object;)Ljava/util/stream/Stream;` | 12 | 12 |
| `java.lang.Character#isHighSurrogate(C)Z` | 11 | 17 |
| `java.util.HashMap#<init>()V` | 11 | 16 |
| `java.lang.Character#isLowSurrogate(C)Z` | 11 | 15 |

2638 more details, each in at most 11 methods, are in the JSON and the scan report.

`UNSUPPORTED_INSN` by detail:

| Detail | Methods | Reasons |
|---|---:|---:|
| `ldc` | 787 | 2342 |
| `new` | 350 | 508 |
| `putstatic` | 130 | 512 |
| `instanceof` | 101 | 233 |
| `getstatic` | 84 | 220 |
| `invokevirtual` | 47 | 78 |
| `checkcast` | 34 | 34 |
| `getfield` | 14 | 14 |
| `putfield` | 10 | 10 |
| `aload` | 1 | 2 |
| `athrow` | 1 | 2 |
| `areturn` | 1 | 1 |

### Near-misses

Rejected methods whose reasons are one code and one detail, grouped by it (`docs/scan.md` section 3), largest first.

| Reason | Methods |
|---|---:|
| `UNSUPPORTED_TYPE:Ljava/lang/Object;` | 74 |
| `UNSUPPORTED_TYPE:Ljava/lang/String;` | 38 |
| `UNRESOLVED_DISPATCH` | 28 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/CharRange;` | 18 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/builder/ToStringStyle;` | 17 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/text/StrBuilder;` | 17 |
| `ALIAS_RETURN` | 16 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/builder/HashCodeBuilder;` | 14 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/mutable/MutableByte;` | 14 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/mutable/MutableShort;` | 14 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/mutable/MutableInt;` | 13 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/mutable/MutableLong;` | 13 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/builder/EqualsBuilder;` | 12 |
| `UNKNOWN_EXTERNAL:java.lang.Number#<init>()V` | 10 |
| `UNSUPPORTED_INSN:putstatic` | 10 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/text/StrMatcher;` | 10 |
| `INVOKEDYNAMIC` | 9 |
| `IDENTITY` | 8 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#getLength(Ljava/lang/Object;)I` | 8 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.math.NumberUtils#validateArray(Ljava/lang/Object;)V` | 8 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/text/StrTokenizer;` | 8 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.builder.ToStringStyle#<init>()V` | 7 |
| `UNSUPPORTED_TYPE:Ljava/util/function/Supplier;` | 7 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#addExact(ILjava/lang/Object;)I` | 6 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#isArrayEmpty(Ljava/lang/Object;)Z` | 6 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.BitField#intMask()J` | 6 |
| `UNSUPPORTED_INSN:invokevirtual` | 6 |
| `UNSUPPORTED_TYPE:Ljava/lang/reflect/Type;` | 6 |
| `UNSUPPORTED_TYPE:Ljava/util/List;` | 6 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/builder/ReflectionToStringBuilder;` | 6 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/concurrent/TimedSemaphore$Builder;` | 6 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/math/Fraction;` | 6 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/text/StrSubstitutor;` | 6 |
| `FLOAT:D` | 5 |
| `MONITOR` | 5 |
| `UNSUPPORTED_TYPE:Ljava/util/Set;` | 5 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/arch/Processor$Type;` | 5 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/text/translate/NumericEntityEscaper;` | 5 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/text/translate/UnicodeEscaper;` | 5 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#isEmpty([Z)Z` | 4 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.builder.AbstractReflection$AbstractBuilder#<init>()V` | 4 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.concurrent.AbstractConcurrentInitializer$AbstractBuilder#<init>()V` | 4 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.concurrent.locks.LockingVisitors$LockVisitor#<init>(Lorg/apache/commons/lang3/concurrent/locks/LockingVisitors$LockVisitor$LVBuilder;Lorg/apache/commons/lang3/concurrent/locks/LockingVisitors$1;)V` | 4 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.math.Fraction#<init>(II)V` | 4 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.text.StrBuilder#append(C)Lorg/apache/commons/lang3/text/StrBuilder;` | 4 |
| `UNSUPPORTED_TYPE:Ljava/lang/Integer;` | 4 |
| `UNSUPPORTED_TYPE:Ljava/text/Format;` | 4 |
| `UNSUPPORTED_TYPE:Ljava/util/stream/Stream;` | 4 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/Strings;` | 4 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/concurrent/EventCountCircuitBreaker;` | 4 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/text/StrBuilder$StrBuilderReader;` | 4 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/text/translate/JavaUnicodeEscaper;` | 4 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/time/FastDateParser$Strategy;` | 4 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/time/GmtTimeZone;` | 4 |
| `UNSUPPORTED_TYPE:[Ljava/lang/Object;` | 4 |
| `UNSUPPORTED_TYPE:[Ljava/lang/String;` | 4 |
| `UNKNOWN_EXTERNAL:java.lang.Byte#compare(BB)I` | 3 |
| `UNKNOWN_EXTERNAL:java.lang.Integer#compare(II)I` | 3 |
| `UNKNOWN_EXTERNAL:java.lang.Long#compare(JJ)I` | 3 |
| `UNKNOWN_EXTERNAL:java.lang.Short#compare(SS)I` | 3 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#isEmpty([B)Z` | 3 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#isEmpty([C)Z` | 3 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#isEmpty([I)Z` | 3 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#isEmpty([J)Z` | 3 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#isEmpty([S)Z` | 3 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.text.StrBuilder#ensureCapacity(I)Lorg/apache/commons/lang3/text/StrBuilder;` | 3 |
| `UNSUPPORTED_INSN:checkcast` | 3 |
| `UNSUPPORTED_TYPE:Ljava/lang/CharSequence;` | 3 |
| `UNSUPPORTED_TYPE:Ljava/lang/Class;` | 3 |
| `UNSUPPORTED_TYPE:Ljava/lang/StringBuffer;` | 3 |
| `UNSUPPORTED_TYPE:Ljava/util/Comparator;` | 3 |
| `UNSUPPORTED_TYPE:Ljava/util/concurrent/ScheduledExecutorService;` | 3 |
| `UNSUPPORTED_TYPE:Ljava/util/concurrent/TimeUnit;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/RandomStringUtils;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/RandomUtils;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/builder/AbstractReflection$AbstractBuilder;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/builder/CompareToBuilder;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/concurrent/ConcurrentUtils$ConstantFuture;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/reflect/TypeUtils$WildcardTypeBuilder;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/text/StrLookup;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/time/DurationFormatUtils$Token;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/time/StopWatch$State$1;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/time/StopWatch$State$2;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/time/StopWatch$State$3;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/time/StopWatch$State$4;` | 3 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#swap([BIII)V` | 2 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#swap([CIII)V` | 2 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#swap([IIII)V` | 2 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#swap([JIII)V` | 2 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#swap([SIII)V` | 2 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#swap([ZIII)V` | 2 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.BitField#clear(I)I` | 2 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.BitField#getRawValue(I)I` | 2 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.BitField#set(I)I` | 2 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.builder.RecursiveToStringStyle#<init>(Lorg/apache/commons/lang3/builder/RecursiveToStringStyle$Builder;)V` | 2 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.concurrent.AbstractCircuitBreaker#isOpen()Z` | 2 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.math.Fraction#addSub(Lorg/apache/commons/lang3/math/Fraction;Z)Lorg/apache/commons/lang3/math/Fraction;` | 2 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.text.StrBuilder#deleteImpl(III)V` | 2 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.text.StrBuilder#indexOf(Lorg/apache/commons/lang3/text/StrMatcher;I)I` | 2 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.text.StrBuilder#replace(Lorg/apache/commons/lang3/text/StrMatcher;Ljava/lang/String;III)Lorg/apache/commons/lang3/text/StrBuilder;` | 2 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.text.StrSubstitutor#substitute(Lorg/apache/commons/lang3/text/StrBuilder;II)Z` | 2 |
| `UNSUPPORTED_INSN:getstatic` | 2 |
| `UNSUPPORTED_TYPE:Ljava/lang/Boolean;` | 2 |
| `UNSUPPORTED_TYPE:Ljava/lang/Thread$UncaughtExceptionHandler;` | 2 |
| `UNSUPPORTED_TYPE:Ljava/util/Iterator;` | 2 |
| `UNSUPPORTED_TYPE:Ljava/util/Locale;` | 2 |
| `UNSUPPORTED_TYPE:Ljava/util/Map;` | 2 |
| `UNSUPPORTED_TYPE:Ljava/util/TimeZone;` | 2 |
| `UNSUPPORTED_TYPE:Ljava/util/concurrent/ConcurrentMap;` | 2 |
| `UNSUPPORTED_TYPE:Ljava/util/concurrent/ThreadFactory;` | 2 |
| `UNSUPPORTED_TYPE:Ljava/util/function/Function;` | 2 |
| `UNSUPPORTED_TYPE:Ljava/util/function/Predicate;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/AppendableJoiner$Builder;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/CharRange$CharacterIterator;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/Streams$FailableStream;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/Strings$Builder;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/arch/Processor$Arch;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/builder/AbstractSupplier;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/builder/HashCodeBuilder$Builder;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/concurrent/BasicThreadFactory$Builder;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/concurrent/EventCountCircuitBreaker$AbstractStateStrategy;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableBiPredicate;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableDoublePredicate;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableFunction;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableIntPredicate;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableLongPredicate;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailablePredicate;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/stream/Streams$FailableStream;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/text/StrBuilder$StrBuilderWriter;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/time/FastDateParser;` | 2 |
| `UNSUPPORTED_TYPE:[Ljava/lang/reflect/Type;` | 2 |
| `UNSUPPORTED_TYPE:[Ljava/text/Format;` | 2 |
| `AMBIGUOUS_PATH` | 1 |
| `MUTABLE_STATIC` | 1 |
| `NULL_ELEMENTS` | 1 |
| `UNKNOWN_EXTERNAL:java.io.Reader#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:java.io.Writer#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:java.lang.Character#compare(CC)I` | 1 |
| `UNKNOWN_EXTERNAL:java.lang.Character#isWhitespace(I)Z` | 1 |
| `UNKNOWN_EXTERNAL:java.lang.Math#addExact(II)I` | 1 |
| `UNKNOWN_EXTERNAL:java.lang.System#nanoTime()J` | 1 |
| `UNKNOWN_EXTERNAL:java.util.Arrays#binarySearch([CC)I` | 1 |
| `UNKNOWN_EXTERNAL:java.util.Arrays#fill([CIIC)V` | 1 |
| `UNKNOWN_EXTERNAL:java.util.Arrays#sort([B)V` | 1 |
| `UNKNOWN_EXTERNAL:java.util.Arrays#sort([C)V` | 1 |
| `UNKNOWN_EXTERNAL:java.util.Arrays#sort([I)V` | 1 |
| `UNKNOWN_EXTERNAL:java.util.Arrays#sort([J)V` | 1 |
| `UNKNOWN_EXTERNAL:java.util.Arrays#sort([S)V` | 1 |
| `UNKNOWN_EXTERNAL:java.util.StringTokenizer#hasMoreElements()Z` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayFill#clear([CII)[C` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayFill#fill([BB)[B` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayFill#fill([CC)[C` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayFill#fill([CIIC)[C` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#contains([II)Z` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#indexOf([BB)I` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#indexOf([BBI)I` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#indexOf([CC)I` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#indexOf([CCI)I` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#indexOf([II)I` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#indexOf([III)I` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#indexOf([JJ)I` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#indexOf([JJI)I` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#indexOf([SS)I` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#indexOf([SSI)I` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#indexOf([ZZ)I` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#indexOf([ZZI)I` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#lastIndexOf([ZZI)I` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#shift([BIII)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#shift([CIII)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#shift([IIII)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#shift([JIII)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#shift([SIII)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.ArrayUtils#shift([ZIII)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.BitField#getValue(I)I` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.BitField#setValue(II)I` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.Conversion#binaryBeMsb0ToHexDigit([ZI)C` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.Conversion#binaryToHexDigitMsb0_4bits([ZI)C` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.Functions#run(Lorg/apache/commons/lang3/Functions$FailableRunnable;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.RandomUtils#randomInt(II)I` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.RandomUtils#randomLong(J)J` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.builder.AbstractReflection#getForceAccessible()Z` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.builder.CompareToBuilder#builder()Lorg/apache/commons/lang3/builder/CompareToBuilder$Builder;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.builder.CompareToBuilder$Builder#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.builder.CompareToBuilder$Builder#<init>(Lorg/apache/commons/lang3/builder/CompareToBuilder$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.builder.DiffBuilder$Builder#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.builder.EqualsBuilder$Builder#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.builder.EqualsBuilder$Builder#<init>(Lorg/apache/commons/lang3/builder/EqualsBuilder$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.builder.HashCodeBuilder#<init>(Lorg/apache/commons/lang3/builder/HashCodeBuilder$Builder;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.builder.HashCodeBuilder#<init>(Lorg/apache/commons/lang3/builder/HashCodeBuilder$Builder;Lorg/apache/commons/lang3/builder/HashCodeBuilder$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.builder.HashCodeBuilder$Builder#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.builder.HashCodeBuilder$Builder#<init>(Lorg/apache/commons/lang3/builder/HashCodeBuilder$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.builder.RecursiveToStringStyle#<init>(Lorg/apache/commons/lang3/builder/RecursiveToStringStyle$Builder;Lorg/apache/commons/lang3/builder/RecursiveToStringStyle$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.builder.ReflectionDiffBuilder#<init>(Lorg/apache/commons/lang3/builder/ReflectionDiffBuilder$Builder;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.builder.ReflectionDiffBuilder#<init>(Lorg/apache/commons/lang3/builder/ReflectionDiffBuilder$Builder;Lorg/apache/commons/lang3/builder/ReflectionDiffBuilder$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.builder.ReflectionDiffBuilder$Builder#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.builder.ReflectionDiffBuilder$Builder#build()Lorg/apache/commons/lang3/builder/ReflectionDiffBuilder;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.builder.ToStringBuilder#<init>(Lorg/apache/commons/lang3/builder/ToStringBuilder$Builder;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.builder.ToStringBuilder#<init>(Lorg/apache/commons/lang3/builder/ToStringBuilder$Builder;Lorg/apache/commons/lang3/builder/ToStringBuilder$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.builder.ToStringBuilder$Builder#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.builder.ToStringBuilder$Builder#<init>(Lorg/apache/commons/lang3/builder/ToStringBuilder$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.concurrent.AtomicInitializer#<init>(Lorg/apache/commons/lang3/function/FailableSupplier;Lorg/apache/commons/lang3/function/FailableConsumer;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.concurrent.AtomicInitializer#<init>(Lorg/apache/commons/lang3/function/FailableSupplier;Lorg/apache/commons/lang3/function/FailableConsumer;Lorg/apache/commons/lang3/concurrent/AtomicInitializer$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.concurrent.AtomicInitializer$Builder#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.concurrent.AtomicSafeInitializer#<init>(Lorg/apache/commons/lang3/function/FailableSupplier;Lorg/apache/commons/lang3/function/FailableConsumer;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.concurrent.AtomicSafeInitializer#<init>(Lorg/apache/commons/lang3/function/FailableSupplier;Lorg/apache/commons/lang3/function/FailableConsumer;Lorg/apache/commons/lang3/concurrent/AtomicSafeInitializer$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.concurrent.AtomicSafeInitializer$Builder#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.concurrent.BackgroundInitializer#<init>(Ljava/util/concurrent/ExecutorService;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.concurrent.BackgroundInitializer$Builder#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.concurrent.BasicThreadFactory#<init>(Lorg/apache/commons/lang3/concurrent/BasicThreadFactory$Builder;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.concurrent.BasicThreadFactory$Builder#daemon(Z)Lorg/apache/commons/lang3/concurrent/BasicThreadFactory$Builder;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.concurrent.EventCountCircuitBreaker#performStateCheck(I)Z` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.concurrent.LazyInitializer#<init>(Lorg/apache/commons/lang3/function/FailableSupplier;Lorg/apache/commons/lang3/function/FailableConsumer;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.concurrent.LazyInitializer#<init>(Lorg/apache/commons/lang3/function/FailableSupplier;Lorg/apache/commons/lang3/function/FailableConsumer;Lorg/apache/commons/lang3/concurrent/LazyInitializer$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.concurrent.LazyInitializer$Builder#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.concurrent.Memoizer#<init>(Lorg/apache/commons/lang3/concurrent/Computable;Z)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.concurrent.TimedSemaphore#<init>(Lorg/apache/commons/lang3/concurrent/TimedSemaphore$Builder;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.concurrent.TimedSemaphore#<init>(Lorg/apache/commons/lang3/concurrent/TimedSemaphore$Builder;Lorg/apache/commons/lang3/concurrent/TimedSemaphore$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.concurrent.TimedSemaphore#getLimit()I` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.concurrent.locks.LockingVisitors$LockVisitor#<init>(Lorg/apache/commons/lang3/concurrent/locks/LockingVisitors$LockVisitor$LVBuilder;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.concurrent.locks.LockingVisitors$ReadWriteLockVisitor#<init>(Lorg/apache/commons/lang3/concurrent/locks/LockingVisitors$ReadWriteLockVisitor$Builder;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.concurrent.locks.LockingVisitors$ReadWriteLockVisitor#<init>(Lorg/apache/commons/lang3/concurrent/locks/LockingVisitors$ReadWriteLockVisitor$Builder;Lorg/apache/commons/lang3/concurrent/locks/LockingVisitors$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.concurrent.locks.LockingVisitors$ReadWriteLockVisitor$Builder#get()Lorg/apache/commons/lang3/concurrent/locks/LockingVisitors$ReadWriteLockVisitor;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.concurrent.locks.LockingVisitors$ReentrantLockVisitor#<init>(Lorg/apache/commons/lang3/concurrent/locks/LockingVisitors$ReentrantLockVisitor$Builder;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.concurrent.locks.LockingVisitors$ReentrantLockVisitor#<init>(Lorg/apache/commons/lang3/concurrent/locks/LockingVisitors$ReentrantLockVisitor$Builder;Lorg/apache/commons/lang3/concurrent/locks/LockingVisitors$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.concurrent.locks.LockingVisitors$ReentrantLockVisitor$Builder#get()Lorg/apache/commons/lang3/concurrent/locks/LockingVisitors$ReentrantLockVisitor;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.concurrent.locks.LockingVisitors$StampedLockVisitor#<init>(Lorg/apache/commons/lang3/concurrent/locks/LockingVisitors$StampedLockVisitor$Builder;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.concurrent.locks.LockingVisitors$StampedLockVisitor#<init>(Lorg/apache/commons/lang3/concurrent/locks/LockingVisitors$StampedLockVisitor$Builder;Lorg/apache/commons/lang3/concurrent/locks/LockingVisitors$1;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.concurrent.locks.LockingVisitors$StampedLockVisitor$Builder#get()Lorg/apache/commons/lang3/concurrent/locks/LockingVisitors$StampedLockVisitor;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.function.Failable#run(Lorg/apache/commons/lang3/function/FailableRunnable;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.math.Fraction#negate()Lorg/apache/commons/lang3/math/Fraction;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.text.StrBuilder#append([C)Lorg/apache/commons/lang3/text/StrBuilder;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.text.StrBuilder#append([CII)Lorg/apache/commons/lang3/text/StrBuilder;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.text.StrBuilder#charAt(I)C` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.text.StrBuilder#delete(II)Lorg/apache/commons/lang3/text/StrBuilder;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.text.StrBuilder#getChars(II[CI)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.text.StrBuilder#lastIndexOf(Lorg/apache/commons/lang3/text/StrMatcher;I)I` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.text.StrBuilder$StrBuilderTokenizer#<init>(Lorg/apache/commons/lang3/text/StrBuilder;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.text.StrMatcher#noneMatcher()Lorg/apache/commons/lang3/text/StrMatcher;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.text.StrSubstitutor#setVariablePrefixMatcher(Lorg/apache/commons/lang3/text/StrMatcher;)Lorg/apache/commons/lang3/text/StrSubstitutor;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.text.StrSubstitutor#setVariableSuffixMatcher(Lorg/apache/commons/lang3/text/StrMatcher;)Lorg/apache/commons/lang3/text/StrSubstitutor;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.text.StrSubstitutor#substitute(Lorg/apache/commons/lang3/text/StrBuilder;IILjava/util/List;)I` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.text.StrTokenizer#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.text.StrTokenizer#<init>([CC)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.text.StrTokenizer#<init>([CLorg/apache/commons/lang3/text/StrMatcher;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.text.StrTokenizer#checkTokenized()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.text.StrTokenizer#getCSVClone()Lorg/apache/commons/lang3/text/StrTokenizer;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.text.StrTokenizer#getTSVClone()Lorg/apache/commons/lang3/text/StrTokenizer;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.text.StrTokenizer#setDelimiterMatcher(Lorg/apache/commons/lang3/text/StrMatcher;)Lorg/apache/commons/lang3/text/StrTokenizer;` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.time.AbstractFormatCache#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.time.FastDatePrinter#hashCode()I` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.time.StopWatch#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.time.StopWatch#<init>(Ljava/lang/String;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.time.StopWatch#getNanoTime()J` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.lang3.time.StopWatch#getSplitNanoTime()J` | 1 |
| `UNSUPPORTED_INSN:areturn` | 1 |
| `UNSUPPORTED_TYPE:Ljava/io/Writer;` | 1 |
| `UNSUPPORTED_TYPE:Ljava/lang/Comparable;` | 1 |
| `UNSUPPORTED_TYPE:Ljava/lang/Thread;` | 1 |
| `UNSUPPORTED_TYPE:Ljava/lang/ThreadGroup;` | 1 |
| `UNSUPPORTED_TYPE:Ljava/time/Instant;` | 1 |
| `UNSUPPORTED_TYPE:Ljava/util/BitSet;` | 1 |
| `UNSUPPORTED_TYPE:Ljava/util/Date;` | 1 |
| `UNSUPPORTED_TYPE:Ljava/util/concurrent/ExecutorService;` | 1 |
| `UNSUPPORTED_TYPE:Ljava/util/concurrent/Future;` | 1 |
| `UNSUPPORTED_TYPE:Ljava/util/concurrent/atomic/AtomicReference;` | 1 |
| `UNSUPPORTED_TYPE:Ljava/util/function/BiConsumer;` | 1 |
| `UNSUPPORTED_TYPE:Ljava/util/function/BinaryOperator;` | 1 |
| `UNSUPPORTED_TYPE:Ljava/util/function/Consumer;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/ClassUtils$1;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/ClassUtils$2;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/SerializationException;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/StringEscapeUtils$CsvEscaper;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/StringEscapeUtils$CsvUnescaper;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/Strings$CiStrings;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/Strings$CsStrings;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/builder/AbstractReflection;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/builder/DiffBuilder$Builder;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/concurrent/AbstractCircuitBreaker$State;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/concurrent/BackgroundInitializer;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/concurrent/CircuitBreakingException;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/concurrent/ConcurrentException;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/concurrent/ConcurrentRuntimeException;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/concurrent/ConstantInitializer;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/concurrent/EventCountCircuitBreaker$StateStrategyClosed;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/concurrent/EventCountCircuitBreaker$StateStrategyOpen;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/concurrent/ThresholdCircuitBreaker;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/concurrent/TimedSemaphore;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/concurrent/locks/LockingVisitors$ReadWriteLockVisitor$Builder;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/concurrent/locks/LockingVisitors$ReentrantLockVisitor$Builder;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/concurrent/locks/LockingVisitors$StampedLockVisitor$Builder;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/BooleanConsumer;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/ByteConsumer;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableBiConsumer;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableBiFunction;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableByteConsumer;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableConsumer;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableDoubleConsumer;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableDoubleFunction;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableDoubleToIntFunction;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableDoubleToLongFunction;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableDoubleUnaryOperator;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableIntConsumer;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableIntFunction;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableIntToDoubleFunction;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableIntToFloatFunction;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableIntToLongFunction;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableIntUnaryOperator;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableLongConsumer;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableLongFunction;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableLongToDoubleFunction;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableLongToIntFunction;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableLongUnaryOperator;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableObjDoubleConsumer;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableObjIntConsumer;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableObjLongConsumer;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableSupplier;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableToBooleanFunction;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableToDoubleBiFunction;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableToDoubleFunction;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableToIntBiFunction;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableToIntFunction;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableToLongBiFunction;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/function/FailableToLongFunction;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/mutable/MutableObject;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/reflect/MemberUtils$Executable;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/text/StrLookup$SystemPropertiesStrLookup;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/text/StrMatcher$CharMatcher;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/text/StrMatcher$NoMatcher;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/text/StrMatcher$StringMatcher;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/text/StrMatcher$TrimMatcher;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/text/translate/CharSequenceTranslator;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/text/translate/OctalUnescaper;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/time/DateUtils$DateIterator;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/time/FastDateParser$CopyQuotedStrategy;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/time/FastDateParser$NumberStrategy;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/time/FastDateParser$PatternStrategy;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/time/FastDatePrinter$Iso8601_Rule;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/time/FastDatePrinter;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/time/ImmutableTimeZone;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/time/StopWatch;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/tuple/ImmutablePair;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/tuple/ImmutableTriple;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/tuple/Pair;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/lang3/tuple/Triple;` | 1 |
| `UNSUPPORTED_TYPE:[Ljava/lang/Class;` | 1 |
| `UNSUPPORTED_TYPE:[Lorg/apache/commons/lang3/time/DurationFormatUtils$Token;` | 1 |
| `UNSUPPORTED_TYPE:[Lorg/apache/commons/lang3/tuple/ImmutablePair;` | 1 |
| `UNSUPPORTED_TYPE:[Lorg/apache/commons/lang3/tuple/ImmutableTriple;` | 1 |
| `UNSUPPORTED_TYPE:[Lorg/apache/commons/lang3/tuple/MutablePair;` | 1 |
| `UNSUPPORTED_TYPE:[Lorg/apache/commons/lang3/tuple/MutableTriple;` | 1 |
| `UNSUPPORTED_TYPE:[Lorg/apache/commons/lang3/tuple/Pair;` | 1 |
| `UNSUPPORTED_TYPE:[Lorg/apache/commons/lang3/tuple/Triple;` | 1 |
| `UNSUPPORTED_TYPE:[[Ljava/lang/String;` | 1 |

### Hazard flags

| Flag | Accepted methods |
|---|---:|
| `narrow-array` | 18 |
| `narrowing` | 15 |
| `shift` | 13 |
| `narrow-field` | 10 |
| `division` | 1 |

### Callee-closure sizes

The methods a differential unit holds for each accepted method it could build, itself not counted (215 methods; largest 4, mean 0.3).

| Size | 0 | 1 | 2-4 | 5-9 | 10-19 | 20-49 | 50+ |
|---|---:|---:|---:|---:|---:|---:|---:|
| Methods | 182 | 16 | 17 | 0 | 0 | 0 | 0 |

### The three counts

- **(a) `typeSwitch` sites:** 0 `invokedynamic` sites with bootstrap `java/lang/runtime/SwitchBootstraps.typeSwitch` in 439 classes. All bootstraps: `java/lang/invoke/LambdaMetafactory.altMetafactory` 72, `java/lang/invoke/LambdaMetafactory.metafactory` 347.
- **(b) `kotlin/jvm/internal/Intrinsics` call sites:** 0 in all; per descriptor in `docs/runs/M7-scan/intrinsics-commons-lang3.txt`.
- **(c) Refusals of reducible code:** 0 rejected methods whose one reason is an `UNSUPPORTED_INSN` at an instruction no path reaches (dead code); 0 `UNSUPPORTED_INSN:getstatic` refusals at `kotlin/Unit.INSTANCE` in 0 methods.

### Differential

215 accepted methods compared (0 accepted static initializers are not: a class runs one, with no input): 196 pass, 1 mismatch, 0 monitor violation, 0 timeout, 18 failure; 25396 rows, 196 results memoized. JVM 11298 ms, model 8130 ms (stored times included).

| Result | Method | Detail | Case |
|---|---|---|---|
| failure | `org.apache.commons.lang3.BitField#clear(J)J` | achates.jvmrun.JvmRunException: object input org.apache.commons.lang3.BitField: java.lang.NoSuchMethodException: org.apache.commons.lang3.BitField.<init>() |  |
| failure | `org.apache.commons.lang3.BitField#getRawValue(J)J` | achates.jvmrun.JvmRunException: object input org.apache.commons.lang3.BitField: java.lang.NoSuchMethodException: org.apache.commons.lang3.BitField.<init>() |  |
| failure | `org.apache.commons.lang3.BitField#getValue(J)J` | achates.jvmrun.JvmRunException: object input org.apache.commons.lang3.BitField: java.lang.NoSuchMethodException: org.apache.commons.lang3.BitField.<init>() |  |
| failure | `org.apache.commons.lang3.BitField#isAllSet(J)Z` | achates.jvmrun.JvmRunException: object input org.apache.commons.lang3.BitField: java.lang.NoSuchMethodException: org.apache.commons.lang3.BitField.<init>() |  |
| failure | `org.apache.commons.lang3.BitField#isSet(J)Z` | achates.jvmrun.JvmRunException: object input org.apache.commons.lang3.BitField: java.lang.NoSuchMethodException: org.apache.commons.lang3.BitField.<init>() |  |
| failure | `org.apache.commons.lang3.BitField#set(J)J` | achates.jvmrun.JvmRunException: object input org.apache.commons.lang3.BitField: java.lang.NoSuchMethodException: org.apache.commons.lang3.BitField.<init>() |  |
| failure | `org.apache.commons.lang3.BitField#setBoolean(JZ)J` | achates.jvmrun.JvmRunException: object input org.apache.commons.lang3.BitField: java.lang.NoSuchMethodException: org.apache.commons.lang3.BitField.<init>() |  |
| failure | `org.apache.commons.lang3.BitField#setValue(JJ)J` | achates.jvmrun.JvmRunException: object input org.apache.commons.lang3.BitField: java.lang.NoSuchMethodException: org.apache.commons.lang3.BitField.<init>() |  |
| failure | `org.apache.commons.lang3.ThreadUtils$AlwaysTruePredicate#<init>(Lorg/apache/commons/lang3/ThreadUtils$1;)V` | achates.jvmrun.JvmRunException: object input org.apache.commons.lang3.ThreadUtils$1: java.lang.NoSuchMethodException: org.apache.commons.lang3.ThreadUtils$1.<init>() |  |
| failure | `org.apache.commons.lang3.builder.RecursiveToStringStyle$Builder#<init>(Lorg/apache/commons/lang3/builder/RecursiveToStringStyle$1;)V` | achates.jvmrun.JvmRunException: object input org.apache.commons.lang3.builder.RecursiveToStringStyle$1: java.lang.NoSuchMethodException: org.apache.commons.lang3.builder.RecursiveToStringStyle$1.<init>() |  |
| failure | `org.apache.commons.lang3.concurrent.EventCountCircuitBreaker$CheckIntervalData#getCheckIntervalStart()J` | achates.jvmrun.JvmRunException: object input org.apache.commons.lang3.concurrent.EventCountCircuitBreaker$CheckIntervalData: java.lang.NoSuchMethodException: org.apache.commons.lang3.concurrent.EventCountCircuitBreaker$CheckIntervalData.<init>() |  |
| failure | `org.apache.commons.lang3.concurrent.EventCountCircuitBreaker$CheckIntervalData#getEventCount()I` | achates.jvmrun.JvmRunException: object input org.apache.commons.lang3.concurrent.EventCountCircuitBreaker$CheckIntervalData: java.lang.NoSuchMethodException: org.apache.commons.lang3.concurrent.EventCountCircuitBreaker$CheckIntervalData.<init>() |  |
| mismatch | `org.apache.commons.lang3.text.StrBuilder#lambda$ensureCapacity$0(I)[C` | 94 row(s) of 387; first row 45 mismatch: jvm {"v":"achates-value/0.1","fail":"out-of-memory"} / model {"v":"achates-value/0.1","fail":"crash"} | `build/eval-corpus/commons-lang3/cases/org.apache.commons.lang3.text.StrBuilder_lambda$ensureCapacity$0_I__C.ndjson` |
| failure | `org.apache.commons.lang3.time.FastDatePrinter$CharacterLiteral#estimateLength()I` | achates.jvmrun.JvmRunException: object input org.apache.commons.lang3.time.FastDatePrinter$CharacterLiteral: java.lang.NoSuchMethodException: org.apache.commons.lang3.time.FastDatePrinter$CharacterLiteral.<init>() |  |
| failure | `org.apache.commons.lang3.time.FastDatePrinter$Iso8601_Rule#estimateLength()I` | achates.jvmrun.JvmRunException: object input org.apache.commons.lang3.time.FastDatePrinter$Iso8601_Rule: java.lang.NoSuchMethodException: org.apache.commons.lang3.time.FastDatePrinter$Iso8601_Rule.<init>() |  |
| failure | `org.apache.commons.lang3.time.FastDatePrinter$PaddedNumberField#estimateLength()I` | achates.jvmrun.JvmRunException: object input org.apache.commons.lang3.time.FastDatePrinter$PaddedNumberField: java.lang.NoSuchMethodException: org.apache.commons.lang3.time.FastDatePrinter$PaddedNumberField.<init>() |  |
| failure | `org.apache.commons.lang3.time.FastDatePrinter$TimeZoneNumberRule#estimateLength()I` | achates.jvmrun.JvmRunException: object input org.apache.commons.lang3.time.FastDatePrinter$TimeZoneNumberRule: java.lang.NoSuchMethodException: org.apache.commons.lang3.time.FastDatePrinter$TimeZoneNumberRule.<init>() |  |
| failure | `org.apache.commons.lang3.time.FastDatePrinter$TwoDigitNumberField#estimateLength()I` | achates.jvmrun.JvmRunException: object input org.apache.commons.lang3.time.FastDatePrinter$TwoDigitNumberField: java.lang.NoSuchMethodException: org.apache.commons.lang3.time.FastDatePrinter$TwoDigitNumberField.<init>() |  |
| failure | `org.apache.commons.lang3.time.FastDatePrinter$UnpaddedNumberField#estimateLength()I` | achates.jvmrun.JvmRunException: object input org.apache.commons.lang3.time.FastDatePrinter$UnpaddedNumberField: java.lang.NoSuchMethodException: org.apache.commons.lang3.time.FastDatePrinter$UnpaddedNumberField.<init>() |  |

A case file is the failing input rows in the pin format of `corpora/regression/` (`achates.diff.Pins`), as the differential found them: not reduced. A mismatch or violation is classified, reduced and pinned by M7-T3.

## joda-time

`realworld/jars/joda-time-2.15.0.jar` (SHA-256 `6bbe1302e5bec0f03eb7e7442334b475bb225361a5498369d6a0a9a472630c33`), java, 248 classes. Class path: `realworld/jars/joda-time-2.15.0.jar`. Scan report: `docs/runs/M7-scan/joda-time.md`.

**Scan.** 4128 methods: 32 accepted (0.8%), 4096 rejected, 1476 near-misses, 0 failures.

### Packages

| Package | Methods | Accepted | Rejected | Rate | Near-misses | pass | mismatch | violation | timeout | failure |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `org.joda.time` | 1661 | 7 | 1654 | 0.4% | 565 | 6 | 0 | 0 | 0 | 1 |
| `org.joda.time.base` | 240 | 0 | 240 | 0.0% | 93 | 0 | 0 | 0 | 0 | 0 |
| `org.joda.time.chrono` | 747 | 3 | 744 | 0.4% | 279 | 2 | 0 | 0 | 0 | 1 |
| `org.joda.time.convert` | 106 | 1 | 105 | 0.9% | 19 | 1 | 0 | 0 | 0 | 0 |
| `org.joda.time.field` | 496 | 4 | 492 | 0.8% | 255 | 4 | 0 | 0 | 0 | 0 |
| `org.joda.time.format` | 676 | 13 | 663 | 1.9% | 217 | 9 | 0 | 0 | 0 | 4 |
| `org.joda.time.tz` | 202 | 4 | 198 | 2.0% | 48 | 4 | 0 | 0 | 0 | 0 |

### Reason codes

Methods with the code, and reasons. `UNSUPPORTED_INSN` and `UNKNOWN_EXTERNAL` keep their details (the most frequent 100 here; the JSON and the scan report hold all of them).

| Code | Methods | Reasons |
|---|---:|---:|
| `UNKNOWN_EXTERNAL` | 2784 | 9024 |
| `UNSUPPORTED_TYPE` | 1824 | 3258 |
| `UNRESOLVED_DISPATCH` | 1270 | 2376 |
| `UNSUPPORTED_INSN` | 534 | 1706 |
| `NULL_ELEMENTS` | 97 | 117 |
| `MUTABLE_STATIC` | 69 | 123 |
| `IDENTITY` | 64 | 89 |
| `EXCEPTION_HANDLER` | 63 | 63 |
| `FLOAT` | 11 | 62 |
| `MONITOR` | 10 | 20 |
| `CLINIT_SIDE_EFFECT` | 10 | 15 |
| `OBJECT_METHOD` | 5 | 5 |

`UNKNOWN_EXTERNAL` by detail:

| Detail | Methods | Reasons |
|---|---:|---:|
| `java.lang.StringBuilder#toString()Ljava/lang/String;` | 145 | 193 |
| `java.lang.StringBuilder#append(Ljava/lang/String;)Ljava/lang/StringBuilder;` | 140 | 449 |
| `java.lang.StringBuilder#<init>()V` | 138 | 186 |
| `org.joda.time.base.BaseSingleFieldPeriod#getValue()I` | 102 | 130 |
| `org.joda.time.DateTimeUtils#getChronology(Lorg/joda/time/Chronology;)Lorg/joda/time/Chronology;` | 66 | 67 |
| `org.joda.time.format.DateTimeFormatterBuilder#<init>()V` | 62 | 78 |
| `org.joda.time.format.DateTimeFormatterBuilder#toFormatter()Lorg/joda/time/format/DateTimeFormatter;` | 62 | 62 |
| `java.lang.String#length()I` | 52 | 98 |
| `org.joda.time.DateTime#withMillis(J)Lorg/joda/time/DateTime;` | 51 | 51 |
| `org.joda.time.LocalDateTime#withLocalMillis(J)Lorg/joda/time/LocalDateTime;` | 49 | 49 |
| `org.joda.time.DateTimeFieldType$StandardDateTimeFieldType#getField(Lorg/joda/time/Chronology;)Lorg/joda/time/DateTimeField;` | 47 | 50 |
| `org.joda.time.MutableDateTime#setMillis(J)V` | 45 | 45 |
| `org.joda.time.format.DateTimeFormatterBuilder#append(Lorg/joda/time/format/DateTimeFormatter;)Lorg/joda/time/format/DateTimeFormatterBuilder;` | 44 | 97 |
| `org.joda.time.base.BasePartial#getValues()[I` | 44 | 44 |
| `java.lang.StringBuilder#append(Ljava/lang/Object;)Ljava/lang/StringBuilder;` | 41 | 58 |
| `org.joda.time.DateTimeUtils#currentTimeMillis()J` | 39 | 39 |
| `org.joda.time.field.UnsupportedDateTimeField#unsupported()Ljava/lang/UnsupportedOperationException;` | 38 | 38 |
| `java.lang.StringBuilder#append(I)Ljava/lang/StringBuilder;` | 37 | 63 |
| `org.joda.time.DateMidnight#withMillis(J)Lorg/joda/time/DateMidnight;` | 34 | 34 |
| `org.joda.time.DateTimeZone#getDefault()Lorg/joda/time/DateTimeZone;` | 32 | 32 |
| `org.joda.time.LocalDate#withLocalMillis(J)Lorg/joda/time/LocalDate;` | 32 | 32 |
| `org.joda.time.chrono.LimitChronology#checkLimits(JLjava/lang/String;)V` | 31 | 49 |
| `org.joda.time.Period#<init>([ILorg/joda/time/PeriodType;)V` | 31 | 31 |
| `java.lang.String#equals(Ljava/lang/Object;)Z` | 30 | 53 |
| `org.joda.time.DurationFieldType#days()Lorg/joda/time/DurationFieldType;` | 29 | 37 |
| `org.joda.time.base.AbstractPartial#getField(I)Lorg/joda/time/DateTimeField;` | 29 | 32 |
| `org.joda.time.DurationField#subtract(JI)J` | 28 | 28 |
| `org.joda.time.LocalTime#withLocalMillis(J)Lorg/joda/time/LocalTime;` | 28 | 28 |
| `java.lang.StringBuilder#append(C)Ljava/lang/StringBuilder;` | 26 | 48 |
| `org.joda.time.DateTimeUtils#getInstantMillis(Lorg/joda/time/ReadableInstant;)J` | 26 | 31 |
| `java.lang.Object#equals(Ljava/lang/Object;)Z` | 26 | 30 |
| `org.joda.time.DateTimeZone#getID()Ljava/lang/String;` | 25 | 45 |
| `org.joda.time.chrono.ISOChronology#getInstanceUTC()Lorg/joda/time/chrono/ISOChronology;` | 25 | 32 |
| `org.joda.time.base.AbstractPeriod#getValues()[I` | 25 | 25 |
| `org.joda.time.field.FieldUtils#safeMultiply(II)I` | 25 | 25 |
| `org.joda.time.DurationFieldType#years()Lorg/joda/time/DurationFieldType;` | 24 | 28 |
| `org.joda.time.field.UnsupportedDateTimeField#getInstance(Lorg/joda/time/DateTimeFieldType;Lorg/joda/time/DurationField;)Lorg/joda/time/field/UnsupportedDateTimeField;` | 24 | 24 |
| `org.joda.time.DurationFieldType#months()Lorg/joda/time/DurationFieldType;` | 23 | 24 |
| `org.joda.time.format.DateTimeFormatter#print(Lorg/joda/time/ReadablePartial;)Ljava/lang/String;` | 23 | 23 |
| `org.joda.time.format.DateTimeFormatterBuilder#appendLiteral(C)Lorg/joda/time/format/DateTimeFormatterBuilder;` | 22 | 43 |
| `org.joda.time.DurationFieldType#hours()Lorg/joda/time/DurationFieldType;` | 22 | 26 |
| `org.joda.time.DurationFieldType#seconds()Lorg/joda/time/DurationFieldType;` | 22 | 26 |
| `org.joda.time.DurationFieldType#minutes()Lorg/joda/time/DurationFieldType;` | 22 | 24 |
| `org.joda.time.chrono.ISOChronology#getInstance(Lorg/joda/time/DateTimeZone;)Lorg/joda/time/chrono/ISOChronology;` | 22 | 23 |
| `org.joda.time.DurationFieldType$StandardDurationFieldType#getField(Lorg/joda/time/Chronology;)Lorg/joda/time/DurationField;` | 21 | 27 |
| `org.joda.time.DateTime#<init>(JLorg/joda/time/Chronology;)V` | 21 | 25 |
| `org.joda.time.field.FieldUtils#safeToInt(J)I` | 21 | 22 |
| `org.joda.time.field.FieldUtils#safeAdd(JJ)J` | 20 | 31 |
| `org.joda.time.Duration#<init>(J)V` | 20 | 20 |
| `org.joda.time.field.FieldUtils#verifyValueBounds(Lorg/joda/time/DateTimeField;III)V` | 20 | 20 |
| `org.joda.time.DurationFieldType#millis()Lorg/joda/time/DurationFieldType;` | 19 | 22 |
| `org.joda.time.PeriodType#<init>(Ljava/lang/String;[Lorg/joda/time/DurationFieldType;[I)V` | 19 | 20 |
| `org.joda.time.format.DateTimeFormat#forPattern(Ljava/lang/String;)Lorg/joda/time/format/DateTimeFormatter;` | 19 | 19 |
| `java.lang.Integer#valueOf(I)Ljava/lang/Integer;` | 18 | 39 |
| `java.util.Map#get(Ljava/lang/Object;)Ljava/lang/Object;` | 18 | 24 |
| `org.joda.time.PeriodType#standard()Lorg/joda/time/PeriodType;` | 18 | 21 |
| `org.joda.time.DateTimeZone#convertUTCToLocal(J)J` | 18 | 18 |
| `java.lang.String#charAt(I)C` | 17 | 38 |
| `org.joda.time.DateTimeFieldType#monthOfYear()Lorg/joda/time/DateTimeFieldType;` | 17 | 19 |
| `org.joda.time.DateTimeFieldType#year()Lorg/joda/time/DateTimeFieldType;` | 17 | 19 |
| `org.joda.time.chrono.ISOChronology#getInstance()Lorg/joda/time/chrono/ISOChronology;` | 17 | 19 |
| `org.joda.time.DurationFieldType#weeks()Lorg/joda/time/DurationFieldType;` | 17 | 18 |
| `org.joda.time.format.DateTimeFormatterBuilder#appendDecimal(Lorg/joda/time/DateTimeFieldType;II)Lorg/joda/time/format/DateTimeFormatterBuilder;` | 17 | 17 |
| `org.joda.time.Days#days(I)Lorg/joda/time/Days;` | 16 | 17 |
| `org.joda.time.Hours#hours(I)Lorg/joda/time/Hours;` | 16 | 17 |
| `org.joda.time.Minutes#minutes(I)Lorg/joda/time/Minutes;` | 16 | 17 |
| `org.joda.time.Seconds#seconds(I)Lorg/joda/time/Seconds;` | 16 | 17 |
| `java.util.concurrent.ConcurrentHashMap#<init>()V` | 16 | 16 |
| `org.joda.time.PeriodType#getIndexedField(Lorg/joda/time/ReadablePeriod;I)I` | 16 | 16 |
| `org.joda.time.chrono.GJLocaleSymbols#forLocale(Ljava/util/Locale;)Lorg/joda/time/chrono/GJLocaleSymbols;` | 16 | 16 |
| `org.joda.time.field.UnsupportedDurationField#getInstance(Lorg/joda/time/DurationFieldType;)Lorg/joda/time/field/UnsupportedDurationField;` | 16 | 16 |
| `java.util.Map#put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;` | 15 | 89 |
| `org.joda.time.chrono.BaseChronology#set(Lorg/joda/time/ReadablePartial;J)J` | 15 | 18 |
| `java.lang.Integer#intValue()I` | 15 | 16 |
| `org.joda.time.Weeks#weeks(I)Lorg/joda/time/Weeks;` | 15 | 16 |
| `org.joda.time.convert.ConverterManager#getInstance()Lorg/joda/time/convert/ConverterManager;` | 15 | 16 |
| `org.joda.time.DateTimeUtils#getInstantChronology(Lorg/joda/time/ReadableInstant;)Lorg/joda/time/Chronology;` | 15 | 15 |
| `java.lang.Appendable#append(C)Ljava/lang/Appendable;` | 14 | 35 |
| `java.util.List#size()I` | 14 | 28 |
| `java.lang.Object#getClass()Ljava/lang/Class;` | 14 | 24 |
| `java.lang.Appendable#append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;` | 14 | 18 |
| `java.lang.String#substring(I)Ljava/lang/String;` | 14 | 18 |
| `org.joda.time.chrono.BasicChronology#getYearMillis(I)J` | 14 | 18 |
| `org.joda.time.DateTimeUtils#getZone(Lorg/joda/time/DateTimeZone;)Lorg/joda/time/DateTimeZone;` | 14 | 17 |
| `org.joda.time.chrono.AssembledChronology#getZone()Lorg/joda/time/DateTimeZone;` | 14 | 16 |
| `org.joda.time.chrono.BaseChronology#add(Lorg/joda/time/ReadablePeriod;JI)J` | 14 | 15 |
| `org.joda.time.base.AbstractInstant#getZone()Lorg/joda/time/DateTimeZone;` | 14 | 14 |
| `org.joda.time.base.BaseSingleFieldPeriod#between(Lorg/joda/time/ReadableInstant;Lorg/joda/time/ReadableInstant;Lorg/joda/time/DurationFieldType;)I` | 14 | 14 |
| `org.joda.time.format.DateTimeFormatterBuilder#append0(Ljava/lang/Object;)Lorg/joda/time/format/DateTimeFormatterBuilder;` | 13 | 16 |
| `org.joda.time.field.FieldUtils#safeMultiply(JI)J` | 13 | 14 |
| `org.joda.time.format.DateTimeFormat#createFormatterForStyleIndex(II)Lorg/joda/time/format/DateTimeFormatter;` | 13 | 13 |
| `org.joda.time.format.ISOPeriodFormat#standard()Lorg/joda/time/format/PeriodFormatter;` | 13 | 13 |
| `java.util.List#add(Ljava/lang/Object;)Z` | 12 | 27 |
| `java.util.List#get(I)Ljava/lang/Object;` | 12 | 26 |
| `org.joda.time.field.FieldUtils#safeAdd(II)I` | 12 | 19 |
| `java.lang.CharSequence#length()I` | 12 | 13 |
| `org.joda.time.Interval#<init>(JJLorg/joda/time/Chronology;)V` | 12 | 13 |
| `org.joda.time.TimeOfDay#<init>(Lorg/joda/time/TimeOfDay;[I)V` | 12 | 12 |
| `org.joda.time.base.BaseLocal#<init>()V` | 12 | 12 |
| `org.joda.time.chrono.BaseChronology#validate(Lorg/joda/time/ReadablePartial;[I)V` | 12 | 12 |

1684 more details, each in at most 12 methods, are in the JSON and the scan report.

`UNSUPPORTED_INSN` by detail:

| Detail | Methods | Reasons |
|---|---:|---:|
| `ldc` | 274 | 823 |
| `new` | 226 | 333 |
| `instanceof` | 83 | 102 |
| `putstatic` | 64 | 284 |
| `athrow` | 35 | 35 |
| `getstatic` | 19 | 60 |
| `invokevirtual` | 15 | 17 |
| `putfield` | 9 | 18 |
| `aload` | 8 | 15 |
| `checkcast` | 8 | 12 |
| `getfield` | 3 | 7 |

### Near-misses

Rejected methods whose reasons are one code and one detail, grouped by it (`docs/scan.md` section 3), largest first.

| Reason | Methods |
|---|---:|
| `UNRESOLVED_DISPATCH` | 415 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/format/DateTimeFormatter;` | 51 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/DateTimeFieldType;` | 46 |
| `UNSUPPORTED_TYPE:Ljava/lang/String;` | 22 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BaseSingleFieldPeriod#getValue()I` | 21 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/chrono/IslamicChronology;` | 17 |
| `UNSUPPORTED_TYPE:Ljava/lang/Object;` | 16 |
| `UNSUPPORTED_INSN:putstatic` | 13 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.DateTimeFormat#createFormatterForStyleIndex(II)Lorg/joda/time/format/DateTimeFormatter;` | 12 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/DurationFieldType;` | 12 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.PeriodFormatterBuilder#appendField(I)V` | 10 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/chrono/GregorianChronology;` | 10 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/chrono/JulianChronology;` | 10 |
| `IDENTITY` | 9 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BasePeriod#<init>(JLorg/joda/time/PeriodType;Lorg/joda/time/Chronology;)V` | 9 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/chrono/BasicFixedMonthChronology;` | 9 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/chrono/BasicSingleEraDateTimeField;` | 9 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/field/MillisDurationField;` | 9 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BasePeriod#<init>(JJLorg/joda/time/PeriodType;Lorg/joda/time/Chronology;)V` | 8 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/format/PeriodFormatterBuilder;` | 8 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BaseSingleFieldPeriod#<init>(I)V` | 7 |
| `UNSUPPORTED_TYPE:Ljava/util/Locale;` | 7 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/chrono/BasicChronology;` | 7 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.DateTimeFormatterBuilder#append0(Ljava/lang/Object;)Lorg/joda/time/format/DateTimeFormatterBuilder;` | 6 |
| `UNSUPPORTED_TYPE:Ljava/lang/Integer;` | 6 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/UTCDateTimeZone;` | 6 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/chrono/GJLocaleSymbols;` | 6 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/field/PreciseDurationDateTimeField;` | 6 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/tz/FixedDateTimeZone;` | 6 |
| `UNSUPPORTED_TYPE:[Lorg/joda/time/DateTimeFieldType;` | 6 |
| `UNKNOWN_EXTERNAL:org.joda.time.TimeOfDay#<init>(IIIILorg/joda/time/Chronology;)V` | 5 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.AbstractPartial#getField(I)Lorg/joda/time/DateTimeField;` | 5 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BaseDateTime#<init>(IIIIIII)V` | 5 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BaseDateTime#<init>(IIIIIIILorg/joda/time/Chronology;)V` | 5 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BaseDateTime#<init>(IIIIIIILorg/joda/time/DateTimeZone;)V` | 5 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BaseInterval#<init>(JJLorg/joda/time/Chronology;)V` | 5 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BasePartial#<init>(JLorg/joda/time/Chronology;)V` | 5 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.AssembledChronology#<init>(Lorg/joda/time/Chronology;Ljava/lang/Object;)V` | 5 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.BasicChronology#getDateTimeMillis(IIII)J` | 5 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.BasicChronology#getDateTimeMillis(IIIIIII)J` | 5 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.BasicChronology#getYearMillis(I)J` | 5 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.BasicChronology#getZone()Lorg/joda/time/DateTimeZone;` | 5 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.BasicChronology#hashCode()I` | 5 |
| `UNKNOWN_EXTERNAL:org.joda.time.field.AbstractPartialFieldProperty#<init>()V` | 5 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/chrono/CopticChronology;` | 5 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/chrono/EthiopicChronology;` | 5 |
| `UNKNOWN_EXTERNAL:org.joda.time.TimeOfDay$Property#<init>(Lorg/joda/time/TimeOfDay;I)V` | 4 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BaseInterval#setInterval(JJLorg/joda/time/Chronology;)V` | 4 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BasePartial#<init>()V` | 4 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BasePartial#<init>(J)V` | 4 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BasePartial#<init>(Lorg/joda/time/Chronology;)V` | 4 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BasePartial#<init>(Lorg/joda/time/base/BasePartial;Lorg/joda/time/Chronology;)V` | 4 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BasePartial#<init>(Lorg/joda/time/base/BasePartial;[I)V` | 4 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BasePartial#<init>([ILorg/joda/time/Chronology;)V` | 4 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BasePeriod#<init>(Lorg/joda/time/ReadableDuration;Lorg/joda/time/ReadableInstant;Lorg/joda/time/PeriodType;)V` | 4 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BasePeriod#<init>(Lorg/joda/time/ReadableInstant;Lorg/joda/time/ReadableDuration;Lorg/joda/time/PeriodType;)V` | 4 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BasePeriod#<init>(Lorg/joda/time/ReadableInstant;Lorg/joda/time/ReadableInstant;Lorg/joda/time/PeriodType;)V` | 4 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.BasicChronology#getDayOfYear(J)I` | 4 |
| `UNKNOWN_EXTERNAL:org.joda.time.field.FieldUtils#safeSubtract(JJ)J` | 4 |
| `UNSUPPORTED_INSN:instanceof` | 4 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/base/BaseSingleFieldPeriod;` | 4 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/field/DividedDateTimeField;` | 4 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/field/PreciseDurationField;` | 4 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/field/RemainderDateTimeField;` | 4 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/tz/DateTimeZoneBuilder$Transition;` | 4 |
| `CLINIT_SIDE_EFFECT` | 3 |
| `UNKNOWN_EXTERNAL:org.joda.time.DateTime#<init>(JLorg/joda/time/Chronology;)V` | 3 |
| `UNKNOWN_EXTERNAL:org.joda.time.DateTimeUtils#currentTimeMillis()J` | 3 |
| `UNKNOWN_EXTERNAL:org.joda.time.DateTimeUtils#getChronology(Lorg/joda/time/Chronology;)Lorg/joda/time/Chronology;` | 3 |
| `UNKNOWN_EXTERNAL:org.joda.time.Duration#<init>(J)V` | 3 |
| `UNKNOWN_EXTERNAL:org.joda.time.Interval#<init>(JJLorg/joda/time/Chronology;)V` | 3 |
| `UNKNOWN_EXTERNAL:org.joda.time.LocalDate#<init>(IIILorg/joda/time/Chronology;)V` | 3 |
| `UNKNOWN_EXTERNAL:org.joda.time.LocalDate#<init>(JLorg/joda/time/Chronology;)V` | 3 |
| `UNKNOWN_EXTERNAL:org.joda.time.LocalTime#<init>(JLorg/joda/time/Chronology;)V` | 3 |
| `UNKNOWN_EXTERNAL:org.joda.time.YearMonthDay$Property#<init>(Lorg/joda/time/YearMonthDay;I)V` | 3 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BaseDateTime#<init>()V` | 3 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BaseDateTime#<init>(J)V` | 3 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BaseDateTime#<init>(JLorg/joda/time/Chronology;)V` | 3 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BaseDateTime#<init>(JLorg/joda/time/DateTimeZone;)V` | 3 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BaseDateTime#<init>(Lorg/joda/time/Chronology;)V` | 3 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BaseDateTime#<init>(Lorg/joda/time/DateTimeZone;)V` | 3 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.BasicChronology#getDaysInMonthMax(J)I` | 3 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.GJChronology$ImpreciseCutoverField#<init>(Lorg/joda/time/chrono/GJChronology;Lorg/joda/time/DateTimeField;Lorg/joda/time/DateTimeField;Lorg/joda/time/DurationField;JZ)V` | 3 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.GJEraDateTimeField#roundFloor(J)J` | 3 |
| `UNKNOWN_EXTERNAL:org.joda.time.field.FieldUtils#safeAdd(JJ)J` | 3 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/DateTimeComparator;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/DurationField;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/base/BasePeriod;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/chrono/BasicMonthOfYearDateTimeField;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/chrono/GJEraDateTimeField;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/field/BaseDateTimeField;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/field/OffsetDateTimeField;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/field/UnsupportedDurationField;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/format/DateTimeParserBucket;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/tz/DateTimeZoneBuilder$RuleSet;` | 3 |
| `UNKNOWN_EXTERNAL:java.lang.System#currentTimeMillis()J` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.DateMidnight#withDurationAdded(JI)Lorg/joda/time/DateMidnight;` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.DateMidnight#withDurationAdded(Lorg/joda/time/ReadableDuration;I)Lorg/joda/time/DateMidnight;` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.DateMidnight#withPeriodAdded(Lorg/joda/time/ReadablePeriod;I)Lorg/joda/time/DateMidnight;` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.DateTime#withDurationAdded(JI)Lorg/joda/time/DateTime;` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.DateTime#withDurationAdded(Lorg/joda/time/ReadableDuration;I)Lorg/joda/time/DateTime;` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.DateTime#withPeriodAdded(Lorg/joda/time/ReadablePeriod;I)Lorg/joda/time/DateTime;` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.Duration#withDurationAdded(JI)Lorg/joda/time/Duration;` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.Instant#<init>(J)V` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.Instant#withDurationAdded(JI)Lorg/joda/time/Instant;` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.Instant#withDurationAdded(Lorg/joda/time/ReadableDuration;I)Lorg/joda/time/Instant;` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.LocalDate#withPeriodAdded(Lorg/joda/time/ReadablePeriod;I)Lorg/joda/time/LocalDate;` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.LocalDateTime#<init>(JLorg/joda/time/Chronology;)V` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.LocalDateTime#withDurationAdded(Lorg/joda/time/ReadableDuration;I)Lorg/joda/time/LocalDateTime;` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.LocalDateTime#withPeriodAdded(Lorg/joda/time/ReadablePeriod;I)Lorg/joda/time/LocalDateTime;` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.LocalTime#withPeriodAdded(Lorg/joda/time/ReadablePeriod;I)Lorg/joda/time/LocalTime;` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.MonthDay#withPeriodAdded(Lorg/joda/time/ReadablePeriod;I)Lorg/joda/time/MonthDay;` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.MonthDay$Property#<init>(Lorg/joda/time/MonthDay;I)V` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.Partial#withPeriodAdded(Lorg/joda/time/ReadablePeriod;I)Lorg/joda/time/Partial;` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.TimeOfDay#withPeriodAdded(Lorg/joda/time/ReadablePeriod;I)Lorg/joda/time/TimeOfDay;` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.YearMonth#withPeriodAdded(Lorg/joda/time/ReadablePeriod;I)Lorg/joda/time/YearMonth;` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.YearMonth$Property#<init>(Lorg/joda/time/YearMonth;I)V` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.YearMonthDay#<init>(JLorg/joda/time/Chronology;)V` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.YearMonthDay#withPeriodAdded(Lorg/joda/time/ReadablePeriod;I)Lorg/joda/time/YearMonthDay;` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BaseDuration#getMillis()J` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BaseInterval#<init>(Lorg/joda/time/ReadableDuration;Lorg/joda/time/ReadableInstant;)V` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BaseInterval#<init>(Lorg/joda/time/ReadableInstant;Lorg/joda/time/ReadableDuration;)V` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BaseInterval#<init>(Lorg/joda/time/ReadableInstant;Lorg/joda/time/ReadableInstant;)V` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BaseInterval#<init>(Lorg/joda/time/ReadableInstant;Lorg/joda/time/ReadablePeriod;)V` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BaseInterval#<init>(Lorg/joda/time/ReadablePeriod;Lorg/joda/time/ReadableInstant;)V` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BasePeriod#<init>(IIIIIIIILorg/joda/time/PeriodType;)V` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BasePeriod#<init>(J)V` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BasePeriod#<init>(Lorg/joda/time/ReadablePartial;Lorg/joda/time/ReadablePartial;Lorg/joda/time/PeriodType;)V` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.GJChronology#convertByWeekyear(JLorg/joda/time/Chronology;Lorg/joda/time/Chronology;)J` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.GJChronology#convertByYear(JLorg/joda/time/Chronology;Lorg/joda/time/Chronology;)J` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.field.DelegatedDateTimeField#<init>(Lorg/joda/time/DateTimeField;)V` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.field.DelegatedDateTimeField#get(J)I` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.field.FieldUtils#safeToInt(J)I` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.field.FieldUtils#verifyValueBounds(Lorg/joda/time/DateTimeField;III)V` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.field.ImpreciseDateTimeField#getDifference(JJ)I` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.DateTimeParserBucket#computeMillis(ZLjava/lang/CharSequence;)J` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$2000()Lorg/joda/time/format/DateTimeFormatter;` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.PeriodFormatterBuilder#append0(Lorg/joda/time/format/PeriodPrinter;Lorg/joda/time/format/PeriodParser;)Lorg/joda/time/format/PeriodFormatterBuilder;` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.PeriodFormatterBuilder#appendField(II)V` | 2 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.PeriodFormatterBuilder#toFormatter()Lorg/joda/time/format/PeriodFormatter;` | 2 |
| `UNSUPPORTED_INSN:invokevirtual` | 2 |
| `UNSUPPORTED_TYPE:Ljava/lang/Class;` | 2 |
| `UNSUPPORTED_TYPE:Ljava/util/Set;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/Instant;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/LocalDate;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/LocalDateTime;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/LocalTime;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/base/AbstractInterval;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/base/BaseDuration;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/base/BaseInterval;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/chrono/BasicWeekOfWeekyearDateTimeField;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/chrono/BuddhistChronology;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/chrono/GJDayOfWeekDateTimeField;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/chrono/ISOChronology;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/field/PreciseDateTimeField;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/field/UnsupportedDateTimeField;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/field/ZeroIsMaxDateTimeField;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/format/DateTimeFormatterBuilder$Composite;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/format/DateTimeFormatterBuilder$Fraction;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/format/DateTimeFormatterBuilder$TextField;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/format/DateTimeFormatterBuilder$TimeZoneName;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/format/DateTimeFormatterBuilder$TwoDigitYear;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/tz/DateTimeZoneBuilder$DSTZone;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/tz/DateTimeZoneBuilder$Recurrence;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/tz/DateTimeZoneBuilder$Rule;` | 2 |
| `UNSUPPORTED_TYPE:[Lorg/joda/time/DurationFieldType;` | 2 |
| `UNSUPPORTED_TYPE:[Lorg/joda/time/format/DateTimeParserBucket$SavedField;` | 2 |
| `MUTABLE_STATIC` | 1 |
| `OBJECT_METHOD` | 1 |
| `UNKNOWN_EXTERNAL:java.lang.Comparable#compareTo(Ljava/lang/Object;)I` | 1 |
| `UNKNOWN_EXTERNAL:java.lang.String#valueOf(I)Ljava/lang/String;` | 1 |
| `UNKNOWN_EXTERNAL:java.lang.ThreadLocal#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:java.util.Arrays#binarySearch([JJ)I` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.DateMidnight#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.DateMidnight#<init>(JLorg/joda/time/Chronology;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.DateMidnight#<init>(Lorg/joda/time/Chronology;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.DateMidnight#<init>(Lorg/joda/time/DateTimeZone;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.DateTime#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.DateTime#<init>(Lorg/joda/time/Chronology;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.DateTime#<init>(Lorg/joda/time/DateTimeZone;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.DateTimeComparator#getInstance(Lorg/joda/time/DateTimeFieldType;Lorg/joda/time/DateTimeFieldType;)Lorg/joda/time/DateTimeComparator;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.DateTimeUtils#getPeriodType(Lorg/joda/time/PeriodType;)Lorg/joda/time/PeriodType;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.DateTimeZone#convertUTCToLocal(J)J` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.DateTimeZone#forOffsetHoursMinutes(II)Lorg/joda/time/DateTimeZone;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.DateTimeZone#getDefault()Lorg/joda/time/DateTimeZone;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Days#plus(I)Lorg/joda/time/Days;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Duration#negated()Lorg/joda/time/Duration;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.DurationFieldType#days()Lorg/joda/time/DurationFieldType;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.DurationFieldType#hours()Lorg/joda/time/DurationFieldType;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.DurationFieldType#millis()Lorg/joda/time/DurationFieldType;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.DurationFieldType#minutes()Lorg/joda/time/DurationFieldType;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.DurationFieldType#months()Lorg/joda/time/DurationFieldType;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.DurationFieldType#seconds()Lorg/joda/time/DurationFieldType;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.DurationFieldType#weeks()Lorg/joda/time/DurationFieldType;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.DurationFieldType#years()Lorg/joda/time/DurationFieldType;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Hours#plus(I)Lorg/joda/time/Hours;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Instant#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Instant#toDateTime()Lorg/joda/time/DateTime;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Instant#toMutableDateTime()Lorg/joda/time/MutableDateTime;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Interval#<init>(Lorg/joda/time/ReadableDuration;Lorg/joda/time/ReadableInstant;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Interval#<init>(Lorg/joda/time/ReadableInstant;Lorg/joda/time/ReadableDuration;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.LocalDate#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.LocalDate#<init>(Lorg/joda/time/Chronology;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.LocalDate#<init>(Lorg/joda/time/DateTimeZone;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.LocalDate#toDateMidnight(Lorg/joda/time/DateTimeZone;)Lorg/joda/time/DateMidnight;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.LocalDate#toDateTime(Lorg/joda/time/LocalTime;Lorg/joda/time/DateTimeZone;)Lorg/joda/time/DateTime;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.LocalDate#toDateTimeAtCurrentTime(Lorg/joda/time/DateTimeZone;)Lorg/joda/time/DateTime;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.LocalDate#toDateTimeAtMidnight(Lorg/joda/time/DateTimeZone;)Lorg/joda/time/DateTime;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.LocalDate#toDateTimeAtStartOfDay(Lorg/joda/time/DateTimeZone;)Lorg/joda/time/DateTime;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.LocalDate#toInterval(Lorg/joda/time/DateTimeZone;)Lorg/joda/time/Interval;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.LocalDateTime#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.LocalDateTime#<init>(Lorg/joda/time/Chronology;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.LocalDateTime#<init>(Lorg/joda/time/DateTimeZone;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.LocalDateTime#toDateTime(Lorg/joda/time/DateTimeZone;)Lorg/joda/time/DateTime;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.LocalTime#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.LocalTime#<init>(IIIILorg/joda/time/Chronology;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.LocalTime#<init>(Lorg/joda/time/Chronology;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.LocalTime#<init>(Lorg/joda/time/DateTimeZone;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.LocalTime#fromMillisOfDay(JLorg/joda/time/Chronology;)Lorg/joda/time/LocalTime;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.LocalTime#toDateTimeToday(Lorg/joda/time/DateTimeZone;)Lorg/joda/time/DateTime;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Minutes#plus(I)Lorg/joda/time/Minutes;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.MonthDay#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.MonthDay#<init>(IILorg/joda/time/Chronology;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.MonthDay#<init>(Lorg/joda/time/Chronology;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.MonthDay#<init>(Lorg/joda/time/DateTimeZone;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Months#plus(I)Lorg/joda/time/Months;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.MutableDateTime#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.MutableDateTime#<init>(Lorg/joda/time/Chronology;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.MutableDateTime#<init>(Lorg/joda/time/DateTimeZone;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.MutableDateTime#add(Lorg/joda/time/ReadableDuration;I)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.MutableDateTime#add(Lorg/joda/time/ReadablePeriod;I)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.MutableDateTime#setRounding(Lorg/joda/time/DateTimeField;I)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.MutableInterval#<init>(JJLorg/joda/time/Chronology;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.MutablePeriod#<init>(Ljava/lang/Object;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.MutablePeriod#setPeriod(JJLorg/joda/time/Chronology;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.MutablePeriod#setPeriod(JLorg/joda/time/Chronology;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.MutablePeriod#setPeriod(Lorg/joda/time/ReadableDuration;Lorg/joda/time/Chronology;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Partial#<init>(Lorg/joda/time/Chronology;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Partial#<init>(Lorg/joda/time/DateTimeFieldType;ILorg/joda/time/Chronology;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Period#<init>(J)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Period#<init>(JJLorg/joda/time/Chronology;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Period#<init>(JJLorg/joda/time/PeriodType;Lorg/joda/time/Chronology;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Period#<init>(JLorg/joda/time/Chronology;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Period#<init>(JLorg/joda/time/PeriodType;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Period#<init>(JLorg/joda/time/PeriodType;Lorg/joda/time/Chronology;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Period#<init>(Ljava/lang/Object;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Period#<init>(Lorg/joda/time/ReadableDuration;Lorg/joda/time/ReadableInstant;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Period#<init>(Lorg/joda/time/ReadableDuration;Lorg/joda/time/ReadableInstant;Lorg/joda/time/PeriodType;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Period#<init>(Lorg/joda/time/ReadableInstant;Lorg/joda/time/ReadableDuration;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Period#<init>(Lorg/joda/time/ReadableInstant;Lorg/joda/time/ReadableDuration;Lorg/joda/time/PeriodType;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Period#multipliedBy(I)Lorg/joda/time/Period;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Period#plusDays(I)Lorg/joda/time/Period;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Period#plusHours(I)Lorg/joda/time/Period;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Period#plusMillis(I)Lorg/joda/time/Period;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Period#plusMinutes(I)Lorg/joda/time/Period;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Period#plusMonths(I)Lorg/joda/time/Period;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Period#plusSeconds(I)Lorg/joda/time/Period;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Period#plusWeeks(I)Lorg/joda/time/Period;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Period#plusYears(I)Lorg/joda/time/Period;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.PeriodType#days()Lorg/joda/time/PeriodType;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.PeriodType#hours()Lorg/joda/time/PeriodType;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.PeriodType#indexOf(Lorg/joda/time/DurationFieldType;)I` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.PeriodType#minutes()Lorg/joda/time/PeriodType;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.PeriodType#months()Lorg/joda/time/PeriodType;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.PeriodType#seconds()Lorg/joda/time/PeriodType;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.PeriodType#standard()Lorg/joda/time/PeriodType;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.PeriodType#time()Lorg/joda/time/PeriodType;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.PeriodType#weeks()Lorg/joda/time/PeriodType;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.PeriodType#years()Lorg/joda/time/PeriodType;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Seconds#plus(I)Lorg/joda/time/Seconds;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.TimeOfDay#<init>(JLorg/joda/time/Chronology;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.TimeOfDay#fromMillisOfDay(JLorg/joda/time/Chronology;)Lorg/joda/time/TimeOfDay;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.TimeOfDay#toDateTimeToday(Lorg/joda/time/DateTimeZone;)Lorg/joda/time/DateTime;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Weeks#plus(I)Lorg/joda/time/Weeks;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.YearMonth#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.YearMonth#<init>(IILorg/joda/time/Chronology;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.YearMonth#<init>(Lorg/joda/time/Chronology;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.YearMonth#<init>(Lorg/joda/time/DateTimeZone;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.YearMonth#toInterval(Lorg/joda/time/DateTimeZone;)Lorg/joda/time/Interval;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.YearMonthDay#<init>(IIILorg/joda/time/Chronology;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.YearMonthDay#toDateMidnight(Lorg/joda/time/DateTimeZone;)Lorg/joda/time/DateMidnight;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.YearMonthDay#toDateTime(Lorg/joda/time/TimeOfDay;Lorg/joda/time/DateTimeZone;)Lorg/joda/time/DateTime;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.YearMonthDay#toDateTimeAtCurrentTime(Lorg/joda/time/DateTimeZone;)Lorg/joda/time/DateTime;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.YearMonthDay#toDateTimeAtMidnight(Lorg/joda/time/DateTimeZone;)Lorg/joda/time/DateTime;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.YearMonthDay#toInterval(Lorg/joda/time/DateTimeZone;)Lorg/joda/time/Interval;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.Years#plus(I)Lorg/joda/time/Years;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.AbstractInstant#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.AbstractPartial#hashCode()I` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.AbstractPartial#indexOf(Lorg/joda/time/DateTimeFieldType;)I` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BaseDateTime#checkChronology(Lorg/joda/time/Chronology;)Lorg/joda/time/Chronology;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BaseDateTime#setChronology(Lorg/joda/time/Chronology;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BaseDuration#<init>(J)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BaseDuration#<init>(JJ)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BaseDuration#<init>(Lorg/joda/time/ReadableInstant;Lorg/joda/time/ReadableInstant;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BasePeriod#<init>([ILorg/joda/time/PeriodType;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BasePeriod#addField(Lorg/joda/time/DurationFieldType;I)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BasePeriod#addFieldInto([ILorg/joda/time/DurationFieldType;I)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BasePeriod#addPeriod(Lorg/joda/time/ReadablePeriod;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BasePeriod#mergePeriod(Lorg/joda/time/ReadablePeriod;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BasePeriod#setField(Lorg/joda/time/DurationFieldType;I)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BasePeriod#setFieldInto([ILorg/joda/time/DurationFieldType;I)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BasePeriod#setPeriod(IIIIIIII)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BasePeriod#setPeriod(Lorg/joda/time/ReadablePeriod;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BasePeriod#setPeriodInternal(IIIIIIII)[I` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.base.BasePeriod#setValue(II)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.BaseChronology#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.BaseChronology#validate(Lorg/joda/time/ReadablePartial;[I)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.BasicChronology#assemble(Lorg/joda/time/chrono/AssembledChronology$Fields;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.BasicChronology#getFirstWeekOfYearMillis(I)J` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.BasicChronology#getWeekOfWeekyear(J)I` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.BasicChronology#getWeekyear(J)I` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.BasicChronology#getYearInfo(I)Lorg/joda/time/chrono/BasicChronology$YearInfo;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.BasicMonthOfYearDateTimeField#<init>(Lorg/joda/time/chrono/BasicChronology;I)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.BasicMonthOfYearDateTimeField#isLeap(J)Z` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.BasicMonthOfYearDateTimeField#roundFloor(J)J` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.BasicWeekOfWeekyearDateTimeField#getMaximumValue(J)I` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.BasicWeekyearDateTimeField#add(JI)J` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.BasicWeekyearDateTimeField#roundFloor(J)J` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.BasicYearDateTimeField#roundFloor(J)J` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.CopticChronology#getInstance(Lorg/joda/time/DateTimeZone;I)Lorg/joda/time/chrono/CopticChronology;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.EthiopicChronology#getInstance(Lorg/joda/time/DateTimeZone;I)Lorg/joda/time/chrono/EthiopicChronology;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.GJChronology#getInstance(Lorg/joda/time/DateTimeZone;Lorg/joda/time/ReadableInstant;I)Lorg/joda/time/chrono/GJChronology;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.GJChronology$CutoverField#<init>(Lorg/joda/time/chrono/GJChronology;Lorg/joda/time/DateTimeField;Lorg/joda/time/DateTimeField;JZ)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.GJChronology$CutoverField#<init>(Lorg/joda/time/chrono/GJChronology;Lorg/joda/time/DateTimeField;Lorg/joda/time/DateTimeField;Lorg/joda/time/DurationField;JZ)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.GJChronology$ImpreciseCutoverField#add(JI)J` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.GJChronology$ImpreciseCutoverField#add(JJ)J` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.GJChronology$ImpreciseCutoverField#getDifference(JJ)I` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.GJChronology$ImpreciseCutoverField#getDifferenceAsLong(JJ)J` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.GregorianChronology#getInstance(Lorg/joda/time/DateTimeZone;I)Lorg/joda/time/chrono/GregorianChronology;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.GregorianChronology#getInstanceUTC()Lorg/joda/time/chrono/GregorianChronology;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.ISOChronology#getInstance()Lorg/joda/time/chrono/ISOChronology;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.ISOChronology#getInstanceUTC()Lorg/joda/time/chrono/ISOChronology;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.JulianChronology#getInstance(Lorg/joda/time/DateTimeZone;I)Lorg/joda/time/chrono/JulianChronology;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.LenientChronology#<init>(Lorg/joda/time/Chronology;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.LenientChronology#convertField(Lorg/joda/time/DateTimeField;)Lorg/joda/time/DateTimeField;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.StrictChronology#<init>(Lorg/joda/time/Chronology;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.chrono.StrictChronology#convertField(Lorg/joda/time/DateTimeField;)Lorg/joda/time/DateTimeField;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.field.DecoratedDateTimeField#<init>(Lorg/joda/time/DateTimeField;Lorg/joda/time/DateTimeFieldType;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.field.DecoratedDateTimeField#get(J)I` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.field.DecoratedDateTimeField#getRangeDurationField()Lorg/joda/time/DurationField;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.field.DecoratedDurationField#<init>(Lorg/joda/time/DurationField;Lorg/joda/time/DurationFieldType;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.field.DelegatedDateTimeField#<init>(Lorg/joda/time/DateTimeField;Lorg/joda/time/DateTimeFieldType;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.field.DelegatedDateTimeField#<init>(Lorg/joda/time/DateTimeField;Lorg/joda/time/DurationField;Lorg/joda/time/DateTimeFieldType;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.field.DelegatedDurationField#<init>(Lorg/joda/time/DurationField;Lorg/joda/time/DurationFieldType;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.field.DividedDateTimeField#<init>(Lorg/joda/time/field/RemainderDateTimeField;Lorg/joda/time/DurationField;Lorg/joda/time/DateTimeFieldType;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.field.FieldUtils#safeAdd(II)I` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.field.FieldUtils#safeMultiply(JJ)J` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.field.LenientDateTimeField#getInstance(Lorg/joda/time/DateTimeField;Lorg/joda/time/Chronology;)Lorg/joda/time/DateTimeField;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.field.OffsetDateTimeField#<init>(Lorg/joda/time/DateTimeField;Lorg/joda/time/DateTimeFieldType;III)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.field.RemainderDateTimeField#<init>(Lorg/joda/time/field/DividedDateTimeField;Lorg/joda/time/DateTimeFieldType;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.field.SkipDateTimeField#<init>(Lorg/joda/time/Chronology;Lorg/joda/time/DateTimeField;I)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.field.SkipUndoDateTimeField#<init>(Lorg/joda/time/Chronology;Lorg/joda/time/DateTimeField;I)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.field.StrictDateTimeField#getInstance(Lorg/joda/time/DateTimeField;)Lorg/joda/time/DateTimeField;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.DateTimeFormatter#<init>(Lorg/joda/time/format/InternalPrinter;Lorg/joda/time/format/InternalParser;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.DateTimeFormatterBuilder#append0(Lorg/joda/time/format/InternalPrinter;Lorg/joda/time/format/InternalParser;)Lorg/joda/time/format/DateTimeFormatterBuilder;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.DateTimeFormatterBuilder#appendLiteral(C)Lorg/joda/time/format/DateTimeFormatterBuilder;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.DateTimeFormatterBuilder#appendTwoDigitWeekyear(IZ)Lorg/joda/time/format/DateTimeFormatterBuilder;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.DateTimeFormatterBuilder#appendTwoDigitYear(IZ)Lorg/joda/time/format/DateTimeFormatterBuilder;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.DateTimeFormatterBuilder$TimeZoneOffset#estimatePrintedLength()I` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat#yearMonthDay()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$000()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$100()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$1000()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$1100()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$1200()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$1300()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$1400()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$1500()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$1600()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$1700()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$1800()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$1900()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$200()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$2100()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$2200()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$2300()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$2400()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$2500()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$2600()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$2700()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$2800()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$2900()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$300()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$3000()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$3100()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$3200()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$3300()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$3400()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$3500()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$3600()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$3700()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$3800()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$3900()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$400()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$4000()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$4100()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$4200()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$4300()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$4400()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$4500()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$4600()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$4700()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$4800()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$500()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$600()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$700()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$800()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.ISODateTimeFormat$Constants#access$900()Lorg/joda/time/format/DateTimeFormatter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.InternalParserDateTimeParser#estimateParsedLength()I` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.InternalParserDateTimeParser#of(Lorg/joda/time/format/InternalParser;)Lorg/joda/time/format/DateTimeParser;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.InternalPrinterDateTimePrinter#estimatePrintedLength()I` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.InternalPrinterDateTimePrinter#of(Lorg/joda/time/format/InternalPrinter;)Lorg/joda/time/format/DateTimePrinter;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.format.PeriodFormatterBuilder#clear()V` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.tz.DateTimeZoneBuilder#addCutover(ICIIIZI)Lorg/joda/time/tz/DateTimeZoneBuilder;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.tz.DateTimeZoneBuilder#getLastRuleSet()Lorg/joda/time/tz/DateTimeZoneBuilder$RuleSet;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.tz.DateTimeZoneBuilder$DSTZone#findMatchingRecurrence(J)Lorg/joda/time/tz/DateTimeZoneBuilder$Recurrence;` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.tz.DateTimeZoneBuilder$OfYear#next(JII)J` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.tz.DateTimeZoneBuilder$OfYear#previous(JII)J` | 1 |
| `UNKNOWN_EXTERNAL:org.joda.time.tz.DateTimeZoneBuilder$OfYear#setInstant(III)J` | 1 |
| `UNSUPPORTED_TYPE:Ljava/lang/ClassLoader;` | 1 |
| `UNSUPPORTED_TYPE:Ljava/util/Map;` | 1 |
| `UNSUPPORTED_TYPE:Ljava/util/concurrent/ConcurrentMap;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/Chronology;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/DateTime;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/DateTimeField;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/Duration;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/Interval;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/MonthDay;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/MutableDateTime;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/Partial;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/Period;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/TimeOfDay;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/YearMonth;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/YearMonthDay;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/base/AbstractDuration;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/base/AbstractInstant;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/base/AbstractPartial;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/base/AbstractPeriod;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/base/BaseDateTime;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/base/BasePartial;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/base/BasePeriod$1;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/chrono/AssembledChronology$Fields;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/chrono/BasicDayOfMonthDateTimeField;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/chrono/BasicDayOfYearDateTimeField;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/chrono/BasicWeekyearDateTimeField;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/chrono/BasicYearDateTimeField;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/chrono/GJChronology$CutoverField;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/chrono/GJChronology;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/chrono/GJYearOfEraDateTimeField;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/chrono/ISOYearOfEraDateTimeField;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/convert/AbstractConverter;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/convert/ConverterManager;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/field/AbstractPartialFieldProperty;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/field/AbstractReadableInstantFieldProperty;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/field/BaseDurationField;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/field/ImpreciseDateTimeField$LinkedDurationField;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/field/ImpreciseDateTimeField;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/field/LenientDateTimeField;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/field/ScaledDurationField;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/field/SkipDateTimeField;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/field/SkipUndoDateTimeField;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/field/StrictDateTimeField;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/format/DateTimeFormatterBuilder$MatchingParser;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/format/DateTimeFormatterBuilder$NumberFormatter;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/format/DateTimeFormatterBuilder$PaddedNumber;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/format/DateTimeFormatterBuilder$UnpaddedNumber;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/format/DateTimeParserBucket$SavedField;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/format/PeriodFormatterBuilder$FieldFormatter;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/format/PeriodFormatterBuilder$IgnorableAffix;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/joda/time/tz/DateTimeZoneBuilder$PrecalculatedZone;` | 1 |
| `UNSUPPORTED_TYPE:[Lorg/joda/time/convert/Converter;` | 1 |
| `UNSUPPORTED_TYPE:[Lorg/joda/time/format/InternalParser;` | 1 |
| `UNSUPPORTED_TYPE:[Lorg/joda/time/format/InternalPrinter;` | 1 |
| `UNSUPPORTED_TYPE:[Lorg/joda/time/format/PeriodFormatterBuilder$FieldFormatter;` | 1 |

### Hazard flags

| Flag | Accepted methods |
|---|---:|
| `narrow-field` | 3 |
| `division` | 2 |
| `narrowing` | 2 |
| `shift` | 1 |

### Callee-closure sizes

The methods a differential unit holds for each accepted method it could build, itself not counted (32 methods; largest 1, mean 0.0).

| Size | 0 | 1 | 2-4 | 5-9 | 10-19 | 20-49 | 50+ |
|---|---:|---:|---:|---:|---:|---:|---:|
| Methods | 31 | 1 | 0 | 0 | 0 | 0 | 0 |

### The three counts

- **(a) `typeSwitch` sites:** 0 `invokedynamic` sites with bootstrap `java/lang/runtime/SwitchBootstraps.typeSwitch` in 248 classes. All bootstraps: none.
- **(b) `kotlin/jvm/internal/Intrinsics` call sites:** 0 in all; per descriptor in `docs/runs/M7-scan/intrinsics-joda-time.txt`.
- **(c) Refusals of reducible code:** 0 rejected methods whose one reason is an `UNSUPPORTED_INSN` at an instruction no path reaches (dead code); 0 `UNSUPPORTED_INSN:getstatic` refusals at `kotlin/Unit.INSTANCE` in 0 methods.

### Differential

32 accepted methods compared (0 accepted static initializers are not: a class runs one, with no input): 26 pass, 0 mismatch, 0 monitor violation, 0 timeout, 6 failure; 2739 rows, 26 results memoized. JVM 355 ms, model 51 ms (stored times included).

| Result | Method | Detail | Case |
|---|---|---|---|
| failure | `org.joda.time.DateTimeUtils$FixedMillisProvider#getMillis()J` | achates.jvmrun.JvmRunException: object input org.joda.time.DateTimeUtils$FixedMillisProvider: java.lang.NoSuchMethodException: org.joda.time.DateTimeUtils$FixedMillisProvider.<init>() |  |
| failure | `org.joda.time.chrono.IslamicChronology$LeapYearPatternType#isLeapYear(I)Z` | achates.jvmrun.JvmRunException: object input org.joda.time.chrono.IslamicChronology$LeapYearPatternType: java.lang.NoSuchMethodException: org.joda.time.chrono.IslamicChronology$LeapYearPatternType.<init>() |  |
| failure | `org.joda.time.format.DateTimeFormat$StyleFormatter#estimateParsedLength()I` | achates.jvmrun.JvmRunException: object input org.joda.time.format.DateTimeFormat$StyleFormatter: java.lang.NoSuchMethodException: org.joda.time.format.DateTimeFormat$StyleFormatter.<init>() |  |
| failure | `org.joda.time.format.DateTimeFormat$StyleFormatter#estimatePrintedLength()I` | achates.jvmrun.JvmRunException: object input org.joda.time.format.DateTimeFormat$StyleFormatter: java.lang.NoSuchMethodException: org.joda.time.format.DateTimeFormat$StyleFormatter.<init>() |  |
| failure | `org.joda.time.format.DateTimeFormatterBuilder$CharacterLiteral#estimateParsedLength()I` | achates.jvmrun.JvmRunException: object input org.joda.time.format.DateTimeFormatterBuilder$CharacterLiteral: java.lang.NoSuchMethodException: org.joda.time.format.DateTimeFormatterBuilder$CharacterLiteral.<init>() |  |
| failure | `org.joda.time.format.DateTimeFormatterBuilder$CharacterLiteral#estimatePrintedLength()I` | achates.jvmrun.JvmRunException: object input org.joda.time.format.DateTimeFormatterBuilder$CharacterLiteral: java.lang.NoSuchMethodException: org.joda.time.format.DateTimeFormatterBuilder$CharacterLiteral.<init>() |  |

A case file is the failing input rows in the pin format of `corpora/regression/` (`achates.diff.Pins`), as the differential found them: not reduced. A mismatch or violation is classified, reduced and pinned by M7-T3.

## commons-numbers-core

`realworld/jars/commons-numbers-core-1.3.jar` (SHA-256 `b0044350c733ed8604be101170edbae434950e3d2d21864ad228948a9daaaec8`), java, 18 classes. Class path: `realworld/jars/commons-numbers-core-1.3.jar`. Scan report: `docs/runs/M7-scan/commons-numbers-core.md`.

**Scan.** 186 methods: 9 accepted (4.8%), 177 rejected, 5 near-misses, 0 failures.

### Packages

| Package | Methods | Accepted | Rejected | Rate | Near-misses | pass | mismatch | violation | timeout | failure |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `org.apache.commons.numbers.core` | 186 | 9 | 177 | 4.8% | 5 | 9 | 0 | 0 | 0 | 0 |

### Reason codes

Methods with the code, and reasons. `UNSUPPORTED_INSN` and `UNKNOWN_EXTERNAL` keep their details (the most frequent 100 here; the JSON and the scan report hold all of them).

| Code | Methods | Reasons |
|---|---:|---:|
| `UNKNOWN_EXTERNAL` | 151 | 536 |
| `FLOAT` | 145 | 2351 |
| `UNSUPPORTED_TYPE` | 34 | 45 |
| `UNSUPPORTED_INSN` | 22 | 53 |
| `NULL_ELEMENTS` | 5 | 5 |
| `INVOKEDYNAMIC` | 3 | 11 |
| `UNRESOLVED_DISPATCH` | 3 | 3 |
| `EXCEPTION_HANDLER` | 1 | 1 |

`UNKNOWN_EXTERNAL` by detail:

| Detail | Methods | Reasons |
|---|---:|---:|
| `org.apache.commons.numbers.core.DD#<init>(DD)V` | 22 | 28 |
| `java.lang.Math#abs(D)D` | 19 | 32 |
| `org.apache.commons.numbers.core.DD#fastTwoSum(DD)Lorg/apache/commons/numbers/core/DD;` | 16 | 23 |
| `org.apache.commons.numbers.core.DD#twoSumLow(DDD)D` | 12 | 35 |
| `java.lang.Double#isFinite(D)Z` | 8 | 8 |
| `java.lang.StringBuilder#toString()Ljava/lang/String;` | 8 | 8 |
| `org.apache.commons.numbers.core.DD#highPart(D)D` | 7 | 19 |
| `java.lang.StringBuilder#append(Ljava/lang/String;)Ljava/lang/StringBuilder;` | 7 | 13 |
| `org.apache.commons.numbers.core.DD#twoSquareLow(DD)D` | 7 | 12 |
| `java.lang.StringBuilder#<init>()V` | 7 | 7 |
| `org.apache.commons.numbers.core.DD#twoSum(DD)Lorg/apache/commons/numbers/core/DD;` | 6 | 10 |
| `java.lang.Double#isNaN(D)Z` | 6 | 9 |
| `org.apache.commons.numbers.core.DD#add(DDDD)Lorg/apache/commons/numbers/core/DD;` | 6 | 7 |
| `org.apache.commons.numbers.core.Precision#equals(DDI)Z` | 6 | 6 |
| `org.apache.commons.numbers.core.DD#twoProductLow(DDDDD)D` | 5 | 12 |
| `org.apache.commons.numbers.core.DD#fastTwoSumLow(DDD)D` | 5 | 11 |
| `org.apache.commons.numbers.core.DD#twoProductLow(DDD)D` | 5 | 8 |
| `java.lang.Math#max(DD)D` | 5 | 7 |
| `org.apache.commons.numbers.core.Sum#add(D)Lorg/apache/commons/numbers/core/Sum;` | 5 | 7 |
| `org.apache.commons.numbers.core.DDMath#norm3(DDDDLorg/apache/commons/numbers/core/DDMath$MDD;)D` | 5 | 6 |
| `org.apache.commons.numbers.core.Precision$1#compare(DD)I` | 5 | 5 |
| `java.lang.Math#sqrt(D)D` | 4 | 6 |
| `org.apache.commons.numbers.core.DD#frexp([I)Lorg/apache/commons/numbers/core/DD;` | 4 | 6 |
| `org.apache.commons.numbers.core.DD#multiply(DDD)Lorg/apache/commons/numbers/core/DD;` | 4 | 6 |
| `java.lang.StringBuilder#append(I)Ljava/lang/StringBuilder;` | 4 | 5 |
| `org.apache.commons.numbers.core.ArithmeticUtils$NumbersArithmeticException#<init>(Ljava/lang/String;[Ljava/lang/Object;)V` | 4 | 4 |
| `org.apache.commons.numbers.core.DD#isNotNormal(D)Z` | 4 | 4 |
| `org.apache.commons.numbers.core.Precision#equals(FFI)Z` | 4 | 4 |
| `org.apache.commons.numbers.core.DD#hi()D` | 3 | 12 |
| `java.lang.Float#isNaN(F)Z` | 3 | 6 |
| `org.apache.commons.numbers.core.DD#lo()D` | 3 | 6 |
| `java.lang.Math#pow(DD)D` | 3 | 5 |
| `java.lang.Double#doubleToRawLongBits(D)J` | 3 | 4 |
| `java.lang.Math#copySign(DD)D` | 3 | 4 |
| `java.lang.Math#getExponent(D)I` | 3 | 4 |
| `org.apache.commons.numbers.core.DD#twoPow(I)D` | 3 | 4 |
| `org.apache.commons.numbers.core.DD#twoSquareLow(DDD)D` | 3 | 4 |
| `java.lang.Double#compare(DD)I` | 3 | 3 |
| `org.apache.commons.numbers.core.Sum#create()Lorg/apache/commons/numbers/core/Sum;` | 3 | 3 |
| `org.apache.commons.numbers.core.DDMath$MDD#access$000(Lorg/apache/commons/numbers/core/DDMath$MDD;)D` | 2 | 8 |
| `org.apache.commons.numbers.core.DDMath$MDD#access$100(Lorg/apache/commons/numbers/core/DDMath$MDD;)D` | 2 | 8 |
| `java.lang.Integer#valueOf(I)Ljava/lang/Integer;` | 2 | 4 |
| `java.lang.Long#valueOf(J)Ljava/lang/Long;` | 2 | 4 |
| `java.math.BigInteger#multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;` | 2 | 4 |
| `java.lang.Math#multiplyExact(II)I` | 2 | 3 |
| `java.lang.Math#multiplyExact(JJ)J` | 2 | 3 |
| `java.lang.StringBuilder#append(D)Ljava/lang/StringBuilder;` | 2 | 3 |
| `java.math.BigDecimal#<init>(D)V` | 2 | 3 |
| `java.math.BigDecimal#doubleValue()D` | 2 | 3 |
| `org.apache.commons.numbers.core.DD#reciprocal()Lorg/apache/commons/numbers/core/DD;` | 2 | 3 |
| `org.apache.commons.numbers.core.DD#twoProd(DD)Lorg/apache/commons/numbers/core/DD;` | 2 | 3 |
| `java.lang.Double#isInfinite(D)Z` | 2 | 2 |
| `java.lang.Double#longBitsToDouble(J)D` | 2 | 2 |
| `java.lang.Enum#<init>(Ljava/lang/String;I)V` | 2 | 2 |
| `java.lang.Math#abs(F)F` | 2 | 2 |
| `java.lang.Object#equals(Ljava/lang/Object;)Z` | 2 | 2 |
| `org.apache.commons.numbers.core.DD#accurateAdd(DDDD)Lorg/apache/commons/numbers/core/DD;` | 2 | 2 |
| `org.apache.commons.numbers.core.DD#add(Lorg/apache/commons/numbers/core/DD;)Lorg/apache/commons/numbers/core/DD;` | 2 | 2 |
| `org.apache.commons.numbers.core.DD#floorOrCeil(DDLjava/util/function/DoubleUnaryOperator;)Lorg/apache/commons/numbers/core/DD;` | 2 | 2 |
| `org.apache.commons.numbers.core.DD#negate()Lorg/apache/commons/numbers/core/DD;` | 2 | 2 |
| `org.apache.commons.numbers.core.DD#reciprocal(DD)Lorg/apache/commons/numbers/core/DD;` | 2 | 2 |
| `org.apache.commons.numbers.core.DD#twoDiffLow(DDD)D` | 2 | 2 |
| `org.apache.commons.numbers.core.Sum#<init>(D)V` | 2 | 2 |
| `org.apache.commons.numbers.core.Sum#add(DD)Lorg/apache/commons/numbers/core/Sum;` | 2 | 2 |
| `org.apache.commons.numbers.core.Sum#getAsDouble()D` | 2 | 2 |
| `java.lang.StringBuilder#append(C)Ljava/lang/StringBuilder;` | 1 | 3 |
| `org.apache.commons.numbers.core.DDMath#multiply3(DDDDLorg/apache/commons/numbers/core/DDMath$MDD;)D` | 1 | 3 |
| `org.apache.commons.numbers.core.Norm#<init>(Ljava/lang/String;ILorg/apache/commons/numbers/core/Norm$Two;Lorg/apache/commons/numbers/core/Norm$Three;Lorg/apache/commons/numbers/core/Norm$Array;)V` | 1 | 3 |
| `org.apache.commons.numbers.core.Norm#<init>(Ljava/lang/String;ILorg/apache/commons/numbers/core/Norm;)V` | 1 | 3 |
| `java.lang.Double#doubleToLongBits(D)J` | 1 | 2 |
| `java.lang.Double#hashCode(D)I` | 1 | 2 |
| `java.lang.Float#floatToRawIntBits(F)I` | 1 | 2 |
| `java.util.function.DoubleUnaryOperator#applyAsDouble(D)D` | 1 | 2 |
| `org.apache.commons.numbers.core.DD#computePow(DDI)Lorg/apache/commons/numbers/core/DD;` | 1 | 2 |
| `org.apache.commons.numbers.core.DD#computePowScaled(JDDI[J)Lorg/apache/commons/numbers/core/DD;` | 1 | 2 |
| `org.apache.commons.numbers.core.DD#equals(DD)Z` | 1 | 2 |
| `org.apache.commons.numbers.core.DD#of(D)Lorg/apache/commons/numbers/core/DD;` | 1 | 2 |
| `org.apache.commons.numbers.core.DD#ofSum(DD)Lorg/apache/commons/numbers/core/DD;` | 1 | 2 |
| `org.apache.commons.numbers.core.DDMath#add3(DDDDDDLorg/apache/commons/numbers/core/DDMath$MDD;)D` | 1 | 2 |
| `java.lang.Double#toString(D)Ljava/lang/String;` | 1 | 1 |
| `java.lang.Enum#valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;` | 1 | 1 |
| `java.lang.Math#ceil(D)D` | 1 | 1 |
| `java.lang.Math#floor(D)D` | 1 | 1 |
| `java.lang.Number#<init>()V` | 1 | 1 |
| `java.lang.String#format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;` | 1 | 1 |
| `java.lang.StringBuilder#<init>(I)V` | 1 | 1 |
| `java.lang.StringBuilder#append(J)Ljava/lang/StringBuilder;` | 1 | 1 |
| `java.lang.StringBuilder#append(Ljava/lang/Object;)Ljava/lang/StringBuilder;` | 1 | 1 |
| `java.math.BigDecimal#<init>(Ljava/lang/String;)V` | 1 | 1 |
| `java.math.BigDecimal#add(Ljava/math/BigDecimal;)Ljava/math/BigDecimal;` | 1 | 1 |
| `java.math.BigDecimal#setScale(ILjava/math/RoundingMode;)Ljava/math/BigDecimal;` | 1 | 1 |
| `java.math.BigDecimal#subtract(Ljava/math/BigDecimal;)Ljava/math/BigDecimal;` | 1 | 1 |
| `java.math.BigInteger#compareTo(Ljava/math/BigInteger;)I` | 1 | 1 |
| `java.math.BigInteger#equals(Ljava/lang/Object;)Z` | 1 | 1 |
| `java.math.BigInteger#pow(I)Ljava/math/BigInteger;` | 1 | 1 |
| `java.math.BigInteger#shiftRight(I)Ljava/math/BigInteger;` | 1 | 1 |
| `java.math.BigInteger#testBit(I)Z` | 1 | 1 |
| `org.apache.commons.numbers.core.ArithmeticUtils#gcd(II)I` | 1 | 1 |
| `org.apache.commons.numbers.core.ArithmeticUtils#gcd(JJ)J` | 1 | 1 |
| `org.apache.commons.numbers.core.DD#accurateAdd(DDD)Lorg/apache/commons/numbers/core/DD;` | 1 | 1 |

43 more details, each in at most 1 methods, are in the JSON and the scan report.

`UNSUPPORTED_INSN` by detail:

| Detail | Methods | Reasons |
|---|---:|---:|
| `ldc` | 13 | 24 |
| `new` | 11 | 12 |
| `putstatic` | 3 | 10 |
| `getstatic` | 3 | 5 |
| `instanceof` | 1 | 1 |
| `invokevirtual` | 1 | 1 |

### Near-misses

Rejected methods whose reasons are one code and one detail, grouped by it (`docs/scan.md` section 3), largest first.

| Reason | Methods |
|---|---:|
| `UNSUPPORTED_TYPE:Lorg/apache/commons/numbers/core/DD;` | 2 |
| `FLOAT:[D` | 1 |
| `UNKNOWN_EXTERNAL:org.apache.commons.numbers.core.DD#longValue()J` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/numbers/core/DDMath$MDD;` | 1 |

### Hazard flags

| Flag | Accepted methods |
|---|---:|
| `division` | 2 |
| `shift` | 2 |

### Callee-closure sizes

The methods a differential unit holds for each accepted method it could build, itself not counted (9 methods; largest 1, mean 0.2).

| Size | 0 | 1 | 2-4 | 5-9 | 10-19 | 20-49 | 50+ |
|---|---:|---:|---:|---:|---:|---:|---:|
| Methods | 7 | 2 | 0 | 0 | 0 | 0 | 0 |

### The three counts

- **(a) `typeSwitch` sites:** 0 `invokedynamic` sites with bootstrap `java/lang/runtime/SwitchBootstraps.typeSwitch` in 18 classes. All bootstraps: `java/lang/invoke/LambdaMetafactory.metafactory` 11.
- **(b) `kotlin/jvm/internal/Intrinsics` call sites:** 0 in all; per descriptor in `docs/runs/M7-scan/intrinsics-commons-numbers-core.txt`.
- **(c) Refusals of reducible code:** 0 rejected methods whose one reason is an `UNSUPPORTED_INSN` at an instruction no path reaches (dead code); 0 `UNSUPPORTED_INSN:getstatic` refusals at `kotlin/Unit.INSTANCE` in 0 methods.

### Differential

9 accepted methods compared (0 accepted static initializers are not: a class runs one, with no input): 9 pass, 0 mismatch, 0 monitor violation, 0 timeout, 0 failure; 1031 rows, 9 results memoized. JVM 222 ms, model 21 ms (stored times included).

Every method passed.

## commons-numbers-fraction

`realworld/jars/commons-numbers-fraction-1.3.jar` (SHA-256 `4be42795295b617a9ef74690e9ebff72ecdd03329e503496b4752f0179eba7c0`), java, 8 classes. Class path: `realworld/jars/commons-numbers-fraction-1.3.jar` `realworld/jars/commons-numbers-core-1.3.jar`. Scan report: `docs/runs/M7-scan/commons-numbers-fraction.md`.

**Scan.** 140 methods: 1 accepted (0.7%), 139 rejected, 19 near-misses, 0 failures.

### Packages

| Package | Methods | Accepted | Rejected | Rate | Near-misses | pass | mismatch | violation | timeout | failure |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `org.apache.commons.numbers.fraction` | 140 | 1 | 139 | 0.7% | 19 | 1 | 0 | 0 | 0 | 0 |

### Reason codes

Methods with the code, and reasons. `UNSUPPORTED_INSN` and `UNKNOWN_EXTERNAL` keep their details (the most frequent 100 here; the JSON and the scan report hold all of them).

| Code | Methods | Reasons |
|---|---:|---:|
| `UNKNOWN_EXTERNAL` | 120 | 441 |
| `UNSUPPORTED_TYPE` | 100 | 211 |
| `FLOAT` | 29 | 292 |
| `UNSUPPORTED_INSN` | 22 | 61 |
| `NULL_ELEMENTS` | 3 | 7 |
| `UNRESOLVED_DISPATCH` | 3 | 4 |

`UNKNOWN_EXTERNAL` by detail:

| Detail | Methods | Reasons |
|---|---:|---:|
| `java.math.BigInteger#valueOf(J)Ljava/math/BigInteger;` | 14 | 19 |
| `org.apache.commons.numbers.fraction.BigFraction#<init>(Ljava/math/BigInteger;Ljava/math/BigInteger;)V` | 14 | 17 |
| `org.apache.commons.numbers.fraction.BigFraction#isZero()Z` | 13 | 17 |
| `java.math.BigInteger#signum()I` | 13 | 16 |
| `java.math.BigInteger#multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;` | 11 | 19 |
| `org.apache.commons.numbers.fraction.FractionException#<init>(Ljava/lang/String;)V` | 9 | 10 |
| `org.apache.commons.numbers.fraction.Fraction#<init>(II)V` | 8 | 11 |
| `java.lang.StringBuilder#<init>()V` | 8 | 10 |
| `java.lang.StringBuilder#append(Ljava/lang/String;)Ljava/lang/StringBuilder;` | 8 | 10 |
| `java.lang.StringBuilder#toString()Ljava/lang/String;` | 8 | 10 |
| `java.math.BigInteger#equals(Ljava/lang/Object;)Z` | 6 | 9 |
| `java.lang.Math#abs(D)D` | 5 | 7 |
| `org.apache.commons.numbers.core.ArithmeticUtils#gcd(II)I` | 5 | 6 |
| `org.apache.commons.numbers.fraction.BigFraction#<init>(Ljava/math/BigInteger;)V` | 5 | 6 |
| `java.lang.Number#<init>()V` | 5 | 5 |
| `java.lang.Math#multiplyExact(II)I` | 4 | 5 |
| `java.math.BigInteger#divide(Ljava/math/BigInteger;)Ljava/math/BigInteger;` | 4 | 5 |
| `java.math.BigInteger#longValue()J` | 4 | 5 |
| `org.apache.commons.numbers.fraction.Fraction#<init>(I)V` | 4 | 5 |
| `java.lang.Double#isFinite(D)Z` | 4 | 4 |
| `java.lang.StringBuilder#append(D)Ljava/lang/StringBuilder;` | 4 | 4 |
| `org.apache.commons.numbers.fraction.Fraction#of(II)Lorg/apache/commons/numbers/fraction/Fraction;` | 4 | 4 |
| `java.math.BigInteger#abs()Ljava/math/BigInteger;` | 3 | 10 |
| `java.lang.Integer#signum(I)I` | 3 | 8 |
| `org.apache.commons.numbers.fraction.FractionException#<init>(Ljava/lang/String;[Ljava/lang/Object;)V` | 3 | 7 |
| `java.lang.StringBuilder#append(I)Ljava/lang/StringBuilder;` | 3 | 6 |
| `java.math.BigDecimal#<init>(Ljava/math/BigInteger;)V` | 3 | 6 |
| `java.lang.Integer#valueOf(I)Ljava/lang/Integer;` | 3 | 5 |
| `org.apache.commons.numbers.fraction.BigFraction#signum()I` | 3 | 5 |
| `java.math.BigInteger#add(Ljava/math/BigInteger;)Ljava/math/BigInteger;` | 3 | 4 |
| `java.lang.Math#toIntExact(J)I` | 3 | 3 |
| `java.math.BigInteger#intValue()I` | 3 | 3 |
| `java.util.function.Supplier#get()Ljava/lang/Object;` | 3 | 3 |
| `org.apache.commons.numbers.fraction.BigFraction#negate()Lorg/apache/commons/numbers/fraction/BigFraction;` | 3 | 3 |
| `org.apache.commons.numbers.fraction.BigFraction#of(Ljava/math/BigInteger;)Lorg/apache/commons/numbers/fraction/BigFraction;` | 3 | 3 |
| `org.apache.commons.numbers.fraction.BigFraction#of(Ljava/math/BigInteger;Ljava/math/BigInteger;)Lorg/apache/commons/numbers/fraction/BigFraction;` | 3 | 3 |
| `org.apache.commons.numbers.fraction.Fraction#negate()Lorg/apache/commons/numbers/fraction/Fraction;` | 3 | 3 |
| `org.apache.commons.numbers.fraction.GeneralizedContinuedFraction#evaluate(DLjava/util/function/Supplier;DI)D` | 3 | 3 |
| `org.apache.commons.numbers.fraction.GeneralizedContinuedFraction#value(DLjava/util/function/Supplier;DI)D` | 3 | 3 |
| `org.apache.commons.numbers.fraction.GeneralizedContinuedFraction$Coefficient#getB()D` | 3 | 3 |
| `java.lang.Double#valueOf(D)Ljava/lang/Double;` | 2 | 6 |
| `java.lang.Long#valueOf(J)Ljava/lang/Long;` | 2 | 6 |
| `java.lang.String#trim()Ljava/lang/String;` | 2 | 6 |
| `java.lang.Math#signum(F)F` | 2 | 5 |
| `java.lang.Math#floor(D)D` | 2 | 4 |
| `java.lang.Math#signum(D)D` | 2 | 3 |
| `java.math.BigInteger#compareTo(Ljava/math/BigInteger;)I` | 2 | 3 |
| `java.math.BigInteger#getLowestSetBit()I` | 2 | 3 |
| `java.math.BigInteger#shiftRight(I)Ljava/math/BigInteger;` | 2 | 3 |
| `java.math.BigInteger#subtract(Ljava/math/BigInteger;)Ljava/math/BigInteger;` | 2 | 3 |
| `org.apache.commons.numbers.fraction.Fraction#signum()I` | 2 | 3 |
| `java.lang.String#indexOf(I)I` | 2 | 2 |
| `java.lang.String#replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;` | 2 | 2 |
| `java.lang.String#substring(I)Ljava/lang/String;` | 2 | 2 |
| `java.lang.String#substring(II)Ljava/lang/String;` | 2 | 2 |
| `java.math.BigInteger#negate()Ljava/math/BigInteger;` | 2 | 2 |
| `org.apache.commons.numbers.fraction.BigFraction#add(Ljava/math/BigInteger;)Lorg/apache/commons/numbers/fraction/BigFraction;` | 2 | 2 |
| `org.apache.commons.numbers.fraction.BigFraction#divide(Ljava/math/BigInteger;)Lorg/apache/commons/numbers/fraction/BigFraction;` | 2 | 2 |
| `org.apache.commons.numbers.fraction.BigFraction#from(DDII)Lorg/apache/commons/numbers/fraction/BigFraction;` | 2 | 2 |
| `org.apache.commons.numbers.fraction.BigFraction#multiply(Ljava/math/BigInteger;)Lorg/apache/commons/numbers/fraction/BigFraction;` | 2 | 2 |
| `org.apache.commons.numbers.fraction.BigFraction#reciprocal()Lorg/apache/commons/numbers/fraction/BigFraction;` | 2 | 2 |
| `org.apache.commons.numbers.fraction.BigFraction#subtract(Ljava/math/BigInteger;)Lorg/apache/commons/numbers/fraction/BigFraction;` | 2 | 2 |
| `org.apache.commons.numbers.fraction.BigFraction#toFloatingPointBits(II)J` | 2 | 2 |
| `org.apache.commons.numbers.fraction.Fraction#<init>(DDII)V` | 2 | 2 |
| `org.apache.commons.numbers.fraction.Fraction#addSub(Lorg/apache/commons/numbers/fraction/Fraction;Z)Lorg/apache/commons/numbers/fraction/Fraction;` | 2 | 2 |
| `org.apache.commons.numbers.fraction.Fraction#doubleValue()D` | 2 | 2 |
| `org.apache.commons.numbers.fraction.Fraction#multiply(II)Lorg/apache/commons/numbers/fraction/Fraction;` | 2 | 2 |
| `org.apache.commons.numbers.fraction.Fraction#reciprocal()Lorg/apache/commons/numbers/fraction/Fraction;` | 2 | 2 |
| `org.apache.commons.numbers.fraction.GeneralizedContinuedFraction#value(Ljava/util/function/Supplier;DI)D` | 2 | 2 |
| `org.apache.commons.numbers.fraction.GeneralizedContinuedFraction$Coefficient#getA()D` | 2 | 2 |
| `java.math.BigInteger#pow(I)Ljava/math/BigInteger;` | 1 | 6 |
| `org.apache.commons.numbers.core.ArithmeticUtils#pow(II)I` | 1 | 6 |
| `java.lang.Integer#parseInt(Ljava/lang/String;)I` | 1 | 3 |
| `java.math.BigInteger#<init>(Ljava/lang/String;)V` | 1 | 3 |
| `java.math.BigInteger#bitLength()I` | 1 | 3 |
| `org.apache.commons.numbers.fraction.GeneralizedContinuedFraction#updateIfCloseToZero(D)D` | 1 | 3 |
| `java.lang.Long#compare(JJ)I` | 1 | 2 |
| `java.lang.StringBuilder#append(Ljava/lang/Object;)Ljava/lang/StringBuilder;` | 1 | 2 |
| `java.math.BigInteger#flipBit(I)Ljava/math/BigInteger;` | 1 | 2 |
| `java.math.BigInteger#hashCode()I` | 1 | 2 |
| `java.math.BigInteger#testBit(I)Z` | 1 | 2 |
| `org.apache.commons.numbers.fraction.BigFraction#roundAndRightShift(Ljava/math/BigInteger;IZ)Ljava/math/BigInteger;` | 1 | 2 |
| `java.lang.Double#doubleToLongBits(D)J` | 1 | 1 |
| `java.lang.Double#longBitsToDouble(J)D` | 1 | 1 |
| `java.lang.Float#intBitsToFloat(I)F` | 1 | 1 |
| `java.lang.Integer#toString(I)Ljava/lang/String;` | 1 | 1 |
| `java.lang.Math#copySign(DD)D` | 1 | 1 |
| `java.lang.String#format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;` | 1 | 1 |
| `java.math.BigDecimal#divide(Ljava/math/BigDecimal;)Ljava/math/BigDecimal;` | 1 | 1 |
| `java.math.BigDecimal#divide(Ljava/math/BigDecimal;ILjava/math/RoundingMode;)Ljava/math/BigDecimal;` | 1 | 1 |
| `java.math.BigDecimal#divide(Ljava/math/BigDecimal;Ljava/math/RoundingMode;)Ljava/math/BigDecimal;` | 1 | 1 |
| `java.math.BigInteger#gcd(Ljava/math/BigInteger;)Ljava/math/BigInteger;` | 1 | 1 |
| `java.math.BigInteger#toString()Ljava/lang/String;` | 1 | 1 |
| `java.util.Objects#requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;` | 1 | 1 |
| `org.apache.commons.numbers.core.ArithmeticUtils#gcd(JJ)J` | 1 | 1 |
| `org.apache.commons.numbers.fraction.BigFraction#add(Lorg/apache/commons/numbers/fraction/BigFraction;)Lorg/apache/commons/numbers/fraction/BigFraction;` | 1 | 1 |
| `org.apache.commons.numbers.fraction.BigFraction#compareTo(Lorg/apache/commons/numbers/fraction/BigFraction;)I` | 1 | 1 |
| `org.apache.commons.numbers.fraction.BigFraction#divide(Lorg/apache/commons/numbers/fraction/BigFraction;)Lorg/apache/commons/numbers/fraction/BigFraction;` | 1 | 1 |
| `org.apache.commons.numbers.fraction.BigFraction#multiply(I)Lorg/apache/commons/numbers/fraction/BigFraction;` | 1 | 1 |
| `org.apache.commons.numbers.fraction.BigFraction#multiply(Lorg/apache/commons/numbers/fraction/BigFraction;)Lorg/apache/commons/numbers/fraction/BigFraction;` | 1 | 1 |

19 more details, each in at most 1 methods, are in the JSON and the scan report.

`UNSUPPORTED_INSN` by detail:

| Detail | Methods | Reasons |
|---|---:|---:|
| `new` | 12 | 19 |
| `ldc` | 11 | 24 |
| `getstatic` | 7 | 12 |
| `putstatic` | 2 | 4 |
| `instanceof` | 2 | 2 |

### Near-misses

Rejected methods whose reasons are one code and one detail, grouped by it (`docs/scan.md` section 3), largest first.

| Reason | Methods |
|---|---:|
| `UNSUPPORTED_TYPE:Lorg/apache/commons/numbers/fraction/Fraction;` | 7 |
| `UNKNOWN_EXTERNAL:java.lang.Integer#signum(I)I` | 2 |
| `UNKNOWN_EXTERNAL:org.apache.commons.numbers.fraction.Fraction#<init>(II)V` | 2 |
| `UNKNOWN_EXTERNAL:org.apache.commons.numbers.fraction.Fraction#addSub(Lorg/apache/commons/numbers/fraction/Fraction;Z)Lorg/apache/commons/numbers/fraction/Fraction;` | 2 |
| `UNSUPPORTED_TYPE:Ljava/math/BigInteger;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/numbers/fraction/BigFraction;` | 2 |
| `UNKNOWN_EXTERNAL:java.lang.Number#<init>()V` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/numbers/fraction/ContinuedFraction;` | 1 |

### Hazard flags

None on an accepted method.

### Callee-closure sizes

The methods a differential unit holds for each accepted method it could build, itself not counted (1 methods; largest 0, mean 0.0).

| Size | 0 | 1 | 2-4 | 5-9 | 10-19 | 20-49 | 50+ |
|---|---:|---:|---:|---:|---:|---:|---:|
| Methods | 1 | 0 | 0 | 0 | 0 | 0 | 0 |

### The three counts

- **(a) `typeSwitch` sites:** 0 `invokedynamic` sites with bootstrap `java/lang/runtime/SwitchBootstraps.typeSwitch` in 8 classes. All bootstraps: none.
- **(b) `kotlin/jvm/internal/Intrinsics` call sites:** 0 in all; per descriptor in `docs/runs/M7-scan/intrinsics-commons-numbers-fraction.txt`.
- **(c) Refusals of reducible code:** 0 rejected methods whose one reason is an `UNSUPPORTED_INSN` at an instruction no path reaches (dead code); 0 `UNSUPPORTED_INSN:getstatic` refusals at `kotlin/Unit.INSTANCE` in 0 methods.

### Differential

1 accepted methods compared (0 accepted static initializers are not: a class runs one, with no input): 1 pass, 0 mismatch, 0 monitor violation, 0 timeout, 0 failure; 1 rows, 1 results memoized. JVM 86 ms, model 2 ms (stored times included).

Every method passed.

## lets-plot-commons

`realworld/jars/commons-jvm-4.11.0.jar` (SHA-256 `3dc58dcc46a73b3814f9eca496b8affaf3104afc945c4bb3c32e49d1a0c35847`), kotlin, 484 classes. Class path: `realworld/jars/commons-jvm-4.11.0.jar`. Scan report: `docs/runs/M7-scan/lets-plot-commons.md`.

**Scan.** 3438 methods: 186 accepted (5.4%), 3252 rejected, 1094 near-misses, 0 failures.

### Packages

| Package | Methods | Accepted | Rejected | Rate | Near-misses | pass | mismatch | violation | timeout | failure |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `org.jetbrains.letsPlot.commons` | 9 | 1 | 8 | 11.1% | 0 | 1 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.commons.colorspace` | 81 | 0 | 81 | 0.0% | 0 | 0 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.commons.encoding` | 58 | 19 | 39 | 32.8% | 14 | 8 | 0 | 0 | 0 | 11 |
| `org.jetbrains.letsPlot.commons.event` | 219 | 11 | 208 | 5.0% | 101 | 11 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.commons.formatting.datetime` | 60 | 4 | 56 | 6.7% | 18 | 4 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.commons.formatting.number` | 164 | 7 | 157 | 4.3% | 69 | 7 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.commons.formatting.string` | 55 | 2 | 53 | 3.6% | 16 | 2 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.commons.geometry` | 256 | 55 | 201 | 21.5% | 41 | 10 | 0 | 0 | 0 | 45 |
| `org.jetbrains.letsPlot.commons.image` | 1 | 1 | 0 | 100.0% | 0 | 1 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.commons.intern` | 12 | 1 | 11 | 8.3% | 0 | 1 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.commons.intern.async` | 111 | 2 | 109 | 1.8% | 16 | 2 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.commons.intern.concurrent` | 7 | 0 | 7 | 0.0% | 0 | 0 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.commons.intern.datetime` | 163 | 13 | 150 | 8.0% | 58 | 9 | 0 | 0 | 0 | 4 |
| `org.jetbrains.letsPlot.commons.intern.function` | 29 | 1 | 28 | 3.4% | 17 | 1 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.commons.intern.gcommon.base` | 3 | 1 | 2 | 33.3% | 1 | 1 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.commons.intern.gcommon.collect` | 35 | 2 | 33 | 5.7% | 6 | 2 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.commons.intern.json` | 196 | 4 | 192 | 2.0% | 22 | 3 | 0 | 0 | 0 | 1 |
| `org.jetbrains.letsPlot.commons.intern.math` | 32 | 0 | 32 | 0.0% | 0 | 0 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.commons.intern.observable.children` | 46 | 0 | 46 | 0.0% | 14 | 0 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.commons.intern.observable.collections` | 20 | 0 | 20 | 0.0% | 5 | 0 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.commons.intern.observable.collections.list` | 45 | 0 | 45 | 0.0% | 21 | 0 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.commons.intern.observable.collections.set` | 40 | 0 | 40 | 0.0% | 17 | 0 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.commons.intern.observable.event` | 66 | 1 | 65 | 1.5% | 27 | 1 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.commons.intern.observable.property` | 312 | 2 | 310 | 0.6% | 62 | 2 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.commons.intern.random` | 11 | 2 | 9 | 18.2% | 5 | 2 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.commons.intern.spatial` | 215 | 9 | 206 | 4.2% | 52 | 9 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.commons.intern.spatial.projections` | 66 | 9 | 57 | 13.6% | 25 | 9 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.commons.intern.typedGeometry` | 261 | 9 | 252 | 3.4% | 47 | 9 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.commons.intern.typedGeometry.algorithms` | 42 | 2 | 40 | 4.8% | 2 | 1 | 0 | 0 | 0 | 1 |
| `org.jetbrains.letsPlot.commons.intern.util` | 102 | 6 | 96 | 5.9% | 6 | 6 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.commons.interval` | 39 | 1 | 38 | 2.6% | 4 | 1 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.commons.logging` | 12 | 1 | 11 | 8.3% | 4 | 1 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.commons.markdown` | 110 | 3 | 107 | 2.7% | 33 | 3 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.commons.registration` | 28 | 1 | 27 | 3.6% | 13 | 1 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.commons.testing` | 18 | 0 | 18 | 0.0% | 4 | 0 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.commons.unsupported` | 2 | 0 | 2 | 0.0% | 1 | 0 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.commons.values` | 405 | 13 | 392 | 3.2% | 333 | 10 | 0 | 0 | 0 | 3 |
| `org.jetbrains.letsPlot.commons.values.awt` | 4 | 1 | 3 | 25.0% | 1 | 1 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.commons.xml` | 103 | 2 | 101 | 1.9% | 39 | 2 | 0 | 0 | 0 | 0 |

### Reason codes

Methods with the code, and reasons. `UNSUPPORTED_INSN` and `UNKNOWN_EXTERNAL` keep their details (the most frequent 100 here; the JSON and the scan report hold all of them).

| Code | Methods | Reasons |
|---|---:|---:|
| `UNSUPPORTED_TYPE` | 2245 | 4529 |
| `UNKNOWN_EXTERNAL` | 2096 | 9225 |
| `UNSUPPORTED_INSN` | 652 | 2561 |
| `FLOAT` | 516 | 3837 |
| `UNRESOLVED_DISPATCH` | 221 | 296 |
| `NULL_ELEMENTS` | 69 | 141 |
| `INVOKEDYNAMIC` | 68 | 102 |
| `EXCEPTION_HANDLER` | 43 | 43 |
| `IDENTITY` | 14 | 21 |
| `OBJECT_METHOD` | 10 | 10 |
| `CLINIT_SIDE_EFFECT` | 9 | 10 |
| `ALIAS_STORE` | 3 | 3 |
| `ALIAS_RETURN` | 1 | 1 |

`UNKNOWN_EXTERNAL` by detail:

| Detail | Methods | Reasons |
|---|---:|---:|
| `java.lang.StringBuilder#append(Ljava/lang/String;)Ljava/lang/StringBuilder;` | 147 | 424 |
| `java.lang.StringBuilder#toString()Ljava/lang/String;` | 142 | 184 |
| `java.lang.StringBuilder#<init>()V` | 140 | 180 |
| `java.util.Iterator#hasNext()Z` | 87 | 112 |
| `java.util.Iterator#next()Ljava/lang/Object;` | 84 | 108 |
| `java.lang.StringBuilder#append(C)Ljava/lang/StringBuilder;` | 82 | 118 |
| `kotlin.jvm.functions.Function1#invoke(Ljava/lang/Object;)Ljava/lang/Object;` | 75 | 97 |
| `java.lang.Iterable#iterator()Ljava/util/Iterator;` | 63 | 79 |
| `java.lang.Object#toString()Ljava/lang/String;` | 58 | 77 |
| `kotlin.jvm.internal.Intrinsics#areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z` | 56 | 96 |
| `java.lang.StringBuilder#append(Ljava/lang/Object;)Ljava/lang/StringBuilder;` | 53 | 83 |
| `org.jetbrains.letsPlot.commons.geometry.DoubleVector#getY()D` | 51 | 103 |
| `org.jetbrains.letsPlot.commons.geometry.DoubleVector#getX()D` | 51 | 95 |
| `java.util.List#get(I)Ljava/lang/Object;` | 46 | 69 |
| `java.lang.Double#valueOf(D)Ljava/lang/Double;` | 45 | 133 |
| `org.jetbrains.letsPlot.commons.geometry.DoubleVector#<init>(DD)V` | 44 | 61 |
| `java.lang.Number#doubleValue()D` | 41 | 108 |
| `java.lang.Integer#valueOf(I)Ljava/lang/Integer;` | 38 | 73 |
| `java.util.ArrayList#<init>()V` | 38 | 46 |
| `java.util.List#size()I` | 36 | 54 |
| `java.util.Collection#add(Ljava/lang/Object;)Z` | 36 | 49 |
| `java.lang.Boolean#valueOf(Z)Ljava/lang/Boolean;` | 35 | 45 |
| `java.lang.Double#doubleValue()D` | 32 | 85 |
| `java.lang.StringBuilder#append(I)Ljava/lang/StringBuilder;` | 30 | 60 |
| `java.util.ArrayList#<init>(I)V` | 30 | 35 |
| `java.lang.Boolean#booleanValue()Z` | 29 | 32 |
| `java.lang.String#length()I` | 27 | 53 |
| `org.jetbrains.letsPlot.commons.interval.DoubleSpan#getLowerEnd()Ljava/lang/Double;` | 25 | 42 |
| `org.jetbrains.letsPlot.commons.intern.typedGeometry.Vec#getX()D` | 24 | 60 |
| `org.jetbrains.letsPlot.commons.intern.typedGeometry.Vec#getY()D` | 24 | 45 |
| `java.util.Map#get(Ljava/lang/Object;)Ljava/lang/Object;` | 23 | 28 |
| `java.lang.Enum#ordinal()I` | 22 | 82 |
| `java.lang.Character#valueOf(C)Ljava/lang/Character;` | 21 | 906 |
| `java.lang.Math#abs(D)D` | 21 | 35 |
| `org.jetbrains.letsPlot.commons.interval.DoubleSpan#getUpperEnd()Ljava/lang/Double;` | 21 | 35 |
| `kotlin.collections.CollectionsKt#collectionSizeOrDefault(Ljava/lang/Iterable;I)I` | 21 | 26 |
| `org.jetbrains.letsPlot.commons.intern.typedGeometry.Vec#<init>(DD)V` | 21 | 23 |
| `java.util.ArrayList#add(Ljava/lang/Object;)Z` | 20 | 37 |
| `org.jetbrains.letsPlot.commons.intern.typedGeometry.Scalar#constructor-impl(D)D` | 20 | 20 |
| `java.lang.Math#min(DD)D` | 19 | 25 |
| `org.jetbrains.letsPlot.commons.interval.DoubleSpan#<init>(DD)V` | 19 | 23 |
| `java.util.Collection#isEmpty()Z` | 19 | 20 |
| `org.jetbrains.letsPlot.commons.registration.Registration#remove()V` | 18 | 22 |
| `kotlin.TuplesKt#to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;` | 17 | 226 |
| `org.jetbrains.letsPlot.commons.geometry.DoubleVector#add(Lorg/jetbrains/letsPlot/commons/geometry/DoubleVector;)Lorg/jetbrains/letsPlot/commons/geometry/DoubleVector;` | 17 | 31 |
| `java.lang.String#hashCode()I` | 17 | 27 |
| `java.lang.Math#max(DD)D` | 17 | 24 |
| `java.lang.Number#intValue()I` | 17 | 24 |
| `java.lang.Enum#<init>(Ljava/lang/String;I)V` | 17 | 17 |
| `java.lang.Enum#valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;` | 17 | 17 |
| `java.lang.Object#clone()Ljava/lang/Object;` | 17 | 17 |
| `kotlin.enums.EnumEntriesKt#enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;` | 17 | 17 |
| `java.lang.Integer#intValue()I` | 16 | 37 |
| `org.jetbrains.letsPlot.commons.geometry.DoubleVector#subtract(Lorg/jetbrains/letsPlot/commons/geometry/DoubleVector;)Lorg/jetbrains/letsPlot/commons/geometry/DoubleVector;` | 16 | 26 |
| `java.lang.Object#getClass()Ljava/lang/Class;` | 16 | 25 |
| `kotlin.collections.CollectionsKt#listOf([Ljava/lang/Object;)Ljava/util/List;` | 16 | 25 |
| `java.lang.CharSequence#length()I` | 16 | 23 |
| `java.util.Arrays#copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;` | 16 | 18 |
| `java.util.Map#put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;` | 16 | 18 |
| `kotlin.Pair#component1()Ljava/lang/Object;` | 16 | 18 |
| `kotlin.Pair#component2()Ljava/lang/Object;` | 16 | 18 |
| `java.lang.StringBuilder#append(D)Ljava/lang/StringBuilder;` | 15 | 40 |
| `java.util.List#add(Ljava/lang/Object;)Z` | 15 | 30 |
| `java.lang.Math#sin(D)D` | 15 | 22 |
| `org.jetbrains.letsPlot.commons.intern.observable.event.Listeners#fire(Lorg/jetbrains/letsPlot/commons/intern/observable/event/ListenerCaller;)V` | 15 | 15 |
| `org.jetbrains.letsPlot.commons.intern.observable.property.DerivedProperty#<init>(Ljava/lang/Object;[Lorg/jetbrains/letsPlot/commons/intern/observable/event/EventSource;)V` | 15 | 15 |
| `org.jetbrains.letsPlot.commons.intern.concurrent.Lock#unlock()V` | 14 | 28 |
| `kotlin.jvm.internal.FunctionReferenceImpl#<init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V` | 14 | 14 |
| `org.jetbrains.letsPlot.commons.intern.concurrent.Lock#lock()V` | 14 | 14 |
| `kotlin.sequences.Sequence#iterator()Ljava/util/Iterator;` | 13 | 15 |
| `kotlin.collections.CollectionsKt#joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;` | 13 | 13 |
| `java.lang.Double#compare(DD)I` | 12 | 23 |
| `java.lang.Math#sqrt(D)D` | 12 | 12 |
| `java.util.List#isEmpty()Z` | 12 | 12 |
| `kotlin.jvm.internal.PropertyReference1Impl#<init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V` | 12 | 12 |
| `org.jetbrains.letsPlot.commons.registration.Registration$Companion#getEMPTY()Lorg/jetbrains/letsPlot/commons/registration/Registration;` | 12 | 12 |
| `kotlin.collections.CollectionsKt#emptyList()Ljava/util/List;` | 11 | 17 |
| `kotlin.sequences.SequencesKt#map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;` | 11 | 12 |
| `kotlin.Lazy#getValue()Ljava/lang/Object;` | 11 | 11 |
| `org.jetbrains.letsPlot.commons.intern.observable.event.Listeners#add(Ljava/lang/Object;)Lorg/jetbrains/letsPlot/commons/registration/Registration;` | 11 | 11 |
| `org.jetbrains.letsPlot.commons.intern.observable.property.BaseDerivedProperty#somethingChanged()V` | 11 | 11 |
| `java.lang.Double#hashCode(D)I` | 10 | 28 |
| `java.lang.Character#charValue()C` | 10 | 20 |
| `java.util.Comparator#compare(Ljava/lang/Object;Ljava/lang/Object;)I` | 10 | 13 |
| `java.lang.Math#pow(DD)D` | 10 | 12 |
| `org.jetbrains.letsPlot.commons.values.Color#<init>(IIII)V` | 10 | 11 |
| `kotlin.jvm.functions.Function0#invoke()Ljava/lang/Object;` | 10 | 10 |
| `java.lang.String#charAt(I)C` | 9 | 18 |
| `java.lang.String#substring(II)Ljava/lang/String;` | 9 | 15 |
| `java.lang.Math#cos(D)D` | 9 | 13 |
| `org.jetbrains.letsPlot.commons.intern.observable.property.ValueProperty#get()Ljava/lang/Object;` | 9 | 10 |
| `kotlin.collections.CollectionsKt#asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;` | 9 | 9 |
| `kotlin.jvm.functions.Function2#invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;` | 9 | 9 |
| `org.jetbrains.letsPlot.commons.geometry.DoubleRectangle#<init>(DDDD)V` | 9 | 9 |
| `org.jetbrains.letsPlot.commons.intern.json.FluentObject#containsNotNull(Ljava/lang/String;)Z` | 9 | 9 |
| `org.jetbrains.letsPlot.commons.intern.observable.property.PropertyChangeEvent#<init>(Ljava/lang/Object;Ljava/lang/Object;)V` | 9 | 9 |
| `kotlin.ranges.RangesKt#until(II)Lkotlin/ranges/IntRange;` | 8 | 25 |
| `kotlin.collections.CollectionsKt#getOrNull(Ljava/util/List;I)Ljava/lang/Object;` | 8 | 15 |
| `org.jetbrains.letsPlot.commons.intern.math.MathKt#toRadians(D)D` | 8 | 15 |
| `org.jetbrains.letsPlot.commons.interval.IntSpan#getLowerEnd()Ljava/lang/Integer;` | 8 | 12 |

1854 more details, each in at most 8 methods, are in the JSON and the scan report.

`UNSUPPORTED_INSN` by detail:

| Detail | Methods | Reasons |
|---|---:|---:|
| `ldc` | 299 | 1365 |
| `new` | 247 | 336 |
| `putstatic` | 136 | 620 |
| `instanceof` | 80 | 96 |
| `getstatic` | 63 | 71 |
| `checkcast` | 23 | 30 |
| `aload` | 15 | 30 |
| `invokevirtual` | 3 | 3 |
| `pop` | 3 | 3 |
| `getfield` | 2 | 4 |
| `putfield` | 2 | 2 |
| `dup` | 1 | 1 |

### Near-misses

Rejected methods whose reasons are one code and one detail, grouped by it (`docs/scan.md` section 3), largest first.

| Reason | Methods |
|---|---:|
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/values/Color;` | 152 |
| `UNSUPPORTED_TYPE:Ljava/lang/String;` | 70 |
| `UNSUPPORTED_TYPE:Ljava/lang/Object;` | 57 |
| `UNSUPPORTED_INSN:putstatic` | 54 |
| `UNSUPPORTED_TYPE:Lkotlin/jvm/internal/DefaultConstructorMarker;` | 50 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/event/KeyStrokeSpec;` | 39 |
| `UNRESOLVED_DISPATCH` | 36 |
| `UNSUPPORTED_TYPE:Lkotlin/jvm/functions/Function1;` | 32 |
| `UNSUPPORTED_TYPE:Lkotlin/enums/EnumEntries;` | 17 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/datetime/Duration;` | 16 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/formatting/number/NumberFormat$Spec;` | 14 |
| `UNSUPPORTED_TYPE:Ljava/util/Map;` | 10 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.observable.event.Listeners#add(Ljava/lang/Object;)Lorg/jetbrains/letsPlot/commons/registration/Registration;` | 8 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.observable.property.BaseDerivedProperty#somethingChanged()V` | 8 |
| `UNSUPPORTED_TYPE:Ljava/lang/Integer;` | 8 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/observable/event/Listeners;` | 7 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/xml/Token;` | 7 |
| `UNKNOWN_EXTERNAL:kotlin.collections.AbstractCollection#contains(Ljava/lang/Object;)Z` | 6 |
| `UNKNOWN_EXTERNAL:kotlin.collections.AbstractList#indexOf(Ljava/lang/Object;)I` | 6 |
| `UNKNOWN_EXTERNAL:kotlin.collections.AbstractList#lastIndexOf(Ljava/lang/Object;)I` | 6 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.registration.Registration#remove()V` | 6 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/geometry/DoubleRectangle;` | 6 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/spatial/projections/Projection;` | 6 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/markdown/Parser$DelimiterRun;` | 6 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.spatial.projections.Projection#getCylindrical()Z` | 5 |
| `UNSUPPORTED_TYPE:Ljava/util/Comparator;` | 5 |
| `UNSUPPORTED_TYPE:Ljava/util/List;` | 5 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/event/Event;` | 5 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/formatting/number/BigFloat;` | 5 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.geometry.Rectangles#assertOuterInner(Lorg/jetbrains/letsPlot/commons/geometry/Rectangle;Lorg/jetbrains/letsPlot/commons/geometry/Rectangle;)V` | 4 |
| `UNSUPPORTED_TYPE:Ljava/util/ArrayList;` | 4 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/event/PointEvent;` | 4 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/values/Font;` | 4 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/values/FontFace;` | 4 |
| `ALIAS_STORE` | 3 |
| `OBJECT_METHOD` | 3 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.event.MouseWheelEvent#at(II)Lorg/jetbrains/letsPlot/commons/event/MouseWheelEvent;` | 3 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.geometry.DoubleVector#flip()Lorg/jetbrains/letsPlot/commons/geometry/DoubleVector;` | 3 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.geometry.Vector#toDoubleVector()Lorg/jetbrains/letsPlot/commons/geometry/DoubleVector;` | 3 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#<init>(IIII)V` | 3 |
| `UNSUPPORTED_TYPE:Lkotlin/ranges/IntRange;` | 3 |
| `UNSUPPORTED_TYPE:Lkotlin/text/Regex;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/event/MouseEvent;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/formatting/number/FormattedNumber;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/geometry/DoubleVector;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/async/SimpleAsync;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/GeometryType;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/Vec;` | 3 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/values/FontFamily;` | 3 |
| `IDENTITY` | 2 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.encoding.Png$Crc32#update([BII)V` | 2 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.event.MouseWheelEvent#at(Lorg/jetbrains/letsPlot/commons/geometry/Vector;)Lorg/jetbrains/letsPlot/commons/event/MouseWheelEvent;` | 2 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.geometry.DoubleVector#hashCode()I` | 2 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.datetime.DateTime#getHours()I` | 2 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.observable.property.DelayedValueProperty#<init>(Ljava/lang/Object;ILkotlin/jvm/internal/DefaultConstructorMarker;)V` | 2 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.interval.IntSpan#<init>(II)V` | 2 |
| `UNSUPPORTED_TYPE:Ljava/lang/Throwable;` | 2 |
| `UNSUPPORTED_TYPE:Ljava/util/HashMap;` | 2 |
| `UNSUPPORTED_TYPE:Lkotlin/Lazy;` | 2 |
| `UNSUPPORTED_TYPE:Lkotlin/random/Random;` | 2 |
| `UNSUPPORTED_TYPE:Lkotlin/time/Instant;` | 2 |
| `UNSUPPORTED_TYPE:Lkotlinx/datetime/LocalDate;` | 2 |
| `UNSUPPORTED_TYPE:Lkotlinx/datetime/LocalDateTime;` | 2 |
| `UNSUPPORTED_TYPE:Lkotlinx/datetime/LocalTime;` | 2 |
| `UNSUPPORTED_TYPE:Lkotlinx/datetime/TimeZone;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/event/TranslatingMouseEventSource;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/geometry/AffineTransform;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/async/Asyncs$PairedAsync;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/datetime/Time;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/json/JsonLexer$Companion$Highlight;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/json/JsonLexer;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/observable/collections/list/AbstractObservableList;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/observable/property/ReadableProperty;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/spatial/QuadKey;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/Rect;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/Scalar;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/util/VectorAdapter;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/interval/DoubleSpan;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/markdown/Lexer;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/registration/Registration$EmptyRegistration;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/registration/Registration;` | 2 |
| `ALIAS_RETURN` | 1 |
| `UNKNOWN_EXTERNAL:java.lang.Long#hashCode(J)I` | 1 |
| `UNKNOWN_EXTERNAL:java.lang.String#valueOf(I)Ljava/lang/String;` | 1 |
| `UNKNOWN_EXTERNAL:java.util.AbstractCollection#contains(Ljava/lang/Object;)Z` | 1 |
| `UNKNOWN_EXTERNAL:java.util.AbstractCollection#remove(Ljava/lang/Object;)Z` | 1 |
| `UNKNOWN_EXTERNAL:java.util.AbstractList#indexOf(Ljava/lang/Object;)I` | 1 |
| `UNKNOWN_EXTERNAL:java.util.AbstractList#lastIndexOf(Ljava/lang/Object;)I` | 1 |
| `UNKNOWN_EXTERNAL:kotlin.collections.AbstractMutableList#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:kotlin.collections.AbstractMutableSet#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:kotlin.collections.ArraysKt#copyInto([B[BIII)[B` | 1 |
| `UNKNOWN_EXTERNAL:kotlin.jvm.internal.Intrinsics#compare(JJ)I` | 1 |
| `UNKNOWN_EXTERNAL:kotlin.text.CharsKt#isWhitespace(C)Z` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.encoding.Png$ByteBuffer#<init>([B)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.encoding.Png$Crc32#update(I)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.encoding.Png$Crc32$Companion#compute([BII)I` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.encoding.Png$Crc32$Companion#getCrcTable()[I` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.encoding.Png$OutputStream#write(I)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.encoding.Png$OutputStream#write([BII)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.event.ChildMouseEventSource#dispatch(Lorg/jetbrains/letsPlot/commons/event/MouseEventSpec;Lorg/jetbrains/letsPlot/commons/event/MouseEvent;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.event.ChildMouseEventSource#isHitWithinBounds(Lorg/jetbrains/letsPlot/commons/event/MouseEvent;)Z` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.event.ChildMouseEventSource$MouseState#onMouseEvent(Lorg/jetbrains/letsPlot/commons/event/MouseEventSpec;Lorg/jetbrains/letsPlot/commons/event/MouseEvent;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.event.KeyEvent#<init>(Lorg/jetbrains/letsPlot/commons/event/Key;C)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.event.KeyModifiers#access$getEMPTY_MODIFIERS$cp()Lorg/jetbrains/letsPlot/commons/event/KeyModifiers;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.event.KeyStroke#equals(Ljava/lang/Object;)Z` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.event.KeyStroke#has(Lorg/jetbrains/letsPlot/commons/event/ModifierKey;)Z` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.event.MouseEvent$Companion#leftButton(Lorg/jetbrains/letsPlot/commons/geometry/Vector;)Lorg/jetbrains/letsPlot/commons/event/MouseEvent;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.event.MouseEvent$Companion#middleButton(Lorg/jetbrains/letsPlot/commons/geometry/Vector;)Lorg/jetbrains/letsPlot/commons/event/MouseEvent;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.event.MouseEvent$Companion#noButton(Lorg/jetbrains/letsPlot/commons/geometry/Vector;)Lorg/jetbrains/letsPlot/commons/event/MouseEvent;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.event.MouseEvent$Companion#rightButton(Lorg/jetbrains/letsPlot/commons/geometry/Vector;)Lorg/jetbrains/letsPlot/commons/event/MouseEvent;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.event.MouseEventPeer#addEventHandler(Lorg/jetbrains/letsPlot/commons/event/MouseEventSpec;Lorg/jetbrains/letsPlot/commons/intern/observable/event/EventHandler;)Lorg/jetbrains/letsPlot/commons/registration/Registration;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.event.MouseEventPeer#dispatch(Lorg/jetbrains/letsPlot/commons/event/MouseEventSpec;Lorg/jetbrains/letsPlot/commons/event/MouseEvent;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.event.MouseEventPeer#onRemoveSpec(Lorg/jetbrains/letsPlot/commons/event/MouseEventSpec;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.formatting.number.BigFloat#access$getZERO$cp()Lorg/jetbrains/letsPlot/commons/formatting/number/BigFloat;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.formatting.number.BigFloat#toPrecision(I)Lorg/jetbrains/letsPlot/commons/formatting/number/BigFloat;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.formatting.number.FormattedNumber#<init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/jetbrains/letsPlot/commons/formatting/number/NumberFormat$ExponentNotationType;ILkotlin/jvm/internal/DefaultConstructorMarker;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.formatting.number.NumberFormat$Output#<init>(Lorg/jetbrains/letsPlot/commons/formatting/number/FormattedNumber;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.formatting.number.NumberFormat$Spec#<init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIZILjava/lang/String;ZLorg/jetbrains/letsPlot/commons/formatting/number/NumberFormat$ExponentNotationType;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.formatting.string.StringFormat$ExponentFormat#access$getDEF_EXPONENT_FORMAT$cp()Lorg/jetbrains/letsPlot/commons/formatting/string/StringFormat$ExponentFormat;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.geometry.AffineTransform#access$getIDENTITY$cp()Lorg/jetbrains/letsPlot/commons/geometry/AffineTransform;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.geometry.DoubleInsets#access$getZERO$cp()Lorg/jetbrains/letsPlot/commons/geometry/DoubleInsets;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.geometry.DoubleRectangle#access$getZERO$cp()Lorg/jetbrains/letsPlot/commons/geometry/DoubleRectangle;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.geometry.DoubleRectangle#flip()Lorg/jetbrains/letsPlot/commons/geometry/DoubleRectangle;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.geometry.DoubleSegment#flip()Lorg/jetbrains/letsPlot/commons/geometry/DoubleSegment;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.geometry.DoubleVector#access$getZERO$cp()Lorg/jetbrains/letsPlot/commons/geometry/DoubleVector;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.geometry.DoubleVector#add(Lorg/jetbrains/letsPlot/commons/geometry/DoubleVector;)Lorg/jetbrains/letsPlot/commons/geometry/DoubleVector;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.geometry.DoubleVector#subtract(Lorg/jetbrains/letsPlot/commons/geometry/DoubleVector;)Lorg/jetbrains/letsPlot/commons/geometry/DoubleVector;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.geometry.Vector#access$getZERO$cp()Lorg/jetbrains/letsPlot/commons/geometry/Vector;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.concurrent.Lock#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.datetime.Date#access$getEPOCH$cp()Lorg/jetbrains/letsPlot/commons/intern/datetime/Date;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.datetime.DateTime#access$getEPOCH$cp()Lorg/jetbrains/letsPlot/commons/intern/datetime/DateTime;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.datetime.Duration#access$getDAY$cp()Lorg/jetbrains/letsPlot/commons/intern/datetime/Duration;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.datetime.Duration#access$getHOUR$cp()Lorg/jetbrains/letsPlot/commons/intern/datetime/Duration;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.datetime.Duration#access$getMINUTE$cp()Lorg/jetbrains/letsPlot/commons/intern/datetime/Duration;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.datetime.Duration#access$getMS$cp()Lorg/jetbrains/letsPlot/commons/intern/datetime/Duration;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.datetime.Duration#access$getSECOND$cp()Lorg/jetbrains/letsPlot/commons/intern/datetime/Duration;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.datetime.Duration#access$getWEEK$cp()Lorg/jetbrains/letsPlot/commons/intern/datetime/Duration;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.datetime.Time#<init>(IIII)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.datetime.Time#access$getDAY_END$cp()Lorg/jetbrains/letsPlot/commons/intern/datetime/Time;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.datetime.Time#access$getDAY_START$cp()Lorg/jetbrains/letsPlot/commons/intern/datetime/Time;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.datetime.Time$Companion#ofNanos(IIII)Lorg/jetbrains/letsPlot/commons/intern/datetime/Time;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.json.JsonFormatter#<init>(Z)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.json.JsonFormatter#<init>(ZILkotlin/jvm/internal/DefaultConstructorMarker;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.json.JsonLexer$Companion#isHex(C)Z` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.observable.children.ChildList#beforeItemAdded(ILorg/jetbrains/letsPlot/commons/intern/observable/children/SimpleComposite;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.observable.children.ChildList#indexOf(Ljava/lang/Object;)I` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.observable.children.ChildList#remove(Ljava/lang/Object;)Z` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.observable.children.ChildList#removeAt(I)Lorg/jetbrains/letsPlot/commons/intern/observable/children/SimpleComposite;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.observable.children.ChildProperty#set(Lorg/jetbrains/letsPlot/commons/intern/observable/children/SimpleComposite;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.observable.collections.list.AbstractObservableList#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.observable.collections.list.AbstractObservableList#addListener(Lorg/jetbrains/letsPlot/commons/intern/observable/collections/CollectionListener;)Lorg/jetbrains/letsPlot/commons/registration/Registration;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.observable.collections.set.AbstractObservableSet#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.observable.collections.set.AbstractObservableSet#addListener(Lorg/jetbrains/letsPlot/commons/intern/observable/collections/CollectionListener;)Lorg/jetbrains/letsPlot/commons/registration/Registration;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.observable.event.CompositeEventSource#addHandlerTo(Lorg/jetbrains/letsPlot/commons/intern/observable/event/EventSource;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.observable.event.Listeners#fire(Lorg/jetbrains/letsPlot/commons/intern/observable/event/ListenerCaller;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.observable.property.BaseDerivedProperty#<init>(Ljava/lang/Object;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.observable.property.BaseReadableProperty#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.observable.property.ListItemProperty#invalidate()V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.observable.property.Properties#toStringOf$default(Lorg/jetbrains/letsPlot/commons/intern/observable/property/Properties;Lorg/jetbrains/letsPlot/commons/intern/observable/property/ReadableProperty;Ljava/lang/String;ILjava/lang/Object;)Lorg/jetbrains/letsPlot/commons/intern/observable/property/ReadableProperty;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.observable.property.Properties$selectEvent$1$addHandler$update$1#run()V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.observable.property.ValueProperty#get()Ljava/lang/Object;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.spatial.GeoJson$Parser#parseLineString(Lorg/jetbrains/letsPlot/commons/intern/json/FluentArray;)Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/LineString;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.spatial.GeoJson$Parser#parsePoint(Lorg/jetbrains/letsPlot/commons/intern/json/FluentArray;)Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/Vec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.spatial.GeoJson$Parser#parsePolygon(Lorg/jetbrains/letsPlot/commons/intern/json/FluentArray;)Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/Polygon;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.spatial.GeoJson$Parser#parseRing(Lorg/jetbrains/letsPlot/commons/intern/json/FluentArray;)Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/Ring;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.spatial.GeoRectangle#latitudeRangeIsEmpty(Lorg/jetbrains/letsPlot/commons/interval/DoubleSpan;)Z` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.spatial.QuadKeyKt#projectOrigin(Lorg/jetbrains/letsPlot/commons/intern/spatial/QuadKey;Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/Rect;)Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/Vec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.spatial.QuadKeyKt#projectRect(Lorg/jetbrains/letsPlot/commons/intern/spatial/QuadKey;Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/Rect;)Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/Rect;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.spatial.SimpleFeature$Consumer#<init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.spatial.SimpleFeature$GeometryConsumer#access$onLineString$jd(Lorg/jetbrains/letsPlot/commons/intern/spatial/SimpleFeature$GeometryConsumer;Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/LineString;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.spatial.SimpleFeature$GeometryConsumer#access$onMultiLineString$jd(Lorg/jetbrains/letsPlot/commons/intern/spatial/SimpleFeature$GeometryConsumer;Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/MultiLineString;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.spatial.SimpleFeature$GeometryConsumer#access$onMultiPoint$jd(Lorg/jetbrains/letsPlot/commons/intern/spatial/SimpleFeature$GeometryConsumer;Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/MultiPoint;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.spatial.SimpleFeature$GeometryConsumer#access$onMultiPolygon$jd(Lorg/jetbrains/letsPlot/commons/intern/spatial/SimpleFeature$GeometryConsumer;Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/MultiPolygon;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.spatial.SimpleFeature$GeometryConsumer#access$onPoint$jd(Lorg/jetbrains/letsPlot/commons/intern/spatial/SimpleFeature$GeometryConsumer;Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/Vec;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.spatial.SimpleFeature$GeometryConsumer#access$onPolygon$jd(Lorg/jetbrains/letsPlot/commons/intern/spatial/SimpleFeature$GeometryConsumer;Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/Polygon;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.spatial.SimpleFeature$GeometryConsumer#onLineString(Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/LineString;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.spatial.SimpleFeature$GeometryConsumer#onMultiLineString(Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/MultiLineString;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.spatial.SimpleFeature$GeometryConsumer#onMultiPoint(Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/MultiPoint;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.spatial.SimpleFeature$GeometryConsumer#onMultiPolygon(Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/MultiPolygon;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.spatial.SimpleFeature$GeometryConsumer#onPoint(Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/Vec;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.spatial.SimpleFeature$GeometryConsumer#onPolygon(Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/Polygon;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.spatial.projections.Projection#access$getCylindrical$jd(Lorg/jetbrains/letsPlot/commons/intern/spatial/projections/Projection;)Z` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.typedGeometry.Vec#access$getZERO$cp()Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/Vec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.typedGeometry.Vec#hashCode()I` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.typedGeometry.VecKt#minus(Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/Vec;Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/Vec;)Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/Vec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.typedGeometry.VecKt#plus(Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/Vec;Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/Vec;)Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/Vec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.markdown.Lexer#isFinished()Z` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.markdown.Lexer#nextToken()V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.registration.Registration#access$getEMPTY$cp()Lorg/jetbrains/letsPlot/commons/registration/Registration;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.registration.Registration#dispose()V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Bitmap#<init>(II[I)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#<init>(IIIIILkotlin/jvm/internal/DefaultConstructorMarker;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getALICE_BLUE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getANTIQUE_WHITE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getAQUA$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getAQUAMARINE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getAZURE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getBEIGE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getBISQUE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getBLACK$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getBLANCHED_ALMOND$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getBLUE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getBLUE_VIOLET$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getBROWN$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getBURLY_WOOD$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getCADET_BLUE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getCHARTREUSE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getCHOCOLATE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getCORAL$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getCORNFLOWER_BLUE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getCORNSILK$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getCRIMSON$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getCYAN$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getDARK_BLUE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getDARK_CYAN$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getDARK_GOLDENROD$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getDARK_GRAY$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getDARK_GREEN$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getDARK_KHAKI$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getDARK_MAGENTA$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getDARK_OLIVE_GREEN$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getDARK_ORANGE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getDARK_ORCHID$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getDARK_RED$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getDARK_SALMON$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getDARK_SEA_GREEN$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getDARK_SLATE_BLUE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getDARK_SLATE_GRAY$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getDARK_TURQUOISE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getDARK_VIOLET$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getDEEP_PINK$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getDEEP_SKY_BLUE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getDIM_GRAY$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getDODGER_BLUE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getFIREBRICK$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getFLORAL_WHITE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getFOREST_GREEN$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getFUCHSIA$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getGAINSBORO$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getGHOST_WHITE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getGOLD$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getGOLDENROD$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getGRAY$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getGREEN$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getGREEN_YELLOW$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getHONEY_DEW$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getHOT_PINK$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getINDIAN_RED$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getINDIGO$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getIVORY$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getKHAKI$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getLAVENDER$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getLAVENDER_BLUSH$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getLAWN_GREEN$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getLEMON_CHIFFON$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getLIGHT_BLUE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getLIGHT_CORAL$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getLIGHT_CYAN$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getLIGHT_GOLDENROD$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getLIGHT_GOLDENROD_YELLOW$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getLIGHT_GRAY$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getLIGHT_GREEN$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getLIGHT_MAGENTA$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getLIGHT_PINK$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getLIGHT_SALMON$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getLIGHT_SEA_GREEN$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getLIGHT_SKY_BLUE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getLIGHT_SLATE_BLUE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getLIGHT_SLATE_GRAY$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getLIGHT_STEEL_BLUE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getLIGHT_YELLOW$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getLIME$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getLIME_GREEN$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getLINEN$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getMAGENTA$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getMAROON$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getMEDIUM_AQUAMARINE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getMEDIUM_BLUE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getMEDIUM_ORCHID$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getMEDIUM_PURPLE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getMEDIUM_SEA_GREEN$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getMEDIUM_SLATE_BLUE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getMEDIUM_SPRING_GREEN$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getMEDIUM_TURQUOISE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getMEDIUM_VIOLET_RED$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getMIDNIGHT_BLUE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getMINT_CREAM$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getMISTY_ROSE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getMOCCASIN$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getNAVAJO_WHITE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getNAVY$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getOLD_LACE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getOLIVE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getOLIVE_DRAB$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getORANGE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getORANGE_RED$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getORCHID$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getPACIFIC_BLUE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getPALE_GOLDENROD$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getPALE_GREEN$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getPALE_TURQUOISE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getPALE_VIOLET_RED$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getPAPAYA_WHIP$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getPEACH_PUFF$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getPERU$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getPINK$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getPLUM$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getPOWDERBLUE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getPURPLE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getREBECCAPURPLE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getRED$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getROSY_BROWN$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getROYAL_BLUE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getSADDLE_BROWN$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getSALMON$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getSANDY_BROWN$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getSEA_GREEN$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getSEA_SHELL$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getSIENNA$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getSILVER$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getSKY_BLUE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getSLATE_BLUE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getSLATE_GRAY$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getSNOW$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getSPRING_GREEN$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getSTEEL_BLUE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getTAN$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getTEAL$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getTHISTLE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getTOMATO$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getTRANSPARENT$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getTURQUOISE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getVIOLET$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getVIOLET_RED$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getWHEAT$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getWHITE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getWHITE_SMOKE$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getYELLOW$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.Color#access$getYELLOW_GREEN$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.FontFace#access$getBOLD$cp()Lorg/jetbrains/letsPlot/commons/values/FontFace;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.FontFace#access$getBOLD_ITALIC$cp()Lorg/jetbrains/letsPlot/commons/values/FontFace;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.FontFace#access$getITALIC$cp()Lorg/jetbrains/letsPlot/commons/values/FontFace;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.FontFace#access$getNORMAL$cp()Lorg/jetbrains/letsPlot/commons/values/FontFace;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.FontFamily#access$getHELVETICA$cp()Lorg/jetbrains/letsPlot/commons/values/FontFamily;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.values.FontFamily#access$getSERIF$cp()Lorg/jetbrains/letsPlot/commons/values/FontFamily;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.xml.Lexer#nextTokenImpl()Lorg/jetbrains/letsPlot/commons/xml/Token;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.xml.Parser#consumeToken(Lorg/jetbrains/letsPlot/commons/xml/TokenType;Z)Lorg/jetbrains/letsPlot/commons/xml/Token;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.xml.Token#access$getEOF$cp()Lorg/jetbrains/letsPlot/commons/xml/Token;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.xml.Token#access$getEQUALS$cp()Lorg/jetbrains/letsPlot/commons/xml/Token;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.xml.Token#access$getGT$cp()Lorg/jetbrains/letsPlot/commons/xml/Token;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.xml.Token#access$getLT$cp()Lorg/jetbrains/letsPlot/commons/xml/Token;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.xml.Token#access$getLT_SLASH$cp()Lorg/jetbrains/letsPlot/commons/xml/Token;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.xml.Token#access$getSLASH$cp()Lorg/jetbrains/letsPlot/commons/xml/Token;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.xml.Token#access$getSLASH_GT$cp()Lorg/jetbrains/letsPlot/commons/xml/Token;` | 1 |
| `UNSUPPORTED_TYPE:Lio/github/oshai/kotlinlogging/KLogger;` | 1 |
| `UNSUPPORTED_TYPE:Ljava/lang/Void;` | 1 |
| `UNSUPPORTED_TYPE:Ljava/util/Collection;` | 1 |
| `UNSUPPORTED_TYPE:Ljava/util/Iterator;` | 1 |
| `UNSUPPORTED_TYPE:Ljava/util/Set;` | 1 |
| `UNSUPPORTED_TYPE:Lkotlin/jvm/functions/Function0;` | 1 |
| `UNSUPPORTED_TYPE:Lkotlin/ranges/CharRange;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/event/KeyEvent;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/event/KeyModifiers;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/formatting/number/NumberFormat$ExponentNotationType;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/formatting/number/SiPrefix;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/formatting/string/StringFormat$ExponentFormat;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/geometry/DoubleInsets;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/geometry/Vector;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/datetime/Date;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/datetime/DateTime;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/datetime/Month;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/datetime/WeekDay;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/gcommon/collect/Ordering;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/json/FluentValue;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/observable/collections/CollectionAdapter;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/observable/collections/CollectionItemEvent;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/observable/event/Listeners$ListenerOp;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/spatial/GeoBoundingBoxCalculator;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/spatial/LongitudeSegment;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/spatial/projections/AzimuthalBaseProjection;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/LineString;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/MultiLineString;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/MultiPoint;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/MultiPolygon;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/typedGeometry/Polygon;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/interval/IntSpan;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/interval/NumSpan;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/markdown/Parser$Node;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/xml/Lexer;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/xml/Xml$XmlNode;` | 1 |
| `UNSUPPORTED_TYPE:[Ljava/lang/Object;` | 1 |
| `UNSUPPORTED_TYPE:[Lorg/jetbrains/letsPlot/commons/event/KeyStroke;` | 1 |
| `UNSUPPORTED_TYPE:[Lorg/jetbrains/letsPlot/commons/intern/observable/property/WritableProperty;` | 1 |
| `UNSUPPORTED_TYPE:[Lorg/jetbrains/letsPlot/commons/registration/Disposable;` | 1 |

### Hazard flags

| Flag | Accepted methods |
|---|---:|
| `narrow-field` | 13 |
| `narrow-array` | 5 |
| `narrowing` | 5 |
| `shift` | 5 |
| `division` | 2 |

### Callee-closure sizes

The methods a differential unit holds for each accepted method it could build, itself not counted (186 methods; largest 12, mean 0.8).

| Size | 0 | 1 | 2-4 | 5-9 | 10-19 | 20-49 | 50+ |
|---|---:|---:|---:|---:|---:|---:|---:|
| Methods | 142 | 15 | 16 | 11 | 2 | 0 | 0 |

### The three counts

- **(a) `typeSwitch` sites:** 0 `invokedynamic` sites with bootstrap `java/lang/runtime/SwitchBootstraps.typeSwitch` in 484 classes. All bootstraps: `java/lang/invoke/LambdaMetafactory.metafactory` 102.
- **(b) `kotlin/jvm/internal/Intrinsics` call sites:** 1423 in all; per descriptor in `docs/runs/M7-scan/intrinsics-lets-plot-commons.txt`.
- **(c) Refusals of reducible code:** 0 rejected methods whose one reason is an `UNSUPPORTED_INSN` at an instruction no path reaches (dead code); 37 `UNSUPPORTED_INSN:getstatic` refusals at `kotlin/Unit.INSTANCE` in 34 methods.

### Differential

186 accepted methods compared (0 accepted static initializers are not: a class runs one, with no input): 121 pass, 0 mismatch, 0 monitor violation, 0 timeout, 65 failure; 1521 rows, 121 results memoized. JVM 1592 ms, model 471 ms (stored times included).

| Result | Method | Detail | Case |
|---|---|---|---|
| failure | `org.jetbrains.letsPlot.commons.encoding.Png#readInt(Lorg/jetbrains/letsPlot/commons/encoding/Png$InputPngStream;)I` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.encoding.Png$InputPngStream: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.encoding.Png$InputPngStream.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.encoding.Png$ByteBuffer#array()[B` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.encoding.Png$ByteBuffer: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.encoding.Png$ByteBuffer.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.encoding.Png$ByteBuffer#get()B` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.encoding.Png$ByteBuffer: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.encoding.Png$ByteBuffer.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.encoding.Png$ByteBuffer#getInt()I` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.encoding.Png$ByteBuffer: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.encoding.Png$ByteBuffer.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.encoding.Png$ByteBuffer#put(B)V` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.encoding.Png$ByteBuffer: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.encoding.Png$ByteBuffer.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.encoding.Png$ByteBuffer#putInt(I)V` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.encoding.Png$ByteBuffer: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.encoding.Png$ByteBuffer.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.encoding.Png$InputPngStream#getAvailable()I` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.encoding.Png$InputPngStream: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.encoding.Png$InputPngStream.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.encoding.Png$InputPngStream#read()I` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.encoding.Png$InputPngStream: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.encoding.Png$InputPngStream.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.encoding.Png$InputPngStream#read([B)I` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.encoding.Png$InputPngStream: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.encoding.Png$InputPngStream.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.encoding.Png$InputPngStream#read([BII)I` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.encoding.Png$InputPngStream: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.encoding.Png$InputPngStream.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.encoding.Png$InputPngStream#skip(J)J` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.encoding.Png$InputPngStream: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.encoding.Png$InputPngStream.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Rectangle#<init>(Lorg/jetbrains/letsPlot/commons/geometry/Vector;Lorg/jetbrains/letsPlot/commons/geometry/Vector;)V` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Vector: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Vector.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Rectangle#add(Lorg/jetbrains/letsPlot/commons/geometry/Vector;)Lorg/jetbrains/letsPlot/commons/geometry/Rectangle;` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Rectangle: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Rectangle.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Rectangle#center()Lorg/jetbrains/letsPlot/commons/geometry/Vector;` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Rectangle: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Rectangle.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Rectangle#changeDimension(Lorg/jetbrains/letsPlot/commons/geometry/Vector;)Lorg/jetbrains/letsPlot/commons/geometry/Rectangle;` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Rectangle: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Rectangle.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Rectangle#contains(Lorg/jetbrains/letsPlot/commons/geometry/Rectangle;)Z` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Rectangle: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Rectangle.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Rectangle#contains(Lorg/jetbrains/letsPlot/commons/geometry/Vector;)Z` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Rectangle: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Rectangle.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Rectangle#getBottom()I` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Rectangle: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Rectangle.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Rectangle#getDimension()Lorg/jetbrains/letsPlot/commons/geometry/Vector;` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Rectangle: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Rectangle.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Rectangle#getHeight()I` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Rectangle: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Rectangle.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Rectangle#getLeft()I` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Rectangle: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Rectangle.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Rectangle#getOrigin()Lorg/jetbrains/letsPlot/commons/geometry/Vector;` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Rectangle: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Rectangle.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Rectangle#getRight()I` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Rectangle: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Rectangle.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Rectangle#getTop()I` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Rectangle: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Rectangle.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Rectangle#getWidth()I` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Rectangle: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Rectangle.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Rectangle#innerIntersects(Lorg/jetbrains/letsPlot/commons/geometry/Rectangle;)Z` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Rectangle: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Rectangle.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Rectangle#intersects(Lorg/jetbrains/letsPlot/commons/geometry/Rectangle;)Z` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Rectangle: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Rectangle.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Rectangle#isEmpty()Z` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Rectangle: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Rectangle.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Rectangle#sub(Lorg/jetbrains/letsPlot/commons/geometry/Vector;)Lorg/jetbrains/letsPlot/commons/geometry/Rectangle;` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Rectangle: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Rectangle.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Rectangle#union(Lorg/jetbrains/letsPlot/commons/geometry/Rectangle;)Lorg/jetbrains/letsPlot/commons/geometry/Rectangle;` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Rectangle: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Rectangle.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Rectangles#bottomLeft(Lorg/jetbrains/letsPlot/commons/geometry/Rectangle;)Lorg/jetbrains/letsPlot/commons/geometry/Vector;` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Rectangle: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Rectangle.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Rectangles#extendDown(Lorg/jetbrains/letsPlot/commons/geometry/Rectangle;I)Lorg/jetbrains/letsPlot/commons/geometry/Rectangle;` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Rectangle: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Rectangle.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Rectangles#extendLeft(Lorg/jetbrains/letsPlot/commons/geometry/Rectangle;I)Lorg/jetbrains/letsPlot/commons/geometry/Rectangle;` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Rectangle: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Rectangle.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Rectangles#extendRight(Lorg/jetbrains/letsPlot/commons/geometry/Rectangle;I)Lorg/jetbrains/letsPlot/commons/geometry/Rectangle;` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Rectangle: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Rectangle.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Rectangles#extendSides(ILorg/jetbrains/letsPlot/commons/geometry/Rectangle;I)Lorg/jetbrains/letsPlot/commons/geometry/Rectangle;` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Rectangle: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Rectangle.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Rectangles#extendUp(Lorg/jetbrains/letsPlot/commons/geometry/Rectangle;I)Lorg/jetbrains/letsPlot/commons/geometry/Rectangle;` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Rectangle: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Rectangle.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Rectangles#topLeft(Lorg/jetbrains/letsPlot/commons/geometry/Rectangle;)Lorg/jetbrains/letsPlot/commons/geometry/Vector;` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Rectangle: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Rectangle.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Rectangles#topRight(Lorg/jetbrains/letsPlot/commons/geometry/Rectangle;)Lorg/jetbrains/letsPlot/commons/geometry/Vector;` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Rectangle: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Rectangle.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Segment#<init>(Lorg/jetbrains/letsPlot/commons/geometry/Vector;Lorg/jetbrains/letsPlot/commons/geometry/Vector;)V` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Vector: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Vector.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Segment#contains(Lorg/jetbrains/letsPlot/commons/geometry/Vector;)Z` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Segment: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Segment.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Segment#getEnd()Lorg/jetbrains/letsPlot/commons/geometry/Vector;` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Segment: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Segment.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Segment#getStart()Lorg/jetbrains/letsPlot/commons/geometry/Vector;` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Segment: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Segment.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Segment#isDistanceToLineBest(Lorg/jetbrains/letsPlot/commons/geometry/Vector;)Z` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Segment: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Segment.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Vector#abs()Lorg/jetbrains/letsPlot/commons/geometry/Vector;` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Vector: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Vector.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Vector#add(Lorg/jetbrains/letsPlot/commons/geometry/Vector;)Lorg/jetbrains/letsPlot/commons/geometry/Vector;` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Vector: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Vector.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Vector#div(I)Lorg/jetbrains/letsPlot/commons/geometry/Vector;` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Vector: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Vector.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Vector#dotProduct(Lorg/jetbrains/letsPlot/commons/geometry/Vector;)I` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Vector: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Vector.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Vector#getX()I` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Vector: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Vector.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Vector#getY()I` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Vector: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Vector.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Vector#isParallel(Lorg/jetbrains/letsPlot/commons/geometry/Vector;)Z` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Vector: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Vector.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Vector#max(Lorg/jetbrains/letsPlot/commons/geometry/Vector;)Lorg/jetbrains/letsPlot/commons/geometry/Vector;` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Vector: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Vector.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Vector#min(Lorg/jetbrains/letsPlot/commons/geometry/Vector;)Lorg/jetbrains/letsPlot/commons/geometry/Vector;` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Vector: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Vector.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Vector#mul(I)Lorg/jetbrains/letsPlot/commons/geometry/Vector;` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Vector: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Vector.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Vector#negate()Lorg/jetbrains/letsPlot/commons/geometry/Vector;` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Vector: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Vector.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Vector#orthogonal()Lorg/jetbrains/letsPlot/commons/geometry/Vector;` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Vector: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Vector.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.geometry.Vector#sub(Lorg/jetbrains/letsPlot/commons/geometry/Vector;)Lorg/jetbrains/letsPlot/commons/geometry/Vector;` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.geometry.Vector: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.geometry.Vector.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.intern.datetime.Duration#add(Lorg/jetbrains/letsPlot/commons/intern/datetime/Duration;)Lorg/jetbrains/letsPlot/commons/intern/datetime/Duration;` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.intern.datetime.Duration: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.intern.datetime.Duration.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.intern.datetime.Duration#getTotalMillis()J` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.intern.datetime.Duration: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.intern.datetime.Duration.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.intern.datetime.Duration#isPositive()Z` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.intern.datetime.Duration: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.intern.datetime.Duration.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.intern.datetime.Duration#sub(Lorg/jetbrains/letsPlot/commons/intern/datetime/Duration;)Lorg/jetbrains/letsPlot/commons/intern/datetime/Duration;` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.intern.datetime.Duration: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.intern.datetime.Duration.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.intern.json.JsonFormatter$Pretty$PrettyContext#getSplitLines()Z` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.intern.json.JsonFormatter$Pretty$PrettyContext: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.intern.json.JsonFormatter$Pretty$PrettyContext.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.intern.typedGeometry.algorithms.GeometryKt$splitRings$1#<init>()V` | class org.jetbrains.letsPlot.commons.intern.typedGeometry.algorithms.GeometryKt$splitRings$1 failed to load or initialize: java.lang.ExceptionInInitializerError |  |
| failure | `org.jetbrains.letsPlot.commons.values.Bitmap#getHeight()I` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.values.Bitmap: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.values.Bitmap.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.values.Bitmap#getWidth()I` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.values.Bitmap: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.values.Bitmap.<init>() |  |
| failure | `org.jetbrains.letsPlot.commons.values.Bitmap#rgbaBytes()[B` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.commons.values.Bitmap: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.commons.values.Bitmap.<init>() |  |

A case file is the failing input rows in the pin format of `corpora/regression/` (`achates.diff.Pins`), as the differential found them: not reduced. A mismatch or violation is classified, reduced and pinned by M7-T3.

## lets-plot-datamodel

`realworld/jars/datamodel-jvm-4.11.0.jar` (SHA-256 `99fff01c37a50bb2388b0098739f5b22aeeb02ab7f9364021f84d3b12f973b77`), kotlin, 227 classes. Class path: `realworld/jars/datamodel-jvm-4.11.0.jar` `realworld/jars/commons-jvm-4.11.0.jar`. Scan report: `docs/runs/M7-scan/lets-plot-datamodel.md`.

**Scan.** 1397 methods: 53 accepted (3.8%), 1344 rejected, 481 near-misses, 0 failures.

### Packages

| Package | Methods | Accepted | Rejected | Rate | Near-misses | pass | mismatch | violation | timeout | failure |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `org.jetbrains.letsPlot.datamodel.mapping.framework` | 270 | 7 | 263 | 2.6% | 87 | 7 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.datamodel.mapping.framework.composite` | 88 | 2 | 86 | 2.3% | 17 | 2 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.datamodel.mapping.framework.transform` | 68 | 1 | 67 | 1.5% | 17 | 1 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.datamodel.mapping.svg.shared` | 7 | 0 | 7 | 0.0% | 1 | 0 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.datamodel.svg.dom` | 809 | 35 | 774 | 4.3% | 308 | 31 | 0 | 0 | 0 | 4 |
| `org.jetbrains.letsPlot.datamodel.svg.dom.slim` | 57 | 3 | 54 | 5.3% | 18 | 3 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.datamodel.svg.event` | 10 | 0 | 10 | 0.0% | 4 | 0 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.datamodel.svg.style` | 30 | 3 | 27 | 10.0% | 9 | 3 | 0 | 0 | 0 | 0 |
| `org.jetbrains.letsPlot.datamodel.svg.util` | 58 | 2 | 56 | 3.4% | 20 | 2 | 0 | 0 | 0 | 0 |

### Reason codes

Methods with the code, and reasons. `UNSUPPORTED_INSN` and `UNKNOWN_EXTERNAL` keep their details (the most frequent 100 here; the JSON and the scan report hold all of them).

| Code | Methods | Reasons |
|---|---:|---:|
| `UNSUPPORTED_TYPE` | 962 | 1744 |
| `UNKNOWN_EXTERNAL` | 855 | 2761 |
| `UNSUPPORTED_INSN` | 254 | 1219 |
| `UNRESOLVED_DISPATCH` | 148 | 294 |
| `FLOAT` | 100 | 514 |
| `NULL_ELEMENTS` | 29 | 35 |
| `INVOKEDYNAMIC` | 24 | 24 |
| `IDENTITY` | 8 | 11 |
| `CLINIT_SIDE_EFFECT` | 2 | 2 |
| `EXCEPTION_HANDLER` | 1 | 1 |

`UNKNOWN_EXTERNAL` by detail:

| Detail | Methods | Reasons |
|---|---:|---:|
| `java.util.Iterator#next()Ljava/lang/Object;` | 43 | 52 |
| `java.lang.StringBuilder#toString()Ljava/lang/String;` | 42 | 55 |
| `java.lang.StringBuilder#<init>()V` | 41 | 57 |
| `java.util.Iterator#hasNext()Z` | 41 | 50 |
| `java.lang.StringBuilder#append(Ljava/lang/String;)Ljava/lang/StringBuilder;` | 39 | 129 |
| `org.jetbrains.letsPlot.commons.geometry.DoubleVector#getX()D` | 26 | 55 |
| `org.jetbrains.letsPlot.commons.geometry.DoubleVector#getY()D` | 25 | 53 |
| `java.util.List#add(Ljava/lang/Object;)Z` | 25 | 28 |
| `java.lang.StringBuilder#append(C)Ljava/lang/StringBuilder;` | 23 | 66 |
| `kotlin.jvm.functions.Function1#invoke(Ljava/lang/Object;)Ljava/lang/Object;` | 22 | 23 |
| `java.lang.Double#valueOf(D)Ljava/lang/Double;` | 21 | 85 |
| `org.jetbrains.letsPlot.datamodel.svg.dom.SvgAttributeSpec$Companion#createSpec(Ljava/lang/String;)Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 19 | 69 |
| `java.lang.StringBuilder#append(Ljava/lang/Object;)Ljava/lang/StringBuilder;` | 18 | 23 |
| `org.jetbrains.letsPlot.datamodel.svg.dom.SvgNode#children()Lorg/jetbrains/letsPlot/commons/intern/observable/collections/list/ObservableList;` | 17 | 18 |
| `java.util.List#get(I)Ljava/lang/Object;` | 16 | 60 |
| `java.lang.Number#doubleValue()D` | 16 | 54 |
| `java.util.List#iterator()Ljava/util/Iterator;` | 16 | 19 |
| `java.lang.Iterable#iterator()Ljava/util/Iterator;` | 15 | 18 |
| `org.jetbrains.letsPlot.commons.registration.Registration#remove()V` | 14 | 14 |
| `java.util.List#size()I` | 13 | 26 |
| `org.jetbrains.letsPlot.datamodel.svg.dom.SvgElement#setAttribute(Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;Ljava/lang/Object;)V` | 12 | 29 |
| `java.util.Set#iterator()Ljava/util/Iterator;` | 12 | 12 |
| `kotlin.jvm.internal.Intrinsics#areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z` | 11 | 16 |
| `java.lang.Boolean#booleanValue()Z` | 11 | 15 |
| `java.util.ArrayList#add(Ljava/lang/Object;)Z` | 10 | 19 |
| `java.lang.Enum#<init>(Ljava/lang/String;I)V` | 10 | 10 |
| `java.lang.Enum#valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;` | 10 | 10 |
| `java.lang.Object#clone()Ljava/lang/Object;` | 10 | 10 |
| `kotlin.enums.EnumEntriesKt#enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;` | 10 | 10 |
| `org.jetbrains.letsPlot.datamodel.svg.dom.SvgGraphicsElement#<init>()V` | 10 | 10 |
| `org.jetbrains.letsPlot.datamodel.svg.dom.SvgTransformBuilder#<init>()V` | 10 | 10 |
| `org.jetbrains.letsPlot.datamodel.svg.dom.SvgTransformBuilder#build()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgTransform;` | 10 | 10 |
| `org.jetbrains.letsPlot.datamodel.svg.dom.SvgTransformable$Companion#getTRANSFORM()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 10 | 10 |
| `java.util.List#remove(I)Ljava/lang/Object;` | 9 | 12 |
| `java.util.Map#put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;` | 9 | 11 |
| `java.util.ArrayList#<init>()V` | 9 | 10 |
| `org.jetbrains.letsPlot.datamodel.mapping.framework.Mapper#getTarget()Ljava/lang/Object;` | 9 | 10 |
| `java.util.Map#containsKey(Ljava/lang/Object;)Z` | 9 | 9 |
| `org.jetbrains.letsPlot.datamodel.svg.dom.SvgPathDataBuilder#addAction(Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgPathData$Action;Z[D)V` | 9 | 9 |
| `org.jetbrains.letsPlot.datamodel.svg.dom.SvgTransformBuilder#addTransformation(Ljava/lang/String;[D)Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgTransformBuilder;` | 9 | 9 |
| `org.jetbrains.letsPlot.datamodel.svg.dom.slim.ElementJava#setAttribute$datamodel(ILjava/lang/Object;)V` | 8 | 10 |
| `java.util.Map#get(Ljava/lang/Object;)Ljava/lang/Object;` | 8 | 8 |
| `org.jetbrains.letsPlot.commons.intern.observable.event.Listeners#fire(Lorg/jetbrains/letsPlot/commons/intern/observable/event/ListenerCaller;)V` | 8 | 8 |
| `org.jetbrains.letsPlot.datamodel.svg.dom.SvgElement#id()Lorg/jetbrains/letsPlot/commons/intern/observable/property/Property;` | 8 | 8 |
| `java.util.List#add(ILjava/lang/Object;)V` | 7 | 9 |
| `java.lang.Object#getClass()Ljava/lang/Class;` | 7 | 8 |
| `java.util.ArrayList#<init>(I)V` | 7 | 8 |
| `java.lang.Object#toString()Ljava/lang/String;` | 7 | 7 |
| `java.util.List#clear()V` | 7 | 7 |
| `kotlin.jvm.internal.Reflection#getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;` | 7 | 7 |
| `org.jetbrains.letsPlot.datamodel.mapping.framework.composite.Composites#iterate$datamodel(Ljava/lang/Object;Lkotlin/jvm/functions/Function1;)Ljava/lang/Iterable;` | 7 | 7 |
| `org.jetbrains.letsPlot.datamodel.mapping.framework.composite.CompositesWithBounds#isAbove(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/HasBounds;Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/HasBounds;)Z` | 6 | 7 |
| `java.util.List#indexOf(Ljava/lang/Object;)I` | 6 | 6 |
| `kotlin.reflect.KClass#getSimpleName()Ljava/lang/String;` | 6 | 6 |
| `java.util.Collection#size()I` | 5 | 10 |
| `java.lang.String#valueOf(D)Ljava/lang/String;` | 5 | 9 |
| `org.jetbrains.letsPlot.datamodel.mapping.framework.Mapper#access$getMyParts$p(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/Mapper;)[Ljava/lang/Object;` | 5 | 8 |
| `java.lang.Integer#valueOf(I)Ljava/lang/Integer;` | 5 | 7 |
| `org.jetbrains.letsPlot.datamodel.svg.dom.SvgAttributeSpec#getName()Ljava/lang/String;` | 5 | 7 |
| `org.jetbrains.letsPlot.datamodel.mapping.framework.composite.CompositesWithBounds#isBelow(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/HasBounds;Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/HasBounds;)Z` | 5 | 6 |
| `java.util.HashMap#<init>()V` | 5 | 5 |
| `org.jetbrains.letsPlot.commons.intern.observable.collections.CollectionItemEvent#getNewItem()Ljava/lang/Object;` | 5 | 5 |
| `org.jetbrains.letsPlot.commons.intern.observable.collections.list.ObservableArrayList#<init>()V` | 5 | 5 |
| `org.jetbrains.letsPlot.commons.intern.observable.event.Listeners#add(Ljava/lang/Object;)Lorg/jetbrains/letsPlot/commons/registration/Registration;` | 5 | 5 |
| `org.jetbrains.letsPlot.datamodel.mapping.framework.BaseCollectionRoleSynchronizer#getModifiableMappers()Ljava/util/List;` | 5 | 5 |
| `org.jetbrains.letsPlot.datamodel.mapping.framework.Mapper#getSource()Ljava/lang/Object;` | 5 | 5 |
| `org.jetbrains.letsPlot.datamodel.svg.dom.SvgElement#getAttribute(Ljava/lang/String;)Lorg/jetbrains/letsPlot/commons/intern/observable/property/Property;` | 5 | 5 |
| `org.jetbrains.letsPlot.datamodel.svg.dom.SvgElement#getAttributeKeys()Ljava/util/Set;` | 5 | 5 |
| `org.jetbrains.letsPlot.datamodel.svg.dom.SvgNode#attach$datamodel(Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgNodeContainer;)V` | 5 | 5 |
| `org.jetbrains.letsPlot.datamodel.svg.dom.SvgShape$Companion#getFILL()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 5 | 5 |
| `org.jetbrains.letsPlot.datamodel.svg.dom.SvgShape$Companion#getFILL_OPACITY()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 5 | 5 |
| `org.jetbrains.letsPlot.datamodel.svg.dom.SvgShape$Companion#getSTROKE()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 5 | 5 |
| `org.jetbrains.letsPlot.datamodel.svg.dom.SvgShape$Companion#getSTROKE_DASHARRAY()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 5 | 5 |
| `org.jetbrains.letsPlot.datamodel.svg.dom.SvgShape$Companion#getSTROKE_DASHOFFSET()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 5 | 5 |
| `org.jetbrains.letsPlot.datamodel.svg.dom.SvgShape$Companion#getSTROKE_OPACITY()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 5 | 5 |
| `org.jetbrains.letsPlot.datamodel.svg.dom.SvgShape$Companion#getSTROKE_WIDTH()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 5 | 5 |
| `org.jetbrains.letsPlot.datamodel.svg.dom.SvgStylableElement#classAttribute()Lorg/jetbrains/letsPlot/commons/intern/observable/property/Property;` | 5 | 5 |
| `org.jetbrains.letsPlot.datamodel.svg.util.ListMap#access$getMyData$p(Lorg/jetbrains/letsPlot/datamodel/svg/util/ListMap;)[Ljava/lang/Object;` | 5 | 5 |
| `org.jetbrains.letsPlot.datamodel.svg.util.ListMap#size()I` | 5 | 5 |
| `org.jetbrains.letsPlot.datamodel.svg.dom.slim.SlimBase#setAttribute$datamodel(ID)V` | 4 | 12 |
| `java.lang.StringBuilder#append(D)Ljava/lang/StringBuilder;` | 4 | 7 |
| `org.jetbrains.letsPlot.commons.intern.observable.property.ValueProperty#get()Ljava/lang/Object;` | 4 | 6 |
| `org.jetbrains.letsPlot.datamodel.mapping.framework.composite.Composites#nextFocusable(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/NavComposite;)Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/NavComposite;` | 4 | 6 |
| `org.jetbrains.letsPlot.datamodel.mapping.framework.composite.Composites#prevFocusable(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/NavComposite;)Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/NavComposite;` | 4 | 6 |
| `java.util.ArrayList#<init>(Ljava/util/Collection;)V` | 4 | 5 |
| `java.util.List#isEmpty()Z` | 4 | 5 |
| `org.jetbrains.letsPlot.datamodel.mapping.framework.composite.Composites#isDescendant(Ljava/lang/Object;Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/HasParent;)Z` | 4 | 5 |
| `org.jetbrains.letsPlot.datamodel.svg.dom.SvgStylableElement#validateClassName(Ljava/lang/String;)V` | 4 | 5 |
| `java.util.AbstractCollection#isEmpty()Z` | 4 | 4 |
| `java.util.Map#keySet()Ljava/util/Set;` | 4 | 4 |
| `java.util.Map#remove(Ljava/lang/Object;)Ljava/lang/Object;` | 4 | 4 |
| `java.util.Set#add(Ljava/lang/Object;)Z` | 4 | 4 |
| `kotlin.Pair#component1()Ljava/lang/Object;` | 4 | 4 |
| `kotlin.Pair#component2()Ljava/lang/Object;` | 4 | 4 |
| `kotlin.collections.SetsKt#emptySet()Ljava/util/Set;` | 4 | 4 |
| `kotlin.text.StringsKt#split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;` | 4 | 4 |
| `org.jetbrains.letsPlot.datamodel.mapping.framework.BaseRoleSynchronizer#addMapperFactory(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/MapperFactory;)V` | 4 | 4 |
| `org.jetbrains.letsPlot.datamodel.mapping.framework.BaseRoleSynchronizer#createMapper(Ljava/lang/Object;)Lorg/jetbrains/letsPlot/datamodel/mapping/framework/Mapper;` | 4 | 4 |
| `org.jetbrains.letsPlot.datamodel.mapping.framework.BaseRoleSynchronizer#processMapper(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/Mapper;)V` | 4 | 4 |
| `org.jetbrains.letsPlot.datamodel.mapping.framework.Mapper#access$addChild(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/Mapper;Lorg/jetbrains/letsPlot/datamodel/mapping/framework/Mapper;)V` | 4 | 4 |

696 more details, each in at most 4 methods, are in the JSON and the scan report.

`UNSUPPORTED_INSN` by detail:

| Detail | Methods | Reasons |
|---|---:|---:|
| `ldc` | 118 | 598 |
| `new` | 74 | 100 |
| `putstatic` | 57 | 347 |
| `checkcast` | 36 | 68 |
| `instanceof` | 28 | 41 |
| `aload` | 17 | 47 |
| `getstatic` | 17 | 17 |
| `astore` | 1 | 1 |

### Near-misses

Rejected methods whose reasons are one code and one detail, grouped by it (`docs/scan.md` section 3), largest first.

| Reason | Methods |
|---|---:|
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 109 |
| `UNRESOLVED_DISPATCH` | 42 |
| `UNSUPPORTED_TYPE:Ljava/lang/String;` | 38 |
| `UNSUPPORTED_TYPE:Lkotlin/jvm/internal/DefaultConstructorMarker;` | 26 |
| `UNSUPPORTED_TYPE:Ljava/lang/Object;` | 21 |
| `UNSUPPORTED_INSN:putstatic` | 10 |
| `UNSUPPORTED_TYPE:Lkotlin/enums/EnumEntries;` | 10 |
| `UNSUPPORTED_TYPE:Ljava/util/List;` | 7 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/datamodel/mapping/framework/Mapper;` | 6 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.util.ListMap#size()I` | 5 |
| `UNSUPPORTED_TYPE:[Ljava/lang/Object;` | 5 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.observable.event.Listeners#add(Ljava/lang/Object;)Lorg/jetbrains/letsPlot/commons/registration/Registration;` | 4 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.registration.Registration#remove()V` | 4 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/datamodel/mapping/framework/Mapper$PartsIterator;` | 4 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgNode;` | 4 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.observable.event.Listeners#fire(Lorg/jetbrains/letsPlot/commons/intern/observable/event/ListenerCaller;)V` | 3 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.Mapper#getParent()Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/HasParent;` | 3 |
| `UNSUPPORTED_TYPE:Ljava/util/Map;` | 3 |
| `UNSUPPORTED_TYPE:Lkotlin/jvm/functions/Function1;` | 3 |
| `UNKNOWN_EXTERNAL:java.util.AbstractCollection#contains(Ljava/lang/Object;)Z` | 2 |
| `UNKNOWN_EXTERNAL:java.util.AbstractCollection#remove(Ljava/lang/Object;)Z` | 2 |
| `UNKNOWN_EXTERNAL:java.util.AbstractList#indexOf(Ljava/lang/Object;)I` | 2 |
| `UNKNOWN_EXTERNAL:java.util.AbstractList#lastIndexOf(Ljava/lang/Object;)I` | 2 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.observable.collections.list.ObservableArrayList#<init>()V` | 2 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.observable.property.ValueProperty#<init>(Ljava/lang/Object;)V` | 2 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.Mapper#detach()V` | 2 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgElement#<init>()V` | 2 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgNode#<init>()V` | 2 |
| `UNSUPPORTED_TYPE:Ljava/lang/Iterable;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/values/Color;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/datamodel/mapping/framework/BaseCollectionRoleSynchronizer;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/datamodel/mapping/framework/DifferenceBuilder$DifferenceItem;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/datamodel/mapping/framework/transform/TerminalTransformation;` | 2 |
| `CLINIT_SIDE_EFFECT` | 1 |
| `IDENTITY` | 1 |
| `UNKNOWN_EXTERNAL:java.lang.Character#toUpperCase(C)C` | 1 |
| `UNKNOWN_EXTERNAL:java.lang.Integer#hashCode(I)I` | 1 |
| `UNKNOWN_EXTERNAL:java.util.List#remove(I)Ljava/lang/Object;` | 1 |
| `UNKNOWN_EXTERNAL:kotlin.collections.AbstractCollection#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:kotlin.collections.AbstractCollection#contains(Ljava/lang/Object;)Z` | 1 |
| `UNKNOWN_EXTERNAL:kotlin.collections.AbstractMutableSet#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:kotlin.collections.AbstractSet#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.observable.children.ChildList#<init>(Ljava/lang/Object;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.observable.children.SimpleComposite#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.observable.collections.list.AbstractObservableList#checkAdd(ILjava/lang/Object;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.observable.collections.set.AbstractObservableSet#checkAdd(Ljava/lang/Object;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.observable.collections.set.AbstractObservableSet#remove(Ljava/lang/Object;)Z` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.observable.collections.set.ObservableHashSet#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.commons.intern.observable.collections.set.ObservableHashSet#contains(Ljava/lang/Object;)Z` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.ByTargetIndex#access$getKEY$cp()Lorg/jetbrains/letsPlot/datamodel/mapping/framework/MappingContextProperty;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.ByTargetIndex#access$putMapper(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/ByTargetIndex;Lorg/jetbrains/letsPlot/datamodel/mapping/framework/Mapper;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.ByTargetIndex#putMapper(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/Mapper;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.ByTargetIndex$1#onMapperRegistered(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/Mapper;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.ByTargetIndex$1#onMapperUnregistered(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/Mapper;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.Mapper#access$addPart(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/Mapper;Ljava/lang/Object;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.Mapper#addChild(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/Mapper;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.Mapper#attach(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/MappingContext;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.Mapper#attachRoot$default(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/Mapper;Lorg/jetbrains/letsPlot/datamodel/mapping/framework/MappingContext;ILjava/lang/Object;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.Mapper#checkCanRemove(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/Mapper;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.Mapper#detachRoot()V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.Mapper#removeChild(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/Mapper;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.Mapper$ChildList#<init>(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/Mapper;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.Mapper$ChildList#removeAt(I)Lorg/jetbrains/letsPlot/datamodel/mapping/framework/Mapper;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.Mapper$ChildProperty#<init>(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/Mapper;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.Mapper$ChildSet#<init>(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/Mapper;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.SimpleRoleSynchronizer#refresh()V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.SingleChildRoleSynchronizer#<init>(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/Mapper;Lorg/jetbrains/letsPlot/commons/intern/observable/property/ReadableProperty;Lorg/jetbrains/letsPlot/commons/intern/observable/property/WritableProperty;Lorg/jetbrains/letsPlot/datamodel/mapping/framework/MapperFactory;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.SingleChildRoleSynchronizer#access$sync(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/SingleChildRoleSynchronizer;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.SingleChildRoleSynchronizer#sync()V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.composite.Composites#firstFocusable(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/Composite;Z)Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/Composite;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.composite.Composites#focusableParent(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/HasParent;Z)Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/HasParent;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.composite.Composites#lastFocusable(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/Composite;Z)Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/Composite;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.composite.Composites#nextLeaf(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/NavComposite;Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/NavComposite;)Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/NavComposite;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.composite.Composites#prevLeaf(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/NavComposite;Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/NavComposite;)Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/NavComposite;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.composite.CompositesWithBounds#isAbove(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/HasBounds;Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/HasBounds;)Z` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.composite.CompositesWithBounds$NextLowerFocusable#apply(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/NavComposite;)Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/NavComposite;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.composite.CompositesWithBounds$NextLowerFocusable#firstFocusableBelow(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/NavComposite;)Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/NavComposite;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.composite.CompositesWithBounds$NextUpperFocusable#apply(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/NavComposite;)Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/NavComposite;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.composite.CompositesWithBounds$NextUpperFocusable#firstFocusableAbove(Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/NavComposite;)Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/NavComposite;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.mapping.framework.transform.TerminalTransformation#dispose()V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgAElement#access$getHREF$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgAElement#access$getTARGET$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgAElement#access$getXLINK_HREF$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgCircleElement#access$getCX$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgCircleElement#access$getCY$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgCircleElement#access$getR$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgElement#access$getID$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgElement#addListener(Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgElementListener;)Lorg/jetbrains/letsPlot/commons/registration/Registration;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgElement#onAttributeChanged(Lorg/jetbrains/letsPlot/datamodel/svg/event/SvgAttributeEvent;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgElement$addEventHandler$1#handle(Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgNode;Lorg/jetbrains/letsPlot/commons/event/Event;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgElement$getAttribute$1$addHandler$1#onAttrSet(Lorg/jetbrains/letsPlot/datamodel/svg/event/SvgAttributeEvent;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgEllipseElement#access$getCX$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgEllipseElement#access$getCY$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgEllipseElement#access$getRX$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgEllipseElement#access$getRY$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgEventPeer#addEventHandler(Lorg/jetbrains/letsPlot/datamodel/svg/event/SvgEventSpec;Lorg/jetbrains/letsPlot/datamodel/svg/event/SvgEventHandler;)Lorg/jetbrains/letsPlot/commons/registration/Registration;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgGraphicsElement#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgGraphicsElement#access$getCLIP_BOUNDS_JFX$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgGraphicsElement#access$getCLIP_CIRCLE_JFX$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgGraphicsElement#access$getCLIP_PATH$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgGraphicsElement#access$getOPACITY$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgGraphicsElement#access$getPOINTER_EVENTS$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgGraphicsElement#access$getVISIBILITY$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgImageElement#access$getHEIGHT$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgImageElement#access$getHREF$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgImageElement#access$getIMAGE_RENDERING$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgImageElement#access$getPRESERVE_ASPECT_RATIO$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgImageElement#access$getWIDTH$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgImageElement#access$getX$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgImageElement#access$getY$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgImageElement#href()Lorg/jetbrains/letsPlot/commons/intern/observable/property/Property;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgLineElement#access$getX1$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgLineElement#access$getX2$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgLineElement#access$getY1$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgLineElement#access$getY2$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgNode$SvgChildList#<init>(Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgNode;Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgNode;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgNode$SvgChildList#removeAt(I)Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgNode;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgNodeContainerAdapter#onAttributeSet(Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgElement;Lorg/jetbrains/letsPlot/datamodel/svg/event/SvgAttributeEvent;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgNodeContainerAdapter#onNodeAttached(Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgNode;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgNodeContainerAdapter#onNodeDetached(Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgNode;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgPathData#access$getEMPTY$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgPathData;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgPathDataBuilder#<init>(Z)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgPathDataBuilder#<init>(ZILkotlin/jvm/internal/DefaultConstructorMarker;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgPathElement#access$getD$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgPathElement#access$getFILL_RULE$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgPathElement#access$getSTROKE_MITER_LIMIT$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgRectElement#access$getHEIGHT$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgRectElement#access$getWIDTH$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgRectElement#access$getX$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgRectElement#access$getY$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgStylableElement#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgStylableElement#access$getCLASS$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgSvgElement#access$getDISPLAY$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgSvgElement#access$getHEIGHT$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgSvgElement#access$getVIEW_BOX$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgSvgElement#access$getWIDTH$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgSvgElement#access$getX$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgSvgElement#access$getY$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgTSpanElement#access$getBASELINE_SHIFT$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgTextElement#access$getX$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgTextElement#access$getY$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgAttributeSpec;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgTextNode$Companion$NO_CHILDREN_LIST$1#removeAt(I)Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgNode;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgTransform#access$getEMPTY$cp()Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgTransform;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.SvgUtils#getRoot$findRoot(Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgNode;)Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgNode;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.slim.DummySvgNode#<init>()V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.slim.GroupJava#<init>(I)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.slim.GroupJava$MyDummySvgNode#<init>(Lorg/jetbrains/letsPlot/datamodel/svg/dom/slim/GroupJava;)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.dom.slim.SlimBase#access$getATTR_COUNT$cp()I` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.style.StyleSheet#access$getUNDEFINED_FONT_FACE$cp()Lorg/jetbrains/letsPlot/commons/values/FontFace;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.style.TextStyle#access$getNONE_COLOR$cp()Lorg/jetbrains/letsPlot/commons/values/Color;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.util.ListMap#access$getMyData$p(Lorg/jetbrains/letsPlot/datamodel/svg/util/ListMap;)[Ljava/lang/Object;` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.util.ListMap#access$removeAt(Lorg/jetbrains/letsPlot/datamodel/svg/util/ListMap;I)V` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.util.ListMap#containsKey(Ljava/lang/Object;)Z` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.util.ListMap#isEmpty()Z` | 1 |
| `UNKNOWN_EXTERNAL:org.jetbrains.letsPlot.datamodel.svg.util.ListMap#removeAt(I)V` | 1 |
| `UNSUPPORTED_TYPE:Ljava/lang/Double;` | 1 |
| `UNSUPPORTED_TYPE:Ljava/util/HashMap;` | 1 |
| `UNSUPPORTED_TYPE:Ljava/util/Iterator;` | 1 |
| `UNSUPPORTED_TYPE:Ljava/util/Set;` | 1 |
| `UNSUPPORTED_TYPE:Lkotlin/jvm/functions/Function2;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/intern/observable/collections/list/ObservableArrayList;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/commons/values/FontFace;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/datamodel/mapping/framework/BaseRoleSynchronizer;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/datamodel/mapping/framework/MappingContextProperty;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/datamodel/mapping/framework/RegistrationSynchronizer;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/datamodel/mapping/framework/Synchronizer;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/datamodel/mapping/framework/SynchronizerContext;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/datamodel/mapping/framework/composite/Composites$iterateFrom$1$iterator$1;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/datamodel/mapping/framework/transform/BaseTransformer;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgColor;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgColors;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgEventPeer;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgPathData$Action;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgPathData;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgTransform;` | 1 |
| `UNSUPPORTED_TYPE:Lorg/jetbrains/letsPlot/datamodel/svg/style/TextStyle;` | 1 |
| `UNSUPPORTED_TYPE:[Ljava/lang/String;` | 1 |
| `UNSUPPORTED_TYPE:[Lorg/jetbrains/letsPlot/commons/registration/Disposable;` | 1 |
| `UNSUPPORTED_TYPE:[Lorg/jetbrains/letsPlot/datamodel/mapping/framework/Synchronizer;` | 1 |

### Hazard flags

| Flag | Accepted methods |
|---|---:|
| `shift` | 1 |

### Callee-closure sizes

The methods a differential unit holds for each accepted method it could build, itself not counted (53 methods; largest 1, mean 0.0).

| Size | 0 | 1 | 2-4 | 5-9 | 10-19 | 20-49 | 50+ |
|---|---:|---:|---:|---:|---:|---:|---:|
| Methods | 52 | 1 | 0 | 0 | 0 | 0 | 0 |

### The three counts

- **(a) `typeSwitch` sites:** 0 `invokedynamic` sites with bootstrap `java/lang/runtime/SwitchBootstraps.typeSwitch` in 227 classes. All bootstraps: `java/lang/invoke/LambdaMetafactory.metafactory` 24.
- **(b) `kotlin/jvm/internal/Intrinsics` call sites:** 616 in all; per descriptor in `docs/runs/M7-scan/intrinsics-lets-plot-datamodel.txt`.
- **(c) Refusals of reducible code:** 0 rejected methods whose one reason is an `UNSUPPORTED_INSN` at an instruction no path reaches (dead code); 14 `UNSUPPORTED_INSN:getstatic` refusals at `kotlin/Unit.INSTANCE` in 14 methods.

### Differential

53 accepted methods compared (0 accepted static initializers are not: a class runs one, with no input): 49 pass, 0 mismatch, 0 monitor violation, 0 timeout, 4 failure; 753 rows, 49 results memoized. JVM 479 ms, model 109 ms (stored times included).

| Result | Method | Detail | Case |
|---|---|---|---|
| failure | `org.jetbrains.letsPlot.datamodel.svg.dom.SvgColors$Companion$SvgColorRgb#component1()I` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.datamodel.svg.dom.SvgColors$Companion$SvgColorRgb: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.datamodel.svg.dom.SvgColors$Companion$SvgColorRgb.<init>() |  |
| failure | `org.jetbrains.letsPlot.datamodel.svg.dom.SvgColors$Companion$SvgColorRgb#component2()I` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.datamodel.svg.dom.SvgColors$Companion$SvgColorRgb: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.datamodel.svg.dom.SvgColors$Companion$SvgColorRgb.<init>() |  |
| failure | `org.jetbrains.letsPlot.datamodel.svg.dom.SvgColors$Companion$SvgColorRgb#component3()I` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.datamodel.svg.dom.SvgColors$Companion$SvgColorRgb: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.datamodel.svg.dom.SvgColors$Companion$SvgColorRgb.<init>() |  |
| failure | `org.jetbrains.letsPlot.datamodel.svg.dom.SvgColors$Companion$SvgColorRgb#copy(III)Lorg/jetbrains/letsPlot/datamodel/svg/dom/SvgColors$Companion$SvgColorRgb;` | achates.jvmrun.JvmRunException: object input org.jetbrains.letsPlot.datamodel.svg.dom.SvgColors$Companion$SvgColorRgb: java.lang.NoSuchMethodException: org.jetbrains.letsPlot.datamodel.svg.dom.SvgColors$Companion$SvgColorRgb.<init>() |  |

A case file is the failing input rows in the pin format of `corpora/regression/` (`achates.diff.Pins`), as the differential found them: not reduced. A mismatch or violation is classified, reduced and pinned by M7-T3.

## Times

Wall milliseconds of this run (a memoized result costs no differential time here; its stored JVM and model times are in the totals above).

| Library | Scan | Counts | Units (lift, check, emit) | Lean builds | Differential |
|---|---:|---:|---:|---:|---:|
| commons-codec | 247 | 45 | 521 | 8422 | 26447 |
| commons-lang3 | 138 | 44 | 44 | 1333 | 19011 |
| joda-time | 76 | 20 | 12 | 0 | 113 |
| commons-numbers-core | 11 | 3 | 2 | 0 | 32 |
| commons-numbers-fraction | 13 | 2 | 1 | 0 | 31 |
| lets-plot-commons | 68 | 81 | 43 | 1457 | 1867 |
| lets-plot-datamodel | 74 | 31 | 28 | 0 | 172 |
