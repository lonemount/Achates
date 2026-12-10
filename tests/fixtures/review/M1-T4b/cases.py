#!/usr/bin/env python3
# Reviewer fixture (M1-T4b): writes cases.tsv, the hand-picked cases for Diff.java and Diff.lean.
# The file is committed; run this to regenerate it after editing the lists below.
V = '{"v":"achates-value/0.1"'
cases = []
def c(dir, sig, post, line): cases.append((dir, sig, post, line))
def i(sig, args): c("in", sig, "", V + ',"args":' + args + '}')
def o(sig, post, rest): c("out", sig, post, V + ',' + rest + '}')
# ---- 1. a value read as another value: numbers and decimal strings
for n in ["0","1","-1","2147483647","2147483648","-2147483648","-2147483649","4294967295","4294967296","-4294967296",
          "9223372036854775807","9223372036854775808","-9223372036854775808","-9223372036854775809",
          "18446744073709551615","18446744073709551616","99999999999999999999","-99999999999999999999",
          "100000000000000000000","-100000000000000000000","1"+"0"*30,"-0","0.0","-0.0","1.0","1e0","1E0","1e+0","1e-0",
          "0e0","1.5e3","1e400","00","01","-01","007","1_000","0x10","+1","-","--1","1-","1.","1e","1e+",".5","-.5",
          "1 ","1\t"," 1","Infinity","-Infinity","NaN","null","true","false","\"1\"","[1]","{}","1,","01.0"]:
    i("(I)I", "[" + n + "]")
    o("()I", "", '"ok":' + n + ',"post":[]')
for s in ["0","1","-1","2147483647","2147483648","-2147483648","-2147483649","9007199254740991","9007199254740992",
          "9007199254740993","-9007199254740993","9223372036854775807","9223372036854775808","-9223372036854775808",
          "-9223372036854775809","18446744073709551615","18446744073709551616","99999999999999999999","-99999999999999999999",
          "-09223372036854775808","09223372036854775807","00000000000000000001","0000000000000000000000000",
          "1"+"0"*40,"-0","0.0","1.0","1e3","00","01","-01","1_000","0x10","+1","+0","-","--1","1-",""," ","1 "," 1",
          "1\\t","\\t1","\\n1","1\\u0000","\\u00301","\\u0031","\\u0031\\u0032","1\\/","\\/","١","１","1١","1e","١٢",
          "٠","-١","9223372036854775807 ","-9223372036854775808\\u0000"]:
    i("(J)J", '["' + s + '"]')
    o("()J", "", '"ok":"' + s + '","post":[]')
for b in ["true","false","True","TRUE","tru","truee","1","0","\"true\"","null","[true]","t","f","false0"]:
    i("(Z)Z", "[" + b + "]")
    o("()Z", "", '"ok":' + b + ',"post":[]')
