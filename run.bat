@echo off
title Smart University AMS - JavaFX
setlocal

echo.
echo  ====================================================
echo   Smart University Academic Management System
echo   JavaFX 21 + Oracle JDBC  -  Maven Build
echo  ====================================================
echo.

:: ── Check Java ──────────────────────────────────────────
java -version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo  [ERROR] Java not found. Install JDK 17 or higher.
    echo          Download: https://adoptium.net/
    echo.
    pause
    exit /b 1
)
for /f "tokens=*" %%v in ('java -version 2^>^&1 ^| findstr /i "version"') do echo  Java: %%v

:: ── Check Maven ─────────────────────────────────────────
where mvn >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo  [ERROR] Maven not found in PATH.
    echo          Download: https://maven.apache.org/download.cgi
    echo          Then add  C:\apache-maven-x.x.x\bin  to PATH
    echo.
    pause
    exit /b 1
)
for /f "tokens=*" %%v in ('mvn -version 2^>^&1 ^| findstr /i "apache maven"') do echo  %%v

:: ── Check ojdbc8.jar ────────────────────────────────────
if not exist "lib\ojdbc8.jar" (
    echo.
    echo  [ERROR] lib\ojdbc8.jar not found!
    echo          The jar is included in the zip.
    echo          Make sure lib\ojdbc8.jar exists.
    echo.
    pause
    exit /b 1
)
echo  JDBC : lib\ojdbc8.jar found

echo.
echo  [1/2] Compiling sources...
call mvn clean compile -q
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo  [COMPILE FAILED] See errors above.
    echo.
    pause
    exit /b 1
)
echo  [1/2] Compile OK

echo.
echo  [2/2] Launching JavaFX application...
echo        (Login dialog will appear — use: admin / admin123)
echo.
call mvn javafx:run

echo.
echo  Application exited.
pause
