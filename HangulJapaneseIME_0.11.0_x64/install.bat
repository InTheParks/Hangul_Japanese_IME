@echo off
chcp 65001 >nul
setlocal EnableExtensions
rem ============================================================
rem  Hangul Japanese IME install (Phase 5-5). Needs administrator rights.
rem  Run inside the unzipped release folder or the dist folder made by build.bat, or from the project root
rem  (then the dist files are installed).
rem   0) stop unless Windows is x64  1) unregister old  2) copy to %ProgramFiles%  3) set ACLs  4) regsvr32
rem   5) Start menu shortcut for settings
rem  If copying fails after step 1, an existing install is registered again.
rem  Options are set by the variables below, not by arguments.
rem ============================================================
set "APPNAME=HangulJapaneseIME"
set "DLLNAME=HangulJapaneseIME.dll"
set "LEGACY_DLLNAME=hji_tsf.dll"
set "EXENAME=HangulJapaneseIMESettings.exe"
set "SHORTCUT_NAME=Hangul Japanese IME 설정.lnk"
set "MAKE_SHORTCUT=1"
set "MANUALNAME=사용설명서.txt"
set "LICENSENAME=LICENSE.txt"

set "ROOT=%~dp0"
pushd "%ROOT%"
if not exist "logs" mkdir "logs"
if exist ".venv\Scripts\activate.bat" call ".venv\Scripts\activate.bat"

rem --- only x64 Windows is supported. A 32-bit cmd on x64 Windows reports the real type in PROCESSOR_ARCHITEW6432
set "OSARCH=%PROCESSOR_ARCHITECTURE%"
if defined PROCESSOR_ARCHITEW6432 set "OSARCH=%PROCESSOR_ARCHITEW6432%"
if /i not "%OSARCH%"=="AMD64" goto :err_arch

net session >nul 2>&1
if errorlevel 1 goto :err_admin

set "LOG=%ROOT%logs\install.log"
echo [install] %date% %time% > "%LOG%"

rem --- find the folder that holds the files to install
set "SRC=%ROOT%"
if exist "%SRC%%DLLNAME%" goto :src_found
set "SRC=%ROOT%dist\"
if exist "%SRC%%DLLNAME%" goto :src_found
goto :err_nosrc
:src_found
if not exist "%SRC%%EXENAME%" goto :err_nofile
if not exist "%SRC%rules\base.tsv" goto :err_nofile
if not exist "%SRC%THIRD_PARTY_LICENSES.md" goto :err_nofile
if not exist "%SRC%%MANUALNAME%" goto :err_nofile
if not exist "%SRC%%LICENSENAME%" goto :err_nofile
echo [install] 설치할 파일: %SRC%

set "DSTDIR=%ProgramFiles%\%APPNAME%"
set "DST=%DSTDIR%\%DLLNAME%"
set "LEGACY=%DSTDIR%\%LEGACY_DLLNAME%"

echo.
echo [install] 안내: 이 입력기는 코드 서명이 없습니다.
echo           Windows 가 SmartScreen 경고나 알 수 없는 게시자 안내를 보여 줄 수 있습니다.
echo           직접 빌드했거나 출처를 아는 파일일 때만 계속하세요.
echo.

rem --- remember whether an install already exists, so a failed copy can register it again
set "OLDNAME="
set "DICTRENAMED="
set "WASINSTALLED="
if exist "%LEGACY%" set "WASINSTALLED=1"
if exist "%DST%" set "WASINSTALLED=1"

rem --- unregister the old name (hji_tsf.dll) and the current DLL (continue even if absent)
if exist "%LEGACY%" regsvr32 /u /s "%LEGACY%"
if exist "%DST%" regsvr32 /u /s "%DST%"
echo unregister previous exit=%errorlevel% >> "%LOG%"

rem --- prepare the install folder + read/execute permission for app containers (UWP)
if not exist "%DSTDIR%" mkdir "%DSTDIR%"
icacls "%DSTDIR%" /grant "*S-1-15-2-1:(OI)(CI)(RX)" /grant "*S-1-15-2-2:(OI)(CI)(RX)" >> "%LOG%" 2>&1