# a long as a JSON number, an int as a string, mixed
i("(J)J", "[5]"); i("(J)J", "[9223372036854775807]"); i("(I)I", '["5"]'); i("(IJ)J", '["5",5]'); i("(IJ)J", '[5,"5"]')
i("(JI)J", '["5",5]'); i("(ZIJ)V", '[true,1,"1"]'); i("(ZIJ)V", '[1,1,"1"]'); i("(ZIJ)V", '[true,"1",1]')
# ---- 2. lines that are not lines of the format
for l in ["", " ", "\t", "\r", "{}", "[]", "null", "5", '"x"', "{", "}", "{{}}", "[{}]", "{}{}", "{} {}", "{}x",
          V + ',"args":[1]}', V + ',"args":[1]} ', V + ',"args":[1]}\r', V + ',"args":[1]}}', V + ',"args":[1]}]',
          V + ',"args":[1]},', V + ',"args":[1]', V + ',"args":[1', V + ',"args":[', V + ',"args":', V + ',"args"',
          V + ',"args', V + ',', V, '{"v":"achates-value/0.1', '{"v":"achates-value/0.1"', '{"v":', '{"v"', '{"',
          V + ',"args":[1],}', V + ',,"args":[1]}', V + ' "args":[1]}', V + ':"args":[1]}', V + ',"args":[1 2]}',
          V + ',"args":[1,,2]}', V + ',"args":[,1]}', V + ',"args"[1]}', V + ',"args"::[1]}', V + ',args:[1]}',
          V + ",'args':[1]}", '{v:"achates-value/0.1","args":[1]}', "{'v':'achates-value/0.1','args':[1]}",
          V + ',"args":[1]}/**/', '/**/' + V + ',"args":[1]}', V + ',"args":[1]}//', V + ',"args":[1]}\n',
          '\n' + V + ',"args":[1]}', V + ',"args":[1]}\u000b', V + ',"args":[1]}\u000c', V + ',"args":[1]}\u0085',
          V + ',"args":[1]}\u00a0', V + ',"args":[1]}\u2028', V + ',"args":[1]}\ufeff', '\ufeff' + V + ',"args":[1]}',
          V + ',"args":[1]}\u0000', V + ',"args":[\u00a01]}', V + ',"args":[1\u00a0]}', V + ',"args":[\u000b1]}',
          V + ',"args":[\u000c1]}', V + ',"args": [ 1 ] }', ' \t\r' + V + ' , "args" : [ 1 ] } \t\r',
          V + ',"args":[1]}' + V + ',"args":[1]}', V.replace('"v"', '"v" ') + ',"args":[1]}',
          V.replace('"v"', ' "v"') + ',"args":[1]}', V.replace(':', ' : ') + ',"args":[1]}',
          V + ',"args":[1e]}', V + ',"args":[1E]}', V + ',"args":[1e+]}', V + ',"args":[1e-]}', V + ',"args":[1.e1]}',
          V + ',"args":[1.]}', V + ',"args":[-]}', V + ',"args":[-a]}', V + ',"args":[- 1]}', V + ',"args":[1 e3]}',
          V + ',"args":[1e 3]}', V + ',"args":[0 1]}', V + ',"args":[0.]}', V + ',"args":[1..1]}', V + ',"args":[1ee1]}',
          V + ',"args":[1e1e1]}', V + ',"args":[1e+-1]}', V + ',"args":[1e1.0]}', V + ',"args":[1.0e]}',
          V + ',"args":[truefalse]}', V + ',"args":[true false]}', V + ',"args":[nulll]}', V + ',"args":[NULL]}',
          V + ',"args":[Null]}', V + ',"args":[undefined]}', V + ',"args":[TRUE]}', V + ',"args":[False]}',
          V + ',"args":["\\a"]}', V + ',"args":["\\U0031"]}', V + ',"args":["\\u003"]}', V + ',"args":["\\u"]}',
          V + ',"args":["\\u 031"]}', V + ',"args":["\\u0g31"]}', V + ',"args":["\\u+031"]}', V + ',"args":["\\u-031"]}',
          V + ',"args":["\\u00.1"]}', V + ',"args":["\\"]}', V + ',"args":["\\\\"]}', V + ',"args":["\\/"]}',
          V + ',"args":["\\b"]}', V + ',"args":["\\f"]}', V + ',"args":["\\n"]}', V + ',"args":["\\r"]}',
          V + ',"args":["\\t"]}', V + ',"args":["\\u0009"]}', V + ',"args":["\\u001f"]}', V + ',"args":["\\u007f"]}',
          V + ',"args":["\x7f"]}', V + ',"args":["\\u0080"]}', V + ',"args":["\x80"]}', V + ',"args":["\\uffff"]}',
          V + ',"args":["\\uFFFF"]}', V + ',"args":["\\u0000"]}', V + ',"args":["\\uD7FF"]}', V + ',"args":["\\uE000"]}',
          V + ',"args":["\\u0031\\u0032\\u0033"]}', V + ',"args":["\\u0031"]}', V + ',"args":["\\u0031 "]}',
          V + ',"args":["\\u002d\\u0031"]}', V + ',"args":["\\u002B1"]}', V + ',"args":["\\u00301"]}',
          V + ',"args":["\\u0030"]}', V + ',"args":["\\u002D\\u0030"]}',
          V + ',"args":["1"' + "\u0000" + ']}', V + ',"args":["1"' + "\u0001" + ']}',
          V + ',"args":["' + "\u0001" + '1"]}', V + ',"args":["' + "\u001f" + '1"]}', V + ',"args":["\t1"]}',
          V + ',"args":["1\r"]}', V + ',"args":["1\n"]}',
          V + ',"args":' + "[" * 31 + "1" + "]" * 31 + "}", V + ',"args":' + "[" * 32 + "1" + "]" * 32 + "}",
          V + ',"args":' + "[" * 33 + "1" + "]" * 33 + "}", V + ',"args":' + "[" * 32 + "]" * 32 + "}",
          V + ',"args":' + "[" * 33 + "]" * 33 + "}", V + ',"args":' + "[" * 34 + "]" * 34 + "}",
          V + ',"args":' + "[" * 100 + "]" * 100 + "}", V + ',"args":' + "[" * 33 + "}",
          V + ',"args":[' + '{"a":' * 30 + "1" + "}" * 30 + "]}", V + ',"args":[' + '{"a":' * 31 + "1" + "}" * 31 + "]}",
          V + ',"args":[' + '{"a":' * 32 + "1" + "}" * 32 + "]}", V + ',"args":[' + '{"a":' * 33 + "1" + "}" * 33 + "]}",
          V + ',"args":[' + '{"a":[' * 16 + "1" + "]}" * 16 + "]}", V + ',"args":[' + '{"a":[' * 17 + "1" + "]}" * 17 + "]}",
          "[" * 33 + "]" * 33, "[" * 32 + "]" * 32, "{" + '"a":{' * 40 + "}" * 41,
          V + ',"args":[' + ",".join(["[]"] * 5000) + "]}", V + ',"args":[' + ",".join(["{}"] * 5000) + "]}",
          V + ',"args":[' + ",".join(["1"] * 5000) + "]}", V + ',"args":[' + "1" * 5000 + "]}",
          V + ',"args":["' + "1" * 5000 + '"]}', V + ',"args":["' + "1" * 5000 + '"' + "]}",
          V + ',"args":["' + "x" * 5000 + '"]}', V + ',"args":[' + " " * 5000 + '1]}',
          V + ',"' + "a" * 5000 + '":1,"args":[1]}', V + ',"args":[1],"' + "a" * 5000 + '":1}',
          ]:
    c("in", "(I)I", "", l)
