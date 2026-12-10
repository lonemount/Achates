import AchatesProof.TvCheck.Replay
open Lean AchatesProof.TvCheck

#guard (ConstantInfo.defnInfo { (default : DefinitionVal) with safety := default }).isUnsafe

#guard under "/tmp" "/"
#guard !under "/ab" "/a"
#guard moduleShape `AchatesProof.TvCheck.Replay
#guard !moduleShape .anonymous
#guard !moduleShape (.num `A 0)
#guard !moduleShape (.str `A "../B")
#guard !moduleShape (.str `A "..")
#guard !moduleShape (.str `A "")
#guard !moduleShape (.str `A "B\\C")
#guard !moduleShape (.str `A "B\nC")
#guard !moduleShape (.str (.num .anonymous 1) "B")

#eval show IO Unit from do
  -- Truncations and forward pointers refuse through Except, without mapping
  -- anything in the input into a typed Lean object.
  for bytes in [ByteArray.empty, "olean".toUTF8] do
    if (OLean.readModule bytes).toOption.isSome then
      throw (IO.userError "short olean was accepted")
  let base ← baseImport (← replayPaths (← IO.currentDir).parent.get!) #[] #[`Init]
  let n : ConstantInfo := .defnInfo { name := `postcheckMissing, levelParams := [], type := mkConst ``Nat, value := mkNatLit 0, hints := .abbrev, safety := .safe }
  let mut rejected := false
  try
    let _ ← replayPostcheck (({} : Std.HashMap Name ConstantInfo).insert n.name n) base.toKernelEnv
  catch e => rejected := ((← exceptionLine e).splitOn "not added by the kernel").length > 1
  unless rejected do throw (IO.userError "post-check accepted a missing constant")
