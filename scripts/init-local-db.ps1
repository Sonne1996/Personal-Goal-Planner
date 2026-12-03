# Generates local credentials once. Requires PowerShell 7; no extra modules.
$ErrorActionPreference = 'Stop'
$envFile = Join-Path (Split-Path -Parent $PSScriptRoot) '.env'
if (Test-Path -LiteralPath $envFile) {
    Write-Host '.env already exists; left unchanged.'
    exit 0
}

$randomBytes = [System.Security.Cryptography.RandomNumberGenerator]::GetBytes(32)
$password = [Convert]::ToHexString($randomBytes).ToLowerInvariant()
$content = "# Local development only. Do not commit this file.`nPOSTGRES_PASSWORD=$password`n"

# CreateNew also prevents overwriting a file created after the check above.
$stream = [System.IO.File]::Open($envFile, [System.IO.FileMode]::CreateNew)
try {
    $bytes = [System.Text.Encoding]::UTF8.GetBytes($content)
    $stream.Write($bytes, 0, $bytes.Length)
}
finally {
    $stream.Dispose()
}
Write-Host 'Created ignored .env with a generated database password.'
