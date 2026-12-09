@echo off
rem Junta os logs do LarpCity / Neo em um ZIP na Area de Trabalho (veja enviar-logs.ps1).
rem Coloque este arquivo e o enviar-logs.ps1 juntos, em qualquer lugar, e de duplo clique.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0enviar-logs.ps1" %*
pause
