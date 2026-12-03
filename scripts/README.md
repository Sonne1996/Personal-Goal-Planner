# Repository checks

Run from the repository root with PowerShell 7 and Git:

```powershell
pwsh -File scripts/check-repository.ps1
```

The script checks whitespace errors and conflict markers reported by Git, then rejects tracked files matching ignore rules. It checks both staged and unstaged changes locally. Untracked files need to be staged before Git can check their content. This is repository hygiene, not a secret scanner or an application test suite.

Without a base commit, the script also checks the latest commit. To check an entire branch's changes, pass the full base commit hash:

```powershell
$baseCommit = git merge-base dev HEAD
pwsh -File scripts/check-repository.ps1 -BaseCommit $baseCommit
```

GitHub Actions runs the same script on every branch push, pull requests targeting `main` or `dev`, and manual dispatch. It fetches the history needed for comparisons. Pull requests compare their base commit to the checked-out merge result; existing-branch pushes compare the previous commit to the new commit. First pushes of a branch and manual runs check the latest commit. A missing comparison commit fails explicitly rather than silently skipping checks.

## Local database credentials

`pwsh -File scripts/init-local-db.ps1` generates a random password in the ignored root `.env` file. It does not overwrite an existing file or print the password. Run it before starting the planner database. See [the database guide](../docs/development/database.md).

CI also runs `docker compose config --quiet` with a dummy password to validate Compose syntax and variable resolution. It does not start PostgreSQL; actual readiness, authentication, and persistence were verified during setup.

## Extending CI later

Once the application tooling is selected, add actual backend and frontend build/test jobs to `.github/workflows/ci.yml`. Add database integration checks when persistence exists. There are no dependency installation, application build, deployment, or release jobs yet. Successful repository hygiene does not mean the application exists or has passed tests.

The workflow uses read-only repository permission, a five-minute timeout, and cancellation of superseded runs for the same event and branch. Checkout is pinned to the verified [v7.0.1 commit](https://github.com/actions/checkout/commit/3d3c42e5aac5ba805825da76410c181273ba90b1), with credentials not persisted.

References: [GitHub workflow syntax](https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax) and [checkout documentation](https://github.com/actions/checkout/tree/v7.0.1).
