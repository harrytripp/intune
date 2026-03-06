# This script is indended to be packaged as a Win32 app.
# It copies the wallpaper file to the local machine.
# It then sets the lockscreen settings.
# As this is run in the SYSTEM context, it cannot set the wallpaper HKCU settings.
# In this case, that is to be set by an accompanying remediation script.

$source = Join-Path $PSScriptRoot "Desktop.jpg"
$wallpaper = "C:\Windows\Web\Wallpaper\Company\Desktop.jpg"
$folder = Split-Path $wallpaper

# Ensure folder exists then copy wallpaper
if (!(Test-Path $folder)) {
    New-Item -Path $folder -ItemType Directory -Force | Out-Null
}

Copy-Item $source $wallpaper -Force

# Registry keys for lockscreen
$registryKeys = @(
    @{
        Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Personalization'
        Name = 'LockScreenImage'
        PropertyType = 'String'
        Value = $wallpaper
    }
    @{
        Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Personalization'
        Name = 'NoChangingLockScreen'
        PropertyType = 'DWord'
        Value = 1
    }
    @{
        Path = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\PersonalizationCSP'
        Name = 'LockScreenImageStatus'
        PropertyType = 'DWord'
        Value = 1
    }
    @{
        Path = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\PersonalizationCSP'
        Name = 'LockScreenImagePath'
        PropertyType = 'String'
        Value = $wallpaper
    }
    @{
        Path = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\PersonalizationCSP'
        Name = 'LockScreenImageUrl'
        PropertyType = 'String'
        Value = $wallpaper
    }
)

foreach ($key in $registryKeys) {
    New-ItemProperty @key -Force
}

Write-Output "Wallpaper installed successfully."