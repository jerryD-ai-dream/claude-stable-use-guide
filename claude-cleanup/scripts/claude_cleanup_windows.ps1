#requires -Version 5.1
[CmdletBinding()]
param([switch]$Apply)

$ErrorActionPreference = 'Stop'
if ([Environment]::OSVersion.Platform -ne [PlatformID]::Win32NT) {
    throw 'This script supports Windows only.'
}

function Test-PlainPath([string]$Path) {
    for ($current = $Path; $current; $current = [IO.Path]::GetDirectoryName($current)) {
        $item = Get-Item -LiteralPath $current -Force -ErrorAction Stop
        if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) {
            return $false
        }
        if ($current -eq [IO.Path]::GetPathRoot($current)) { break }
    }
    return $true
}

$windows = Get-ItemProperty -LiteralPath 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion'
$build = [int]$windows.CurrentBuildNumber
$osName = if ($windows.InstallationType -eq 'Client' -and $build -ge 22000) { 'Windows 11' } else { $windows.ProductName }
$packages = @()
if (Get-Command Get-AppxPackage -ErrorAction SilentlyContinue) {
    $packages = @(Get-AppxPackage -Name 'Claude')
}
$uninstallRoots = @(
    'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*'
    'HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*'
    'HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*'
)
$registeredDesktop = @(Get-ItemProperty -Path $uninstallRoots -ErrorAction SilentlyContinue |
    Where-Object DisplayName -in @('Claude', 'Claude Desktop'))
$cli = Get-Command claude -CommandType Application,ExternalScript -ErrorAction SilentlyContinue |
    Select-Object -First 1

