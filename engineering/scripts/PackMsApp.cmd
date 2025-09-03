@echo off
set AppSourceDir=%~dpfn1
set PASopaExec=%~dpfn2

setlocal enabledelayedexpansion
if exist "%AppSourceDir%\CanvasApps" (
    for /D %%f in ("%AppSourceDir%\CanvasApps\*") do (
        set "basename=%%~nxf"
        set "output_path=%AppSourceDir%\CanvasApps\!basename!.msapp"

        if exist "%PASopaExec%" (
            echo "Running PASopa.exe to pack %%f into !output_path!"
            "%PASopaExec%" -pack "!output_path!" "%%f"

            rmdir "%%f" /S /Q
        ) else (
            echo "PASopa.exe not found at: %PASopaExec%"
            exit /b 1
        )
    )
) else (
    echo "Directory does not exist: %AppSourceDir%\CanvasApps"
    exit /b 1
)
