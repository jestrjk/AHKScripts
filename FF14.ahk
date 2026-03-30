
#SingleInstance force
#MaxThreadsPerHotkey 3

FF14_Conj_WHM := {
    keyInfoArray :[
        ;~ { keys: "5",     preDelay: 100, max: 1},
        ;~ { keys: "5",     preDelay: 1400, every: 5000 },
        ;~ { keys: "1234", preDelay: 400, pad: 100 },
        ;~ { keys: "67",   preDelay: 400, pad: 100, postDdselay: 600 },
        { keys: "1",  preDelay: 50, pad: 200, postDelay: 2500 }

    ]
}

WOW_Guardian_Druid := {
    keyInfoArray :[
        ;~ { keys: "5",     preDelay: 100, max: 1},
        ;~ { keys: "5",     preDelay: 1400, every: 5000 },
        ;~ { keys: "1234", preDelay: 400, pad: 100 },
        ;~ { keys: "67",   preDelay: 400, pad: 100, postDelay: 600 },
        { keys: "123q",  preDelay: 50, pad: 200 }

    ]
}


spaceBarbie     := FF14_Conj_WHM
setKeyDefaults()

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

spamKeysEnabled := 0

Pause::{
    ToolTip
    ExitApp 1
}

XButton1::{
    global spaceBarbie
    global scriptPause
    global spamKeysEnabled

    if ( spamKeysEnabled ) {
        spamKeysEnabled := 0
        ToolTip
        Exit
    }

    spamKeysEnabled := 1
    loop {
        ToolTip "AHK ON", 1200, 100
        SWTOR_SendProcessedKeys()
	sleep 25
    }
}

startTime := A_TickCount

ticksSince( lastPress ) {
    return A_TickCount - lastPress + Random( 200 )
}

SWTOR_SendProcessedKeys(){
    global spaceBarbie
    global scriptPause
    global spamKeysEnabled

    for (keyInfo in spaceBarbie.keyInfoArray)
    {

        ; max count exceeded ?
        if ( keyInfo.count >= keyInfo.max ) {
            sleep 50
            continue
        }

        ; We are going to send, so increment count
        keyInfo.count ++

        ; only execute <every> ms
        if ( ticksSince( keyInfo.lastPress ) <= keyInfo.every ) {
            sleep 50
            continue
        }

        sleep keyInfo.preDelay
        loop parse keyInfo.keys {
            key := A_LoopField
            keyInfo.lastPress := A_TickCount

            gameSend( key )

            ; Dont pad the last one, that is for postDelay
            if ( A_Index != StrLen(keyInfo.keys) ) {
                sleep keyInfo.pad
                continue
            }
        }
        sleep keyInfo.postDelay
    }
}

gameSend( key ){

    if not spamKeysEnabled
        Exit

    if WinActive("Star Wars™: The Old Republic™"){
        Send key
    }

    if WinActive("World of Warcraft"){
        Send key
    }

    if WinActive("FINAL FANTASY XIV"){
        Send key
    }
}

setKeyDefaults() {
    global spaceBarbie

    for (keyInfo in spaceBarbie.keyInfoArray) {

        optProp( keyInfo, "pad", 100 )
        optProp( keyInfo, "every", 100 )
        optProp( keyInfo, "postDelay", 0 )
        optProp( keyInfo, "preDelay", 0 )
        optProp( keyInfo, "max", 99999999 )
        optProp( keyInfo, "count", 0 )
        optProp( keyInfo, "lastPress", 0 )


    }
}

optProp( obj, propName, default ) {
    if ( !HasProp( obj, propName ) ) {
        obj.%propName% := default
    }

}

