# ClaspShell one-line installer for Windows.
# Usage (PowerShell): irm https://raw.githubusercontent.com/GlimmaryKarlR/ClaspOs-Releases/main/install.ps1 | iex
$ErrorActionPreference = 'Stop'
# TLS 1.2 is required on Windows PowerShell 5.1; on PS7 these flags are inert.
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
# GitHub's API requires a User-Agent header on every request.
$PSHeaders = @{ 'User-Agent' = 'ClaspOS-Installer/1.0' }

$RepoSlug = 'GlimmaryKarlR/ClaspOs-Releases'
$Version = if ($env:CLASPOS_VERSION) { ($env:CLASPOS_VERSION -replace '^v', '') } else { '' }
$InstallDir = if ($env:CLASPOS_INSTALL_DIR) { $env:CLASPOS_INSTALL_DIR } else { Join-Path $HOME '.claspos' }
$BinDir = Join-Path $InstallDir 'bin'

function Info($m) { Write-Host ">> $m" -ForegroundColor Blue }
function Ok($m)   { Write-Host "OK $m" -ForegroundColor Green }
# throw (not exit) so the error stays contained when piped through iex —
# exit would terminate the user's entire PowerShell session.
function Err($m)  { Write-Host "ERR $m" -ForegroundColor Red; throw $m }

if (-not [Environment]::Is64BitOperatingSystem) {
  Err 'ClaspShell requires 64-bit Windows.'
}

New-Item -ItemType Directory -Force -Path $BinDir | Out-Null

# Our release assets are versioned, so resolve the exact latest tag before
# building the filename. Prefer the /releases/latest redirect (no API rate limit),
# then fall back to the JSON API.
if (-not $Version) {
  try {
    $req = [System.Net.HttpWebRequest]::Create("https://github.com/$RepoSlug/releases/latest")
    $req.Method = 'HEAD'
    $req.AllowAutoRedirect = $false
    $req.UserAgent = 'ClaspOS-Installer/1.0'
    $resp = $req.GetResponse()
    try {
      $loc = $resp.Headers['Location']
      if ($loc -match '/releases/tag/v?([^/?#]+)') {
        $Version = $Matches[1]
      }
    } finally {
      $resp.Close()
    }
  } catch {
    $webResp = $_.Exception.Response
    if ($webResp) {
      try {
        $loc = $webResp.Headers['Location']
        if ($loc -match '/releases/tag/v?([^/?#]+)') {
          $Version = $Matches[1]
        }
      } finally {
        $webResp.Close()
      }
    }
  }
}

if (-not $Version) {
  try {
    $latest = Invoke-RestMethod -Uri "https://api.github.com/repos/$RepoSlug/releases/latest" -Headers $PSHeaders
    $Version = ($latest.tag_name -replace '^v', '')
  } catch {
    Err 'Could not determine the latest ClaspOS version'
  }
}
if (-not $Version) { Err 'Could not determine the latest ClaspOS version' }

$fileName = "ClaspOs-$Version-windows.exe"
$base = "https://github.com/$RepoSlug/releases/download/v$Version"
$installerPath = Join-Path ([System.IO.Path]::GetTempPath()) "claspos-$Version-$([System.Guid]::NewGuid().ToString('N')).exe"

Info "Installing ClaspShell (windows / x64, v$Version)..."
$prevProgress = $ProgressPreference
try {
  $ProgressPreference = 'SilentlyContinue'
  Info "Downloading $fileName"
  Invoke-WebRequest -Uri "$base/$fileName" -OutFile $installerPath -Headers $PSHeaders -UseBasicParsing
} finally {
  $ProgressPreference = $prevProgress
}

