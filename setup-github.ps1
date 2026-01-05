# Script para configurar Git y subir a GitHub
# Ejecutar desde PowerShell: .\setup-github.ps1

Write-Host "=== Configuración de Git para WATEROLOGIES Presentation ===" -ForegroundColor Cyan
Write-Host ""

# Verificar si git está instalado
try {
    $gitVersion = git --version 2>&1
    Write-Host "✓ Git encontrado: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Git no está instalado" -ForegroundColor Red
    Write-Host "Por favor instala Git desde: https://git-scm.com/download/win" -ForegroundColor Yellow
    Write-Host "Luego ejecuta este script nuevamente." -ForegroundColor Yellow
    exit 1
}

# Verificar si estamos en la carpeta correcta
if (-not (Test-Path "package.json")) {
    Write-Host "✗ Error: No se encuentra package.json" -ForegroundColor Red
    Write-Host "Por favor ejecuta este script desde la carpeta del proyecto" -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "Este script va a:" -ForegroundColor Cyan
Write-Host "1. Inicializar git (si no está inicializado)" -ForegroundColor White
Write-Host "2. Crear commit inicial" -ForegroundColor White
Write-Host "3. Configurar el repositorio remoto" -ForegroundColor White
Write-Host ""

$continue = Read-Host "¿Continuar? (S/N)"
if ($continue -ne "S" -and $continue -ne "s") {
    Write-Host "Cancelado." -ForegroundColor Yellow
    exit 0
}

# Inicializar git si no está inicializado
if (-not (Test-Path ".git")) {
    Write-Host ""
    Write-Host "Inicializando git..." -ForegroundColor Cyan
    git init
    Write-Host "✓ Git inicializado" -ForegroundColor Green
} else {
    Write-Host ""
    Write-Host "✓ Git ya está inicializado" -ForegroundColor Green
}

# Agregar archivos
Write-Host ""
Write-Host "Agregando archivos..." -ForegroundColor Cyan
git add .
Write-Host "✓ Archivos agregados" -ForegroundColor Green

# Crear commit
Write-Host ""
Write-Host "Creando commit inicial..." -ForegroundColor Cyan
git commit -m "Initial commit: WATEROLOGIES GTM Presentation" 2>&1 | Out-Null
if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Commit creado" -ForegroundColor Green
} else {
    Write-Host "⚠ No hay cambios para commitear o el commit falló" -ForegroundColor Yellow
}

# Solicitar URL del repositorio
Write-Host ""
Write-Host "=== Configuración del repositorio remoto ===" -ForegroundColor Cyan
Write-Host ""
Write-Host "Por favor crea un repositorio en GitHub:" -ForegroundColor Yellow
Write-Host "1. Ve a https://github.com/new" -ForegroundColor White
Write-Host "2. Nombre: waterologies-presentation" -ForegroundColor White
Write-Host "3. Elige Privado o Público" -ForegroundColor White
Write-Host "4. NO marques 'Initialize with README'" -ForegroundColor White
Write-Host "5. Click en 'Create repository'" -ForegroundColor White
Write-Host ""

$repoUrl = Read-Host "Pega la URL del repositorio (ej: https://github.com/usuario/waterologies-presentation.git)"

if ($repoUrl -eq "") {
    Write-Host "⚠ URL no proporcionada. Puedes configurarlo después con:" -ForegroundColor Yellow
    Write-Host "git remote add origin <URL>" -ForegroundColor White
    Write-Host "git branch -M main" -ForegroundColor White
    Write-Host "git push -u origin main" -ForegroundColor White
    exit 0
}

# Configurar remoto
Write-Host ""
Write-Host "Configurando repositorio remoto..." -ForegroundColor Cyan
git remote remove origin 2>&1 | Out-Null
git remote add origin $repoUrl
Write-Host "✓ Remoto configurado: $repoUrl" -ForegroundColor Green

# Cambiar a rama main
git branch -M main 2>&1 | Out-Null

Write-Host ""
Write-Host "=== ¡Listo! ===" -ForegroundColor Green
Write-Host ""
Write-Host "Ahora ejecuta para subir el código:" -ForegroundColor Cyan
Write-Host "git push -u origin main" -ForegroundColor White
Write-Host ""
Write-Host "Luego ve a https://vercel.com/new para deployar" -ForegroundColor Cyan


