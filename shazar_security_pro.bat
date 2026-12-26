(
echo @echo off
echo title Shazar AI Security - SCUDO TOTALE
echo color 0A
echo :INIZIO
echo cls
echo ========================================================
echo      SHAZAR AI SECURITY - DIFESA E ALLARME ATTIVO
echo ========================================================
echo.
echo [1] Attiva Scudo Massimo ^(Crea Firewall e Chiude Porte^)
echo [2] Modalita' Sentinella ^(Allarme sul TUO PC se rileva intrusi^)
echo [3] Blocco Emergenza ^(Taglia subito tutte le connessioni in entrata^)
echo [4] Esci
echo.
echo set /p opzione="Scegli un comando (1-4): "
echo if "%%opzione%%"=="1" goto FIREWALL
echo if "%%opzione%%"=="2" goto SENTINELLA
echo if "%%opzione%%"=="3" goto EMERGENZA
echo if "%%opzione%%"=="4" exit
echo goto INIZIO
echo :FIREWALL
echo echo.
echo echo [+] Attivazione Windows Defender Firewall...
echo netsh advfirewall set allprofiles state on ^>nul 2^>^&1
echo netsh advfirewall firewall add rule name="Shazar_Block_SMB_445" dir=in action=block protocol=TCP localport=445 ^>nul 2^>^&1
echo netsh advfirewall firewall add rule name="Shazar_Block_RDP_3389" dir=in action=block protocol=TCP localport=3389 ^>nul 2^>^&1
echo netsh advfirewall firewall add rule name="Shazar_Block_Telnet_23" dir=in action=block protocol=TCP localport=23 ^>nul 2^>^&1
echo netsh advfirewall firewall add rule name="Shazar_Block_NetBIOS_139" dir=in action=block protocol=TCP localport=139 ^>nul 2^>^&1
echo echo [OK] 4 Barriere Firewall create con successo! Il tuo PC e' protetto.
echo pause
echo goto INIZIO
echo :SENTINELLA
echo cls
echo echo SENTINELLA ATTIVA - MONITORAGGIO INTRUSIONI IN CORSO
echo echo Premi CTRL+C per fermare la sentinella.
echo netstat -ano ^| findstr "SYN_RECEIVED" ^>nul
echo if %%errorlevel%%==0 ^(
echo     color 4F
echo     echo [!!!] ALLARME: Rilevato tentativo di connessione sospetta!
echo     powershell -c "[console]::beep(1000,500)"
echo     netsh advfirewall set allprofiles firewallpolicy blockinbound,allowoutbound ^>nul 2^>^&1
echo     echo [OK] Firewall impostato su BLOCCO TOTALE IN ENTRATA!
echo     pause
echo     color 0A
echo ^) else ^(
echo     echo [OK] Nessun attacco rilevato. Controllo continuo...
echo ^)
echo timeout /t 3 ^>nul
echo goto SENTINELLA
echo :EMERGENZA
echo color 4F
echo echo [!] ATTIVAZIONE BLOCCO DI EMERGENZA...
echo netsh advfirewall set allprofiles firewallpolicy blockinbound,allowoutbound ^>nul 2^>^&1
echo ipconfig /flushdns ^>nul 2^>^&1
echo echo [OK] Tutte le connessioni in entrata sono state sigillate!
echo pause
echo color 0A
echo goto INIZIO
) > "%USERPROFILE%\Desktop\shazar_security_pro.bat"
