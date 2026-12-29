@echo off
if exist "%~dp0..\..\python_path.txt" (
    for /f "usebackq delims=" %%P in ("%~dp0..\..\python_path.txt") do (
        if exist "%%P" if exist "%%~dpPpython.exe" (
            set "PYW=%%P"
            set "PY=%%~dpPpython.exe"
            exit /b 0
        )
    )
)
where pythonw >nul 2>&1 && (set "PYW=pythonw" & set "PY=python") || (set "PYW=%USERPROFILE%\anaconda3\pythonw.exe" & set "PY=%USERPROFILE%\anaconda3\python.exe")
