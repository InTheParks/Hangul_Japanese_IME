@echo off
chcp 65001 >nul
setlocal EnableExtensions
rem ============================================================
rem  Recovery: unregister the IME. Needs administrator rights. Files are not deleted.
rem  Afterwards check Settings - Language and region that the IME list is cleaned up; reboot if not.
rem ============================================================
set "APPNAME=HangulJapaneseIME"
set "DLLNAME=HangulJapaneseIME.dll"
set "LEGACY_DLLNAME=hji_tsf.dll"

set "ROOT=%~dp0"
pushd "%ROOT%"
if exist ".venv\Scripts\activate.bat" call ".venv\Scripts\activate.bat"

net session >nul 2>&1
if errorlevel 1 goto :err_admin

set "DST=%ProgramFiles%\%APPNAME%\%DLLNAME%"
set "LEGACY=%ProgramFiles%\%APPNAME%\%LEGACY_DLLNAME%"
set "FOUND=0"
if exist "%LEGACY%" regsvr32 /u /s "%LEGACY%"
if exist "%LEGACY%" echo [unregister] 이전 이름 DLL 등록 해제 종료 코드: %errorlevel%
if exist "%LEGACY%" set "FOUND=1"
if exist "%DST%" regsvr32 /u /s "%DST%"
if exist "%DST%" echo [unregister] regsvr32 /u 종료 코드: %errorlevel%
if exist "%DST%" set "FOUND=1"
if "%FOUND%"=="0" goto :err_nodll

echo [unregister] 완료. 입력기 목록이 정리되었는지 확인하세요.
popd
endlocal
if not defined HJI_NO_PAUSE pause
exit /b 0

:err_nodll
echo [unregister] 실패: 해제할 DLL 이 없습니다: %DST%
goto :fail
:err_admin
echo [unregister] 실패: 관리자 권한으로 실행해야 합니다.
goto :fail
:fail
popd
endlocal
if not defined HJI_NO_PAUSE pause
exit /b 1
