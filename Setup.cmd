@echo off
rem Quick start: runs exactly the README's step-by-step route.
setlocal
cd /d "%~dp0"
set GAME=spaceinvadersxl
set TITLE=Space Invaders XL
set PATTERN=Space Invaders XL*.iso
set LOG=%~dp0setup.log
echo %GAME% setup > "%LOG%"

where cmake >nul 2>&1 || (
  echo CMake is missing. It is about 40 MB and builds the toolkit.
  choice /m "Install it now with winget"
  if errorlevel 2 goto :fail_cmake
  winget install -e --id Kitware.CMake >> "%LOG%" 2>&1 || goto :fail_cmake
  echo CMake installed. Close this window and run Setup.cmd again so PATH picks it up.
  pause & exit /b 1
)

if not exist nuonrecomp\CMakeLists.txt (
  git submodule update --init --recursive >> "%LOG%" 2>&1 || (echo Could not fetch the toolkit; see %LOG%. & pause & exit /b 1)
)

if not exist build\CMakeCache.txt (
  echo [1/4] Configuring...
  cmake -S . -B build >> "%LOG%" 2>&1 || goto :fail_build
)
echo [2/4] Building the toolkit...
cmake --build build --config Release --target mperecomp >> "%LOG%" 2>&1 || goto :fail_build
set MPE=build\nuonrecomp\Release\mperecomp.exe
if not exist %MPE% set MPE=build\nuonrecomp\mperecomp.exe

set ISO=
for %%f in (game\*.iso "%USERPROFILE%\Downloads\%PATTERN%") do if not defined ISO set ISO=%%~f
if not defined ISO set /p ISO=Path to your %TITLE% disc image (.iso):
if not exist "%ISO%" (echo That file does not exist. Run Setup.cmd again with the right path. & pause & exit /b 1)
if exist work\%GAME%.cof goto :recompile
echo [3/4] Extracting the game executable from your disc...
if not exist work mkdir work
%MPE% extract "%ISO%" work\%GAME%.cof >> "%LOG%" 2>&1 || (echo That image has no NUON program in it; see %LOG%. & pause & exit /b 1)

:recompile
echo [4/4] Recompiling %TITLE% (a few minutes)...
cmake -S . -B build >> "%LOG%" 2>&1 || goto :fail_build
cmake --build build --config Release >> "%LOG%" 2>&1 || goto :fail_build
echo.
echo Done. Starting the game: Enter is Start, X is A, Z is B, arrows move. Next time run:
echo   build\Release\%GAME%.exe "%ISO%"
start "" build\Release\%GAME%.exe "%ISO%"
exit /b 0

:fail_cmake
echo CMake is needed to build. Install it from https://cmake.org and run Setup.cmd again.
pause & exit /b 1
:fail_build
echo The build failed. Install Visual Studio 2022 Build Tools (C++ workload) and retry; details in %LOG%.
pause & exit /b 1
