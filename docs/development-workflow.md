# Planning and development workflow

## GitHub Issues are the ticket system

Use [GitHub Issues](https://github.com/Sonne1996/Personal-Goal-Planner/issues) for scope, acceptance criteria, dependencies, delivery status, and completion evidence. `TICKETS.md` is only a navigation and migration index. Do not maintain a second status board in Markdown.

Each new ticket uses GitHub's assigned number, such as `#6`. Legacy `PGP-001` through `PGP-005` remain in the migrated titles so old commits and learning notes still make sense. Do not allocate new PGP numbers.

For an open issue, apply exactly one delivery label:

| Label | Meaning |
| --- | --- |
| `status:backlog` | Planned but not ready to start |
| `status:ready` | Scope is clear and dependencies are satisfied |
| `status:in-progress` | Work is underway |
| `status:blocked` | A recorded blocker prevents completion |

Close an issue as completed when its acceptance criteria and relevant checks pass. Remove its delivery label when closing it. If work is abandoned, close it as not planned and explain why. Use the issue list's label filters for a simple board; a separate GitHub Project is not required for this setup.

Learning is independent of delivery. Keep one `learning:*` label: `pending`, `explained`, `practicing`, `demonstrated`, or `not-applicable`. Record the reason for the last option. A closed issue can still have practice pending. Put detailed explanations and exercise evidence in `LEARNING.md`, linked from the issue when useful.

The issue templates ask for the outcome, acceptance criteria, and learning objective. Their forms are available after the template files are on the default branch (`main`).

## From issue to change

1. Select an issue and set it to `status:in-progress`.
2. Start a branch from current `dev`, such as `feat/6-short-name`, `fix/6-short-name`, or `chore/6-short-name`.
3. Make a small change and explain the relevant concepts. Commit messages include the issue number, for example `chore: add repository checks (#6)`.
4. Open a pull request targeting `dev` and use `Refs #6` to connect it to the issue. Record actual validation and the learning exercise.
5. After checks and review, merge into `dev`. Close the issue explicitly when delivery is verified; automatic closing keywords are tied to the default branch and should not be relied on for merges into `dev`.
6. Integrate stable milestones from `dev` into `main`. Create version tags only when there is a usable application release, following `AGENTS.md`.

These conventions do not configure branch protection or grant standing permission for every future push. Follow the current task's authorization and record the actual Git state.

## Initial automation

`.github/workflows/ci.yml` runs repository checks for branch pushes, pull requests targeting `main` or `dev`, and manual dispatch. It checks out the repository on a GitHub-hosted runner and calls `scripts/check-repository.ps1`.

Run the same check locally from the repository root:

```powershell
pwsh -File scripts/check-repository.ps1
```

Git must know about new files before the checker can inspect them; review and stage them first. The checker detects whitespace errors/conflict markers in the relevant diff and tracked files that violate ignore rules. It is not a compiler, a security scanner, or an application test suite. See `scripts/README.md` for comparison rules.

No Java, Node, database, or application dependencies are installed by this workflow. Add real build and test jobs when the application's tooling is chosen. Deployment and automated releases are later work.

## Learning exercise

Open an issue, find the branch that implements it, and inspect an Actions run for that branch. Identify the event that started the run, the runner, and the command it executed. Explain why a green repository check does not yet prove the planner works.

## References

- [GitHub issue form syntax](https://docs.github.com/en/communities/using-templates-to-encourage-useful-issues-and-pull-requests/syntax-for-issue-forms)
- [Linking pull requests to issues](https://docs.github.com/en/issues/tracking-your-work-with-issues/using-issues/linking-a-pull-request-to-an-issue)
- [GitHub Actions workflow syntax](https://docs.github.com/en/actions/writing-workflows/workflow-syntax-for-github-actions)
