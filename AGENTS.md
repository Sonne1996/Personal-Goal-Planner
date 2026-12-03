# Agent instructions

## Purpose and sources

This project has two equal goals: build a useful personal goal planner and help the user learn React, Spring Boot, and databases. Delivering code without supporting understanding does not satisfy the project goal.

Before working, read this file, `PROJECT_SPECIFICATION.md`, the relevant ticket in `TICKETS.md`, and relevant entries in `LEARNING.md`. Read `NOTES.md` for the original vision when needed. The specification distinguishes confirmed requirements from proposals and open questions; do not silently turn proposals into requirements. Current explicit user instructions take precedence over these project conventions.

Keep these files current when decisions change. Do not claim planned features are implemented.

## Learning workflow

- Work in small, understandable feature slices. Avoid implementing several major features at once unless requested.
- Before a substantial implementation, identify the feature's learning objective and briefly explain the approach and why it fits. Ask about consequential unresolved product behavior; make routine implementation choices independently and explain them.
- Introduce one or a few relevant concepts at a time. Connect explanations to the actual code and the user's existing knowledge. Explain unfamiliar terms plainly.
- Implement the authorized work and run appropriate checks. Do not make every step depend on a quiz or approval.
- After implementation, explain what changed, trace the relevant data flow, and point to a few useful code locations. Include how to run or inspect the feature.
- Provide a small exercise to recreate or modify the concept independently in the separate playground. State the expected behavior and a way to check it. Prefer hints before a full solution unless the user asks for one.
- Record the concept, exercise, and learning status in `LEARNING.md`. Only record understanding or independent completion when supported by the user's report or observed work. Code being complete is not evidence that learning is complete.
- If learning is pending, say so. Offer a focused next exercise before moving to another major topic, but follow an explicit request to continue implementation.
- Scale explanations to the change. Small typo fixes do not need artificial lessons. Do not repeatedly teach concepts already demonstrated unless useful or requested.

## Implementation principles

- Use Java/Spring Boot, React, Tailwind CSS, and PostgreSQL. JPA is the intended mapping approach; migration tooling remains undecided.
- Develop vertically: interface, backend behavior, persistence, and relevant validation for one feature at a time. Do not revert to a RAM-only initial product.
- Keep domain rules testable and separate from HTTP or future MCP interface details. Favor simple, readable code over speculative frameworks and abstractions.
- Preserve the distinction between progress-contributing subgoals and supporting links. Shared subgoals must not become independent duplicate records.
- Resolve aggregation and recurrence rules before implementing affected behavior. Do not invent numerical links between unrelated measurements.
- Run checks appropriate to the change. Test meaningful domain boundaries, persistence behavior, and user flows; do not add tests solely to mirror implementation. Report checks actually run and any remaining limits.
- Keep secrets, generated artifacts, dependencies, local database data, and playground code out of Git. Add suitable ignore rules when creating the application setup.
- The playground lives outside this repository. Planner and playground data must be separate; equivalent schema structures are allowed. Follow environment permissions when writing outside the workspace.

## Ticket workflow

Use `TICKETS.md` as the simple local planning system. Do not introduce an external ticket service unless requested.

- Give tickets stable sequential IDs: `PGP-001`, `PGP-002`, and so on. Never reuse an ID.
- Before substantial work, create or select a ticket with a concrete outcome, scope, acceptance criteria, and learning objective. A clear user request authorizes creating the corresponding ticket without another permission step.
- Keep one implementation ticket active at a time by default. Split work that would introduce too many concepts or unrelated changes.
- Delivery states: `backlog`, `ready`, `in-progress`, `blocked`, `done`. Record the reason for a blocked ticket.
- Track learning separately: `pending`, `explained`, `practicing`, `demonstrated`, or `not-applicable` with a reason. A delivered feature may still have pending practice; keep that visible.
- Mark delivery done only when acceptance criteria are met, relevant checks are recorded, and the explanation/exercise is recorded where applicable. Record unresolved follow-ups as tickets rather than hiding them.
- Keep completed tickets for history. Update the board and detailed ticket together.

## Git workflow

Target structure:

- `main`: stable, verified milestones and releases.
- `dev`: integration branch for completed feature slices.
- `feat/PGP-001-short-name`, `fix/PGP-001-short-name`, or `docs/PGP-001-short-name`: short-lived branches created from `dev` for a ticket. Use the actual ticket ID.

Inspect Git status and the current branch before edits and Git operations. Preserve unrelated user changes. Do not reset, discard, or rewrite existing work to obtain a clean tree.

Normal flow: ticket branch -> checks and review of diff -> `dev` -> release checks -> `main` -> annotated version tag. Use ordinary merges; avoid routine rebasing of shared history. No dedicated release branches are needed initially. Urgent fixes started from `main` must also be merged into `dev`.

Use focused commits such as `feat(PGP-004): add manual goal completion`. Keep ticket and learning documentation alongside the related change. Do not commit secrets or unrelated files.

Branch creation and local edits are part of authorized implementation. Commit, merge, tag, and push when requested or covered by explicit standing authorization; do not assume a coding request includes publication or release. Prepare a concrete diff and checks before seeking any necessary approval. Never force-push, delete remote branches, or rewrite published tags without explicit authorization.

The local repository was initialized under PGP-002 with `main` and `dev`. PGP-005 connects `origin` to `https://github.com/Sonne1996/Personal-Goal-Planner.git` and combines the local history with the GitHub README. Both repositories use SHA-1. No release tag was created for this documentation setup. Inspect the actual Git state rather than assuming it still matches this setup.

## Versions and releases

- Use `MAJOR.MINOR.PATCH` versions and matching annotated tags such as `v0.1.0`.
- Start with `0.1.0` for the first usable vertical slice, not for documentation alone.
- During `0.x`, increment the minor version for a usable feature milestone or breaking change; increment patch for compatible fixes. Explain breaking changes in the changelog.
- Reserve `1.0.0` for an explicitly agreed usable baseline. After that, major versions represent incompatible changes, minor versions compatible features, and patch versions compatible fixes.
- On the first release, create `CHANGELOG.md` and choose a single authoritative version location appropriate to the actual application layout. Keep backend/frontend release metadata consistent if both carry a version.
- Before releasing, verify the intended changes, required tests, version metadata, changelog, and Git status. Tag the released commit on `main`; never move an existing published tag.

## Handoff

Finish substantial work with a concise account of the outcome, checks, learning concept and exercise, remaining questions, and actual Git state. Keep durable project context in the tracked documents so another agent can continue without relying on chat history.
