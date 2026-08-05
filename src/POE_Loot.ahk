#NoEnv
#SingleInstance Force
#Persistent
#MaxThreadsPerHotkey 2

SetDefaultMouseSpeed, 0
SetBatchLines, -1

global lootColor
global loot_dalay
global isRunning := True

ReadSettings()

; ═══════════════════════════════════════════
; 热键
; ═══════════════════════════════════════════
F8::
    if (isRunning) {
        isRunning := False
        MsgBox, , POE AutoLoot, 已关闭
    }
    else {
        isRunning := True
        MsgBox, , POE AutoLoot, 已开启
    }
    return

~a::
    if (!isRunning) {
        return
    }
    if (!LootSmallRegion()) {
        LootBigRegion()
    }
    return

~^a::
    if (!isRunning) {
        return
    }
    LootAll()
    return

; ═══════════════════════════════════════════
; 捡装核心 — 优化版
; ═══════════════════════════════════════════
LootSmallRegion() {
    PixelSearch, Px, Py, 650, 300, 950, 500, lootColor, 5, Fast
    if (ErrorLevel) {
        return False
    }
    Px := Px + 50
    Py := Py + 20
    Click %Px%, %Py%
    return True
}

LootBigRegion() {
    PixelSearch, Px, Py, 100, 100, A_ScreenWidth - 10, A_ScreenHeight - 150, lootColor, 5, Fast
    if (ErrorLevel) {
        return False
    }
    Px := Px + 50
    Py := Py + 20
    Click %Px%, %Py%
    return True
}

LootAll() {
    while (GetKeyState("LControl", "P") && GetKeyState("a", "P")) {
        if (!isRunning) {
            break
        }
        if (!LootSmallRegion()) {
            break
        }
        Sleep 100
    }

    while (GetKeyState("LControl", "P") && GetKeyState("a", "P")) {
        if (!isRunning) {
            break
        }
        LootBigRegion()
        Sleep 300
        while (GetKeyState("LControl", "P") && GetKeyState("a", "P")) {
            if (!isRunning) {
                break
            }
            if (!LootSmallRegion()) {
                break
            }
            Sleep 100
        }
    }
}

; ═══════════════════════════════════════════
; 设置读写
; ═══════════════════════════════════════════
ReadSettings() {
    IniRead, c, settings.ini, settings, lootColor, 0x790062
    if (c != "ERROR") {
        lootColor := c
    }
    IniRead, d, settings.ini, settings, loot_dalay, 100
    if (d != "ERROR") {
        loot_dalay := d
    }
    return
}
