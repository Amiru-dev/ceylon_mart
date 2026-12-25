package util;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Minimal .env loader. Values are read from the .env file in the working
 * directory (or its parent directory) once at startup. Real OS environment
 * variables take precedence over .env values.
 */
public final class Env {

    private static final Map<String, String> VALUES = new HashMap<>();

    static {
        Path envFile = null;
        Path current = Paths.get(".env");
        if (Files.isRegularFile(current)) {
            envFile = current;
        } else {
            Path parent = Paths.get("..", ".env");
            if (Files.isRegularFile(parent)) {
                envFile = parent;
            }
        }

        if (envFile != null) {
            try {
                List<String> lines = Files.readAllLines(envFile, StandardCharsets.UTF_8);
                for (String line : lines) {
                    String trimmed = line.trim();
                    if (trimmed.isEmpty() || trimmed.startsWith("#")) {
                        continue;
                    }
                    if (trimmed.startsWith("export ")) {
                        trimmed = trimmed.substring("export ".length()).trim();
                    }
                    int eq = trimmed.indexOf('=');
                    if (eq <= 0) {
                        continue;
                    }
                    String key = trimmed.substring(0, eq).trim();
                    String value = trimmed.substring(eq + 1).trim();
                    if (value.length() >= 2) {
                        char first = value.charAt(0);
                        char last = value.charAt(value.length() - 1);
                        if ((first == '"' && last == '"') || (first == '\'' && last == '\'')) {
                            value = value.substring(1, value.length() - 1);
                        }
                    }
                    VALUES.put(key, value);
                }
            } catch (IOException e) {
                System.err.println("Warning: could not read " + envFile.toAbsolutePath() + ": " + e.getMessage());
            }
        }
    }

    private Env() {
    }

    /**
     * Returns the real environment variable if set, otherwise the value from
     * .env, or null if neither defines the key.
     */
    public static String get(String key) {
        String value = System.getenv(key);
        if (value != null) {
            return value;
        }
        return VALUES.get(key);
    }

    /**
     * Same as get(key), but falls back to defaultValue when the value is
     * missing or blank.
     */
    public static String get(String key, String defaultValue) {
        String value = get(key);
        return (value == null || value.isBlank()) ? defaultValue : value;
    }
}
