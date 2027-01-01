@echo off
cd /d "%~dp0"

if not exist vendor\bulma.min.css (
    curl.exe -f -L --create-dirs -o vendor\bulma.min.css https://cdn.jsdelivr.net/npm/bulma@0.9.4/css/bulma.min.css
    if errorlevel 1 goto failed
)

call npx --yes purgecss --css vendor/bulma.min.css --content index.html --output css
if errorlevel 1 goto failed

echo Done. css\bulma.min.css has been updated.
pause
exit /b 0

:failed
echo Something went wrong. See the messages above.
pause
exit /b 1