# Compile-path catch census (source reading)

- Compilers.onBigStack catches Throwable solely to transport it through join;
  RuntimeException and Error are rethrown. Interrupted join is IllegalStateException.
- KotlinServer.start catches IOException as IllegalStateException. Hook
  registration RuntimeException/Error closes the server and rethrows.
- KotlinServer.compile catches transport IOException (including INTERNAL_ERROR),
  kills the server and throws IllegalStateException. It stores no value.
- KotlinCompileServer's compiler task catches Throwable, prints to stderr and
  exits 2. Kotlinc's own Throwable catch produces INTERNAL_ERROR; that code is
  transmitted and stops the server; the client rejects it. Pipe EOF exits even
  while a compiler task runs. Partial/bad requests exit 2 in finally.
- SourceSet and FixtureBuild have no Throwable/Error/VirtualMachineError catch.
  Their ExecutionException catch rethrows RuntimeException and wraps other
  roots as IllegalStateException: never a list of compile problems. Their
  successful-compile memo writes are after Compilers.compile returns; SourceSet
  deletes scratch in finally. FixtureBuild creates no memo before success.
- CompileCache catches IO/atomic-publication failures only; no Error/Throwable
  catch. Its store is not invoked on these failures.
- FixturesCommand.build, DiffCommand's generated path and NearMissCommand's
  compile path catch no Error/Throwable. DiffUnits.parallelValues unwraps
  ExecutionException to RuntimeException/IllegalStateException; compile failures
  propagate before any differential result. DiffCommand's RuntimeException
  catch is around RuntimeKey.of alone, after compilation. NearMissCommand's
  catch is Generator.GenException only, and compile happens before verdict memo.
- Main.commandLine's picocli handler rethrows unrelated exceptions to picocli's
  execution-failure handling (exit 2); NodeFailures have their own typed handling.
- FixtureBuild's separate witness path calls WitnessRunner.run, which catches
  InvocationTargetException then Throwable to report a witness-run error. This
  runs after successful compilation/memo; it cannot keep a value from a compile
  failure. Compiling and executing a fixture witness are separate operations.

No test or fixture inspected treats kotlinc INTERNAL_ERROR as an expected
compile problem. The existing aCompileErrorHasItsLineUnderEveryCompiler test
still returns real COMPILATION_ERROR diagnostics with their source lines.
