# Project structure

This is the folder skeleton for the planned application. There are no application dependencies, build manifests, running services, or implemented features yet. Build tooling, Java package names, JavaScript versus TypeScript, and migration tooling remain to be selected.

```text
backend/
  src/
    main/
      java/          Application code
      resources/     Application configuration and other bundled resources
    test/
      java/          Backend tests
      resources/     Test configuration and fixtures
frontend/
  public/            Static files served directly
  src/
    app/             Application composition, routing, and providers
    features/        Goal-planning features and their local UI logic
    components/      UI components shared by multiple features
    lib/             Shared technical helpers, such as an API client
    assets/          Images and other assets imported by source code
    styles/          Shared styling
infra/
  docker/            Future container and service configuration
docs/                Development explanations and architecture decisions
```

The empty `.gitkeep` files let Git preserve these directories. They have no runtime meaning and can be removed when real files occupy their directories.

## Organizing a feature

Build a feature through React, Spring Boot, and PostgreSQL together. For example, a goal-completion feature will eventually include its form, request handling, business rules, persistence, and relevant tests.

In the frontend, keep feature-specific components, hooks, and tests together under a directory such as `src/features/goals/`. Move code to shared folders only when several features actually need it. The folder structure does not prescribe a routing or state-management library.

In the backend, choose a root Java package when the Spring Boot application is initialized. Organize packages primarily by feature below that root. Add internal separation for HTTP handling, application behavior, domain rules, and persistence as a feature needs it. Keep business rules usable without the HTTP interface so a future MCP interface can call the same application behavior. Do not pre-create empty packages for every possible feature or architectural layer.

Tests should follow the organization of the code they exercise. The Java `main` and `test` source directories can support either Maven or Gradle; this skeleton does not choose one. Frontend test configuration will be added with its tooling.

## Database and local development

PostgreSQL is part of the intended stack, but no schema or database service has been created. Add schema migration files in the location appropriate to the selected migration tool. Keep database data and credentials outside tracked source files.

`infra/docker/` reserves a home for container configuration. It does not commit us to running every development process in a container. The reload workflow will be decided during application setup.

The learning playground will live beside this repository, with independent application code and separate database data. It can recreate the planner's schema structure when useful for practice.

## Learning exercise

Before implementing a feature, explain where you would put its form, a shared button, its backend business rule, a backend test fixture, and container configuration. Then sketch the same layout in the separate playground. Check your choices against this document and explain which files belong to the feature and which are shared. Creating the skeleton does not demonstrate that these distinctions are understood yet.
