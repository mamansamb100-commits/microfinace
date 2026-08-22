@echo off
setlocal
set "JAVA_HOME=C:\Users\maman\.jdks\openjdk-25.0.1"
set "TOMCAT_HOME=C:\apache-tomcat-10.1.56"
set "PATH=%JAVA_HOME%\bin;%PATH%"

echo Verification Java :
java -version
if errorlevel 1 goto :error

echo.
echo Compilation Maven...
call mvn clean package -DskipTests
if errorlevel 1 goto :error

if not exist "%TOMCAT_HOME%\webapps" goto :error
copy /Y "target\microfinance.war" "%TOMCAT_HOME%\webapps\microfinance.war"
if errorlevel 1 goto :error

echo.
echo Demarrage de Tomcat...
call "%TOMCAT_HOME%\bin\catalina.bat" run
goto :end

:error
echo.
echo ERREUR : verifie JAVA_HOME, TOMCAT_HOME, Maven et PostgreSQL.
pause
exit /b 1

:end
endlocal
