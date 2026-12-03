# Step 1: the planner database

This step starts only PostgreSQL. React, Spring Boot, application tables, migrations, and the independent learning database come later under issue #3. The concrete database setup is tracked in issue #10.

Docker Desktop must be running with Linux containers. Use a new PowerShell terminal after installing Docker so that `docker` and its credential helper are on PATH. Run the following commands from the repository root.

## Start and inspect

```powershell
pwsh -File scripts/init-local-db.ps1
docker compose config --quiet
docker compose up -d --wait db
docker compose ps
```

The script creates `.env` with a random password, and leaves an existing `.env` unchanged. Git ignores this file. `.env.example` documents the required variable but intentionally contains no working password.

`config --quiet` validates the resolved Compose configuration without displaying the password. `up` creates or starts the database; `-d` runs it in the background, and `--wait` waits for its health check. In Docker Desktop, look for project **goal-planner** and its **db** service.

## What the Compose file means

| Setting | Purpose |
| --- | --- |
| `name: goal-planner` | Groups this environment's container, network, and volume |
| `services.db` | Names the database service; a future backend on the same Compose network can use hostname `db` |
| `image` | Uses the official PostgreSQL 18 Debian Bookworm image, pinned by digest so a later pull resolves to the same image |
| `environment` | Gives the image its initial database name, user, and password |
| `127.0.0.1:5433:5432` | Windows loopback address, Windows port, then container port |
| `postgres-data:/var/lib/postgresql` | Attaches persistent storage at the correct parent path for PostgreSQL 18 |
| `healthcheck` | Uses `pg_isready` to check that the server accepts connections |

An **image** is the packaged template. A **container** is an instance created from it. A **volume** stores data outside the container's disposable filesystem. A **port mapping** connects a Windows address to the container's listening port.

The volume is named `goal-planner_postgres-data` by Compose. It lives in Docker-managed storage, not in the Git repository. Recreating the container reattaches this volume. A named volume is persistent storage, not a backup.

The future learning environment will use a different Compose project, volume, and Windows port. Do not share this database's volume with it. No learning environment is created by this step.

## Connect

For a Windows database client, use:

- Host: `127.0.0.1`
- Port: `5433`
- Database: `planner`
- User: `planner`
- Password: the value in your local `.env`

The initial `planner` role is the development database administrator created by the official image. A restricted application role will be considered when connecting Spring Boot; this is not a production deployment configuration.

For an interactive SQL session using the client already in the container:

```powershell
docker compose exec db psql -U planner -d planner
```

Then run `SELECT current_database(), current_user;`. Exit with `\q`. This command uses a local socket inside the container; it does not test Windows-port access or password authentication. The initial setup separately verifies authenticated TCP access and the Windows port.

The health check only indicates server readiness; it does not prove an application's credentials or queries work.

## Stop, start, and preserve data

```powershell
docker compose stop db
docker compose up -d --wait db
```

Stopping the container preserves its data. `docker compose down` removes this project's containers and network but retains its named volume. Adding `--volumes` would delete database storage; that is not part of the normal workflow.

The initialization variables apply when the data directory is empty. Editing `.env` afterward does not change an existing PostgreSQL role's password. Keep the original credentials; deliberate password changes require a database operation as well.

The image digest is pinned intentionally. Updating PostgreSQL requires an explicit image update and validation. A major version upgrade also needs a database migration plan; changing the image tag alone is insufficient. Switching Docker Desktop backends uses a separate storage environment, so the same named volume in another backend is not this volume.

## Independent exercise

1. Find the `db` container and `goal-planner_postgres-data` volume in Docker Desktop.
2. Run `docker compose ps` and compare its port mapping with the table above.
3. Stop and restart the service with the commands above.
4. Explain why the database still exists and why the Windows port differs from the container port.

Expected result: the service returns to healthy and `SELECT current_database();` still returns `planner`. The independent learning database is the next step; exercise completion has not been assumed.

## References

- [Official PostgreSQL image: initialization and PostgreSQL 18 volume path](https://hub.docker.com/_/postgres)
- [Docker Compose project names](https://docs.docker.com/compose/how-tos/project-name/)
- [PostgreSQL readiness check](https://www.postgresql.org/docs/18/app-pg-isready.html)
