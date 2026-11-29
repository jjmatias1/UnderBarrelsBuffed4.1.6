@echo off
setlocal
cd /d "%~dp0"
where dotnet >nul 2>&1
if errorlevel 1 goto sdkerror
set /p "ROOT=Informe o caminho da pasta SPT_Runtime (sem aspas): "
if not exist "%ROOT%\SPTarkov.Server.Core.dll" goto patherror
if not exist "%ROOT%\SemanticVersioning.dll" goto patherror
dotnet build UnderbarrelsBuffed.csproj -c Release -p:SptServerDir="%ROOT%"
if errorlevel 1 goto fail
mkdir "%~dp0dist\SPT_Runtime\user\mods\UnderbarrelsBuffed" 2>nul
copy /Y "bin\Release\net10.0\UnderbarrelsBuffed.dll" "%~dp0dist\SPT_Runtime\user\mods\UnderbarrelsBuffed\UnderbarrelsBuffed.dll"
if errorlevel 1 goto fail
echo DLL criada na pasta dist. Remova a versao antiga antes de instalar.
pause
exit /b 0
:sdkerror
echo Instale o SDK .NET 10: https://dotnet.microsoft.com/download/dotnet/10.0
goto fail
:patherror
echo Pasta incorreta ou dependencias ausentes.
:fail
echo Compilacao nao concluida. Envie o erro exibido.
pause
exit /b 1