# ---- 3. members and versions
for members in ['"args":[1]', '"args":[1],"args":[1]', '"args":[1],"args":[2]', '"args":[1],"args":1', '"args":1,"args":[1]',
                '"args":[1],"args":[', '"args":[1],"args":', '"args":[1],"args"', '"args":[1],"post":[]', '"args":[1],"ok":1',
                '"args":[1],"v":"achates-value/0.1"', '"args":[1],"v":"achates-value/0.2"', '"args":[1],"v":1', '"args":[1],"V":1',
                '"args":[1],"Args":1', '"args":[1],"args ":1', '"args":[1]," args":1', '"args":[1],"":1', '"args":[1],"\\u0000":1',
                '"args":[1],"id":1', '"args":[1],"method":"x"', '"args":[1],"line":1', '"args":[1],"post":[],"x":1',
                '"\\u0061rgs":[1]', '"\\u0061rgs":[1],"args":[1]', '"args":[1],"\\u0061rgs":[1]', '"a\\u0072gs":[1]',
                '"ar\\u0067s":[1]', '"args\\u0000":[1]', '"args":[1],"\\u00e9":1', '"args":[1],"é":1', '"é":1,"args":[1]',
                '"é":1,"\\u00e9":1,"args":[1]', '"\\u00e9":1,"é":1,"args":[1]', '"\\u00E9":1,"\\u00e9":1,"args":[1]',
                '"\\u0041":1,"A":1,"args":[1]', '"A":1,"a":1,"args":[1]', '"a":1,"a":2', '"args":[1],"a":1,"a":2',
                '"a":1,"a":2,"args":[1]', '"a":{"b":1,"b":2},"args":[1]', '"args":[{"b":1,"b":2}]', '"args":[1],"a":{"b":1,"b":2}',
                '"args":[1],"a":[1,2,],"a":1', '"args":[1],"a":1,"a":[1,2,]', '"a":1,"a":x', '"a":1,"a":2 x',
                '"args":[1],"a":1,"a":2}', '"x":1,"y":2', '"y":2,"x":1', '"x":1,"args":[1]', '"args":[1],"x":1',
                '"x":1,"args":1', '"x":1,"args":["x"]', '"x":1', '"post":[]', '"ok":1,"post":[]', '"throw":"X"',
                '"args":null', '"args":{}', '"args":"[]"', '"args":1', '"args":true', '"args":[[1]]', '"args":[{}]',
                '"args":[[]]', '"args":[]', '"args":[1,2]', '"args":["x",2]', '"args":[2,"x"]', '"args":[2147483648,"x"]',
                '"args":["x",2147483648]', '"args":[1.0,"x"]', '"args":["x",1.0]', '"args":[1.0,2147483648]',
                '"args":[2147483648,1.0]', '"args":[]']:
    c("in", "(I)I", "", V + "," + members + "}")
    c("in", "(II)I", "", V + "," + members + "}")
    c("in", "()V", "", V + "," + members + "}")
