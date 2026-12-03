# Learning record

This record tracks understanding separately from implemented features. Agents must not infer mastery from code they generated. The playground code stays outside this repository; exercise descriptions and learning notes belong here.

Start with the [five-step learning path](README.md) for available lessons. This log preserves historical explanations and records evidence; earlier entries describe their original implementation stage. Repository file paths mentioned below are relative to the repository root.

Learning states: `pending`, `explained`, `practicing`, `demonstrated`. Use `not-applicable` only with a reason. Demonstrated means supported by the user's report or observed independent work; it does not imply permanent mastery.

## PGP-001 — Project workflow

- Status: explained in the project documents; independent practice pending.
- Concepts: a ticket describes an outcome; a branch isolates work; `dev` collects completed slices; `main` holds stable milestones; a version tag identifies a released commit. Delivery and learning have separate statuses.
- Reference: `AGENTS.md`, especially Learning workflow, Git workflow, and Versions and releases.
- Exercise: when Git is set up, describe where a new feature branch starts, where it merges, and which commit receives a release tag. Then practice a small change in a separate practice repository under PGP-002.
- Expected result: distinguish a working branch from a fixed release tag and follow the path from planned change to stable milestone.
- Evidence: no independent work or understanding claim recorded yet.
- Next step: apply these concepts during PGP-002.

## PGP-002 — Local Git foundations

- Status: explained; independent practice pending.
- Working tree: the files being edited in this folder. `git diff` shows unstaged changes.
- Staging: `git add <file>` selects content for the next commit. `git diff --cached` previews it.
- Commit: a saved snapshot of staged content with a message and identifier.
- Branch: a movable name pointing to a commit. `main` and `dev` initially point to the same bootstrap commit; new work will use ticket branches from `dev`.
- Merge: integrates one branch's work into another. No merge was needed for bootstrap.
- Tag: a named release marker attached to a commit. No version tag exists yet because there is no usable application slice.
- Remote: a separate repository location such as GitHub. Local history works without one; pushing publishes local commits to the configured remote.
- Exercise: run `git status`, `git branch`, and `git log --oneline --all --decorate` here. Predict which branches refer to the same commit, then compare the output. Practice editing, staging, and committing a small file in a separate practice repository.
- Expected result: identify the current branch, distinguish unsaved Git changes from committed history, and explain why a GitHub repository is not required for local commits.
- Evidence: no independent practice observed or reported yet.

## PGP-005 — Remote configuration versus synchronization

- Status: explained; independent practice pending.
- Concept: adding `origin` only saves a repository URL. Fetch downloads remote history; merge integrates it; push publishes local history. These are separate operations.
- Current example: the first fetch failed because local Git used SHA-1 and the original remote used SHA-256. After the user recreated the remote with SHA-1, fetching succeeded. The independent local and remote histories were combined with a merge commit; the GitHub README and original local `docs/history/original-notes.md` both remain.
- A merge commit can have two parents, preserving both histories. `--allow-unrelated-histories` was needed for this one-time bootstrap because the repositories were initialized independently; it is not part of the normal feature workflow.
- Exercise: compare `git remote -v` with `git log --oneline --all --decorate`. Check whether remote-tracking branches actually exist rather than inferring synchronization from the URL.
- Expected result: explain why a configured remote does not prove that either repository contains the other's commits.
- Evidence: no independent practice observed or reported.

## Issue #6 — GitHub planning, CI, and the project skeleton

