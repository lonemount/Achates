package achates.cli;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.charset.StandardCharsets;
import java.util.Base64;
import java.util.LinkedHashMap;
import java.util.Map;
import picocli.CommandLine;
import picocli.CommandLine.Model.CommandSpec;
import picocli.CommandLine.Model.PositionalParamSpec;

/** Route with picocli, then build only the selected command models and parse with their real options. */
final class LazyCommandLine extends CommandLine {
    private record Entry(String path, String type, boolean hidden, String[] aliases, String[] description) {
        String name() { return path.substring(path.lastIndexOf('/') + 1); }
        String parent() { int slash = path.lastIndexOf('/'); return slash < 0 ? "" : path.substring(0, slash); }
    }

    private static final Map<String, Entry> INDEX = index();
    private final CommandLine router = new CommandLine(new AchatesCommand());
    private final Map<String, CommandLine> commands = new LinkedHashMap<>();
    private final Map<String, CommandLine> routes = new LinkedHashMap<>();
    private final java.util.Set<String> loaded = new java.util.HashSet<>();

    LazyCommandLine() {
        super(new AchatesCommand());
        commands.put("", this); routes.put("", router);
        router.getCommandSpec().parser().unmatchedArgumentsAllowed(true).unmatchedOptionsArePositionalParams(true);
        router.getCommandSpec().addPositional(PositionalParamSpec.builder().arity("0..*").type(String[].class).build());
        for (Entry entry : INDEX.values()) {
            CommandLine placeholder = new CommandLine(skeleton(entry, false));
            commands.get(entry.parent()).addSubcommand(entry.name(), placeholder, entry.aliases());
            commands.put(entry.path(), placeholder);
            CommandLine route = new CommandLine(skeleton(entry, true));
            routes.get(entry.parent()).addSubcommand(entry.name(), route, entry.aliases());
            routes.put(entry.path(), route);
        }
    }

    private static CommandSpec skeleton(Entry entry, boolean routing) {
        // Routing treats child options as opaque strings. Even malformed help
        // flags must reach the real model, which owns validation and usage.
        CommandSpec spec = CommandSpec.create().name(entry.name()).aliases(entry.aliases().clone()).mixinStandardHelpOptions(!routing);
        spec.usageMessage().description(entry.description().clone()).hidden(entry.hidden());
        if (routing) {
            spec.parser().unmatchedArgumentsAllowed(true).unmatchedOptionsArePositionalParams(true);
            spec.addPositional(PositionalParamSpec.builder().arity("0..*").type(String[].class).build());
        }
        return spec;
    }

    @Override
    public ParseResult parseArgs(String... args) {
        try {
            ParseResult parsed = router.parseArgs(args);
            String path = "";
            while (parsed.hasSubcommand()) {
                parsed = parsed.subcommand();
                path = path.isEmpty() ? parsed.commandSpec().name() : path + "/" + parsed.commandSpec().name();
                load(path);
            }
        } catch (ParameterException ignored) {
            // The real parse below reports root errors using the normal handlers and help.
        }
        return super.parseArgs(args);
    }

    private void load(String path) {
        if (!loaded.add(path)) return;
        Entry entry = INDEX.get(path);
        CommandLine parent = commands.get(entry.parent());
        try {
            Class<?> type = Class.forName(entry.type(), false, LazyCommandLine.class.getClassLoader());
            CommandLine actual = new CommandLine(type, getFactory()).setOut(parent.getOut()).setErr(parent.getErr());
            for (Entry child : INDEX.values()) {
                if (child.parent().equals(path)) actual.addSubcommand(child.name(), commands.get(child.path()), child.aliases());
            }
            commands.put(path, actual);
            // Removing and appending only this command changes parent usage order.
            // Restore the catalog order, including commands already materialized.
            for (Entry sibling : INDEX.values()) {
                if (sibling.parent().equals(entry.parent())) parent.getCommandSpec().removeSubcommand(sibling.name());
            }
            for (Entry sibling : INDEX.values()) {
                if (sibling.parent().equals(entry.parent())) parent.addSubcommand(sibling.name(), commands.get(sibling.path()), sibling.aliases());
            }
        } catch (ClassNotFoundException e) {
            throw new InitializationException("Command class missing: " + entry.type(), e);
        }
    }

    private static Map<String, Entry> index() {
        try (var in = LazyCommandLine.class.getResourceAsStream("/achates-commands.tsv")) {
            if (in == null) throw new InitializationException("achates-commands.tsv missing from the jar");
            Map<String, Entry> entries = new LinkedHashMap<>();
            for (String line : new String(in.readAllBytes(), StandardCharsets.UTF_8).split("\n")) {
                String[] fields = line.split("\t", -1);
                String[] aliases = fields[3].isEmpty() ? new String[0]
                        : new String(Base64.getDecoder().decode(fields[3]), StandardCharsets.UTF_8).split("\0", -1);
                String[] description = new String(Base64.getDecoder().decode(fields[4]), StandardCharsets.UTF_8).split("\0", -1);
                entries.put(fields[0], new Entry(fields[0], fields[1], Boolean.parseBoolean(fields[2]), aliases, description));
            }
            return entries;
        } catch (IOException e) {
            throw new UncheckedIOException(e);
        }
    }
}
