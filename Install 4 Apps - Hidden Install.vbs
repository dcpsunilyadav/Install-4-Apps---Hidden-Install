@echo off
:: Update the WinGet catalog source silently
winget source update >nul 2>&1

:: Install Applications Silently with zero window output
winget install --id 7zip.7zip --silent --accept-package-agreements --accept-source-agreements --scope machine >nul 2>&1
winget install --id WhatsApp.WhatsApp --silent --accept-package-agreements --accept-source-agreements --scope machine >nul 2>&1
winget install --id Telegram.TelegramDesktop --silent --accept-package-agreements --accept-source-agreements --scope machine >nul 2>&1
winget install --id UltraVNC.UltraVNC --silent --accept-package-agreements --accept-source-agreements --scope machine >nul 2>&1

:: Show the final success popup
powershell -Command "[System.Reflection.Assembly]::LoadWithPartialName('System.Windows.Forms'); [System.Windows.Forms.MessageBox]::Show('Installation Completed.', 'Status', [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Information)"
exit