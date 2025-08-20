; CapsLockEnhanced_v2.59_Alt_Recovery_Fixed_MouseControlFix

#SingleInstance, Force
SetWorkingDir, %A_ScriptDir%
SetBatchLines, -1

; 请求管理员权限
If Not A_IsAdmin
{
Run *RunAs "%A_ScriptFullPath%"
ExitApp
}

; 设置按键重复延迟时间和频率
SetKeyDelay, 0, 5
SetMouseDelay, 0
SetDefaultMouseSpeed, 0

; 紧急停止所有鼠标移动（按F12键）
F12::
SetTimer, StartContinuousLeft, Off
SetTimer, StartContinuousRight, Off
SetTimer, StartContinuousUp, Off
SetTimer, StartContinuousDown, Off
SetTimer, StartContinuousLeftFine, Off
SetTimer, StartContinuousRightFine, Off
SetTimer, StartContinuousUpFine, Off
SetTimer, StartContinuousDownFine, Off
SetTimer, MoveMouseLeft, Off
SetTimer, MoveMouseRight, Off
SetTimer, MoveMouseUp, Off
SetTimer, MoveMouseDown, Off
SetTimer, MoveMouseLeftFine, Off
SetTimer, MoveMouseRightFine, Off
SetTimer, MoveMouseUpFine, Off
SetTimer, MoveMouseDownFine, Off
SetTimer, StartContinuousLeftL, Off
SetTimer, StartContinuousRightL, Off
SetTimer, StartContinuousUpL, Off
SetTimer, StartContinuousDownL, Off
SetTimer, StartContinuousLeftFineL, Off
SetTimer, StartContinuousRightFineL, Off
SetTimer, StartContinuousUpFineL, Off
SetTimer, StartContinuousDownFineL, Off
SetTimer, MoveMouseLeftL, Off
SetTimer, MoveMouseRightL, Off
SetTimer, MoveMouseUpL, Off
SetTimer, MoveMouseDownL, Off
SetTimer, MoveMouseLeftFineL, Off
SetTimer, MoveMouseRightFineL, Off
SetTimer, MoveMouseUpFineL, Off
SetTimer, MoveMouseDownFineL, Off
Return

; 禁用右 Alt 键原有的功能
RAlt::Return

; 拦截 Shift+CapsLock 组合,阻止切换 CapsLock 状态
+CapsLock::Return
; 拦截 Ctrl+CapsLock 组合,阻止切换 CapsLock 状态
^Capslock::Return
; 拦截 Shift+Ctrl+CapsLock 组合,阻止切换 CapsLock 状态
^+Capslock::return

; 记录当前活动窗口的 ID
global ActiveWindowId := 0

; 保留重要的Alt系统功能
; Alt+Tab 窗口切换 - 完全保留原功能
; Alt+F4 关闭窗口 - 完全保留原功能
; Alt+ `Chrome窗口切换 - 保留原有逻辑   
!`::
WinGet, ActivePID, PID, A
WinGetClass, ActiveClass, A
If (ActiveClass == "Chrome_WidgetWin_1") {
WinGet, WinList, List, ahk_class Chrome_WidgetWin_1
If (WinList > 1) {
Loop, %WinList% {
WinGet, WinPID, PID, % "ahk_id " . WinList%A_Index%
If (WinPID == ActivePID) {
WinGetTitle, WinTitle, % "ahk_id " . WinList%A_Index%
If (WinTitle != ActiveWindowId) {
WinSet, Bottom,, ahk_id %ActiveWindowId%
WinActivate, % "ahk_id " . WinList%A_Index%
ActiveWindowId := WinList%A_Index%
Break
}
}
}
If (A_Index > WinList) {
Loop, %WinList% {
WinGet, WinPID, PID, % "ahk_id " . WinList%A_Index%
If (WinPID == ActivePID) {
WinActivate, % "ahk_id " . WinList%A_Index%
ActiveWindowId := WinList%A_Index%
Break
}
}
}
}
}
Return

; ========== 左手鼠标控制（使用LAlt+字母热键）==========

; 直接定义LAlt+字母的热键，保留系统功能
LAlt & s::
MouseMove, -75, 0, 0, R
SetTimer, StartContinuousLeftL, 180
Return

LAlt & s Up::
SetTimer, StartContinuousLeftL, Off
SetTimer, MoveMouseLeftL, Off
Return

