@echo off
rem Minimal Gradle wrapper launcher for FAST ULTRA BOOST.
rem Requires gradle\wrapper\gradle-wrapper.jar. If missing run: gradle wrapper --gradle-version 8.7
set APP_HOME=%~dp0
set WRAPPER_JAR=%APP_HOME%gradle\wrapper\gradle-wrapper.jar
if not exist "%WRAPPER_JAR%" (
    echo ERROR: gradle\wrapper\gradle-wrapper.jar is missing.
    echo Generate it with: gradle wrapper --gradle-version 8.7
    exit /b 1
)
if defined JAVA_HOME (set JAVACMD=%JAVA_HOME%\bin\java.exe) else (set JAVACMD=java.exe)
"%JAVACMD%" -Xmx64m -Xms64m -classpath "%WRAPPER_JAR%" org.gradle.wrapper.GradleWrapperMain %*
