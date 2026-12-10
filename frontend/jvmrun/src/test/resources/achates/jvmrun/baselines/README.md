# ImmutableRoutesTest reference sources

`cdf3e972.tar.gz` is the exact output of this command from the repository
that holds the historical commit:

```sh
git archive --format=tar.gz cdf3e9726b378d53c4e7c3481abaea8fa99c3681 frontend/verify/src/main/java frontend/jvmrun/src/main/java frontend/conformance/src/main/java
```

SHA-256: `12b6459bc361840550b271417c97f4e532a1e231e8648811ced79427c7893411`.

These are the same three source trees the test previously archived during
setup. The test compiles them in its private scratch directory and retains
every old-versus-current assertion. The resource makes the baseline a
content-keyed test input and allows execution without repository history.
Do not replace it with current product sources.
