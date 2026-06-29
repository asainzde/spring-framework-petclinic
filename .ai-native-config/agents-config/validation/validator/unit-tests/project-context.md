# Validator Context — Unit Tests (Runner)

## Environment Requirements

- Java 17+ (`java -version`)
- Maven wrapper present and executable (`./mvnw` at project root)
- No external services required — H2 in-memory DB is used automatically for service tests

## Script

`.ai-native-config/agents-config/validation/validator/unit-tests/validate.sh` — runs the project's unit test suite.
Execute it as a black box; do not read it or replicate its steps manually.

## Passing Result

Exit code 0. Maven output ends with `BUILD SUCCESS`.

## Failure Classification

| Pattern in output | Condition | Fixable |
|---|---|---|
| `Tests run: N, Failures: M, Errors: P` where M or P > 0 | `test_failures` | yes |
| `COMPILATION ERROR` or `error: cannot find symbol` | `test_failures` | yes |
| `package tools.jackson does not exist` | `test_failures` | yes |
| `No such file or directory` / `mvnw: not found` | `env_error` | no |
| `Could not resolve dependencies` / Maven repo network error | `env_error` | no |
| `java.lang.OutOfMemoryError` | `blocked_needs_human` | no |
| `BUILD FAILURE` with no test failures and no compilation errors | `env_error` | no |

## Project-Specific Notes

- Test naming: files MUST end in `*Tests.java` (plural with 's') — `*Test.java` is silently ignored by Surefire
- Service tests extend `AbstractClinicServiceTests`; three concrete subclasses activate `jpa`, `jdbc`, `spring-data-jpa` profiles
- Web tests use `@SpringJUnitWebConfig` with Mockito mock of `ClinicService` — no real DB access
- Spring XML config files for tests may live in `src/test/java/` alongside the test class
- JUnit: JUnit Jupiter 6.0.2 (JUnit 6, not JUnit 5)
- Framework: Spring Framework 7.0.x (NOT Spring Boot)
- All `@Transactional` service test methods auto-rollback — no teardown scripts needed
