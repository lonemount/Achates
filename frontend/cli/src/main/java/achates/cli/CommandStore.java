package achates.cli;

import achates.verify.MemoCache;
import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.file.Path;
import java.util.Map;

/** Creates the command's single root; resolve preserves the lower layer in every existing sub-store. */
final class CommandStore {
    private CommandStore() {}

    static MemoCache create(Path cache, Path below, Path repo) {
        return create(cache, below, repo, System.getenv());
    }

    static MemoCache create(Path cache, Path below, Path repo, Map<String, String> env) {
        MemoCache store = cache != null ? new MemoCache(cache) : MemoCache.fromEnvironment(env, repo);
        String lower = env.get("ACHATES_CACHE_BELOW");
        Path base = below != null ? below : lower == null || lower.isEmpty() ? null : Path.of(lower);
        if (base == null) return store;
        try {
            return new MemoCache(LayeredStore.root(store.root(), base));
        } catch (IOException e) {
            throw new UncheckedIOException(e);
        }
    }
}
