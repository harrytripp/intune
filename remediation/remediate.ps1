$wallpaper = "C:\Windows\Web\Wallpaper\Company\Desktop.jpg"

# Remove cached wallpaper files
Remove-Item "$env:APPDATA\Microsoft\Windows\Themes\TranscodedWallpaper" -ErrorAction SilentlyContinue
Remove-Item "$env:APPDATA\Microsoft\Windows\Themes\CachedFiles\*" -ErrorAction SilentlyContinue

# Specify wallpaper target
Set-ItemProperty -Path "HKCU:\Control Panel\Desktop" -Name Wallpaper -Value $wallpaper
# Set wallpaper style to fill
Set-ItemProperty -Path "HKCU:\Control Panel\Desktop" -Name WallpaperStyle -Value 10
# Set no tiled wallpaper
Set-ItemProperty -Path "HKCU:\Control Panel\Desktop" -Name TileWallpaper -Value 0

# Refresh wallpaper
RUNDLL32.EXE user32.dll,UpdatePerUserSystemParameters 1, True

Write-Output "User wallpaper remediation applied."