LAlt & f::
MouseMove, 75, 0, 0, R
SetTimer, StartContinuousRightL, 180
Return

LAlt & f Up::
SetTimer, StartContinuousRightL, Off
SetTimer, MoveMouseRightL, Off
Return

LAlt & e::
MouseMove, 0, -75, 0, R
SetTimer, StartContinuousUpL, 180
Return

LAlt & e Up::
SetTimer, StartContinuousUpL, Off
SetTimer, MoveMouseUpL, Off
Return

LAlt & d::
MouseMove, 0, 75, 0, R
SetTimer, StartContinuousDownL, 180
Return

LAlt & d Up::
SetTimer, StartContinuousDownL, Off
SetTimer, MoveMouseDownL, Off
Return

; 微调移动
LAlt & a::
MouseMove, -10, 0, 0, R
SetTimer, StartContinuousLeftFineL, 180
Return

LAlt & a Up::
SetTimer, StartContinuousLeftFineL, Off
SetTimer, MoveMouseLeftFineL, Off
Return

LAlt & g::
MouseMove, 10, 0, 0, R
SetTimer, StartContinuousRightFineL, 180
Return

LAlt & g Up::
SetTimer, StartContinuousRightFineL, Off
SetTimer, MoveMouseRightFineL, Off
Return

LAlt & 3::
MouseMove, 0, -10, 0, R
SetTimer, StartContinuousUpFineL, 180
Return

LAlt & 3 Up::
SetTimer, StartContinuousUpFineL, Off
SetTimer, MoveMouseUpFineL, Off
Return

LAlt & c::
MouseMove, 0, 10, 0, R
SetTimer, StartContinuousDownFineL, 180
Return

LAlt & c Up::
SetTimer, StartContinuousDownFineL, Off
SetTimer, MoveMouseDownFineL, Off
Return

; 鼠标点击
LAlt & w::
Click, Left
Return

LAlt & r::
Click, Right
Return

; 滚轮
LAlt & t::
Click, WheelUp
Return

LAlt & b::
Click, WheelDown
Return

; 复制粘贴
LAlt & x::
Send {Blind}^c
Return

LAlt & v::
Send {Blind}^v
Return

; ESC
LAlt & z::
Send {Escape}
Return

; 大距离移动（LAlt+Space+方向键）
LAlt & Space::
; 进入大距离移动模式
KeyWait, Space
Return

; ========== CapsLock+Alt 恢复原始Alt功能 ==========
; 当按下CapsLock+Alt时，恢复原始Alt功能

#If GetKeyState("CapsLock", "P") && GetKeyState("LAlt", "P")

; 功能键恢复
Tab::Send !{Tab}
F4::Send !{F4}
Enter::Send !{Enter}
Space::Send !{Space}
Left::Send !{Left}
Right::Send !{Right}
Up::Send !{Up}
Down::Send !{Down}

; 字母键恢复原始Alt功能
a::Send !a
b::Send !b
c::Send !c
d::Send !d
e::Send !e
f::Send !f
g::Send !g
h::Send !h
i::Send !i
j::Send !j
k::Send !k
l::Send !l
m::Send !m
n::Send !n
o::Send !o
p::Send !p
q::Send !q
r::Send !r
s::Send !s
t::Send !t
u::Send !u
v::Send !v
w::Send !w
x::Send !x
y::Send !y
z::Send !z

; 数字键恢复
1::Send !1
2::Send !2
3::Send !3
4::Send !4
5::Send !5
6::Send !6
7::Send !7
8::Send !8
9::Send !9
0::Send !0

#If

; ========== CapsLock 功能区域 ==========
; 按下 CapsLock 时禁用其原有功能
CapsLock::Return

; 按下 CapsLock+S 时,向左移动光标
CapsLock & s::
Send {Blind}{Left}
Return

; 按下 CapsLock+F 时,向右移动光标
CapsLock & f::
Send {Blind}{Right}
Return

; 按下 CapsLock+E 时,向上移动光标
CapsLock & e::
Send {Blind}{Up}
Return

; 按下 CapsLock+D 时,向下移动光标
CapsLock & d::
Send {Blind}{Down}
Return

; 按下 CapsLock+A 时,向左移动5次光标
CapsLock & a::
Loop, 5
{
Send {Blind}{Left}
Sleep, 10
}
Return

