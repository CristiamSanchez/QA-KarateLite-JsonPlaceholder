# Script para ejecutar las pruebas con Java 17
# Mantiene Java 1.8 como predeterminado en el sistema

Write-Host "=== Configurando Java 17 para este proyecto ===" -ForegroundColor Cyan

# Configurar Java 17 solo para esta sesión
$env:JAVA_HOME = "C:\Program Files\Eclipse Adoptium\jdk-17.0.10.7-hotspot"
$env:Path = "$env:JAVA_HOME\bin;$env:Path"

# Verificar versiones
Write-Host "`nVerificando versiones:" -ForegroundColor Yellow
java -version
Write-Host ""
mvn -version

# Ejecutar las pruebas
Write-Host "`n=== Ejecutando pruebas de Karate ===" -ForegroundColor Green
mvn clean test

Write-Host "`n=== Pruebas completadas ===" -ForegroundColor Cyan
Write-Host "`nPara ver los reportes ejecuta: .\view-reports.ps1" -ForegroundColor Yellow
Write-Host "O abre manualmente: target\karate-reports\karate-summary.html`n" -ForegroundColor Yellow
