# Personal Goal Planner

A personal annual goal planner and a learning project for React, Spring Boot, and PostgreSQL.

Current state: planning documents, GitHub workflow, and a dependency-free folder skeleton. The application is not runnable yet. No application dependencies or build manifests have been added.

## Project guide

- [Project specification](PROJECT_SPECIFICATION.md): requirements, examples, and open decisions.
- [Original notes](NOTES.md): the original project idea.
- [Agent instructions](AGENTS.md): implementation and learning expectations.
- [GitHub Issues](https://github.com/Sonne1996/Personal-Goal-Planner/issues): authoritative ticket system.
- [Kanban board](https://github.com/users/Sonne1996/projects/3/views/1): Backlog → Ready → In progress → Done.
- [Ticket migration index](TICKETS.md): links from the original ticket IDs.
- [Learning record](LEARNING.md): explanations, exercises, and evidence of understanding.
- [Project structure](docs/architecture.md): folder purposes and future feature organization.
- [Development workflow](docs/development-workflow.md): issues, branches, pull requests, and CI.

## Layout

```text
.github/    Issue forms, pull request template, and Actions workflow
backend/    Java main/test source and resource directories
frontend/   React source and public-asset directories
infra/      Future container configuration
docs/       Architecture and development explanations
scripts/    Repository checks that also run in CI
```

The independent learning playground belongs outside this repository and will use separate data.

## Repository checks

With Git and PowerShell 7 available:

```powershell
pwsh -File scripts/check-repository.ps1
```

This checks Git hygiene only. Frontend/backend build and test jobs will be added during runtime setup.
