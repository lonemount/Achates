# The pinned SPDX License List (M4-T8a)

The texts of the licenses on the allowlist of `docs/promise/licenses.md` section 1, at the version `versions.toml` pins under `[spdx]`:

- `template/<id>.template.txt`: the legacy text template of the license, from `spdx/license-list-data` at the tag `v3.29.0`
  (commit `31ba1a50e5397e00a304dbadc76531740e89ee48`), `template/<id>.template.txt`, unchanged. The matcher reads these.
- `text/<id>.txt`: the plain text of the same license from the same tag, `text/<id>.txt`, unchanged. The matcher's tests read them: each must match its own entry.
- `equivalentwords.txt`: the list of equivalent words of the matching guidelines, from `spdx/license-list-XML` at the tag `v3.29.0`
  (commit `b1dbeb5c8bca21af860a90e187f71d60b84a7a40`), unchanged.
- `titles.txt`: ours, the titles a file may open with (see its header).
- `SHA256SUMS`: the checksums of the fetched files; a test checks them. A change of version rewrites every fetched file and `SHA256SUMS` and moves the pin
  in `versions.toml`, with a decision entry.

Fetched with `curl` from `https://raw.githubusercontent.com/spdx/license-list-data/v3.29.0/{template,text}/<id>.txt` and
`https://raw.githubusercontent.com/spdx/license-list-XML/v3.29.0/equivalentwords.txt`. The matching guidelines are `docs/annexes/license-matching-guidelines-and-templates.md`
of `spdx/spdx-spec` (branch `support/3.0`).
