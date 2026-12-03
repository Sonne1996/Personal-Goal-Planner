# Local environments

## Implemented: planner database

The root [Compose file](../../compose.yaml) defines one PostgreSQL service. It does not yet start a frontend or backend.

| Element | Current configuration |
| --- | --- |
| Compose project | `goal-planner` |
| Service | `db` |
| Image | Official PostgreSQL 18 Bookworm, pinned by digest in Compose |
| Windows endpoint | `127.0.0.1:5433` |
| Container endpoint | Port `5432`; hostname `db` for future services on its Compose network |
| Database and initial role | `planner`; initial development administrator |
| Credentials | Generated in ignored root `.env` by `scripts/init-local-db.ps1` |
| Persistent storage | Named volume `goal-planner_postgres-data`, mounted at `/var/lib/postgresql` |
| Readiness | `pg_isready -U planner -d planner` |

The volume path matches the official PostgreSQL 18 image, which stores a versioned data directory below it. Database files are managed by Docker and are not stored in Git. Image pinning makes the selected image repeatable; it does not replace a database backup or upgrade plan.

The Windows port is bound to loopback for local development. A backend on the same Compose network will use `db:5432`; a process on Windows uses `127.0.0.1:5433`. The initial database administrator is a development setup choice; the application role is still to be decided when Spring Boot is connected.

There are no application tables or migrations yet. Setup verification used a temporary database, confirmed persistence after container replacement, and removed that temporary database afterward.

## Planned: independent learning environment

The learning playground will live in a separate folder beside this repository. It will have its own code, Compose project name, database volume, and Windows ports. Exact values are chosen during step 2 of the [learning path](../learning/README.md).

Equivalent database schemas may be recreated for practice, but the two environments must not share database storage. Learning code is not kept in the planner Git repository. Frontend/backend reload configuration and database migration tooling remain open decisions.

## Related documents

- [Database operating guide](../development/database.md): start, connect, stop, and troubleshoot.
- [Docker and PostgreSQL lesson](../learning/01-docker-postgresql.md): concepts and independent exercise.
- [Project specification](project-specification.md): intended product and unresolved requirements.
- [Official PostgreSQL image](https://hub.docker.com/_/postgres): initialization and storage behavior.
