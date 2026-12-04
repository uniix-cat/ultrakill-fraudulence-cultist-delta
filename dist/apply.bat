@echo off
setlocal

set "BASE=%~1"
if "%BASE%"=="" set "BASE=Waffle.Fraudulence.dll"

set "OUT=%~2"
if "%OUT%"=="" set "OUT=Waffle.Fraudulence.patched.dll"

set "PATCH=%~dp0Waffle.Fraudulence-v1.0.0-beta.1.xdelta"

xdelta3 -d -f -s "%BASE%" "%PATCH%" "%OUT%"
if errorlevel 1 (
    echo Patch failed.
    exit /b 1
)

echo Patched DLL: %OUT%
certutil -hashfile "%OUT%" SHA256
