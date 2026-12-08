# Removes Disintegration Studio from Photoshop.
$upia = Join-Path ${env:CommonProgramFiles} 'Adobe\Adobe Desktop Common\RemoteComponents\UPI\UnifiedPluginInstallerAgent\UnifiedPluginInstallerAgent.exe'
if (-not (Test-Path $upia)) { Write-Host 'Adobe plugin installer not found.' -ForegroundColor Red; exit 1 }
& $upia /remove 'Disintegration Studio'
# Nova Updater no longer keeps it up to date.
Remove-Item (Join-Path $env:LOCALAPPDATA 'NovaUpdater\apps\disintegration-studio.json') -Force -ErrorAction SilentlyContinue
Write-Host 'Done. Restart Photoshop.'