for v in ['"v":"achates-value/0.1"', '"v":"achates-value/0.1 "', '"v":" achates-value/0.1"', '"v":"achates-value/0.10"',
          '"v":"achates-value/0.1.0"', '"v":"achates-value/0.2"', '"v":"achates-value/1.0"', '"v":"achates-value/0"',
          '"v":"Achates-value/0.1"', '"v":"ACHATES-VALUE/0.1"', '"v":"achates-value\\/0.1"', '"v":"achates\\u002dvalue/0.1"',
          '"v":"achates-value/0.1\\u0000"', '"v":"achates-value/0.1\\n"', '"v":"achates-value/0,1"', '"v":"achates-value/0.1\\u0301"',
          '"v":0.1', '"v":null', '"v":true', '"v":["achates-value/0.1"]', '"v":{"v":"achates-value/0.1"}', '"v":""',
          '"V":"achates-value/0.1"', '"\\u0076":"achates-value/0.1"', '"v ":"achates-value/0.1"', '" v":"achates-value/0.1"',
          '"vv":"achates-value/0.1"', '"":"achates-value/0.1"', '"v":"achates-value/0.1","v":"achates-value/0.1"',
          '"v":"achates-value/0.1","v":"achates-value/0.2"', '"v":"achates-value/0.2","v":"achates-value/0.1"',
          '"v":"achates-ir/0.1"', '"v":"achates-value/0.1"  ', '"v" :"achates-value/0.1"', '"v": "achates-value/0.1"']:
    c("in", "(I)I", "", "{" + v + ',"args":[1]}')
    c("in", "(I)I", "", '{"args":[1],' + v + "}")
    c("out", "()I", "", "{" + v + ',"ok":1,"post":[]}')
    c("out", "()I", "", "{" + v + ',"ok":1}')
    c("out", "()I", "", "{" + v + ',"x":1}')
    c("out", "()I", "", "{" + v + "}")
