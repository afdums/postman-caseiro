@echo off
rem Abre o Postman Caseiro num Chrome separado com CORS desabilitado.
rem O perfil isolado (--user-data-dir) e obrigatorio para o --disable-web-security funcionar
rem e evita afetar o seu Chrome normal. Use esta janela SOMENTE para testar APIs.

set "CHROME=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME%" set "CHROME=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME%" set "CHROME=%LocalAppData%\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME%" (
  echo Chrome nao encontrado. Ajuste o caminho no executar.bat.
  pause
  exit /b 1
)

start "" "%CHROME%" ^
  --disable-web-security ^
  --allow-file-access-from-files ^
  --user-data-dir="%TEMP%\chrome-sem-cors" ^
  "%~dp0postman-caseiro.html"
