@echo off
setlocal
cd /d "C:\projects\spring-boot project\bank_microservices\microservicesWithSpringCloudGateway-6\cards"
if errorlevel 1 (
  > "C:\projects\spring-boot project\bank_microservices\microservicesWithSpringCloudGateway-6\build-scripts\.build-logs\cards.done" echo 1
  exit /b 1
)
call mvn compile jib:dockerBuild > "C:\projects\spring-boot project\bank_microservices\microservicesWithSpringCloudGateway-6\build-scripts\.build-logs\cards.log" 2>&1
set "RC=%ERRORLEVEL%"
> "C:\projects\spring-boot project\bank_microservices\microservicesWithSpringCloudGateway-6\build-scripts\.build-logs\cards.done" echo %RC%
exit /b %RC%
