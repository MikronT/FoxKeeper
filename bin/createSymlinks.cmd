@echo off
chcp 65001>nul

if "%_themeOverridePath%" NEQ "" (
    echo.
    echo.Linking theme override
    mklink /d "%$CHROME_PATH%" "%_themeOverridePath%"
)

echo.
echo.Linking profile assets
for /f "delims=" %%i in ('dir /a:d /b "%$PROFILES_PATH%"') do if /i "%%i" NEQ "%$APP_PROFILE_NAME%" (
    echo. - %%i
    if exist "%$CHROME_PATH%" (
        echo.    - linking chrome
        mklink /d "%$PROFILES_PATH%\%%i\chrome" "%$CHROME_PATH%"
    )
    if exist "%$USER_JS_PATH%" (
        echo.    - linking user.js
        mklink "%$PROFILES_PATH%\%%i\user.js" "%$USER_JS_PATH%"
    )
)
