$TargetUser = "Jadwiga"
$HivePath   = "C:\Users\$TargetUser\NTUSER.DAT"

reg load HKU\TempUser $HivePath

New-Item -Path "Registry::HKEY_USERS\TempUser\Software\Microsoft\Windows\CurrentVersion\Policies\ActiveDesktop" -Force | Out-Null
Set-ItemProperty -Path "Registry::HKEY_USERS\TempUser\Software\Microsoft\Windows\CurrentVersion\Policies\ActiveDesktop" -Name "NoChangingWallPaper" -Value 1 -Type DWord

New-Item -Path "Registry::HKEY_USERS\TempUser\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" -Force | Out-Null
Set-ItemProperty -Path "Registry::HKEY_USERS\TempUser\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" -Name "NoThemesTab" -Value 1 -Type DWord
Set-ItemProperty -Path "Registry::HKEY_USERS\TempUser\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" -Name "SettingsPageVisibility" -Value "hide:personalization;personalization-background;personalization-colors;personalization-lockscreen;personalization-themes;regionlanguage;regionlanguage-languageoptions" -Type String

# force specific wallpaper
# New-Item -Path "Registry::HKEY_USERS\TempUser\Software\Microsoft\Windows\CurrentVersion\Policies\System" -Force | Out-Null
# Set-ItemProperty -Path "Registry::HKEY_USERS\TempUser\Software\Microsoft\Windows\CurrentVersion\Policies\System" -Name "Wallpaper" -Value "C:\TAPETY\winter-1680.jpg" -Type String
# Set-ItemProperty -Path "Registry::HKEY_USERS\TempUser\Software\Microsoft\Windows\CurrentVersion\Policies\System" -Name "WallpaperStyle" -Value "10" -Type String

[gc]::Collect()
Start-Sleep -Seconds 1
reg unload HKU\TempUser

New-Item -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Personalization" -Force | Out-Null
Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Personalization" -Name "NoChangingLockScreen" -Value 1 -Type DWord

New-Item -Path "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" -Force | Out-Null
Set-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" -Name "SettingsPageVisibility" -Value "hide:personalization;personalization-background;personalization-colors;personalization-lockscreen;personalization-themes;regionlanguage;regionlanguage-languageoptions" -Type String
