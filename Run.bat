@echo off
setlocal
REM dotnet publish -c release  -r win-x64 --self-contained -p:PublishSingleFile=true  -p:PublishReadyToRun=true
set "PROJECT=%~dp0CsGrafeq\CsGrafeqApplication\CsGrafeqApplication.Desktop\CsGrafeqApplication.Desktop.csproj"
set "RUNTIME=win-x64"
set "OUTPUT=%~dp0publish-r2r"

dotnet.exe publish "%PROJECT%" ^
    -c Release ^
    -r "%RUNTIME%" ^
    -p:PublishReadyToRun=true ^
    -p:PublishSingleFile=true ^
    --self-contained ^
    --output "%OUTPUT%" 
cd %OUTPUT%
del /s /q "*.pdb"
ren "*.exe" "CsGrafeq.exe"
start "" CsGrafeq.exe
exit /b 0