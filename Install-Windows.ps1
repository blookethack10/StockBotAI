$ErrorActionPreference = "Stop"
$folder = Split-Path -Parent $MyInvocation.MyCommand.Path
$target = Join-Path $folder "Start-StockBotAI.bat"
$desktop = [Environment]::GetFolderPath("Desktop")
$linkPath = Join-Path $desktop "StockBot AI.lnk"
$wsh = New-Object -ComObject WScript.Shell
$shortcut = $wsh.CreateShortcut($linkPath)
$shortcut.TargetPath = $target
$shortcut.WorkingDirectory = $folder
$shortcut.Description = "Start StockBot AI local shopping dashboard"
$shortcut.Save()
Write-Host "Desktop shortcut created: $linkPath"
Write-Host "Double-click StockBot AI on your desktop to start the app."
