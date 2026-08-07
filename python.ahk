^+v::  ; Ctrl+Shift+V

ClipWait, 2
if ErrorLevel
    return

text := Clipboard

Loop, Parse, text
{
    ch := A_LoopField

    if (ch = "`r")
        continue
    else if (ch = "`n")
        SendInput {Enter}
    else
        SendRaw %ch%

    Sleep, 400   ; Change this to your preferred speed
}
return

^Esc::ExitApp
