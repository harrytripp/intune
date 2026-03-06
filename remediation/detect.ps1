$wallpaper = "C:\Windows\Web\Wallpaper\Company\Desktop.jpg"

$regPath = "HKCU:\Control Panel\Desktop"
$transcodedPath = "$env:APPDATA\Microsoft\Windows\Themes\TranscodedWallpaper"

# Registry paths
$currentWallpaper = (Get-ItemProperty -Path $regPath -Name Wallpaper -ErrorAction SilentlyContinue).Wallpaper
$currentStyle = (Get-ItemProperty -Path $regPath -Name WallpaperStyle -ErrorAction SilentlyContinue).WallpaperStyle
$currentTile = (Get-ItemProperty -Path $regPath -Name TileWallpaper -ErrorAction SilentlyContinue).TileWallpaper

# Test file existence
$wallpaperExists = Test-Path $wallpaper
$transcodedExists = Test-Path $transcodedPath

# Check for 0 byte TranscodedWallpaper file
$transcodedValid = $false
if ($transcodedExists) {
    $size = (Get-Item $transcodedPath).Length
    if ($size -gt 0) {
        $transcodedValid = $true
    }
}

if ($wallpaperExists -and
    $currentWallpaper -eq $wallpaper -and
    $currentStyle -eq "10" -and
    $currentTile -eq "0" -and
    $transcodedValid) {

    Write-Output "Wallpaper configuration compliant."
    exit 0
}
else {
    Write-Output "Wallpaper configuration not compliant."
    exit 1
}