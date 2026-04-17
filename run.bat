@echo off
chcp 65001 >nul
setlocal
if defined JAVA_HOME (
    set "JAVAC=%JAVA_HOME%\bin\javac.exe"
    set "JAVA=%JAVA_HOME%\bin\java.exe"
) else (
    set "JAVAC=C:\Program Files\Microsoft\jdk-17.0.18.8-hotspot\bin\javac.exe"
    set "JAVA=C:\Program Files\Microsoft\jdk-17.0.18.8-hotspot\bin\java.exe"
)
if not exist "%JAVAC%" (
    echo ERROR: javac not found at %JAVAC%
    exit /b 1
)
if not exist "%JAVA%" (
    echo ERROR: java not found at %JAVA%
    exit /b 1
)
"%JAVAC%" -encoding UTF-8 Main.java
if errorlevel 1 exit /b 1
"%JAVA%" Main