; 按下 CapsLock+G 时,向右移动5次光标
CapsLock & g::
Loop, 5
{
Send {Blind}{Right}
Sleep, 10
}
Return

; 按下 CapsLock+R 时,发送退格键 (Backspace)
CapsLock & r::
Send {Blind}{BS}
Return

; 按下 CapsLock+U 时,向上滚动鼠标滚轮1次
CapsLock & u::
Click, WheelUp
Return

; 按下 CapsLock+N 时,向下滚动鼠标滚轮1次
CapsLock & n::
Click, WheelDown
Return

; 按下 CapsLock+J 时,按住 Shift 键并向左移动光标,以向左选中文本
CapsLock & j::
Send {Blind}{Shift Down}{Left}{Shift Up}
Return

; 按下 CapsLock+L 时,按住 Shift 键并向右移动光标,以向右选中文本
CapsLock & l::
Send {Blind}{Shift Down}{Right}{Shift Up}
Return

; 按下 CapsLock+I 时,按住 Shift 键并向上移动光标,以向上选中文本
CapsLock & i::
Send {Blind}{Shift Down}{Up}{Shift Up}
Return

; 按下 CapsLock+K 时,按住 Shift 键并向下移动光标,以向下选中文本
CapsLock & k::
Send {Blind}{Shift Down}{Down}{Shift Up}
Return

