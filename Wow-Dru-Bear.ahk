#Requires AutoHotkey v2.0
SendMode Input  ; Recommended for new scripts due to its superior speed and reliability.


#SingleInstance force
#IfWinActive, World of Warcraft
#MaxThreadsPerHotkey 2

chars := { Druid: {}, Monk: {} }

chars.Druid := { SpamKeys:  "1"
    , PeriodicKey: ""
    , PeriodicTimer: 6900 }

chars.Monk := { SpamKeys: "42342762342621"
    , PeriodicKey: "q"
    , PeriodicTimer: 7000 }

tank := chars.Druid 

charspamKeysEnabled := 0

toolTipText := "TEST"
fishingEnabled := 0

tempKeys := ""
pause := false

h::
    global pause 

    pause := true
    sleep 1200
    wowSend( "h" )
    pause := false 

return

`::
    global charspamKeysEnabled
    global tank 
    global pause

    if charspamKeysEnabled
    {
        charspamKeysEnabled := 0
        SetTimer, PeriodicRoutine, Off
                
        Exit
    }
    
    charspamKeysEnabled := 1

    SetTimer, PeriodicRoutine, -2000
            
    loop
    {
        charspamKeys( tank.SpamKeys )
    }
return

PeriodicRoutine()
{
    global charspamKeysEnabled
    global tank
    
    if not charspamKeysEnabled
    {
        SetTimer, PeriodicRoutine, Off
        Exit 
    }
    
    wowSend( tank.PeriodicKey )
    SetTimer, PeriodicRoutine, % -tank.PeriodicTimer
}

wowSend( key )
{
    global charspamKeysEnabled

    if not charspamKeysEnabled
        Exit
    
    IfWinActive, World of Warcraft
    {
        SendInput %key%
    }
    sleep 200
}

charspamKeys( keyString )
{
    global pause

    Keys := StrSplit( keyString )
    Loop % Keys.MaxIndex()
    {
        i := 0 
        while pause {
            sleep 100
            i++
            if i > 10 
                return
        }

        keyToSend := Keys[A_Index]
        wowSend( keyToSend ) 
    }
        
}

IronSkinBrew()
{
    global charspamKeysEnabled
    
    if not charspamKeysEnabled
        Exit 
    
    wowSend( "q" )
    SetTimer, IronSkinBrew, -6801
}

