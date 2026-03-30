#IfWinActive, 7 Days To Die

autoRunKeyState=down
mineKeyState=down
sellKeyState=down

MButton::
Send {w %autoRunKeyState%}
Send {LShift %autoRunKeyState%}

if autoRunKeyState = down
SetEnv, autoRunKeyState, up
else if autoRunKeyState = up
SetEnv, autoRunKeyState, down

return

`::
Send {Click %mineKeyState%}

if mineKeyState = down
SetEnv, mineKeyState, up
else if mineKeyState = up
SetEnv, mineKeyState, down

return