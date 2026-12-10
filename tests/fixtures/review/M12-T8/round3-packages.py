"""Build isolated variants for reproduce-round3.sh; this is not a judged fixture."""
import json
import pathlib
import shutil
import sys

base = pathlib.Path(sys.argv[1])
method = "review.ValidationBoundary#value()I"
for mode in ("honest", "class-value", "audit-words", "audit-output", "validated-output",
             "misplaced-control", "misplaced-output"):
    package = base / (mode + "-package")
    package.mkdir(exist_ok=True)
    for source in (base / "package").iterdir():
        if source.suffix in (".lean", ".toml") or source.name == "lean-toolchain":
            shutil.copyfile(source, package / source.name)
    manifest = json.loads((base / "boundary.manifest.json").read_text())
    if mode == "class-value":
        with (package / "Types.lean").open("a") as out:
            out.write('\nachates_class "review.Extra" review.Extra ("value" : JInt, false, false)\n'
                      'def review.nonzero : review.Extra := { «#value» := 37#32 }\n')
    if mode.startswith("audit-"):
        manifest["methods"][0]["assumes"] = []
        (package / "Tv.lean").write_text(
            'import AchatesProof\nimport Ir\nimport Funs\n'
            f'-- tv-method: "{method}"\n-- tv-kinds: call.overlap\n-- tv-covered: no\n')
    if mode.startswith("misplaced-"):
        funs = package / "Funs.lean"
        extra = (package / "Tv.lean").read_text().split("theorem ", 1)[1]
        extra = extra.replace("review.ValidationBoundary.value.tv", "review.extra", 1)
        funs.write_text("import AchatesProof\nimport Ir\n" + funs.read_text()
                        + "\ntheorem " + extra)
    if mode.endswith("-output"):
        # Only this diagnostic's stdout regular file is replaced. The check
        # imports no compiled initializer; the subsequent listing does.
        words = "" if mode == "audit-output" else "clinit_ok,no_stack_overflow,no_oom"
        listing = ("# check_statements: diagnostic replacement\n"
                   f"entry\tIr.doc\t{method}\t{words}\t{words}\n"
                   "verdict\tbindings\tok\n")
        with (package / "Tv.lean").open("a") as out:
            out.write("\ninitialize do\n"
                      "  IO.FS.writeFile \"/proc/self/fd/1\" " + json.dumps(listing) + "\n"
                      "  (IO.Process.exit 0 : IO Unit)\n")
    (base / (mode + ".manifest.json")).write_text(json.dumps(manifest, indent=2) + "\n")