# ---- 4. outcomes
outs = ['"ok":1,"post":[]', '"ok":1', '"post":[],"ok":1', '"ok":1,"post":null', '"ok":1,"post":{}', '"ok":1,"post":1',
        '"ok":1,"post":"[]"', '"ok":1,"post":[1]', '"ok":1,"post":[[]]', '"ok":1,"post":[null]', '"ok":"x","post":[1]',
        '"ok":"x","post":1', '"ok":"x","post":[]', '"ok":"x"', '"ok":2147483648,"post":[1]', '"ok":2147483648,"post":1',
        '"ok":1.0,"post":[1]', '"ok":null,"post":[]', '"ok":null', '"ok":[1],"post":[]', '"ok":{"x":1},"post":[]',
        '"ok":{},"post":[]', '"ok":[],"post":[]', '"ok":"throw","post":[]', '"ok":"ok","post":[]', '"ok":true,"post":[]',
        '"ok":false,"post":[]', '"ok":"1","post":[]', '"ok":1,"post":[],"post":[]', '"ok":1,"ok":1,"post":[]',
        '"ok":1,"post":[],"ok":2', '"ok":1,"post":[] ,"throw":"X"', '"ok":1,"throw":"X","post":[]', '"ok":1,"throw":"X"',
        '"throw":"X","ok":1', '"ok":1,"timeout":true,"post":[]', '"ok":1,"div":true', '"ok":1,"fail":"crash","post":[]',
        '"throw":"java.lang.ArithmeticException"', '"throw":"java.lang.ArithmeticException","post":[]',
        '"throw":"java.lang.ArithmeticException","post":[1]', '"throw":"java.lang.ArithmeticException","post":1',
        '"post":[],"throw":"java.lang.ArithmeticException"', '"throw":"java/lang/ArithmeticException"',
        '"throw":"java.lang.ArithmeticException."', '"throw":".java.lang.ArithmeticException"', '"throw":"java..lang"',
        '"throw":"java.lang.Arithmetic Exception"', '"throw":" X"', '"throw":"X "', '"throw":""', '"throw":"."', '"throw":".."',
        '"throw":"$"', '"throw":"_"', '"throw":"$$"', '"throw":"_1"', '"throw":"$1"', '"throw":"1"', '"throw":"1a"',
        '"throw":"a1"', '"throw":"a.1"', '"throw":"a.1b"', '"throw":"a-b"', '"throw":"a+b"', '"throw":"a b"', '"throw":"a\\tb"',
        '"throw":"a\\u0000b"', '"throw":"a\\u0041b"', '"throw":"\\u0041"', '"throw":"\\u0024"', '"throw":"\\u005f"',
        '"throw":"\\u002e"', '"throw":"a\\u002eb"', '"throw":"a\\u002e\\u002eb"', '"throw":"\\u0031a"', '"throw":"a\\u0031"',
        '"throw":"é"', '"throw":"\\u00e9"', '"throw":"aé"', '"throw":"a.é"', '"throw":"Ａ"', '"throw":"a\\u200bb"',
        '"throw":"a\\u0301"', '"throw":"ok"', '"throw":"true"', '"throw":"null"', '"throw":"div"', '"throw":"timeout"',
        '"throw":"fail"', '"throw":"bad-class-name"', '"throw":"stack-overflow"', '"throw":"java.lang.StackOverflowError"',
        '"throw":"java.lang.OutOfMemoryError"', '"throw":"java.lang.Throwable"', '"throw":"java.lang.Object"',
        '"throw":"p.Outer$Inner"', '"throw":"p.Outer$1"', '"throw":"p.Outer$$Lambda$1"', '"throw":"p.Outer$Inner$Deep"',
        '"throw":"$Outer.Inner"', '"throw":"a.b.c.d.e.f.g.h.i.j"', '"throw":"' + "a" * 5000 + '"',
        # a name of 2,500 segments overflows the Java codec's regex stack: it is in known-diff.tsv, not here
        '"throw":1', '"throw":null', '"throw":true', '"throw":["X"]', '"throw":{"cls":"X"}', '"throw":"X","throw":"Y"',
        '"throw":"X","cls":"Y"', '"throw":"X","message":"m"', '"throw":"X","stack":[]', '"threw":"X"', '"exception":"X"',
        '"timeout":true', '"timeout":false', '"timeout":1', '"timeout":0', '"timeout":"true"', '"timeout":null', '"timeout":[true]',
        '"timeout":{}', '"timeout":true,"post":[]', '"timeout":true,"timeout":true', '"timeout":true,"div":true',
        '"timeout":true,"div":false', '"timeout":false,"div":true', '"timeout":true,"ok":1', '"timeout":true,"ok":1,"post":[]',
        '"timeout":true,"throw":"X"', '"timeout":true,"fail":"crash"', '"timeout":2000', '"timeout":"2s"',
        '"div":true', '"div":false', '"div":1', '"div":"true"', '"div":null', '"div":true,"post":[]', '"div":true,"div":true',
        '"div":true,"ok":null,"post":[]', '"div":true,"throw":"X"', '"div":true,"fail":"crash"', '"div":true,"timeout":true',
        '"fail":"crash"', '"fail":"stack-overflow"', '"fail":"out-of-memory"', '"fail":"bad-class-name"', '"fail":"Crash"',
        '"fail":"CRASH"', '"fail":"crash "', '"fail":" crash"', '"fail":"crashed"', '"fail":"stackoverflow"',
        '"fail":"stack_overflow"', '"fail":"StackOverflowError"', '"fail":"oom"', '"fail":"timeout"', '"fail":"div"',
        '"fail":"ok"', '"fail":"throw"', '"fail":""', '"fail":"\\u0063rash"', '"fail":"crash\\u0000"', '"fail":null',
        '"fail":true', '"fail":1', '"fail":["crash"]', '"fail":{"code":"crash"}', '"fail":"crash","post":[]',
        '"fail":"crash","fail":"crash"', '"fail":"crash","ok":1', '"fail":"crash","ok":1,"post":[]', '"fail":"boom","ok":1',
        '"fail":"boom","post":[]', '"fail":"boom","x":1', '"fail":1,"x":1', '"fail":1,"post":[]', '"fail":1,"ok":1',
        '"post":[]', '"post":[1]', '"post":1', '"post":[],"x":1', '"x":1', '"x":1,"y":2', '"ok":1,"post":[],"x":1',
        '"x":1,"ok":1,"post":[]', '"x":1,"ok":1', '"x":1,"throw":"X","post":[]', '"x":1,"throw":1', '"x":1,"timeout":false',
        '"x":1,"fail":"boom"', '"x":1,"ok":"x","post":[1]', '"args":[1]', '"args":[1],"ok":1,"post":[]', '"ok":1,"post":[],"args":[1]',
        '"ok":1,"post":[] ', '"ok" : 1 , "post" : [ ]', '"ok":1,"post":[ ]', '"ok":1,"post":[\t]', '"ok":1,"post":[,]',
        '"ok":1,"post":[1,]', '"ok":1,"post":[[1]]', '"ok":1,"post":[{}]', '"ok":1,"post":[true]', '"ok":1,"post":["1"]',
        '"ok":1,"post":[1,"1"]', '"ok":1,"post":["1",1]', '"ok":1,"post":[1,true]', '"ok":1,"post":[2147483648]',
        '"ok":1,"post":["9223372036854775808"]', '"ok":1,"post":[1.0]', '"ok":1,"post":["x"]', '"ok":1,"post":[1,"x"]',
        '"ok":1,"post":["x",1]', '"ok":1,"post":[1,1]', '"ok":1,"post":[1,1,1]', '"ok":"x","post":[1,1,1]',
        '"ok":2147483648,"post":[1,1,1]', '"ok":1.0,"post":[1,1,1]', '"ok":1,"post":[1,1,1],"x":1', '"ok":"x","post":[1,1,1],"x":1']
