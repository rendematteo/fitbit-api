@echo off
REM run.cmd - atajo universal (evita el bloqueo de ExecutionPolicy en .ps1)
REM Uso: .\run auth | .\run test | .\run sync
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0run.ps1" %*
