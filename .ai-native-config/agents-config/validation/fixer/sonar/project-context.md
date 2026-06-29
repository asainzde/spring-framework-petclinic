# Fixer Context — SonarQube Static Analysis

## Fix Strategies

Fix all open BLOCKER/CRITICAL issues. Fix BLOCKERs before CRITICALs.

### java:S1192 — String literal duplication
Introduce `private static final String CONSTANT_NAME = "value"` and replace all occurrences.

### java:S1068 — Unused private fields
Remove the field if unused, or add a getter/setter if it is intentionally present and needed.

### java:S2095 — Resources should be closed
Wrap resources in try-with-resources: `try (Resource r = new Resource()) { ... }`.

### java:S1118 — Utility classes should not have public constructors
Add a private no-arg constructor: `private EntityUtils() { }`.

### java:S112 — Generic exceptions should not be thrown or caught
Replace `throw new Exception(...)` with a specific exception type.
Replace `catch (Exception e)` with specific exception types where possible.

### java:S2629 — Logging args should not require eager evaluation
Replace `log.debug("msg " + variable)` with `log.debug("msg {}", variable)`.

### java:S3457 — Printf-style format strings
Fix format string argument count or type to match the format specifier.

### java:S4042 — Path.toFile() should not be used
Use `Files` API instead of converting `Path` to `File`.

### java:S106 — Standard outputs should not be used directly to log anything
Replace `System.out.println(...)` / `System.err.println(...)` with proper logging via SLF4J.

## Compile Check Command

```bash
./mvnw compile -q
```

If tests may be affected (method signature or API changes):
```bash
./mvnw test -q
```

## Constraints

- Do NOT add `@SuppressWarnings("...")` or `//NOSONAR` unless there is a documented false-positive reason
- Do NOT add Spring Boot annotations or dependencies
- Do NOT change `pom.xml` Jackson coordinates from `tools.jackson` to `com.fasterxml.jackson`
- Do NOT modify Spring XML config files to work around code issues — fix the Java code
- Do NOT use `javax.validation` — this project uses `jakarta.validation`

## Project-Specific Notes

- Language: Java 17, Spring Framework 7.0.x (NOT Spring Boot)
- Source files: `src/main/java/org/springframework/samples/petclinic/`
- Spring XML config: `src/main/resources/spring/` (intentionally not in `WEB-INF/`)
- Test files: `src/test/java/` — test classes must end in `*Tests.java` (plural with 's')
- Jackson 3.x uses `tools.jackson` groupId — do NOT change to `com.fasterxml.jackson`
- JUnit: JUnit Jupiter 6.0.2 (JUnit 6)
- No Lombok or annotation processors — no generated code directories to exclude