for rest in outs:
    for sig, post in [("()I", ""), ("()V", ""), ("()J", ""), ("()Z", ""), ("()I", "I"), ("()I", "IJ"), ("()V", "ZI"), ("(I)I", "")]:
        o(sig, post, rest)
    c("in", "(I)I", "", V + "," + rest + "}")
# ---- 5. signatures. Since M3-T16a the Java codec reads `B`, `S`, `C` and arrays, and the bridge reads them from
# M3-T16b (docs/value-format.md section 2): the signatures and the `post` column of those types are not lines on which
# the two are specified to agree, so they are judged per side in known-diff.tsv (known_diff.py, "Since M3-T16a") and
# are not here. What is here, both refuse before any line (`unsupported-type`) or both read.
M1_SIGS = ["()I", "(I)I", "(IJ)I", "(IJZ)J", "()V", "(IJ)V"]
for sig in M1_SIGS + ["(V)V", "(F)I", "(D)I", "(Ljava/lang/Object;)I",
            "(I)", "I", "", "(", ")", "(I", "I)I", "(i)I", "(I)i", "(I)II", "( I)I", "(I )I"]:
    c("in", sig, "", V + ',"args":[1]}')
    c("in", sig, "", V + ',"args":[]}')
    c("out", sig, "", V + ',"ok":1,"post":[]}')
    c("out", sig, "", V + ',"ok":null,"post":[]}')
    c("out", sig, "", V + ',"throw":"X"}')
    if sig not in M1_SIGS:   # a `post` of type B beside a signature both refuse: both refuse the signature first
        c("out", sig, "B", V + ',"ok":1,"post":[1]}')
    c("out", sig, "I", V + ',"ok":1,"post":[1]}')
    c("out", sig, "x", V + ',"timeout":true}')
# ---- 6. the order of errors, pairwise
pairs = [
  V + ',"v":"achates-value/0.2","args":[1]}', '{"v":"achates-value/0.2","v":"achates-value/0.1","args":[1]}',
  '{"v":"achates-value/0.2","x":1,"args":[1]}', '{"v":"achates-value/0.2"}', '{"v":"achates-value/0.2","args":[1,2]}',
  '{"v":"achates-value/0.2","args":["x"]}', '{"x":1,"args":[1]}', '{"x":1}', '{"args":[1,2]}', '{"args":["x"]}',
  V + ',"x":1}', V + ',"x":1,"args":[1,2]}', V + ',"x":1,"args":["x"]}', V + ',"x":1,"args":1}', V + ',"args":1,"x":1}',
  V + ',"args":[1,2],"x":1}', V + ',"args":["x"],"x":1}', V + ',"args":[1,2],"args":[1]}', V + ',"args":["x"],"args":[1]}',
  V + ',"args":[1],"args":[1,2]}', V + ',"args":[1],"args":["x"]}', V + ',"args":[1],"args":[1}', V + ',"args":[1],"args":[1]x}',
  V + ',"args":[1],"args":[1],"x":1}', V + ',"x":1,"args":[1],"args":[1]}', V + ',"args":[1],"x":1,"args":[1]}',
  V + ',"args":[1],"x":1,"x":1}', V + ',"x":1,"x":1,"args":[1]}', V + ',"x":1,"y":1,"args":[1]}', V + ',"args":["x",2147483648]}',
  V + ',"args":[2147483648,"x"]}', V + ',"args":["x",2147483648,1]}', V + ',"args":[1.0,"x"]}', V + ',"args":["x",1.0]}',
  V + ',"args":[1.0,2147483648]}', V + ',"args":[2147483648,1.0]}', V + ',"args":[1,"x",2147483648]}', V + ',"args":[1,2147483648,"x"]}',
]
for l in pairs:
    for sig in ["(I)I", "(II)I", "(III)I", "()V"]:
        c("in", sig, "", l)
