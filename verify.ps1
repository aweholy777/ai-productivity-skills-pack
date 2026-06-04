param(
  [string]$Agent = "claude-code"
)

$ErrorActionPreference = "Stop"

$PackPath = Join-Path $PSScriptRoot "skills-pack.json"
$Pack = Get-Content -LiteralPath $PackPath -Raw | ConvertFrom-Json

switch ($Agent) {
  "claude-code" { $SkillRoot = Join-Path $HOME ".claude\skills" }
  "codex" { $SkillRoot = Join-Path $HOME ".codex\skills" }
  default { $SkillRoot = $null }
}

if (-not $SkillRoot) {
  Write-Host "No default skill path is known for agent '$Agent'."
  Write-Host "Use your agent's skill management command to list installed skills."
  exit 0
}

Write-Host "Checking $SkillRoot"
Write-Host ""

foreach ($Item in $Pack.skills) {
  $ExpectedName = if ($Item.skill) { $Item.skill } else { $Item.name }
  $Path = Join-Path $SkillRoot $ExpectedName

  if (Test-Path $Path) {
    Write-Host "[OK]      $ExpectedName"
  } else {
    Write-Host "[MISSING] $ExpectedName"
  }
}