rem --- the old-name DLL is only renamed, not deleted (delete it yourself after the programs that used the IME close)
if exist "%LEGACY%" ren "%LEGACY%" "%LEGACY_DLLNAME%.legacy%RANDOM%" >> "%LOG%" 2>&1

rem --- copy the DLL. If locked, rename the existing file
copy /y "%SRC%%DLLNAME%" "%DST%" >nul 2>&1
if not errorlevel 1 goto :copied
set "OLDNAME=%DLLNAME%.old%RANDOM%"
echo copy failed. rename old DLL: %OLDNAME% >> "%LOG%"
ren "%DST%" "%OLDNAME%" >> "%LOG%" 2>&1
copy /y "%SRC%%DLLNAME%" "%DST%" >nul 2>&1
if errorlevel 1 goto :err_copy
echo [install] 이전 DLL 이 사용 중이라 이름을 바꿨습니다. 입력기를 쓰던 프로그램을 다시 시작하거나 로그아웃하세요.
:copied
echo dll copied >> "%LOG%"

copy /y "%SRC%%EXENAME%" "%DSTDIR%\%EXENAME%" >nul
if errorlevel 1 goto :err_copy
copy /y "%SRC%THIRD_PARTY_LICENSES.md" "%DSTDIR%\THIRD_PARTY_LICENSES.md" >nul
if errorlevel 1 goto :err_copy
copy /y "%SRC%%MANUALNAME%" "%DSTDIR%\%MANUALNAME%" >nul
if errorlevel 1 goto :err_copy
copy /y "%SRC%%LICENSENAME%" "%DSTDIR%\%LICENSENAME%" >nul
if errorlevel 1 goto :err_copy
robocopy "%SRC%rules" "%DSTDIR%\rules" /MIR /NFL /NDL /NJH /NJS /NP >> "%LOG%" 2>&1
if errorlevel 8 goto :err_copy
rem --- Phase 18: hanja dictionary and symbol table (libhangul, BSD-3-Clause). Read into memory, so a plain copy is enough
if not exist "%SRC%dict\hanja.txt" goto :after_hanja
if not exist "%DSTDIR%\dict" mkdir "%DSTDIR%\dict"
copy /y "%SRC%dict\hanja.txt" "%DSTDIR%\dict\hanja.txt" >nul
if errorlevel 1 goto :err_copy
if exist "%SRC%dict\mssymbol.txt" copy /y "%SRC%dict\mssymbol.txt" "%DSTDIR%\dict\mssymbol.txt" >nul
if errorlevel 1 goto :err_copy
:after_hanja
if not exist "%DSTDIR%\dict\hanja.txt" echo [install] note: dict\hanja.txt is missing, so the hanja key does nothing in Korean mode.
rem --- dictionaries are memory-mapped by programs that use the IME (see :copy_dict)
if not exist "%SRC%dict\base.dic" goto :after_dict
if not exist "%DSTDIR%\dict" mkdir "%DSTDIR%\dict"
set "DICTFILE=base.dic"
call :copy_dict
if errorlevel 1 goto :err_copy
set "DICTFILE=conn.bin"
call :copy_dict
if errorlevel 1 goto :err_copy
:after_dict
if exist "%SRC%licenses" robocopy "%SRC%licenses" "%DSTDIR%\licenses" /MIR /NFL /NDL /NJH /NJS /NP >> "%LOG%" 2>&1
if errorlevel 8 goto :err_copy
if not exist "%DSTDIR%\dict\base.dic" echo [install] 경고: 기본 사전(dict\base.dic)이 없어 일본어 변환 후보가 나오지 않습니다. build.bat 에서 사전을 만든 뒤 다시 설치하세요.
if not exist "%DSTDIR%\dict\conn.bin" echo [install] 참고: 연접 비용(dict\conn.bin)이 없어 문장 변환 없이 단어 변환만 됩니다.
if defined DICTRENAMED echo [install] 안내: 사전을 새 것으로 바꿨습니다. 이전 사전은 dict 폴더에 .old 이름으로 남깁니다. 입력기를 쓰던 프로그램은 다시 시작해야 새 사전을 씁니다.
echo files copied >> "%LOG%"

