@echo off
chcp 65001>nul

echo.
echo.Linking main theme override
mklink /d "%$CHROME_PATH%" "%$FIREFOX_UI_FIX_PATH%"

echo.
echo.Linking profile assets
for /f "delims=" %%i in ('dir /a:d /b "%$PROFILES_PATH%"') do (
    if /i "%%i" NEQ "%$COMMONS_NAME%" (
        echo. - %%i

        echo.    - linking chrome
        mklink /d "%$PROFILES_PATH%\%%i\chrome" "%$CHROME_PATH%"

        echo.    - linking user.js
        mklink "%$PROFILES_PATH%\%%i\user.js" "%$USER_JS_PATH%"
    )
)