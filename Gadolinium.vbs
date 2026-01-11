' --- PART 0: USER CONFIRMATION ---
' This prompt must come first to stop execution if the user declines.
' 4 = Yes/No buttons, 48 = Warning icon, 256 = Default focus on 'No' (for safety)
Dim choice
choice = MsgBox("DANGER: This script will crash the computer if not stoped." & vbCrLf & _
                "Do you want to continue?", 4 + 48 + 256, "Execution Warning")

' If user clicks 'No' (return value 7), the script exits immediately
If choice = 7 Then WScript.Quit

' --- PART 1: BACKGROUND MUSIC LAUNCHER ---
If WScript.Arguments.Count = 0 Then
    Set objShell = CreateObject("WScript.Shell")
    objShell.Run "powershell -WindowStyle Hidden -Command ""(New-Object Media.SoundPlayer '" & _
                 WScript.Path & "\music.wav').PlayLooping()""", 0, False
End If

' --- PART 2: THE MESSAGE RECEIVER ---
If WScript.Arguments.Count > 0 Then
    If WScript.Arguments(0) = "/show" Then
        MsgBox "YOUR PC IS COOKED." & vbCrLf & _
               "Formula: t* ((t/2>>10| t%16*t>>8)&8*t>>12&18|-(t/16)+64)", 16, "YOUR PC IS COOKED"
        WScript.Quit
    End If
End If

' --- PART 3: THE RAPID SPAWNER LOOP ---
Set objShell = CreateObject("WScript.Shell")
Do
    objShell.Run "wscript.exe """ & WScript.ScriptFullName & """ /show"
    WScript.Sleep 100 
Loop