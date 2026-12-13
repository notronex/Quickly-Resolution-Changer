# 🖥️ Quickly Resolution Changer

![Platform](https://img.shields.io/badge/Platform-Windows_10_&_11-0078D6?style=for-the-badge)
![Language](https://img.shields.io/badge/Script-Batch_&_PowerShell-4EAA25?style=for-the-badge)
![License](https://img.shields.io/badge/License-MIT-yellow?style=for-the-badge)
![Downloads](https://img.shields.io/github/downloads/notronex/Quickly-Resolution-Changer/total?style=for-the-badge&color=brightgreen)





**Quickly Resolution Changer** is a lightweight, single-file Windows script designed for gamers (CS2, Valorant, Fortnite, Apex Legends) to switch between stretched (`4:3`, `5:4`, `16:10`) and native (`16:9`) screen resolutions in one click—without third-party software.

Created by **ronexx**.
<img width="1475" height="708" alt="изображение" src="https://github.com/user-attachments/assets/b0f4db52-7608-4c74-b9a2-03854fa20633" />

---

## ✨ Features

* **Auto-Launch & Auto-Restore (`v1.1.0`):** Launch your game right after switching resolution—the script tracks the game process and **automatically restores your original desktop resolution** as soon as you close the game.
* **Saved Games List:** Drag and drop any `.exe` or Desktop shortcut (`.lnk`) once, and it stays saved in your launcher menu (`%LOCALAPPDATA%\QuicklyResolutionChanger\games.txt`).
* **Built-in CS2 Quick Launch:** Start Counter-Strike 2 via Steam in one click.
* **True DPI-Aware Detection:** Accurately detects your physical monitor resolution regardless of Windows display scaling (`100%`, `125%`, `150%`).
* **FullHD & 2K Presets:** Ready-to-use presets for both `1080p` and `1440p` monitors, plus a **Custom Resolution** manual mode.
* **Zero Dependencies & Open Source:** Uses native Windows API via built-in PowerShell (no CRU, QRes, or background apps required). 100% readable plain-text script.

---

## 📐 Available Presets

### FullHD Monitor Presets (1080p)

| Key | Resolution | Aspect Ratio |
| :---: | :---: | :---: |
| `1` | **1280 x 1024** | `5:4` |
| `2` | **1280 x 960** | `4:3` |
| `3` | **1400 x 1050** | `4:3` |
| `4` | **1680 x 1050** | `16:10` |
| `5` | **1920 x 1080** | `16:9` (Native) |

### 2K / QHD Monitor Presets (1440p)

| Key | Resolution | Aspect Ratio |
| :---: | :---: | :---: |
| `6` | **1600 x 1200** | `4:3` |
| `7` | **1920 x 1440** | `4:3` |
| `8` | **1920 x 1200** | `16:10` |
| `9` | **2560 x 1440** | `16:9` (Native) |

### Other Options
* `0` — **Custom Resolution** (Manual input)
* `E` — **Exit**

---

## 🚀 How to Use

1. Download `QuicklyResolutionChanger-v1.1.1.bat` from the [Releases](../../releases) page *(classic `v1.0.0` without game auto-launch is also available there)*.
2. Double-click the file to open the menu.
3. Choose your desired resolution (`1`–`9` or `0` for custom) and press **Enter**.
4. In the **Auto-Launch Game** menu:
   * Press `1` to just switch resolution without launching a game.
   * Press `2` to launch **CS2** directly via Steam.
   * Press `A` to add any game by dragging and dropping its `.exe` or Desktop shortcut (`.lnk`) into the window—it will be saved in your list for future sessions!
5. Play your match—when you close the game, your screen will automatically return to its original resolution.

> **💡 Tip for Stretched Resolutions:** Make sure GPU Scaling / Full-screen scaling is enabled in your **NVIDIA Control Panel** (*Adjust desktop size and position -> Full-screen*) or **AMD Software** (*Display -> Scaling Mode -> Full panel*) so the image stretches without black bars.

---

## ⚠️ Troubleshooting

**`Error: Resolution not supported by your monitor!`**
This means the selected resolution is not listed in your monitor's default EDID profile (for example, selecting a `1440p` preset on a `1080p` monitor, or using a custom resolution). 

To unlock custom resolutions:
* **NVIDIA:** Open *NVIDIA Control Panel -> Change resolution -> Customize... -> Enable resolutions not exposed by the display -> Create Custom Resolution*.
* **AMD:** Open *AMD Software -> Gaming -> Display -> Custom Resolutions -> Create New*.

---

## ⭐ Support

If this tool saved you time before matches, consider giving this repository a **Star ⭐**!

