$wallpaper = "C:\Windows\Web\Wallpaper\Company\Desktop.jpg"

# Registry paths and keys
$registryCheck = @{
    'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Personalization' = @('LockScreenImage','NoChangingLockScreen')
    'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\PersonalizationCSP' = @('LockScreenImageStatus','LockScreenImagePath','LockScreenImageUrl')
}

$registryOk = $true

# Validate the keys
foreach ($path in $registryCheck.Keys) {
    foreach ($name in $registryCheck[$path]) {
        $value = Get-ItemProperty -Path $path -Name $name -ErrorAction SilentlyContinue |
            Select-Object -ExpandProperty $name
        
        if ($null -eq $value -or ($name -eq 'LockScreenImage' -and $value -ne $wallpaper) -or ($name -eq 'LockScreenImagePath' -and $value -ne $wallpaper) -or ($name -eq 'LockScreenImageUrl' -and $value -ne $wallpaper)) {
            $registryOk = $false
        }
    }
}

if ((Test-Path $wallpaper) -and $registryOk) {
    Write-Output "Detected"
    exit 0
} else {
    Write-Output "Not Detected"
    exit 1
}
