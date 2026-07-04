$RootDir = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)

$CodexAgentsDir = Join-Path $HOME ".codex\agents"
$SkillsDir = Join-Path $HOME ".agents\skills"

New-Item -ItemType Directory -Force -Path $CodexAgentsDir | Out-Null
New-Item -ItemType Directory -Force -Path $SkillsDir | Out-Null

Copy-Item -Path "$RootDir\.codex\agents\*.toml" -Destination $CodexAgentsDir -Force
Copy-Item -Path "$RootDir\.agents\skills\*" -Destination $SkillsDir -Recurse -Force

Write-Host "Global Codex agents installed in: $CodexAgentsDir"
Write-Host "Global skills installed in: $SkillsDir"