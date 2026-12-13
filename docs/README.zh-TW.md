<div align="center">

<img src="./assets/aki-emblem.svg" width="112" alt="AKI Media Center" />

# AKI Media Center（AKI 媒體中心）

**次世代高精度音訊與視訊重播架構**  
*Kaede Player 正統後繼版本*

[English](../README.md) · **繁體中文** · [简体中文](./README.zh-CN.md) · [日本語](./README.ja.md)

[![Platform](https://img.shields.io/badge/Platform-Windows%20x64%20(AVX2)-0078D6?style=flat-square)](https://github.com/KaedeNKD/Aki_Media_Center/releases)
[![Release](https://img.shields.io/github/v/release/KaedeNKD/Aki_Media_Center?style=flat-square&color=38B2CE)](https://github.com/KaedeNKD/Aki_Media_Center/releases)
[![License](https://img.shields.io/badge/License-Proprietary%20%2F%20All%20Rights%20Reserved-EF4444?style=flat-square)](#法律與版權聲明)

[官方門戶](https://aki.kaedemeta.com) · [下載最新版本](https://github.com/KaedeNKD/Aki_Media_Center/releases) · [AKI Cloud](https://cloud.kaedemeta.com)

</div>

---

## 簡介

**AKI Media Center** 是一款獨立運行的閉源 Windows 桌面媒體中心，專為毫不妥協的數學運算精度、位元完美（Bit-Perfect）硬體傳輸與流暢的光學毛玻璃美學而打造。

> **說明：** 本儲存庫僅作為 AKI Media Center 的官方二進位發行中心與版本封存庫。原始碼為專有資產，不對外公開託管。

## 核心特性

* **超高精度 DSP 管線** — 完整支援 64-bit / 106-bit / 212-bit 無誤差代數音訊處理、多相 FIR 重採樣、辛幾何連續統物理場（Symplectic Continuum Fields）、1-Bit Sigma-Delta（DSD）調變、純線性人聲救援 v3（Pure-Linear Vocal Rescue v3）與非線性 ZDF-TPT 參數均衡器。
* **位元完美硬體傳輸** — 支援原生 ASIO、WASAPI 獨占／共享模式、Native DSD / DoP，以及獨立的虛擬 ASIO 影子管線（Virtual ASIO Shadow Pipeline）。
* **硬體加速視訊與空間毛玻璃介面** — 基於 Qt6 RHI 的 D3D11VA 硬體直通視訊映射、全螢幕劇院模式，以及封面自適應光學毛玻璃介面。
* **AKI Cloud 與線上一起聽** — 同步聽歌房間，支援零流量本地無損同步播放、自動 WebRTC P2P 無損 FLAC 串流與即時房間聊天室。
* **內建局域網 Web 遙控** — 針對行動端最佳化的局域網遙控網頁，透過區網內任意手機或電腦瀏覽器即可即時控制播放、歌詞與佇列。

## 系統需求

* **作業系統：** Windows 10 / Windows 11（64 位元）
* **處理器：** 支援 **AVX2** 指令集的 x86-64 處理器
* **顯示卡：** 支援 Direct3D 11 之圖形介面卡

## 安裝方式

1. 前往 [**Releases**](https://github.com/KaedeNKD/Aki_Media_Center/releases) 頁面下載最新版 `.zip` 壓縮檔。
2. 解壓縮至任意資料夾（綠色可攜版，無需安裝程序）。
3. 執行 `AKI Media Center.exe`。

> **SmartScreen 提示：** 本軟體為獨立發行之未簽章可攜版本，首次執行時 Windows SmartScreen 可能會跳出防護警告，請點擊 **「其他資訊 → 仍要執行」** 即可啟動。

## 研究與學術文獻

構成 AKI Media Center 核心的 106/212-bit 無誤差代數 DSP 架構與即時非線性時頻控制框架，已整理為兩篇學術技術論文並正處於同儕審查階段。正式發表後將於此補上標準引用資訊與 DOI 連結。

## 法律與版權聲明

**免責聲明：** AKI Cloud 僅提供即時信令與時間軸同步服務，不託管、儲存或分發任何媒體檔案。使用者須自行確保對會話期間串流之本地音訊擁有合法權利。

**Copyright © 2026 KaedeNKD. All rights reserved.**

AKI Media Center（包含其前身 Kaede Player）及其所有編譯執行檔、DSP 架構與資產均為專有軟體，受 **《伯恩公約》** 及國際著作權法保護。未經明確書面授權，嚴禁任何形式之逆向工程、反編譯、修改、鏡像分發或商業再散佈。
