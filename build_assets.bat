:: floret - build_assets.bat windows cmd script
:: Convert assets required for building floret into c++ headers (e.g. .ttf fonts)

@echo off
setlocal EnableDelayedExpansion

set "INPUT_DIR=%~1"
set "OUTPUT=%~2"

if "%INPUT_DIR%"=="" set "INPUT_DIR=assets"
if "%OUTPUT%"=="" set "OUTPUT=assets.h"

if not exist "%INPUT_DIR%\" (
    echo Error: Directory "%INPUT_DIR%" does not exist.
    exit /b 1
)

rem create header
(
    echo #pragma once
    echo.
    echo #include ^<cstddef^>
    echo #include ^<cstdint^>
    echo.
    echo namespace Assets {
) > "%OUTPUT%"

rem process all files recursively
for /r "%INPUT_DIR%" %%F in (*) do (
    set "FILE=%%F"

    rem generate identifier from relative path
    set "NAME=%%F"
    set "NAME=!NAME:%INPUT_DIR%\=!"
    set "NAME=!NAME:\=_!"
    set "NAME=!NAME:/=_!"
    set "NAME=!NAME:.=_!"
    set "NAME=!NAME:-=_!"
    set "NAME=!NAME: =_!"

    echo Embedding: %%F

    rem generate byte array and add inline
    xxd -i "%%F" >> "%OUTPUT%.tmp"

    rem replace generated declarations
    powershell -NoProfile -Command ^
        "$p='%OUTPUT%.tmp'; $s=Get-Content $p -Raw; $s=$s -replace 'unsigned char [^\[]+', 'inline unsigned char'; $s=$s -replace 'unsigned int [^\r\n]+_len', 'inline unsigned int'; Set-Content -Path '%OUTPUT%' -Value $s -NoNewline"

    del "%OUTPUT%.tmp" 2>nul
)

(
    echo.
    echo } // namespace Assets
) >> "%OUTPUT%"

echo Generated: %OUTPUT%
