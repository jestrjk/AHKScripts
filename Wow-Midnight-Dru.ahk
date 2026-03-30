#Requires AutoHotkey v2.0
#SingleInstance Force
SendMode "Input"
SetWorkingDir A_ScriptDir

enabled := false

`:: {
    global enabled
    enabled := !enabled
    if enabled
        SetTimer PressOne, 200
    else
        SetTimer PressOne, 0
}

PressOne() {
    if WinActive("World of Warcraft")
        Send "01"
}

Regrowth() {
    if WinActive("World of Warcraft")
        Send "8"
}

FrenzRegen() {
    if WinActive("World of Warcraft")
        Send "H"
}