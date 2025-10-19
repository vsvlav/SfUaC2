@echo off
mode con: cols=65 lines=20
set ver=V251010M
title SfUaC2 
echo.
echo  Script for Update, Check and Clean %ver%
echo.
echo.
echo.
echo.
echo.
echo.
echo.
echo.
echo.
echo.
echo.
echo.
echo.
powershell -Command "Write-Host ' Povered by vsvlav' -ForegroundColor Yellow"
powershell -Command "Write-Host '	                                               {AI-Free}' -ForegroundColor Green"
timeout 3 >nul 2>&1
net session >nul 2>&1
if %errorLevel% == 0 (
	goto :MAIN
) else (
	echo.
	powershell -Command "Write-Host '‡ ¯à è¨¢ î ¯à ¢   ¤¬¨­¨áâà â®à .' -ForegroundColor Red"
	powershell -Command "Start-Process -FilePath 'cmd' -ArgumentList '/k', 'cd /d', '""%~dp0""', '&&', 'call', '""%~f0""' -Verb RunAs" >nul 2>&1
	exit /b
)
:MAIN
cls
title Ž¡­®¢«¥­¨¥ ¯à®£à ¬­®£® ®¡¥á¯¥ç¥­¨ï
echo 	   ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
echo 	   º   Ž¡­®¢«¥­¨¥ ãáâ ­®¢«¥­­ëå ¯à®£à ¬¬    º
echo 	   º----------------------------------------º
echo 	   º  ¥ ®¡à é © ¢­¨¬ ­¨ï ­  ®ª­  ãáâ ­®¢ª¨ º
echo 	   º  ‚áñ ¯à®¨§®©¤ñâ ¡¥§ â¢®¥£® ãç áâ¨ï     º
echo 	   º----------------------------------------º
echo 	   º  ’®«ìª® â ¡«¥âª¨ ­¥ ¯à¨¬¥­ïâáï, ­® ï   º
echo 	   º  ‚¥àî, çâ® ®­¨ ­¥ ­ã¦­ë, ¯®â®¬ã çâ® âë º
echo 	   º  ‘« ¢­ë© ¬ «ë© ¨ ¢áñ ç¥áâ­® ªã¯¨«.     º
echo 	   ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
winget source update
winget upgrade --all
cls
title “¤ «¥­¨¥ ä ©«®¢
echo 	     ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
echo 	     º “¤ «¥­¨¥ ä ©«®¢ ®¡­®¢«¥­¨© º
echo 	     º ˆ ¢à¥¬¥­­ëå ä ©«®¢         º
echo 	     ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
rmdir %WINDIR%\SoftwareDistribution\Download /Q /S >nul 2>&1 
mkdir %WINDIR%\SoftwareDistribution\Download >nul 2>&1
rmdir %WINDIR%\Temp /Q /S >nul 2>&1
mkdir %WINDIW%\Temp >nul 2>&1
rmdir %TEMP% /Q /S >nul 2>&1
mkdir %TEMP% >nul 2>&1
rmdir /Q /S %LOCALAPPDATA%\Temp >nul 2>&1
mkdir %LOCALAPPDATA%\Temp >nul 2>&1
cls
title à®¢¥àª  á¨áâ¥¬­ëå ä ©«®¢
echo.
echo 	     ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
echo 	     º    à®¢¥àª  á¨áâ¥¬­ëå ä ©«®¢    º
echo 	     ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
echo à®¢¥àª  á¨áâ¥¬­ëå ä ©«®¢
sfc /scannow
echo.
if %errorlevel% neq 0 (
	cls
	echo.
	echo 	     ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	echo 	     º      ¨§¤ -¡¥¤  á«ãç¨« áì.      º
	echo 	     º           ˆá¯à ¢«ïî.            º
	echo 	     ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
    echo Y | sfc /scannow
)
cls
title à®¢¥àª  åà ­¨«¨é  ª®¬¯®­¥­â®¢
echo.
echo 	     ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
echo 	     º  ¡®â  á åà ­¨«¨é¥¬ ª®¬¯®­¥­â®¢ º
echo 	     ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
Dism.exe /online /cleanup-image /AnalyzeComponentStore
start "" /B powershell -c "[console]::beep(2000, 600)"
start "" /B powershell -c "$count=0; while ($count -lt 5) { $host.UI.RawUI.WindowTitle='‚ˆŒ€ˆ…'; Start-Sleep -m 500; $host.UI.RawUI.WindowTitle='’…“…’‘Ÿ „…‰‘’‚ˆ…'; Start-Sleep -m 500; $count++ }"

