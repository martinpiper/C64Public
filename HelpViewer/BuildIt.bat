@echo off
del HelpViewer.prg
..\bin\CharPack.exe -f TimesNewRoman10.bmp 1 TimesNewRoman10.cft
..\bin\CharPack.exe -f TimesNewRoman8.bmp 1 TimesNewRoman8.cft
..\acme.exe -v4 --msvc HelpViewer.a
if not exist HelpViewer.prg goto error
..\bin\LZMPi.exe -c64mub HelpViewer.prg HelpViewer.prg $400 >t.txt
if not exist HelpViewer.prg goto error
goto end
:error
echo HelpViewer.prg not created!
exit -1
:end
