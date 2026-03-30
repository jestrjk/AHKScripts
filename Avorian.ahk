#IfWinActive, Avorion

mineKeyState=down

`::
Send {Click %mineKeyState%}

if mineKeyState = down
SetEnv, mineKeyState, up
else if mineKeyState = up
SetEnv, mineKeyState, down

return