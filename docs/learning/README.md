# Five-step learning path

We build the environment in five small steps. For each step, explain the purpose before implementation, inspect a real result, then provide an independent exercise. Working code and demonstrated understanding are separate outcomes.

| Step | What we build | What to understand | Current position |
| --- | --- | --- | --- |
| 1. Docker and PostgreSQL | The planner's database container and persistent volume | Image, container, Compose, ports, volumes, and readiness | [Lesson available](01-docker-postgresql.md); setup verified, independent practice pending |
| 2. Separate learning environment | Independent playground folder and database | Isolation of code, ports, credentials, and data; why equivalent schemas do not mean shared data | Planned; next implementation step |
| 3. Java and Spring Boot | Minimal backend and database connection | Java's role, Spring Boot startup, configuration, requests, and persistence boundaries | Planned |
| 4. React | Minimal frontend with automatic development updates | Components, props, state, rendering, and the development server | Planned |
| 5. Connect the application | One small browser → backend → database flow | Request/response data flow, validation, persistence, and how to verify it | Planned |

The steps provide the initial foundation. Product features then continue vertically across frontend, backend, and database. This path is not a second ticket board: implementation scope and delivery status live in [setup issue #3](https://github.com/Sonne1996/Personal-Goal-Planner/issues/3) and its individual step issues.

## How to use a lesson

1. Read its goal and the explanation of why the setup works.
2. Inspect the referenced files and running behavior.
3. Try the exercise yourself; use hints before asking for a complete solution.
4. Compare your result with the expected behavior.
5. Record actual evidence in [progress.md](progress.md). An agent must not mark understanding as demonstrated merely because it implemented the feature.

Future steps get their own lessons when the relevant setup is concrete. There are no empty lesson files that imply those steps are ready.

## Available material

- [Step 1: Docker and PostgreSQL](01-docker-postgresql.md)
- [Repository, Git, and workflow practice](repository-basics.md)
- [Learning progress and historical explanations](progress.md)

For commands you already understand, use the [development guides](../README.md). For the system's current structure and decisions, use [architecture documentation](../architecture/project-structure.md).