;按下Capslock+'时，移至行尾
CapsLock & '::
Send {Blind}{End}
Return
;按下Capslock+[时，移至行首
CapsLock & [::
Send {Blind}{Home}
Return

; 按下 CapsLock+Z 时,发送 Ctrl+Z (撤销)
CapsLock & z::
Send {Blind}^z
Return

; 按下 CapsLock+X 时,发送 Ctrl+X (剪切)
CapsLock & x::
Send {Blind}^x
Return

; 按下 CapsLock+C 时,发送 Ctrl+C (复制)
CapsLock & c::
Send {Blind}^c
Return

; 按下 CapsLock+V 时,发送 Ctrl+V (粘贴)
CapsLock & v::
Send {Blind}^v
Return

; 按下 CapsLock+Space 时,发送 Enter 键
CapsLock & Space::
Send {Enter}
Return

; ========== 右手鼠标控制区域 ==========
; 定义只在同时按下右 Alt 键和分号键时生效的热键
#If GetKeyState("RAlt", "P") && GetKeyState("SC027","P")

; 鼠标大距离移动热键 (JKLI)
j::
MouseMove, -300, 0, 0, R
Return

l::
MouseMove, 300, 0, 0, R
Return

i::
MouseMove, 0, -300, 0, R
Return

k::
MouseMove, 0, 300, 0, 0
Return

#If

; 定义只在按下右 Alt 键时生效的热键
#If GetKeyState("RAlt", "P")

; 鼠标快速移动热键 (JKLI) - 延迟启动连续移动
j::
MouseMove, -75, 0, 0, R  ; 立即移动一次
SetTimer, StartContinuousLeft, 180  ; 180ms后启动连续移动
Return

j Up::
SetTimer, StartContinuousLeft, Off
SetTimer, MoveMouseLeft, Off
Return

l::
MouseMove, 75, 0, 0, R
SetTimer, StartContinuousRight, 180
Return

l Up::
SetTimer, StartContinuousRight, Off
SetTimer, MoveMouseRight, Off
Return

i::
MouseMove, 0, -75, 0, R
SetTimer, StartContinuousUp, 180
Return

i Up::
SetTimer, StartContinuousUp, Off
SetTimer, MoveMouseUp, Off
Return

k::
MouseMove, 0, 75, 0, R
SetTimer, StartContinuousDown, 180
Return

k Up::
SetTimer, StartContinuousDown, Off
SetTimer, MoveMouseDown, Off
Return

; 鼠标微调热键 (H, 分号, 8, 逗号) - 延迟启动
h::
MouseMove, -10, 0, 0, R
SetTimer, StartContinuousLeftFine, 180
Return

h Up::
SetTimer, StartContinuousLeftFine, Off
SetTimer, MoveMouseLeftFine, Off
Return

SC027::
MouseMove, 10, 0, 0, R
SetTimer, StartContinuousRightFine, 180
Return

SC027 Up::
SetTimer, StartContinuousRightFine, Off
SetTimer, MoveMouseRightFine, Off
Return

8::
MouseMove, 0, -10, 0, R
SetTimer, StartContinuousUpFine, 180
Return

8 Up::
SetTimer, StartContinuousUpFine, Off
SetTimer, MoveMouseUpFine, Off
Return

SC033::
MouseMove, 0, 10, 0, R
SetTimer, StartContinuousDownFine, 180
Return

SC033 Up::
SetTimer, StartContinuousDownFine, Off
SetTimer, MoveMouseDownFine, Off
Return

; 鼠标点击和拖动热键 (U, Space)
u::
Space::
MouseClick, Left, , , 1, 0, D
KeyWait, % (A_ThisHotkey == "u") ? "u" : "Space"
MouseClick, Left, , , 1, 0, U
Return

; 鼠标右键点击热键 (O)
o::
Click, Right
Return

; 鼠标滚轮滚动热键 (Y, N)
y::
Click, WheelUp
Return

n::
Click, WheelDown
Return

; 右手复制粘贴热键 (M, 句号)
m::
Send {Blind}^c
Return

SC028::
Send {Blind}^v
Return

; 右手ESC热键 (B)
b::
Send {Escape}
Return

#If

; ========== 右手定时器函数 ==========
; 启动连续移动的定时器函数
StartContinuousLeft:
SetTimer, StartContinuousLeft, Off
if (GetKeyState("RAlt", "P") && GetKeyState("j", "P")) {
SetTimer, MoveMouseLeft, 13  ; 13ms间隔连续移动（快50%）
}
Return

StartContinuousRight:
SetTimer, StartContinuousRight, Off
if (GetKeyState("RAlt", "P") && GetKeyState("l", "P")) {
SetTimer, MoveMouseRight, 13
}
Return

StartContinuousUp:
SetTimer, StartContinuousUp, Off
if (GetKeyState("RAlt", "P") && GetKeyState("i", "P")) {
SetTimer, MoveMouseUp, 13
}
Return

StartContinuousDown:
SetTimer, StartContinuousDown, Off
if (GetKeyState("RAlt", "P") && GetKeyState("k", "P")) {
SetTimer, MoveMouseDown, 13
}
Return

StartContinuousLeftFine:
SetTimer, StartContinuousLeftFine, Off
if (GetKeyState("RAlt", "P") && GetKeyState("h", "P")) {
SetTimer, MoveMouseLeftFine, 13
}
Return

StartContinuousRightFine:
SetTimer, StartContinuousRightFine, Off
if (GetKeyState("RAlt", "P") && GetKeyState("SC027", "P")) {
SetTimer, MoveMouseRightFine, 13
}
Return

StartContinuousUpFine:
SetTimer, StartContinuousUpFine, Off
if (GetKeyState("RAlt", "P") && GetKeyState("8", "P")) {
SetTimer, MoveMouseUpFine, 13
}
Return

StartContinuousDownFine:
SetTimer, StartContinuousDownFine, Off
if (GetKeyState("RAlt", "P") && GetKeyState("SC033", "P")) {
SetTimer, MoveMouseDownFine, 13
}
Return

; 右手连续移动函数 - 添加安全检查
MoveMouseLeft:
if (GetKeyState("RAlt", "P") && GetKeyState("j", "P")) {
MouseMove, -75, 0, 0, R
} else {
SetTimer, MoveMouseLeft, Off
}
Return

MoveMouseRight:
if (GetKeyState("RAlt", "P") && GetKeyState("l", "P")) {
MouseMove, 75, 0, 0, R
} else {
SetTimer, MoveMouseRight, Off
}
Return

MoveMouseUp:
if (GetKeyState("RAlt", "P") && GetKeyState("i", "P")) {
MouseMove, 0, -75, 0, R
} else {
SetTimer, MoveMouseUp, Off
}
Return

MoveMouseDown:
if (GetKeyState("RAlt", "P") && GetKeyState("k", "P")) {
MouseMove, 0, 75, 0, R
} else {
SetTimer, MoveMouseDown, Off
}
Return

MoveMouseLeftFine:
if (GetKeyState("RAlt", "P") && GetKeyState("h", "P")) {
MouseMove, -10, 0, 0, R
} else {
SetTimer, MoveMouseLeftFine, Off
}
Return

MoveMouseRightFine:
if (GetKeyState("RAlt", "P") && GetKeyState("SC027", "P")) {
MouseMove, 10, 0, 0, R
} else {
SetTimer, MoveMouseRightFine, Off
}
Return

MoveMouseUpFine:
if (GetKeyState("RAlt", "P") && GetKeyState("8", "P")) {
MouseMove, 0, -10, 0, R
} else {
SetTimer, MoveMouseUpFine, Off
}
Return

MoveMouseDownFine:
if (GetKeyState("RAlt", "P") && GetKeyState("SC033", "P")) {
MouseMove, 0, 10, 0, R
} else {
SetTimer, MoveMouseDownFine, Off
}
Return

; ========== 左手定时器函数 ==========
; 左手的连续移动定时器函数
StartContinuousLeftL:
SetTimer, StartContinuousLeftL, Off
if (GetKeyState("LAlt", "P") && GetKeyState("s", "P")) {
SetTimer, MoveMouseLeftL, 13
}
Return

StartContinuousRightL:
SetTimer, StartContinuousRightL, Off
if (GetKeyState("LAlt", "P") && GetKeyState("f", "P")) {
SetTimer, MoveMouseRightL, 13
}
Return

StartContinuousUpL:
SetTimer, StartContinuousUpL, Off
if (GetKeyState("LAlt", "P") && GetKeyState("e", "P")) {
SetTimer, MoveMouseUpL, 13
}
Return

StartContinuousDownL:
SetTimer, StartContinuousDownL, Off
if (GetKeyState("LAlt", "P") && GetKeyState("d", "P")) {
SetTimer, MoveMouseDownL, 13
}
Return

StartContinuousLeftFineL:
SetTimer, StartContinuousLeftFineL, Off
if (GetKeyState("LAlt", "P") && GetKeyState("a", "P")) {
SetTimer, MoveMouseLeftFineL, 13
}
Return

StartContinuousRightFineL:
SetTimer, StartContinuousRightFineL, Off
if (GetKeyState("LAlt", "P") && GetKeyState("g", "P")) {
SetTimer, MoveMouseRightFineL, 13
}
Return

StartContinuousUpFineL:
SetTimer, StartContinuousUpFineL, Off
if (GetKeyState("LAlt", "P") && GetKeyState("3", "P")) {
SetTimer, MoveMouseUpFineL, 13
}
Return

StartContinuousDownFineL:
SetTimer, StartContinuousDownFineL, Off
if (GetKeyState("LAlt", "P") && GetKeyState("c", "P")) {
SetTimer, MoveMouseDownFineL, 13
}
Return

; 左手连续移动函数 - 添加安全检查
MoveMouseLeftL:
if (GetKeyState("LAlt", "P") && GetKeyState("s", "P")) {
MouseMove, -75, 0, 0, R
} else {
SetTimer, MoveMouseLeftL, Off
}
Return

MoveMouseRightL:
if (GetKeyState("LAlt", "P") && GetKeyState("f", "P")) {
MouseMove, 75, 0, 0, R
} else {
SetTimer, MoveMouseRightL, Off
}
Return

MoveMouseUpL:
if (GetKeyState("LAlt", "P") && GetKeyState("e", "P")) {
MouseMove, 0, -75, 0, R
} else {
SetTimer, MoveMouseUpL, Off
}
Return

MoveMouseDownL:
if (GetKeyState("LAlt", "P") && GetKeyState("d", "P")) {
MouseMove, 0, 75, 0, R
} else {
SetTimer, MoveMouseDownL, Off
}
Return

MoveMouseLeftFineL:
if (GetKeyState("LAlt", "P") && GetKeyState("a", "P")) {
MouseMove, -10, 0, 0, R
} else {
SetTimer, MoveMouseLeftFineL, Off
}
Return

MoveMouseRightFineL:
if (GetKeyState("LAlt", "P") && GetKeyState("g", "P")) {
MouseMove, 10, 0, 0, R
} else {
SetTimer, MoveMouseRightFineL, Off
}
Return

MoveMouseUpFineL:
if (GetKeyState("LAlt", "P") && GetKeyState("3", "P")) {
MouseMove, 0, -10, 0, R
} else {
SetTimer, MoveMouseUpFineL, Off
}
Return

MoveMouseDownFineL:
if (GetKeyState("LAlt", "P") && GetKeyState("c", "P")) {
MouseMove, 0, 10, 0, R
} else {
SetTimer, MoveMouseDownFineL, Off
}
Return

; 恢复默认的热键行为
#If