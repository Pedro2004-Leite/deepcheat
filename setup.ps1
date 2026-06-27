# DeepSeek Setup — executa uma vez como Administrador
# Requisitos: uv instalado (https://docs.astral.sh/uv/getting-started/installation/)

$ErrorActionPreference = "Stop"
$DeepSeekDir = "C:\DeepSeek"
$FccDir = "$DeepSeekDir\free-claude-code"

# 1. Verificar uv
if (-not (Get-Command uv -ErrorAction SilentlyContinue)) {
    Write-Host "uv nao encontrado. A instalar..." -ForegroundColor Yellow
    irm https://astral.sh/uv/install.ps1 | iex
    $env:PATH = [System.Environment]::GetEnvironmentVariable("PATH", "User") + ";" + $env:PATH
}

# 2. Clonar free-claude-code
if (Test-Path $FccDir) {
    Write-Host "free-claude-code ja existe em $FccDir" -ForegroundColor Cyan
} else {
    Write-Host "A clonar free-claude-code..." -ForegroundColor Cyan
    git clone https://github.com/Alishahryar1/free-claude-code.git $FccDir
}

# 3. Aplicar patch com correcoes ao DeepSeek
$PatchFile = "$DeepSeekDir\deepseek-fixes.patch"
if (Test-Path $PatchFile) {
    Write-Host "A aplicar patch de correcoes ao DeepSeek..." -ForegroundColor Cyan
    Push-Location $FccDir
    git apply $PatchFile
    Pop-Location
} else {
    Write-Host "Patch nao encontrado, a ignorar." -ForegroundColor Yellow
}

# 4. Instalar dependencias
Write-Host "A instalar dependencias..." -ForegroundColor Cyan
Push-Location $FccDir
uv sync
Pop-Location

# 5. Configurar API key
Write-Host ""
Write-Host "=== CONFIGURACAO ===" -ForegroundColor Green
Write-Host "1. Abre o Admin UI apos iniciar o servidor"
Write-Host "2. Cola a tua DeepSeek API key (https://platform.deepseek.com/api_keys)"
Write-Host "3. Define MODEL = deepseek/deepseek-chat"
Write-Host "4. Clica Validate -> Apply"
Write-Host ""
Write-Host "Setup completo. Agora segue o fluxo em README.md" -ForegroundColor Green
