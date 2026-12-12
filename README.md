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

* **Zero Dependencies:** Uses native Windows API via built-in PowerShell (no CRU, QRes, or background apps required).
* **Single Portable File:** Just one `.bat` file you can keep on your Desktop.
* **FullHD & 2K Presets:** Ready-to-use presets for both `1080p` and `1440p` monitors.
* **Custom Resolution Mode:** Enter any custom width and height manually.
* **Open Source & Safe:** 100% readable plain-text script with zero hidden executables.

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

1. Download `QuicklyResolutionChanger.bat` from this repository.
2. Double-click the file to launch the menu.
3. Type the number corresponding to your desired resolution and press **Enter**.
4. Your screen will switch immediately.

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
