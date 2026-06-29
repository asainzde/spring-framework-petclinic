# Sonar Planner Context — spring-framework-petclinic

## SonarCloud Project

- **Project key**: `spring-petclinic_spring-framework-petclinic`
- **Organization**: `spring-petclinic`
- **Host**: `https://sonarcloud.io`
- **Language**: Java 17
- **Source root**: `src/main/java/`
- **Test root**: `src/test/java/`

## Maven Analysis Command

```bash
./mvnw -B verify org.sonarsource.scanner.maven:sonar-maven-plugin:sonar \
  -Dmaven.test.skip=true \
  -Dsonar.projectKey=spring-petclinic_spring-framework-petclinic \
  -Dsonar.organization=spring-petclinic \
  -Dsonar.host.url="${SONARQUBE_URL}" \
  -Dsonar.token="${SONARQUBE_TOKEN}"
```

For targeted analysis of specific files (when fixing a specific rule):
```bash
./mvnw clean verify sonar:sonar \
  -Dmaven.test.skip=true \
  -Dsonar.inclusions=<file_path> \
  -Dsonar.token="${SONARQUBE_TOKEN}" \
  -Dsonar.host.url="${SONARQUBE_URL}"
```

## Coverage Report

JaCoCo XML report is generated at `target/site/jacoco/jacoco.xml` during the `verify` phase (`prepare-package` → `report`).

## Pipeline Policy

- Focus exclusively on **new code** issues (`inNewCodePeriod=true`)
- Discard overall/legacy code issues
- BLOCKER and CRITICAL severity issues block the pipeline

## Known Context

- This is a demo/reference application — some violations may exist in existing code; focus only on new-code violations
- No Lombok, MapStruct, or code generators — no generated source directories to exclude
- Jackson 3.x uses `tools.jackson` groupId — this is intentional, not a violation
