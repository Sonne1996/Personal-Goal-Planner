# Project tickets

This file is the planning board and ticket record. See `AGENTS.md` for the workflow. Initial roadmap tickets are deliberately small in number; split them before implementation when needed.

## Board

| ID | Title | Delivery | Learning | Dependencies |
| --- | --- | --- | --- | --- |
| PGP-001 | Establish agent, planning, and learning conventions | done | explained | None |
| PGP-002 | Initialize Git and branch workflow | done | explained | PGP-001 |
| PGP-003 | Set up application development and learning playground | backlog | pending | PGP-002 |
| PGP-004 | Build the first persistent goal-planning slice | backlog | pending | PGP-003 |
| PGP-005 | Preserve original notes and connect GitHub | done | explained | PGP-002 |

## PGP-001 — Establish agent, planning, and learning conventions

- Delivery: done
- Learning: explained; independent practice has not been demonstrated.
- Outcome: persistent instructions for agents, a simple ticket process, and a learning record.
- Scope: documentation only; no application implementation or Git initialization.
- Acceptance: `AGENTS.md` covers learning, development, tickets, branches, and versions; `TICKETS.md` provides a board and reusable template; `LEARNING.md` separates delivery from demonstrated understanding.
- Learning objective: distinguish working code from learning evidence, and understand the intended ticket-to-release workflow.
- Validation: documentation reviewed against the project specification; referenced local documents checked for existence. No runtime tests apply.
- Follow-up: PGP-002 applies the Git conventions in an actual repository.

## PGP-002 — Initialize Git and branch workflow

- Delivery: done
- Learning: explained; independent practice pending.
- Outcome: local repository with `main`, `dev`, and a clear feature-branch workflow.
- Scope: initialize Git, add appropriate ignore rules, review the initial tracked files, and establish branches with an initial commit when authorized. Remote hosting is separate and undecided.
- Acceptance:
  - `main` and `dev` exist after the initial commit.
  - Only intentional project files are tracked.
  - The user receives a short explanation of working tree, staging, commit, branch, merge, and tag using this repository.
  - Actual repository and remote state are recorded; no release tag is created for documentation alone.
- Learning objective: follow a small change from ticket branch through commit and merge, and distinguish a version from a branch.
- Exercise: practice a small documentation change on a disposable branch in a separate practice repository, then inspect its diff and history.
- Completion: initialized locally with an initial documentation/configuration commit on `main`, and `dev` at the same commit. Added ignore rules and consistent text line endings. No remote or release tag configured.
- Validation: reviewed the staged file list and diff, checked ignore rules, and verified branches and clean status after committing.
- Decisions: GitHub connection is tracked in PGP-005. The user authorized this bootstrap; standing authorization for future commits, merges, and pushes remains undecided.

## PGP-003 — Set up application development and learning playground

- Delivery: backlog
- Learning: pending
- Outcome: runnable React, Spring Boot, and PostgreSQL development setup with a documented reload workflow.
- Scope: choose compatible tool versions, project layout, migration approach, local service arrangement, and an independent playground path. Split into smaller tickets if needed.
- Acceptance:
  - Frontend and backend start using documented commands and the backend connects to PostgreSQL.
  - Source edits can be observed through a documented reload/restart workflow.
  - Playground application code stays outside this repository and uses separate data.
  - Configuration examples contain no secrets; actual local configuration and generated data are ignored.
- Learning objective: explain the role of each process and how frontend, backend, and database communicate.
- Exercise: independently recreate a small request/response flow in the playground.
- Decisions: migration tool, host versus container development processes, and whether both databases share one PostgreSQL service.

## PGP-004 — Build the first persistent goal-planning slice

- Delivery: backlog
- Learning: pending
- Outcome: create an annual plan, a category, and a binary goal, then record completion through the UI and retain it after restart.
- Scope: one small end-to-end flow; shared subgoals, recurrence, and advanced progress are later tickets.
- Acceptance:
  - The user can create and view the plan, category, and goal through React.
  - Spring Boot validates and persists the data to PostgreSQL.
  - Completion has a dated tracking entry.
  - Relevant validation and persistence checks pass.
- Learning objective: trace React input through an HTTP request, application logic, JPA persistence, and the displayed result.
- Exercise: independently implement a small related form and endpoint in the playground.
- Decisions: minimal fields, validation rules, and first-slice interface design.

## PGP-005 — Preserve original notes and connect GitHub

- Delivery: done.
- Learning: explained; independent practice pending.
- Outcome: preserve the original local README as `NOTES.md` and retain the separately created GitHub README when combining histories.
- Acceptance: original notes preserved unchanged, references updated, remote history fetched and combined without overwriting either document or rewriting published history.
- Completed locally: renamed the file and updated references; configured `origin` as `https://github.com/Sonne1996/Personal-Goal-Planner.git`.
- Resolution: the user recreated the GitHub repository using SHA-1. Fetch succeeded, and its initial commit was merged with the independent local history without conflicts or force-pushing. The GitHub README and local notes are both preserved.
- Validation: verified the original notes' Git object hash against the original README; inspected the remote file tree and README; checked the merged diff and branch history. No application tests apply.
- Learning objective: distinguish configuring a remote from fetching and merging its history.
- Exercise: inspect `git remote -v` and `git log --oneline --all --decorate`; a configured remote alone does not mean its commits are available locally.
- Handoff: publish the combined setup on `main` and `dev`, verify remote branch hashes, and continue with PGP-003. No release tag is needed for this documentation milestone.

## Template for a new ticket

### PGP-NNN — Short outcome-focused title

- Delivery: backlog
- Learning: pending
- Outcome:
- Scope and exclusions:
- Dependencies:
- Acceptance criteria:
- Learning objective:
- Independent exercise and expected result:
- Decisions or blockers:
- Validation performed:
- Completion notes and follow-ups:
