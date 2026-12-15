# Mechanical half of /land. Repo-agnostic: everything repo-specific comes in as parameters.
#
#   commit  : commit the staged changes, then rebase onto the feature branch if it moved.
#             Prints REBASED=yes|no and, when rebased, the files changed since the base branch.
#   finish  : fast-forward the feature branch to HEAD and diff env files against their examples.
#
# Exit codes: 0 ok, 1 stop and show the output to the user (precondition or conflict).
param(
    [Parameter(Mandatory)][ValidateSet('commit', 'finish')][string]$Phase,
    [Parameter(Mandatory)][string]$Feature,
    [string]$Message,
    [string]$Base,
    [string]$Main,
    # Env pairs as "env=example", paths relative to the main checkout, e.g. ".env=.env.example".
    [string[]]$EnvFiles = @()
)
$ErrorActionPreference = 'Stop'

function Invoke-Git {
    $out = & git @args
    if ($LASTEXITCODE -ne 0) { throw "git $($args -join ' ') failed ($LASTEXITCODE)" }
    $out
}
function Stop-Land([string]$why) { Write-Output "STOP: $why"; exit 1 }

if ($Phase -eq 'commit') {
    if (-not $Message) { Stop-Land 'no -Message' }
    if (-not $Base) { Stop-Land 'no -Base' }
    if ($Feature -eq $Base) { Stop-Land "feature branch is the base branch ($Base)" }
    & git diff --cached --quiet
    if ($LASTEXITCODE -eq 0) { Stop-Land 'nothing staged' }

    Invoke-Git commit -q -m $Message | Out-Null
    $sha = (Invoke-Git rev-parse --short HEAD).Trim()
    Write-Output "COMMIT=$sha $Message"

    & git merge-base --is-ancestor $Feature HEAD
    if ($LASTEXITCODE -eq 0) { Write-Output 'REBASED=no'; exit 0 }

    & git rebase -q $Feature | Out-Null
    if ($LASTEXITCODE -ne 0) {
        $conflicts = & git diff --name-only --diff-filter=U
        & git rebase --abort | Out-Null
        Stop-Land "rebase onto $Feature conflicts in: $($conflicts -join ', ')"
    }
    $sha = (Invoke-Git rev-parse --short HEAD).Trim()
    Write-Output "REBASED=yes COMMIT=$sha"
    Write-Output 'CHANGED (base...HEAD):'
    Invoke-Git diff --name-only "$Base...HEAD" | ForEach-Object { "  $_" }
    exit 0
}

# finish
if (-not $Main) { Stop-Land 'no -Main' }
$head = (Invoke-Git rev-parse HEAD).Trim()
$mainBranch = (& git -C $Main rev-parse --abbrev-ref HEAD).Trim()
if ($mainBranch -eq $Feature) {
    $dirty = & git -C $Main status --porcelain --untracked-files=no
    if ($dirty) { Stop-Land "main checkout has uncommitted changes:`n$($dirty -join "`n")" }
    & git -C $Main merge -q --ff-only $head | Out-Null
} else {
    & git fetch -q . "HEAD:refs/heads/$Feature" | Out-Null
}
if ($LASTEXITCODE -ne 0) { Stop-Land "fast-forward of $Feature failed (not a fast-forward?)" }
$tip = (Invoke-Git rev-parse $Feature).Trim()
if ($tip -ne $head) { Stop-Land "$Feature is at $tip, not $head" }
Write-Output "FEATURE=$Feature at $($head.Substring(0,7))"

function Get-EnvKeys([string[]]$lines) {
    foreach ($l in $lines) { if ($l -match '^\s*(export\s+)?([A-Za-z_][A-Za-z0-9_]*)\s*=') { $Matches[2] } }
}
foreach ($pair in ($EnvFiles -join "," -split "," | Where-Object { $_ })) {
    $envPath, $examplePath = $pair -split '=', 2
    $example = & git -C $Main show "${Feature}:$examplePath"
    if ($LASTEXITCODE -ne 0) { Write-Output "ENV ${envPath}: no $examplePath on $Feature"; continue }
    $full = Join-Path $Main $envPath
    $have = if (Test-Path $full) { Get-EnvKeys (Get-Content $full) } else { @() }
    $missing = Get-EnvKeys $example | Where-Object { $have -notcontains $_ }
    if ($missing) { Write-Output "ENV $envPath missing: $($missing -join ', ')" }
    else { Write-Output "ENV $envPath ok" }
}
exit 0
