# Detección de tecla ESC global
$code = @'
[DllImport("user32.dll")]
public static extern short GetAsyncKeyState(int vKey);
'@
$WinApi = Add-Type -MemberDefinition $code -Name "WinApi" -PassThru

Add-Type -AssemblyName System.Windows.Forms
$wshell = New-Object -ComObject WScript.Shell

$host.ui.RawUI.WindowTitle = "Pegador Ultra Rápido"
Clear-Host

Write-Host "1. Copia tus celdas de Excel."
Write-Host "2. Presiona Enter aquí."
Write-Host "3. Presiona ESC para detener." -ForegroundColor Yellow

[void][System.Console]::ReadLine()

Write-Host "Iniciando en 2 segundos..." -ForegroundColor Green
Start-Sleep -Seconds 2

$lineas = Get-Clipboard | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne "" }

Start-Sleep -Milliseconds 300

foreach ($linea in $lineas) {
    if ($WinApi::GetAsyncKeyState(0x1B) -band 0x8000) { break }

    $wshell.SendKeys($linea)
    Start-Sleep -Milliseconds 300

    $wshell.SendKeys("{ENTER}")
    Start-Sleep -Milliseconds 200
}

Write-Host "`nProceso terminado." -ForegroundColor Green