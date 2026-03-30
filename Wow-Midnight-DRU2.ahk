#Requires AutoHotkey v2.0
#SingleInstance Force
SendMode "Input"
SetWorkingDir A_ScriptDir

; String 1: one character every sequenceDelayMs, looping forever while enabled.
loopSequence := "1223224224"
; String 2: entire string sent (sequenceDelayMs between chars) each time timedSequenceMs elapses.
timedSequence := "x"
sequenceDelayMs := 1100
timedSequenceMs := 500

sequenceSending := false
loopStepPaused := false
sequencesActive := false
loopIndex := 0

lastKeyPressTick := 0

; F9: toggle both the looping sequence and the timed sequence.
`:: ToggleBothSequences()

TicksSinceLastKeyPress() {
    global lastKeyPressTick
    return A_TickCount - lastKeyPressTick
}

ToggleBothSequences() {
    global sequencesActive, sequenceDelayMs, timedSequenceMs, keySendLog, sessionStartTick
    if sequencesActive {
        SetTimer mainLoopStep, 0
        SetTimer TimedInstantSequence, 0
        sequencesActive := false
        return
    } else {
        sessionStartTick := A_TickCount
        sequencesActive := true
        global loopIndex
        loopIndex := 0
        mainLoopStep()  ; first key right away; then every sequenceDelayMs
        SetTimer mainLoopStep, sequenceDelayMs
        SetTimer TimedInstantSequence, timedSequenceMs
    }
}

; One step of the repeating loop (next letter from 0).0
mainLoopStep(*) {
    global loopSequence, loopIndex, loopStepPaused, sequenceDelayMs

    chars := StrSplit(loopSequence, "")
    if chars.Length = 0 {
        SetTimer mainLoopStep, 0
        return
    }
    loopIndex := Mod(loopIndex, chars.Length) + 1
    if WinActive("World of Warcraft") {
        Send chars[loopIndex]
        OutputDebug( chars[loopIndex] )
        RecordKeySend(chars[loopIndex], "loop")
    }
}

TimedInstantSequence(*) {
    global timedSequence, sequenceDelayMs, loopStepPaused

    try
        SendSequenceLetters(timedSequence, sequenceDelayMs, "timed")
    finally {
    }

}

SendSequenceLetters(letters, delayMs := 200, source := "timed") {
    global sequenceSending
    if sequenceSending
        return
    sequenceSending := true
    try {
        for char in StrSplit(letters, "")
            if char != "" {
                if WinActive("World of Warcraft") {
                    SendText char
                    RecordKeySend(char, source)
                }
                Sleep delayMs
            }
    } finally {
        sequenceSending := false
    }
}

RecordKeySend(char, source) {
    global lastKeyPressTick
    lastKeyPressTick := A_TickCount
}


