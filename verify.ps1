param(
  [string]$Agent = "claude-code"
)

$ErrorActionPreference = "Stop"

$PackPath = Join-Path $PSScriptRoot "skills-pack.json"
$Pack = Get-Content -LiteralPath $PackPath -Raw | ConvertFrom-Json

switch ($Agent) {
  "claude-code" { $SkillRoot = Join-Path $HOME ".claude\skills" }
  "codex" { $SkillRoot = Join-Path $HOME ".agents\skills" }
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
  $ExpectedNames = @()
  if ($Item.verify) {
    $ExpectedNames = @($Item.verify)
  } else {
    $ExpectedNames = @(if ($Item.skill) { $Item.skill } else { $Item.name })
  }

  $Missing = @($ExpectedNames | Where-Object { -not (Test-Path (Join-Path $SkillRoot $_)) })

  if ($Missing.Count -eq 0) {
    Write-Host "[OK]      $($Item.name)"
  } else {
    Write-Host "[MISSING] $($Item.name) -> $($Missing -join ', ')"
  }
}
