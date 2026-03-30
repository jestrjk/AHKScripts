#NoEnv  ; Recommended for performance and compatibility with future AutoHotkey releases.
#Persistent
#SingleInstance

; #Warn  ; Enable warnings to assist with detecting common errors.
SendMode Input  ; Recommended for new scripts due to its superior speed and reliability.
SetWorkingDir %A_ScriptDir%  ; Ensures a consistent starting directory.


Toggle := false

SearchBox := {}

SearchBox.TopLeft := { X: 1200, Y: 400 }
SearchBox.BottomRight := { X: 2000, Y: 800 }

State := 0
CurrentPosition := { X:0, Y:0 }

Numpad0::

global State
global CurrentPosition
global SearchBox

ShowHelp := true

;SendInput {9}
;Sleep, 2000
;Search() 
;MovementTest()
;return 

if ( State == 0 ) {
    Send {9}
    State := 1

}
else {
    State := 0

    Output := Search()
    
    MouseClick, Right, Output.X, Output.Y
    
    ; if ( ShowHelp ) ShowOutput( Output )
    
    if ( ShowHelp ) {
        SetTimer, RemoveToolTip, 3000
    }
    
}

return

Search() {
    global SearchBox
    return SearchTheBox( SearchBox, 0xe03535, 75, 0 )
}

MovementTest() {
    Target := Search()
    SetTimer, MovementTestSearch, 200
}

iter := 0 
MovementTestSearch() {
    if ( iter++ > 20 ) {
        return
    }

    Output := SearchTheBox( SearchBox, 0xe05050, 75, 1 )
    
    delta := Compare( Output, Target )
    ; Log( "delta: " . delta )
    OutputDebug, %delta%

    if ( delta > 50 ) {
        MouseClick, Right, Target.X, Target.Y
    }

    SetTimer, MovementTestSearch, 200
}

Compare( PointA, PointB ) {

    dx := Abs( PointA.X - PointB.X )
    dy := Abs( PointA.Y - PointB.Y )

    return Sqrt(dx**2 + dy**2)
}

ShowOutput( Output ) {
    X := Output.X
    Y := Output.Y

    Tooltip, %X%x%Y% , % X, % Y, 3

}

SearchTheBox( SearchBox, targetColor, variation, ShowHelp ) {
   
    PixelSearch, OutputX, OutputY, SearchBox.TopLeft.X, SearchBox.TopLeft.Y, SearchBox.BottomRight.X, SearchBox.BottomRight.Y , targetColor, variation, Fast

    Output := { X: OutputX, Y: OutputY }

    ;Log( "Found: " . Output.X . "x" . Output.Y )

    return Output
}

RemoveToolTip() {
    ToolTip,,,,1
    ToolTip,,,,2
    ToolTip,,,,3
}



wowSend( key )
{
    CheckSpamKeys()
    
    IfWinActive, World of Warcraft
    {
        SendInput %key%
    }
    Sleep 200
}

CheckSpamKeys() {
    global spamKeysEnabled

    if not spamKeysEnabled
        Exit
}

Log( msg ) {

    FormatTime, dt,, yyyy-MM-dd hh:mm:ss
    FileAppend, %dt%: %msg%`n, %A_ScriptName%.log
}
