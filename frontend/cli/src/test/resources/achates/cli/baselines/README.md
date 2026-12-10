# ImageRoutesTest reference sources

`4927fbcd.tar.gz` is the exact output of this command from the repository
that holds the historical commit:

```sh
git archive --format=tar.gz 4927fbcd1ea8c77e1fcd9a5d201abb47f2f2014a frontend/jvmrun/src/main/java frontend/conformance/src/main/java frontend/verify/src/main/java frontend/cli/src/main/java frontend/diff/src/main/java frontend/fixture/src/main/java
```

SHA-256: `62b3ed9edd765eaece669bd93131aec5e4ea1d451ff2e2401cdfea820a673fec`.

These are the same six source trees `mainRunner` previously archived during
setup, also used by `ToolImageRoutesTest`. Setup still compiles these modules
and preserves their non-class jar resources over the current distribution.
The resource makes the baseline a content-keyed test input and allows
execution without repository history. Do not replace it with current product
sources.