opairs = [
  V + ',"v":"achates-value/0.2","ok":1,"post":[]}', '{"v":"achates-value/0.2","x":1,"ok":1,"post":[]}', '{"v":"achates-value/0.2","ok":1}',
  '{"v":"achates-value/0.2"}', '{"v":"achates-value/0.2","ok":1,"throw":"X"}', '{"v":"achates-value/0.2","ok":"x","post":[1]}',
  V + ',"x":1,"ok":1}', V + ',"x":1}', V + ',"x":1,"ok":1,"throw":"X"}', V + ',"x":1,"throw":"X","post":[]}', V + ',"x":1,"ok":"x","post":[1]}',
  V + ',"x":1,"ok":1,"post":[1]}', V + ',"ok":1}', V + ',"ok":1,"throw":"X"}', V + ',"ok":"x"}', V + ',"ok":1,"post":[1],"throw":"X"}',
  V + ',"throw":"X","post":[]}', V + ',"throw":1,"post":[]}', V + ',"throw":"java/x","post":[]}', V + ',"throw":1,"post":1}',
  V + ',"timeout":false,"post":[]}', V + ',"timeout":false,"post":1}', V + ',"fail":"boom","post":[]}', V + ',"fail":1,"post":[]}',
  V + ',"ok":"x","post":[1]}', V + ',"ok":"x","post":1}', V + ',"ok":"x","post":null}', V + ',"ok":2147483648,"post":[1]}',
  V + ',"ok":2147483648,"post":["x"]}', V + ',"ok":1.0,"post":[1,2]}', V + ',"ok":1,"post":["x",2147483648]}', V + ',"ok":1,"post":[2147483648,"x"]}',
  V + ',"ok":1,"post":[1,"x"]}', V + ',"ok":"x","post":[1,"x"]}', V + ',"ok":null,"post":[1]}', V + ',"ok":null,"post":["x"]}',
  V + ',"ok":null,"post":1}', V + ',"ok":null}', V + ',"ok":1,"post":[],"post":[1]}', V + ',"ok":1,"post":[1],"ok":1}',
  V + ',"ok":1,"ok":2,"post":[1]}', V + ',"post":[1],"post":[1],"ok":1}', V + ',"ok":1,"post":[1],"x":1}', V + ',"ok":1,"x":1,"post":[1]}',
  V + ',"post":[1],"x":1,"ok":1}', V + ',"ok":1,"post":[1,,]}', V + ',"ok":1,"post":[1,],"x":1}', V + ',"ok":1,"post":[1],"x":1,"x":1}',
]
for l in opairs:
    for sig, post in [("()I", ""), ("()V", ""), ("()I", "I"), ("()I", "II"), ("()V", "I")]:
        c("out", sig, post, l)