echo.
echo 	     ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
echo 	     º‘¬®âà¨ çâ® ­ ¯¨á ­® ¨ ¦¬¨ ª­®¯ªãº
echo 	     º                                º
echo 	     º  1 - ¥ª®¬¥­¤ã¥âáï ®ç¨áâª      º
echo 	     º  7 - “áâ à¥¢è ï ¢¥àá¨ï         º
echo 	     º  0 - „¥©áâ¢¨© ­¥ âà¥¡ã¥âáï     º
echo 	     ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
echo.
choice /C 170 /N /T 300 /D 1 /M "_"
	if errorlevel 3 goto :SSD
	if errorlevel 2 goto :OLD
	if errorlevel 1 goto :CLEAN
	
:CLEAN
title Žç¨áâª  åà ­¨«¨é  ª®¬¯®­¥­â®¢
cls
echo.
echo 	     ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
echo 	     º  Žç¨áâª  åà ­¨«¨é  ª®¬¯®­¥­â®¢  º
echo 	     ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
echo à¨ ¯®¢â®à­®¬ § ¯ãáª¥ ¬®¦¥â ®¯ïâì áª § âì çâ® ­ã¦­  ®ç¨áâª .
echo Œ®¦¥â ¡ëâì ¨ ­ ¤®, ­® ¢ ¡«¨¦ ©è¥¥ ¢à¥¬ï ¡¥áá¬ëáá«¥­­®.
Dism.exe /Online /Cleanup-Image /StartComponentCleanup
goto :SSD
:OLD
title Žç¨áâª  á ã¤ «¥­¨¥¬ áâ àëå ¢¥àá¨©
cls
echo.
echo 	     ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
echo 	     ºŽ¡­®¢«¥­¨¥ åà ­¨«¨é  ª®¬¯®­¥­â®¢ º
echo 	     ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
echo à¨ ¯®¢â®à­®¬ § ¯ãáª¥ ¬®¦¥â ®¯ïâì áª § âì çâ® ­ã¦­  ®ç¨áâª .
echo Œ®¦¥â ¡ëâì ¨ ­ ¤®, ­® ¢ ¡«¨¦ ©è¥¥ ¢à¥¬ï ¡¥áá¬ëáá«¥­­®.
Dism.exe /Online /Cleanup-Image /StartComponentCleanup /ResetBase
:SSD
cls
title Žæ¥­ª  á®áâ®ï­¨ï ¤¨áª 
echo.
echo 	     ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
echo 	     º     ‘®áâ®ï­¨¥ ­ ª®¯¨â¥«¥©:     º
echo 	     ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
powershell -Command "Get-PhysicalDisk | Where-Object {$_.MediaType -eq 'SSD'} | ForEach-Object { $disk = $_; $smart = $_ | Get-StorageReliabilityCounter; [PSCustomObject]@{ MediaType = $disk.MediaType; SizeGB = [math]::Round($disk.Size/1GB, 2); HealthStatus = $disk.HealthStatus; ReadErrorsTotal = $smart.ReadErrorsTotal; PowerOnHours = $smart.PowerOnHours} } | Format-Table -AutoSize"
powershell -Command "Get-PhysicalDisk | Where-Object {$_.MediaType -eq 'HDD'} | ForEach-Object { $disk = $_; $smart = $_ | Get-StorageReliabilityCounter; [PSCustomObject]@{ MediaType = $disk.MediaType; SizeGB = [math]::Round($disk.Size/1GB, 2); HealthStatus = $disk.HealthStatus; ReadErrorsTotal = $smart.ReadErrorsTotal; PowerOnHours = $smart.PowerOnHours} } | Format-Table -AutoSize"


pause
title SfUaC2
cls
echo.
echo Script for Update, Check and Clean %ver%
echo.
echo                 Ž¡á«ã¦¨¢ ­¨¥ ãá¯¥è­® § ¢¥àè¥­®.
echo.
echo.
echo.
echo       ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
echo       º  ®¤¤¥à¦ âì  ¢â®à  ¬®¦­® ®£ãàæ ¬¨ ¨ ¯®¬¨¤®à ¬¨.  º
echo       º                                                  º
echo       º  ® «ãçè¥ ¤¥­ì£ ¬¨, YM: 5599-0021-2030-1462      º
echo       ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
echo.
echo.
echo.
echo.
powershell -Command "Write-Host ' Povered by vsvlav' -ForegroundColor Yellow"
echo.
powershell -Command "Write-Host '	                                               {AI-Free}' -ForegroundColor Green"
pause >nul 2>&1
exit	  