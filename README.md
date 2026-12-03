# Personal Goal Planner

A personal annual goal planner and a learning project for React, Spring Boot, and PostgreSQL.

Current state: planning documents, GitHub workflow, frontend/backend folder skeletons, and a working PostgreSQL Docker Compose service. The application itself is not runnable yet; React and Spring Boot dependencies and build manifests have not been added.

## Project guide

- [Documentation index](docs/README.md): architecture, operating guides, and project history.
- [Five-step learning path](docs/learning/README.md): Docker/PostgreSQL → learning environment → Spring Boot → React → integration.
- [Local database guide](docs/development/database.md): start, connect, stop, and troubleshoot.
- [Agent instructions](AGENTS.md): implementation and learning expectations.
- [GitHub Issues](https://github.com/Sonne1996/Personal-Goal-Planner/issues): authoritative ticket system.
- [Kanban board](https://github.com/users/Sonne1996/projects/3/views/1): Backlog → Ready → In progress → Done.

## Layout

```text
.github/    Issue forms, pull request template, and Actions workflow
compose.yaml Planner database service and persistent volume
backend/    Java main/test source and resource directories
frontend/   React source and public-asset directories
infra/      Future container configuration
docs/
  architecture/ Requirements, structure, and environment design
  development/  Operating guides and contribution workflow
  learning/     Five-step learning path, lessons, and progress
  history/      Original notes and legacy ticket references
scripts/    Repository checks that also run in CI
```

The independent learning playground belongs outside this repository and will use separate data.

## Repository checks

With Git and PowerShell 7 available:

```powershell
pwsh -File scripts/check-repository.ps1
```

This script checks Git hygiene only. CI also validates the database Compose configuration. Frontend/backend build and test jobs will be added during runtime setup.
