@echo off
title ADSS 2025 Application Runner

echo ==============================
echo   Welcome to ADSS 2025
echo ==============================
echo.
echo Choose mode:
echo   1 - CLI
echo   2 - GUI
set /p choice=Enter your choice [1/2]:

if "%choice%"=="1" (
    echo.
    echo Launching CLI...
    java -cp "release/03/adss2025_v03.jar;release/03/lib/*" StartMain CLI
    goto end
)

if "%choice%"=="2" (
    echo.
    echo Launching GUI...
    java --module-path "release/03/lib" ^
         --add-modules javafx.base,javafx.controls,javafx.fxml,javafx.graphics,javafx.media,javafx.web,javafx.swing,javafx.swt ^
         -cp "release/03/adss2025_v03.jar;release/03/lib/*" StartMain GUI
    goto end
)

echo Invalid choice. Exiting...

:end
pause