$desktopRoots = @(
    (Join-Path $env:APPDATA 'Claude')
    (Join-Path $env:LOCALAPPDATA 'Claude')
    (Join-Path $env:LOCALAPPDATA 'Claude-Data')
)
$reviewPaths = [System.Collections.Generic.List[string]]::new()
$dataRoot = Join-Path $env:LOCALAPPDATA 'Claude-Data'
if (Test-Path -LiteralPath $dataRoot -PathType Container) {
    if (Test-PlainPath $dataRoot) {
        $desktopRoots += @(Get-ChildItem -LiteralPath $dataRoot -Directory -Force |
            Where-Object Name -match '^Claude_[a-z0-9]+$' | Select-Object -ExpandProperty FullName)
    } else {
        $reviewPaths.Add($dataRoot)
    }
}
foreach ($package in $packages) {
    if ($package.PackageFamilyName -notmatch '^Claude_[a-z0-9]+$') { continue }
    $packageRoot = Join-Path $env:LOCALAPPDATA ('Packages\' + $package.PackageFamilyName)
    foreach ($relative in @('LocalCache', 'LocalCache\Roaming\Claude', 'LocalCache\Local\Claude', 'LocalState', 'AppData\Roaming\Claude')) {
        $desktopRoots += Join-Path $packageRoot $relative
    }
}
$cacheNames = @('Cache', 'Code Cache', 'GPUCache', 'Shared Dictionary\cache')
$candidates = @(foreach ($directory in $desktopRoots) {
    foreach ($cacheName in $cacheNames) {
        Join-Path $directory $cacheName
    }
})
$cliConfig = Join-Path $env:USERPROFILE '.claude'
if ($env:CLAUDE_CONFIG_DIR -and $env:CLAUDE_CONFIG_DIR -ne $cliConfig) {
    $reviewPaths.Add('CLAUDE_CONFIG_DIR points to a custom Claude Code configuration.')
} else {
    $candidates += Join-Path $cliConfig 'cache'
}

$present = @(foreach ($candidate in ($candidates | Sort-Object -Unique)) {
    try {
        $item = Get-Item -LiteralPath $candidate -Force
    } catch [System.Management.Automation.ItemNotFoundException] {
        continue
    } catch [System.Management.Automation.DriveNotFoundException] {
        $reviewPaths.Add($candidate)
        continue
    }
    if (-not $item.PSIsContainer -or -not (Test-PlainPath $item.FullName)) {
        $reviewPaths.Add($candidate)
        continue
    }
    $first = Get-ChildItem -LiteralPath $item.FullName -Force | Select-Object -First 1
    if ($first) { $item.FullName }
})

$desktopVersions = @($packages | ForEach-Object { $_.Version.ToString() }) +
    @($registeredDesktop | ForEach-Object { $_.DisplayVersion } | Where-Object { $_ })
[pscustomobject]@{
    Windows                  = "$osName $($windows.DisplayVersion) (build $build)"
    ClaudeDesktopRegistered  = [bool]($packages.Count + $registeredDesktop.Count)
    ClaudeDesktopVersions    = @($desktopVersions | Sort-Object -Unique)
    ClaudeCodeOnPath         = [bool]$cli
    ClaudeCodeDataPresent    = (Test-Path -LiteralPath $cliConfig -PathType Container)
    CachePaths               = $present
    NeedsReview              = @($reviewPaths | Sort-Object -Unique)
}

if (-not $Apply) { return }
if ($reviewPaths.Count) { throw 'Review the reported paths before applying cleanup.' }
if (-not $present.Count) { return }
if ($env:CLAUDECODE -or (Get-Process -Name 'claude', 'claude-code' -ErrorAction SilentlyContinue)) {
    throw 'Quit Claude Desktop and Claude Code normally before cleaning their caches.'
}
$nodeClaude = Get-CimInstance Win32_Process -Filter "Name = 'node.exe'" |
    Where-Object CommandLine -match '[/\\]@anthropic-ai[/\\]claude-code[/\\]'
if ($nodeClaude) { throw 'A Claude Code Node process is still running. Quit it normally.' }

$backupParent = Join-Path $env:LOCALAPPDATA 'ClaudeCleanupBackups'
if (Test-Path -LiteralPath $backupParent) {
    if (-not (Test-Path -LiteralPath $backupParent -PathType Container) -or -not (Test-PlainPath $backupParent)) {
        throw 'The backup location is not a regular directory.'
    }
} elseif (-not (Test-PlainPath $env:LOCALAPPDATA)) {
    throw 'The backup location has a redirected or linked parent.'
}
$batchName = (Get-Date -Format 'yyyyMMdd-HHmmss') + '-' + [guid]::NewGuid().ToString('N').Substring(0, 8)
$batch = Join-Path $backupParent $batchName
$backupVolume = [IO.Path]::GetPathRoot($batch)
$plan = @(for ($index = 0; $index -lt $present.Count; $index++) {
    $source = $present[$index]
    if ([IO.Path]::GetPathRoot($source) -ne $backupVolume) {
        throw "Cache and backup are on different drives: $source"
    }
    [pscustomobject]@{
        Source = $source
        Backup = (Join-Path $batch ('{0:D2}-{1}' -f ($index + 1), (Split-Path -Path $source -Leaf)))
    }
})
foreach ($entry in $plan) { Write-Host $entry.Source }
if ((Read-Host 'Type CONFIRM to move the listed cache directories into a recoverable backup') -cne 'CONFIRM') {
    Write-Output 'Cancelled. No cache paths moved.'
    return
}
if (Get-Process -Name 'claude', 'claude-code' -ErrorAction SilentlyContinue) {
    throw 'Claude started again. Quit it before cleaning.'
}
New-Item -ItemType Directory -Path $backupParent -Force | Out-Null
New-Item -ItemType Directory -Path $batch | Out-Null
$manifest = Join-Path $batch 'manifest.json'
ConvertTo-Json -InputObject $plan -Depth 3 | Set-Content -LiteralPath $manifest -Encoding UTF8
foreach ($entry in $plan) {
    try {
        if (-not (Test-PlainPath $entry.Source)) { throw 'The source changed after inspection.' }
        [IO.Directory]::Move($entry.Source, $entry.Backup)
        if ((Test-Path -LiteralPath $entry.Source) -or -not (Test-Path -LiteralPath $entry.Backup -PathType Container)) {
            throw 'Could not verify the move.'
        }
    } catch {
        throw "Cleanup stopped at $($entry.Source). Inspect the source and backup paths in $manifest. $($_.Exception.Message)"
    }
}
[pscustomobject]@{ BackedUpCaches = $plan.Count; Manifest = $manifest }

