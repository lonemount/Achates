# Spikes

Design spikes for D1 (`BitVec` integers), D2 (`JResult` and loops) and D3
(`jstep`). Each spike is a self-contained file: it does not import another
spike or `AchatesExec`. Copy what you need.

Run one with:

```
cd lean && lake env lean Spikes/<file>.lean
```

Spikes are not part of any Lake library and are not built by `lake build`.

D3 has two more parts, because an attribute cannot be used in the file that
declares it:

- `D3mvcgen.lean` is a self-contained comparison: the same models through Lean
  core's `mvcgen`.
- `d3attr/` is not a spike file but a scratch Lake package's sources, derived
  from `D3.lean`, with a real `@[jspec]` attribute. `bash Spikes/d3attr/run.sh`
  builds it in a temporary directory, so nothing is written to the repository.
  It is inert to the `Achates` package: Lake does not look below `lean/` for
  other lakefiles.
