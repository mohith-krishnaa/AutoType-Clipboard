^+v::  ; Ctrl+Shift+V to auto-type
ClipWait
text := Clipboard

; --- Go through text character by character ---
Loop, Parse, text
{
    char := A_LoopField

    if (char = "`r")  ; Ignore carriage return (\r)
        continue
    else if (char = "`n")  ; New line
        Send {Enter}
    else if (char = "	")  ; Tab character
        Send {Tab}
    else
        SendRaw %char%   ; Send everything literally (fixes { and })
    
    Sleep, 400 ; Slower typing (130 ms per char)
}
return

; --- Emergency STOP ---
^Esc::ExitApp   ; Ctrl+Esc to quit script immediately
