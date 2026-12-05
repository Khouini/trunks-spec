# Links this kit into ~/.claude on Windows. "-Uninstall" removes exactly what it added.
# Stops before changing anything if a target exists and is not its own link.
# Links are junctions: they need no admin rights, but only link folders. So agents/ is one link.
# Run: powershell -ExecutionPolicy Bypass -File install.ps1 [-Uninstall]
param([switch]$Uninstall)
$ErrorActionPreference = 'Stop'

$Kit = $PSScriptRoot
$HomeClaude = if ($env:CLAUDE_CONFIG_DIR) { $env:CLAUDE_CONFIG_DIR } else { Join-Path $HOME '.claude' }
$ImportLine = '@' + ($Kit -replace '\\', '/') + '/CLAUDE.md'
$Md = Join-Path $HomeClaude 'CLAUDE.md'
$Settings = Join-Path $HomeClaude 'settings.json'
$Utf8 = New-Object Text.UTF8Encoding $false

# An allow rule must match both the requested path and the folder it resolves to, so the
# link and the kit each get a rule. Claude writes C:\a\b as /c/a/b; "//" makes it absolute.
function ConvertTo-RulePath($p) { '//' + $p.Substring(0, 1).ToLower() + ($p.Substring(2) -replace '\\', '/') }
$AllowRules = @("Read($(ConvertTo-RulePath $Kit)/**)", "Read($(ConvertTo-RulePath $HomeClaude)/workflow/**)")

function Get-Targets { # one (link, source) pair each
  foreach ($d in Get-ChildItem -Directory (Join-Path $Kit 'skills')) { , @((Join-Path $HomeClaude "skills\$($d.Name)"), $d.FullName) }
  , @((Join-Path $HomeClaude 'agents'), (Join-Path $Kit 'agents'))
  , @((Join-Path $HomeClaude 'workflow'), (Join-Path $Kit 'workflow'))
}

function Test-OwnLink($link, $src) {
  $i = Get-Item -Force -LiteralPath $link -ErrorAction SilentlyContinue
  [bool]($i -and $i.LinkType -eq 'Junction' -and "$($i.Target)" -eq $src)
}

function Edit-Allow($mode) { # add|remove
  $data = $null
  if (Test-Path $Settings) { $data = [IO.File]::ReadAllText($Settings) | ConvertFrom-Json }
  if (-not $data) { $data = New-Object psobject }
  if (-not $data.permissions) { $data | Add-Member permissions (New-Object psobject) -Force }
  if ($null -eq $data.permissions.allow) { $data.permissions | Add-Member allow @() -Force }
  $allow = @($data.permissions.allow | Where-Object { $AllowRules -cnotcontains $_ })
  if ($mode -eq 'add') { $allow += $AllowRules }
  $data.permissions.allow = $allow
  [IO.File]::WriteAllText($Settings, ($data | ConvertTo-Json -Depth 50) + "`n", $Utf8)
}

if ($Uninstall) {
  foreach ($t in Get-Targets) { if (Test-OwnLink $t[0] $t[1]) { [IO.Directory]::Delete($t[0], $false) } }
  if (Test-Path $Md) {
    $rest = @([IO.File]::ReadAllLines($Md) | Where-Object { $_ -cne $ImportLine })
    if ($rest.Count) { [IO.File]::WriteAllLines($Md, $rest, $Utf8) } else { Remove-Item $Md }
  }
  if (Test-Path $Settings) { Edit-Allow 'remove' }
  "Kit removed from $HomeClaude"
  exit 0
}

# Check everything first: nothing changes if one target is in the way.
foreach ($t in Get-Targets) {
  $i = Get-Item -Force -LiteralPath $t[0] -ErrorAction SilentlyContinue
  if ($i -and -not (Test-OwnLink $t[0] $t[1])) {
    [Console]::Error.WriteLine("STOP: $($t[0]) exists and is not this kit's link. Nothing changed.")
    exit 1
  }
}

New-Item -ItemType Directory -Force (Join-Path $HomeClaude 'skills') | Out-Null
foreach ($t in Get-Targets) {
  if (-not (Test-OwnLink $t[0] $t[1])) { New-Item -ItemType Junction -Path $t[0] -Target $t[1] | Out-Null }
}

$lines = @()
if (Test-Path $Md) { $lines = @([IO.File]::ReadAllLines($Md)) }
if ($lines -cnotcontains $ImportLine) { [IO.File]::WriteAllLines($Md, [string[]]($lines + $ImportLine), $Utf8) }

if (Test-Path $Settings) { Copy-Item $Settings "$Settings.bak-claude-kit" }
Edit-Allow 'add'
"Kit linked into $HomeClaude"
