$TargetUser = "Student"
$HivePath   = "C:\Users\$TargetUser\NTUSER.DAT"

reg load HKU\TempUser $HivePath

New-Item -Path "Registry::HKEY_USERS\TempUser\Software\Microsoft\Windows\CurrentVersion\Policies\ActiveDesktop" -Force | Out-Null
Set-ItemProperty -Path "Registry::HKEY_USERS\TempUser\Software\Microsoft\Windows\CurrentVersion\Policies\ActiveDesktop" -Name "NoChangingWallPaper" -Value 1 -Type DWord

New-Item -Path "Registry::HKEY_USERS\TempUser\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" -Force | Out-Null
Set-ItemProperty -Path "Registry::HKEY_USERS\TempUser\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" -Name "NoThemesTab" -Value 1 -Type DWord

$DesktopRegPath = "Registry::HKEY_USERS\TempUser\Control Panel\Desktop"
Set-ItemProperty -Path $DesktopRegPath -Name "WallpaperStyle" -Value "10" -Type String
Set-ItemProperty -Path $DesktopRegPath -Name "TileWallpaper" -Value "0" -Type String

$Acl = Get-Acl -Path $DesktopRegPath
$Acl.SetAccessRuleProtection($true, $true)
$UserAccount = New-Object System.Security.Principal.NTAccount($TargetUser)
$Acl.PurgeAccessRules($UserAccount)
$RuleUser = New-Object System.Security.AccessControl.RegistryAccessRule($UserAccount, "ReadKey", "ContainerInherit,ObjectInherit", "None", "Allow")
$Acl.AddAccessRule($RuleUser)
Set-Acl -Path $DesktopRegPath -AclObject $Acl

Remove-Variable Acl, RuleUser, UserAccount -ErrorAction SilentlyContinue

# force specific wallpaper
# New-Item -Path "Registry::HKEY_USERS\TempUser\Software\Microsoft\Windows\CurrentVersion\Policies\System" -Force | Out-Null
# Set-ItemProperty -Path "Registry::HKEY_USERS\TempUser\Software\Microsoft\Windows\CurrentVersion\Policies\System" -Name "Wallpaper" -Value "C:\TAPETY\winter-1680.jpg" -Type String
# Set-ItemProperty -Path "Registry::HKEY_USERS\TempUser\Software\Microsoft\Windows\CurrentVersion\Policies\System" -Name "WallpaperStyle" -Value "10" -Type String

[gc]::Collect()
Start-Sleep -Seconds 2
reg unload HKU\TempUser

New-Item -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Personalization" -Force | Out-Null
Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Personalization" -Name "NoChangingLockScreen" -Value 1 -Type DWord

New-Item -Path "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" -Force | Out-Null
Set-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" -Name "SettingsPageVisibility" -Value "hide:personalization;personalization-background;personalization-colors;personalization-lockscreen;personalization-themes;regionlanguage;regionlanguage-languageoptions" -Type String
