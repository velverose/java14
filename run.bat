@echo off
chcp 65001 >nul
setlocal
if defined JAVA_HOME (
    set "JAVAC=%JAVA_HOME%\bin\javac.exe"
    set "JAVA=%JAVA_HOME%\bin\java.exe"
) else (
    set "JAVAC=javac"
    set "JAVA=java"
)
"%JAVAC%" -encoding UTF-8 Main.java
if errorlevel 1 exit /b 1
"%JAVA%" Main
