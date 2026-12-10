import java.io.*;
import java.net.*;
import java.nio.file.*;
import java.util.*;

/** The person's answer, read 2: capabilities from the install's picocli model, hidden options included. */
public final class CliModel {
    public static boolean declares(Path lib,List<String> words) throws Exception {
        return model(lib,words).declares();
    }
    public record Model(boolean declares,boolean fixtureSelection) {}
    public static Model model(Path lib,List<String> words) throws Exception {
        if(words.isEmpty()) throw new IOException("empty command words");
        URL[] jars;
        try(var files=Files.list(lib)) {
            jars=files.filter(p -> p.toString().endsWith(".jar")).sorted().map(p -> {try{return p.toUri().toURL();}catch(Exception e){throw new IllegalArgumentException(e);}}).toArray(URL[]::new);
        }
        try(var loader=new URLClassLoader(jars,ClassLoader.getPlatformClassLoader())) {
            Class<?> api=loader.loadClass("picocli.CommandLine");
            Object command=loader.loadClass("achates.cli.Main").getMethod("commandLine").invoke(null);
            var path=new ArrayList<String>();
            for(String word:words) {
                if(word.startsWith("--")) break;
                @SuppressWarnings("unchecked") var children=(Map<String,Object>)api.getMethod("getSubcommands").invoke(command);
                Object child=children.get(word);
                if(child==null) break;
                var identities=Collections.newSetFromMap(new IdentityHashMap<Object,Boolean>());
                for(Object value:children.values()) {
                    Object spec=api.getMethod("getCommandSpec").invoke(value);
                    var names=new ArrayList<String>();
                    names.add((String)spec.getClass().getMethod("name").invoke(spec));
                    names.addAll(List.of((String[])spec.getClass().getMethod("aliases").invoke(spec)));
                    if(names.contains(word)) identities.add(value);
                }
                if(identities.size()!=1) throw new IOException("subcommand names more than one command: "+word);
                path.add(word); command=child;
            }
            if(path.isEmpty()) return new Model(false,false);
            // Main's router materializes models at parse time. Parsing names never executes a command.
            Object root=loader.loadClass("achates.cli.Main").getMethod("commandLine").invoke(null);
            try { api.getMethod("parseArgs",String[].class).invoke(root,(Object)path.toArray(String[]::new)); }
            catch(java.lang.reflect.InvocationTargetException e) {
                if(!loader.loadClass("picocli.CommandLine$ParameterException").isInstance(e.getCause())) throw e;
            }
            command=root;
            for(String word:path) {
                @SuppressWarnings("unchecked") var children=(Map<String,Object>)api.getMethod("getSubcommands").invoke(command);
                command=children.get(word); if(command==null) throw new IOException("materialized subcommand missing: "+word);
            }
            Object spec=api.getMethod("getCommandSpec").invoke(command);
            @SuppressWarnings("unchecked") var positionals=(List<Object>)spec.getClass().getMethod("positionalParameters").invoke(spec);
            boolean fixtureSelection=false;
            for(Object positional:positionals) {
                String[] description=(String[])positional.getClass().getMethod("description").invoke(positional);
                if(description.length>0 && description[0].startsWith("Fixture files or directories")) fixtureSelection=true;
            }
            @SuppressWarnings("unchecked") var options=(List<Object>)spec.getClass().getMethod("options").invoke(spec);
            var declared=new HashSet<String>();
            for(Object option:options) declared.addAll(List.of((String[])option.getClass().getMethod("names").invoke(option)));
            // A non-option word immediately after the subcommand is a positional value; it is not another subcommand.
            // If the line supplied a subcommand absent from the model, its next word must not be accepted as a positional.
            if(path.size()<words.size() && !words.get(path.size()).startsWith("--")) {
                @SuppressWarnings("unchecked") var children=(Map<String,Object>)api.getMethod("getSubcommands").invoke(command);
                if(!children.isEmpty()) return new Model(false,fixtureSelection);
            }
            for(String word:words) if(word.startsWith("--") && !declared.contains(word)) return new Model(false,fixtureSelection);
            return new Model(true,fixtureSelection);
        }
    }
    public static void main(String[] args) {
        try {
            if(args.length<2) throw new IOException("takes install-lib and command words");
            boolean yes=declares(Path.of(args[0]),Arrays.asList(args).subList(1,args.length));
            System.out.println(yes ? "declared" : "B-only");
            if(!yes) System.exit(1);
        } catch(Throwable e) { System.err.println("STOP: install command model: "+e); System.exit(2); }
    }
}
