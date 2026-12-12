@echo off
rem Lanzador Windows para Ver metadatos del destino (delega en el .ps1 de esta carpeta)
setlocal
powershell -ExecutionPolicy Bypass -File "%~dp0sc-autoinst-kali-kali-mountainpi.ps1" %*
exit /b %ERRORLEVEL%
