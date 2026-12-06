@echo off

del "AITD-tools.zip"
rd /s/q ".\LifeDISA\LifeDISA\bin\Release\net9.0-windows\"
rd /s/q ".\MemoryViewer\MemoryViewer\bin\Release\net9.0-windows\"
rd /s/q ".\TrackDISA\TrackDISA\bin\Release\net9.0\"
rd /s/q ".\VarsViewer\VarsViewer\bin\Release\net9.0\"
rd /s/q ".\PAKExtract\PAKExtract\bin\Release\net9.0-windows\"
rd /s/q ".\MoviePlayer\MoviePlayer\bin\Release\net9.0\"

dotnet build -c Release ".\LifeDISA\LifeDISA.slnx"
if %ERRORLEVEL% NEQ 0 pause
dotnet build -c Release ".\MemoryViewer\MemoryViewer.slnx"
if %ERRORLEVEL% NEQ 0 pause
dotnet build -c Release ".\TrackDISA\TrackDISA.slnx"
if %ERRORLEVEL% NEQ 0 pause
dotnet build -c Release ".\VarsViewer\VarsViewer.slnx"
if %ERRORLEVEL% NEQ 0 pause
dotnet build -c Release ".\PAKExtract\PAKExtract.slnx"
if %ERRORLEVEL% NEQ 0 pause
dotnet build -c Release ".\MoviePlayer\MoviePlayer.slnx"
if %ERRORLEVEL% NEQ 0 pause

rem C:\MinGW\bin\gcc.exe -m32 -shared -O2 -s "UnPAK\unpak.c" -o "UnPAK\x86\UnPAK.dll"
rem C:\MinGW\bin\gcc.exe -m64 -shared -O2 -s "UnPAK\unpak.c" -o "UnPAK\x64\UnPAK.dll"

copy /y ".\UnPAK\bin\Release\x32\UnPAK.dll" ".\LifeDISA\LifeDISA\bin\Release\net9.0-windows"
if %ERRORLEVEL% NEQ 0 pause
copy /y ".\UnPAK\bin\Release\x32\UnPAK.dll" ".\TrackDISA\TrackDISA\bin\Release\net9.0-windows"
if %ERRORLEVEL% NEQ 0 pause
copy /y ".\UnPAK\bin\Release\x32\UnPAK.dll" ".\PAKExtract\PAKExtract\bin\Release\net9.0-windows"
if %ERRORLEVEL% NEQ 0 pause

"%PROGRAMFILES%\7-Zip\7z" a -tzip "LifeDISA.zip" ^
 ".\LifeDISA\LifeDISA\bin\Release\net9.0-windows\*" ^
 "-x!*\" ^
 "-mx=9"
if %ERRORLEVEL% NEQ 0 pause
 
"%PROGRAMFILES%\7-Zip\7z" a -tzip "MemoryViewer.zip" ^
 ".\MemoryViewer\MemoryViewer\bin\Release\net9.0-windows\*" ^
 "-x!*\" ^
 "-mx=9"
if %ERRORLEVEL% NEQ 0 pause
 
"%PROGRAMFILES%\7-Zip\7z" a -tzip "TrackDISA.zip" ^
 ".\TrackDISA\TrackDISA\bin\Release\net9.0\*" ^
 "-x!*\" ^
 "-mx=9"
if %ERRORLEVEL% NEQ 0 pause
 
"%PROGRAMFILES%\7-Zip\7z" a -tzip "VarsViewer.zip" ^
 ".\VarsViewer\VarsViewer\bin\Release\net9.0\*" ^
 "-x!*\" ^
 "-mx=9"
if %ERRORLEVEL% NEQ 0 pause
 
"%PROGRAMFILES%\7-Zip\7z" a -tzip "PAKExtract.zip" ^
 ".\PAKExtract\PAKExtract\bin\Release\net9.0-windows\*" ^
 "-x!*\" ^
 "-mx=9"
if %ERRORLEVEL% NEQ 0 pause

"%PROGRAMFILES%\7-Zip\7z" a -tzip "MoviePlayer.zip" ^
 ".\MoviePlayer\MoviePlayer\bin\Release\net9.0\*" ^
 "-x!*\" ^
 "-mx=9"
if %ERRORLEVEL% NEQ 0 pause
 

md "%TEMP%\GAMEDATA"
copy /y ".\GAMEDATA\vars.txt" "%TEMP%\GAMEDATA"
 
"%PROGRAMFILES%\7-Zip\7z" a -tzip "AITD-tools.zip" ^
 "%TEMP%\GAMEDATA" ^
 "LifeDISA.zip" ^
 "MemoryViewer.zip" ^
 "TrackDISA.zip" ^
 "VarsViewer.zip" ^
 "PAKExtract.zip" ^
 "MoviePlayer.zip" ^
 "-mx=9" 
if %ERRORLEVEL% NEQ 0 pause

rd /s/q "%TEMP%\GAMEDATA"
del "LifeDISA.zip"
del "MemoryViewer.zip"
del "TrackDISA.zip"
del "VarsViewer.zip"
del "PAKExtract.zip"
del "MoviePlayer.zip"

