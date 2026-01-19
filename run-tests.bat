@echo off
REM Script para ejecutar las pruebas con Java 17
REM Mantiene Java 1.8 como predeterminado en el sistema

echo === Configurando Java 17 para este proyecto ===

REM Configurar Java 17 solo para esta sesión
set "JAVA_HOME=C:\Program Files\Eclipse Adoptium\jdk-17.0.10.7-hotspot"
set "PATH=%JAVA_HOME%\bin;%PATH%"

REM Verificar versiones
echo.
echo Verificando versiones:
java -version
echo.
mvn -version

REM Ejecutar las pruebas
echo.
echo === Ejecutando pruebas de Karate ===
mvn clean test

echo.
echo === Pruebas completadas ===
pause
