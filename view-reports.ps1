# Script para ver los reportes de Karate en el navegador
Write-Host "=== Abriendo reportes de Karate ===" -ForegroundColor Cyan

$reportPath = "target\karate-reports"

if (Test-Path $reportPath) {
    Write-Host "`nReportes disponibles:" -ForegroundColor Green
    Write-Host "1. Reporte General (Summary)" -ForegroundColor Yellow
    Write-Host "2. Posts Endpoint" -ForegroundColor Yellow
    Write-Host "3. Albums Endpoint" -ForegroundColor Yellow
    Write-Host "4. Users Endpoint" -ForegroundColor Yellow
    Write-Host "5. Timeline" -ForegroundColor Yellow
    Write-Host "6. Tags" -ForegroundColor Yellow
    Write-Host ""
    
    $option = Read-Host "Selecciona el reporte a abrir (1-6)"
    
    switch ($option) {
        "1" { 
            Write-Host "Abriendo reporte general..." -ForegroundColor Cyan
            Start-Process "$reportPath\karate-summary.html"
        }
        "2" { 
            Write-Host "Abriendo reporte de Posts..." -ForegroundColor Cyan
            Start-Process "$reportPath\features.posts.posts.html"
        }
        "3" { 
            Write-Host "Abriendo reporte de Albums..." -ForegroundColor Cyan
            Start-Process "$reportPath\features.albums.albums.html"
        }
        "4" { 
            Write-Host "Abriendo reporte de Users..." -ForegroundColor Cyan
            Start-Process "$reportPath\features.users.users.html"
        }
        "5" { 
            Write-Host "Abriendo Timeline..." -ForegroundColor Cyan
            Start-Process "$reportPath\karate-timeline.html"
        }
        "6" { 
            Write-Host "Abriendo reporte de Tags..." -ForegroundColor Cyan
            Start-Process "$reportPath\karate-tags.html"
        }
        default { 
            Write-Host "Abriendo todos los reportes..." -ForegroundColor Cyan
            Start-Process "$reportPath\karate-summary.html"
            Start-Sleep -Seconds 1
            Start-Process "$reportPath\features.posts.posts.html"
            Start-Sleep -Seconds 1
            Start-Process "$reportPath\features.albums.albums.html"
            Start-Sleep -Seconds 1
            Start-Process "$reportPath\features.users.users.html"
        }
    }
} else {
    Write-Host "`nNo se encontraron reportes. Ejecuta primero: .\run-tests.ps1" -ForegroundColor Red
}
