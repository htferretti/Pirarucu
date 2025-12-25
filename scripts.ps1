# ===================================
# SCRIPTS POWERSHELL - PROJETO PIRARUCU
# ===================================

# Função para compilar o plugin
function Build-Plugin {
    Write-Host "Compilando plugin..." -ForegroundColor Cyan
    Set-Location pirarucu-plugin
    mvn clean package
    Set-Location ..
    Write-Host "Plugin compilado com sucesso!" -ForegroundColor Green
}

# Função para copiar o plugin para o servidor
function Deploy-Plugin {
    Write-Host "Compilando e instalando plugin no servidor..." -ForegroundColor Cyan
    Set-Location pirarucu-plugin
    mvn clean package
    
    if ($LASTEXITCODE -eq 0) {
        Copy-Item "target\pirarucu-plugin-1.0.0.jar" "..\pirarucu-server\plugins\" -Force
        Set-Location ..
        Write-Host "Plugin instalado com sucesso!" -ForegroundColor Green
    } else {
        Set-Location ..
        Write-Host "Erro ao compilar o plugin!" -ForegroundColor Red
    }
}

# Função para iniciar o servidor
function Start-MinecraftServer {
    Write-Host "Iniciando servidor Minecraft..." -ForegroundColor Cyan
    Set-Location pirarucu-server
    .\start.bat
    Set-Location ..
}

# Função para setup completo
function Setup-Project {
    Write-Host "Configurando projeto Pirarucu..." -ForegroundColor Yellow
    Write-Host ""
    
    # Verificar Java
    Write-Host "Verificando Java..." -ForegroundColor Cyan
    $javaVersion = java -version 2>&1 | Select-String "version"
    Write-Host $javaVersion
    
    # Verificar Maven
    Write-Host "`nVerificando Maven..." -ForegroundColor Cyan
    $mavenVersion = mvn -version | Select-String "Apache Maven"
    Write-Host $mavenVersion
    
    Write-Host "`nCompilando plugin..." -ForegroundColor Cyan
    Build-Plugin
    
    Write-Host "`nCopiando plugin para o servidor..." -ForegroundColor Cyan
    Copy-Item "pirarucu-plugin\target\pirarucu-plugin-1.0.0.jar" "pirarucu-server\plugins\" -Force
    
    Write-Host "`n==================================" -ForegroundColor Green
    Write-Host "Setup concluído com sucesso!" -ForegroundColor Green
    Write-Host "==================================" -ForegroundColor Green
    Write-Host "`nPara iniciar o servidor, execute:" -ForegroundColor Yellow
    Write-Host "  Start-MinecraftServer" -ForegroundColor White
    Write-Host "`nOu navegue até pirarucu-server e execute start.bat" -ForegroundColor Yellow
}

# Função para limpar builds
function Clean-Project {
    Write-Host "Limpando arquivos de build..." -ForegroundColor Cyan
    if (Test-Path "pirarucu-plugin\target") {
        Remove-Item "pirarucu-plugin\target" -Recurse -Force
        Write-Host "Arquivos de build removidos!" -ForegroundColor Green
    } else {
        Write-Host "Nenhum arquivo de build encontrado." -ForegroundColor Yellow
    }
}

# Função para mostrar ajuda
function Show-Help {
    Write-Host "`n==================================" -ForegroundColor Cyan
    Write-Host "COMANDOS DISPONÍVEIS" -ForegroundColor Cyan
    Write-Host "==================================" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Setup-Project" -ForegroundColor Green
    Write-Host "  Configura todo o projeto (primeira vez)" -ForegroundColor Gray
    Write-Host ""
    Write-Host "Build-Plugin" -ForegroundColor Green
    Write-Host "  Compila o plugin" -ForegroundColor Gray
    Write-Host ""
    Write-Host "Deploy-Plugin" -ForegroundColor Green
    Write-Host "  Compila e copia o plugin para o servidor" -ForegroundColor Gray
    Write-Host ""
    Write-Host "Start-MinecraftServer" -ForegroundColor Green
    Write-Host "  Inicia o servidor Minecraft" -ForegroundColor Gray
    Write-Host ""
    Write-Host "Clean-Project" -ForegroundColor Green
    Write-Host "  Remove arquivos de build" -ForegroundColor Gray
    Write-Host ""
    Write-Host "Show-Help" -ForegroundColor Green
    Write-Host "  Mostra esta ajuda" -ForegroundColor Gray
    Write-Host ""
}

# Exportar funções
Export-ModuleMember -Function Build-Plugin, Deploy-Plugin, Start-MinecraftServer, Setup-Project, Clean-Project, Show-Help

# Mostrar ajuda inicial
Write-Host "`nScripts do Projeto Pirarucu carregados!" -ForegroundColor Green
Write-Host "Execute 'Show-Help' para ver os comandos disponíveis.`n" -ForegroundColor Yellow
