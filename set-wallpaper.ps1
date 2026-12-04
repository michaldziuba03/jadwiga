$TargetUser   = "Jadwiga"
$NewWallpaper = "C:\TAPETY\winter-1680.jpg"
$HivePath     = "C:\Users\$TargetUser\NTUSER.DAT"

if (-not (Test-Path $NewWallpaper)) {
    Write-Error "Nie znaleziono pliku tapety: $NewWallpaper"
    exit
}

reg load HKU\TempUser $HivePath

$DesktopRegPath = "Registry::HKEY_USERS\TempUser\Control Panel\Desktop"
Set-ItemProperty -Path $DesktopRegPath -Name "Wallpaper" -Value $NewWallpaper -Type String
Set-ItemProperty -Path $DesktopRegPath -Name "WallpaperStyle" -Value "10" -Type String
Set-ItemProperty -Path $DesktopRegPath -Name "TileWallpaper" -Value "0" -Type String

New-Item -Path "Registry::HKEY_USERS\TempUser\Software\Microsoft\Windows\CurrentVersion\Policies\System" -Force | Out-Null
Set-ItemProperty -Path "Registry::HKEY_USERS\TempUser\Software\Microsoft\Windows\CurrentVersion\Policies\System" -Name "WallpaperStyle" -Value "10" -Type String
Remove-Item -Path "Registry::HKEY_USERS\TempUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Wallpapers" -Recurse -Force -ErrorAction SilentlyContinue

$ThemesPath = "C:\Users\$TargetUser\AppData\Roaming\Microsoft\Windows\Themes"
Remove-Item -Path "$ThemesPath\TranscodedWallpaper" -Force -ErrorAction SilentlyContinue
Remove-Item -Path "$ThemesPath\CachedFiles" -Recurse -Force -ErrorAction SilentlyContinue

[gc]::Collect()
Start-Sleep -Seconds 2
reg unload HKU\TempUser

Write-Host "Tapeta dla użytkownika $TargetUser została zmieniona na: $NewWallpaper (tryb Wypełnienie)" -ForegroundColor Green
