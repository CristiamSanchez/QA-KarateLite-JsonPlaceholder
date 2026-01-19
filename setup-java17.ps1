# Script para configurar Java 17 en la sesión actual de PowerShell
# Ejecuta este script antes de trabajar en el proyecto

Write-Host "=== Configurando Java 17 para esta sesión ===" -ForegroundColor Cyan

$env:JAVA_HOME = "C:\Program Files\Eclipse Adoptium\jdk-17.0.10.7-hotspot"
$env:Path = "$env:JAVA_HOME\bin;$env:Path"

Write-Host "`nJava 17 configurado exitosamente!" -ForegroundColor Green
Write-Host "Esta configuración solo afecta esta sesión de PowerShell`n" -ForegroundColor Yellow

# Verificar
java -version
Write-Host ""
mvn -version

Write-Host "`nAhora puedes ejecutar: mvn clean test" -ForegroundColor Cyan