rem --- log folder (app container processes write under %ProgramData%)
set "PDLOG=%ProgramData%\%APPNAME%\logs"
if not exist "%PDLOG%" mkdir "%PDLOG%"
icacls "%ProgramData%\%APPNAME%" /grant "*S-1-15-2-1:(OI)(CI)(M)" /grant "*S-1-5-32-545:(OI)(CI)(M)" >> "%LOG%" 2>&1

rem --- register
regsvr32 /s "%DST%"
if errorlevel 1 goto :err_reg
echo registered >> "%LOG%"

rem --- user folder (settings.ini, user_rules, logs). user.db is created on first use. Existing files are left alone
set "UDIR=%APPDATA%\%APPNAME%"
if not exist "%UDIR%\logs" mkdir "%UDIR%\logs"
if not exist "%UDIR%\user_rules" mkdir "%UDIR%\user_rules"
if exist "%UDIR%\settings.ini" goto :after_ini
> "%UDIR%\settings.ini" echo # Hangul Japanese IME 설정 - 설정 프로그램에서 바꿀 수 있습니다
>> "%UDIR%\settings.ini" echo initial_mode=korean
>> "%UDIR%\settings.ini" echo log_level=error
:after_ini

rem --- tell the user when an existing settings.ini records typed text (log_level=debug). The file is not changed.
rem     Same reading as the IME: key and value ignore case and spaces, the last valid log_level line wins.
rem     PowerShell exit code 10 means debug.
set "INI=%UDIR%\settings.ini"
set "DEBUGLOG="
powershell -NoProfile -ExecutionPolicy Bypass -Command "$v=''; foreach($l in [IO.File]::ReadAllLines($env:INI)){ if($l -match '^\s*log_level\s*=\s*(error|warn|info|debug)\s*$'){ $v=$Matches[1] } }; if($v -eq 'debug'){ exit 10 }; exit 0" >> "%LOG%" 2>&1
if "%errorlevel%"=="10" set "DEBUGLOG=1"
if defined DEBUGLOG echo log_level=debug notice shown >> "%LOG%"

rem --- Start menu shortcut (settings app)
if not "%MAKE_SHORTCUT%"=="1" goto :after_shortcut
set "LNK=%ProgramData%\Microsoft\Windows\Start Menu\Programs\%SHORTCUT_NAME%"
set "TARGET=%DSTDIR%\%EXENAME%"
powershell -NoProfile -ExecutionPolicy Bypass -Command "$s=(New-Object -ComObject WScript.Shell).CreateShortcut($env:LNK); $s.TargetPath=$env:TARGET; $s.WorkingDirectory=$env:DSTDIR; $s.Save()" >> "%LOG%" 2>&1
if errorlevel 1 echo [install] 경고: 시작 메뉴 바로가기를 만들지 못했습니다. 설정 프로그램은 설치 폴더에서 직접 실행하세요.
:after_shortcut

echo.
echo [install] 완료: %DSTDIR%
echo   설정 - 시간 및 언어 - 언어 및 지역 - 한국어 - 언어 옵션 - 키보드 추가 에서 Hangul Japanese IME 를 선택해 사용합니다.
echo   사용자 폴더: %UDIR% 설정, 사용자 사전, 사용자 규칙, 로그가 여기에 있습니다.
echo   설정 프로그램: 시작 메뉴의 Hangul Japanese IME 설정 (또는 %DSTDIR%\%EXENAME%)
echo   설명서: %DSTDIR%\%MANUALNAME%
echo   제거: uninstall.bat (관리자 권한). 로그: %LOG%
if not defined DEBUGLOG goto :after_debug_notice
echo.
echo [install] 알림: 지금 설정의 로그 수준이 자세히 debug 입니다. 입력한 글자가 로그에 남는 설정입니다.
echo           설정은 바꾸지 않았습니다. 남기지 않으려면 설정 프로그램의 일반 탭에서 로그 수준을 오류만 으로 바꾸고 저장하세요.
:after_debug_notice
popd
endlocal
if not defined HJI_NO_PAUSE pause
exit /b 0

