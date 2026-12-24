@echo off
rem Builds dist\LineageOSDownloader.exe, a standalone EXE that needs neither Python nor .NET.
rem Uses Python 3.13 by default. To use another interpreter: set PYTHON=C:\path\to\python.exe
setlocal
cd /d "%~dp0"
if not defined PYTHON set PYTHON=py -3.13

rem Fixed values make two builds of the same source byte-for-byte identical.
set PYTHONHASHSEED=1
set SOURCE_DATE_EPOCH=1735689600

%PYTHON% -m venv --clear .venv || exit /b 1
.venv\Scripts\python.exe -m pip install --disable-pip-version-check -r requirements-build.txt || exit /b 1
.venv\Scripts\pyinstaller.exe --clean --noconfirm --onefile --windowed --name LineageOSDownloader ^
    --icon "%CD%\icon.ico" --add-data "%CD%\icon.ico;." --specpath build LineageOSDownloader.py || exit /b 1
echo Done: %CD%\dist\LineageOSDownloader.exe
