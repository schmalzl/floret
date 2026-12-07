:: floret - build_assets.bat windows cmd script
:: Convert assets required for building floret into c++ headers (e.g. .ttf fonts)


@echo off
setlocal EnableExtensions EnableDelayedExpansion

REM Default directories
set "INPUT_DIR=%~1"
set "OUTPUT_DIR=%~2"

if not defined INPUT_DIR set "INPUT_DIR=assets"
if not defined OUTPUT_DIR set "OUTPUT_DIR=src/generated"

REM Validate input directory
if not exist "%INPUT_DIR%\" (
    echo Error: Input directory "%INPUT_DIR%" does not exist.
    exit /b 1
)

REM Process all files recursively
for /r "%INPUT_DIR%" %%F in (*) do (

    REM Get relative path
    set "RELATIVE=%%F"
    set "RELATIVE=!RELATIVE:%INPUT_DIR%\=!"

    REM Get relative directory and filename
    for %%D in ("!RELATIVE!") do (
        set "RELATIVE_DIR=%%~dpD"
        set "FILENAME=%%~nD"
    )

    REM Remove trailing backslash
    if "!RELATIVE_DIR:~-1!"=="\" set "RELATIVE_DIR=!RELATIVE_DIR:~0,-1!"

    REM Generate output directory and filename
    set "OUTPUT_SUBDIR=%OUTPUT_DIR%\!RELATIVE_DIR!"
    set "OUTPUT_FILE=!OUTPUT_SUBDIR!\!FILENAME!.h"

    REM Create output directory
    if not exist "!OUTPUT_SUBDIR!" mkdir "!OUTPUT_SUBDIR!"

    REM Generate C++ identifier
    set "IDENTIFIER=!FILENAME!"
    set "IDENTIFIER=!IDENTIFIER:.=_!"
    set "IDENTIFIER=!IDENTIFIER:-=_!"
    set "IDENTIFIER=!IDENTIFIER: =_!"

    REM Replace remaining invalid identifier characters using PowerShell
    for /f "delims=" %%A in ('powershell -NoProfile -Command "'!IDENTIFIER!' -replace '[^a-zA-Z0-9_]', '_'"') do (
        set "IDENTIFIER=%%A"
    )

    REM Prefix identifiers starting with numbers
    echo(!IDENTIFIER!| findstr /r "^[0-9]" >nul
    if not errorlevel 1 set "IDENTIFIER=_!IDENTIFIER!"

    echo Generating: !OUTPUT_FILE!

    REM Generate header
    (
        echo #pragma once
        echo.
        echo #include ^<cstddef^>
        echo.
        echo namespace Assets {
        echo.
    ) > "!OUTPUT_FILE!"

    REM Generate byte array
    xxd -i "%%F" > "!OUTPUT_FILE!.tmp"

    REM Rename variables and add inline
    powershell -NoProfile -Command ^
        "$s = Get-Content -LiteralPath '!OUTPUT_FILE!.tmp' -Raw;" ^
        "$s = $s -replace 'unsigned char [^\[]+', 'inline unsigned char !IDENTIFIER!_data';" ^
        "$s = $s -replace 'unsigned int [^\r\n]+_len', 'inline unsigned int !IDENTIFIER!_size';" ^
        "Set-Content -LiteralPath '!OUTPUT_FILE!' -Value $s -NoNewline -Append"

    del "!OUTPUT_FILE!.tmp"

    REM Close namespace
    echo.>> "!OUTPUT_FILE!"
    echo } // namespace Assets>> "!OUTPUT_FILE!"
)

echo.
echo Asset headers generated successfully.

endlocal
