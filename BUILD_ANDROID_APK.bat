@echo off
title WARAKA - Android APK Builder
color 0A
pushd "%~dp0"

echo ============================================================
echo   WARAKA - Creation du fichier Android (.APK)
echo ============================================================
echo.

if not exist "package.json" goto :ERR_EXTRACT
if not exist "dist\fdt.html" goto :ERR_EXTRACT

where node >nul 2>nul
if errorlevel 1 goto :ERR_NODE

where java >nul 2>nul
if errorlevel 1 goto :ERR_JAVA

if "%ANDROID_HOME%"=="" (
    if not "%ANDROID_SDK_ROOT%"=="" (
        set "ANDROID_HOME=%ANDROID_SDK_ROOT%"
    ) else if exist "%LOCALAPPDATA%\Android\Sdk" (
        set "ANDROID_HOME=%LOCALAPPDATA%\Android\Sdk"
    )
)

echo [1/4] Installation de Capacitor et dependances...
call npm install
if errorlevel 1 goto :ERR_NPM

echo.
echo [2/4] Ajout du projet Android...
if not exist "android" (
    call npx cap add android
    if errorlevel 1 goto :ERR_CAP_ADD
)

echo.
echo [3/4] Synchronisation de l'application hors ligne...
call npx cap sync android
if errorlevel 1 goto :ERR_CAP_SYNC

echo.
echo [4/4] Compilation du fichier APK...
pushd android
call gradlew.bat assembleDebug
set "GRADLE_EXIT=%ERRORLEVEL%"
popd
if not "%GRADLE_EXIT%"=="0" goto :ERR_GRADLE

if exist "android\app\build\outputs\apk\debug\app-debug.apk" (
    copy /Y "android\app\build\outputs\apk\debug\app-debug.apk" "WARAKA.apk" >nul
    echo.
    echo ============================================================
    echo   TERMINE ! Fichier cree: WARAKA.apk
    echo ============================================================
    explorer /select,"WARAKA.apk"
) else (
    echo [ERREUR] Fichier APK introuvable apres la compilation.
)
echo.
popd
pause
exit /b 0

:ERR_EXTRACT
echo [ERREUR] Veuillez d'abord EXTRAIRE tout le dossier ZIP avant de lancer ce script.
echo Ne lancez pas BUILD_ANDROID_APK.bat directement depuis la fenetre ZIP.
echo.
popd
pause
exit /b 1

:ERR_NODE
echo [ERREUR] Node.js n'est pas installe sur cet ordinateur.
echo Telechargez Node.js LTS depuis : https://nodejs.org/
echo Puis redemarrez le PC et relancez BUILD_ANDROID_APK.bat.
echo.
popd
pause
exit /b 1

:ERR_JAVA
echo [ERREUR] Java JDK 21 n'est pas installe sur cet ordinateur.
echo Telechargez JDK 21 Adoptium Temurin depuis : https://adoptium.net/
echo Ou utilisez GitHub Actions : .github\workflows\build-mobile.yml sans rien installer.
echo.
popd
pause
exit /b 1

:ERR_NPM
echo [ERREUR] Echec de npm install. Verifiez votre connexion Internet.
echo.
popd
pause
exit /b 1

:ERR_CAP_ADD
echo [ERREUR] Echec de npx cap add android.
echo.
popd
pause
exit /b 1

:ERR_CAP_SYNC
echo [ERREUR] Echec de npx cap sync android.
echo.
popd
pause
exit /b 1

:ERR_GRADLE
echo [ERREUR] Echec de la compilation Gradle.
echo Verifiez que Android Studio / Android SDK est installe et que ANDROID_HOME est defini.
echo Ou utilisez GitHub Actions : .github\workflows\build-mobile.yml pour compiler dans le cloud.
echo.
popd
pause
exit /b 1
