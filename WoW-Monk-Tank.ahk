#NoEnv  ; Recommended for performance and compatibility with future AutoHotkey releases.
; #Warn  ; Enable warnings to assist with detecting common errors.
SendMode Input  ; Recommended for new scripts due to its superior speed and reliability.
SetWorkingDir %A_ScriptDir%  ; Ensures a consistent starting directory.


#SingleInstance force
#IfWinActive, World of Warcraft
#MaxThreadsPerHotkey 2

tanks := { Druid: {}, Monk: {} }

tanks.Druid := { SpamKeys:  "41241235"
    , PeriodicKey: "e"
    , PeriodicTimer: 6900 }

 ;tanks.Monk := { SpamKeys: "234275623425621"
tanks.Monk := { 
    SpamKeys: "2342762342621",
    PeriodicKey: "q",
    PeriodicTimer: 7000
}

tank := tanks.Monk 

tankSpamKeysEnabled := 0

toolTipText := "TEST"
fishingEnabled := 0

`::
    global tankSpamKeysEnabled
    global tank 

    if tankSpamKeysEnabled
    {
        tankSpamKeysEnabled := 0
        SetTimer, PeriodicRoutine, Off
                
        Exit
    }
    
    tankSpamKeysEnabled := 1

    SetTimer, PeriodicRoutine, -2000
            
    loop
    {
        TankSpamKeys( tank.SpamKeys )
    }
return

PeriodicRoutine()
{
    global tankSpamKeysEnabled
    global tank
    
    if not tankSpamKeysEnabled
        Exit 
    
    wowSend( tank.PeriodicKey )
    SetTimer, PeriodicRoutine, % -tank.PeriodicTimer
}

IronSkinBrew()
{
    global tankSpamKeysEnabled
    
    if not tankSpamKeysEnabled
        Exit 
    
    wowSend( "q" )
    SetTimer, IronSkinBrew, -6800
}

wowSend( key )
{
    global tankSpamKeysEnabled

    if not tankSpamKeysEnabled
        Exit
    
    IfWinActive, World of Warcraft
    {
        SendInput %key%
    }
    sleep 200
}

TankSpamKeys( keyString )
{
    Keys := StrSplit( keyString )
    Loop % Keys.MaxIndex()
    {
        keyToSend := Keys[A_Index]

        wowSend( keyToSend ) 
    }
        
}
