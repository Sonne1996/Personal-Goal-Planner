param(
    [string]$BaseCommit = $env:CI_BASE_SHA
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$repositoryRoot = Split-Path -Parent $PSScriptRoot
Push-Location $repositoryRoot
try {
    # Pushes and PRs supply the previous/base commit. A new branch has an all-zero SHA.
    if ($BaseCommit -and $BaseCommit -notmatch '^0+$') {
        if ($BaseCommit -notmatch '^[0-9a-fA-F]{40}$|^[0-9a-fA-F]{64}$') {
            throw 'BaseCommit must be a full Git commit hash.'
        }
        git cat-file -e "${BaseCommit}^{commit}"
        if ($LASTEXITCODE -ne 0) {
            throw 'Base commit is unavailable. Fetch the relevant history before running this check.'
        }
        git diff --check $BaseCommit HEAD --
        if ($LASTEXITCODE -ne 0) { throw 'Committed changes contain whitespace errors or conflict markers.' }
    }
    else {
        # Manual runs, local runs, and first pushes check the latest commit.
        git show --format= --check HEAD --
        if ($LASTEXITCODE -ne 0) { throw 'The latest commit contains whitespace errors or conflict markers.' }
    }

    git diff --check --
    if ($LASTEXITCODE -ne 0) { throw 'Unstaged changes contain whitespace errors or conflict markers.' }
    git diff --cached --check --
    if ($LASTEXITCODE -ne 0) { throw 'Staged changes contain whitespace errors or conflict markers.' }

    # An ignore rule does not automatically remove a file already tracked by Git.
    $ignoredTrackedFiles = @(git ls-files --cached --ignored --exclude-standard)
    if ($LASTEXITCODE -ne 0) { throw 'Unable to inspect tracked files.' }
    if ($ignoredTrackedFiles.Count -gt 0) {
        $ignoredTrackedFiles | ForEach-Object { Write-Host "Tracked but ignored: $_" }
        throw 'Remove generated/local files from the Git index or deliberately correct the ignore rule.'
    }

    Write-Host 'Repository hygiene checks passed. Application build and tests are not configured yet.'
}
finally {
    Pop-Location
}
