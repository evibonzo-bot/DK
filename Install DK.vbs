Set fso = CreateObject("Scripting.FileSystemObject")
Set sh = CreateObject("WScript.Shell")
here = fso.GetParentFolderName(WScript.ScriptFullName)
ps1 = here & "\setup\setup.ps1"
If Not fso.FileExists(ps1) Then
  MsgBox "Please unzip the DK folder first, then open Install DK again.", 48, "DK Setup"
  WScript.Quit
End If
sh.Run "powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File """ & ps1 & """", 0, False
