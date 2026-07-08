CreateObject("Shell.Application").ShellExecute "cmd.exe", "/c """ & CreateObject("Scripting.FileSystemObject").GetAbsolutePathName(".") & "\Install 4 Apps.bat""", "", "runas", 0