- Issue: https://github.com/Sonne1996/Personal-Goal-Planner/issues/6
- Status: explained; independent practice pending.
- Planning: GitHub Issues now hold scope and delivery state. Legacy tickets map to issues #1–#5. Labels distinguish delivery from learning, so closing an issue does not claim the exercise has been completed.
- Structure: `backend/src/main` contains future Java application code/resources; `backend/src/test` contains tests/resources. `frontend/src/features` groups feature UI and local logic, while `components` holds genuinely shared UI. `infra/docker` is reserved for container configuration. `.gitkeep` files let Git retain empty directories and have no runtime effect.
- CI: a GitHub event starts a workflow; a hosted runner checks out the source and calls the same PowerShell script that can run locally. Current checks cover Git whitespace/conflict markers and accidentally tracked ignored files, not application behavior. No dependencies or build manifests have been added.
- References: `docs/architecture/project-structure.md`, `docs/development/workflow.md`, `.github/workflows/ci.yml`, and `scripts/README.md`.
- Exercise: locate issue #6 and its Actions run. Identify the trigger, runner, and check command. Run `pwsh -File scripts/check-repository.ps1` locally. Explain where a goal form, Java domain rule, backend test fixture, and Docker configuration would go.
- Expected result: distinguish planning, source organization, and automated checks; explain why passing CI does not yet mean a runnable planner exists.
- Evidence: no independent practice observed or reported. Runnable setup remains issue #3.

## Issue #8 — Kanban delivery stages

- Issue: https://github.com/Sonne1996/Personal-Goal-Planner/issues/8
- Board: https://github.com/users/Sonne1996/projects/3/views/1
- Status: explained; independent practice pending.
- Concept: an issue holds the work description and acceptance criteria. Its board card shows delivery Status: Backlog, Ready, In progress, or Done. Labels preserve issue-list filtering and track learning separately.
- Coordination: moving a card, changing an issue label, and closing an issue are separate operations. Agents maintain these together. A blocker uses `status:blocked` while the card stays in its current lane; no fifth stage is needed.
- Exercise: open a Backlog card and identify what would make it Ready. Then open a Done card and compare its closed issue state with its learning label. Explain why delivery can be complete while independent practice remains pending.
- Expected result: distinguish readiness, active work, delivery, and learning evidence without using Done to claim mastery.
- Evidence: no independent practice observed or reported.

## Issue #10 — PostgreSQL, Compose, ports, and volumes

- Issue: https://github.com/Sonne1996/Personal-Goal-Planner/issues/10
- Status: explained; independent practice pending.
- Concept: the image supplies PostgreSQL; Compose starts a container from it. Windows port 5433 forwards to container port 5432. The named volume preserves database files independently of the container's lifetime.
- Files: `compose.yaml`, `scripts/init-local-db.ps1`, and `docs/development/database.md`. `.env` is local and ignored; the image digest is pinned for repeatability.
- Validation: PostgreSQL 18.7 reached healthy; authenticated TCP SQL inside the container and from the existing Windows psql client through port 5433 passed. A temporary database and test row survived forced container recreation; the verification database was removed afterward. The planner database has no application tables yet.
- Important distinction: `pg_isready` tests readiness, not the correctness of credentials. `docker compose exec db psql` without `-h` uses the container's local socket. Changing initialization variables does not modify an already-initialized database.
- Exercise: find the container and volume in Docker Desktop, inspect the port mapping, stop/start the service, and explain why the database remains. Use the commands in the guide. Build the separate learning database in the next step.
- Expected result: distinguish image, container, volume, and host/container ports; explain why replacing a container is different from deleting its storage.
- Evidence: agent verification passed; no independent practice observed or reported.

## Issue #12 — Finding documentation and learning material

- Issue: https://github.com/Sonne1996/Personal-Goal-Planner/issues/12
- Status: explained; independent practice pending.
- Concept: architecture describes what is built and why its parts relate; operating guides tell you how to run it; lessons explain concepts and provide independent practice. The learning path has five setup steps and only links completed teaching material.
- References: [documentation index](../README.md), [learning path](README.md), and [database lesson](01-docker-postgresql.md).
- Exercise: find the database's current port mapping in architecture, its start command in development, and its volume explanation in the lesson. Explain why completed setup does not prove completed learning.
- Evidence: the user approved a five-step learning approach and requested separation of documentation and learning material. Independent understanding has not been demonstrated.

## Entry template

### Issue #N — Concept

- Status:
- What the feature introduced:
- Explanation and relevant code locations:
- Independent exercise:
- Expected behavior and how to check it:
- Hints, if useful:
- Evidence from the user or observed work:
- Remaining questions and next practice:
