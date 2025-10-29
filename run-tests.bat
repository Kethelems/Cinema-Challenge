@echo off
echo ========================================
echo Cinema App - Executando Testes
echo ========================================

echo.
echo 1. Verificando se MongoDB está rodando...
tasklist /FI "IMAGENAME eq mongod.exe" 2>NUL | find /I /N "mongod.exe">NUL
if "%ERRORLEVEL%"=="0" (
    echo ✓ MongoDB está rodando
) else (
    echo ❌ MongoDB não está rodando
    echo Iniciando MongoDB...
    start "" "C:\Program Files\MongoDB\Server\7.0\bin\mongod.exe" --dbpath "C:\data\db"
    timeout /t 5 /nobreak >nul
)

echo.
echo 2. Iniciando Backend (API)...
cd /d "c:\Users\Kethelem\Downloads\cinema\cinema-challenge-back-main\cinema-challenge-back-main"
start "Cinema API" cmd /k "npm run dev"
timeout /t 10 /nobreak >nul

echo.
echo 3. Iniciando Frontend...
cd /d "c:\Users\Kethelem\Downloads\cinema\cinema-challenge-front-main\cinema-challenge-front-main"
start "Cinema Frontend" cmd /k "npm run dev"
timeout /t 10 /nobreak >nul

echo.
echo 4. Executando seed do banco de dados...
cd /d "c:\Users\Kethelem\Downloads\cinema\cinema-challenge-back-main\cinema-challenge-back-main"
npm run seed

echo.
echo 5. Aguardando serviços iniciarem...
timeout /t 15 /nobreak >nul

echo.
echo 6. Verificando configuração de credenciais...
cd /d "c:\Users\Kethelem\Downloads\cinema-app-challenge-main\cinema-app-challenge-main\automated-tests-back\resources\variables"
if not exist "credentials.resource" (
    echo ❌ ERRO: Arquivo credentials.resource não encontrado!
    echo ℹ️  Copie credentials.template para credentials.resource e configure
    pause
    exit /b 1
)

echo.
echo 7. Executando testes automatizados...
cd /d "c:\Users\Kethelem\Downloads\cinema-app-challenge-main\cinema-app-challenge-main\automated-tests-back"
robot --outputdir results tests/

echo.
echo ========================================
echo Testes concluídos!
echo Verifique os resultados em: results/report.html
echo ========================================
pause
