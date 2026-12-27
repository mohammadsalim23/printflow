Set WshShell = CreateObject("WScript.Shell")
Set Fso = CreateObject("Scripting.FileSystemObject")
strPath = Fso.GetParentFolderName(WScript.ScriptFullName)
WshShell.CurrentDirectory = strPath
If Fso.FileExists(strPath & "\ScanAurPrint-Agent.exe") Then
    WshShell.Run """" & strPath & "\ScanAurPrint-Agent.exe""", 0, False
Else
    WshShell.Run "node """ & strPath & "\scanaurprint-agent.mjs""", 0, False
End If
