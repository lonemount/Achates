# M5-T10b F5: pinned HotSpot class-loading logging (2026-10-11, builder-trusted)

Decision: "M5-T10b, F5", item 7 (`0b6d978c`). Starting code: `32a91ce0`.
The admitted argument is exactly `-Xlog:class+load=info:file=` P
`:uptime,level,tags:filecount=0`, with the path grammar in L38.4. This is a
source reading, not the decision's fallback.

## Source identity and reachability

The container runs Temurin `21.0.12.1+1-LTS`, matching `versions.toml`.
Its `/opt/java/openjdk/release` names `SOURCE=".:git:1c417fbfc2f7"`
and `SOURCE_REPO="https://github.com/adoptium/jdk21u.git"`. The API resolves
that to commit `1c417fbfc2f70ab03a565b0af0a5a3c6f5e15ad6`, the vendor
merge of this release tag. I fetched that exact revision too, searched
its complete HotSpot tree, and compared it with the upstream tag: all
**3,979 files are byte-for-byte identical**, with no added/removed file.
Thus the site readings and line numbers below apply to the installed JVM.
The comparison and both tree digests are retained in
`docs/notes/m5-t10b-f5-hotspot-compare.txt`.
The GitHub API and raw-file requests from the container returned HTTP 200.
The annotated tag
[`jdk-21.0.12.1+1`](https://github.com/adoptium/jdk21u/tree/jdk-21.0.12.1%2B1)
is tag object `ce03ee69796da27e018d96b2e1f5d1679cb0ed7f`, pointing to
commit `eac07229cf6cacc8a22eb79f4929e7fed61338b7`. I downloaded its archive
from `https://codeload.github.com/adoptium/jdk21u/tar.gz/refs/tags/jdk-21.0.12.1%2B1`
and searched the extracted `src/hotspot` tree (3,979 files), reading the
matching sites and their helpers. The installed vendor revision is under
`build/m5-t10b-f5/hotspot-temurin/`. Scratch source,
API responses and the search output are under `build/m5-t10b-f5/`.
The read files' SHA-256 hashes are retained in
`docs/notes/m5-t10b-f5-hotspot.sha256`.
The web reader could not fetch the raw URLs, but the container could;
that is not grounds for taking the fallback.

## Selection and complete site inventory

`share/logging/logSelection.cpp:163–174` requires exactly the selected
tags when there is no `*`. The argument therefore selects the two-tag
set `class,load`, regardless of tag order, and no larger set.
`share/logging/logOutputList.hpp` selects enabled levels by its output
threshold. `info` does not enable `debug` or `trace`.

I searched the entire HotSpot tree for `class` and `load` together,
including multiline macro arguments, logging macros, `LogMessage`,
`LogTarget`, `LogStream`, tag mappings and configuration calls. The
two-tag search was `rg -n -U '\b(?:class\s*,\s*load|load\s*,\s*class)' src/hotspot`;
explicit `LogTag::`/`LogTagType` references were checked too. The
following are **all five sites** whose behavior is enabled by this
two-tag set at `info`. Paths below are relative to `src/hotspot` at the
pinned tag; line numbers refer to the downloaded source.

| Site | What the logging adds |
|---|---|
| `share/classfile/classLoader.cpp:718`, `ClassLoader::add_to_exploded_build_list` | Formats `path: %s` from the existing native path. Directory lookup, creation and insertion of the module class-path entry happen before and independently of the logging call. |
| `share/classfile/classLoader.cpp:756`, `ClassLoader::create_class_path_entry` | Formats `opened: %s` from the existing native path after the ZIP entry is created. ZIP opening and the failure return are independent of logging. |
| `share/classfile/classLoader.cpp:760`, the directory branch of that function | Formats `path: %s` after the directory entry is created. Logging changes neither the returned entry nor the choice of branch. |
| `share/prims/jvmtiEnv.cpp:688`, `JvmtiEnv::AddToBootstrapClassLoaderSearch` | Formats `opened: %s` using the already-created ZIP entry's name. Appending the bootstrap entry happens independently of logging. This JVMTI operation is not invoked by enabling the log. |
| `share/oops/instanceKlass.cpp:3795–3845`, `InstanceKlass::print_class_load_logging` | The `Info` guard enables formatting the existing class name and source into a native `stringStream`, then `msg.info` writes that line. Its branches read the existing class-file source, module name, defining loader's class name or CDS location. For a bootstrap-defined class with no source, it reads the caller's existing frame solely to print its name. No class is loaded or resolved, no loader is asked, and no Java code is invoked. |

The last site's caller-name helper, `JavaThread::security_get_caller_class`
(`share/runtime/javaThread.cpp:1964–1974`), walks existing `vframeStream`
frames and returns their method holder. `Klass::external_name`
(`share/oops/klass.cpp:882–910`) formats existing symbols, including hidden
class names, in native resource storage. Neither helper loads a class or
calls Java. The `ClassListWriter` call at `instanceKlass.cpp:3791–3793`
precedes the logging guard and uses its separate setting; enabling this
log does not enable it. The `Debug` branch at `3847–3879`, which formats
hierarchy, loader and checksum details, remains disabled.

The other two-tag `LogMessage` occurrence, `share/oops/klass.cpp:312–319`,
uses `NonInterleavingLogStream` at **Debug**, so its hierarchy dump is
disabled. The `redefine,class,load`, `class,load,placeholders`,
`class,load,cause`, `class,loader,data` and other larger/different tag
sets are not selected. `share/runtime/arguments.cpp:2249`,
`share/services/classLoadingService.cpp:127` and
`share/prims/jvmtiEnv.cpp:839` configure this tag set for other options or
API operations; they do not test its enablement and are not triggered
by this argument. No additional enablement-dependent site was found.

One management query also reads these tags explicitly:
`share/services/classLoadingService.cpp:132–145`, `get_verbose`, checks
`Info`/`Debug`/`Trace` for matching tag sets **on `StdoutLog`**. This file
argument leaves that output's level unchanged, so the query returns the
same answer. Its caller `reset_trace_class_unloading` (`148–154`) therefore
also keeps its answer and stdout configuration. This query is not a
behavior enabled by the admitted file output; it is included here so
the inventory covers explicit tag references as well as logging macros.

`share/logging/logConfiguration.cpp:104–119,238–289,480–535` initializes
stdout/stderr separately and configures the selected output only. A new
`file=` target receives its own output index, leaving `StdoutLog` and
`StderrLog` at their previous levels and decorators. Configuration update
listeners (`692–708`) cannot call Java during command-line parsing:
`share/runtime/threads.cpp:462–466` initializes logging and parses arguments
before Java starts. The only listener registration in this tree is JFR's
`subscribe_log_level` (`share/jfr/utilities/jfrJavaLog.cpp:107–121`), which
requires a Java object. Its tag-set list (`jfrLogTagSets.hpp:48–64`) also
contains only `jfr` sets, not `class,load`.

## Native file output and the showing

`share/logging/logFileOutput.cpp:38–55,378–449` recognizes `%p` and `%t`;
the allowed path only contains `%p`. HotSpot substitutes the first `%p`
with the process id. The grammar permits repeated `%p` tokens as the
decision requires; later occurrences stay literal in the filename.
The grammar excludes option separators, quotes, blanks and `%t`.
The output is `file=`, with the exact decorators and `filecount=0`;
no standard-output target or additional selection can be introduced
through P. Native file writes/flushes at `267–329` do not call Java.
Rotation requires a nonzero file count (`logFileOutput.hpp`), so this
form does not rotate. It does not enable asynchronous logging.

The logging sites only format and write observations from existing
state. They do not change verification, resolution, the image's names,
or a class-loading path. The architect's independent measurements and
argument-reader scan (`docs/notes/m5-t10b-f5.md`, section 5) establish
that no VM flag or system property moves and that only G0's/D4's
argument check reads this form in the lifting CLI execution. Together,
these justify L38.4's showing against the list's four conditions.

Successful writes to the reducer's temporary file preserve CLI stdout
and stderr; the real-JVM regression checks the unchanged extraction
output and that the file actually records `ConstantExtraction` and the
holder. A log initialization or I/O failure can still diagnose/fail a
run. Native allocation, stack and file resources are not free: a
`VirtualMachineError` in extraction remains a tool failure under L38.4,
never a verdict. No claim of harmless arbitrary logging is made.

## Validation

Acceptance and the single gate are recorded with timings and the full
gate table in the companion `m5-t10b-f5-runs.md`; the run-log append
patch is provided for triage because `docs/runs/**` is outside the
builder-trusted allowlist. No affected deep and no fallback evidence
run are required by the source-reading route.
