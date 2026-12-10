import java.nio.file.*;

/**
 * The twentieth note's measured stand-in: a JVM started as MC2's commands are (environment from nothing, a private HOME and
 * TMPDIR), which writes into its user.home as its mode says.
 *   none | top | deep | inplace | mode | agent <vendor>
 */
public final class Plant {
    public static void main(String[] args) throws Exception {
        Path home = Path.of(System.getProperty("user.home"));
        System.out.println("  stand-in: HOME=" + System.getenv("HOME") + " user.home=" + home + " mode=" + args[0]);
        switch (args[0]) {
            case "none" -> { }
            case "top" -> Files.writeString(home.resolve("zh-plant-top"), "plant\n");
            case "deep" -> Files.writeString(home.resolve("zh-plant-dir/a/b"), "plant\n");
            case "inplace" -> Files.writeString(home.resolve("zh-plant-file"), "wxyz");
            case "mode" -> Files.setPosixFilePermissions(home.resolve("zh-plant-mode"), java.nio.file.attribute.PosixFilePermissions.fromString("rw-------"));
            case "agent" -> Files.writeString(home.resolve("." + args[1]).resolve("zh-plant-agent"), "plant\n");
            default -> throw new IllegalArgumentException(args[0]);
        }
    }
}
