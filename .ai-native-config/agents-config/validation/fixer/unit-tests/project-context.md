# Fixer Context — Unit Tests

## Fix Strategies

- **Compilation errors**: Fix the source file named in the error message. Check imports, method
  signatures, and type mismatches. Common pitfalls:
  - Using `com.fasterxml.jackson` instead of `tools.jackson` (Jackson 3.x)
  - Missing `@NotNull`/`@NotBlank` import from `jakarta.validation` (not `javax.validation`)
  - New beans not declared in the Spring XML config file — they are not auto-configured

- **Test assertion failures**: Read the failing test class. Fix the *implementation* to match the
  assertion — do not change tests to pass a broken implementation.

- **Missing Spring bean / `NoSuchBeanDefinitionException`**: New repository or service beans must
  be declared in `src/main/resources/spring/business-config.xml` (or `mvc-core-config.xml` for
  web layer). They are not auto-detected unless added to the appropriate `<context:component-scan>`.

- **Profile-specific failures**: If a test uses `@ActiveProfiles("jdbc")` or `@ActiveProfiles("spring-data-jpa")`,
  ensure the correct implementation exists in `repository/jdbc/` or `repository/springdatajpa/`.

- **Test XML config not found**: Spring XML config files for tests may live in `src/test/java/`
  alongside the test class (the pom declares that directory as a test resource source) — check there
  if `classpath:` lookups fail.

## Compile Check Command

```bash
./mvnw compile -q
```

## Constraints

- Do NOT modify test files unless the test itself is clearly wrong (logic error, not assertion style)
- Do NOT add `@SpringBootApplication` or any Spring Boot annotations
- Do NOT change `pom.xml` dependencies without strong justification
- Do NOT rename test classes to avoid failures — fix the implementation
- Do NOT use `com.fasterxml.jackson` coordinates (Jackson 3.x uses `tools.jackson`)
- Test classes MUST end in `*Tests.java` (plural) — Surefire silently ignores `*Test.java`

## Project-Specific Notes

- Source files: `src/main/java/org/springframework/samples/petclinic/`
- Test files: `src/test/java/org/springframework/samples/petclinic/`
- Spring XML config (main): `src/main/resources/spring/`
- Spring XML config (tests): may be in `src/test/java/` alongside the test class
- Framework: Spring Framework 7.0.x (NOT Spring Boot)
- JUnit: JUnit Jupiter 6.0.2 (JUnit 6)
- Service tests extend `AbstractClinicServiceTests`; concrete subclasses use `@ActiveProfiles`
- Web tests use `@SpringJUnitWebConfig` + Mockito mock of `ClinicService` — no real DB access
- All `@Transactional` service test methods auto-rollback — no cleanup scripts needed
