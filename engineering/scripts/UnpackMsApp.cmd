@echo off
set AppSourceDir=%~dpfn1
set PASopaExec=%~dpfn2

setlocal enabledelayedexpansion
if exist "%AppSourceDir%\CanvasApps" (
    for %%f in ("%AppSourceDir%\CanvasApps\*.msapp") do (
        set "basename=%%~nf"
        set "output_path=%AppSourceDir%\CanvasApps\!basename!"

        echo "Creating output directory: !output_path!"
        mkdir "!output_path!"
        if exist "%PASopaExec%" (
            echo "Running PASopa.exe to unpack %%f into !output_path!"
            "%PASopaExec%" -unpack "%%f" "!output_path!"

            del "%%f" /S /Q
        ) else (
            echo "PASopa.exe not found at: %PASopaExec%"
            exit /b 1
        )
    )
) else (
    echo "Directory does not exist: %AppSourceDir%\CanvasApps"
    exit /b 1
)
