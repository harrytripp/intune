$wallpaperFile = "C:\Windows\Web\Wallpaper\Company\Desktop.jpg"
$wallpaperFolder = Split-Path $wallpaperFile

# Remove registry keys
$registryPaths = @(
    'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Personalization',
    'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\PersonalizationCSP'
)

$registryNames = @(
    'LockScreenImage','NoChangingLockScreen','LockScreenImageStatus','LockScreenImagePath','LockScreenImageUrl'
)

foreach ($path in $registryPaths) {
    foreach ($name in $registryNames) {
        Remove-ItemProperty -Path $path -Name $name -ErrorAction SilentlyContinue
    }
}

# Remove wallpaper file
if (Test-Path $wallpaperFile) { Remove-Item $wallpaperFile -Force }

# Remove folder if empty
if (Test-Path $wallpaperFolder) {
    if ((Get-ChildItem $wallpaperFolder).Count -eq 0) {
        Remove-Item $wallpaperFolder -Force
    }
}

Write-Output "Wallpaper uninstalled."