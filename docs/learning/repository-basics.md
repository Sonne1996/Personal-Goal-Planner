# Repository and workflow practice

These exercises support all five setup steps. The [workflow reference](../development/workflow.md) defines the project conventions; the [progress record](progress.md) preserves earlier Git explanations and practice status.

## Find where code belongs

Read [project structure](../architecture/project-structure.md). Identify where you would put:

- A goal form and its feature-specific UI logic.
- A button used by several features.
- A backend business rule and its test.
- A backend test fixture.
- Container build configuration.

Explain which files belong to a feature and which are shared. Sketch the same arrangement in the independent playground when that folder exists. Creating folders alone is not evidence of understanding their roles.

## Follow work through GitHub

Open an issue from its [Kanban card](https://github.com/users/Sonne1996/projects/3/views/1) and compare its board Status, issue state, and learning label. Explain why Done can coexist with pending practice.

For a completed issue, find its pull request and Actions run. Identify the event that started the run, the runner, and the commands executed. Explain why a green configuration check does not establish application correctness.

## Inspect Git locally

```powershell
git status
git branch
git log --graph --oneline --all --decorate
```

Identify the current branch and which commits are shared by `main` and `dev`. Practice editing, staging, and committing a small file in a separate practice repository. Do not change planner history just to create an exercise.

Expected result: distinguish an issue's requested outcome, a branch's changes, a pull request's integration, and an Actions run's checks. Record independent evidence or questions in [progress.md](progress.md).
