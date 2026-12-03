# Step 1: Docker and PostgreSQL

Setup verified in [issue #10](https://github.com/Sonne1996/Personal-Goal-Planner/issues/10). Independent practice is still pending. The planner database is running; the separate learning database comes in step 2.

## Goal

Explain how PostgreSQL can run without installing the server directly on Windows, and why its data can survive replacing its container.

## Understand the pieces

| Concept | Meaning in this project |
| --- | --- |
| Image | The packaged PostgreSQL template downloaded by Docker; its digest identifies the selected image |
| Container | An instance started from that template, running the database server |
| Compose | A file describing the service, configuration, ports, storage, and health check so the setup is repeatable |
| Port mapping | Windows `127.0.0.1:5433` forwards to PostgreSQL's port `5432` inside the container |
| Volume | Docker-managed storage independent of the disposable container filesystem |
| Health check | `pg_isready` checks that the server accepts connections; it does not prove that application credentials or queries work |

For the earlier `hello-world` check, the CLI asked the engine to obtain an image and run a container. PostgreSQL follows the same model but stays running and needs persistent data storage.

## Read the real configuration

Open [compose.yaml](../../compose.yaml) and identify these sections:

- `name` groups the resources as `goal-planner`.
- `services.db` names the database service.
- `environment` supplies the initial database, user, and locally generated password.
- `ports` distinguishes the Windows address/port from the container port.
- `volumes` attaches database storage outside the container lifecycle.
- `healthcheck` supplies a readiness check.

The actual resource names and design choices are recorded in [local environments](../architecture/local-environments.md). Start, connection, and troubleshooting commands have one home in the [database operating guide](../development/database.md).

The local `.env` file is ignored by Git. The initialization script generates it once and does not overwrite it. PostgreSQL uses these initialization values when its data directory is empty: changing a password in `.env` afterward does not change the existing database role.

## Guided inspection

From a new terminal in the repository root, run:

```powershell
docker compose ps
docker compose exec db psql -U planner -d planner
```

Inside psql:

```sql
SELECT current_database(), current_user;
```

Expected result: database `planner`, user `planner`. Exit psql with `\q`.

This psql command uses a local socket inside the container, not Windows port 5433. During setup, a separate authenticated Windows connection was verified as well. Distinguishing those two checks helps avoid assuming that one successful command verifies every connection path.

## Independent exercise

1. Find `goal-planner` → `db` in Docker Desktop, then find the `goal-planner_postgres-data` volume.
2. Compare the port shown by `docker compose ps` with the mapping in Compose.
3. Predict what will remain when you stop the service.
4. Run `docker compose stop db`, then `docker compose up -d --wait db`.
5. Repeat the SQL query above and explain why the database remains.

Expected result: the service returns to healthy, the database is still `planner`, and the volume still exists. Do not add `--volumes` to a removal command as part of this exercise.

The agent also verified a stronger persistence case during setup: a test row survived creating a replacement container. That temporary verification database was removed. Your exercise is separate from that agent verification.

## Check your understanding

- Which part is the template, and which part is the running instance?
- Why can Windows use port 5433 while PostgreSQL listens on 5432?
- Why does replacing a container not necessarily delete its data?
- Why is a volume not the same thing as a backup?
- What does a healthy container still fail to tell us about an application's database connection?

Record your actual result or remaining questions in [progress.md](progress.md). Next comes a separate database for independent practice, not a copy that shares this volume.
