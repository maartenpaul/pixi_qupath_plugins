@echo off
REM Get the directory where this script is located
SET SCRIPT_DIR=%~dp0

REM Set CELLPOSE_ENV relative to the script location
SET CELLPOSE_ENV=%SCRIPT_DIR%.pixi\envs\default

REM Set up PATH with the environment
SET PATH=%CELLPOSE_ENV%\Library\bin;%CELLPOSE_ENV%\Scripts;%CELLPOSE_ENV%;%PATH%
SET CONDA_PREFIX=%CELLPOSE_ENV%

REM Call python with all arguments
"%CELLPOSE_ENV%\python.exe" %*