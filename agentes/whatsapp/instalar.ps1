# Instalador del agente de WhatsApp (Windows). Texto en ASCII a proposito: PowerShell 5.1.
param([string]$Base = (Join-Path $env:USERPROFILE 'AgenteWhatsApp'), [switch]$SoloPreparar)
$ErrorActionPreference = 'Stop'
$origen = Split-Path -Parent $MyInvocation.MyCommand.Path
$motor  = Join-Path $Base 'motor'
$agente = Join-Path $Base 'agente'
$utf8   = New-Object System.Text.UTF8Encoding($false)

Write-Host '1/4 Comprobando uv (ejecuta el servidor de Claude)...'
function Buscar-Uv {
    $c = Get-Command uv -ErrorAction SilentlyContinue
    if ($c) { return $c.Source }
    foreach ($p in @("$env:LOCALAPPDATA/Microsoft/WinGet/Links/uv.exe", "$env:USERPROFILE/.local/bin/uv.exe")) {
        if (Test-Path $p) { return $p }
    }
    return $null
}
$uv = Buscar-Uv
if (-not $uv) {
    if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
        throw 'Falta winget. Instala "Instalador de aplicacion" desde Microsoft Store y repite.'
    }
    winget install --id astral-sh.uv -e --source winget --accept-package-agreements --accept-source-agreements
    $env:Path = [Environment]::GetEnvironmentVariable('Path','User') + ';' + [Environment]::GetEnvironmentVariable('Path','Machine')
    $uv = Buscar-Uv
    if (-not $uv) { throw 'uv se ha instalado pero no lo encuentro. Cierra esta ventana y vuelve a ejecutar INSTALAR.' }
}

Write-Host '2/4 Copiando archivos...'
# El puente bloquea su .exe mientras corre; se para solo el de esta carpeta.
$exe = Join-Path (Join-Path $motor 'bridge') 'whatsapp-bridge.exe'
Get-Process whatsapp-bridge -ErrorAction SilentlyContinue | Where-Object { $_.Path -eq $exe } | Stop-Process -Force
New-Item -ItemType Directory -Force -Path $motor, $agente | Out-Null
Copy-Item -Path (Join-Path $origen 'motor/*') -Destination $motor -Recurse -Force
# Reinstalar no pisa las reglas ni el seguimiento de Jose.
Get-ChildItem -Path (Join-Path $origen 'agente') -Recurse -File -Force | ForEach-Object {
    $rel = $_.FullName.Substring((Join-Path $origen 'agente').Length + 1)
    $dst = Join-Path $agente $rel
    $deJose = ($rel -eq 'reglas.md') -or ($rel -like 'seguimiento*')
    if (-not ($deJose -and (Test-Path $dst))) {
        New-Item -ItemType Directory -Force -Path (Split-Path -Parent $dst) | Out-Null
        Copy-Item -LiteralPath $_.FullName -Destination $dst -Force
    }
}

Write-Host '3/4 Preparando el servidor de Claude...'
$servidor = Join-Path $motor 'servidor'
& $uv --directory $servidor sync --frozen --no-dev
if ($LASTEXITCODE -ne 0) { throw 'uv no ha podido preparar el servidor. Revisa la conexion a internet.' }
$store = Join-Path (Join-Path $motor 'bridge') 'store'
$cfg = @{ mcpServers = @{ whatsapp = @{
    command = $uv
    args = @('--directory', $servidor, 'run', '--frozen', '--no-dev', 'main.py')
    env = @{
        WHATSAPP_DB_PATH  = (Join-Path $store 'messages.db')
        WHATSMEOW_DB_PATH = (Join-Path $store 'whatsapp.db')
        WHATSAPP_API_URL  = 'http://localhost:8791/api'
    } } } }
[IO.File]::WriteAllText((Join-Path $agente '.mcp.json'), ($cfg | ConvertTo-Json -Depth 6), $utf8)

Write-Host '4/4 Arranque automatico...'
if ($SoloPreparar) { Write-Host 'Preparado (sin arranque).'; exit 0 }
$cmd = Join-Path $motor 'ARRANCAR-WHATSAPP.cmd'
$sh = New-Object -ComObject WScript.Shell
$lnk = $sh.CreateShortcut((Join-Path ([Environment]::GetFolderPath('Startup')) 'Agente WhatsApp.lnk'))
$lnk.TargetPath = $cmd; $lnk.WorkingDirectory = $motor; $lnk.WindowStyle = 7; $lnk.Save()
Start-Process -FilePath $cmd -WorkingDirectory $motor
Write-Host ''
Write-Host 'LISTO. En la otra ventana saldra un QR.'
Write-Host 'Movil: WhatsApp > Ajustes > Dispositivos vinculados > Vincular dispositivo.'
Write-Host "Despues, en Claude Desktop > Code, abre la carpeta: $agente"