# ---- 7. whitespace, escapes and respellings of valid lines
for l in [' ' + V + ',"args":[1]}', V + ',"args":[1]} ', V + ',"args":[1]}\t', V + ',"args":[1]}\r', '\t' + V + ',"args":[1]}',
          '\r' + V + ',"args":[1]}', V + ', "args":[1]}', V + ',"args" :[1]}', V + ',"args": [1]}', V + ',"args":[ 1]}',
          V + ',"args":[1 ]}', V + ',"args":[1] }', V + '\t,"args":[1]}', V + ',\t"args":[1]}', V + ',"args":\t[1]}',
          V + ',"args":[\t1\t]}', V + ',"args":[1]\t}', V + '\r,"args":[1]}', V + ',\r"args":[1]}', V + ',"args":\r[1]}',
          V + ',"args":[\r1\r]}', V + ',"args":[1]\r}', '{ "v" : "achates-value/0.1" , "args" : [ 1 ] }',
          '{\t"v"\t:\t"achates-value/0.1"\t,\t"args"\t:\t[\t1\t]\t}', '{\r"v"\r:\r"achates-value/0.1"\r,\r"args"\r:\r[\r1\r]\r}',
          '{"args":[1],"v":"achates-value/0.1"}', '{"args":[1,"2",true],"v":"achates-value/0.1"}', '{"args":[-1,"-2",false],"v":"achates-value/0.1"}',
          V + ',"args":[1,"2",true]}', V + ',"args":[ 1 , "2" , true ]}', V + ',"args":[-1,"-2",false]}', V + ',"args":[0,"0",false]}',
          V + ',"args":[2147483647,"9223372036854775807",true]}', V + ',"args":[-2147483648,"-9223372036854775808",false]}',
          V + ',"args":[\\u0031]}', V + ',"args":[1,"\\u0032",true]}', V + ',"args":[1,"2",\\u0074rue]}', V + ',"args":[1,"2",tr\\u0075e]}',
          V + ',"\\u0061rgs":[1,"2",true]}', V + ',"a\\u0072\\u0067\\u0073":[1,"2",true]}', '{"\\u0076":"achates-value/0.1","args":[1,"2",true]}',
          '{"v":"\\u0061chates-value/0.1","args":[1,"2",true]}', '{"v":"achates\\u002Dvalue\\u002F0\\u002E1","args":[1,"2",true]}',
          '{"v":"achates\\u002dvalue\\u002f0\\u002e1","args":[1,"2",true]}', '{"v":"achates-value\\/0.1","args":[1,"2",true]}',
          V + ',"args":[1,"\\u002d2",true]}', V + ',"args":[1,"-\\u0032",true]}', V + ',"args":[1,"\\u0032\\u0030",true]}',
          V + ',"args":[1,"2\\u0030",true]}', V + ',"args":[1,"\\u0030",true]}', V + ',"args":[1,"\\u0030\\u0030",true]}',
          V + ',"args":[1,"\\u00302",true]}', V + ',"args":[1,"\\u002d\\u0030",true]}']:
    c("in", "(I)I", "", l)
    c("in", "(IJZ)V", "", l)
for l in [' ' + V + ',"ok":1,"post":[]}', V + ',"ok":1,"post":[]} ', V + ' ,"ok":1,"post":[]}', V + ',"ok": 1,"post": []}',
          V + ',"ok":1 ,"post":[ ]}', V + ',"ok":1,"post":[]\t}', '{"post":[],"ok":1,"v":"achates-value/0.1"}',
          '{"ok":1,"v":"achates-value/0.1","post":[]}', '{"post":[],"v":"achates-value/0.1","ok":1}',
          V + ',"\\u006fk":1,"post":[]}', V + ',"ok":\\u0031,"post":[]}', V + ',"ok":1,"p\\u006fst":[]}', V + ',"ok":1,"post":[\\u005d}',
          V + ',"\\u0074hrow":"X"}', V + ',"throw":"\\u0058"}', V + ',"throw":"\\u006a\\u0061\\u0076\\u0061.lang.X"}',
          V + ',"throw":"a\\u0024b"}', V + ',"throw":"a\\u005fb"}', V + ',"throw":"a\\u0030"}', V + ',"throw":"\\u0041\\u0042"}',
          V + ',"timeout":\\u0074rue}', V + ',"\\u0074imeout":true}', V + ',"div":tru\\u0065}', V + ',"fail":"\\u0063rash"}',
          V + ',"fail":"cras\\u0068"}', V + ',"fail":"stack\\u002doverflow"}', V + ',"fail":"stack-\\u006fverflow"}',
          '{"throw":"X","v":"achates-value/0.1"}', '{"timeout":true,"v":"achates-value/0.1"}', '{"div":true,"v":"achates-value/0.1"}',
          '{"fail":"crash","v":"achates-value/0.1"}', V + ',"ok":"1","post":[]}', V + ',"ok":"\\u0031","post":[]}',
          V + ',"ok":true,"post":[]}', V + ',"ok":\\u0074rue,"post":[]}', V + ',"ok":null,"post":[]}', V + ',"ok":nul\\u006c,"post":[]}']:
    for sig in ["()I", "()J", "()Z", "()V"]:
        c("out", sig, "", l)

def enc(line):
    if "\t" in line or any(ord(ch) < 0x20 or ord(ch) == 0x7f for ch in line):
        return "hex:" + line.encode("utf-8").hex()
    return line
import os
out = os.path.join(os.path.dirname(os.path.abspath(__file__)), "cases.tsv")
with open(out, "w", encoding="utf-8") as f:
    f.write("# Reviewer fixture (M1-T4b): hand-picked cases for Diff.java and Diff.lean, written by cases.py.\n")
    f.write("# dir <TAB> sig <TAB> post <TAB> line (raw, or hex:<utf-8 hex> when it holds a tab or a control character)\n")
    for d, s, p, l in cases:
        f.write(f"{d}\t{s}\t{p}\t{enc(l)}\n")
print(len(cases), "cases")
