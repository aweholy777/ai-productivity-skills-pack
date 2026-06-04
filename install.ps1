param(
  [string]$Agent = "claude-code",
  [switch]$Local
)

$ErrorActionPreference = "Stop"

$PackPath = Join-Path $PSScriptRoot "skills-pack.json"
if (-not (Test-Path $PackPath)) {
  throw "skills-pack.json not found at $PackPath"
}

$Pack = Get-Content -LiteralPath $PackPath -Raw | ConvertFrom-Json
$NpxCommand = if ($IsWindows -or $env:OS -eq "Windows_NT") { "npx.cmd" } else { "npx" }

foreach ($Item in $Pack.skills) {
  $Args = @("skills", "add", $Item.repo)

  if ($null -ne $Item.skill -and $Item.skill -ne "") {
    $Args += @("--skill", $Item.skill)
  }

  $Args += @("--agent", $Agent)

  if (-not $Local) {
    $Args += "-g"
  }

  $Args += "-y"

  Write-Host ""
  Write-Host "Installing $($Item.name) for $Agent..."
  & $NpxCommand @Args
}

Write-Host ""
Write-Host "Done. Installed $($Pack.skills.Count) skills for $Agent."
