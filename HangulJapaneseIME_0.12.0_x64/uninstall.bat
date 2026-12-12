@echo off
chcp 65001 >nul
setlocal EnableExtensions
rem ============================================================
rem  Hangul Japanese IME uninstall (Phase 5-6). Needs administrator rights.
rem   1) unregister the IME  2) delete the install folder (%ProgramFiles%) and the Start menu shortcut
rem   3) the user folder (%APPDATA%) is kept by default; the script asks whether to delete it
rem  Options are set by the variables below, not by arguments.
rem   USER_DATA_MODE : ask (default) / keep / delete
rem ============================================================
set "APPNAME=HangulJapaneseIME"
set "DLLNAME=HangulJapaneseIME.dll"
set "LEGACY_DLLNAME=hji_tsf.dll"
set "EXENAME=HangulJapaneseIMESettings.exe"
set "SHORTCUT_NAME=Hangul Japanese IME 설정.lnk"
set "USER_DATA_MODE=ask"

set "ROOT=%~dp0"
pushd "%ROOT%"
if not exist "logs" mkdir "logs"
if exist ".venv\Scripts\activate.bat" call ".venv\Scripts\activate.bat"

net session >nul 2>&1
if errorlevel 1 goto :err_admin

set "LOG=%ROOT%logs\uninstall.log"
echo [uninstall] %date% %time% > "%LOG%"

set "DSTDIR=%ProgramFiles%\%APPNAME%"
set "DST=%DSTDIR%\%DLLNAME%"
set "LEGACY=%DSTDIR%\%LEGACY_DLLNAME%"
set "UDIR=%APPDATA%\%APPNAME%"
set "LNK=%ProgramData%\Microsoft\Windows\Start Menu\Programs\%SHORTCUT_NAME%"

rem --- ask the settings app to close if it is running
taskkill /im "%EXENAME%" >nul 2>&1

rem --- unregister (including the old name)
if exist "%LEGACY%" regsvr32 /u /s "%LEGACY%"
if exist "%DST%" regsvr32 /u /s "%DST%"
echo unregister exit=%errorlevel% >> "%LOG%"

rem --- delete the install folder. Files mapped by running programs (the DLL, base.dic) give "Access is denied".
rem     Retry once, then schedule the leftovers for deletion at the next reboot and carry on.
if exist "%LNK%" del /f /q "%LNK%" >> "%LOG%" 2>&1
if not exist "%DSTDIR%" goto :after_remove
rmdir /s /q "%DSTDIR%" >> "%LOG%" 2>&1
if not exist "%DSTDIR%" goto :removed_ok
timeout /t 2 /nobreak >nul
rmdir /s /q "%DSTDIR%" >> "%LOG%" 2>&1
if not exist "%DSTDIR%" goto :removed_ok
set "PARTIAL=1"
echo partial: schedule delete at reboot >> "%LOG%"
powershell -NoProfile -ExecutionPolicy Bypass -File "%ROOT%delete_on_reboot.ps1" -Path "%DSTDIR%" >> "%LOG%" 2>&1
echo [uninstall] 경고: 설치 폴더의 일부 파일이 다른 프로그램에서 사용 중이라 지우지 못했습니다.
echo   작업표시줄(explorer.exe) 같은 프로그램이 입력기 DLL 을 쥐고 있으면 닫기 전에는 지울 수 없습니다.
echo   재부팅 때 자동으로 지워지도록 예약했습니다. 등록은 이미 해제했으므로 입력기는 더 이상 쓰이지 않습니다.
goto :after_remove
:removed_ok
echo removed install dir >> "%LOG%"
:after_remove

rem --- system log folder (created by install)
if exist "%ProgramData%\%APPNAME%" rmdir /s /q "%ProgramData%\%APPNAME%" >> "%LOG%" 2>&1

rem --- user folder: kept by default
if /i "%USER_DATA_MODE%"=="keep" goto :keep_user
if /i "%USER_DATA_MODE%"=="delete" goto :delete_user
if not exist "%UDIR%" goto :done
echo.
echo [uninstall] 사용자 폴더에는 설정, 사용자 사전, 학습 기록, 사용자 규칙이 들어 있습니다:
echo   %UDIR%
choice /c YN /n /m "이 사용자 폴더도 지울까요? [Y 지움 / N 남김] "
if errorlevel 2 goto :keep_user
goto :delete_user

:keep_user
if exist "%UDIR%" echo [uninstall] 사용자 폴더는 남겼습니다: %UDIR%
goto :done

:delete_user
if exist "%UDIR%" rmdir /s /q "%UDIR%" >> "%LOG%" 2>&1
if exist "%UDIR%" goto :user_left
echo [uninstall] 사용자 폴더를 지웠습니다.
goto :done
:user_left
echo [uninstall] 경고: 사용자 폴더를 모두 지우지 못했습니다. 사용 중인 파일이 있을 수 있습니다: %UDIR%
goto :done

:done
echo.
if defined PARTIAL goto :done_partial
echo [uninstall] 완료. 설정 - 언어 및 지역 에서 입력기 목록이 정리되었는지 확인하세요. 남아 있으면 재부팅합니다.
goto :done_end
:done_partial
echo [uninstall] 완료 (일부 파일 남음): 재부팅하면 남은 설치 폴더가 지워집니다. 설정 - 언어 및 지역 에서 입력기 목록도 확인하세요.
:done_end
echo   로그: %LOG%
popd
endlocal
if not defined HJI_NO_PAUSE pause
exit /b 0

:err_admin
echo [uninstall] 실패: 관리자 권한으로 실행해야 합니다. 마우스 오른쪽 - 관리자 권한으로 실행.
goto :fail
:fail
popd
endlocal
if not defined HJI_NO_PAUSE pause
exit /b 1