try {
  # Clear mark-of-the-web so SmartScreen does not block execution.
  Info 'Clearing first-run flags'
  try { Unblock-File -Path $installerPath -ErrorAction Stop } catch { Write-Host '  (no mark-of-the-web present)' }

  Info 'Running installer...'
  $proc = Start-Process -FilePath $installerPath -ArgumentList '/S' -Wait -PassThru
  if ($proc.ExitCode -ne 0) {
    Err "Installer exited with code $($proc.ExitCode)"
  }
} finally {
  Remove-Item -Path $installerPath -Force -ErrorAction SilentlyContinue
}

# Locate the installed ClaspOs.exe from Uninstall registry metadata or standard NSIS paths.
$installedExe = $null
$regRoots = @(
  'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*',
  'HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*',
  'HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*'
)
foreach ($root in $regRoots) {
  try {
    $entries = Get-ItemProperty -Path $root -ErrorAction SilentlyContinue | Where-Object { $_.DisplayName -eq 'ClaspOs' -or $_.DisplayName -like 'ClaspOs *' }
    foreach ($entry in $entries) {
      if ($entry.DisplayIcon) {
        $iconExe = ($entry.DisplayIcon -replace ',.*$', '').Trim('"')
        if ($iconExe -and (Test-Path -LiteralPath $iconExe)) { $installedExe = $iconExe; break }
      }
      if ($entry.InstallLocation) {
        $locExe = Join-Path ($entry.InstallLocation.Trim('"')) 'ClaspOs.exe'
        if (Test-Path -LiteralPath $locExe) { $installedExe = $locExe; break }
      }
      if ($entry.UninstallString -and ($entry.UninstallString -match '^"([^"]+)"')) {
        $uninstDir = Split-Path -Path $Matches[1] -Parent
        $uninstExe = Join-Path $uninstDir 'ClaspOs.exe'
        if (Test-Path -LiteralPath $uninstExe) { $installedExe = $uninstExe; break }
      }
    }
    if ($installedExe) { break }
  } catch {}
}

if (-not $installedExe) {
  $candidates = @(
    (Join-Path $env:LOCALAPPDATA 'Programs\claspos\ClaspOs.exe'),
    (Join-Path $env:LOCALAPPDATA 'Programs\ClaspOs\ClaspOs.exe'),
    (Join-Path $env:ProgramFiles 'ClaspOs\ClaspOs.exe'),
    (Join-Path $env:ProgramFiles 'claspos\ClaspOs.exe')
  )
  foreach ($cand in $candidates) {
    if ($cand -and (Test-Path -LiteralPath $cand)) {
      $installedExe = $cand
      break
    }
  }
}

if (-not $installedExe) {
  Err 'Installation completed, but ClaspOs.exe could not be located.'
}

# Create a .cmd shim in $BinDir so 'claspshell' works in both PowerShell and cmd.exe
# without hitting PowerShell's default ExecutionPolicy restriction on .ps1 scripts.
$shimPath = Join-Path $BinDir 'claspshell.cmd'
$shimContent = "@echo off`r`nstart `"`" `"$installedExe`" %*`r`n"
$utf8NoBom = New-Object System.Text.UTF8Encoding $false
[System.IO.File]::WriteAllText($shimPath, $shimContent, $utf8NoBom)

Ok "Installed to $installedExe"

# Add $BinDir to user PATH (no admin required) and current session PATH.
$userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
$userEntries = if ($userPath) { $userPath -split ';' | Where-Object { $_ -ne '' } } else { @() }
if ($userEntries -notcontains $BinDir) {
  $newPath = (@($userEntries) + $BinDir) -join ';'
  [Environment]::SetEnvironmentVariable('Path', $newPath, 'User')
  Ok "Added $BinDir to your PATH"
}

$sessionEntries = ($env:Path -split ';') | Where-Object { $_ -ne '' }
if ($sessionEntries -notcontains $BinDir) {
  $env:Path = "$env:Path;$BinDir"
}

Info 'Launching ClaspShell...'
Start-Process -FilePath $installedExe

Ok "Done. Run 'claspshell' in PowerShell or Command Prompt to start ClaspShell."
