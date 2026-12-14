@echo off
setlocal
cd /d "C:\projects\spring-boot project\bank_microservices\microservicesWithSpringCloudGateway-6\loans"
if errorlevel 1 (
  > "C:\projects\spring-boot project\bank_microservices\microservicesWithSpringCloudGateway-6\build-scripts\.build-logs\loans.done" echo 1
  exit /b 1
)
call mvn compile jib:dockerBuild > "C:\projects\spring-boot project\bank_microservices\microservicesWithSpringCloudGateway-6\build-scripts\.build-logs\loans.log" 2>&1
set "RC=%ERRORLEVEL%"
> "C:\projects\spring-boot project\bank_microservices\microservicesWithSpringCloudGateway-6\build-scripts\.build-logs\loans.done" echo %RC%
exit /b %RC%