:err_arch
echo [install] 실패: 이 입력기는 64비트 x64 Windows 전용입니다. 이 PC 의 종류: %OSARCH%
echo           32비트 Windows 와 ARM64 Windows 에는 설치할 수 없습니다. 아무것도 바꾸지 않았습니다.
goto :fail
:err_admin
echo [install] 실패: 관리자 권한으로 실행해야 합니다. 마우스 오른쪽 - 관리자 권한으로 실행.
goto :fail
:err_nosrc
echo [install] 실패: 설치할 파일을 찾지 못했습니다 (%DLLNAME%). 먼저 build.bat 를 실행하고 dist 폴더에서 실행하세요.
goto :fail
:err_nofile
echo [install] 실패: 설치 파일이 모자랍니다. 필요한 파일: %EXENAME%, rules\base.tsv, THIRD_PARTY_LICENSES.md, %MANUALNAME%, %LICENSENAME%
echo           ZIP 의 압축을 모두 풀었는지 확인하세요. 직접 빌드했다면 build.bat 를 다시 실행하세요.
goto :fail
:err_copy
echo [install] 실패: 파일 복사 오류. logs\install.log 를 확인하세요. DLL 이 사용 중이면 로그아웃 또는 재부팅 후 다시 실행하세요.
rem --- the existing IME was unregistered above. Register it again so a failed run does not leave it switched off
if not defined WASINSTALLED goto :fail
if exist "%DST%" goto :register_again
if defined OLDNAME ren "%DSTDIR%\%OLDNAME%" "%DLLNAME%" >> "%LOG%" 2>&1
if not exist "%DST%" goto :register_again_failed
:register_again
regsvr32 /s "%DST%"
if errorlevel 1 goto :register_again_failed
echo registered again after failure >> "%LOG%"
echo [install] 안내: 입력기는 다시 등록했습니다. 일부 파일만 새 것일 수 있으니 재부팅한 뒤 install.bat 을 다시 실행하세요.
goto :fail
:register_again_failed
echo register again failed >> "%LOG%"
echo [install] 경고: 입력기를 다시 등록하지 못해 지금은 쓸 수 없습니다. 재부팅한 뒤 install.bat 을 다시 실행하세요.
goto :fail
:err_reg
echo [install] 실패: regsvr32 등록 오류. logs\install.log 를 확인하세요.
goto :fail
:fail
popd
endlocal
if not defined HJI_NO_PAUSE pause
exit /b 1

rem ============================================================
rem  Subroutine: install one dictionary file named by DICTFILE.
rem  Same content as the installed file: leave it. Different: rename the installed file, then copy.
rem  A memory-mapped file cannot be overwritten but can be renamed. If the copy fails the old file is put back.
rem  PowerShell exit code 0 means same content. Anything else is treated as different. Returns 1 on failure.
rem ============================================================
:copy_dict
set "DICTSRC=%SRC%dict\%DICTFILE%"
set "DICTDST=%DSTDIR%\dict\%DICTFILE%"
set "DICTOLD="
if not exist "%DICTSRC%" exit /b 0
if not exist "%DICTDST%" goto :dict_copy
powershell -NoProfile -ExecutionPolicy Bypass -Command "$a=(Get-FileHash -LiteralPath $env:DICTSRC -Algorithm SHA256).Hash; $b=(Get-FileHash -LiteralPath $env:DICTDST -Algorithm SHA256).Hash; if($a -and ($a -eq $b)){ exit 0 }; exit 10" >> "%LOG%" 2>&1
if errorlevel 1 goto :dict_rename
echo dict unchanged: %DICTFILE% >> "%LOG%"
exit /b 0
:dict_rename
set "DICTOLD=%DICTFILE%.old%RANDOM%"
echo rename old dict: %DICTOLD% >> "%LOG%"
ren "%DICTDST%" "%DICTOLD%" >> "%LOG%" 2>&1
if exist "%DICTDST%" exit /b 1
set "DICTRENAMED=1"
:dict_copy
copy /y "%DICTSRC%" "%DICTDST%" >nul 2>&1
if errorlevel 1 goto :dict_restore
echo dict copied: %DICTFILE% >> "%LOG%"
exit /b 0
:dict_restore
echo dict copy failed: %DICTFILE% >> "%LOG%"
if not defined DICTOLD exit /b 1
if exist "%DICTDST%" del /f /q "%DICTDST%" >> "%LOG%" 2>&1
ren "%DSTDIR%\dict\%DICTOLD%" "%DICTFILE%" >> "%LOG%" 2>&1
exit /b 1
