@echo off
rem Build only FoldersToFlickrSyncr.dpr with the command-line compiler (Delphi 11.3, Win64).
rem Needs the ccr-exif repository next to this one.
rem
rem Usage: FoldersToFlickrSyncr.build.me.bat [Config]
rem   Config  optional build configuration: Debug or Release (default). Defines DEBUG or RELEASE.
rem
rem Exit code: 0 - built, 1 - failed.
setlocal

set "BDS=%ProgramFiles(x86)%\Embarcadero\Studio\22.0"
if not exist "%BDS%\bin\dcc64.exe" (
  echo ERROR: Delphi not found: "%BDS%\bin\dcc64.exe"
  exit /b 1
)

rem madExcept units compiled for Delphi 11 (Debug build): the bin folder of a BVS sandbox
if not defined BVS_BIN set "BVS_BIN=B:\git\bvs_develop\bin"

set "CONFIG=Release"
if not "%~1"=="" set "CONFIG=%~1"
if /I "%CONFIG%"=="Debug" (set "CFG_DEFINE=DEBUG") else (set "CFG_DEFINE=RELEASE")
set "DEFINES=%CFG_DEFINE%"

set "NS=-NSSystem;Xml;Data;Datasnap;Web;Soap;Winapi;Vcl;Vcl.Imaging;Vcl.Touch;Vcl.Samples;Vcl.Shell;System.Win;Data.Win;Datasnap.Win;Web.Win;Soap.Win;Xml.Win"
set "OPTS=-B -Q -H+ -W+ -$J+ -$C+ -$O- -$L+ -$D+ -$Y+ -$G+ -$Q+ -$R+ -W-SYMBOL_PLATFORM -W-UNIT_PLATFORM"

echo ==== Building FoldersToFlickrSyncr.dpr (Win64, %CONFIG%) ====
pushd "%~dp0"
rem output (exe, bpl, dcp, dcu) goes to the project folder
"%BDS%\bin\dcc64.exe" FoldersToFlickrSyncr.dpr %OPTS% %NS% -D"%DEFINES%" -E"." -N0"." -LE"." -LN"." -U"%BDS%\lib\Win64\release;%BVS_BIN%\Win64" -I"%BDS%\lib\Win64\release" -R"%BDS%\lib\Win64\release"
if errorlevel 1 (
  popd
  echo FAILED: FoldersToFlickrSyncr.dpr
  exit /b 1
)
popd
exit /b 0
