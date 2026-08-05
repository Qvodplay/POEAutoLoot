#NoEnv
#SingleInstance Force
#Persistent
#MaxThreadsPerHotkey 2

; ===================================================================
; POE Auto Loot — 仅保留自动捡装功能
; A: 捡一个 | Ctrl+A: 按住连捡
; ===================================================================

global lootColor := "0x790062"
global lootDelay := 400

; ---------- 加载设置 ----------
ReadSettings()

; ---------- 热键 ----------
~a::
    found := LootSmallRegion()
    if (!found)
        LootBigRegion()
    return

~^a::LootAll()

; ===================================================================
; 捡装核心
; ===================================================================

LootSmallRegion() {
    ; 屏幕中央区域 (650,300 -> 950,500)
    PixelSearch, Px, Py, 650, 300, 950, 500, lootColor, 5, Fast
    if (ErrorLevel)
        return False
    ClickX := Px + 50
    ClickY := Py + 20
    Click, %ClickX%, %ClickY%
    return True
}

LootBigRegion() {
    ; 全屏幕区域
    PixelSearch, Px, Py, 100, 100, A_ScreenWidth-10, A_ScreenHeight-150, lootColor, 5, Fast
    if (ErrorLevel)
        return False
    ClickX := Px + 50
    ClickY := Py + 20
    Click, %ClickX%, %ClickY%
    return True
}

LootAll() {
    while GetKeyState("LControl", "P") && GetKeyState("a", "P") {
        found := LootSmallRegion()
        if (!found)
            break
        Sleep, % lootDelay
    }

    while GetKeyState("LControl", "P") && GetKeyState("a", "P") {
        LootBigRegion()
        Sleep, 1200
        while GetKeyState("LControl", "P") && GetKeyState("a", "P") {
            found := LootSmallRegion()
            if (!found)
                break
            Sleep, % lootDelay
        }
    }
}

; ===================================================================
; 设置
; ===================================================================

ReadSettings() {
    settingsPath := A_ScriptDir . "\settings.ini"
    if FileExist(settingsPath) {
        IniRead, c, %settingsPath%, Loot, color
        if (c != "ERROR")
            lootColor := c
        IniRead, d, %settingsPath%, Loot, delay
        if (d != "ERROR")
            lootDelay := d
    }
}

SaveSettings() {
    settingsPath := A_ScriptDir . "\settings.ini"
    IniWrite, %lootColor%, %settingsPath%, Loot, color
    IniWrite, %lootDelay%, %settingsPath%, Loot, delay
}

; 按 Delete 保存当前设置并退出
Delete::
    SaveSettings()
    ExitApp
