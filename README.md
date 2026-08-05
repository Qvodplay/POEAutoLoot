# ⚔️ POE Auto Loot

Path of Exile 自动捡装工具。仅保留核心捡装功能，零冗余。

## 功能

| 按键 | 功能 |
|------|------|
| `A` | 捡一个物品 |
| `Ctrl+A` | 按住连捡 |
| `Delete` | 保存设置并退出 |

## 原理

通过 `PixelSearch` 检测物品边框颜色来定位地上物品，自动鼠标点击拾取。

## 使用步骤

1. **下载 AutoHotkey**：https://www.autohotkey.com/
2. **放置物品过滤器**：将 `itemfilter/` 下的 `.filter` 文件复制到游戏 `item_filters` 目录并启用
3. **确认捡装颜色**：当前默认 `0x790062`，可在 `settings.ini` 修改
4. **以管理员身份运行** `POE_Loot.exe` 或 `src/POE_Loot.ahk`
5. 游戏改 **无边框窗口模式**，确保输入能穿透

## 打包 EXE

```bat
build_exe.bat
```

需要 AutoHotkey 自带的 Ahk2Exe 编译器。

## 设置

编辑 `settings.ini`：

```ini
[Loot]
color=0x790062    ; 物品边框颜色（十六进制 RGB）
delay=400         ; 连捡间隔（毫秒）
```

## ⚠️ 免责声明

此工具可能违反游戏使用条款，使用风险自负。本工具仅模拟键鼠输入，不读取/修改游戏内存。
