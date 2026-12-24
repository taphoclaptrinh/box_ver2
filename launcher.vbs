Set WshShell = CreateObject("WScript.Shell")
pwArg = ""
If WScript.Arguments.Count > 0 Then pwArg = WScript.Arguments(0)

' Self-elevate: if not admin, re-run as admin and quit this instance
If WshShell.Run("cmd /c net session >nul 2>&1", 0, True) <> 0 Then
    args = """" & WScript.ScriptFullName & """"
    If pwArg <> "" Then args = args & " """ & pwArg & """"
    CreateObject("Shell.Application").ShellExecute "wscript.exe", args, "", "runas", 1
    WScript.Quit
End If

psArgs = ""
If pwArg <> "" Then psArgs = " -P """ & pwArg & """"
WshShell.Run "powershell -WindowStyle Hidden -ExecutionPolicy Bypass -File """ & CreateObject("Scripting.FileSystemObject").GetParentFolderName(WScript.ScriptFullName) & "\run.ps1""" & psArgs, 0, True
