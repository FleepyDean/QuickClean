#Requires -RunAsAdministrator

$locations = @(
    $env:TEMP,
    "C:\Windows\Temp",
    "C:\Windows\Prefetch"
)

$totalDeleted = 0
$totalErrors  = 0
$totalBytes   = 0

foreach ($path in $locations) {
    if (-not (Test-Path $path)) { continue }

    $items = Get-ChildItem -Path $path -Force -ErrorAction SilentlyContinue
    foreach ($item in $items) {
        try {
            $size = (Get-ChildItem -Path $item.FullName -Recurse -Force -ErrorAction SilentlyContinue |
                     Measure-Object -Property Length -Sum -ErrorAction SilentlyContinue).Sum
            if ($size) { $totalBytes += $size }
            Remove-Item -Path $item.FullName -Recurse -Force -ErrorAction Stop
            $totalDeleted++
        } catch {
            $totalErrors++
        }
    }
}

$sizeDisplay = if ($totalBytes -ge 1GB) {
    "{0:N2} GB" -f ($totalBytes / 1GB)
} elseif ($totalBytes -ge 1MB) {
    "{0:N2} MB" -f ($totalBytes / 1MB)
} elseif ($totalBytes -ge 1KB) {
    "{0:N2} KB" -f ($totalBytes / 1KB)
} else {
    "$totalBytes bytes"
}

# Empty Recycle Bin silently
try {
    Clear-RecycleBin -Force -ErrorAction SilentlyContinue
} catch {}

[System.Windows.Forms.MessageBox]::Show(
    "Cleanup complete!`n`nItems deleted  : $totalDeleted`nSkipped (locked): $totalErrors`nSpace cleared  : $sizeDisplay",
    "Quick Clean",
    [System.Windows.Forms.MessageBoxButtons]::OK,
    [System.Windows.Forms.MessageBoxIcon]::Information
) | Out-Null
